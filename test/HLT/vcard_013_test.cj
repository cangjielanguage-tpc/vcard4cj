// 3rd_party_lib:vcard4cj/build/vcard4cj
// data_file:test035.vcf
// data_file:test036_037.vcf
// data_file:test036_037_中文.vcf

package test

from std import unittest.*
from std import unittest.testmacro.*

from vcard4cj import vcard.*
from std import collection.*
from std import os.posix.*

@Test
public class VCardTestM {
    var path: String = getcwd()

    var readA: String = "${path}/test036_037.vcf" // 正常路径
    var readB: String = "${path}/test036_037_中文.vcf" // 中文路径
    var readC: String = "path" // 非法路径: 字符串
    var readD: String = "#.!@#$%^&*()\"'<>?[]" // 非法路径: 有特殊符号的字符串
    var readE: String = """
    第一行字符串
    第二行字符串""" // 非法路径: 多行字符串
    var readF: String = "${path}/aaa/test036_037.vcf" // 非法路径: 找不到文件
    var readG: String = "" // 非法路径: ""

    // 方法:saveToVCF(path: String) - path: String 和 方法:readFromVCF(path: String) - path: String
    @TestCase
	func vcard_test_035(): Unit {
        let vCard = VCard()
        let readCard = VCard()

        var flag = false
		try {
            vCard.addFormattedName("readA")
            vCard.saveToVCF(readA)
            readCard.readFromVCF(readA)
		} catch (ex: Exception) {
			flag = true
		}
		@Expect(flag, false)

        flag = false
		try {
            vCard.addFormattedName("readB")
            vCard.saveToVCF(readB)
            readCard.readFromVCF(readB)
		} catch (ex: Exception) {
			flag = true
		}
		@Expect(flag, false)

        flag = false
		try {
            vCard.addFormattedName("readC")
            vCard.saveToVCF(readC)
            readCard.readFromVCF(readC)
		} catch (ex: Exception) {
			flag = true
		}
		@Expect(flag, true)

        flag = false
		try {
            vCard.addFormattedName("readD")
            vCard.saveToVCF(readD)
            readCard.readFromVCF(readD)
		} catch (ex: Exception) {
			flag = true
		}
		@Expect(flag, true)

        flag = false
		try {
            vCard.addFormattedName("readE")
            vCard.saveToVCF(readE)
            readCard.readFromVCF(readE)
		} catch (ex: Exception) {
			flag = true
		}
		@Expect(flag, true)

        flag = false
		try {
            vCard.addFormattedName("readF")
            vCard.saveToVCF(readF)
            readCard.readFromVCF(readF)
		} catch (ex: Exception) {
			flag = true
		}
		@Expect(flag, true)

        flag = false
		try {
            vCard.addFormattedName("readG")
            vCard.saveToVCF(readG)
            readCard.readFromVCF(readG)
		} catch (ex: Exception) {
			flag = true
		}
		@Expect(flag, true)
    }

    // 方法:clear()
    @TestCase
	func vcard_test_036(): Unit {
        let vCard = VCard()
        let readCard = VCard()

        var flag = false
		try {
            vCard.getFormattedName()
		} catch (ex: Exception) {
			flag = true
		}
		@Expect(flag, true)

        vCard.clear()

        flag = false
		try {
            vCard.getFormattedName()
		} catch (ex: Exception) {
			flag = true
		}
		@Expect(flag, true)

        let nameA = VCardName(familyName:"a", givenName:"b", setitionalNames:"c", namePrefix:"d", nameSuffix:"e")
        vCard.addName(nameA)
        vCard.addTelephoneNumber(TelephoneType.HOME, "123456789")

        let vCardName = vCard.getName()
        @Expect(vCardName.getFamilyName(), "a")
        @Expect(vCardName.getGivenName(), "b")
        @Expect(vCardName.getSetitionalNames(), "c")
        @Expect(vCardName.getNamePrefix(), "d")
        @Expect(vCardName.getNameSuffix(), "e")
        @Expect(vCard.getTelephoneNumber(TelephoneType.HOME), "123456789")

        flag = false
		try {
            vCard.getTelephoneNumber(TelephoneType.WORK)
		} catch (ex: Exception) {
			flag = true
		}
		@Expect(flag, true)

        vCard.clear()

        flag = false
		try {
            vCard.getFormattedName()
		} catch (ex: Exception) {
			flag = true
		}
		@Expect(flag, true)

        flag = false
		try {
            let readName = readCard.getName()
		} catch (ex: Exception) {
			flag = true
		}
		@Expect(flag, true)

        vCard.clear()
        vCard.clear()
        vCard.clear()

        flag = false
		try {
            vCard.getFormattedName()
		} catch (ex: Exception) {
			flag = true
		}
		@Expect(flag, true)
        
        flag = false
		try {
            let readName = readCard.getName()
		} catch (ex: Exception) {
			flag = true
		}
		@Expect(flag, true)

        vCard.saveToVCF(readA)
        readCard.readFromVCF(readA)

        flag = false
		try {
            readCard.getFormattedName()
		} catch (ex: Exception) {
			flag = true
		}
		@Expect(flag, true)

        flag = false
		try {
            let readName = readCard.getName()
		} catch (ex: Exception) {
			flag = true
		}
		@Expect(flag, true)

        flag = false
		try {
            readCard.getTelephoneNumber(TelephoneType.HOME)
		} catch (ex: Exception) {
			flag = true
		}
		@Expect(flag, true)

        flag = false
		try {
            readCard.getTelephoneNumber(TelephoneType.WORK)
		} catch (ex: Exception) {
			flag = true
		}
		@Expect(flag, true)
    }
}