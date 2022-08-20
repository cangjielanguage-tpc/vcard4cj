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

    public override func toString() {
        let aType = match (addressType) {
            case DOM => "DOM"
            case INTL => "INTL"
            case POSTAL => "POSTAL"
            case PARCEL => "PARCEL"
            case HOME => "HOME"
            case WORK => "WORK"
        }
        aType + ':' + postOfficeAddress + ';' + extendedAddress + ';' + street + ';' + region + ';' + postalCode + ';' +
            country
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
        this.addressType
    }

    public func getPostOfficeAddress() {
        this.postOfficeAddress
    }

    public func getExtendedAddress() {
        this.extendedAddress
    }

    public func getStreet() {
        this.street
    }

    public func getLocality() {
        this.locality
    }

    public func getRegion() {
        this.region
    }

    public func getPostalCode() {
        this.postalCode
    }

    public func getCountry() {
        this.country
    }
}
