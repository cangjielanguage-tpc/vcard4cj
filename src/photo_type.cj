package com.wqy.vcard

public enum PhotoType <: ToString {
    | GIF
    | CGM
    | WMF
    | BMP
    | MET
    | PMB
    | DIB
    | PICT
    | TIFF
    | PS
    | PDF
    | JPEG
    | MPEG
    | MPEG2
    | AVI

    public override func toString() {
        match (this) {
            case GIF => "GIF"
            case CGM => "CGM"
            case WMF => "WMF"
            case BMP => "BMP"
            case MET => "MET"
            case PMB => "PMB"
            case DIB => "DIB"
            case PICT => "PICT"
            case TIFF => "TIFF"
            case PS => "PS"
            case PDF => "PDF"
            case JPEG => "JPEG"
            case MPEG => "MPEG"
            case MPEG2 => "MPEG2"
            case AVI => "AVI"
        }
    }
}
