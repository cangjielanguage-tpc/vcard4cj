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

```cj
/*
 * 从VCard文件(.vcf)中读取联系人信息
 *
 * 参数 path - 需要解析的文件路径
 */
func readFromVCF(path: String): Unit
```

//将联系人信息保存到VCard文件(.vcf)

func saveToVCF(path: String): Unit

#### 1.2 解析和修改.vcf文件

##### 1.2.1 主要接口

使用set方法对文件数据修改

```cj
/*
 * 将联系人信息保存到VCard文件(.vcf)
 *
 * 参数 path - 保存文件路径
 */
func saveToVCF(path: String): Unit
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

```cj
/*
 * 将联系人信息保存到VCard文件(.vcf)
 *
 * 参数 path - 保存文件路径
 */
func saveToVCF(path: String): Unit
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
