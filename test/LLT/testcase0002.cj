// DEPENDENCE: contact.vcf
// EXEC: cjc %import-path %L %l %f
// EXEC: ./main

from vcard import vcard.*
from std import time.*


main() {
    let vCard = VCard()
    
    vCard.saveToVCF("contact.vcf")
    vCard.clear()
    vCard.readFromVCF("contact.vcf")
}