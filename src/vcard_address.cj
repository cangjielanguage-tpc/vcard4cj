/*
 * Copyright (c) Cangjie Library Team 2022-2022. All rights resvered.
 */

/**
 * @file
 * The file declars the VCardAddress class.
 */
 
package vcard

public class VCardAddress <: ToString {
    var addressType: DeliveryType
    var postOfficeAddress: String
    var extendedAddress: String
    var street: String
    var locality: String
    var region: String
    var postalCode: String
    var country: String

    public init(
        addressType: DeliveryType,
        postOfficeAddress!: String = "",
        extendedAddress!: String = "",
        street!: String = "",
        locality!: String = "",
        region!: String = "",
        postalCode!: String = "",
        country!: String = ""
    ) {
        this.addressType = addressType
        this.postOfficeAddress = postOfficeAddress
        this.extendedAddress = extendedAddress
        this.street = street
        this.locality = locality
        this.region = region
        this.postalCode = postalCode
        this.country = country
    }

    public func getType() {
        addressType.toString()
    }

    /**
     * The Function is toString
     *
     * 
     * @since 0.34.3
     */
    public override func toString() {
        postOfficeAddress + ';' + extendedAddress + ';' + street + ';' + locality + ';' + region + ';' + postalCode + ';' + country
    }

    public func setAddressType(addressType: DeliveryType) {
        this.addressType = addressType
    }

    public func setPostOfficeAddress(postOfficeAddress: String) {
        this.postOfficeAddress = postOfficeAddress
    }

    public func setExtendedAddress(extendedAddress: String) {
        this.extendedAddress = extendedAddress
    }

    public func setStreet(street: String) {
        this.street = street
    }

    public func setLocality(locality: String) {
        this.locality = locality
    }

    public func setRegion(region: String) {
        this.region = region
    }

    public func setPostalCode(postalCode: String) {
        this.postalCode = postalCode
    }

    public func setCountry(country: String) {
        this.country = country
    }

    public func getAddressType() {
        addressType
    }

    public func getPostOfficeAddress() {
        postOfficeAddress
    }

    public func getExtendedAddress() {
        extendedAddress
    }

    public func getStreet() {
        street
    }

    public func getLocality() {
        locality
    }

    public func getRegion() {
        region
    }

    public func getPostalCode() {
        postalCode
    }

    public func getCountry() {
        country
    }
}
