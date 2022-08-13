package com.wqy.vcard

// struct AddressType {
//     static let DOM = "DOM"
//     static let INTL = "INTL"
//     static let POSTAL = "POSTAL"
//     static let PARCEL = "PARCEL"
//     static let HOME = "HOME"
//     static let WORK = "WORK"
// }

enum DeliveryType {
    | DOM | INTL | POSTAL | PARCEL | HOME | WORK
}