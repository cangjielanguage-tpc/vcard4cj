// 3rd_party_lib:vcard4cj/build/vcard4cj
// data_file:test.jpg
// data_file:小图片.jpg
// data_file:readtest.jpg
// data_file:读取的图片.jpg

// data_file:test013_017.vcf

package test

from std import unittest.*
from std import unittest.testmacro.*

from vcard4cj import vcard.*
from std import collection.*
from std import os.posix.*

@Test
public class VCardTestE {
    var path: String = getcwd()

    var photoA: String = "${path}/test.jpg" // 正常路径
    var photoB: String = "${path}/小图片.jpg" // 中文路径
    var photoC: String = "path" // 非法路径: 字符串
    var photoD: String = "#.!@#$%^&*()\"'<>?[]" // 非法路径: 有特殊符号的字符串
    var photoE: String = """
    第一行字符串
    第二行字符串""" // 非法路径: 多行字符串
    var photoF: String = "${path}/aaa/test.jpg" // 非法路径: 找不到文件
    var photoG: String = "" // 非法路径: ""

    var readA: String = "${path}/readtest.jpg" // 正常路径
    var readB: String = "${path}/读取的图片.jpg" // 中文路径
    
    // 方法: addPhotograph(path: String) - path: String
    @TestCase
	func vcard_test_013(): Unit {
        let vCard = VCard()
        let readCard = VCard()

        vCard.addPhotograph(photoA)
        vCard.saveToVCF("${path}/test013_017.vcf")
        readCard.readFromVCF("${path}/test013_017.vcf")
        readCard.getPhotograph(path:readA) // 手动查看 readA 路径下的图片是否正确
    
        vCard.clear()
        readCard.clear()

        vCard.addPhotograph(photoB)
        vCard.saveToVCF("${path}/test013_017.vcf")
        readCard.readFromVCF("${path}/test013_017.vcf")
        readCard.getPhotograph(path:readB) // 手动查看 readB 路径下的图片是否正确

        vCard.clear()
        readCard.clear()

        var flag = false
		try {
            vCard.addPhotograph(photoC)
            vCard.saveToVCF("${path}/test013_017.vcf")
		} catch (ex: Exception) {
			flag = true
		}
		@Expect(flag, true)

        flag = false
		try {
            vCard.addPhotograph(photoD)
            vCard.saveToVCF("${path}/test013_017.vcf")
		} catch (ex: Exception) {
			flag = true
		}
		@Expect(flag, true)

        flag = false
		try {
            vCard.addPhotograph(photoE)
            vCard.saveToVCF("${path}/test013_017.vcf")
		} catch (ex: Exception) {
			flag = true
		}
		@Expect(flag, true)

        flag = false
		try {
            vCard.addPhotograph(photoF)
            vCard.saveToVCF("${path}/test013_017.vcf")
		} catch (ex: Exception) {
			flag = true
		}
		@Expect(flag, true)

        flag = false
		try {
            vCard.addPhotograph(photoG)
            vCard.saveToVCF("${path}/test013_017.vcf")
		} catch (ex: Exception) {
			flag = true
		}
		@Expect(flag, true)

        //photoH 在编译的部分就会报错拦截
    }

    // 方法: addOrganizationalLogo(path: String) - path: String
    @TestCase
	func vcard_test_014(): Unit {
        let vCard = VCard()
        let readCard = VCard()

        vCard.addOrganizationalLogo(photoA)
        vCard.saveToVCF("${path}/test013_017.vcf")
        readCard.readFromVCF("${path}/test013_017.vcf")
        readCard.getOrganizationLogo(path:readA) // 手动查看 readA 路径下的图片是否正确

        vCard.clear()
        readCard.clear()

        vCard.addOrganizationalLogo(photoB)
        vCard.saveToVCF("${path}/test013_017.vcf")
        readCard.readFromVCF("${path}/test013_017.vcf")
        readCard.getOrganizationLogo(path:readB) // 手动查看 readA 路径下的图片是否正确

        vCard.clear()
        readCard.clear()

        var flag = false
		try {
            vCard.addOrganizationalLogo(photoC)
            vCard.saveToVCF("${path}/test013_017.vcf")
		} catch (ex: Exception) {
			flag = true
		}
		@Expect(flag, true)

        flag = false
		try {
            vCard.addOrganizationalLogo(photoD)
            vCard.saveToVCF("${path}/test013_017.vcf")
		} catch (ex: Exception) {
			flag = true
		}
		@Expect(flag, true)

        flag = false
		try {
            vCard.addOrganizationalLogo(photoE)
            vCard.saveToVCF("${path}/test013_017.vcf")
		} catch (ex: Exception) {
			flag = true
		}
		@Expect(flag, true)

        flag = false
		try {
            vCard.addOrganizationalLogo(photoF)
            vCard.saveToVCF("${path}/test013_017.vcf")
		} catch (ex: Exception) {
			flag = true
		}
		@Expect(flag, true)

        flag = false
		try {
            vCard.addOrganizationalLogo(photoG)
            vCard.saveToVCF("${path}/test013_017.vcf")
		} catch (ex: Exception) {
			flag = true
		}
		@Expect(flag, true)

        //photoH 在编译的部分就会报错拦截
    }
}