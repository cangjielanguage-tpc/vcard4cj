// 3rd_party_lib:vcard4cj/build/vcard4cj
// data_file:test018_027.vcf

package test

from std import unittest.*
from std import unittest.testmacro.*

from vcard4cj import vcard.*
from std import collection.*
from std import os.posix.*

@Test
public class VCardTestH {
    var path: String = getcwd()
    
    var stringA = "vCard Test"
    var stringB = "vCard Test 中文"
    var stringC = ""
    var stringD = None<String>
    var stringE = """
    第一行字符串
    第二行字符串"""
    var stringF = "#.!@#$%^&*()\"'<>?[]"
    
    // 方法: addAddress(address: VCardAddress) - address: VCardAddres - extendedAddress: String
    @TestCase
	func vcard_test_021(): Unit {
        let vCard = VCard()
        let readCard = VCard()

        let addressA = VCardAddress(DeliveryType.DOM, postOfficeAddress:"", extendedAddress:"", 
		street:"", locality:"", region:"", postalCode:"", country:"")
        addressA.setExtendedAddress(stringA)
        vCard.addAddress(addressA)
        vCard.saveToVCF("${path}/test018_027.vcf")
        readCard.readFromVCF("${path}/test018_027.vcf")
        var readAddressA = readCard.getAddress(DeliveryType.DOM)
        @Expect(readAddressA.getExtendedAddress(), stringA)

        vCard.clear()
        readCard.clear()

        let addressB = VCardAddress(DeliveryType.DOM, postOfficeAddress:"", extendedAddress:"", 
		street:"", locality:"", region:"", postalCode:"", country:"")
        addressB.setExtendedAddress(stringB)
        vCard.addAddress(addressB)
        vCard.saveToVCF("${path}/test018_027.vcf")
        readCard.readFromVCF("${path}/test018_027.vcf")
        var readAddressB = readCard.getAddress(DeliveryType.DOM)
        @Expect(readAddressB.getExtendedAddress(), stringB)

        vCard.clear()
        readCard.clear()

        let addressC = VCardAddress(DeliveryType.DOM, postOfficeAddress:"", extendedAddress:"", 
		street:"", locality:"", region:"", postalCode:"", country:"")
        addressC.setExtendedAddress(stringC)
        vCard.addAddress(addressC)
        vCard.saveToVCF("${path}/test018_027.vcf")
        readCard.readFromVCF("${path}/test018_027.vcf")
        var readAddressC = readCard.getAddress(DeliveryType.DOM)
        @Expect(readAddressC.getExtendedAddress(), stringC)

        vCard.clear()
        readCard.clear()

        // stringD 在编译的部分就会报错拦截

        let addressE = VCardAddress(DeliveryType.DOM, postOfficeAddress:"", extendedAddress:"", 
        street:"", locality:"", region:"", postalCode:"", country:"")
        addressE.setExtendedAddress(stringE)
        vCard.addAddress(addressE)
        vCard.saveToVCF("${path}/test018_027.vcf")
        readCard.readFromVCF("${path}/test018_027.vcf")
        var readAddressE = readCard.getAddress(DeliveryType.DOM)
        @Expect(readAddressE.getExtendedAddress(), stringE)

        vCard.clear()
        readCard.clear()

        let addressF = VCardAddress(DeliveryType.DOM, postOfficeAddress:"", extendedAddress:"", 
		street:"", locality:"", region:"", postalCode:"", country:"")
        addressF.setExtendedAddress(stringF)
        vCard.addAddress(addressF)
        vCard.saveToVCF("${path}/test018_027.vcf")
        readCard.readFromVCF("${path}/test018_027.vcf")
        var readAddressF = readCard.getAddress(DeliveryType.DOM)
        @Expect(readAddressF.getExtendedAddress(), stringF)
    }

    // 方法: addAddress(address: VCardAddress) - address: VCardAddres - street: String
    @TestCase
	func vcard_test_022(): Unit {
        let vCard = VCard()
        let readCard = VCard()

        let addressA = VCardAddress(DeliveryType.DOM, postOfficeAddress:"", extendedAddress:"", 
		street:"", locality:"", region:"", postalCode:"", country:"")
        addressA.setStreet(stringA)
        vCard.addAddress(addressA)
        vCard.saveToVCF("${path}/test018_027.vcf")
        readCard.readFromVCF("${path}/test018_027.vcf")
        var readAddressA = readCard.getAddress(DeliveryType.DOM)
        @Expect(readAddressA.getStreet(), stringA)

        vCard.clear()
        readCard.clear()

        let addressB = VCardAddress(DeliveryType.DOM, postOfficeAddress:"", extendedAddress:"", 
		street:"", locality:"", region:"", postalCode:"", country:"")
        addressB.setStreet(stringB)
        vCard.addAddress(addressB)
        vCard.saveToVCF("${path}/test018_027.vcf")
        readCard.readFromVCF("${path}/test018_027.vcf")
        var readAddressB = readCard.getAddress(DeliveryType.DOM)
        @Expect(readAddressB.getStreet(), stringB)

        vCard.clear()
        readCard.clear()

        let addressC = VCardAddress(DeliveryType.DOM, postOfficeAddress:"", extendedAddress:"", 
		street:"", locality:"", region:"", postalCode:"", country:"")
        addressC.setStreet(stringC)
        vCard.addAddress(addressC)
        vCard.saveToVCF("${path}/test018_027.vcf")
        readCard.readFromVCF("${path}/test018_027.vcf")
        var readAddressC = readCard.getAddress(DeliveryType.DOM)
        @Expect(readAddressC.getStreet(), stringC)

        vCard.clear()
        readCard.clear()

        // stringD 在编译的部分就会报错拦截

        let addressE = VCardAddress(DeliveryType.DOM, postOfficeAddress:"", extendedAddress:"", 
        street:"", locality:"", region:"", postalCode:"", country:"")
        addressE.setStreet(stringE)
        vCard.addAddress(addressE)
        vCard.saveToVCF("${path}/test018_027.vcf")
        readCard.readFromVCF("${path}/test018_027.vcf")
        var readAddressE = readCard.getAddress(DeliveryType.DOM)
        @Expect(readAddressE.getStreet(), stringE)

        vCard.clear()
        readCard.clear()

        let addressF = VCardAddress(DeliveryType.DOM, postOfficeAddress:"", extendedAddress:"", 
		street:"", locality:"", region:"", postalCode:"", country:"")
        addressF.setStreet(stringF)
        vCard.addAddress(addressF)
        vCard.saveToVCF("${path}/test018_027.vcf")
        readCard.readFromVCF("${path}/test018_027.vcf")
        var readAddressF = readCard.getAddress(DeliveryType.DOM)
        @Expect(readAddressF.getStreet(), stringF)
    }

    // 方法: addAddress(address: VCardAddress) - address: VCardAddres - locality: String
    @TestCase
	func vcard_test_023(): Unit {
        let vCard = VCard()
        let readCard = VCard()

        let addressA = VCardAddress(DeliveryType.DOM, postOfficeAddress:"", extendedAddress:"", 
		street:"", locality:"", region:"", postalCode:"", country:"")
        addressA.setLocality(stringA)
        vCard.addAddress(addressA)
        vCard.saveToVCF("${path}/test018_027.vcf")
        readCard.readFromVCF("${path}/test018_027.vcf")
        var readAddressA = readCard.getAddress(DeliveryType.DOM)
        @Expect(readAddressA.getLocality(), stringA)

        vCard.clear()
        readCard.clear()

        let addressB = VCardAddress(DeliveryType.DOM, postOfficeAddress:"", extendedAddress:"", 
		street:"", locality:"", region:"", postalCode:"", country:"")
        addressB.setLocality(stringB)
        vCard.addAddress(addressB)
        vCard.saveToVCF("${path}/test018_027.vcf")
        readCard.readFromVCF("${path}/test018_027.vcf")
        var readAddressB = readCard.getAddress(DeliveryType.DOM)
        @Expect(readAddressB.getLocality(), stringB)

        vCard.clear()
        readCard.clear()

        let addressC = VCardAddress(DeliveryType.DOM, postOfficeAddress:"", extendedAddress:"", 
		street:"", locality:"", region:"", postalCode:"", country:"")
        addressC.setLocality(stringC)
        vCard.addAddress(addressC)
        vCard.saveToVCF("${path}/test018_027.vcf")
        readCard.readFromVCF("${path}/test018_027.vcf")
        var readAddressC = readCard.getAddress(DeliveryType.DOM)
        @Expect(readAddressC.getLocality(), stringC)

        vCard.clear()
        readCard.clear()

        // stringD 在编译的部分就会报错拦截

        let addressE = VCardAddress(DeliveryType.DOM, postOfficeAddress:"", extendedAddress:"", 
        street:"", locality:"", region:"", postalCode:"", country:"")
        addressE.setLocality(stringE)
        vCard.addAddress(addressE)
        vCard.saveToVCF("${path}/test018_027.vcf")
        readCard.readFromVCF("${path}/test018_027.vcf")
        var readAddressE = readCard.getAddress(DeliveryType.DOM)
        @Expect(readAddressE.getLocality(), stringE)

        vCard.clear()
        readCard.clear()

        let addressF = VCardAddress(DeliveryType.DOM, postOfficeAddress:"", extendedAddress:"", 
		street:"", locality:"", region:"", postalCode:"", country:"")
        addressF.setLocality(stringF)
        vCard.addAddress(addressF)
        vCard.saveToVCF("${path}/test018_027.vcf")
        readCard.readFromVCF("${path}/test018_027.vcf")
        var readAddressF = readCard.getAddress(DeliveryType.DOM)
        @Expect(readAddressF.getLocality(), stringF)
    }
}