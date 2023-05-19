// 3rd_party_lib:vcard4cj/build/vcard4cj
// data_file:test018_027.vcf

package test

from std import unittest.*
from std import unittest.testmacro.*

from vcard4cj import vcard.*
from std import collection.*
from std import os.posix.*

@Test
public class VCardTestI {
    var path: String = getcwd()
    
    var stringA = "vCard Test"
    var stringB = "vCard Test 中文"
    var stringC = ""
    var stringD = None<String>
    var stringE = """
    第一行字符串
    第二行字符串"""
    var stringF = "#.!@#$%^&*()\"'<>?[]"

    // 方法: addAddress(address: VCardAddress) - address: VCardAddres - region: String
    @TestCase
	func vcard_test_024(): Unit {
        let vCard = VCard()
        let readCard = VCard()

        let addressA = VCardAddress(DeliveryType.DOM, postOfficeAddress:"", extendedAddress:"", 
		street:"", locality:"", region:"", postalCode:"", country:"")
        addressA.setRegion(stringA)
        vCard.addAddress(addressA)
        vCard.saveToVCF("${path}/test018_027.vcf")
        readCard.readFromVCF("${path}/test018_027.vcf")
        var readAddressA = readCard.getAddress(DeliveryType.DOM)
        @Expect(readAddressA.getRegion(), stringA)

        vCard.clear()
        readCard.clear()

        let addressB = VCardAddress(DeliveryType.DOM, postOfficeAddress:"", extendedAddress:"", 
		street:"", locality:"", region:"", postalCode:"", country:"")
        addressB.setRegion(stringB)
        vCard.addAddress(addressB)
        vCard.saveToVCF("${path}/test018_027.vcf")
        readCard.readFromVCF("${path}/test018_027.vcf")
        var readAddressB = readCard.getAddress(DeliveryType.DOM)
        @Expect(readAddressB.getRegion(), stringB)

        vCard.clear()
        readCard.clear()

        let addressC = VCardAddress(DeliveryType.DOM, postOfficeAddress:"", extendedAddress:"", 
		street:"", locality:"", region:"", postalCode:"", country:"")
        addressC.setRegion(stringC)
        vCard.addAddress(addressC)
        vCard.saveToVCF("${path}/test018_027.vcf")
        readCard.readFromVCF("${path}/test018_027.vcf")
        var readAddressC = readCard.getAddress(DeliveryType.DOM)
        @Expect(readAddressC.getRegion(), stringC)

        vCard.clear()
        readCard.clear()

        // stringD 在编译的部分就会报错拦截

        let addressE = VCardAddress(DeliveryType.DOM, postOfficeAddress:"", extendedAddress:"", 
        street:"", locality:"", region:"", postalCode:"", country:"")
        addressE.setRegion(stringE)
        vCard.addAddress(addressE)
        vCard.saveToVCF("${path}/test018_027.vcf")
        readCard.readFromVCF("${path}/test018_027.vcf")
        var readAddressE = readCard.getAddress(DeliveryType.DOM)
        @Expect(readAddressE.getRegion(), stringE)

        vCard.clear()
        readCard.clear()

        let addressF = VCardAddress(DeliveryType.DOM, postOfficeAddress:"", extendedAddress:"", 
		street:"", locality:"", region:"", postalCode:"", country:"")
        addressF.setRegion(stringF)
        vCard.addAddress(addressF)
        vCard.saveToVCF("${path}/test018_027.vcf")
        readCard.readFromVCF("${path}/test018_027.vcf")
        var readAddressF = readCard.getAddress(DeliveryType.DOM)
        @Expect(readAddressF.getRegion(), stringF)
    }

    // 方法: addAddress(address: VCardAddress) - address: VCardAddres - postalCode: String
    @TestCase
	func vcard_test_025(): Unit {
        let vCard = VCard()
        let readCard = VCard()

        let addressA = VCardAddress(DeliveryType.DOM, postOfficeAddress:"", extendedAddress:"", 
		street:"", locality:"", region:"", postalCode:"", country:"")
        addressA.setPostalCode(stringA)
        vCard.addAddress(addressA)
        vCard.saveToVCF("${path}/test018_027.vcf")
        readCard.readFromVCF("${path}/test018_027.vcf")
        var readAddressA = readCard.getAddress(DeliveryType.DOM)
        @Expect(readAddressA.getPostalCode(), stringA)

        vCard.clear()
        readCard.clear()

        let addressB = VCardAddress(DeliveryType.DOM, postOfficeAddress:"", extendedAddress:"", 
		street:"", locality:"", region:"", postalCode:"", country:"")
        addressB.setPostalCode(stringB)
        vCard.addAddress(addressB)
        vCard.saveToVCF("${path}/test018_027.vcf")
        readCard.readFromVCF("${path}/test018_027.vcf")
        var readAddressB = readCard.getAddress(DeliveryType.DOM)
        @Expect(readAddressB.getPostalCode(), stringB)

        vCard.clear()
        readCard.clear()

        let addressC = VCardAddress(DeliveryType.DOM, postOfficeAddress:"", extendedAddress:"", 
		street:"", locality:"", region:"", postalCode:"", country:"")
        addressC.setPostalCode(stringC)
        vCard.addAddress(addressC)
        vCard.saveToVCF("${path}/test018_027.vcf")
        readCard.readFromVCF("${path}/test018_027.vcf")
        var readAddressC = readCard.getAddress(DeliveryType.DOM)
        @Expect(readAddressC.getPostalCode(), stringC)

        vCard.clear()
        readCard.clear()

        // stringD 在编译的部分就会报错拦截

        let addressE = VCardAddress(DeliveryType.DOM, postOfficeAddress:"", extendedAddress:"", 
        street:"", locality:"", region:"", postalCode:"", country:"")
        addressE.setPostalCode(stringE)
        vCard.addAddress(addressE)
        vCard.saveToVCF("${path}/test018_027.vcf")
        readCard.readFromVCF("${path}/test018_027.vcf")
        var readAddressE = readCard.getAddress(DeliveryType.DOM)
        @Expect(readAddressE.getPostalCode(), stringE)

        vCard.clear()
        readCard.clear()

        let addressF = VCardAddress(DeliveryType.DOM, postOfficeAddress:"", extendedAddress:"", 
		street:"", locality:"", region:"", postalCode:"", country:"")
        addressF.setPostalCode(stringF)
        vCard.addAddress(addressF)
        vCard.saveToVCF("${path}/test018_027.vcf")
        readCard.readFromVCF("${path}/test018_027.vcf")
        var readAddressF = readCard.getAddress(DeliveryType.DOM)
        @Expect(readAddressF.getPostalCode(), stringF)
    }

    // 方法: addAddress(address: VCardAddress) - address: VCardAddres - country: String
    @TestCase
	func vcard_test_026(): Unit {
        let vCard = VCard()
        let readCard = VCard()

        let addressA = VCardAddress(DeliveryType.DOM, postOfficeAddress:"", extendedAddress:"", 
		street:"", locality:"", region:"", postalCode:"", country:"")
        addressA.setCountry(stringA)
        vCard.addAddress(addressA)
        vCard.saveToVCF("${path}/test018_027.vcf")
        readCard.readFromVCF("${path}/test018_027.vcf")
        var readAddressA = readCard.getAddress(DeliveryType.DOM)
        @Expect(readAddressA.getCountry(), stringA)

        vCard.clear()
        readCard.clear()

        let addressB = VCardAddress(DeliveryType.DOM, postOfficeAddress:"", extendedAddress:"", 
		street:"", locality:"", region:"", postalCode:"", country:"")
        addressB.setCountry(stringB)
        vCard.addAddress(addressB)
        vCard.saveToVCF("${path}/test018_027.vcf")
        readCard.readFromVCF("${path}/test018_027.vcf")
        var readAddressB = readCard.getAddress(DeliveryType.DOM)
        @Expect(readAddressB.getCountry(), stringB)

        vCard.clear()
        readCard.clear()

        let addressC = VCardAddress(DeliveryType.DOM, postOfficeAddress:"", extendedAddress:"", 
		street:"", locality:"", region:"", postalCode:"", country:"")
        addressC.setCountry(stringC)
        vCard.addAddress(addressC)
        vCard.saveToVCF("${path}/test018_027.vcf")
        readCard.readFromVCF("${path}/test018_027.vcf")
        var readAddressC = readCard.getAddress(DeliveryType.DOM)
        @Expect(readAddressC.getCountry(), stringC)

        vCard.clear()
        readCard.clear()

        // stringD 在编译的部分就会报错拦截

        let addressE = VCardAddress(DeliveryType.DOM, postOfficeAddress:"", extendedAddress:"", 
        street:"", locality:"", region:"", postalCode:"", country:"")
        addressE.setCountry(stringE)
        vCard.addAddress(addressE)
        vCard.saveToVCF("${path}/test018_027.vcf")
        readCard.readFromVCF("${path}/test018_027.vcf")
        var readAddressE = readCard.getAddress(DeliveryType.DOM)
        @Expect(readAddressE.getCountry(), stringE)

        vCard.clear()
        readCard.clear()

        let addressF = VCardAddress(DeliveryType.DOM, postOfficeAddress:"", extendedAddress:"", 
		street:"", locality:"", region:"", postalCode:"", country:"")
        addressF.setCountry(stringF)
        vCard.addAddress(addressF)
        vCard.saveToVCF("${path}/test018_027.vcf")
        readCard.readFromVCF("${path}/test018_027.vcf")
        var readAddressF = readCard.getAddress(DeliveryType.DOM)
        @Expect(readAddressF.getCountry(), stringF)
    }
}