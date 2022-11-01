/*
 * Copyright (c) Cangjie Library Team 2022-2022. All rights resvered.
 */

/**
 * @file
 * The file declars the DeliveryType class.
 */
 
package vcard

public enum DeliveryType <: ToString {
    | DOM | INTL | POSTAL | PARCEL | HOME | WORK

     /**
     * The Function is toString
     *
     * 
     * @since 0.34.3
     */
    public override func toString() {
        match (this) {
            case DOM => "DOM"
            case INTL => "INTL"
            case POSTAL => "POSTAL"
            case PARCEL => "PARCEL"
            case HOME => "HOME"
            case WORK => "WORK"
        }
    }
}
