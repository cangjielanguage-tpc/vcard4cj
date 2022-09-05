<p align="center">
<img src="./doc/assets/logo.png" width="30%" >
</p>

<p align="center">
<img alt="" src="https://badg.now.sh/badge/release/v0.0.1?color=green" style="display: inline-block;" />
<img alt="" src="https://badg.now.sh/badge/build/pass?color=green" style="display: inline-block;" />
<img alt="" src="https://badg.now.sh/badge/cjc/v0.28.4?color=green" style="display: inline-block;" />
<img alt="" src="https://badg.now.sh/badge/cjcov/90%25?color=green" style="display: inline-block;" />
<img alt="" src="https://badg.now.sh/badge/project/open?color=green" style="display: inline-block;" />
</p>



## <img alt="" src="./doc/assets/readme-icon-introduction.png" style="display: inline-block;" width=3%/>介绍

VCard库，主要用来解析VCard文件(vcf)

### 路线

<p align="center">
<img src="./doc/assets/milestone.png" width="100%" >
</p>



##    <img alt="" src="./doc/assets/readme-icon-framework.png" style="display: inline-block;" width=3%/> 软件架构

### 架构图

<p align="center">
<img src="./doc/assets/framework.png" width="60%" >
</p>

- 解析vcf文件

- 读写vcf文件

### 源码目录

```shell
.
├── README.md
├── doc
│   ├── assets     
│   ├── design.md  
│   ├── proposal.md
│   └── xxx_lib.md 
├── src
│   ├── address_type.cj
|   ├── email_type.cj
|   ├── media_utility.cj
|   ├── telephone_type.cj
|   ├── vcard_address.cj
|   ├── vcard_name.cj
|   └── vcard.cj
└── test   
    ├── HLT
    ├── LLT
    └── UT
```

- `doc`是库的设计文档、提案、库的使用文档
- `src`是库源码目录
- `test`是存放测试用例，包括HLT用例、LLT 用例和UT用例

### 接口说明

主要是核心类和成员函数说明

#### class vcard

##### func addName

添加联系人姓名

```cangjie
func addName(): Option
```

##### func addFormattedName

添加联系人姓名，与前者不同的是，这里添加的是固定格式的姓名

```cangjie
func addFormattedName(): Option
```

##### func addPhotograph

添加联系人照片，格式jpg

```cangjie
func addPhotograph(path: String): Option
```

##### func addBirthdate

添加联系人生日

```cangjie
func addBirthdate(birthDate: Time): Option
```

##### func addAddress

添加联系人地址
```cangjie
func addAddress(address: VCardAddress): Option
```

##### func addTelephoneNumber

添加联系人手机号，需指定类型```TelephoneType```，下同
```cangjie
func aaddTelephoneNumber(telType: TelephoneType, number: String) : Option
```

##### func addEmail

添加联系人电子邮件

```cangjie
func addEmail(mailType: EmailType, email: String): Option
```

##### func addMailer

添加联系人邮件程序

```cangjie
func addMailer(mailer: String): Option
```

##### func addTimeZone

添加联系人时区，格式为HHmm, 例如东八区为0800

```cangjie
func addTimeZone(timezone: String): Option
```

##### func addGeographicPosition

添加联系人地理位置，参数是经纬度

```cangjie
func addGeographicPosition(longitude: Float64, latitude: Float64): Option
```

##### func addOrganizationalTitle

添加联系人职业

```cangjie
func addOrganizationalTitle(title: String): Option
```

##### func addOrganizationalRole

添加联系人职位

```cangjie
func addOrganizationalRole(role: String): Option
```

##### func addOrganizationalLogo

添加联系人公司/组织的logo

```cangjie
func addOrganizationalLogo(path: String): Option
```

##### func funcaddOrganizationalName

添加联系人公司/组织名称

```cangjie
funcaddOrganizationalName(name!: String = "") : Option
```

##### func getFormattedName

获取联系人姓名

```cangjie
func getFormattedName(): Option
```

##### func getName

获取联系人姓名

```cangjie
func getName(): VCardName
```
##### func getName

获取联系人照片

```cangjie
func getPhotograph(path!: String = "image.jpg"): Unit
```
##### func getBirthdate

获取联系人生日

```cangjie
func getBirthdate(): Time
```
##### func getAddress

获取联系人地址

```cangjie
func  getAddress(addressType: DeliveryType)(): VCardName
```
##### func getTelephoneNumber

获取联系人联系方式

```cangjie
func getTelephoneNumber(telType: TelephoneType): Option
```
##### func getEmail

获取联系人电子邮件

```cangjie
func getEmail(emailType: EmailType): Option
```
##### func getMailer

获取联系人电子邮件程序

```cangjie
func getName(): Option
```
##### func getTimeZone

获取联系人时区 HHmm

```cangjie
func getTimeZone(): Option
```
##### func getGeographicPosition

获取联系人地理位置

```cangjie
func getGeographicPosition(): Option
```
##### func getOrganizationTitle

获取联系人职业

```cangjie
func getOrganizationTitle(): Option
```
##### func getOrganizationRole

获取联系人职位

```cangjie
func getOrganizationRole(): Option
```
##### func getOrganizationLogo

获取联系人公司/组织LOGO

```cangjie
func getOrganizationLogo(path!: String = "image.jpg"): Unit
```
##### func getOrganizationName

获取联系人公司/组织名称

```cangjie
func getOrganizationName(): Option
```
##### func clear

清空联系人信息

```cangjie
func clear(): Unit
```
##### func saveToVCF

将联系人信息保存到VCard文件(.vcf)

```cangjie
func saveToVCF(path: String): Unit
```

##### func readFromVCF

从VCard文件(.vcf)中读取联系人信息

```cangjie
func readFromVCF(path: String): Unit
```

## <img alt="" src="./doc/assets/readme-icon-compile.png" style="display: inline-block;" width=3%/>编译执行

### 编译

编译描述和具体shell命令

```shell
cpm update
cpm build
```

### xx示例

示例描述

```cangjie

main () {
    let vcard = VCard()
    vcard.addFormattedName("Darth Vader")
    vcard.saveToVCF("vader.vcf")
}
```

## <img alt="" src="./doc/assets/readme-icon-contribute.png" style="display: inline-block;" width=3%/>参与贡献

主要写参与贡献的人以及个人主页链接

[@bighuaji](https://gitee.com/bighuaji)
[@chinesebear](https://gitee.com/chinesebear)