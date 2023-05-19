// 3rd_party_lib:vcard4cj/build/vcard4cj
// data_file:test018_027.vcf

package test

from std import unittest.*
from std import unittest.testmacro.*

from vcard4cj import vcard.*
from std import collection.*
from std import os.posix.*

@Test
public class VCardTestG {
	var path: String = getcwd()
    
    var stringA = "vCard Test"
    var stringB = "vCard Test 中文"
    var stringC = ""
    var stringD = None<String>
    var stringE = """
    第一行字符串
    第二行字符串"""
    var stringF = "#.!@#$%^&*()\"'<>?[]"

    // 方法: addAddress(address: VCardAddress) - address: VCardAddres - 不设置参数
    @TestCase
	func vcard_test_018(): Unit {
        let vCard = VCard()
        let readCard = VCard()

        let addressA = VCardAddress(DeliveryType.DOM, postOfficeAddress:"", extendedAddress:"", 
		street:"", locality:"", region:"", postalCode:"", country:"")
        vCard.addAddress(addressA)
        vCard.saveToVCF("${path}/test018_027.vcf")

        readCard.readFromVCF("${path}/test018_027.vcf")
        var readAddress = readCard.getAddress(DeliveryType.DOM)
        @Expect(readAddress.getAddressType().toString(), DeliveryType.DOM.toString())
        @Expect(readAddress.getPostOfficeAddress(), "")
        @Expect(readAddress.getExtendedAddress(), "")
        @Expect(readAddress.getStreet(), "")
        @Expect(readAddress.getLocality(), "")
        @Expect(readAddress.getRegion(), "")
        @Expect(readAddress.getPostalCode(), "")
        @Expect(readAddress.getCountry(), "")

        var flag = false
        try {
            readAddress = readCard.getAddress(DeliveryType.INTL)
		} catch (ex: Exception) {
			flag = true
		}
		@Expect(flag, true)

        flag = false
        try {
            readAddress = readCard.getAddress(DeliveryType.POSTAL)
		} catch (ex: Exception) {
			flag = true
		}
		@Expect(flag, true)

        flag = false
        try {
            readAddress = readCard.getAddress(DeliveryType.PARCEL)
		} catch (ex: Exception) {
			flag = true
		}
		@Expect(flag, true)

        flag = false
        try {
            readAddress = readCard.getAddress(DeliveryType.HOME)
		} catch (ex: Exception) {
			flag = true
		}
		@Expect(flag, true)

        flag = false
        try {
            readAddress = readCard.getAddress(DeliveryType.WORK)
		} catch (ex: Exception) {
			flag = true
		}
		@Expect(flag, true)
    }

    // 方法: addAddress(address: VCardAddress) - address: VCardAddres - addressType: DeliveryType
    @TestCase
	func vcard_test_019(): Unit {
        let vCard = VCard()
        let readCard = VCard()

        let addressA = VCardAddress(DeliveryType.DOM, postOfficeAddress:"", extendedAddress:"", 
		street:"", locality:"", region:"", postalCode:"", country:"")
        addressA.setAddressType(DeliveryType.DOM)
        vCard.addAddress(addressA)
        vCard.saveToVCF("${path}/test018_027.vcf")
        readCard.readFromVCF("${path}/test018_027.vcf")
        var readAddressA = readCard.getAddress(DeliveryType.DOM)
        @Expect(readAddressA.getAddressType().toString(), DeliveryType.DOM.toString())

        vCard.clear()
        readCard.clear()

        let addressB = VCardAddress(DeliveryType.DOM, postOfficeAddress:"", extendedAddress:"", 
		street:"", locality:"", region:"", postalCode:"", country:"")
        addressB.setAddressType(DeliveryType.INTL)
        vCard.addAddress(addressB)
        vCard.saveToVCF("${path}/test018_027.vcf")
        readCard.readFromVCF("${path}/test018_027.vcf")
        var readAddressB = readCard.getAddress(DeliveryType.INTL)
        @Expect(readAddressB.getAddressType().toString(), DeliveryType.INTL.toString())

        vCard.clear()
        readCard.clear()

        let addressC = VCardAddress(DeliveryType.DOM, postOfficeAddress:"", extendedAddress:"", 
		street:"", locality:"", region:"", postalCode:"", country:"")
        addressC.setAddressType(DeliveryType.POSTAL)
        vCard.addAddress(addressC)
        vCard.saveToVCF("${path}/test018_027.vcf")
        readCard.readFromVCF("${path}/test018_027.vcf")
        var readAddressC = readCard.getAddress(DeliveryType.POSTAL)
        @Expect(readAddressC.getAddressType().toString(), DeliveryType.POSTAL.toString())

        vCard.clear()
        readCard.clear()

        let addressD = VCardAddress(DeliveryType.DOM, postOfficeAddress:"", extendedAddress:"", 
		street:"", locality:"", region:"", postalCode:"", country:"")
        addressD.setAddressType(DeliveryType.PARCEL)
        vCard.addAddress(addressD)
        vCard.saveToVCF("${path}/test018_027.vcf")
        readCard.readFromVCF("${path}/test018_027.vcf")
        var readAddressD = readCard.getAddress(DeliveryType.PARCEL)
        @Expect(readAddressD.getAddressType().toString(), DeliveryType.PARCEL.toString())

        vCard.clear()
        readCard.clear()

        let addressE = VCardAddress(DeliveryType.DOM, postOfficeAddress:"", extendedAddress:"", 
		street:"", locality:"", region:"", postalCode:"", country:"")
        addressE.setAddressType(DeliveryType.HOME)
        vCard.addAddress(addressE)
        vCard.saveToVCF("${path}/test018_027.vcf")
        readCard.readFromVCF("${path}/test018_027.vcf")
        var readAddressE = readCard.getAddress(DeliveryType.HOME)
        @Expect(readAddressE.getAddressType().toString(), DeliveryType.HOME.toString())

        vCard.clear()
        readCard.clear()

        let addressF = VCardAddress(DeliveryType.DOM, postOfficeAddress:"", extendedAddress:"", 
		street:"", locality:"", region:"", postalCode:"", country:"")
        addressF.setAddressType(DeliveryType.WORK)
        vCard.addAddress(addressF)
        vCard.saveToVCF("${path}/test018_027.vcf")
        readCard.readFromVCF("${path}/test018_027.vcf")
        var readAddressF = readCard.getAddress(DeliveryType.WORK)
        @Expect(readAddressF.getAddressType().toString(), DeliveryType.WORK.toString())
    }

    // 方法: addAddress(address: VCardAddress) - address: VCardAddres - postOfficeAddress: String
    @TestCase
	func vcard_test_020(): Unit {
        let vCard = VCard()
        let readCard = VCard()

        let addressA = VCardAddress(DeliveryType.DOM, postOfficeAddress:"", extendedAddress:"", 
		street:"", locality:"", region:"", postalCode:"", country:"")
        addressA.setPostOfficeAddress(stringA)
        vCard.addAddress(addressA)
        vCard.saveToVCF("${path}/test018_027.vcf")
        readCard.readFromVCF("${path}/test018_027.vcf")
        var readAddressA = readCard.getAddress(DeliveryType.DOM)
        @Expect(readAddressA.getPostOfficeAddress(), stringA)

        vCard.clear()
        readCard.clear()

        let addressB = VCardAddress(DeliveryType.DOM, postOfficeAddress:"", extendedAddress:"", 
		street:"", locality:"", region:"", postalCode:"", country:"")
        addressB.setPostOfficeAddress(stringB)
        vCard.addAddress(addressB)
        vCard.saveToVCF("${path}/test018_027.vcf")
        readCard.readFromVCF("${path}/test018_027.vcf")
        var readAddressB = readCard.getAddress(DeliveryType.DOM)
        @Expect(readAddressB.getPostOfficeAddress(), stringB)

        vCard.clear()
        readCard.clear()

        let addressC = VCardAddress(DeliveryType.DOM, postOfficeAddress:"", extendedAddress:"", 
		street:"", locality:"", region:"", postalCode:"", country:"")
        addressC.setPostOfficeAddress(stringC)
        vCard.addAddress(addressC)
        vCard.saveToVCF("${path}/test018_027.vcf")
        readCard.readFromVCF("${path}/test018_027.vcf")
        var readAddressC = readCard.getAddress(DeliveryType.DOM)
        @Expect(readAddressC.getPostOfficeAddress(), stringC)

        vCard.clear()
        readCard.clear()

        // stringD 在编译的部分就会报错拦截

        let addressE = VCardAddress(DeliveryType.DOM, postOfficeAddress:"", extendedAddress:"", 
        street:"", locality:"", region:"", postalCode:"", country:"")
        addressE.setPostOfficeAddress(stringE)
        vCard.addAddress(addressE)
        vCard.saveToVCF("${path}/test018_027.vcf")
        readCard.readFromVCF("${path}/test018_027.vcf")
        var readAddressE = readCard.getAddress(DeliveryType.DOM)
        @Expect(readAddressE.getPostOfficeAddress(), stringE)

        vCard.clear()
        readCard.clear()

        let addressF = VCardAddress(DeliveryType.DOM, postOfficeAddress:"", extendedAddress:"", 
		street:"", locality:"", region:"", postalCode:"", country:"")
        addressF.setPostOfficeAddress(stringF)
        vCard.addAddress(addressF)
        vCard.saveToVCF("${path}/test018_027.vcf")
        readCard.readFromVCF("${path}/test018_027.vcf")
        var readAddressF = readCard.getAddress(DeliveryType.DOM)
        @Expect(readAddressF.getPostOfficeAddress(), stringF)
    }
}