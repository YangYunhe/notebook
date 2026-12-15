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

> GitHub：https://github.com/langchain-ai/langchain
>
> 官网：https://www.langchain.com/langchain
>
> 官方文档：https://docs.langchain.com/oss/python/langchain/overview
>
> API 文档：https://reference.langchain.com/python/langchain/

LangChain 是 2022 年 10 月，由哈佛大学的 Harrison Chase（哈里森·蔡斯）发起研发的一个开源框架，用于开发由大语言模型（LLMs）驱动的应用程序。

比如，搭建 Agent、问答系统（QA）、对话机器人、文档搜索系统等。

LangChain 的发布比 ChatGPT 问世还要早一个月，从这个启动日期也可以看出创始人的眼光，占了先机的它迅速获得广泛关注和支持！

LangChain 在 Github 上的热度变化：

![image](https://img2024.cnblogs.com/blog/3706506/202612/3706506-20261215225332380-1366899015.png)

**简单概括：**

LangChain ≠ LLMs。LangChain 之于 LLMs，类似 Spring 之于 Java，Django 之于 Python。

顾名思义，LangChain 中的“Lang”是指 Language，即大语言模型，“Chain”即“链”，也就是将大模型与外部数据&各种组件连接成链，以此构建 AI 应用程序。

![9e811378-e5cd-47b1-f7c2-9829dc147b46](https://img2024.cnblogs.com/blog/3706506/202612/3706506-20261215224714680-558033883.png)

LangChain 作为大模型与应用间的中间层，可统一调用各类大模型、管理提示词与上下文，还能集成外部工具和数据源，快速搭建具备推理、行动能力的智能体。
核心定位三点：

1. **打通大模型与外部资源**：统一接口对接数据库、检索引擎、API、文件系统等；
2. **封装底层复杂逻辑**：抽象工具调用、记忆等能力，降低智能体开发难度；
3. **支撑多智能体协作**：依托 LangGraph 等生态，从单智能体拓展至多智能体协作，可构建工业级智能体。

