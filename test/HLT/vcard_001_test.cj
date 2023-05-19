// 3rd_party_lib:vcard4cj/build/vcard4cj
// data_file:test001.vcf
// data_file:test002_008.vcf

package test

from std import unittest.*
from std import unittest.testmacro.*

from std import collection.*
from std import os.posix.*
from vcard4cj import vcard.*

@Test
public class VCardTestA {
    var path: String = getcwd()

    var stringA = "vCard Test"
    var stringB = "vCard Test 中文"
    var stringC = ""
    var stringD = None<String>
    var stringE = """
    第一行字符串
    第二行字符串"""
    var stringF = "#.!@#$%^&*()\"'<>?[]"

    // 方法:addFormattedName(fn:String)
    @TestCase
	func vcard_test_001(): Unit {    
        let vCard = VCard()
        let readCard = VCard()

        vCard.addFormattedName(stringA)
        vCard.saveToVCF("${path}/test001.vcf")
        readCard.readFromVCF("${path}/test001.vcf")
        @Expect(readCard.getFormattedName(), stringA)

        vCard.clear()
        readCard.clear()

        vCard.addFormattedName(stringB)
        vCard.saveToVCF("${path}/test001.vcf")
        readCard.readFromVCF("${path}/test001.vcf")
        @Expect(readCard.getFormattedName(), stringB)

        vCard.clear()
        readCard.clear()

        vCard.addFormattedName(stringC)
        vCard.saveToVCF("${path}/test001.vcf")
        readCard.readFromVCF("${path}/test001.vcf")
        @Expect(readCard.getFormattedName(), stringC)

        vCard.clear()
        readCard.clear()

        // vCard.addFormattedName(stringD) // 在编译的部分就会报错拦截
        
        vCard.addFormattedName(stringE)
        vCard.saveToVCF("${path}/test001.vcf")
        readCard.readFromVCF("${path}/test001.vcf")
        @Expect(readCard.getFormattedName(), stringE)

        vCard.clear()
        readCard.clear()

        vCard.addFormattedName(stringF)
        vCard.saveToVCF("test001.vcf")
        readCard.readFromVCF("test001.vcf")
        @Expect(readCard.getFormattedName(), stringF)
    }

    // 方法:addName(name:VCardName) - name:VCardName - 不设置参数  
    @TestCase
	func vcard_test_002(): Unit {
        let vCard = VCard()

        let nameA = VCardName(familyName:"", givenName:"", setitionalNames:"", namePrefix:"", nameSuffix:"")
        vCard.addName(nameA)
        vCard.saveToVCF("${path}/test002_008.vcf")

        let readCard = VCard()
        readCard.readFromVCF("${path}/test002_008.vcf")
        let readName = readCard.getName()
        @Expect(readName.getFamilyName(), "")
        @Expect(readName.getGivenName(), "")
        @Expect(readName.getSetitionalNames(), "")
        @Expect(readName.getNamePrefix(), "")
        @Expect(readName.getNameSuffix(), "")
    }

    // 方法:addName(name:VCardName) - name:VCardName - familyName: String
    @TestCase
	func vcard_test_003(): Unit {
        let vCard = VCard()
        let readCard = VCard()

        let nameA = VCardName(familyName:"", givenName:"", setitionalNames:"", namePrefix:"", nameSuffix:"")
        nameA.setFamilyName(stringA)
        vCard.addName(nameA)
        vCard.saveToVCF("${path}/test002_008.vcf")
        readCard.readFromVCF("${path}/test002_008.vcf")
        let readNameA = readCard.getName()
        @Expect(readNameA.getFamilyName(), stringA)

        vCard.clear()
        readCard.clear()

        let nameB = VCardName(familyName:"", givenName:"", setitionalNames:"", namePrefix:"", nameSuffix:"")
        nameB.setFamilyName(stringB)
        vCard.addName(nameB)
        vCard.saveToVCF("${path}/test002_008.vcf")
        readCard.readFromVCF("${path}/test002_008.vcf")
        let readNameB = readCard.getName()
        @Expect(readNameB.getFamilyName(), stringB)

        vCard.clear()
        readCard.clear()

        let nameC = VCardName(familyName:"", givenName:"", setitionalNames:"", namePrefix:"", nameSuffix:"")
        nameC.setFamilyName(stringC)
        vCard.addName(nameC)
        vCard.saveToVCF("${path}/test002_008.vcf")
        readCard.readFromVCF("${path}/test002_008.vcf")
        let readNameC = readCard.getName()
        @Expect(readNameC.getFamilyName(), stringC)

        vCard.clear()
        readCard.clear()

        // stringD 在编译的部分就会报错拦截

        let nameE = VCardName(familyName:"", givenName:"", setitionalNames:"", namePrefix:"", nameSuffix:"")
        nameE.setFamilyName(stringE)
        vCard.addName(nameE)
        vCard.saveToVCF("${path}/test002_008.vcf")
        readCard.readFromVCF("${path}/test002_008.vcf")
        let readNameE = readCard.getName()
        @Expect(readNameE.getFamilyName(), stringE)

        vCard.clear()
        readCard.clear()

        let nameF = VCardName(familyName:"", givenName:"", setitionalNames:"", namePrefix:"", nameSuffix:"")
        nameF.setFamilyName(stringF)
        vCard.addName(nameF)
        vCard.saveToVCF("${path}/test002_008.vcf")
        readCard.readFromVCF("${path}/test002_008.vcf")
        let readNameF = readCard.getName()
        @Expect(readNameF.getFamilyName(), stringF)
    }
}