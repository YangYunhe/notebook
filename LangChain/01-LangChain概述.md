# 1. 为什么需要 LangChain？

## 1.1 从传统应用到智能体时代

![image](https://img2024.cnblogs.com/blog/3706506/202612/3706506-20261215224027991-291569895.png)

## 1.2 单一的大语言模型的局限性

大模型（Large Model，也称基础模型，即 Foundation Model），是指具有大量参数和复杂结构的机器学习模型，能够处理海量数据、完成各种复杂的任务，如自然语言处理、计算机视觉、语音识别等。

大语言模型（Large Language Model）通常是具有大规模参数和计算能力的自然语言处理模型，例如 OpenAI 的 GPT-5 模型。这些模型通过大量的数据和参数进行训练，以生成人类类似的文本或回答自然语言的问题。大语言模型在自然语言处理、文本生成和智能对话等领域有广泛应用。

![eb3211fd-3667-4977-da09-222899453b78](https://img2024.cnblogs.com/blog/3706506/202612/3706506-20261215224453509-691302484.png)

所以要构建真正实用的 AI 应用，必须将大语言模型与外部工具、数据源和记忆机制有机结合，从而催生了 LangChain 框架的设计理念。

LangChain，是当前构建生产级 AI 智能体系统的**首选**。

## 1.3 LangChain 框架的定位

> 



![9e811378-e5cd-47b1-f7c2-9829dc147b46](https://img2024.cnblogs.com/blog/3706506/202612/3706506-20261215224714680-558033883.png)

LangChain 作为大模型与应用间的中间层，可统一调用各类大模型、管理提示词与上下文，还能集成外部工具和数据源，快速搭建具备推理、行动能力的智能体。
核心定位三点：

1. **打通大模型与外部资源**：统一接口对接数据库、检索引擎、API、文件系统等；
2. **封装底层复杂逻辑**：抽象工具调用、记忆等能力，降低智能体开发难度；
3. **支撑多智能体协作**：依托 LangGraph 等生态，从单智能体拓展至多智能体协作，可构建工业级智能体。

## 1.4 LangChain 的应用场景

![image](https://img2024.cnblogs.com/blog/3706506/202612/3706506-20261217211227263-400064400.png)

1.检索增强生成(RAG)
- 痛点：解决大模型知识滞后（无实时数据）和幻觉问题。
- 功能：检索外部知识库（文档/数据库）并向量化，让模型基于最新、最相关的资料回答。

2. Agent 智能体构建
- 痛点：解决 LLM 无法直接执行复杂任务的问题。
- 功能：将模型作为“推理引擎”，自主规划路径并动态调用外部工具（如订票、查报告、写 SQL），实现复杂任务。

3. 对话系统与聊天机器人
- 痛点：解决多轮对话中的“记忆”流失问题。
- 功能：集成记忆管理系统，记住用户偏好和历史交互，并结合私有数据（如教育教材、订单库）提供专业服务。

4. 多模态应用开发
- 痛点： 跨越单一文本交互的限制。
- 功能： 融合图像识别、语音转文字等技术，让模型具备处理音视频和图片的综合推理能力。

5. 自动化写作与格式化生成
- 痛点： 解决生成内容格式不标准、质量不稳定的问题。
- 功能： 配合提示词模板（Templates）与输出解析器（Parsers），自动产出规范的报告、合同或
邮件。

6. 数据连接与结构化处理
- 痛点： 解决非结构化数据难以被模型直接利用的问题。
- 功能： 强大的数据连接能力使大模型能够与各种数据源和结构化数据交互。比如，从 PDF、Excel 中提取关键信息，或实现自然语言与 SQL 的自动转换。

# 2. LangChain 是什么？

GitHub：https://github.com/langchain-ai/langchain

官网：https://www.langchain.com/langchain

官方文档：https://docs.langchain.com/oss/python/langchain/overview

API 文档：https://reference.langchain.com/python/langchain/

中文文档：https://docs.langchain.org.cn/oss/python/langchain/overview

## 2.1 LangChain 的发展时间线

LangChain 在 Github 上的热度变化：

![image](https://img2024.cnblogs.com/blog/3706506/202612/3706506-20261217211826488-68306064.png)

- 第1阶段：诞生（2022年10月）
2022年10月，哈佛大学的机器学习项目工程师 Harrison Chase（哈里森·蔡斯） 创建了由大语言模型驱动的应用程序的开源框架：LangChain。其名称来源于"Language "（语言模型）和"Chain"（链式连接）的组合。体现了其核心设计理念——**链接大语言模型与其他各种计算资源和数据，构建强大的AI应用**。LangChain ≠ LLMs。LangChain 之于 LLMs，类似 Spring 之于 Java，Django 之于 Python。LangChain 的发布比 ChatGPT 问世还要早一个月，从这个启动日期也可以看出创始人的眼光，占了先机的它迅速获得广泛关注和支持！

- 第2阶段：探索期（2022年Q4—2023年Q1）
LangChain 初版发布，主要聚焦于 PromptTemplate、LLMChain 等基础模块。其凭借前瞻性设计，在开源社区迅速走红，Github Star 数快速破万，成为早期最受关注的大模型应用框架。

- 第3阶段：体系化阶段（2023年Q2—2023年Q4）
引入 Tool、Agent、Retrieval 等概念，形成大模型+工具调用＋记忆的核心架构，支持构建完成更复杂任务的自动化智能体。同期推出 LangChain Hub 与 LangSmith ，初步构建了从开发、调试到部署的生态闭环。

- 第4阶段：平台化阶段（2024年一2025年上半年）
LangGraph 与 LangServe 的发布是这一阶段的标志。LangGraph 为工作流管理提供了有向图基础，而 LangServe 则解决了服务化部署的难题。至此，LangChain 生态完成了从开发框架到智能体平台的跃升。

- 第5阶段：深层智能体阶段（2025年下半年至今）
正式推出 Deep Agent ，官方定位为 Agent Harness（智能体执行框架） ，在 LangGraph 和 LangChain 之上运行，标志着 LangChain 生态进入新阶段，让开发者可构建基于多智能体的复杂化智能体系统。

## 2.2 LangChain 的两个重要版本

1、LangChain v0.3 版本：既爱又恨

长期以来，LangChain 因为 API 变动频繁而被开发者戏称为“版本碎钞机”。
一方面，2024年是LangChain架构重大变革的一年，LangChain团队推出了LangGraph作为底层智能体编排框架，并将原有的链和智能体标记为弃用 ，转而采用基于LangGraph构建的统一智能体抽象。
另一方面，GPT-4 逐渐普及，包括调用外部工具（Function calling）、结构化输出、系统提示词等功能，都成了模型的基础功能。而对于开发者而言，此时再使用LangChain再对这些功能进行封装就显得多此一举 。
此时，很多开发者的整体使用感受：

![image](https://img2024.cnblogs.com/blog/3706506/202612/3706506-20261217212428558-16349258.png)

这个阶段，LangChain的开发者大规模流失。

2、LangChain v1.x 版本：AI开发新范式

在经历了短暂的阵痛后，LangChain 进行了一次彻底的架构重构与瘦身。
2025年10月20日 ，LangChain团队正式发布了第一个正式大版本：LangChain v1.0.0与LangGraph
v1.0.0，这是 AI 智能体（Agent）开发领域的里程碑事件 ，标志着框架的成熟和标准化，为企业级AI应用提供了稳定基础。
官方首次明确 API 稳定保证： 承诺在 2.0 版本前无破坏性变更 。这种稳定性对于企业级应用，是至关重要的。
发布同期完成 1.2 亿美元融资 ，估值超 12 亿美元，印证其作为 AI 基础设施的战略价值。

3、小结：对比 LangChain v0.3 与 LangChain v1.2（了解）

| 维度               | LangChain v0.3                                               | LangChain v1.2                                               |
| ------------------ | ------------------------------------------------------------ | ------------------------------------------------------------ |
| 核心架构与设计理念 | 过渡性版本，设计上以链（Chain）为核心。                      | 生产级稳定版本，标志着从“链式调用”到“智能体框架”的范式转变。 |
| Agent 构建方式     | 依赖 `initialize_agent` 等旧版 API，基于 `AgentExecutor` 硬编码。 | 官方推荐使用 `create_agent` 作为 Agent 的标准构建入口，底层基于 LangGraph。 |
| 工具定义           | 通过 `@tool` 装饰器和 Tool 类定义，类型安全性和参数验证能力较弱。 | 支持通过 Pydantic Schema 定义工具，类型安全，参数定义更清晰。 |
| 结构化输出         | 主要依赖 JSON Parser 和正则表达式，稳定性较差。              | Structured Output 成为一等公民，直接绑定 Pydantic 类，由模型底层保证输出格式稳定性。 |
| 输出解析           | 输出为纯文本，需通过正则匹配等方式解析内容，较为繁琐且易出错。 | 引入标准化的 `content_blocks`，将模型输出（推理、文本、工具调用）统一为标准对象，无需再手动解析。 |
| 扩展机制           | 缺乏系统性的扩展方式，修改逻辑通常需要修改源码或提示词。     | 引入功能强大的 Middleware（中间件）系统，允许在模型调用、工具执行等各生命周期进行拦截和逻辑扩展。 |
| 多模态支持         | 支持不完善，无法无缝集成图像、音频等多模态数据。             | 完善了多模态适配，可轻松实现多模态对话、多模态 RAG 等功能。  |
| 异步执行性能       | 异步执行性能一般。                                           | 异步执行性能得到优化，据称响应速度提升 30% 以上。            |
| 包结构与依赖       | 包结构相对混乱，各模块耦合度较高。`langchain` 包为直接依赖。内部从 Pydantic v1 升级到 v2，对依赖版本要求更严格。 | 包结构清晰，主 `langchain` 包保持轻量，旧功能（如 Chains）被迁移至 `langchain-classic` 包。`@langchain/core` 作为对等依赖，版本管理更灵活。 |
| Python 版本要求    | 要求 Python >= 3.9（停止支持 Python 3.8）。                  | 要求 Python >= 3.10。                                        |
| 推荐用途           | 适用于维护依赖 v0.3 的老旧项目，不推荐用于新项目开发。       | 是所有新项目和学习 LangChain 的首选版本。官方承诺 1.x 版本系列不会引入破坏性变更，保证了长期稳定性。 |

## 2.3 LangChain v1.2 的主要模块

![image](https://img2024.cnblogs.com/blog/3706506/202612/3706506-20261217213249272-1859379205.png)

- langchain-core ：官方推荐的核心API。比如 Runnable、BaseMessage 等。
- langchain-classic ：冗余代码移或不推荐使用的经典API移到此。比如0.x中常用而1.x移除的API都在这里。
- langchain-community ：第三方集成，比如：合作伙伴包 langchain-openai，langchain-anthropic等，按需安装、避免臃肿。
- langgraph ：深度整合 LangGraph 1.0，协调多个Chain，Agent，Tools完成更复杂的任务，并且还支持循环调用，是langchain图形化的增强版。

## 2.4 其他大模型应用开发框架

| 框架                                | 描述                                                         |
| ----------------------------------- | ------------------------------------------------------------ |
| LangChain（Python）                 | 出现最早、最成熟的，适合复杂任务分解和单Agent应用            |
| LlamaIndex（Python）                | 专注于高效的索引和检索，适合 RAG 场景                        |
| LangChain4J（Java）                 | LangChain出了Java、JavaScript（LangChain.js）两个语言的版本，LangChain4j的功能略少于LangChain，但是主要的核心功能都是有的 |
| SpringAI / SpringAI Alibaba（Java） | 有待进一步成熟，只是简单的对于一些接口进行了封装             |
| SemanticKernel（C#）                | 微软推出的，对于C#开发者来说，首选                           |

# 3. LangChain 家族四大支柱

截至2025年11月，LangChain 已从一个独立的开发框架，成长为一个覆盖智能体系统全生命周期的技术生态。该生态由四大核心支柱构成：LangChain、LangGraph、Deep Agent 与 LangSmith 。

![image](https://img2024.cnblogs.com/blog/3706506/202612/3706506-20261217214626266-1159357136.png)

它们分别对应基础能力层、运行时编排层、智能体抽象层、监控与评估层，共同构建了一个从技术验证到生产部署、从单体智能到复杂协作的项目闭环。

官方文档的解释：https://docs.LangChain.com/oss/python/concepts/products

## 3.1 LangChain：智能体开发的基石

LangChain 是整个生态的核心与起点，为开发者提供了模型调用、工具与中间件集成、智能体构建等一整套基础能力。

其核心价值如下：

- 统一的模型抽象层 ：屏蔽了不同模型服务提供商（如OpenAI、Anthropic、Ollama 等）的接口差异，提供一致的调用方式。

- 高度模块化的设计 ：使用 Message、Tool、Agent、Middleware 等组件实现灵活的组合与扩展。

- 丰富的集成生态 ：预置了丰富的数据源、API、中间件等，构成了强大的AI能力枢纽。

在整体架构中，LangChain 如同智能体的操作系统内核，是所有上层能力构建的基础。

**结论：如果你需要构建简单的智能体应用，无需复杂的编排需求，那就选择 LangChain。**

## 3.2 LangGraph：复杂工作流的编排引擎

当智能体的任务从单一指令执行扩展为多步骤、有状态的复杂工作流时，LangGraph应运而生。

其核心思想是**将智能体内部抽象为一张有向图**。

- 节点（Node）：代表独立的功能单元或决策点。
- 边（Edge） ：定义了节点之间的流转条件与路径。
- 状态（State）：作为一个共享上下文，在节点间传递并持久化存储任务信息。

通过这种图式结构，LangGraph 让智能体的工作流节点交互变得显式、可控、可观测。

官方也强调“快速起步用 LangChain，复杂控制用 LangGraph，二者并行协同”。

通俗理解：

![image](https://img2024.cnblogs.com/blog/3706506/202612/3706506-20261217215232849-1583851270.png)

LangChain = 能力抽象层（LLM / Tool / Message 标准化），负责“有什么能力”

LangGraph = 执行与编排层（状态机 / 工作流 / 多Agent系统），负责“怎么跑”

## 3.3 Deep Agent：智能体的执行框架

Deep Agent 是新推出的全新组件，被定位为 Agent Harness（智能体执行框架）。它**构建于LangChain与LangGraph之上**，增加了规划能力、文件系统、子 Agent 等高级功能。旨在让开发者无须从零构建复杂的控制逻辑，即可创建具备深度规划、长期记忆与多专家协作能力的智能体。

Deep Agent 的核心能力如下：

- 显式规划 ：自主生成、执行并动态调整多步任务计划。

- 虚拟文件系统 ：为智能体提供结构化的中间结果与知识存储。

- 子智能体 ：支持任务在多个智能体之间的分解与协作。

- 长期记忆 ：通过与 LangGraph 状态存储的结合，实现跨对话的经验积累。

- 可扩展中间件 ：允许嵌入安全审计、性能监控或自定义业务逻辑。

## 3.4 三者的关系

官方文档（三者对比）：https://docs.langchain.com/oss/python/langchain/overview

三个框架不是竞争关系，并非互斥，复杂项目完全可以同时用到这三层。

基于 LLM 的应用开发体系图：

![image](https://img2024.cnblogs.com/blog/3706506/202612/3706506-20261217215637134-543215082.png)

从 LangChain 快速搭建，用 LangGraph 打磨生产稳定性，再用 Deep Agents 赋予 Agent 更强的自主能力——这才是完整的 LangChain 生态玩法。

## 3.5 LangSmith：可视化监控与测试平台

当智能体系统逐渐复杂时，单靠日志与打印输出（print）调试已无法满足调试与质量管理的需求。

LangSmith 是 LangChain 官方推出的可视化监控与测试平台，**用于跟踪、记录和分析智能体在运行过程中的完整调用链路**，让智能体的内部运行过程变得透明和可评估。

![image](https://img2024.cnblogs.com/blog/3706506/202612/3706506-20261217215826544-112648742.png)

LangSmith 的核心目标如下：

- 全链路追踪 ：可视化追踪模型调用、提示词输入、结果输出、工具使用等行为。
- 调试与优化 ：发现运行中智能体的异常行为与性能瓶颈。
- 评测与质量控制 ：支持人工与自动化评测，量化智能体表现。
- 团队协作 ：支持多人共享测试集与调用记录。

LangSmith官网：https://www.langchain.com/langsmith

LangSmith 的引入使得智能体的开发、调试与运维形成了完整的质量闭环。

# 4. 开发准备工作

```powershell
conda create --name langchain1.2 python=3.13 -y
conda activate langchain1.2
conda install langchain=1.2 -y
```

PyCharm 中配置好 Python：

![image](https://img2024.cnblogs.com/blog/3706506/202612/3706506-20261217223621838-758390319.png)

新建一个测试 python 文件：

```python
import langchain

print(langchain.__version__)
```

期望输出版本号：1.2.x
