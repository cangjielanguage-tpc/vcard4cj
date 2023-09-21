// 3rd_party_lib:vcard4cj/build/vcard4cj
// data_file:test002_008.vcf
// data_file:test009.vcf
// data_file:test010.vcf
// data_file:test011.vcf
// data_file:test012.vcf

package test

from std import unittest.*
from std import unittest.testmacro.*

from vcard4cj import vcard.*
from std import time.*
from std import collection.*
from std import os.posix.*

@Test
public class VCardTestD {
    var path: String = getcwd()
    
    var stringA = "vCard Test"
    var stringB = "vCard Test 中文"
    var stringC = ""
    var stringD = None<String>
    var stringE = """
    第一行字符串
    第二行字符串"""
    var stringF = "#.!@#$%^&*()\"'<>?[]"

    // 方法:addName(name:VCardName) - name:VCardName - 正常设置每个参数
    @TestCase
	func vcard_test_008(): Unit {
        let nameA = VCardName(familyName:"", givenName:"", setitionalNames:"", namePrefix:"", nameSuffix:"")
        nameA.setFamilyName("vCard Test familyName")
        nameA.setGivenName("vCard Test 中文 givenName")
        nameA.setSetitionalNames("vCard Test setitionalNames")
        nameA.setNamePrefix("vCard Test namePrefix 中文")
        nameA.setNameSuffix("vCard Test nameSuffix 中文")

        let vCard = VCard()
        vCard.addName(nameA)
        vCard.saveToVCF("${path}/test002_008.vcf")

        let readCard = VCard()
        readCard.readFromVCF("${path}/test002_008.vcf")
        let readName = readCard.getName()
        @Expect(readName.getFamilyName(), "vCard Test familyName")
        @Expect(readName.getGivenName(), "vCard Test 中文 givenName")
        @Expect(readName.getSetitionalNames(), "vCard Test setitionalNames")
        @Expect(readName.getNamePrefix(), "vCard Test namePrefix 中文")
        @Expect(readName.getNameSuffix(), "vCard Test nameSuffix 中文")
    }

    // 方法:addBirthdate(birthDate: Time) - birthDate: Time - Time 构造 init(s: Int64, ns: Int64) s 表示 unix 时间的秒部分, ns 表示 unix 时间的纳秒部分, unix 就是时间戳
    @TestCase
	func vcard_test_009(): Unit {
        let vCard = VCard()
        let readCard = VCard()

        let dateA = DateTime.now()
        vCard.addBirthdate(dateA)
        vCard.saveToVCF("${path}/test009.vcf") // 注意,目前只保存 年 月 日
        readCard.readFromVCF("${path}/test009.vcf")
        @Expect(readCard.getBirthdate().year, dateA.year)
        @Expect(readCard.getBirthdate().monthValue, dateA.monthValue)
        @Expect(readCard.getBirthdate().dayOfMonth, dateA.dayOfMonth)
        
        //let dateB = None<Time>
        //vCard.addBirthdate(dateB) // 在编译的部分就会报错拦截
    }

    // 方法: addOrganizationalTitle(title: String) - title: String
    @TestCase
	func vcard_test_010(): Unit {
        let vCard = VCard()
        let readCard = VCard()

        vCard.addOrganizationalTitle(stringA)
        vCard.saveToVCF("${path}/test010.vcf")
        readCard.readFromVCF("${path}/test010.vcf")
        @Expect(readCard.getOrganizationTitle(), stringA)

        vCard.clear()
        readCard.clear()

        vCard.addOrganizationalTitle(stringB)
        vCard.saveToVCF("${path}/test010.vcf")
        readCard.readFromVCF("${path}/test010.vcf")
        @Expect(readCard.getOrganizationTitle(), stringB)

        vCard.clear()
        readCard.clear()

        vCard.addOrganizationalTitle(stringC)
        vCard.saveToVCF("${path}/test010.vcf")
        readCard.readFromVCF("${path}/test010.vcf")
        @Expect(readCard.getOrganizationTitle(), stringC)

        vCard.clear()
        readCard.clear()

        //vCard.addOrganizationalTitle(stringD) // 在编译的部分就会报错拦截
        
        vCard.addOrganizationalTitle(stringE)
        vCard.saveToVCF("${path}/test010.vcf")
        readCard.readFromVCF("${path}/test010.vcf")
        @Expect(readCard.getOrganizationTitle(), stringE)
        
        vCard.clear()
        readCard.clear()

        vCard.addOrganizationalTitle(stringF)
        vCard.saveToVCF("${path}/test010.vcf")
        readCard.readFromVCF("${path}/test010.vcf")
        @Expect(readCard.getOrganizationTitle(), stringF)
    }

    // 方法: addOrganizationalRole(role: String) - role: String
    @TestCase
	func vcard_test_011(): Unit {
        let vCard = VCard()
        let readCard = VCard()

        vCard.addOrganizationalRole(stringA)
        vCard.saveToVCF("${path}/test011.vcf")
        readCard.readFromVCF("${path}/test011.vcf")
        @Expect(readCard.getOrganizationRole(), stringA)

        vCard.clear()
        readCard.clear()

        vCard.addOrganizationalRole(stringB)
        vCard.saveToVCF("${path}/test011.vcf")
        readCard.readFromVCF("${path}/test011.vcf")
        @Expect(readCard.getOrganizationRole(), stringB)

        vCard.clear()
        readCard.clear()

        vCard.addOrganizationalRole(stringC)
        vCard.saveToVCF("${path}/test011.vcf")
        readCard.readFromVCF("${path}/test011.vcf")
        @Expect(readCard.getOrganizationRole(), stringC)

        vCard.clear()
        readCard.clear()

        //vCard.addOrganizationalRole(stringD)// 在编译的部分就会报错拦截

        vCard.addOrganizationalRole(stringE)
        vCard.saveToVCF("${path}/test011.vcf")
        readCard.readFromVCF("${path}/test011.vcf")
        @Expect(readCard.getOrganizationRole(), stringE)

        vCard.clear()
        readCard.clear()

        vCard.addOrganizationalRole(stringF)
        vCard.saveToVCF("${path}/test011.vcf")
        readCard.readFromVCF("${path}/test011.vcf")
        @Expect(readCard.getOrganizationRole(), stringF)
    }

    // 方法: addOrganizationalName(name!: String = "") - name!: String = ""
    @TestCase
	func vcard_test_012(): Unit {
        let vCard = VCard()
        let readCard = VCard()

        vCard.addOrganizationalName(stringA)
        vCard.saveToVCF("${path}/test012.vcf")
        readCard.readFromVCF("${path}/test012.vcf")
        @Expect(readCard.getOrganizationName(), stringA)

        vCard.clear()
        readCard.clear()

        vCard.addOrganizationalName(stringB)
        vCard.saveToVCF("${path}/test012.vcf")
        readCard.readFromVCF("${path}/test012.vcf")
        @Expect(readCard.getOrganizationName(), stringB)

        vCard.clear()
        readCard.clear()

        vCard.addOrganizationalName(stringC)
        vCard.saveToVCF("${path}/test012.vcf")
        readCard.readFromVCF("${path}/test012.vcf")
        @Expect(readCard.getOrganizationName(), stringC)

        vCard.clear()
        readCard.clear()

        //vCard.addOrganizationalName(stringD) // 在编译的部分就会报错拦截

        vCard.addOrganizationalName(stringE)
        vCard.saveToVCF("${path}/test012.vcf")
        readCard.readFromVCF("${path}/test012.vcf")
        @Expect(readCard.getOrganizationName(), stringE)

        vCard.clear()
        readCard.clear()

        vCard.addOrganizationalName(stringF)
        vCard.saveToVCF("${path}/test012.vcf")
        readCard.readFromVCF("${path}/test012.vcf")
        @Expect(readCard.getOrganizationName(), stringF)
    }
}