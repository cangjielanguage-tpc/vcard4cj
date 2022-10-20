###  三方库设计说明

**1 需求场景分析**

用于解析和导入vcard文件(.vcf)的库。

**2 三方库对外提供的特性**

vcard文件的读取、写入

**3 License分析**

MIT License



| Permissions    | Limitations    |
| -------------- | -------------- |
| Commercial use | Trademark use  |
| Modification   | Liability      |
| Distribution   | Warranty       |
| Patent use     |                |
| Private use    |                |

**4 依赖分析**

主要依赖于标准库

**5 特性设计文档**

💡 VCard ，vcard信息的保存、读取、清空等。

| 成员变量               | 类型                                         | 默认值       | 作用描述                                     |
| ---------------------- | -------------------------------------------- | ------------ | -------------------------------------------- |
| content                | HasMap<String,String>                        | <"","">      | vcard中信息的承载的集合                      |
| **成员函数**           | **入参**                                     | **返回值**   | **作用描述**                                 |
| init                   | 无                                           | Unit         | 无参构造                                     |
| addFormattedName       | fn:String                                    | Unit         | 添加固定格式联系人姓名                       |
| addName                | name:VCardName                               | Unit         | 添加联系人姓名                               |
| addPhotograph          | path:String                                  | Unit         | 添加联系人照片                               |
| addBirthdate           | birthDate: Time                              | Unit         | 添加联系人生日                               |
| addAddress             | address: VCardAddress                        | Unit         | 添加联系人地址                               |
| aaddTelephoneNumber    | telType: TelephoneType,<br /> number: String | Unit         | 添加联系人手机号                             |
| addEmail               | mailType: EmailType, email: String           | Unit         | 添加联系人电子邮件                           |
| addMailer              | mailer: String                               | Unit         | 添加联系人邮件程序                           |
| addTimeZone            | timezone: String                             | Unit         | 添加联系人时区，格式为HHmm, 例如东八区为0800 |
| addGeographicPosition  | longitude: Float64, latitude: Float64        | Unit         | 添加联系人地理位置，参数是经纬度             |
| addOrganizationalTitle | title: String                                | Unit         | 添加联系人职业                               |
| addOrganizationalRole  | role: String                                 | Unit         | 添加联系人职位                               |
| addOrganizationalLogo  | path: String                                 | Unit         | 添加联系人公司/组织的logo                    |
| addOrganizationalName  | name!: String = ""                           | Unit         | 添加联系人公司/组织名称                      |
| getFormattedName       | 无                                           | Unit         | 获取联系人姓名                               |
| getName                | 无                                           | VCardName    | 获取联系人姓名                               |
| getPhotograph          | path!: String = "image.jpg"                  | Unit         | 获取联系人照片                               |
| getBirthdate           | 无                                           | Time         | 获取联系人生日                               |
| getAddress             | addressType: DeliveryType                    | VCardAddress | 获取联系人地址                               |
| getTelephoneNumber     | telType: TelephoneType                       | Unit         | 获取联系人联系方式                           |
| getEmail               | emailType: EmailType                         | Unit         | 获取联系人电子邮件                           |
| getName                | 无                                           | Unit         | 获取联系人电子邮件程序                       |
| getTimeZone            | 无                                           | Unit         | 获取联系人时区 HHmm                          |
| getGeographicPosition  | 无                                           | Unit         | 获取联系人地理位置                           |
| getOrganizationTitle   | 无                                           | Unit         | 获取联系人职业                               |
| getOrganizationRole    | 无                                           | Unit         | 获取联系人职位                               |
| getOrganizationLogo    | path!: String = "image.jpg"                  | Unit         | 获取联系人公司/组织LOGO                      |
| getOrganizationName    | 无                                           | Unit         | 获取联系人公司/组织名称                      |
| clear                  | 无                                           | Unit         | 清空联系人信息                               |
| saveToVCF              | path: String                                 | Unit         | 将联系人信息保存到VCard文件(.vcf)            |
| readFromVCF            | path: String                                 | Unit         | 从VCard文件(.vcf)中读取联系人信息            |
|                        |                                              |              |                                              |
|                        |                                              |              |                                              |

💡 VCardName 姓名格式设置。

| 成员变量        | 类型     | 默认值     | 作用描述         |
| --------------- | -------- | ---------- | ---------------- |
| familyName      | String   | ""         | 姓               |
| givenName       | String   | ""         | 名               |
| setitionalNames | String   | ""         | 别名             |
| namePrefix      | String   | ""         | 名称前缀         |
| nameSuffix      | String   | ""         | 名称后缀         |
| **成员函数**    | **入参** | **返回值** | **作用描述**     |
| init            |          | Unit       | 带参构造         |
| toString        | 无       | Unit       | 格式设置         |
| get&set方法     | 无       | Unit       | 变量的赋值和取值 |

💡 VCardAddress 地址格式设置。

| 成员变量          | 类型         | 默认值       | 作用描述         |
| ----------------- | ------------ | ------------ | ---------------- |
| addressType       | DeliveryType | DeliveryType | 地址类型         |
| postOfficeAddress | String       | ""           | 邮件地址         |
| extendedAddress   | String       | ""           | 扩展地址         |
| street            | String       | ""           | 街道             |
| locality          | String       | ""           | 地区             |
| region            | String       | ""           | 地区             |
| postalCode        | String       | ""           | 邮编             |
| country           | String       | ""           | 国家             |
| **成员函数**      | **入参**     | **返回值**   | **作用描述**     |
| init              |              | Unit         | 带参构造         |
| toString          | 无           | Unit         | 格式设置         |
| get&set方法       | 无           | Unit         | 变量的赋值和取值 |

💡 MediaUtility 图片的编码&解码。

| **成员函数**        | **入参**                                    | **返回值** | **作用描述**       |
| ------------------- | ------------------------------------------- | ---------- | ------------------ |
| encodeImageToBase64 | path: String                                | Unit       | 编码图片为Base64码 |
| decodeBase64ToImage | base64: String, path!: String = "image.jpg" | Unit       | 解码Base64码为图片 |

**展示示例**

文件保存读取示例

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


## 参考

参考项目：

- https://github.com/jeroendesloovere/vcard