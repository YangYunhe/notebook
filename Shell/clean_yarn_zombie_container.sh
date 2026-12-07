#!/bin/bash
# ======================================================================
# Script Name: clean_yarn_zombie_container.sh
# Description: 清理 YARN 集群僵尸容器
# Author: bobfintech ai yangyunhe
# Create Date: 2026-11-30
# ======================================================================

set -euo pipefail
IFS=$'\n\t'

# ==================== 配置 ====================
nm_local_root="/data/hadoop/nm-local-dir"
yarn_user="app_admin"
# true=只打印不删；false=真实删除
dry_run="true"
# 输出文件，下发给NM节点
active_container_file="/tmp/yarn_active_containers.txt"
# =============================================

> "${active_container_file}"

# 1. 获取所有 RUNNING 的 Application-Id
app_list=$(yarn application -list -appStates RUNNING | awk '/^application_/ {print $1}')

if [[ -z "${app_list}" ]]; then
    echo "没有 RUNNING 的 YARN 应用"
    exit 0
fi

# 遍历每个 Application-Id，拿 ApplicationAttempt-Id，再拿 Container-Id
for app_id in ${app_list}; do
    echo "===== 处理 Application ${app_id} ====="
    # 获取 app_attempt_id
    attempt_list=$(yarn applicationattempt -list "${app_id}" | awk '/^appattempt_/ {print $1}')
    for attempt_id in ${attempt_list}; do
        echo "  -> 处理: ApplicationAttempt ${attempt_id}"
        # 获取该 ApplicationAttempt 下所有活跃 Container-Id
        yarn container -list "${attempt_id}" | awk '/^container_/ {print $1}' >> "${active_container_file}"
    done
done

echo "活跃 Container 列表已写入 ${active_container_file}"
cat "${active_container_file}"

# 加载活跃容器数组
readarray -t active_containers < "${active_container_file}"

# 遍历该NM下所有appcache目录（所有running app）
app_cache_base="${nm_local_root}/usercache/${yarn_user}/appcache"
if [[ ! -d "${app_cache_base}" ]]; then
    echo "目录不存在：${app_cache_base}"
    exit 0
fi

# 遍历每个 application 目录
for app_dir in "${app_cache_base}"/application_*; do
    [[ -d "${app_dir}" ]] || continue
    echo -e "\n>>> 扫描 app 目录：${app_dir}"

    # 遍历所有 tm_container 目录
    for tm_dir in "${app_dir}"/tm_container_*; do
        [[ -d "${tm_dir}" ]] || continue
        dir_name=$(basename "${tm_dir}")

        # 判断：这个 tm 目录后缀是否在活跃container列表中
        is_alive=0
        for cid in "${active_containers[@]}"; do
            if [[ "${dir_name}" == *"${cid}" ]]; then
                is_alive=1
                break
            fi
        done

        if [[ ${is_alive} -eq 1 ]]; then
            echo "活跃容器，跳过：${dir_name}"
        else
            echo "僵尸容器目录：${tm_dir}"
            if [[ "${dry_run}" == "false" ]]; then
                rm -rf -- "${tm_dir}"
            fi
            echo "已删除 ${tm_dir}"
        fi
    done
done

echo "扫描完成"

