// 3rd_party_lib:vcard4cj/build/vcard4cj
// data_file:test002_008.vcf

package test

from std import unittest.*
from std import unittest.testmacro.*

from vcard4cj import vcard.*
from std import collection.*
from std import os.posix.*

@Test
public class VCardTestC {
    var path: String = getcwd()
    
    var stringA = "vCard Test"
    var stringB = "vCard Test 中文"
    var stringC = ""
    var stringD = None<String>
    var stringE = """
    第一行字符串
    第二行字符串"""
    var stringF = "#.!@#$%^&*()\"'<>?[]"

    // 方法:addName(name:VCardName) - name:VCardName - namePrefix: String
    @TestCase
	func vcard_test_006(): Unit {
        let vCard = VCard()
        let readCard = VCard()

        let nameA = VCardName(familyName:"", givenName:"", setitionalNames:"", namePrefix:"", nameSuffix:"")
        nameA.setNamePrefix(stringA)
        vCard.addName(nameA)
        vCard.saveToVCF("${path}/test002_008.vcf")
        readCard.readFromVCF("${path}/test002_008.vcf")
        let readNameA = readCard.getName()
        @Expect(readNameA.getNamePrefix(), stringA)

        vCard.clear()
        readCard.clear()

        let nameB = VCardName(familyName:"", givenName:"", setitionalNames:"", namePrefix:"", nameSuffix:"")
        nameB.setNamePrefix(stringB)
        vCard.addName(nameB)
        vCard.saveToVCF("${path}/test002_008.vcf")
        readCard.readFromVCF("${path}/test002_008.vcf")
        let readNameB = readCard.getName()
        @Expect(readNameB.getNamePrefix(), stringB)

        vCard.clear()
        readCard.clear()

        let nameC = VCardName(familyName:"", givenName:"", setitionalNames:"", namePrefix:"", nameSuffix:"")
        nameC.setNamePrefix(stringC)
        vCard.addName(nameC)
        vCard.saveToVCF("${path}/test002_008.vcf")
        readCard.readFromVCF("${path}/test002_008.vcf")
        let readNameC = readCard.getName()
        @Expect(readNameC.getNamePrefix(), stringC)

        vCard.clear()
        readCard.clear()

        // stringD 在编译的部分就会报错拦截

        let nameE = VCardName(familyName:"", givenName:"", setitionalNames:"", namePrefix:"", nameSuffix:"")
        nameE.setNamePrefix(stringE)
        vCard.addName(nameE)
        vCard.saveToVCF("${path}/test002_008.vcf")
        readCard.readFromVCF("${path}/test002_008.vcf")
        let readNameE = readCard.getName()
        @Expect(readNameE.getNamePrefix(), stringE)

        vCard.clear()
        readCard.clear()

        let nameF = VCardName(familyName:"", givenName:"", setitionalNames:"", namePrefix:"", nameSuffix:"")
        nameF.setNamePrefix(stringF)
        vCard.addName(nameF)
        vCard.saveToVCF("${path}/test002_008.vcf")
        readCard.readFromVCF("${path}/test002_008.vcf")
        let readNameF = readCard.getName()
        @Expect(readNameF.getNamePrefix(), stringF)
    }

    // 方法:addName(name:VCardName) - name:VCardName - nameSuffix: String
    @TestCase
	func vcard_test_007(): Unit {
        let vCard = VCard()
        let readCard = VCard()

        let nameA = VCardName(familyName:"", givenName:"", setitionalNames:"", namePrefix:"", nameSuffix:"")
        nameA.setNameSuffix(stringA)
        vCard.addName(nameA)
        vCard.saveToVCF("${path}/test002_008.vcf")
        readCard.readFromVCF("${path}/test002_008.vcf")
        let readNameA = readCard.getName()
        @Expect(readNameA.getNameSuffix(), stringA)

        vCard.clear()
        readCard.clear()

        let nameB = VCardName(familyName:"", givenName:"", setitionalNames:"", namePrefix:"", nameSuffix:"")
        nameB.setNameSuffix(stringB)
        vCard.addName(nameB)
        vCard.saveToVCF("${path}/test002_008.vcf")
        readCard.readFromVCF("${path}/test002_008.vcf")
        let readNameB = readCard.getName()
        @Expect(readNameB.getNameSuffix(), stringB)

        vCard.clear()
        readCard.clear()

        let nameC = VCardName(familyName:"", givenName:"", setitionalNames:"", namePrefix:"", nameSuffix:"")
        nameC.setNameSuffix(stringC)
        vCard.addName(nameC)
        vCard.saveToVCF("${path}/test002_008.vcf")
        readCard.readFromVCF("${path}/test002_008.vcf")
        let readNameC = readCard.getName()
        @Expect(readNameC.getNameSuffix(), stringC)

        vCard.clear()
        readCard.clear()

        // stringD 在编译的部分就会报错拦截

        let nameE = VCardName(familyName:"", givenName:"", setitionalNames:"", namePrefix:"", nameSuffix:"")
        nameE.setNameSuffix(stringE)
        vCard.addName(nameE)
        vCard.saveToVCF("${path}/test002_008.vcf")
        readCard.readFromVCF("${path}/test002_008.vcf")
        let readNameE = readCard.getName()
        @Expect(readNameE.getNameSuffix(), stringE)

        vCard.clear()
        readCard.clear()

        let nameF = VCardName(familyName:"", givenName:"", setitionalNames:"", namePrefix:"", nameSuffix:"")
        nameF.setNameSuffix(stringF)
        vCard.addName(nameF)
        vCard.saveToVCF("${path}/test002_008.vcf")
        readCard.readFromVCF("${path}/test002_008.vcf")
        let readNameF = readCard.getName()
        @Expect(readNameF.getNameSuffix(), stringF)
    }
}