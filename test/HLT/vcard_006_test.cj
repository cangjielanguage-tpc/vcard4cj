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
public class VCardTestF {
    var path: String = getcwd()
    
    var photoA: String = "${path}/test.jpg" // 正常路径
    var photoB: String = "${path}/小图片.jpg" // 中文路径

    var readA: String = "${path}/readtest.jpg" // 正常路径
    var readB: String = "${path}/读取的图片.jpg" // 中文路径
    var readC: String = "path" // 非法路径: 字符串
    var readD: String = "#.!@#$%^&*()\"'<>?[]" // 非法路径: 有特殊符号的字符串
    var readE: String = """
    第一行字符串
    第二行字符串""" // 非法路径: 多行字符串
    var readF: String = "${path}/aaa/test.jpg" // 非法路径: 找不到文件
    var readG: String = "" // 非法路径: ""

    // 方法: getPhotograph(path!: String = "image.jpg") - path!: String = "image.jpg"
    @TestCase
	func vcard_test_015(): Unit {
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

        vCard.addPhotograph(photoA)
        vCard.saveToVCF("${path}/test013_017.vcf")
        var flag = false
		try {
            readCard.readFromVCF("${path}/test013_017.vcf")
            readCard.getPhotograph(path:readC)
		} catch (ex: Exception) {
			flag = true
		}
		@Expect(flag, true)

        flag = false
		try {
            readCard.readFromVCF("${path}/test013_017.vcf")
            readCard.getPhotograph(path:readD)
		} catch (ex: Exception) {
			flag = true
		}
		@Expect(flag, true)

        flag = false
		try {
            readCard.readFromVCF("${path}/test013_017.vcf")
            readCard.getPhotograph(path:readE)
		} catch (ex: Exception) {
			flag = true
		}
		@Expect(flag, true)

        flag = false
		try {
            readCard.readFromVCF("${path}/test013_017.vcf")
            readCard.getPhotograph(path:readF)
		} catch (ex: Exception) {
			flag = true
		}
		@Expect(flag, true)

        flag = false
		try {
            readCard.readFromVCF("${path}/test013_017.vcf")
            readCard.getPhotograph(path:readG)
		} catch (ex: Exception) {
			flag = true
		}
		@Expect(flag, true)

        //readH 在编译的部分就会报错拦截
    }

    // 方法: getOrganizationLogo( path!: String = "image.jpg") - path!: String = "image.jpg"
    @TestCase
	func vcard_test_016(): Unit {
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
        readCard.getOrganizationLogo(path:readB) // 手动查看 readB 路径下的图片是否正确

        vCard.clear()
        readCard.clear()

        vCard.addOrganizationalLogo(photoA)
        vCard.saveToVCF("${path}/test013_017.vcf")
        var flag = false
		try {
            readCard.readFromVCF("${path}/test013_017.vcf")
            readCard.getOrganizationLogo(path:readC)
		} catch (ex: Exception) {
			flag = true
		}
		@Expect(flag, true)

        flag = false
		try {
            readCard.readFromVCF("${path}/test013_017.vcf")
            readCard.getOrganizationLogo(path:readD)
		} catch (ex: Exception) {
			flag = true
		}
		@Expect(flag, true)

        flag = false
		try {
            readCard.readFromVCF("${path}/test013_017.vcf")
            readCard.getOrganizationLogo(path:readE)
		} catch (ex: Exception) {
			flag = true
		}
		@Expect(flag, true)

        flag = false
		try {
            readCard.readFromVCF("${path}/test013_017.vcf")
            readCard.getOrganizationLogo(path:readF)
		} catch (ex: Exception) {
			flag = true
		}
		@Expect(flag, true)

        flag = false
		try {
            readCard.readFromVCF("${path}/test013_017.vcf")
            readCard.getOrganizationLogo(path:readG)
		} catch (ex: Exception) {
			flag = true
		}
		@Expect(flag, true)

        //readH 在编译的部分就会报错拦截
    }

    // 方法: getPhotograph 和 getOrganizationLogo 不清空重复
    @TestCase
	func vcard_test_017(): Unit {
        let vCard = VCard()
        let readCard = VCard()

        vCard.addPhotograph(photoB)
        vCard.saveToVCF("${path}/test013_017.vcf")
        readCard.readFromVCF("${path}/test013_017.vcf")
        readCard.getPhotograph(path:readA) // 再次写入 photoB 手动查看 readA 路径下的图片是否正确
        
        vCard.addPhotograph(photoA)
        vCard.saveToVCF("${path}/test013_017.vcf")
        readCard.readFromVCF("${path}/test013_017.vcf")
        readCard.getPhotograph(path:readA) // 手动查看 readA 路径下的图片是否正确

        vCard.addPhotograph(photoB)
        vCard.saveToVCF("${path}/test013_017.vcf")
        readCard.readFromVCF("${path}/test013_017.vcf")
        readCard.getPhotograph(path:readA) // 再次写入 photoB 手动查看 readA 路径下的图片是否正确

        vCard.addOrganizationalLogo(photoB)
        vCard.saveToVCF("${path}/test013_017.vcf")
        readCard.readFromVCF("${path}/test013_017.vcf")
        readCard.getOrganizationLogo(path:readB) // 手动查看 readB 路径下的图片是否正确

        vCard.addOrganizationalLogo(photoA)
        vCard.saveToVCF("${path}/test013_017.vcf")
        readCard.readFromVCF("${path}/test013_017.vcf")
        readCard.getOrganizationLogo(path:readB) // 再次写道 readA路径中 手动查看 readB 路径下的图片是否正确

        vCard.addOrganizationalLogo(photoB)
        vCard.saveToVCF("${path}/test013_017.vcf")
        readCard.readFromVCF("${path}/test013_017.vcf")
        readCard.getOrganizationLogo(path:readB) // 手动查看 readB 路径下的图片是否正确
    }
}