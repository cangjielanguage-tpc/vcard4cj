<div align="center">
<h1>vcard4cj</h1>
</div>

<p align="center">
<img alt="" src="https://img.shields.io/badge/release-v1.0.3-brightgreen" style="display: inline-block;" />
<img alt="" src="https://img.shields.io/badge/build-pass-brightgreen" style="display: inline-block;" />
<img alt="" src="https://img.shields.io/badge/cjc-v1.2.0-brightgreen" style="display: inline-block;" />
<img alt="" src="https://img.shields.io/badge/cjcov-92.4%25-brightgreen" style="display: inline-block;" />
<img alt="" src="https://img.shields.io/badge/project-open-brightgreen" style="display: inline-block;" />
</p>



## <img alt="" src="./doc/assets/readme-icon-introduction.png" style="display: inline-block;" width=3%/>介绍

vcard4cj库，主要用来解析VCard文件(vcf)

### 特性

- 🚀 saveToVCF
- 💪 readFromVCF

### 路线

<p align="center">
<img src="./doc/assets/milestone.png" width="100%" >
</p>



##    <img alt="" src="./doc/assets/readme-icon-framework.png" style="display: inline-block;" width=3%/> 架构


### 源码目录

```shell
.
├── README.md
├── doc
│   ├── assets       
│   ├── feature_api.md     
│   └── design.md  
├── src
│   ├── address_type.cj
|   ├── email_type.cj
|   ├── exception.cj
|   ├── media_utility.cj
|   ├── telephone_type.cj
|   ├── vcard_address.cj
|   ├── vcard_name.cj
|   └── vcard.cj
└── test   
|   ├── HLT
|   ├── LLT
|   └── UT
├── CHANGELOG.md
├── cjpm.toml
├── LICENSE
└── README.OPENSOURCE
```

- `doc`存放库的设计文档、使用文档、需求文档、LLT 用例覆盖报告
- `src`是库源码目录
- `test`存放 HLT 测试用例、LLT 自测用例和 UT 单元测试用例

### 接口说明

主要是核心类和成员函数说明,详情见 [feature_api](./doc/feature_api.md)

## <img alt="" src="./doc/assets/readme-icon-compile.png" style="display: inline-block;" width=3%/>使用说明

### 编译

#### Linux环境编译

```

git clone https://gitcode.com/Cangjie-TPC/vcard4cj.git  ---> 拉取代码
cd vcard4cj                              ---> 进入到vcard目录下
cjpm build -V  ---> 编译
```

#### Windows环境编译

```
git clone https://gitcode.com/Cangjie-TPC/vcard4cj.git  ---> 拉取代码
cd vcard4cj                              ---> 进入到vcard目录下
cjpm build -V   ---> 编译

cjc -O2  --import-path="${path-to-project}\target\release" -L ${path-to-project}\target\release\vcard4cj  -l vcard4cj  ${path-to-project}\test\HLT\vcard_001_test.cj  -o ${path-to-project}\test\HLT\vcard_001_test.cj.out --test    ---> HLT用例编译

```


### 功能示例

文件读取保存示例

```cangjie
main () {
    let vCard = VCard()
    vCard.addFormattedName("Darth Vader")
    vCard.addEmail(EmailType.X400, "xxx@xx.com")
    vCard.saveToVCF("${path}/newcard.vcf")
    vCard.readFromVCF("${path}/newcard.vcf")
    var vCardName = VCardName(familyName:"张",givenName:"三",setitionalNames:"小张",namePrefix:"",nameSuffix:"")

    vCard.addName(vCardName)
    let n = vCard.getName()
    println(vCard.getFormattedName())
    println(vCard.getEmail(EmailType.X400))
    println("familyName: ${n.getFamilyName()}")
    println("givenName:${n.getGivenName()}")
    println("setitionalNames: ${n.getSetitionalNames()}")
}
```
执行结果如下
```cangjie
Darth Vader
xxx@xx.com
familyName: 张
givenName:三
setitionalNames: 小张
```


## 约束与限制

在下述版本验证通过：

   | 编号 | 依赖构建工具      | 版本号         |
   | ---- | ----------------- | -------------- |
   | 1    | **cjc**           | v1.2.0 |
 	 


## 开源协议

本项目基于 [MIT License](./LICENSE)，请自由的享受和参与开源。

## 参与贡献

欢迎给我们提交PR，欢迎给我们提交Issue，欢迎参与任何形式的贡献。