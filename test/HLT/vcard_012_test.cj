// 3rd_party_lib:vcard4cj/build/vcard4cj
// data_file:test032_033.vcf
// data_file:test035.vcf

package test

from std import unittest.*
from std import unittest.testmacro.*

from vcard4cj import vcard.*
from std import collection.*
from std import os.posix.*

@Test
public class VCardTestL {
    var path: String = getcwd()
    
    var stringA = "vCard Test"
    var stringB = "vCard Test 中文"
    var stringC = ""
    var stringD = None<String>
    var stringE = """
    第一行字符串
    第二行字符串"""
    var stringF = "#.!@#$%^&*()\"'<>?[]"

    // 方法:func addEmail(mailType: EmailType, email: String) - email: String
    @TestCase
	func vcard_test_032(): Unit {
        let vCard = VCard()
        let readCard = VCard()

        vCard.addEmail(EmailType.AOL, stringA)
        vCard.saveToVCF("${path}/test032_033.vcf")
        readCard.readFromVCF("${path}/test032_033.vcf")
        @Expect(readCard.getEmail(EmailType.AOL), stringA)

        vCard.clear()
        readCard.clear()

        vCard.addEmail(EmailType.AOL, stringB)
        vCard.saveToVCF("${path}/test032_033.vcf")
        readCard.readFromVCF("${path}/test032_033.vcf")
        @Expect(readCard.getEmail(EmailType.AOL), stringB)

        vCard.clear()
        readCard.clear()

        vCard.addEmail(EmailType.AOL, stringC)
        vCard.saveToVCF("${path}/test032_033.vcf")
        readCard.readFromVCF("${path}/test032_033.vcf")
        @Expect(readCard.getEmail(EmailType.AOL), stringC)

        vCard.clear()
        readCard.clear()

        // stringD 在编译的部分就会报错拦截

        vCard.addEmail(EmailType.AOL, stringF)
        vCard.saveToVCF("${path}/test032_033.vcf")
        readCard.readFromVCF("${path}/test032_033.vcf")
        @Expect(readCard.getEmail(EmailType.AOL), stringF)

        vCard.clear()
        readCard.clear()

        vCard.addEmail(EmailType.AOL, stringF)
        vCard.saveToVCF("${path}/test032_033.vcf")
        readCard.readFromVCF("${path}/test032_033.vcf")
        @Expect(readCard.getEmail(EmailType.AOL), stringF)
    }

    // 方法:func addEmail(mailType: EmailType, email: String) - mailType: EmailType
    @TestCase
	func vcard_test_033(): Unit {
        let vCard = VCard()
        let readCard = VCard()

        vCard.addEmail(EmailType.AOL, stringA)
        vCard.saveToVCF("${path}/test032_033.vcf")
        readCard.readFromVCF("${path}/test032_033.vcf")
        @Expect(readCard.getEmail(EmailType.AOL), stringA)

        vCard.clear()
        readCard.clear()

        vCard.addEmail(EmailType.AppleLink, stringA)
        vCard.saveToVCF("${path}/test032_033.vcf")
        readCard.readFromVCF("${path}/test032_033.vcf")
        @Expect(readCard.getEmail(EmailType.AppleLink), stringA)

        vCard.clear()
        readCard.clear()

        vCard.addEmail(EmailType.ATTMail, stringA)
        vCard.saveToVCF("${path}/test032_033.vcf")
        readCard.readFromVCF("${path}/test032_033.vcf")
        @Expect(readCard.getEmail(EmailType.ATTMail), stringA)

        vCard.clear()
        readCard.clear()

        vCard.addEmail(EmailType.CIS, stringA)
        vCard.saveToVCF("${path}/test032_033.vcf")
        readCard.readFromVCF("${path}/test032_033.vcf")
        @Expect(readCard.getEmail(EmailType.CIS), stringA)

        vCard.clear()
        readCard.clear()

        vCard.addEmail(EmailType.EWorld, stringA)
        vCard.saveToVCF("${path}/test032_033.vcf")
        readCard.readFromVCF("${path}/test032_033.vcf")
        @Expect(readCard.getEmail(EmailType.EWorld), stringA)

        vCard.clear()
        readCard.clear()

        vCard.addEmail(EmailType.INTERNET, stringA)
        vCard.saveToVCF("${path}/test032_033.vcf")
        readCard.readFromVCF("${path}/test032_033.vcf")
        @Expect(readCard.getEmail(EmailType.INTERNET), stringA)

        vCard.clear()
        readCard.clear()

        vCard.addEmail(EmailType.IBMMail, stringA)
        vCard.saveToVCF("${path}/test032_033.vcf")
        readCard.readFromVCF("${path}/test032_033.vcf")
        @Expect(readCard.getEmail(EmailType.IBMMail), stringA)

        vCard.clear()
        readCard.clear()

        vCard.addEmail(EmailType.MCIMail, stringA)
        vCard.saveToVCF("${path}/test032_033.vcf")
        readCard.readFromVCF("${path}/test032_033.vcf")
        @Expect(readCard.getEmail(EmailType.MCIMail), stringA)

        vCard.clear()
        readCard.clear()

        vCard.addEmail(EmailType.POWERSHARE, stringA)
        vCard.saveToVCF("${path}/test032_033.vcf")
        readCard.readFromVCF("${path}/test032_033.vcf")
        @Expect(readCard.getEmail(EmailType.POWERSHARE), stringA)

        vCard.clear()
        readCard.clear()

        vCard.addEmail(EmailType.PRODIGY, stringA)
        vCard.saveToVCF("${path}/test032_033.vcf")
        readCard.readFromVCF("${path}/test032_033.vcf")
        @Expect(readCard.getEmail(EmailType.PRODIGY), stringA)

        vCard.clear()
        readCard.clear()

        vCard.addEmail(EmailType.TLX, stringA)
        vCard.saveToVCF("${path}/test032_033.vcf")
        readCard.readFromVCF("${path}/test032_033.vcf")
        @Expect(readCard.getEmail(EmailType.TLX), stringA)

        vCard.clear()
        readCard.clear()

        vCard.addEmail(EmailType.X400, stringA)
        vCard.saveToVCF("${path}/test032_033.vcf")
        readCard.readFromVCF("${path}/test032_033.vcf")
        @Expect(readCard.getEmail(EmailType.X400), stringA)
    }

    // 方法:func addMailer(mailer: String) - mailer: String
    @TestCase
	func vcard_test_034(): Unit {
        let vCard = VCard()
        let readCard = VCard()

        vCard.addMailer(stringA)
        vCard.saveToVCF("${path}/test035.vcf")
        readCard.readFromVCF("${path}/test035.vcf")
        @Expect(readCard.getMailer(), stringA)

        vCard.clear()
        readCard.clear()

        vCard.addMailer(stringB)
        vCard.saveToVCF("${path}/test035.vcf")
        readCard.readFromVCF("${path}/test035.vcf")
        @Expect(readCard.getMailer(), stringB)

        vCard.clear()
        readCard.clear()

        vCard.addMailer(stringC)
        vCard.saveToVCF("${path}/test035.vcf")
        readCard.readFromVCF("${path}/test035.vcf")
        @Expect(readCard.getMailer(), stringC)

        vCard.clear()
        readCard.clear()

        // stringD 在编译的部分就会报错拦截

        vCard.addMailer(stringF)
        vCard.saveToVCF("${path}/test035.vcf")
        readCard.readFromVCF("${path}/test035.vcf")
        @Expect(readCard.getMailer(), stringF)

        vCard.clear()
        readCard.clear()

        vCard.addMailer(stringF)
        vCard.saveToVCF("${path}/test035.vcf")
        readCard.readFromVCF("${path}/test035.vcf")
        @Expect(readCard.getMailer(), stringF)
    }
}