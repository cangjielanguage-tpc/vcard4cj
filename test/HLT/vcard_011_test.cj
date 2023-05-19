// 3rd_party_lib:vcard4cj/build/vcard4cj
// data_file:test030_031.vcf

package test

from std import unittest.*
from std import unittest.testmacro.*

from vcard4cj import vcard.*
from std import collection.*
from std import os.posix.*

@Test
public class VCardTestK {
    var path: String = getcwd()
    
    var stringA = "vCard Test"
    var stringB = "vCard Test 中文"
    var stringC = ""
    var stringD = None<String>
    var stringE = """
    第一行字符串
    第二行字符串"""
    var stringF = "#.!@#$%^&*()\"'<>?[]"

    // 方法:func addTelephoneNumber(telType: TelephoneType, number: String) - number: String
    @TestCase
	func vcard_test_030(): Unit {
        let vCard = VCard()
        let readCard = VCard()

        vCard.addTelephoneNumber(TelephoneType.PREF, stringA)
        vCard.saveToVCF("${path}/test030_031.vcf")
        readCard.readFromVCF("${path}/test030_031.vcf")
        @Expect(readCard.getTelephoneNumber(TelephoneType.PREF), stringA)

        vCard.clear()
        readCard.clear()

        vCard.addTelephoneNumber(TelephoneType.PREF, stringB)
        vCard.saveToVCF("${path}/test030_031.vcf")
        readCard.readFromVCF("${path}/test030_031.vcf")
        @Expect(readCard.getTelephoneNumber(TelephoneType.PREF), stringB)

        vCard.clear()
        readCard.clear()

        vCard.addTelephoneNumber(TelephoneType.PREF, stringC)
        vCard.saveToVCF("${path}/test030_031.vcf")
        readCard.readFromVCF("${path}/test030_031.vcf")
        @Expect(readCard.getTelephoneNumber(TelephoneType.PREF), stringC)

        vCard.clear()
        readCard.clear()

        // stringD 在编译的部分就会报错拦截

        vCard.addTelephoneNumber(TelephoneType.PREF, stringF)
        vCard.saveToVCF("${path}/test030_031.vcf")
        readCard.readFromVCF("${path}/test030_031.vcf")
        @Expect(readCard.getTelephoneNumber(TelephoneType.PREF), stringF)

        vCard.clear()
        readCard.clear()

        vCard.addTelephoneNumber(TelephoneType.PREF, stringF)
        vCard.saveToVCF("${path}/test030_031.vcf")
        readCard.readFromVCF("${path}/test030_031.vcf")
        @Expect(readCard.getTelephoneNumber(TelephoneType.PREF), stringF)
    }

    // 方法:func aaddTelephoneNumber(telType: TelephoneType, number: String) - telType: TelephoneType
    @TestCase
	func vcard_test_031(): Unit {
        let vCard = VCard()
        let readCard = VCard()

        vCard.addTelephoneNumber(TelephoneType.PREF, stringA)
        vCard.saveToVCF("${path}/test030_031.vcf")
        readCard.readFromVCF("${path}/test030_031.vcf")
        @Expect(readCard.getTelephoneNumber(TelephoneType.PREF), stringA)

        vCard.clear()
        readCard.clear()

        vCard.addTelephoneNumber(TelephoneType.WORK, stringA)
        vCard.saveToVCF("${path}/test030_031.vcf")
        readCard.readFromVCF("${path}/test030_031.vcf")
        @Expect(readCard.getTelephoneNumber(TelephoneType.WORK), stringA)

        vCard.clear()
        readCard.clear()

        vCard.addTelephoneNumber(TelephoneType.HOME, stringA)
        vCard.saveToVCF("${path}/test030_031.vcf")
        readCard.readFromVCF("${path}/test030_031.vcf")
        @Expect(readCard.getTelephoneNumber(TelephoneType.HOME), stringA)

        vCard.clear()
        readCard.clear()

        vCard.addTelephoneNumber(TelephoneType.VOICE, stringA)
        vCard.saveToVCF("${path}/test030_031.vcf")
        readCard.readFromVCF("${path}/test030_031.vcf")
        @Expect(readCard.getTelephoneNumber(TelephoneType.VOICE), stringA)

        vCard.clear()
        readCard.clear()

        vCard.addTelephoneNumber(TelephoneType.FAX, stringA)
        vCard.saveToVCF("${path}/test030_031.vcf")
        readCard.readFromVCF("${path}/test030_031.vcf")
        @Expect(readCard.getTelephoneNumber(TelephoneType.FAX), stringA)

        vCard.clear()
        readCard.clear()

        vCard.addTelephoneNumber(TelephoneType.MSG, stringA)
        vCard.saveToVCF("${path}/test030_031.vcf")
        readCard.readFromVCF("${path}/test030_031.vcf")
        @Expect(readCard.getTelephoneNumber(TelephoneType.MSG), stringA)

        vCard.clear()
        readCard.clear()

        vCard.addTelephoneNumber(TelephoneType.CELL, stringA)
        vCard.saveToVCF("${path}/test030_031.vcf")
        readCard.readFromVCF("${path}/test030_031.vcf")
        @Expect(readCard.getTelephoneNumber(TelephoneType.CELL), stringA)

        vCard.clear()
        readCard.clear()

        vCard.addTelephoneNumber(TelephoneType.PAGER, stringA)
        vCard.saveToVCF("${path}/test030_031.vcf")
        readCard.readFromVCF("${path}/test030_031.vcf")
        @Expect(readCard.getTelephoneNumber(TelephoneType.PAGER), stringA)

        vCard.clear()
        readCard.clear()

        vCard.addTelephoneNumber(TelephoneType.BBS, stringA)
        vCard.saveToVCF("${path}/test030_031.vcf")
        readCard.readFromVCF("${path}/test030_031.vcf")
        @Expect(readCard.getTelephoneNumber(TelephoneType.BBS), stringA)

        vCard.clear()
        readCard.clear()

        vCard.addTelephoneNumber(TelephoneType.MODEM, stringA)
        vCard.saveToVCF("${path}/test030_031.vcf")
        readCard.readFromVCF("${path}/test030_031.vcf")
        @Expect(readCard.getTelephoneNumber(TelephoneType.MODEM), stringA)

        vCard.clear()
        readCard.clear()

        vCard.addTelephoneNumber(TelephoneType.CAR, stringA)
        vCard.saveToVCF("${path}/test030_031.vcf")
        readCard.readFromVCF("${path}/test030_031.vcf")
        @Expect(readCard.getTelephoneNumber(TelephoneType.CAR), stringA)

        vCard.clear()
        readCard.clear()

        vCard.addTelephoneNumber(TelephoneType.ISDN, stringA)
        vCard.saveToVCF("${path}/test030_031.vcf")
        readCard.readFromVCF("${path}/test030_031.vcf")
        @Expect(readCard.getTelephoneNumber(TelephoneType.ISDN), stringA)

        vCard.clear()
        readCard.clear()

        vCard.addTelephoneNumber(TelephoneType.VIDEO, stringA)
        vCard.saveToVCF("${path}/test030_031.vcf")
        readCard.readFromVCF("${path}/test030_031.vcf")
        @Expect(readCard.getTelephoneNumber(TelephoneType.VIDEO), stringA)
    }
}