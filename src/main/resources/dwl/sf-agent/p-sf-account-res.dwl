%dw 2.0
output application/json
var result = payload[0] default payload
var sfId = result.id default result.Id default result.ID
var hasError = !isEmpty(result.errors)
var success = result.success default result.successful default (sfId != null) default (not hasError)
---
{
    id: sfId,
    created: success,
    (errors: result.errors) if hasError,
    (debug: result) if (sfId == null)
}