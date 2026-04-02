%dw 2.0
output application/json
var firstName = payload.first_name default payload.firstName default ""
var lastName = payload.last_name default payload.lastName default ""
var email = payload.email_address default payload.email default null
var fullName = trim((firstName ++ " " ++ lastName))
---
{
  customerId: (payload.id default payload.customerId default null) as String,
  fullName: if (isEmpty(fullName)) null else fullName,
  email: email,
  status: upper(payload.status default "unknown"),
  source: "enterprise-integration"
}
