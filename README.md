<div align="center">
<h1>vcard</h1>
</div>

<p align="center">
<img alt="" src="https://img.shields.io/badge/release-v0.0.1-brightgreen" style="display: inline-block;" />
<img alt="" src="https://img.shields.io/badge/build-pass-brightgreen" style="display: inline-block;" />
<img alt="" src="https://img.shields.io/badge/cjc-v0.35.6-brightgreen" style="display: inline-block;" />
<img alt="" src="https://img.shields.io/badge/cjcov-92.4%25-brightgreen" style="display: inline-block;" />
<img alt="" src="https://img.shields.io/badge/project-open-brightgreen" style="display: inline-block;" />
</p>



## <img alt="" src="./doc/assets/readme-icon-introduction.png" style="display: inline-block;" width=3%/>介绍

VCard库，主要用来解析VCard文件(vcf)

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
│   ├── cjov     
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
├── gitee_gate.cfg
├── LICENSE.txt
├── module.json
├── .gitignore
├── README.md
└── README.OpenSource
```

- `doc`存放库的设计文档、使用文档、需求文档、LLT 用例覆盖报告
- `src`是库源码目录
- `test`存放 HLT 测试用例、LLT 自测用例和 UT 单元测试用例

### 接口说明

主要是核心类和成员函数说明,详情见 [feature_api](./doc/feature_api.md)

## <img alt="" src="./doc/assets/readme-icon-compile.png" style="display: inline-block;" width=3%/>使用说明

### 编译

1. 本项目编译运行方式

   ```
   source cangjie/envsetup.sh;
   git clone https://gitee.com/HW-PLLab/vCard.git;
   git clone https://gitee.com/HW-PLLab/testJekins.git;
   cd vCard;
   cp -r ../testJekins/src/ci_test .;
   
   python3 ci_test/main.py build   ---> 编译
   python3 ci_test/main.py test;   ---> 执行 test/LLT 用例 
   ```

   test/LLT 用例书写参考：https://gitee.com/HW-PLLab/cangjie-library-pages/wikis 的门禁测试脚本使用方式

### 功能示例

文件保存示例

```cangjie
from std import time.*
from vcard import vcard.*
main () {
    let vcard = VCard()
    vcard.addFormattedName("Darth Vader")
    vCard.addEmail(EmailType.X400, "xxx@xx.com")
    vcard.saveToVCF("vader.vcf")
    vCard.readFromVCF("vader.vcf")
    var vCardName = VCardName(familyName:"张",givenName:"三",setitionalNames:"小张",namePrefix:"",nameSuffix:"")
    vCard.addName(vCardName)
    let n = vCard.getName()
    println(vCard.getFormattedName(FN))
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
familyName:张
givenName:三
setitionalNames:小张
```

文件读取示例

```
// DEPENDENCE: new_contact.vcf
// EXEC: cjc %import-path %L %l %f
// EXEC: ./main

main() {
let vCard = VCard()
vCard.readFromVCF("new_contact.vcf")
}
```



## <img alt="" src="./doc/assets/readme-icon-contribute.png" style="display: inline-block;" width=3%/>参与贡献

参与贡献

欢迎给我们提交PR，欢迎给我们提交Issue，欢迎参与任何形式的贡献。