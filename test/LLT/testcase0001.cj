// DEPENDENCE: image.jpg
// DEPENDENCE: logo.jpg
// DEPENDENCE: test2.jpg
// DEPENDENCE: test.jpg
// DEPENDENCE: new_contact.vcf
// DEPENDENCE: contact.vcf
// EXEC: cjc %import-path %L %l %f
// EXEC: ./main

from vcard4cj import vcard.*
from std import time.*


main() {
    let vCard = VCard()
    let mediaUtility = MediaUtility()
    vCard.addFormattedName("Darth Vader")

    let name = VCardName()
    name.setFamilyName("Darth")
    name.setGivenName("Vader")
    name.setSetitionalNames("  ")
    name.setNamePrefix("Lord")
    name.setNameSuffix("Sith")
    

    let address = VCardAddress(DeliveryType.WORK)
    address.setCountry("China")
    address.setExtendedAddress("addr")
    address.setLocality("locality")
    address.setPostalCode("000000")
    address.setPostOfficeAddress("p address")
    address.setRegion("xx region")
    address.setStreet("xx street")

    vCard.addAddress(address)
    vCard.addBirthdate(DateTime.now())
   
    vCard.addEmail(EmailType.X400, "xxx@xx.com")
    vCard.addGeographicPosition(100.0, 50.0)
    vCard.addMailer("xxxxx")
    vCard.addPhotograph("./test2.jpg")
    vCard.addTelephoneNumber(TelephoneType.VIDEO, "1234567890")
    vCard.addTimeZone("0800")
    vCard.addOrganizationalName("xxx Inc")
    vCard.addOrganizationalRole("xxxxx")
    vCard.addOrganizationalTitle("xxx job")
    println(vCard.getFormattedName())

    var vCardName = VCardName(familyName:"s",givenName:"f",setitionalNames:"f",namePrefix:"y",nameSuffix:"g")
    vCard.addName(vCardName)
    let n = vCard.getName()
    println("familyName: ${n.getFamilyName()}")
    println("givenName:${n.getGivenName()}")
    println("setitionalNames: ${n.getSetitionalNames()}")
    println("namePrefix: ${n.getNamePrefix()}")
    println("nameSuffix: ${n.getNameSuffix()}")

    var vCardAddress = VCardAddress(DeliveryType.WORK,postOfficeAddress:"sca",extendedAddress:"sds",street:"ysyl",locality:"sdf",region:"ytq",postalCode:"710000",country:"china")
    vCard.addAddress(vCardAddress)
    let addr = vCard.getAddress(DeliveryType.WORK)
    println("addr typ: ${addr.getAddressType()}")
    println("country: ${addr.getCountry()}")
    println("post address: ${addr.getPostOfficeAddress()}")
    println("post code: ${addr.getPostalCode()}")
    println("locality: ${addr.getLocality()}")
    println("extendedAddress: ${addr.getExtendedAddress()}")
    println("street: ${addr.getStreet()}")
    println("region: ${addr.getRegion()}")
    vCard.addBirthdate(DateTime.now())
    let birthdate = vCard.getBirthdate()
    println("${birthdate}")
    vCard.addPhotograph("./test2.jpg")
    vCard.getPhotograph(path:"./image.jpg")
    vCard.addOrganizationalLogo("./test.jpg")
    vCard.getOrganizationLogo(path:"./logo.jpg")
    println(vCard.getGeographicPosition())
    println(vCard.getEmail(EmailType.X400))
    println(vCard.getMailer())
    println(vCard.getTelephoneNumber(TelephoneType.VIDEO))
    println(vCard.getTimeZone())
    println(vCard.getOrganizationName())
    println(vCard.getOrganizationRole())
    
    println(vCard.getOrganizationTitle())
    vCard.saveToVCF("new_contact.vcf")
    vCard.readFromVCF("new_contact.vcf")
    vCard.clear()
}
