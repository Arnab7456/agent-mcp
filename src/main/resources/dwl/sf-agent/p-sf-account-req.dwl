%dw 2.0
output application/java
---
[{
    Name: payload.name,
    Phone: payload.phone,
    Website: payload.website,
    Industry: payload.industry,
    BillingStreet: payload.billingAddress.street,
    BillingCity: payload.billingAddress.city,
    BillingState: payload.billingAddress.state,
    BillingPostalCode: payload.billingAddress.postalCode,
    BillingCountry: payload.billingAddress.country
}]