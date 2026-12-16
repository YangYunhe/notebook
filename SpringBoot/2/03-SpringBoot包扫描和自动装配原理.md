# 1. 包扫描原理

点击进入 @SpringBootApplication 注解，贴出来的源码中仅展示必要的注解

```java
@SpringBootConfiguration // 在点击这个注解
@EnableAutoConfiguration
@ComponentScan(excludeFilters = { @Filter(type = FilterType.CUSTOM, classes = TypeExcludeFilter.class),
		@Filter(type = FilterType.CUSTOM, classes = AutoConfigurationExcludeFilter.class) })
public @interface SpringBootApplication {...}

@Configuration // @Configuration表示这是一个配置类，点进去
public @interface SpringBootConfiguration {...}

@Component // @Component 说明也是容器中的一个组件
public @interface Configuration {...}
```

点击进入 @SpringBootApplication 注解：

```java
@SpringBootConfiguration
@EnableAutoConfiguration // 启用自动配置功能，点击
@ComponentScan(excludeFilters = { @Filter(type = FilterType.CUSTOM, classes = TypeExcludeFilter.class),
		@Filter(type = FilterType.CUSTOM, classes = AutoConfigurationExcludeFilter.class) })
public @interface SpringBootApplication {...}

@AutoConfigurationPackage // 自动扫描配置类包，点进去
@Import(AutoConfigurationImportSelector.class) // 给容器导入一些组件的选择器，导入一些默认配置
public @interface EnableAutoConfiguration {...}

@Import(AutoConfigurationPackages.Registrar.class)
// 导入 AutoConfigurationPackages.Registrar 类
// @Import 是 Spring 的底层注解，给容器导入一个组件
public @interface AutoConfigurationPackage {
    
    	static class Registrar implements ImportBeanDefinitionRegistrar, DeterminableImports {

		@Override
		public void registerBeanDefinitions(AnnotationMetadata metadata, BeanDefinitionRegistry registry) {
            // 下面这行代码打断点
			register(registry, new PackageImports(metadata).getPackageNames().toArray(new String[0]));
		}

		@Override
		public Set<Object> determineImports(AnnotationMetadata metadata) {
			return Collections.singleton(new PackageImports(metadata));
		}

	}
    
}
```

Debug 启动服务，右键选择 Evaluate Expression，计算 `new PackageImports(metadata).getPackageNames()` 的值，得到`com.arc.springboot`，正是启动类所在的包名。

![image](https://img2024.cnblogs.com/blog/3706506/202612/3706506-20261216212209428-984545136.png)

![image](https://img2024.cnblogs.com/blog/3706506/202612/3706506-20261216212402441-2049837085.png)

结论：将 @SpringBootApplication 标注的类所在的包及下面所有子包里的所有组件扫描到 Spring 容器。

# 2. 自动装配原理

关注 AutoConfigurationImportSelector 这个类：

```java
@AutoConfigurationPackage
@Import(AutoConfigurationImportSelector.class) // 查看 AutoConfigurationImportSelector 类
	public @interface EnableAutoConfiguration {
    	protected List<String> getCandidateConfigurations(AnnotationMetadata metadata, AnnotationAttributes attributes) {
		List<String> configurations = new ArrayList<>(
				SpringFactoriesLoader.loadFactoryNames(getSpringFactoriesLoaderFactoryClass(), getBeanClassLoader()));
		ImportCandidates.load(AutoConfiguration.class, getBeanClassLoader()).forEach(configurations::add);
		// 下面这行代码打断点
        Assert.notEmpty(configurations,
				"No auto configuration classes found in META-INF/spring.factories nor in META-INF/spring/org.springframework.boot.autoconfigure.AutoConfiguration.imports. If you "
						+ "are using a custom packaging, make sure that file is correct.");
		return configurations;
	}
    
}
```

Debug 启动服务，右键选择 Evaluate Expression，计算 `configurations` 的值：

![image](https://img2024.cnblogs.com/blog/3706506/202612/3706506-20261216213033346-559631090.png)

这些自动配置类给项目提供了一些组件和配置，有了自动配置就免除了手动编写配置文件，注入等等功能。

这些自动配置类在 spring boot autoconfigure 的 jar 包中进行了配置：

![image](https://img2024.cnblogs.com/blog/3706506/202612/3706506-20261216214231109-109388605.png)

 imports 这个文件中配置了引入哪些自动配置类，比如引入了 WebMvcAutoConfiguration 这个自动配置类，其中加载了 Web 相关的各种配置。

```java
public class WebMvcAutoConfiguration {

	/**
	 * The default Spring MVC view prefix.
	 */
	public static final String DEFAULT_PREFIX = "";

	/**
	 * The default Spring MVC view suffix.
	 */
	public static final String DEFAULT_SUFFIX = "";

	/**
	 * Instance of {@link PathPatternParser} shared across MVC and actuator configuration.
	 */
	public static final PathPatternParser pathPatternParser = new PathPatternParser();

	private static final String SERVLET_LOCATION = "/";

    ......
}
```

配置的默认值也是来自于 Jar 包下的两个配置文件：

![image](https://img2024.cnblogs.com/blog/3706506/202612/3706506-20261216215027637-1490158988.png)

