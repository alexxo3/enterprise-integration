%dw 2.0
output application/java
---
{
  customerId: vars.customerId as String,
  correlationId: correlationId,
  requestPath: attributes.requestPath default null
}
