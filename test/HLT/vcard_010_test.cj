// 3rd_party_lib:vcard4cj/build/vcard4cj
// data_file:test018_027.vcf
// data_file:test028.vcf
// data_file:test029.vcf

package test

from std import unittest.*
from std import unittest.testmacro.*

from vcard4cj import vcard.*
from std import collection.*
from std import os.posix.*

@Test
public class VCardTestJ {
    var path: String = getcwd()
    
    var stringA = "vCard Test"
    var stringB = "vCard Test 中文"
    var stringC = ""
    var stringD = None<String>
    var stringE = """
    第一行字符串
    第二行字符串"""
    var stringF = "#.!@#$%^&*()\"'<>?[]"

    // 方法: addAddress(address: VCardAddress) - address: VCardAddres - 添加所有参数
    @TestCase
	func vcard_test_027(): Unit {
        let vCard = VCard()
        let readCard = VCard()

        let addressA = VCardAddress(DeliveryType.DOM, postOfficeAddress:"", extendedAddress:"", 
		street:"", locality:"", region:"", postalCode:"", country:"")
        addressA.setAddressType(DeliveryType.HOME)
        addressA.setPostOfficeAddress("邮寄地址")
        addressA.setExtendedAddress("扩展地址")
        addressA.setStreet("街道")
        addressA.setLocality("位置")
        addressA.setRegion("行政区")
        addressA.setPostalCode("邮编")
        addressA.setCountry("国家")
        vCard.addAddress(addressA)
        vCard.saveToVCF("${path}/test018_027.vcf")

        readCard.readFromVCF("${path}/test018_027.vcf")
        var readAddress = readCard.getAddress(DeliveryType.HOME)
        @Expect(readAddress.getType(), DeliveryType.HOME.toString())
        @Expect(readAddress.getPostOfficeAddress(), "邮寄地址")
        @Expect(readAddress.getExtendedAddress(), "扩展地址")
        @Expect(readAddress.getStreet(), "街道")
        @Expect(readAddress.getLocality(), "位置")
        @Expect(readAddress.getRegion(), "行政区")
        @Expect(readAddress.getPostalCode(), "邮编")
        @Expect(readAddress.getCountry(), "国家")
    }

    // 方法: addTimeZone(timezone: String) - timezone: String
    @TestCase
	func vcard_test_028(): Unit {
        let vCard = VCard()
        let readCard = VCard()

        vCard.addTimeZone(stringA)
        vCard.saveToVCF("${path}/test028.vcf")
        readCard.readFromVCF("${path}/test028.vcf")
        @Expect(readCard.getTimeZone(), stringA)

        vCard.clear()
        readCard.clear()

        vCard.addTimeZone(stringB)
        vCard.saveToVCF("${path}/test028.vcf")
        readCard.readFromVCF("${path}/test028.vcf")
        @Expect(readCard.getTimeZone(), stringB)

        vCard.clear()
        readCard.clear()

        vCard.addTimeZone(stringC)
        vCard.saveToVCF("${path}/test028.vcf")
        readCard.readFromVCF("${path}/test028.vcf")
        @Expect(readCard.getTimeZone(), stringC)

        vCard.clear()
        readCard.clear()

        // stringD 在编译的部分就会报错拦截

        vCard.addTimeZone(stringF)
        vCard.saveToVCF("${path}/test028.vcf")
        readCard.readFromVCF("${path}/test028.vcf")
        @Expect(readCard.getTimeZone(), stringF)

        vCard.clear()
        readCard.clear()

        vCard.addTimeZone(stringF)
        vCard.saveToVCF("${path}/test028.vcf")
        readCard.readFromVCF("${path}/test028.vcf")
        @Expect(readCard.getTimeZone(), stringF)
    }

    // 方法: addGeographicPosition(longitude: Float64, latitude: Float64) - longitude: Float64, latitude: Float64
    @TestCase
	func vcard_test_029(): Unit {
        let vCard = VCard()
        let readCard = VCard()

        let normalLon:Float64 = 123.45
        let normalLat:Float64 = 123.45
        vCard.addGeographicPosition(normalLon, normalLat)
        vCard.saveToVCF("${path}/test029.vcf")
        readCard.readFromVCF("${path}/test029.vcf")
        @Expect(readCard.getGeographicPosition(), "${normalLon},${normalLat}")

        let longitude1 = 123.45678
        let latitude1 = 123.45678
        vCard.addGeographicPosition(longitude1, latitude1)
        vCard.saveToVCF("${path}/test029.vcf")
        readCard.readFromVCF("${path}/test029.vcf")
        @Expect(readCard.getGeographicPosition(), "${longitude1},${latitude1}")

        let longitude2 = .23
        let latitude2 = -3.45
        vCard.addGeographicPosition(longitude2, latitude2)
        vCard.saveToVCF("${path}/test029.vcf")
        readCard.readFromVCF("${path}/test029.vcf")
        @Expect(readCard.getGeographicPosition(), "${longitude2},${latitude2}")

        let longitude3 = 0.02f64
        let latitude3 = -3.45f64
        vCard.addGeographicPosition(longitude3, latitude3)
        vCard.saveToVCF("${path}/test029.vcf")
        readCard.readFromVCF("${path}/test029.vcf")
        @Expect(readCard.getGeographicPosition(), "${longitude3},${latitude3}")

        let longitude4 = 2.4e-1
        let latitude4 = .123e2
        vCard.addGeographicPosition(longitude4, latitude4)
        vCard.saveToVCF("${path}/test029.vcf")
        readCard.readFromVCF("${path}/test029.vcf")
        @Expect(readCard.getGeographicPosition(), "${longitude4},${latitude4}")
    }
}