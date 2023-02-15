## vcard 库

### 介绍

### 1. 提供vcf文件解析功能

前置条件：NA 
场景：
1. OHOS， Linux， windows平台下可读取、修改 vcf文件
2. 约束：
3. 性能：NA
4. 可靠性： NA

#### 1.1   读取.vcf文件

##### 1.1.1 主要接口

从VCard文件(.vcf)中读取联系人信息

```cangjie
/*
 * 从VCard文件(.vcf)中读取联系人信息
 *
 * 参数 path - 需要解析的文件路径
 */
func readFromVCF(path: String): Unit
```

##### 1.1.2 相关接口

```cnagjie
vcard 类

/*
 * 获取制定格式的联系人姓名
 * 
 * 返回值 制定格式的 String类型联系人姓名
 */
public func getFormattedName()

/*
 * 获取联系人姓名
 *
 * 返回值 VCardName - 联系人名称 
 */
public func getName(): VCardName

/*
 * 获取联系人照片
 * 参数path - String照片存放地址，默认为"image.jpg"
 *
 * 返回值 联系人照片
 */
public func getPhotograph(path!: String = "image.jpg")

/*
 * 获取联系人生日
 * 返回值 Time - 实际时间 
 *
 * 返回值 联系人生日
 */
public func getBirthdate(): Time

/*
 * 获取联系人地址
 * 参数 addressType - DeliveryType格式的地址类型
 *
 * 返回值 VCardAddress 类型的联系人地址
 */
public func  getAddress(addressType: DeliveryType)(): VCardAddress

/*
 * 获取联系人电话号码
 * 参数 telType - TelephoneType格式的电话号码类型
 *
 * 返回值 String 类型的联系人电话号码
 */
public func getTelephoneNumber(telType: TelephoneType)

/*
 * 获取联系人电子邮件
 * 参数 emailType - EmailType格式的电子邮件类型
 *
 * 返回值 String 类型的联系人电子邮件
 */
public func getEmail(emailType: EmailType)

/*
 * 获取联系人电子邮件程序
 *
 * 返回值 String 类型的联系人电子邮件程序
 */
public func getMailer()

/*
 * 获取联系人时区 HHmm
 *
 * 返回值 String 类型的联系人时区
 */
public func getTimeZone()

/*
 * 获取联系人地理位置
 *
 * 返回值 String 类型的联系人地理位置
 */
public func getGeographicPosition()

/*
 * 获取联系人职业
 *
 * 返回值 String 类型的联系人职业
 */
public func getOrganizationTitle()

/*
 * 获取联系人职位
 *
 * 返回值 String 类型的联系人职位
 */
public func getOrganizationRole()

/*
 * 获取联系人公司/组织LOGO
 * 参数path - String类型的logo存放地址
 *
 * 返回值 String 类型的联系人公司/组织LOGO
 */
public func getOrganizationLogo(path!: String = "image.jpg")

/*
 * 获取联系人公司/组织名称
 *
 * 返回值 String 类型的联系人公司/组织名称
 */
public func getOrganizationName()

```



#### 1.2 解析和修改.vcf文件

##### 1.2.1 主要接口

使用set方法对文件数据修改

```cangjie
/*
 * 将联系人信息保存到VCard文件(.vcf)
 *
 * 参数 path - 保存文件路径
 */
func saveToVCF(path: String): Unit
```

##### 1.2.2 相关接口

```cangjie
vcard 类
/*
 * 清空联系人信息
 */
public func clear()
```



### 2. 提供生成vcf文件功能

前置条件：NA 
场景：

1. OHOS， Linux， windows平台下可将结构话的数据生成 vcf文件
2. 约束：
3. 性能：NA
4. 可靠性： NA

#### 2.1   生成.vcf文件

##### 2.1.1 主要接口

```cangjie
/*
 * 将联系人信息保存到VCard文件(.vcf)
 *
 * 参数 path - 保存文件路径
 */
func saveToVCF(path: String): Unit
```

##### 2.1.2 相关接口

```cangjie
vcard 类

public class VCard {
/*
 * 构造函数
 */
public init()

/*
 * 添加固定格式的联系人姓名
 *
 * 参数 fn - 要添加的联系人姓名
 */
public func addFormattedName(fn:String)

/*
 * 添加联系人姓名
 *
 * 参数 name - 初始化VCardName，写入姓名信息
 */
public func addName(name:VCardName)

/*
 * 添加联系人照片
 *
 * 参数 path - String类型照片地址
 */
public func addPhotograph(path:String){
}

/*
 * 添加联系人生日
 *
 * 参数 birthDate - Time
 */
public func addBirthdate(birthDate: Time){
}

/*
 * 添加联系人地址
 *
 * 参数 address - 初始化VCardAddress，写入地址信息
 */
public func addAddress(address: VCardAddress){
}

/*
 * 添加联系人电话号码
 *
 * 参数 telType - 初始化TelephoneType，写入电话类型
 * 参数 number -  String类型电话号码
 */
public func addTelephoneNumber(telType: TelephoneType, number: String){
}

/*
 * 添加联系人电子邮件
 *
 * 参数 mailType - 初始化EmailType，写入邮件类型
 * 参数 email -  String类型电子邮件
 */
public func addEmail(mailType: EmailType, email: String)

/*
 * 添加联系人邮件程序
 *
 * 参数 mailer -  String类型邮件程序
 */
public func addMailer(mailer: String)

/*
 * 添加联系人时区，格式为HHmm, 例如东八区为0800
 *
 * 参数 timezone -  String类型时区
 */
public func addTimeZone(timezone: String)

/*
 * 添加联系人地理位置，参数是经纬度
 *
 * 参数 longitude -  Float64类型经度
 * 参数 latitude -   Float64类型纬度
 */
public func addGeographicPosition(longitude: Float64, latitude: Float64)

/*
 * 添加联系人职业
 *
 * 参数 title -  String类型职业
 */
public func addOrganizationalTitle(title: String)

/*
 * 添加联系人职位
 *
 * 参数 role -  String类型职位
 */
public func addOrganizationalRole(role: String)

/*
 * 添加联系人公司/组织的logo
 *
 * 参数 path -  String的logo地址
 */
public func addOrganizationalLogo(path: String)

/*
 * 添加联系人公司/组织名称
 *
 * 参数 name -  String公司/组织名称，默认为""
 */
public funcaddOrganizationalName(name!: String = "")
}


VCardName 类 设置姓名格式

public class VCardName <: ToString {
/*
 * 构造函数
 * 参数 familyName - String类型的姓氏
 * 参数 givenName - String类型的名字
 * 参数 setitionalNames - String类型的系列名称
 * 参数 namePrefix - String类型名称前缀
 * 参数 nameSuffix - String类型名称后缀
 */
public init(
        familyName!: String = "",
        givenName!: String = "",
        setitionalNames!: String = "",
        namePrefix!: String = "",
        nameSuffix!: String = ""
    )
/*
 * toString方法，获取具体名称
 * 返回值 String 类型的名称
 */
public override func toString()

/*
 * 设置姓氏
 * 参数 familyName - String类型的姓氏
 */
public func setFamilyName(familyName: String) 

/*
 * 设置名字
 * 参数 givenName - String类型的姓氏
 */
public func setGivenName(givenName: String) 

/*
 * 设置系列名称
 * 参数 setitionalNames - String类型的系列名称
 */
public func setSetitionalNames(setitionalNames: String)

/*
 * 设置名称前缀
 * 参数 namePrefix - String类型名称前缀
 */
public func setNamePrefix(namePrefix: String)

/*
 * 设置名称后缀
 * 参数 nameSuffix - String类型名称后缀
 */
public func setNameSuffix(nameSuffix: String)

/*
 * 获取姓氏
 * 返回值 String类型的姓氏
 */
public func getFamilyName()

/*
 * 获取名字
 * 返回值 String类型的名字
 */
public func getGivenName()

/*
 * 获取系列名称
 * 返回值 String类型的系列名称
 */
public func getSetitionalNames()

/*
 * 获取姓名前缀
 * 返回值 String类型的名称前缀
 */
public func getNamePrefix()

/*
 * 获取姓名后缀
 * 返回值 String类型的名称后缀
 */
public func getNameSuffix()
}


VCardAddress 类 设置地址格式

public class VCardAddress <: ToString {
/*
 * 构造函数
 * 参数 addressType - DeliveryType格式的地址类型，默认为 ""
 * 参数 postOfficeAddress - String类型的邮局地址，默认为 ""
 * 参数 extendedAddress - String类型的扩展地址，默认为 ""
 * 参数 street - String类型的街道名称，默认为 ""
 * 参数 locality - String类型的地区名称，默认为 ""
 * 参数 region - String类型的区域名称，默认为 ""
 * 参数 postalCode - String类型的邮政编码，默认为 ""
 * 参数 country - String类型的国家名，默认为 ""
 */
public init(
        addressType: DeliveryType,
        postOfficeAddress!: String = "",
        extendedAddress!: String = "",
        street!: String = "",
        locality!: String = "",
        region!: String = "",
        postalCode!: String = "",
        country!: String = ""
    ) 
/*
 * 获取地址类别
 * 返回值 地址类别
 */
public func getType()

/*
 * toString方法，获取具体地址
 * 返回值 String类型的地址
 */
public override func toString()

/*
 * 添加地址类型
 * 参数 addressType - DeliveryType 枚举值
 */
public func setAddressType(addressType: DeliveryType)

/*
 * 添加邮局地址
 * 参数 postOfficeAddress - String 类型的邮局地址
 */
public func setPostOfficeAddress(postOfficeAddress: String)

/*
 * 添加扩展地址
 * 参数 extendedAddress - String 类型的扩展地址
 */
public func setExtendedAddress(extendedAddress: String)

/*
 * 添加街道名称
 * 参数 street - String 类型的街道名称
 */
public func setStreet(street: String)

/*
 * 添加地区名称
 * 参数 locality - String 类型的地区名称
 */
public func setLocality(locality: String) 

/*
 * 添加区域名称
 * 参数 region - String 类型的区域名称
 */
public func setRegion(region: String)

/*
 * 添加邮政编码
 * 参数 postalCode - String 类型的邮政编码
 */
public func setPostalCode(postalCode: String)

/*
 * 添加国家名
 * 参数 country - String 类型的国家名
 */
public func setCountry(country: String)

/*
 * 获取地址类别
 * 返回值 addressType 类型的地址类别
 */
 public func getAddressType()
 
 /*
 * 获取邮局地址
 * 返回值 String 类型的邮局地址
 */
 public func getPostOfficeAddress()
 
 /*
 * 获取扩展地址
 * 返回值 String 类型的扩展地址
 */
 public func getExtendedAddress()
 
 /*
 * 获取街道名称
 * 返回值 String 类型的街道名称
 */
 public func getStreet()
 
 /*
 * 获取地区名称
 * 返回值 String 类型的地区名称
 */
 public func getLocality()
 
 /*
 * 获取区域名称
 * 返回值 String 类型的区域名称
 */
 public func getRegion()
 
 /*
 * 获取邮政编码
 * 返回值 String 类型的邮政编码
 */
 public func getPostalCode()
 
 /*
 * 国家名称
 * 返回值 String 类型的国家名称
 */
 public func getCountry()

}

    
TelephoneType 枚举类 设置电话类型

public enum TelephoneType <: ToString {
PREF | WORK | HOME | VOICE | FAX | MSG | CELL | PAGER | BBS | MODEM | CAR | ISDN | VIDEO
/*
 * toString方法，获取电话类型
 * 返回值 String类型的电话类型
 */
public override func toString()
}


MediaUtility 类 图片的编码&解码

public class MediaUtility {
/*
 * 将图片编码为Base64码，静态方法
 * 参数 path - String类型的图片地址
 * 返回值 String 类型的base64码
 */
public static func encodeImageToBase64(path: String):String 
    
/*
 * 解码Base64码为图片，静态方法
 * 参数 base64 - String类型的base64码
 * 参数 path - String类型的图片保存地址，默认为"image.jpg"
 */
public static func decodeBase64ToImage(base64: String, path!: String = "image.jpg") 
}



EmailType 枚举类 设置Email类型
public enum EmailType <: ToString {
AOL | AppleLink | ATTMail | CIS | EWorld | INTERNET | IBMMail | MCIMail | POWERSHARE | PRODIGY | TLX | X400
/*
 * toString方法，获取邮件类型
 * 返回值 String类型的邮件类型
 */
public override func toString()
}


DeliveryType 枚举类 设置地址类型
public enum DeliveryType <: ToString {
| DOM | INTL | POSTAL | PARCEL | HOME | WORK
/*
 * toString方法，获取地址类型
 * 返回值 String类型的地址类型
 */
public override func toString()
}


ReadException 类 抛出读取异常

public class ReadException <: Exception {
/*
 * 构造方法
 */
public init()
/*
 * 带参构造
 * 参数 string - String类型的异常提示
 */
public init(string: String)
}


WriteException 类 抛出写入异常

public class WriteException <: Exception {
/*
 * 构造方法
 */
public init()
/*
 * 带参构造
 * 参数 string - String类型的异常提示
 */
public init(string: String)
}

```



###### 示例

文档保存和读取示例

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
