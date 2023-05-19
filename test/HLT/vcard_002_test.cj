// 3rd_party_lib:vcard4cj/build/vcard4cj
// data_file:test002_008.vcf

package test

from std import unittest.*
from std import unittest.testmacro.*

from vcard4cj import vcard.*
from std import collection.*
from std import os.posix.*

@Test
public class VCardTestB {
    var path: String = getcwd()

    var stringA = "vCard Test"
    var stringB = "vCard Test 中文"
    var stringC = ""
    var stringD = None<String>
    var stringE = """
    第一行字符串
    第二行字符串"""
    var stringF = "#.!@#$%^&*()\"'<>?[]"

    // 方法:addName(name:VCardName) - name:VCardName - givenName: String
    @TestCase
	func vcard_test_004(): Unit {
        let vCard = VCard()
        let readCard = VCard()

        let nameA = VCardName(familyName:"", givenName:"", setitionalNames:"", namePrefix:"", nameSuffix:"")
        nameA.setGivenName(stringA)
        vCard.addName(nameA)
        vCard.saveToVCF("${path}/test002_008.vcf")
        readCard.readFromVCF("${path}/test002_008.vcf")
        let readNameA = readCard.getName()
        @Expect(readNameA.getGivenName(), stringA)

        vCard.clear()
        readCard.clear()

        let nameB = VCardName(familyName:"", givenName:"", setitionalNames:"", namePrefix:"", nameSuffix:"")
        nameB.setGivenName(stringB)
        vCard.addName(nameB)
        vCard.saveToVCF("${path}/test002_008.vcf")
        readCard.readFromVCF("${path}/test002_008.vcf")
        let readNameB = readCard.getName()
        @Expect(readNameB.getGivenName(), stringB)

        vCard.clear()
        readCard.clear()

        let nameC = VCardName(familyName:"", givenName:"", setitionalNames:"", namePrefix:"", nameSuffix:"")
        nameC.setGivenName(stringC)
        vCard.addName(nameC)
        vCard.saveToVCF("${path}/test002_008.vcf")
        readCard.readFromVCF("${path}/test002_008.vcf")
        let readNameC = readCard.getName()
        @Expect(readNameC.getGivenName(), stringC)

        vCard.clear()
        readCard.clear()

        // stringD 在编译的部分就会报错拦截

        let nameE = VCardName(familyName:"", givenName:"", setitionalNames:"", namePrefix:"", nameSuffix:"")
        nameE.setGivenName(stringE)
        vCard.addName(nameE)
        vCard.saveToVCF("${path}/test002_008.vcf")
        readCard.readFromVCF("${path}/test002_008.vcf")
        let readNameE = readCard.getName()
        @Expect(readNameE.getGivenName(), stringE)

        vCard.clear()
        readCard.clear()

        let nameF = VCardName(familyName:"", givenName:"", setitionalNames:"", namePrefix:"", nameSuffix:"")
        nameF.setGivenName(stringF)
        vCard.addName(nameF)
        vCard.saveToVCF("${path}/test002_008.vcf")
        readCard.readFromVCF("${path}/test002_008.vcf")
        let readNameF = readCard.getName()
        @Expect(readNameF.getGivenName(), stringF)
    }

    // 方法:addName(name:VCardName) - name:VCardName - setitionalNames: String
    @TestCase
	func vcard_test_005(): Unit {
        let vCard = VCard()
        let readCard = VCard()

        let nameA = VCardName(familyName:"", givenName:"", setitionalNames:"", namePrefix:"", nameSuffix:"")
        nameA.setSetitionalNames(stringA)
        vCard.addName(nameA)
        vCard.saveToVCF("${path}/test002_008.vcf")
        readCard.readFromVCF("${path}/test002_008.vcf")
        let readNameA = readCard.getName()
        @Expect(readNameA.getSetitionalNames(), stringA)

        vCard.clear()
        readCard.clear()

        let nameB = VCardName(familyName:"", givenName:"", setitionalNames:"", namePrefix:"", nameSuffix:"")
        nameB.setSetitionalNames(stringB)
        vCard.addName(nameB)
        vCard.saveToVCF("${path}/test002_008.vcf")
        readCard.readFromVCF("${path}/test002_008.vcf")
        let readNameB = readCard.getName()
        @Expect(readNameB.getSetitionalNames(), stringB)

        vCard.clear()
        readCard.clear()

        let nameC = VCardName(familyName:"", givenName:"", setitionalNames:"", namePrefix:"", nameSuffix:"")
        nameC.setSetitionalNames(stringC)
        vCard.addName(nameC)
        vCard.saveToVCF("${path}/test002_008.vcf")
        readCard.readFromVCF("${path}/test002_008.vcf")
        let readNameC = readCard.getName()
        @Expect(readNameC.getSetitionalNames(), stringC)

        vCard.clear()
        readCard.clear()

        // stringD 在编译的部分就会报错拦截

        let nameE = VCardName(familyName:"", givenName:"", setitionalNames:"", namePrefix:"", nameSuffix:"")
        nameE.setSetitionalNames(stringE)
        vCard.addName(nameE)
        vCard.saveToVCF("${path}/test002_008.vcf")
        readCard.readFromVCF("${path}/test002_008.vcf")
        let readNameE = readCard.getName()
        @Expect(readNameE.getSetitionalNames(), stringE)

        vCard.clear()
        readCard.clear()

        let nameF = VCardName(familyName:"", givenName:"", setitionalNames:"", namePrefix:"", nameSuffix:"")
        nameF.setSetitionalNames(stringF)
        vCard.addName(nameF)
        vCard.saveToVCF("${path}/test002_008.vcf")
        readCard.readFromVCF("${path}/test002_008.vcf")
        let readNameF = readCard.getName()
        @Expect(readNameF.getSetitionalNames(), stringF)
    }
}