## vcard api 文档

核心类api说明

VCard 类

读取&写入.vcf文件

```cangjie
//添加固定格式的联系人姓名
func addFormattedName(fn:String)

//添加联系人姓名
func addName(name:VCardName)

//添加联系人照片
func addPhotograph(path:String){
	//编辑图片
	let img = MediaUtility.encodeImageToBase64(path)
	//添加
	content.put("PHOTO;ENCODING=BASE64;TYPE=JPEG:", img)
}

//添加联系人生日
func addBirthdate(birthDate: Time){
	//设置时间格式
	 let dateTime = birthDate.toString("yyyyMMdd")
	 //添加
     content.put("BDAY:", dateTime)
}

//添加联系人地址
func addAddress(address: VCardAddress){
	content.put("ADR;" + address.getType() + ':', address.toString())
}

//添加联系人手机号，需指定类型TelephoneType，下同
func aaddTelephoneNumber(telType: TelephoneType, number: String){
}

//添加联系人电子邮件
func addEmail(mailType: EmailType, email: String)

//添加联系人邮件程序
func addMailer(mailer: String)

//添加联系人时区，格式为HHmm, 例如东八区为0800
func addTimeZone(timezone: String)

//添加联系人地理位置，参数是经纬度
func addGeographicPosition(longitude: Float64, latitude: Float64)

//添加联系人职业
func addOrganizationalTitle(title: String)

//添加联系人职位
func addOrganizationalRole(role: String)

//添加联系人公司/组织的logo
func addOrganizationalLogo(path: String)

//添加联系人公司/组织名称
funcaddOrganizationalName(name!: String = "")

//获取联系人姓名
func getFormattedName()

//获取联系人姓名
func getName(): VCardName

//获取联系人照片
func getPhotograph(path!: String = "image.jpg"): Unit

//获取联系人生日
func getBirthdate(): Time

//获取联系人地址
func  getAddress(addressType: DeliveryType)(): VCardName

//获取联系人联系方式
func getTelephoneNumber(telType: TelephoneType)

//获取联系人电子邮件
func getEmail(emailType: EmailType)

//获取联系人电子邮件程序
func getName()

//获取联系人时区 HHmm
func getTimeZone()

//获取联系人地理位置
func getGeographicPosition()

//获取联系人职业
func getOrganizationTitle()

//获取联系人职位
func getOrganizationRole()

//获取联系人公司/组织LOGO
func getOrganizationLogo(path!: String = "image.jpg"): Unit

//获取联系人公司/组织名称
func getOrganizationName()

//清空联系人信息
func clear(): Unit

//将联系人信息保存到VCard文件(.vcf)
func saveToVCF(path: String): Unit

//从VCard文件(.vcf)中读取联系人信息
func readFromVCF(path: String): Unit
```

VCardName 类

设置姓名格式



VCardAddress 类

设置地址格式



TelephoneType 枚举类

设置电话类型



MediaUtility 类

图片的编码&解码

```cangjie
//编码图片为Base64码
public static func encodeImageToBase64(path: String) {
        //创建文件
        let stream = File(path,AccessMode.ReadWrite, OpenMode.Open)
        //创建集合
        let bytes: Array<Byte>
        	//确定文件可读
            if (stream.canRead()) {
                //读取文件
                bytes = File.readFrom(path)
                stream.flush()
                stream.close()
                //转换成Base64编码字符串
                toBase64String(bytes)
            } else {
                throw Exception("Failed to Read the image")
            }
    }
    
    //解码Base64码为图片
    public static func decodeBase64ToImage(base64: String, path!: String = "image.jpg") {
    	//创建对象
        let bytes = fromBase64String(base64).getOrThrow()
        //创建文件
        let stream = File(path,AccessMode.ReadWrite, OpenMode.Create)
        	//确定文件可写入
            if (stream.canWrite()) {
            	//写入
                stream.write(bytes)
                stream.flush()
                stream.close()
            } else {
                throw Exception("Failed to save the image")
            }
    }
```

EmailType 枚举类

设置Email类型



DeliveryType 枚举类

设置地址类型

### 使用示例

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
