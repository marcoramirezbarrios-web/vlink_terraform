/*
  Operaciones y políticas de cada API
*/

resource "azurerm_api_management_api_operation" "res-3" {
  api_management_name = azurerm_api_management.res-1.name
  api_name            = "echo-api"
  description         = "A demonstration of a POST call based on the echo backend above. The request body is expected to contain JSON-formatted data (see example below). A policy is used to automatically transform any request sent in JSON directly to XML. In a real-world scenario this could be used to enable modern clients to speak to a legacy backend."
  display_name        = "Create resource"
  method              = "POST"
  operation_id        = "create-resource"
  resource_group_name = azurerm_resource_group.res-0.name
  url_template        = "/resource"
  request {
    description = ""
    representation {
      content_type = "application/json"
      schema_id    = ""
      type_name    = ""
      example {
        description = ""
        name        = "default"
        summary     = ""
        value = jsonencode({
          avgSpeed    = 90
          maxSpeed    = 125
          speedUnit   = "mph"
          vehicleType = "train"
        })
      }
    }
  }
  response {
    description = ""
    status_code = 200
  }
  depends_on = [
    azurerm_api_management_api.res-2,
  ]
}

resource "azurerm_api_management_api_operation_policy" "res-4" {
  api_management_name = azurerm_api_management.res-1.name
  api_name            = "echo-api"
  operation_id        = "create-resource"
  resource_group_name = azurerm_resource_group.res-0.name
  xml_content         = "<policies>\r\n\t<inbound>\r\n\t\t<base />\r\n\t\t<json-to-xml apply=\"always\" consider-accept-header=\"false\" />\r\n\t</inbound>\r\n\t<backend>\r\n\t\t<base />\r\n\t</backend>\r\n\t<outbound>\r\n\t\t<base />\r\n\t</outbound>\r\n</policies>"
  depends_on = [
    azurerm_api_management_api_operation.res-3,
  ]
}

resource "azurerm_api_management_api_operation" "res-5" {
  api_management_name = azurerm_api_management.res-1.name
  api_name            = "echo-api"
  description         = "A demonstration of a PUT call handled by the same \"echo\" backend as above. You can now specify a request body in addition to headers and it will be returned as well."
  display_name        = "Modify Resource"
  method              = "PUT"
  operation_id        = "modify-resource"
  resource_group_name = azurerm_resource_group.res-0.name
  url_template        = "/resource"
  request {
    description = ""
  }
  response {
    description = ""
    status_code = 200
  }
  depends_on = [
    azurerm_api_management_api.res-2,
  ]
}

resource "azurerm_api_management_api_operation" "res-6" {
  api_management_name = azurerm_api_management.res-1.name
  api_name            = "echo-api"
  description         = "A demonstration of a DELETE call which traditionally deletes the resource. It is based on the same \"echo\" backend as in all other operations so nothing is actually deleted."
  display_name        = "Remove resource"
  method              = "DELETE"
  operation_id        = "remove-resource"
  resource_group_name = azurerm_resource_group.res-0.name
  url_template        = "/resource"
  request {
    description = ""
  }
  response {
    description = ""
    status_code = 200
  }
  depends_on = [
    azurerm_api_management_api.res-2,
  ]
}

resource "azurerm_api_management_api_operation" "res-7" {
  api_management_name = azurerm_api_management.res-1.name
  api_name            = "echo-api"
  description         = "The HEAD operation returns only headers. In this demonstration a policy is used to set additional headers when the response is returned and to enable JSONP."
  display_name        = "Retrieve header only"
  method              = "HEAD"
  operation_id        = "retrieve-header-only"
  resource_group_name = azurerm_resource_group.res-0.name
  url_template        = "/resource"
  request {
    description = ""
  }
  response {
    description = ""
    status_code = 200
  }
  depends_on = [
    azurerm_api_management_api.res-2,
  ]
}

resource "azurerm_api_management_api_operation_policy" "res-8" {
  api_management_name = azurerm_api_management.res-1.name
  api_name            = "echo-api"
  operation_id        = "retrieve-header-only"
  resource_group_name = azurerm_resource_group.res-0.name
  xml_content         = "<policies>\r\n\t<inbound>\r\n\t\t<base />\r\n\t</inbound>\r\n\t<backend>\r\n\t\t<base />\r\n\t</backend>\r\n\t<outbound>\r\n\t\t<base />\r\n\t\t<set-header name=\"X-My-Sample\" exists-action=\"override\">\r\n\t\t\t<value>This is a sample</value>\r\n\t\t\t<!-- for multiple headers with the same name add additional value elements -->\r\n\t\t</set-header>\r\n\t\t<jsonp callback-parameter-name=\"ProcessResponse\" />\r\n\t</outbound>\r\n</policies>"
  depends_on = [
    azurerm_api_management_api_operation.res-7,
  ]
}

resource "azurerm_api_management_api_operation" "res-9" {
  api_management_name = azurerm_api_management.res-1.name
  api_name            = "echo-api"
  description         = "A demonstration of a GET call on a sample resource. It is handled by an \"echo\" backend which returns a response equal to the request (the supplied headers and body are being returned as received)."
  display_name        = "Retrieve resource"
  method              = "GET"
  operation_id        = "retrieve-resource"
  resource_group_name = azurerm_resource_group.res-0.name
  url_template        = "/resource"
  request {
    description = ""
    query_parameter {
      default_value = "sample"
      description   = "A sample parameter that is required and has a default value of \"sample\"."
      name          = "param1"
      required      = true
      schema_id     = ""
      type          = "string"
      type_name     = ""
      values        = ["sample"]
    }
    query_parameter {
      default_value = ""
      description   = "Another sample parameter, set to not required."
      name          = "param2"
      required      = false
      schema_id     = ""
      type          = "number"
      type_name     = ""
      values        = []
    }
  }
  response {
    description = "Returned in all cases."
    status_code = 200
  }
  depends_on = [
    azurerm_api_management_api.res-2,
  ]
}

resource "azurerm_api_management_api_operation" "res-10" {
  api_management_name = azurerm_api_management.res-1.name
  api_name            = "echo-api"
  description         = "A demonstration of a GET call with caching enabled on the same \"echo\" backend as above. Cache TTL is set to 1 hour. When you make the first request the headers you supplied will be cached. Subsequent calls will return the same headers as the first time even if you change them in your request."
  display_name        = "Retrieve resource (cached)"
  method              = "GET"
  operation_id        = "retrieve-resource-cached"
  resource_group_name = azurerm_resource_group.res-0.name
  url_template        = "/resource-cached"
  request {
    description = ""
    query_parameter {
      default_value = "sample"
      description   = "A sample parameter that is required and has a default value of \"sample\"."
      name          = "param1"
      required      = true
      schema_id     = ""
      type          = "string"
      type_name     = ""
      values        = ["sample"]
    }
    query_parameter {
      default_value = ""
      description   = "Another sample parameter, set to not required."
      name          = "param2"
      required      = false
      schema_id     = ""
      type          = "string"
      type_name     = ""
      values        = []
    }
  }
  response {
    description = ""
    status_code = 200
  }
  depends_on = [
    azurerm_api_management_api.res-2,
  ]
}

resource "azurerm_api_management_api_operation_policy" "res-11" {
  api_management_name = azurerm_api_management.res-1.name
  api_name            = "echo-api"
  operation_id        = "retrieve-resource-cached"
  resource_group_name = azurerm_resource_group.res-0.name
  xml_content         = "<policies>\r\n\t<inbound>\r\n\t\t<base />\r\n\t\t<cache-lookup vary-by-developer=\"false\" vary-by-developer-groups=\"false\">\r\n\t\t\t<vary-by-header>Accept</vary-by-header>\r\n\t\t\t<vary-by-header>Accept-Charset</vary-by-header>\r\n\t\t</cache-lookup>\r\n\t\t<rewrite-uri template=\"/resource\" />\r\n\t</inbound>\r\n\t<backend>\r\n\t\t<base />\r\n\t</backend>\r\n\t<outbound>\r\n\t\t<base />\r\n\t\t<cache-store duration=\"3600\" />\r\n\t</outbound>\r\n</policies>"
  depends_on = [
    azurerm_api_management_api_operation.res-10,
  ]
}

resource "azurerm_api_management_api_operation" "res-13" {
  api_management_name = azurerm_api_management.res-1.name
  api_name            = "voycelink-ats-api"
  description         = "Create candidate"
  display_name        = "Create candidate"
  method              = "POST"
  operation_id        = "CandidatesController_createCandidate"
  resource_group_name = azurerm_resource_group.res-0.name
  url_template        = "/candidates"
  request {
    description = ""
    header {
      default_value = ""
      description   = ""
      name          = "x-tenant-id"
      required      = true
      schema_id     = "68e37bb8fb42680670972585"
      type          = ""
      type_name     = "CandidatesPostRequest"
      values        = []
    }
    representation {
      content_type = "multipart/form-data"
      schema_id    = ""
      type_name    = ""
      form_parameter {
        default_value = ""
        description   = "Candidate name"
        name          = "name"
        required      = true
        schema_id     = ""
        type          = "string"
        type_name     = ""
        values        = []
      }
      form_parameter {
        default_value = ""
        description   = "Candidate last name"
        name          = "lastName"
        required      = false
        schema_id     = ""
        type          = "string"
        type_name     = ""
        values        = []
      }
      form_parameter {
        default_value = ""
        description   = "Candidate phone number"
        name          = "phone"
        required      = false
        schema_id     = ""
        type          = "string"
        type_name     = ""
        values        = []
      }
      form_parameter {
        default_value = ""
        description   = "Candidate email address"
        name          = "email"
        required      = true
        schema_id     = ""
        type          = "string"
        type_name     = ""
        values        = []
      }
      form_parameter {
        default_value = ""
        description   = "Candidate country"
        name          = "country"
        required      = false
        schema_id     = ""
        type          = "string"
        type_name     = ""
        values        = []
      }
      form_parameter {
        default_value = ""
        description   = "Gender of the candidate"
        name          = "gender"
        required      = false
        schema_id     = ""
        type          = ""
        type_name     = ""
        values        = []
      }
      form_parameter {
        default_value = ""
        description   = "Candidate address"
        name          = "address"
        required      = false
        schema_id     = ""
        type          = "string"
        type_name     = ""
        values        = []
      }
      form_parameter {
        default_value = ""
        description   = "Candidate date of birth"
        name          = "dateOfBirth"
        required      = false
        schema_id     = ""
        type          = "string"
        type_name     = ""
        values        = []
      }
      form_parameter {
        default_value = ""
        description   = "Candidate degree"
        name          = "degree"
        required      = false
        schema_id     = ""
        type          = "string"
        type_name     = ""
        values        = []
      }
      form_parameter {
        default_value = ""
        description   = "Candidate years of experience"
        name          = "yearsOfExperience"
        required      = false
        schema_id     = ""
        type          = "number"
        type_name     = ""
        values        = []
      }
      form_parameter {
        default_value = ""
        description   = "Candidate skills"
        name          = "skills"
        required      = false
        schema_id     = ""
        type          = "array"
        type_name     = ""
        values        = []
      }
      form_parameter {
        default_value = ""
        description   = "Candidate languages"
        name          = "languages"
        required      = false
        schema_id     = ""
        type          = "array"
        type_name     = ""
        values        = []
      }
      form_parameter {
        default_value = ""
        description   = "Candidate applied at date"
        name          = "appliedAt"
        required      = false
        schema_id     = ""
        type          = "string"
        type_name     = ""
        values        = []
      }
      form_parameter {
        default_value = ""
        description   = "Candidate avatar image"
        name          = "avatar"
        required      = false
        schema_id     = ""
        type          = "string"
        type_name     = ""
        values        = []
      }
      form_parameter {
        default_value = ""
        description   = "Candidate resume file"
        name          = "resume"
        required      = false
        schema_id     = ""
        type          = "string"
        type_name     = ""
        values        = []
      }
    }
  }
  response {
    description = "Create candidate"
    status_code = 201
    representation {
      content_type = "application/json"
      schema_id    = "68e37bb8fb42680670972585"
      type_name    = "CandidateCreateResponseDto"
      example {
        description = ""
        name        = "default"
        summary     = ""
        value = jsonencode({
          address              = "123 Main St, City"
          appliedAt            = "2024-06-01T12:00:00Z"
          avatarUrl            = "https://example.com/avatar.jpg"
          completedName        = "John Doe"
          country              = "USA"
          createdAt            = "2024-06-01T12:00:00Z"
          dateOfBirth          = "1990-01-01T12:00:00Z"
          degree               = "Bachelor of Science"
          deletedAt            = "2024-06-03T12:00:00Z"
          email                = "john.doe@example.com"
          gender               = "male"
          hasOpeningAssignment = true
          id                   = "cand1j8l2x0005yj2lnijlug1i"
          languages = [{
            candidateId = "cand1j8l2x0005yj2lnijlug1i"
            languageId  = "lang1j8l2x0005yj2lnijlug1i"
            tenantId    = "tenant123"
          }]
          lastName  = "Doe"
          name      = "John"
          phone     = "+1234567890"
          resumeUrl = "https://example.com/resume.pdf"
          skills = [{
            createdAt = "2023-01-01T12:00:00Z"
            id        = "sk1j8l2x0005yj2lnijlug1i"
            name      = "JavaScript"
            tenantId  = "tenant123"
            updatedAt = "2023-06-01T12:00:00Z"
          }]
          updatedAt         = "2024-06-02T12:00:00Z"
          yearsOfExperience = 5
        })
      }
    }
  }
  depends_on = [
    azurerm_api_management_api.res-12,
  ]
}

resource "azurerm_api_management_api_operation" "res-15" {
  api_management_name = azurerm_api_management.res-1.name
  api_name            = "voycelink-ats-api"
  description         = "Delete multiple candidates"
  display_name        = "Delete multiple candidates"
  method              = "DELETE"
  operation_id        = "CandidatesController_deleteCandidates"
  resource_group_name = azurerm_resource_group.res-0.name
  url_template        = "/candidates"
  request {
    description = ""
    header {
      default_value = ""
      description   = ""
      name          = "x-tenant-id"
      required      = true
      schema_id     = "68e37bb8fb42680670972585"
      type          = ""
      type_name     = "CandidatesDeleteRequest"
      values        = []
    }
    representation {
      content_type = "application/json"
      schema_id    = "68e37bb8fb42680670972585"
      type_name    = "DeleteCandidatesRequestDto"
      example {
        description = ""
        name        = "default"
        summary     = ""
        value = jsonencode({
          candidateIds = ["candidate-id-1", "candidate-id-2"]
        })
      }
    }
  }
  response {
    description = "Candidates deleted successfully"
    status_code = 200
    representation {
      content_type = "application/json"
      schema_id    = "68e37bb8fb42680670972585"
      type_name    = "CandidatesDelete200ApplicationJsonResponse"
      example {
        description = ""
        name        = "default"
        summary     = ""
        value = jsonencode({
          deletedCount = 2
        })
      }
    }
  }
  depends_on = [
    azurerm_api_management_api.res-12,
  ]
}

resource "azurerm_api_management_api_operation" "res-17" {
  api_management_name = azurerm_api_management.res-1.name
  api_name            = "voycelink-ats-api"
  description         = "Get all candidate languages"
  display_name        = "Get all candidate languages"
  method              = "GET"
  operation_id        = "CandidatesController_getAllCandidateLanguages"
  resource_group_name = azurerm_resource_group.res-0.name
  url_template        = "/candidates/languages"
  request {
    description = ""
    header {
      default_value = ""
      description   = ""
      name          = "x-tenant-id"
      required      = true
      schema_id     = "68e37bb8fb42680670972585"
      type          = ""
      type_name     = "CandidatesLanguagesGetRequest"
      values        = []
    }
  }
  response {
    description = "Get all candidate languages"
    status_code = 200
    representation {
      content_type = "application/json"
      schema_id    = "68e37bb8fb42680670972585"
      type_name    = "CandidatesLanguagesGet200ApplicationJsonResponse"
      example {
        description = ""
        name        = "default"
        summary     = ""
        value       = jsonencode(["string"])
      }
    }
  }
  depends_on = [
    azurerm_api_management_api.res-12,
  ]
}

resource "azurerm_api_management_api_operation" "res-19" {
  api_management_name = azurerm_api_management.res-1.name
  api_name            = "voycelink-ats-api"
  description         = "Get candidate by ID"
  display_name        = "Get candidate by ID"
  method              = "GET"
  operation_id        = "CandidatesController_getCandidate"
  resource_group_name = azurerm_resource_group.res-0.name
  url_template        = "/candidates/{id}"
  request {
    description = ""
    header {
      default_value = ""
      description   = ""
      name          = "x-tenant-id"
      required      = true
      schema_id     = "68e37bb8fb42680670972585"
      type          = ""
      type_name     = "Candidates-id-GetRequest-1"
      values        = []
    }
  }
  response {
    description = "Get candidate by ID"
    status_code = 200
    representation {
      content_type = "application/json"
      schema_id    = "68e37bb8fb42680670972585"
      type_name    = "CandidatesGetByIdResponseDto"
      example {
        description = ""
        name        = "default"
        summary     = ""
        value = jsonencode({
          data = [{
            address           = "string"
            appliedAt         = "string"
            assignments       = [{}]
            avatarUrl         = "string"
            country           = "string"
            createdAt         = "string"
            createdBy         = {}
            createdById       = "string"
            dateOfBirth       = "string"
            degree            = "string"
            email             = "string"
            gender            = "string"
            id                = "string"
            languages         = ["string"]
            lastName          = "string"
            name              = "string"
            phone             = {}
            resumeUrl         = {}
            skills            = ["string"]
            updatedAt         = "string"
            yearsOfExperience = 0
          }]
          message = "The request was successful"
          status  = 200
          success = true
        })
      }
    }
  }
  template_parameter {
    default_value = ""
    description   = ""
    name          = "id"
    required      = true
    schema_id     = "68e37bb8fb42680670972585"
    type          = "string"
    type_name     = "Candidates-id-GetRequest"
    values        = []
  }
  depends_on = [
    azurerm_api_management_api.res-12,
  ]
}

resource "azurerm_api_management_api_operation" "res-21" {
  api_management_name = azurerm_api_management.res-1.name
  api_name            = "voycelink-ats-api"
  description         = "Get candidate CV by ID"
  display_name        = "Get candidate CV by ID"
  method              = "GET"
  operation_id        = "CandidatesController_getCandidateCV"
  resource_group_name = azurerm_resource_group.res-0.name
  url_template        = "/candidates/{id}/cv"
  request {
    description = ""
    header {
      default_value = ""
      description   = ""
      name          = "x-tenant-id"
      required      = true
      schema_id     = "68e37bb8fb42680670972585"
      type          = ""
      type_name     = "Candidates-id-CvGetRequest-1"
      values        = []
    }
  }
  response {
    description = "The signature has expired or has been tampered with"
    status_code = 403
  }
  response {
    description = "CV not found for this candidate"
    status_code = 404
  }
  response {
    description = ""
    status_code = 200
    representation {
      content_type = "application/json"
      schema_id    = "68e37bb8fb42680670972585"
      type_name    = "CandidateCVResponseDto"
      example {
        description = ""
        name        = "default"
        summary     = ""
        value = jsonencode({
          url = "string"
        })
      }
    }
  }
  response {
    description = ""
    status_code = 500
    representation {
      content_type = "application/json"
      schema_id    = "68e37bb8fb42680670972585"
      type_name    = "CandidateCVResponseDto"
      example {
        description = ""
        name        = "default"
        summary     = ""
        value = jsonencode({
          url = "string"
        })
      }
    }
  }
  template_parameter {
    default_value = ""
    description   = ""
    name          = "id"
    required      = true
    schema_id     = "68e37bb8fb42680670972585"
    type          = "string"
    type_name     = "Candidates-id-CvGetRequest"
    values        = []
  }
  depends_on = [
    azurerm_api_management_api.res-12,
  ]
}

resource "azurerm_api_management_api_operation" "res-23" {
  api_management_name = azurerm_api_management.res-1.name
  api_name            = "voycelink-ats-api"
  description         = "Get candidates"
  display_name        = "Get candidates"
  method              = "GET"
  operation_id        = "CandidatesController_getCandidates"
  resource_group_name = azurerm_resource_group.res-0.name
  url_template        = "/candidates"
  request {
    description = ""
    header {
      default_value = ""
      description   = ""
      name          = "x-tenant-id"
      required      = true
      schema_id     = "68e37bb8fb42680670972585"
      type          = ""
      type_name     = "CandidatesGetRequest-5"
      values        = []
    }
    query_parameter {
      default_value = "10"
      description   = "Number of items to return"
      name          = "take"
      required      = false
      schema_id     = "68e37bb8fb42680670972585"
      type          = "number"
      type_name     = "CandidatesGetRequest"
      values        = []
    }
    query_parameter {
      default_value = "0"
      description   = "Number of items to skip"
      name          = "skip"
      required      = false
      schema_id     = "68e37bb8fb42680670972585"
      type          = "number"
      type_name     = "CandidatesGetRequest-1"
      values        = []
    }
    query_parameter {
      default_value = ""
      description   = "Search term to filter candidates"
      name          = "search"
      required      = false
      schema_id     = "68e37bb8fb42680670972585"
      type          = "string"
      type_name     = "CandidatesGetRequest-2"
      values        = []
    }
    query_parameter {
      default_value = ""
      description   = "Month of application to filter candidates"
      name          = "appliedMonth"
      required      = false
      schema_id     = "68e37bb8fb42680670972585"
      type          = "string"
      type_name     = "CandidatesGetRequest-3"
      values        = []
    }
    query_parameter {
      default_value = ""
      description   = "Languages to filter candidates"
      name          = "languages"
      required      = false
      schema_id     = "68e37bb8fb42680670972585"
      type          = "array"
      type_name     = "CandidatesGetRequest-4"
      values        = []
    }
  }
  response {
    description = "Get candidates"
    status_code = 200
    representation {
      content_type = "application/json"
      schema_id    = "68e37bb8fb42680670972585"
      type_name    = "CandidatesGetResponseDto"
      example {
        description = ""
        name        = "default"
        summary     = ""
        value = jsonencode({
          data = [{
            address           = "string"
            appliedAt         = "string"
            assignments       = [{}]
            avatarUrl         = "string"
            country           = "string"
            createdAt         = "string"
            createdBy         = {}
            createdById       = "string"
            dateOfBirth       = "string"
            degree            = "string"
            email             = "string"
            gender            = "string"
            id                = "string"
            languages         = ["string"]
            lastName          = "string"
            name              = "string"
            phone             = {}
            resumeUrl         = {}
            skills            = ["string"]
            updatedAt         = "string"
            yearsOfExperience = 0
          }]
          message = "The request was successful"
          metadata = {
            limit = 10
            page  = 1
            total = 1
          }
          status  = 200
          success = true
        })
      }
    }
  }
  depends_on = [
    azurerm_api_management_api.res-12,
  ]
}

resource "azurerm_api_management_api_operation" "res-25" {
  api_management_name = azurerm_api_management.res-1.name
  api_name            = "voycelink-ats-api"
  description         = "Update candidate"
  display_name        = "Update candidate"
  method              = "PUT"
  operation_id        = "CandidatesController_updateCandidate"
  resource_group_name = azurerm_resource_group.res-0.name
  url_template        = "/candidates/{id}"
  request {
    description = ""
    header {
      default_value = ""
      description   = ""
      name          = "x-tenant-id"
      required      = true
      schema_id     = "68e37bb8fb42680670972585"
      type          = ""
      type_name     = "Candidates-id-PutRequest-1"
      values        = []
    }
    representation {
      content_type = "multipart/form-data"
      schema_id    = ""
      type_name    = ""
      form_parameter {
        default_value = ""
        description   = "Candidate name"
        name          = "name"
        required      = true
        schema_id     = ""
        type          = "string"
        type_name     = ""
        values        = []
      }
      form_parameter {
        default_value = ""
        description   = "Candidate last name"
        name          = "lastName"
        required      = false
        schema_id     = ""
        type          = "string"
        type_name     = ""
        values        = []
      }
      form_parameter {
        default_value = ""
        description   = "Candidate phone number"
        name          = "phone"
        required      = false
        schema_id     = ""
        type          = "string"
        type_name     = ""
        values        = []
      }
      form_parameter {
        default_value = ""
        description   = "Candidate email address"
        name          = "email"
        required      = true
        schema_id     = ""
        type          = "string"
        type_name     = ""
        values        = []
      }
      form_parameter {
        default_value = ""
        description   = "Candidate country"
        name          = "country"
        required      = false
        schema_id     = ""
        type          = "string"
        type_name     = ""
        values        = []
      }
      form_parameter {
        default_value = ""
        description   = "Gender of the candidate"
        name          = "gender"
        required      = false
        schema_id     = ""
        type          = ""
        type_name     = ""
        values        = []
      }
      form_parameter {
        default_value = ""
        description   = "Candidate address"
        name          = "address"
        required      = false
        schema_id     = ""
        type          = "string"
        type_name     = ""
        values        = []
      }
      form_parameter {
        default_value = ""
        description   = "Candidate date of birth"
        name          = "dateOfBirth"
        required      = false
        schema_id     = ""
        type          = "string"
        type_name     = ""
        values        = []
      }
      form_parameter {
        default_value = ""
        description   = "Candidate degree"
        name          = "degree"
        required      = false
        schema_id     = ""
        type          = "string"
        type_name     = ""
        values        = []
      }
      form_parameter {
        default_value = ""
        description   = "Candidate years of experience"
        name          = "yearsOfExperience"
        required      = false
        schema_id     = ""
        type          = "number"
        type_name     = ""
        values        = []
      }
      form_parameter {
        default_value = ""
        description   = "Candidate skills"
        name          = "skills"
        required      = false
        schema_id     = ""
        type          = "array"
        type_name     = ""
        values        = []
      }
      form_parameter {
        default_value = ""
        description   = "Candidate languages"
        name          = "languages"
        required      = false
        schema_id     = ""
        type          = "array"
        type_name     = ""
        values        = []
      }
      form_parameter {
        default_value = ""
        description   = "Candidate applied at date"
        name          = "appliedAt"
        required      = false
        schema_id     = ""
        type          = "string"
        type_name     = ""
        values        = []
      }
      form_parameter {
        default_value = ""
        description   = "Candidate avatar image"
        name          = "avatar"
        required      = false
        schema_id     = ""
        type          = "string"
        type_name     = ""
        values        = []
      }
      form_parameter {
        default_value = ""
        description   = "Candidate resume file"
        name          = "resume"
        required      = false
        schema_id     = ""
        type          = "string"
        type_name     = ""
        values        = []
      }
    }
  }
  response {
    description = "Update candidate"
    status_code = 201
    representation {
      content_type = "application/json"
      schema_id    = "68e37bb8fb42680670972585"
      type_name    = "CandidateUpdateResponseDto"
      example {
        description = ""
        name        = "default"
        summary     = ""
        value = jsonencode({
          address              = "123 Main St, City"
          appliedAt            = "2024-06-01T12:00:00Z"
          avatarUrl            = "https://example.com/avatar.jpg"
          completedName        = "John Doe"
          country              = "USA"
          createdAt            = "2024-06-01T12:00:00Z"
          dateOfBirth          = "1990-01-01T12:00:00Z"
          degree               = "Bachelor of Science"
          deletedAt            = "2024-06-03T12:00:00Z"
          email                = "john.doe@example.com"
          gender               = "male"
          hasOpeningAssignment = true
          id                   = "cand1j8l2x0005yj2lnijlug1i"
          languages = [{
            candidateId = "cand1j8l2x0005yj2lnijlug1i"
            languageId  = "lang1j8l2x0005yj2lnijlug1i"
            tenantId    = "tenant123"
          }]
          lastName  = "Doe"
          name      = "John"
          phone     = "+1234567890"
          resumeUrl = "https://example.com/resume.pdf"
          skills = [{
            createdAt = "2023-01-01T12:00:00Z"
            id        = "sk1j8l2x0005yj2lnijlug1i"
            name      = "JavaScript"
            tenantId  = "tenant123"
            updatedAt = "2023-06-01T12:00:00Z"
          }]
          tenantId          = "tenant123"
          updatedAt         = "2024-06-02T12:00:00Z"
          yearsOfExperience = 5
        })
      }
    }
  }
  template_parameter {
    default_value = ""
    description   = ""
    name          = "id"
    required      = true
    schema_id     = "68e37bb8fb42680670972585"
    type          = "string"
    type_name     = "Candidates-id-PutRequest"
    values        = []
  }
  depends_on = [
    azurerm_api_management_api.res-12,
  ]
}

resource "azurerm_api_management_api_operation" "res-27" {
  api_management_name = azurerm_api_management.res-1.name
  api_name            = "voycelink-ats-api"
  description         = ""
  display_name        = "DashboardController_getDashboard"
  method              = "GET"
  operation_id        = "DashboardController_getDashboard"
  resource_group_name = azurerm_resource_group.res-0.name
  url_template        = "/ats-dashboard"
  request {
    description = ""
    header {
      default_value = ""
      description   = ""
      name          = "x-tenant-id"
      required      = true
      schema_id     = "68e37bb8fb42680670972585"
      type          = ""
      type_name     = "Ats-dashboardGetRequest-5"
      values        = []
    }
    query_parameter {
      default_value = ""
      description   = ""
      name          = "startDate"
      required      = false
      schema_id     = "68e37bb8fb42680670972585"
      type          = "string"
      type_name     = "Ats-dashboardGetRequest"
      values        = []
    }
    query_parameter {
      default_value = ""
      description   = ""
      name          = "endDate"
      required      = false
      schema_id     = "68e37bb8fb42680670972585"
      type          = "string"
      type_name     = "Ats-dashboardGetRequest-1"
      values        = []
    }
    query_parameter {
      default_value = ""
      description   = ""
      name          = "statuses"
      required      = false
      schema_id     = "68e37bb8fb42680670972585"
      type          = "array"
      type_name     = "Ats-dashboardGetRequest-2"
      values        = []
    }
    query_parameter {
      default_value = ""
      description   = "Location to filter by"
      name          = "location"
      required      = false
      schema_id     = "68e37bb8fb42680670972585"
      type          = "string"
      type_name     = "Ats-dashboardGetRequest-3"
      values        = []
    }
    query_parameter {
      default_value = ""
      description   = ""
      name          = "jobOpeningId"
      required      = false
      schema_id     = "68e37bb8fb42680670972585"
      type          = "string"
      type_name     = "Ats-dashboardGetRequest-4"
      values        = []
    }
  }
  response {
    description = ""
    status_code = 200
    representation {
      content_type = "application/json"
      schema_id    = "68e37bb8fb42680670972585"
      type_name    = "DashboardDataResponse"
      example {
        description = ""
        name        = "default"
        summary     = ""
        value = jsonencode({
          avgHor  = ["string"]
          funnel  = ["string"]
          genders = ["string"]
          kpi = {
            active_candidates           = 0
            candidates_in_pipeline      = 0
            closed_positions_percentage = 0
            new_candidates              = 0
            open_positions_percentage   = 0
            total_assignments           = 0
          }
          map = ["string"]
          stats = {
            averageDays = {
              accepted   = [14, 12, 10, 0, 1, 4]
              inProgress = [7, 6, 5, 1, 3, 6]
              rejected   = [3, 2, 1, 14, 12, 10]
            }
            candidateCounts = ["14", "12", "10", "0", "1", "4"]
            data = {
              acceptedCounts   = ["10", "5", "7", "4", "5", "1"]
              inProgressCounts = ["5", "4", "6", "2", "3", "1"]
              rejectedCounts   = ["2", "3", "1", "10", "5", "7"]
            }
            labels = ["December", "January", "February", "March", "April", "May"]
          }
          topLanguages = ["string"]
        })
      }
    }
  }
  depends_on = [
    azurerm_api_management_api.res-12,
  ]
}

resource "azurerm_api_management_api_operation" "res-29" {
  api_management_name = azurerm_api_management.res-1.name
  api_name            = "voycelink-ats-api"
  description         = ""
  display_name        = "EmailTemplateController_getEmailTemplate"
  method              = "GET"
  operation_id        = "EmailTemplateController_getEmailTemplate"
  resource_group_name = azurerm_resource_group.res-0.name
  url_template        = "/settings/email-templates/{id}"
  request {
    description = ""
    header {
      default_value = ""
      description   = ""
      name          = "x-tenant-id"
      required      = true
      schema_id     = "68e37bb8fb42680670972585"
      type          = ""
      type_name     = "SettingsEmail-templates-id-GetRequest-1"
      values        = []
    }
  }
  response {
    description = ""
    status_code = 200
  }
  template_parameter {
    default_value = ""
    description   = ""
    name          = "id"
    required      = true
    schema_id     = "68e37bb8fb42680670972585"
    type          = "string"
    type_name     = "SettingsEmail-templates-id-GetRequest"
    values        = []
  }
  depends_on = [
    azurerm_api_management_api.res-12,
  ]
}

resource "azurerm_api_management_api_operation" "res-31" {
  api_management_name = azurerm_api_management.res-1.name
  api_name            = "voycelink-ats-api"
  description         = ""
  display_name        = "EmailTemplateController_getEmailTemplates"
  method              = "GET"
  operation_id        = "EmailTemplateController_getEmailTemplates"
  resource_group_name = azurerm_resource_group.res-0.name
  url_template        = "/settings/email-templates"
  request {
    description = ""
    header {
      default_value = ""
      description   = ""
      name          = "x-tenant-id"
      required      = true
      schema_id     = "68e37bb8fb42680670972585"
      type          = ""
      type_name     = "SettingsEmail-templatesGetRequest"
      values        = []
    }
  }
  response {
    description = ""
    status_code = 200
  }
  depends_on = [
    azurerm_api_management_api.res-12,
  ]
}

resource "azurerm_api_management_api_operation" "res-33" {
  api_management_name = azurerm_api_management.res-1.name
  api_name            = "voycelink-ats-api"
  description         = ""
  display_name        = "EmailTemplateController_updateEmailTemplate"
  method              = "PUT"
  operation_id        = "EmailTemplateController_updateEmailTemplate"
  resource_group_name = azurerm_resource_group.res-0.name
  url_template        = "/settings/email-templates/{id}"
  request {
    description = ""
    header {
      default_value = ""
      description   = ""
      name          = "x-tenant-id"
      required      = true
      schema_id     = "68e37bb8fb42680670972585"
      type          = ""
      type_name     = "SettingsEmail-templates-id-PutRequest-1"
      values        = []
    }
  }
  response {
    description = ""
    status_code = 200
  }
  template_parameter {
    default_value = ""
    description   = ""
    name          = "id"
    required      = true
    schema_id     = "68e37bb8fb42680670972585"
    type          = "string"
    type_name     = "SettingsEmail-templates-id-PutRequest"
    values        = []
  }
  depends_on = [
    azurerm_api_management_api.res-12,
  ]
}

resource "azurerm_api_management_api_operation" "res-35" {
  api_management_name = azurerm_api_management.res-1.name
  api_name            = "voycelink-ats-api"
  description         = "Evaluate job assignment"
  display_name        = "Evaluate job assignment"
  method              = "PATCH"
  operation_id        = "JobAssignmentsController_evaluateJobAssignment"
  resource_group_name = azurerm_resource_group.res-0.name
  url_template        = "/assignments/{id}/evaluate"
  request {
    description = ""
    header {
      default_value = ""
      description   = ""
      name          = "x-tenant-id"
      required      = true
      schema_id     = "68e37bb8fb42680670972585"
      type          = ""
      type_name     = "Assignments-id-EvaluatePatchRequest-1"
      values        = []
    }
    representation {
      content_type = "application/json"
      schema_id    = "68e37bb8fb42680670972585"
      type_name    = "EvaluateJobAssignmentsRequestDto"
      example {
        description = ""
        name        = "default"
        summary     = ""
        value = jsonencode({
          status = "in_progress"
        })
      }
    }
  }
  response {
    description = "Evaluate job assignment"
    status_code = 200
    representation {
      content_type = "application/json"
      schema_id    = "68e37bb8fb42680670972585"
      type_name    = "EvaluateJobAssignmentsRequestDto"
      example {
        description = ""
        name        = "default"
        summary     = ""
        value = jsonencode({
          status = "in_progress"
        })
      }
    }
  }
  template_parameter {
    default_value = ""
    description   = ""
    name          = "id"
    required      = true
    schema_id     = "68e37bb8fb42680670972585"
    type          = "string"
    type_name     = "Assignments-id-EvaluatePatchRequest"
    values        = []
  }
  depends_on = [
    azurerm_api_management_api.res-12,
  ]
}

resource "azurerm_api_management_api_operation" "res-37" {
  api_management_name = azurerm_api_management.res-1.name
  api_name            = "voycelink-ats-api"
  description         = ""
  display_name        = "JobAssignmentsController_getJobAssignment"
  method              = "GET"
  operation_id        = "JobAssignmentsController_getJobAssignment"
  resource_group_name = azurerm_resource_group.res-0.name
  url_template        = "/assignments/{id}"
  request {
    description = ""
    header {
      default_value = ""
      description   = ""
      name          = "x-tenant-id"
      required      = true
      schema_id     = "68e37bb8fb42680670972585"
      type          = ""
      type_name     = "Assignments-id-GetRequest-1"
      values        = []
    }
  }
  response {
    description = ""
    status_code = 200
  }
  template_parameter {
    default_value = ""
    description   = ""
    name          = "id"
    required      = true
    schema_id     = "68e37bb8fb42680670972585"
    type          = "string"
    type_name     = "Assignments-id-GetRequest"
    values        = []
  }
  depends_on = [
    azurerm_api_management_api.res-12,
  ]
}

resource "azurerm_api_management_api_operation" "res-39" {
  api_management_name = azurerm_api_management.res-1.name
  api_name            = "voycelink-ats-api"
  description         = "Get job assignments"
  display_name        = "Get job assignments"
  method              = "GET"
  operation_id        = "JobAssignmentsController_getJobAssignments"
  resource_group_name = azurerm_resource_group.res-0.name
  url_template        = "/assignments?skip={skip}&take={take}"
  request {
    description = ""
    header {
      default_value = ""
      description   = ""
      name          = "x-tenant-id"
      required      = true
      schema_id     = "68e37bb8fb42680670972585"
      type          = ""
      type_name     = "AssignmentsGetRequest-8"
      values        = []
    }
    query_parameter {
      default_value = ""
      description   = "Name"
      name          = "search"
      required      = false
      schema_id     = "68e37bb8fb42680670972585"
      type          = "string"
      type_name     = "AssignmentsGetRequest"
      values        = []
    }
    query_parameter {
      default_value = ""
      description   = "Current stage"
      name          = "currentStage"
      required      = false
      schema_id     = "68e37bb8fb42680670972585"
      type          = "string"
      type_name     = "AssignmentsGetRequest-1"
      values        = []
    }
    query_parameter {
      default_value = ""
      description   = "Customer ID"
      name          = "customerId"
      required      = false
      schema_id     = "68e37bb8fb42680670972585"
      type          = "string"
      type_name     = "AssignmentsGetRequest-2"
      values        = []
    }
    query_parameter {
      default_value = ""
      description   = "Job opening ID"
      name          = "jobOpeningId"
      required      = false
      schema_id     = "68e37bb8fb42680670972585"
      type          = "string"
      type_name     = "AssignmentsGetRequest-3"
      values        = []
    }
    query_parameter {
      default_value = ""
      description   = "Review status"
      name          = "reviewerStatus"
      required      = false
      schema_id     = "68e37bb8fb42680670972585"
      type          = "string"
      type_name     = "AssignmentsGetRequest-4"
      values        = []
    }
    query_parameter {
      default_value = ""
      description   = "Candidate ID"
      name          = "candidateId"
      required      = false
      schema_id     = "68e37bb8fb42680670972585"
      type          = "string"
      type_name     = "AssignmentsGetRequest-5"
      values        = []
    }
  }
  response {
    description = "Get job asignments"
    status_code = 200
    representation {
      content_type = "application/json"
      schema_id    = "68e37bb8fb42680670972585"
      type_name    = "GetJobAssignmentsResponseDto"
      example {
        description = ""
        name        = "default"
        summary     = ""
        value = jsonencode({
          candidateId  = "cmafirxeu0003gjeku22b53r8"
          country      = "Argentina"
          createdAt    = "2025-05-08T17:57:26.224Z"
          currentStage = "Interview"
          email        = "miguel.torres@example.com"
          fullName     = "Miguel Torres"
          id           = "cmafo6mog00066susplby7yad"
          jobOpening = {
            amount          = "11.24"
            assignmentCount = 0
            created_at      = "2025-05-24T01:09:55.256Z"
            customer = {
              id   = "cmasdr9me000108l4cwy0d2yt"
              name = "Claro"
            }
            customerId     = "cmasdr9me000108l4cwy0d2yt"
            description    = "Remote para qa"
            detailLocation = "State"
            id             = "cmb1j8l2x0005yj2lnijlug1i"
            languageIds    = ["string"]
            languages = [{
              candidateId = "cand1j8l2x0005yj2lnijlug1i"
              languageId  = "lang1j8l2x0005yj2lnijlug1i"
              tenantId    = "tenant123"
            }]
            location = "Egypt"
            payUnit  = "hour"
            rates = [{
              amount         = 5.26
              channel        = "video"
              created_at     = "2025-05-23T23:23:51.184Z"
              customer_id    = "cmasdr9me000108l4cwy0d2yt"
              id             = "cmb1fgb130001w3agc1j8e1q4"
              job_opening_id = "cmb1fg4vi0000w3ag3nfv2mpt"
              language_id    = "1"
              speacility_id  = "1"
              status         = true
              tenant_id      = "develop"
              updated_at     = null
            }]
            requirements = "Bachelor's degree in Computer Science"
            stageOwners = [{
              createdAt    = "2025-05-23T23:23:51.184Z"
              departmentId = "cmb1fg4vi0000w3ag3nfv2mpt"
              groupId      = "cmb1fg4vi0000w3ag3nfv2mpt"
              id           = "cmb1fgb130001w3agc1j8e1q4"
              jobOpeningId = "cmb1fg4vi0000w3ag3nfv2mpt"
              position     = 1
              stageName    = "QA"
              status       = true
              tenantId     = "develop"
              type         = "department"
              updatedAt    = "2025-05-23T23:23:51.184Z"
            }]
            status     = "Open"
            title      = "Vacante para QA"
            typeWork   = "Remote"
            updated_at = "2025-05-27T18:52:25.156Z"
            vacancies  = 1
          }
          jobOpeningId      = "cmabbls3g00029lurb5jq0y7k"
          languages         = ["Spanish"]
          note              = null
          phone             = "+54 11 5555 9012"
          recruiterId       = null
          result            = "UNKNOWN"
          resultReason      = null
          reviewerStatus    = "pending"
          updatedAt         = "2025-05-08T17:57:26.224Z"
          yearsOfExperience = 5
        })
      }
    }
  }
  template_parameter {
    default_value = ""
    description   = "Number of records to skip (pagination)"
    name          = "skip"
    required      = true
    schema_id     = "68e37bb8fb42680670972585"
    type          = "number"
    type_name     = "AssignmentsGetRequest-6"
    values        = []
  }
  template_parameter {
    default_value = ""
    description   = "Number of records to take (pagination)"
    name          = "take"
    required      = true
    schema_id     = "68e37bb8fb42680670972585"
    type          = "number"
    type_name     = "AssignmentsGetRequest-7"
    values        = []
  }
  depends_on = [
    azurerm_api_management_api.res-12,
  ]
}

resource "azurerm_api_management_api_operation" "res-41" {
  api_management_name = azurerm_api_management.res-1.name
  api_name            = "voycelink-ats-api"
  description         = ""
  display_name        = "JobAssignmentsController_getMainStageTimeline"
  method              = "GET"
  operation_id        = "JobAssignmentsController_getMainStageTimeline"
  resource_group_name = azurerm_resource_group.res-0.name
  url_template        = "/assignments/{id}/timeline"
  request {
    description = ""
    header {
      default_value = ""
      description   = ""
      name          = "x-tenant-id"
      required      = true
      schema_id     = "68e37bb8fb42680670972585"
      type          = ""
      type_name     = "Assignments-id-TimelineGetRequest-1"
      values        = []
    }
  }
  response {
    description = ""
    status_code = 200
  }
  template_parameter {
    default_value = ""
    description   = ""
    name          = "id"
    required      = true
    schema_id     = "68e37bb8fb42680670972585"
    type          = "string"
    type_name     = "Assignments-id-TimelineGetRequest"
    values        = []
  }
  depends_on = [
    azurerm_api_management_api.res-12,
  ]
}

resource "azurerm_api_management_api_operation" "res-43" {
  api_management_name = azurerm_api_management.res-1.name
  api_name            = "voycelink-ats-api"
  description         = "Get assignments reviewer validate"
  display_name        = "Get assignments reviewer validate"
  method              = "GET"
  operation_id        = "JobAssignmentsController_validate"
  resource_group_name = azurerm_resource_group.res-0.name
  url_template        = "/assignments/validate?stage={stage}&candidateId={candidateId}"
  request {
    description = ""
    header {
      default_value = ""
      description   = ""
      name          = "x-tenant-id"
      required      = true
      schema_id     = "68e37bb8fb42680670972585"
      type          = ""
      type_name     = "AssignmentsValidateGetRequest-2"
      values        = []
    }
  }
  response {
    description = "Get assignments reviewer validate"
    status_code = 200
    representation {
      content_type = "application/json"
      schema_id    = "68e37bb8fb42680670972585"
      type_name    = "AssignmentsReviewerResponseDto"
      example {
        description = ""
        name        = "default"
        summary     = ""
        value = jsonencode({
          candidateId = "string"
          status      = "in_progress"
        })
      }
    }
  }
  template_parameter {
    default_value = ""
    description   = "Current stage"
    name          = "stage"
    required      = true
    schema_id     = "68e37bb8fb42680670972585"
    type          = "string"
    type_name     = "AssignmentsValidateGetRequest"
    values        = []
  }
  template_parameter {
    default_value = ""
    description   = "Candidate ID"
    name          = "candidateId"
    required      = true
    schema_id     = "68e37bb8fb42680670972585"
    type          = "string"
    type_name     = "AssignmentsValidateGetRequest-1"
    values        = []
  }
  depends_on = [
    azurerm_api_management_api.res-12,
  ]
}

resource "azurerm_api_management_api_operation" "res-45" {
  api_management_name = azurerm_api_management.res-1.name
  api_name            = "voycelink-ats-api"
  description         = "Create job offer for a job opening"
  display_name        = "Create job offer for a job opening"
  method              = "POST"
  operation_id        = "JobOfferController_create"
  resource_group_name = azurerm_resource_group.res-0.name
  url_template        = "/job-offer"
  request {
    description = ""
    header {
      default_value = ""
      description   = ""
      name          = "x-tenant-id"
      required      = true
      schema_id     = "68e37bb8fb42680670972585"
      type          = ""
      type_name     = "Job-offerPostRequest"
      values        = []
    }
    representation {
      content_type = "application/json"
      schema_id    = "68e37bb8fb42680670972585"
      type_name    = "CreateJobOfferDto"
      example {
        description = ""
        name        = "minute"
        summary     = "Offer by minute"
        value = jsonencode({
          jobOpeningId = "jobOpening_cuid"
          rates = [{
            amount = 1
            rateId = "job_opening_rate_cuid_1"
            }, {
            amount = 1.2
            rateId = "job_opening_rate_cuid_2"
          }]
          scheduleId = "schedule_cuid"
        })
      }
      example {
        description = ""
        name        = "hour"
        summary     = "Offer by hour"
        value = jsonencode({
          amount       = 15
          callType     = "opi"
          jobOpeningId = "jobOpening_cuid"
          languages    = [1, 2, 3]
          scheduleId   = "schedule_cuid"
        })
      }
    }
  }
  response {
    description = "Offer created"
    status_code = 201
  }
  depends_on = [
    azurerm_api_management_api.res-12,
  ]
}

resource "azurerm_api_management_api_operation" "res-47" {
  api_management_name = azurerm_api_management.res-1.name
  api_name            = "voycelink-ats-api"
  description         = ""
  display_name        = "JobOpeningRatesController_getJobOpeningRates"
  method              = "GET"
  operation_id        = "JobOpeningRatesController_getJobOpeningRates"
  resource_group_name = azurerm_resource_group.res-0.name
  url_template        = "/job-openings-rates/{jobOpeningId}"
  request {
    description = ""
    header {
      default_value = ""
      description   = ""
      name          = "x-tenant-id"
      required      = true
      schema_id     = "68e37bb8fb42680670972585"
      type          = ""
      type_name     = "Job-openings-rates-jobOpeningId-GetRequest-3"
      values        = []
    }
    query_parameter {
      default_value = ""
      description   = "The number of records to take"
      name          = "take"
      required      = false
      schema_id     = "68e37bb8fb42680670972585"
      type          = "number"
      type_name     = "Job-openings-rates-jobOpeningId-GetRequest-1"
      values        = []
    }
    query_parameter {
      default_value = ""
      description   = "The number of records to skip"
      name          = "skip"
      required      = false
      schema_id     = "68e37bb8fb42680670972585"
      type          = "number"
      type_name     = "Job-openings-rates-jobOpeningId-GetRequest-2"
      values        = []
    }
  }
  response {
    description = ""
    status_code = 200
  }
  template_parameter {
    default_value = ""
    description   = ""
    name          = "jobOpeningId"
    required      = true
    schema_id     = "68e37bb8fb42680670972585"
    type          = "string"
    type_name     = "Job-openings-rates-jobOpeningId-GetRequest"
    values        = []
  }
  depends_on = [
    azurerm_api_management_api.res-12,
  ]
}

resource "azurerm_api_management_api_operation" "res-49" {
  api_management_name = azurerm_api_management.res-1.name
  api_name            = "voycelink-ats-api"
  description         = ""
  display_name        = "JobOpeningsController_acceptJobAssignment"
  method              = "POST"
  operation_id        = "JobOpeningsController_acceptJobAssignment"
  resource_group_name = azurerm_resource_group.res-0.name
  url_template        = "/job-openings/{id}/candidates/{candidateId}/accept"
  request {
    description = ""
    header {
      default_value = ""
      description   = ""
      name          = "x-tenant-id"
      required      = true
      schema_id     = "68e37bb8fb42680670972585"
      type          = ""
      type_name     = "Job-openings-id-Candidates-candidateId-AcceptPostRequest-2"
      values        = []
    }
  }
  response {
    description = ""
    status_code = 201
  }
  template_parameter {
    default_value = ""
    description   = ""
    name          = "id"
    required      = true
    schema_id     = "68e37bb8fb42680670972585"
    type          = "string"
    type_name     = "Job-openings-id-Candidates-candidateId-AcceptPostRequest"
    values        = []
  }
  template_parameter {
    default_value = ""
    description   = ""
    name          = "candidateId"
    required      = true
    schema_id     = "68e37bb8fb42680670972585"
    type          = "string"
    type_name     = "Job-openings-id-Candidates-candidateId-AcceptPostRequest-1"
    values        = []
  }
  depends_on = [
    azurerm_api_management_api.res-12,
  ]
}

resource "azurerm_api_management_api_operation" "res-51" {
  api_management_name = azurerm_api_management.res-1.name
  api_name            = "voycelink-ats-api"
  description         = ""
  display_name        = "JobOpeningsController_addAssignments"
  method              = "POST"
  operation_id        = "JobOpeningsController_addAssignments"
  resource_group_name = azurerm_resource_group.res-0.name
  url_template        = "/job-openings/{id}/candidates"
  request {
    description = ""
    header {
      default_value = ""
      description   = ""
      name          = "x-tenant-id"
      required      = true
      schema_id     = "68e37bb8fb42680670972585"
      type          = ""
      type_name     = "Job-openings-id-CandidatesPostRequest-1"
      values        = []
    }
    representation {
      content_type = "application/json"
      schema_id    = "68e37bb8fb42680670972585"
      type_name    = "AddAssignmentsRequestDto"
      example {
        description = ""
        name        = "default"
        summary     = ""
        value = jsonencode({
          candidates  = ["string"]
          recruiterId = ""
        })
      }
    }
  }
  response {
    description = ""
    status_code = 201
  }
  template_parameter {
    default_value = ""
    description   = ""
    name          = "id"
    required      = true
    schema_id     = "68e37bb8fb42680670972585"
    type          = "string"
    type_name     = "Job-openings-id-CandidatesPostRequest"
    values        = []
  }
  depends_on = [
    azurerm_api_management_api.res-12,
  ]
}

resource "azurerm_api_management_api_operation" "res-53" {
  api_management_name = azurerm_api_management.res-1.name
  api_name            = "voycelink-ats-api"
  description         = ""
  display_name        = "JobOpeningsController_assignReviewerToJobAssignment"
  method              = "POST"
  operation_id        = "JobOpeningsController_assignReviewerToJobAssignment"
  resource_group_name = azurerm_resource_group.res-0.name
  url_template        = "/job-openings/{id}/candidates/{candidateId}/assign-reviewer"
  request {
    description = ""
    header {
      default_value = ""
      description   = ""
      name          = "x-tenant-id"
      required      = true
      schema_id     = "68e37bb8fb42680670972585"
      type          = ""
      type_name     = "Job-openings-id-Candidates-candidateId-Assign-reviewerPostRequest-2"
      values        = []
    }
    representation {
      content_type = "application/json"
      schema_id    = "68e37bb8fb42680670972585"
      type_name    = "AssignReviewerToJobAssignmentRequestDto"
      example {
        description = ""
        name        = "default"
        summary     = ""
        value = jsonencode({
          reviewerId = "string"
          stageName  = "Technical Review"
        })
      }
    }
  }
  response {
    description = ""
    status_code = 201
  }
  template_parameter {
    default_value = ""
    description   = ""
    name          = "id"
    required      = true
    schema_id     = "68e37bb8fb42680670972585"
    type          = "string"
    type_name     = "Job-openings-id-Candidates-candidateId-Assign-reviewerPostRequest"
    values        = []
  }
  template_parameter {
    default_value = ""
    description   = ""
    name          = "candidateId"
    required      = true
    schema_id     = "68e37bb8fb42680670972585"
    type          = "string"
    type_name     = "Job-openings-id-Candidates-candidateId-Assign-reviewerPostRequest-1"
    values        = []
  }
  depends_on = [
    azurerm_api_management_api.res-12,
  ]
}

resource "azurerm_api_management_api_operation" "res-55" {
  api_management_name = azurerm_api_management.res-1.name
  api_name            = "voycelink-ats-api"
  description         = "Save job opening"
  display_name        = "Save job opening"
  method              = "POST"
  operation_id        = "JobOpeningsController_createJobOpening"
  resource_group_name = azurerm_resource_group.res-0.name
  url_template        = "/job-openings"
  request {
    description = ""
    header {
      default_value = ""
      description   = ""
      name          = "x-tenant-id"
      required      = true
      schema_id     = "68e37bb8fb42680670972585"
      type          = ""
      type_name     = "Job-openingsPostRequest"
      values        = []
    }
    representation {
      content_type = "application/json"
      schema_id    = "68e37bb8fb42680670972585"
      type_name    = "CreateJobOpeningRequestDto"
      example {
        description = ""
        name        = "default"
        summary     = ""
        value = jsonencode({
          amount         = 5.24
          callTypes      = ["opi"]
          customerId     = null
          description    = "Remote"
          detailLocation = "State"
          languages      = [0]
          location       = "Egypt"
          payUnit        = "minutes"
          rates = [{
            amount = 5.24
          }]
          recruiterId  = "c4e05b2df094a8b9b0e2e1b5a9c7a23"
          requirements = "Bachelor's degree in Computer Science"
          skillId      = null
          stageOwners = [{
            departmentId = "b456c789-d012-ef34-5678-90abcdef1234"
            groupId      = "a123b456-c789-0d12-ef34-567890abcdef"
            position     = 1
            stageName    = "Applied"
            type         = "internal"
          }]
          title     = "Software Engineer"
          typeWork  = "Remote"
          vacancies = "1"
        })
      }
    }
  }
  response {
    description = "Create job opening"
    status_code = 201
    representation {
      content_type = "application/json"
      schema_id    = "68e37bb8fb42680670972585"
      type_name    = "CreateJobOpeningResponseDto"
      example {
        description = ""
        name        = "default"
        summary     = ""
        value = jsonencode({
          data = {
            amount     = 5.24
            created_at = "2025-05-23T06:02:38Z"
            customer = {
              id   = "cmasdr9me000108l4cwy0d2yt"
              name = "Claro"
            }
            customerId   = "cmasdr9me000108l4cwy0d2yt"
            description  = "Remote"
            id           = "cmb13z3gx0001w314ghjc7ke6"
            languageIds  = ["string"]
            location     = "Egypt"
            payUnit      = "hour"
            requirements = "Bachelor's degree in Computer Science"
            status       = "On-hold"
            title        = "Software Engineer-1"
            updated_at   = "2025-05-23T11:57:37Z"
            vacancies    = 1
          }
          message = "The request was successful"
          status  = 200
          success = true
        })
      }
    }
  }
  depends_on = [
    azurerm_api_management_api.res-12,
  ]
}

resource "azurerm_api_management_api_operation" "res-57" {
  api_management_name = azurerm_api_management.res-1.name
  api_name            = "voycelink-ats-api"
  description         = ""
  display_name        = "JobOpeningsController_deleteJobOpening"
  method              = "DELETE"
  operation_id        = "JobOpeningsController_deleteJobOpening"
  resource_group_name = azurerm_resource_group.res-0.name
  url_template        = "/job-openings/{id}"
  request {
    description = ""
    header {
      default_value = ""
      description   = ""
      name          = "x-tenant-id"
      required      = true
      schema_id     = "68e37bb8fb42680670972585"
      type          = ""
      type_name     = "Job-openings-id-DeleteRequest-1"
      values        = []
    }
  }
  response {
    description = ""
    status_code = 200
  }
  template_parameter {
    default_value = ""
    description   = ""
    name          = "id"
    required      = true
    schema_id     = "68e37bb8fb42680670972585"
    type          = "string"
    type_name     = "Job-openings-id-DeleteRequest"
    values        = []
  }
  depends_on = [
    azurerm_api_management_api.res-12,
  ]
}

resource "azurerm_api_management_api_operation" "res-59" {
  api_management_name = azurerm_api_management.res-1.name
  api_name            = "voycelink-ats-api"
  description         = ""
  display_name        = "JobOpeningsController_getJobAssignments"
  method              = "GET"
  operation_id        = "JobOpeningsController_getJobAssignments"
  resource_group_name = azurerm_resource_group.res-0.name
  url_template        = "/job-openings/{id}/candidates"
  request {
    description = ""
    header {
      default_value = ""
      description   = ""
      name          = "x-tenant-id"
      required      = true
      schema_id     = "68e37bb8fb42680670972585"
      type          = ""
      type_name     = "Job-openings-id-CandidatesGetRequest-5"
      values        = []
    }
    query_parameter {
      default_value = ""
      description   = "Search term"
      name          = "search"
      required      = false
      schema_id     = "68e37bb8fb42680670972585"
      type          = "string"
      type_name     = "Job-openings-id-CandidatesGetRequest-1"
      values        = []
    }
    query_parameter {
      default_value = ""
      description   = "Recruiter ID"
      name          = "recruiterId"
      required      = false
      schema_id     = "68e37bb8fb42680670972585"
      type          = "string"
      type_name     = "Job-openings-id-CandidatesGetRequest-2"
      values        = []
    }
    query_parameter {
      default_value = ""
      description   = "Reviewer status (pending, in_progress, passed, failed)"
      name          = "reviewerStatus"
      required      = false
      schema_id     = "68e37bb8fb42680670972585"
      type          = "string"
      type_name     = "Job-openings-id-CandidatesGetRequest-3"
      values        = ["failed", "in_progress", "passed", "pending"]
    }
    query_parameter {
      default_value = ""
      description   = "Languages to filter candidates"
      name          = "languages"
      required      = false
      schema_id     = "68e37bb8fb42680670972585"
      type          = "array"
      type_name     = "Job-openings-id-CandidatesGetRequest-4"
      values        = []
    }
  }
  response {
    description = ""
    status_code = 200
  }
  template_parameter {
    default_value = ""
    description   = ""
    name          = "id"
    required      = true
    schema_id     = "68e37bb8fb42680670972585"
    type          = "string"
    type_name     = "Job-openings-id-CandidatesGetRequest"
    values        = []
  }
  depends_on = [
    azurerm_api_management_api.res-12,
  ]
}

resource "azurerm_api_management_api_operation" "res-61" {
  api_management_name = azurerm_api_management.res-1.name
  api_name            = "voycelink-ats-api"
  description         = ""
  display_name        = "JobOpeningsController_getJobOpeningRates"
  method              = "GET"
  operation_id        = "JobOpeningsController_getJobOpeningRates"
  resource_group_name = azurerm_resource_group.res-0.name
  url_template        = "/job-openings/{id}/rates"
  request {
    description = ""
    header {
      default_value = ""
      description   = ""
      name          = "x-tenant-id"
      required      = true
      schema_id     = "68e37bb8fb42680670972585"
      type          = ""
      type_name     = "Job-openings-id-RatesGetRequest-3"
      values        = []
    }
    query_parameter {
      default_value = ""
      description   = "The number of records to take"
      name          = "take"
      required      = false
      schema_id     = "68e37bb8fb42680670972585"
      type          = "number"
      type_name     = "Job-openings-id-RatesGetRequest-1"
      values        = []
    }
    query_parameter {
      default_value = ""
      description   = "The number of records to skip"
      name          = "skip"
      required      = false
      schema_id     = "68e37bb8fb42680670972585"
      type          = "number"
      type_name     = "Job-openings-id-RatesGetRequest-2"
      values        = []
    }
  }
  response {
    description = ""
    status_code = 200
  }
  template_parameter {
    default_value = ""
    description   = ""
    name          = "id"
    required      = true
    schema_id     = "68e37bb8fb42680670972585"
    type          = "string"
    type_name     = "Job-openings-id-RatesGetRequest"
    values        = []
  }
  depends_on = [
    azurerm_api_management_api.res-12,
  ]
}

resource "azurerm_api_management_api_operation" "res-63" {
  api_management_name = azurerm_api_management.res-1.name
  api_name            = "voycelink-ats-api"
  description         = "Get job openings"
  display_name        = "Get job openings"
  method              = "GET"
  operation_id        = "JobOpeningsController_getJobOpenings"
  resource_group_name = azurerm_resource_group.res-0.name
  url_template        = "/job-openings"
  request {
    description = ""
    header {
      default_value = ""
      description   = ""
      name          = "x-tenant-id"
      required      = true
      schema_id     = "68e37bb8fb42680670972585"
      type          = ""
      type_name     = "Job-openingsGetRequest-9"
      values        = []
    }
    query_parameter {
      default_value = "10"
      description   = "Number of items to return"
      name          = "take"
      required      = false
      schema_id     = "68e37bb8fb42680670972585"
      type          = "number"
      type_name     = "Job-openingsGetRequest"
      values        = []
    }
    query_parameter {
      default_value = "0"
      description   = "Number of items to skip"
      name          = "skip"
      required      = false
      schema_id     = "68e37bb8fb42680670972585"
      type          = "number"
      type_name     = "Job-openingsGetRequest-1"
      values        = []
    }
    query_parameter {
      default_value = ""
      description   = "Search term"
      name          = "search"
      required      = false
      schema_id     = "68e37bb8fb42680670972585"
      type          = "string"
      type_name     = "Job-openingsGetRequest-2"
      values        = []
    }
    query_parameter {
      default_value = ""
      description   = "Customer ID"
      name          = "customerId"
      required      = false
      schema_id     = "68e37bb8fb42680670972585"
      type          = "string"
      type_name     = "Job-openingsGetRequest-3"
      values        = []
    }
    query_parameter {
      default_value = ""
      description   = "List of customer IDs to filter by separated by comma"
      name          = "customers"
      required      = false
      schema_id     = "68e37bb8fb42680670972585"
      type          = "string"
      type_name     = "Job-openingsGetRequest-4"
      values        = []
    }
    query_parameter {
      default_value = ""
      description   = "Location filter by"
      name          = "location"
      required      = false
      schema_id     = "68e37bb8fb42680670972585"
      type          = "string"
      type_name     = "Job-openingsGetRequest-5"
      values        = []
    }
    query_parameter {
      default_value = ""
      description   = "List of specialization IDs to filter by separated by comma"
      name          = "specializationsId"
      required      = false
      schema_id     = "68e37bb8fb42680670972585"
      type          = "string"
      type_name     = "Job-openingsGetRequest-6"
      values        = []
    }
    query_parameter {
      default_value = ""
      description   = "List of status values to filter by separated by comma"
      name          = "statuses"
      required      = false
      schema_id     = "68e37bb8fb42680670972585"
      type          = "string"
      type_name     = "Job-openingsGetRequest-7"
      values        = []
    }
    query_parameter {
      default_value = ""
      description   = "List of language IDs to filter by separated by comma"
      name          = "languages"
      required      = false
      schema_id     = "68e37bb8fb42680670972585"
      type          = "string"
      type_name     = "Job-openingsGetRequest-8"
      values        = []
    }
    query_parameter {
      default_value = ""
      description   = "Call Type to filter by"
      name          = "callType"
      required      = false
      schema_id     = "68e37bb8fb42680670972585"
      type          = "string"
      type_name     = "CallType"
      values        = ["opi", "vri"]
    }
  }
  response {
    description = "Get job openings"
    status_code = 200
    representation {
      content_type = "application/json"
      schema_id    = "68e37bb8fb42680670972585"
      type_name    = "GetJobOpeningResponseDto"
      example {
        description = ""
        name        = "default"
        summary     = ""
        value = jsonencode({
          data = [{
            amount          = "11.24"
            assignmentCount = 0
            created_at      = "2025-05-24T01:09:55.256Z"
            customer = {
              id   = "cmasdr9me000108l4cwy0d2yt"
              name = "Claro"
            }
            customerId     = "cmasdr9me000108l4cwy0d2yt"
            description    = "Remote para qa"
            detailLocation = "State"
            id             = "cmb1j8l2x0005yj2lnijlug1i"
            languageIds    = ["string"]
            languages = [{
              candidateId = "cand1j8l2x0005yj2lnijlug1i"
              languageId  = "lang1j8l2x0005yj2lnijlug1i"
              tenantId    = "tenant123"
            }]
            location = "Egypt"
            payUnit  = "hour"
            rates = [{
              amount         = 5.26
              channel        = "video"
              created_at     = "2025-05-23T23:23:51.184Z"
              customer_id    = "cmasdr9me000108l4cwy0d2yt"
              id             = "cmb1fgb130001w3agc1j8e1q4"
              job_opening_id = "cmb1fg4vi0000w3ag3nfv2mpt"
              language_id    = "1"
              speacility_id  = "1"
              status         = true
              tenant_id      = "develop"
              updated_at     = null
            }]
            requirements = "Bachelor's degree in Computer Science"
            stageOwners = [{
              createdAt    = "2025-05-23T23:23:51.184Z"
              departmentId = "cmb1fg4vi0000w3ag3nfv2mpt"
              groupId      = "cmb1fg4vi0000w3ag3nfv2mpt"
              id           = "cmb1fgb130001w3agc1j8e1q4"
              jobOpeningId = "cmb1fg4vi0000w3ag3nfv2mpt"
              position     = 1
              stageName    = "QA"
              status       = true
              tenantId     = "develop"
              type         = "department"
              updatedAt    = "2025-05-23T23:23:51.184Z"
            }]
            status     = "Open"
            title      = "Vacante para QA"
            typeWork   = "Remote"
            updated_at = "2025-05-27T18:52:25.156Z"
            vacancies  = 1
          }]
          message = "The request was successful"
          metadata = {
            limit = 10
            page  = 1
            total = 1
          }
          status  = 200
          success = true
        })
      }
    }
  }
  depends_on = [
    azurerm_api_management_api.res-12,
  ]
}

resource "azurerm_api_management_api_operation" "res-65" {
  api_management_name = azurerm_api_management.res-1.name
  api_name            = "voycelink-ats-api"
  description         = ""
  display_name        = "JobOpeningsController_reasignedAssignment"
  method              = "POST"
  operation_id        = "JobOpeningsController_reasignedAssignment"
  resource_group_name = azurerm_resource_group.res-0.name
  url_template        = "/job-openings/{id}/newJobOpening/{newJobOpeningId}/candidates"
  request {
    description = ""
    header {
      default_value = ""
      description   = ""
      name          = "x-tenant-id"
      required      = true
      schema_id     = "68e37bb8fb42680670972585"
      type          = ""
      type_name     = "Job-openings-id-NewJobOpening-newJobOpeningId-CandidatesPostRequest-2"
      values        = []
    }
    representation {
      content_type = "application/json"
      schema_id    = "68e37bb8fb42680670972585"
      type_name    = "ReassignedAssignmentRequestDto"
      example {
        description = ""
        name        = "default"
        summary     = ""
        value = jsonencode({
          candidate   = ["string"]
          recruiterId = ""
        })
      }
    }
  }
  response {
    description = ""
    status_code = 201
  }
  template_parameter {
    default_value = ""
    description   = ""
    name          = "id"
    required      = true
    schema_id     = "68e37bb8fb42680670972585"
    type          = "string"
    type_name     = "Job-openings-id-NewJobOpening-newJobOpeningId-CandidatesPostRequest"
    values        = []
  }
  template_parameter {
    default_value = ""
    description   = ""
    name          = "newJobOpeningId"
    required      = true
    schema_id     = "68e37bb8fb42680670972585"
    type          = "string"
    type_name     = "Job-openings-id-NewJobOpening-newJobOpeningId-CandidatesPostRequest-1"
    values        = []
  }
  depends_on = [
    azurerm_api_management_api.res-12,
  ]
}

resource "azurerm_api_management_api_operation" "res-67" {
  api_management_name = azurerm_api_management.res-1.name
  api_name            = "voycelink-ats-api"
  description         = ""
  display_name        = "JobOpeningsController_reassignRecruiterToJobAssignment"
  method              = "POST"
  operation_id        = "JobOpeningsController_reassignRecruiterToJobAssignment"
  resource_group_name = azurerm_resource_group.res-0.name
  url_template        = "/job-openings/{id}/candidates/{candidateId}/reassign-recruiter"
  request {
    description = ""
    header {
      default_value = ""
      description   = ""
      name          = "x-tenant-id"
      required      = true
      schema_id     = "68e37bb8fb42680670972585"
      type          = ""
      type_name     = "Job-openings-id-Candidates-candidateId-Reassign-recruiterPostRequest-2"
      values        = []
    }
    representation {
      content_type = "application/json"
      schema_id    = "68e37bb8fb42680670972585"
      type_name    = "ReassignRecruiterToJobAssignmentRequestDto"
      example {
        description = ""
        name        = "default"
        summary     = ""
        value = jsonencode({
          recruiterId = "string"
          source      = "candidateStageRecruiterModal"
          stageName   = "Technical Review"
        })
      }
    }
  }
  response {
    description = ""
    status_code = 201
  }
  template_parameter {
    default_value = ""
    description   = ""
    name          = "id"
    required      = true
    schema_id     = "68e37bb8fb42680670972585"
    type          = "string"
    type_name     = "Job-openings-id-Candidates-candidateId-Reassign-recruiterPostRequest"
    values        = []
  }
  template_parameter {
    default_value = ""
    description   = ""
    name          = "candidateId"
    required      = true
    schema_id     = "68e37bb8fb42680670972585"
    type          = "string"
    type_name     = "Job-openings-id-Candidates-candidateId-Reassign-recruiterPostRequest-1"
    values        = []
  }
  depends_on = [
    azurerm_api_management_api.res-12,
  ]
}

resource "azurerm_api_management_api_operation" "res-69" {
  api_management_name = azurerm_api_management.res-1.name
  api_name            = "voycelink-ats-api"
  description         = ""
  display_name        = "JobOpeningsController_reassignReviewerToJobAssignment"
  method              = "POST"
  operation_id        = "JobOpeningsController_reassignReviewerToJobAssignment"
  resource_group_name = azurerm_resource_group.res-0.name
  url_template        = "/job-openings/{id}/candidates/{candidateId}/reassign-reviewer"
  request {
    description = ""
    header {
      default_value = ""
      description   = ""
      name          = "x-tenant-id"
      required      = true
      schema_id     = "68e37bb8fb42680670972585"
      type          = ""
      type_name     = "Job-openings-id-Candidates-candidateId-Reassign-reviewerPostRequest-2"
      values        = []
    }
    representation {
      content_type = "application/json"
      schema_id    = "68e37bb8fb42680670972585"
      type_name    = "ReassignReviewerToJobAssignmentRequestDto"
      example {
        description = ""
        name        = "default"
        summary     = ""
        value = jsonencode({
          reviewerId = "string"
          source     = "candidateStageReviewerModal"
          stageName  = "Technical Review"
        })
      }
    }
  }
  response {
    description = ""
    status_code = 201
  }
  template_parameter {
    default_value = ""
    description   = ""
    name          = "id"
    required      = true
    schema_id     = "68e37bb8fb42680670972585"
    type          = "string"
    type_name     = "Job-openings-id-Candidates-candidateId-Reassign-reviewerPostRequest"
    values        = []
  }
  template_parameter {
    default_value = ""
    description   = ""
    name          = "candidateId"
    required      = true
    schema_id     = "68e37bb8fb42680670972585"
    type          = "string"
    type_name     = "Job-openings-id-Candidates-candidateId-Reassign-reviewerPostRequest-1"
    values        = []
  }
  depends_on = [
    azurerm_api_management_api.res-12,
  ]
}

resource "azurerm_api_management_api_operation" "res-71" {
  api_management_name = azurerm_api_management.res-1.name
  api_name            = "voycelink-ats-api"
  description         = ""
  display_name        = "JobOpeningsController_rejectJobAssignment"
  method              = "POST"
  operation_id        = "JobOpeningsController_rejectJobAssignment"
  resource_group_name = azurerm_resource_group.res-0.name
  url_template        = "/job-openings/{id}/candidates/{candidateId}/reject"
  request {
    description = ""
    header {
      default_value = ""
      description   = ""
      name          = "x-tenant-id"
      required      = true
      schema_id     = "68e37bb8fb42680670972585"
      type          = ""
      type_name     = "Job-openings-id-Candidates-candidateId-RejectPostRequest-2"
      values        = []
    }
    representation {
      content_type = "application/json"
      schema_id    = "68e37bb8fb42680670972585"
      type_name    = "RejectJobAssignmentRequestDto"
      example {
        description = ""
        name        = "default"
        summary     = ""
        value = jsonencode({
          reason = "string"
        })
      }
    }
  }
  response {
    description = ""
    status_code = 201
  }
  template_parameter {
    default_value = ""
    description   = ""
    name          = "id"
    required      = true
    schema_id     = "68e37bb8fb42680670972585"
    type          = "string"
    type_name     = "Job-openings-id-Candidates-candidateId-RejectPostRequest"
    values        = []
  }
  template_parameter {
    default_value = ""
    description   = ""
    name          = "candidateId"
    required      = true
    schema_id     = "68e37bb8fb42680670972585"
    type          = "string"
    type_name     = "Job-openings-id-Candidates-candidateId-RejectPostRequest-1"
    values        = []
  }
  depends_on = [
    azurerm_api_management_api.res-12,
  ]
}

resource "azurerm_api_management_api_operation" "res-73" {
  api_management_name = azurerm_api_management.res-1.name
  api_name            = "voycelink-ats-api"
  description         = ""
  display_name        = "JobOpeningsController_sendOfferJobAssignment"
  method              = "POST"
  operation_id        = "JobOpeningsController_sendOfferJobAssignment"
  resource_group_name = azurerm_resource_group.res-0.name
  url_template        = "/job-openings/{id}/candidates/{candidateId}/send-offer"
  request {
    description = ""
    header {
      default_value = ""
      description   = ""
      name          = "x-tenant-id"
      required      = true
      schema_id     = "68e37bb8fb42680670972585"
      type          = ""
      type_name     = "Job-openings-id-Candidates-candidateId-Send-offerPostRequest-2"
      values        = []
    }
  }
  response {
    description = ""
    status_code = 201
  }
  template_parameter {
    default_value = ""
    description   = ""
    name          = "id"
    required      = true
    schema_id     = "68e37bb8fb42680670972585"
    type          = "string"
    type_name     = "Job-openings-id-Candidates-candidateId-Send-offerPostRequest"
    values        = []
  }
  template_parameter {
    default_value = ""
    description   = ""
    name          = "candidateId"
    required      = true
    schema_id     = "68e37bb8fb42680670972585"
    type          = "string"
    type_name     = "Job-openings-id-Candidates-candidateId-Send-offerPostRequest-1"
    values        = []
  }
  depends_on = [
    azurerm_api_management_api.res-12,
  ]
}

resource "azurerm_api_management_api_operation" "res-75" {
  api_management_name = azurerm_api_management.res-1.name
  api_name            = "voycelink-ats-api"
  description         = ""
  display_name        = "JobOpeningsController_updateCurrentStage"
  method              = "PATCH"
  operation_id        = "JobOpeningsController_updateCurrentStage"
  resource_group_name = azurerm_resource_group.res-0.name
  url_template        = "/job-openings/{id}/candidates/{candidateId}/stage"
  request {
    description = ""
    header {
      default_value = ""
      description   = ""
      name          = "x-tenant-id"
      required      = true
      schema_id     = "68e37bb8fb42680670972585"
      type          = ""
      type_name     = "Job-openings-id-Candidates-candidateId-StagePatchRequest-2"
      values        = []
    }
    representation {
      content_type = "application/json"
      schema_id    = "68e37bb8fb42680670972585"
      type_name    = "UpdateJobAssignmentStageRequestDto"
      example {
        description = ""
        name        = "default"
        summary     = ""
        value = jsonencode({
          stage = "Applied"
        })
      }
    }
  }
  response {
    description = ""
    status_code = 200
  }
  template_parameter {
    default_value = ""
    description   = ""
    name          = "id"
    required      = true
    schema_id     = "68e37bb8fb42680670972585"
    type          = "string"
    type_name     = "Job-openings-id-Candidates-candidateId-StagePatchRequest"
    values        = []
  }
  template_parameter {
    default_value = ""
    description   = ""
    name          = "candidateId"
    required      = true
    schema_id     = "68e37bb8fb42680670972585"
    type          = "string"
    type_name     = "Job-openings-id-Candidates-candidateId-StagePatchRequest-1"
    values        = []
  }
  depends_on = [
    azurerm_api_management_api.res-12,
  ]
}

resource "azurerm_api_management_api_operation" "res-77" {
  api_management_name = azurerm_api_management.res-1.name
  api_name            = "voycelink-ats-api"
  description         = ""
  display_name        = "JobOpeningsController_updateCurrentStageNote"
  method              = "PATCH"
  operation_id        = "JobOpeningsController_updateCurrentStageNote"
  resource_group_name = azurerm_resource_group.res-0.name
  url_template        = "/job-openings/{id}/candidates/{candidateId}/note"
  request {
    description = ""
    header {
      default_value = ""
      description   = ""
      name          = "x-tenant-id"
      required      = true
      schema_id     = "68e37bb8fb42680670972585"
      type          = ""
      type_name     = "Job-openings-id-Candidates-candidateId-NotePatchRequest-2"
      values        = []
    }
    representation {
      content_type = "application/json"
      schema_id    = "68e37bb8fb42680670972585"
      type_name    = "UpdateJobAssignmentNoteRequestDto"
      example {
        description = ""
        name        = "default"
        summary     = ""
        value = jsonencode({
          note = "string"
        })
      }
    }
  }
  response {
    description = ""
    status_code = 200
  }
  template_parameter {
    default_value = ""
    description   = ""
    name          = "id"
    required      = true
    schema_id     = "68e37bb8fb42680670972585"
    type          = "string"
    type_name     = "Job-openings-id-Candidates-candidateId-NotePatchRequest"
    values        = []
  }
  template_parameter {
    default_value = ""
    description   = ""
    name          = "candidateId"
    required      = true
    schema_id     = "68e37bb8fb42680670972585"
    type          = "string"
    type_name     = "Job-openings-id-Candidates-candidateId-NotePatchRequest-1"
    values        = []
  }
  depends_on = [
    azurerm_api_management_api.res-12,
  ]
}

resource "azurerm_api_management_api_operation" "res-79" {
  api_management_name = azurerm_api_management.res-1.name
  api_name            = "voycelink-ats-api"
  description         = "Update job opening"
  display_name        = "Update job opening"
  method              = "PUT"
  operation_id        = "JobOpeningsController_updateJobOpening"
  resource_group_name = azurerm_resource_group.res-0.name
  url_template        = "/job-openings/{id}"
  request {
    description = ""
    header {
      default_value = ""
      description   = ""
      name          = "x-tenant-id"
      required      = true
      schema_id     = "68e37bb8fb42680670972585"
      type          = ""
      type_name     = "Job-openings-id-PutRequest-1"
      values        = []
    }
    representation {
      content_type = "application/json"
      schema_id    = "68e37bb8fb42680670972585"
      type_name    = "UpdateJobOpeningRequestDto"
      example {
        description = ""
        name        = "default"
        summary     = ""
        value = jsonencode({
          amount      = 5.24
          callTypes   = ["opi"]
          description = "Remote"
          payUnit     = "minutes"
          rates = [{
            amount = 5.24
          }]
          requirements = "Bachelor's degree in Computer Science"
          status       = "Open"
          vacancies    = "1"
        })
      }
    }
  }
  response {
    description = "Update job opening"
    status_code = 201
    representation {
      content_type = "application/json"
      schema_id    = "68e37bb8fb42680670972585"
      type_name    = "UpdateJobOpeningResponseDto"
      example {
        description = ""
        name        = "default"
        summary     = ""
        value = jsonencode({
          data = {
            amount     = 5.24
            created_at = "2025-05-23T06:02:38Z"
            customer = {
              id   = "cmasdr9me000108l4cwy0d2yt"
              name = "Claro"
            }
            customerId   = "cmasdr9me000108l4cwy0d2yt"
            description  = "Remote"
            id           = "cmb13z3gx0001w314ghjc7ke6"
            languageIds  = ["string"]
            location     = "Egypt"
            payUnit      = "hour"
            requirements = "Bachelor's degree in Computer Science"
            status       = "On-hold"
            title        = "Software Engineer-1"
            updated_at   = "2025-05-23T11:57:37Z"
            vacancies    = 1
          }
          message = "The request was successful"
          status  = 200
          success = true
        })
      }
    }
  }
  template_parameter {
    default_value = ""
    description   = ""
    name          = "id"
    required      = true
    schema_id     = "68e37bb8fb42680670972585"
    type          = "string"
    type_name     = "Job-openings-id-PutRequest"
    values        = []
  }
  depends_on = [
    azurerm_api_management_api.res-12,
  ]
}

resource "azurerm_api_management_api_operation" "res-81" {
  api_management_name = azurerm_api_management.res-1.name
  api_name            = "voycelink-ats-api"
  description         = ""
  display_name        = "JobOpeningsController_updateRecruiter"
  method              = "PATCH"
  operation_id        = "JobOpeningsController_updateRecruiter"
  resource_group_name = azurerm_resource_group.res-0.name
  url_template        = "/job-openings/{jobOpeningId}/candidate/{candidateId}"
  request {
    description = ""
    header {
      default_value = ""
      description   = ""
      name          = "x-tenant-id"
      required      = true
      schema_id     = "68e37bb8fb42680670972585"
      type          = ""
      type_name     = "Job-openings-jobOpeningId-Candidate-candidateId-PatchRequest-2"
      values        = []
    }
    representation {
      content_type = "application/json"
      schema_id    = "68e37bb8fb42680670972585"
      type_name    = "UpdateRecruiterDto"
      example {
        description = ""
        name        = "default"
        summary     = ""
        value = jsonencode({
          recruiterId = "string"
        })
      }
    }
  }
  response {
    description = ""
    status_code = 200
  }
  template_parameter {
    default_value = ""
    description   = ""
    name          = "jobOpeningId"
    required      = true
    schema_id     = "68e37bb8fb42680670972585"
    type          = "string"
    type_name     = "Job-openings-jobOpeningId-Candidate-candidateId-PatchRequest"
    values        = []
  }
  template_parameter {
    default_value = ""
    description   = ""
    name          = "candidateId"
    required      = true
    schema_id     = "68e37bb8fb42680670972585"
    type          = "string"
    type_name     = "Job-openings-jobOpeningId-Candidate-candidateId-PatchRequest-1"
    values        = []
  }
  depends_on = [
    azurerm_api_management_api.res-12,
  ]
}

resource "azurerm_api_management_api_operation" "res-83" {
  api_management_name = azurerm_api_management.res-1.name
  api_name            = "voycelink-ats-api"
  description         = "Update state job opening"
  display_name        = "Update state job opening"
  method              = "PATCH"
  operation_id        = "JobOpeningsController_updateStateJobOpening"
  resource_group_name = azurerm_resource_group.res-0.name
  url_template        = "/job-openings/{id}"
  request {
    description = ""
    header {
      default_value = ""
      description   = ""
      name          = "x-tenant-id"
      required      = true
      schema_id     = "68e37bb8fb42680670972585"
      type          = ""
      type_name     = "Job-openings-id-PatchRequest-1"
      values        = []
    }
    representation {
      content_type = "application/json"
      schema_id    = "68e37bb8fb42680670972585"
      type_name    = "UpdateStatusJobOpeningRequestDto"
      example {
        description = ""
        name        = "default"
        summary     = ""
        value = jsonencode({
          status = "Open"
        })
      }
    }
  }
  response {
    description = "Update state job opening"
    status_code = 201
    representation {
      content_type = "application/json"
      schema_id    = "68e37bb8fb42680670972585"
      type_name    = "UpdateStatusJobOpeningResponseDto"
      example {
        description = ""
        name        = "default"
        summary     = ""
        value = jsonencode({
          data = {
            amount       = 5.24
            created_at   = "2025-05-23T06:02:38Z"
            customerId   = "cmasdr9me000108l4cwy0d2yt"
            description  = "Remote"
            id           = "cmb13z3gx0001w314ghjc7ke6"
            location     = "Egypt"
            payUnit      = "hour"
            requirements = "Bachelor's degree in Computer Science"
            status       = "On-hold"
            title        = "Software Engineer-1"
            updated_at   = "2025-05-23T11:57:37Z"
            vacancies    = 1
          }
          message = "The request was successful"
          status  = 200
          success = true
        })
      }
    }
  }
  template_parameter {
    default_value = ""
    description   = ""
    name          = "id"
    required      = true
    schema_id     = "68e37bb8fb42680670972585"
    type          = "string"
    type_name     = "Job-openings-id-PatchRequest"
    values        = []
  }
  depends_on = [
    azurerm_api_management_api.res-12,
  ]
}

resource "azurerm_api_management_api_operation" "res-85" {
  api_management_name = azurerm_api_management.res-1.name
  api_name            = "voycelink-ats-api"
  description         = ""
  display_name        = "NotificationsController_sendTestEmail"
  method              = "POST"
  operation_id        = "NotificationsController_sendTestEmail"
  resource_group_name = azurerm_resource_group.res-0.name
  url_template        = "/notifications/test-email"
  request {
    description = ""
    header {
      default_value = ""
      description   = ""
      name          = "x-tenant-id"
      required      = true
      schema_id     = "68e37bb8fb42680670972585"
      type          = ""
      type_name     = "NotificationsTest-emailPostRequest"
      values        = []
    }
  }
  response {
    description = ""
    status_code = 201
  }
  depends_on = [
    azurerm_api_management_api.res-12,
  ]
}

resource "azurerm_api_management_api_operation" "res-87" {
  api_management_name = azurerm_api_management.res-1.name
  api_name            = "voycelink-ats-api"
  description         = "Add members to a reviewer group"
  display_name        = "Add members to a reviewer group"
  method              = "POST"
  operation_id        = "ReviewerGroupController_addMembers"
  resource_group_name = azurerm_resource_group.res-0.name
  url_template        = "/reviewer-groups/{groupId}/members"
  request {
    description = ""
    header {
      default_value = ""
      description   = ""
      name          = "x-tenant-id"
      required      = true
      schema_id     = "68e37bb8fb42680670972585"
      type          = ""
      type_name     = "Reviewer-groups-groupId-MembersPostRequest-1"
      values        = []
    }
    representation {
      content_type = "application/json"
      schema_id    = "68e37bb8fb42680670972585"
      type_name    = "Reviewer-groups-groupId-MembersPostRequest-2"
      example {
        description = ""
        name        = "default"
        summary     = ""
        value       = jsonencode(["string"])
      }
    }
  }
  response {
    description = "Members added successfully"
    status_code = 201
  }
  template_parameter {
    default_value = ""
    description   = ""
    name          = "groupId"
    required      = true
    schema_id     = "68e37bb8fb42680670972585"
    type          = "string"
    type_name     = "Reviewer-groups-groupId-MembersPostRequest"
    values        = []
  }
  depends_on = [
    azurerm_api_management_api.res-12,
  ]
}

resource "azurerm_api_management_api_operation" "res-89" {
  api_management_name = azurerm_api_management.res-1.name
  api_name            = "voycelink-ats-api"
  description         = "Create a new reviewer group"
  display_name        = "Create a new reviewer group"
  method              = "POST"
  operation_id        = "ReviewerGroupController_create"
  resource_group_name = azurerm_resource_group.res-0.name
  url_template        = "/reviewer-groups"
  request {
    description = ""
    header {
      default_value = ""
      description   = ""
      name          = "x-tenant-id"
      required      = true
      schema_id     = "68e37bb8fb42680670972585"
      type          = ""
      type_name     = "Reviewer-groupsPostRequest"
      values        = []
    }
    representation {
      content_type = "application/json"
      schema_id    = "68e37bb8fb42680670972585"
      type_name    = "CreateReviewerGroupRequestDto"
      example {
        description = ""
        name        = "default"
        summary     = ""
        value = jsonencode({
          description = "string"
          members     = ["employee-id-1", "employee-id-2"]
          name        = "Technical Panel"
        })
      }
    }
  }
  response {
    description = ""
    status_code = 201
    representation {
      content_type = "application/json"
      schema_id    = "68e37bb8fb42680670972585"
      type_name    = "ReviewerGroupDto"
      example {
        description = ""
        name        = "default"
        summary     = ""
        value = jsonencode({
          createdAt   = "2025-05-21T10:00:00Z"
          description = "Group for technical interviewers"
          id          = "group-id-123"
          members     = [[]]
          name        = "Technical Panel"
          updatedAt   = "2025-05-21T10:05:00Z"
        })
      }
    }
  }
  depends_on = [
    azurerm_api_management_api.res-12,
  ]
}

resource "azurerm_api_management_api_operation" "res-91" {
  api_management_name = azurerm_api_management.res-1.name
  api_name            = "voycelink-ats-api"
  description         = "Delete a reviewer group"
  display_name        = "Delete a reviewer group"
  method              = "DELETE"
  operation_id        = "ReviewerGroupController_delete"
  resource_group_name = azurerm_resource_group.res-0.name
  url_template        = "/reviewer-groups/{id}"
  request {
    description = ""
    header {
      default_value = ""
      description   = ""
      name          = "x-tenant-id"
      required      = true
      schema_id     = "68e37bb8fb42680670972585"
      type          = ""
      type_name     = "Reviewer-groups-id-DeleteRequest-1"
      values        = []
    }
  }
  response {
    description = ""
    status_code = 204
  }
  template_parameter {
    default_value = ""
    description   = ""
    name          = "id"
    required      = true
    schema_id     = "68e37bb8fb42680670972585"
    type          = "string"
    type_name     = "Reviewer-groups-id-DeleteRequest"
    values        = []
  }
  depends_on = [
    azurerm_api_management_api.res-12,
  ]
}

resource "azurerm_api_management_api_operation" "res-93" {
  api_management_name = azurerm_api_management.res-1.name
  api_name            = "voycelink-ats-api"
  description         = "Delete members from a reviewer group"
  display_name        = "Delete members from a reviewer group"
  method              = "DELETE"
  operation_id        = "ReviewerGroupController_deleteMembers"
  resource_group_name = azurerm_resource_group.res-0.name
  url_template        = "/reviewer-groups/{groupId}/members?employeeIds={employeeIds}"
  request {
    description = ""
    header {
      default_value = ""
      description   = ""
      name          = "x-tenant-id"
      required      = true
      schema_id     = "68e37bb8fb42680670972585"
      type          = ""
      type_name     = "Reviewer-groups-groupId-MembersDeleteRequest-2"
      values        = []
    }
  }
  response {
    description = "Members deleted successfully"
    status_code = 200
  }
  template_parameter {
    default_value = ""
    description   = ""
    name          = "groupId"
    required      = true
    schema_id     = "68e37bb8fb42680670972585"
    type          = "string"
    type_name     = "Reviewer-groups-groupId-MembersDeleteRequest"
    values        = []
  }
  template_parameter {
    default_value = ""
    description   = ""
    name          = "employeeIds"
    required      = true
    schema_id     = "68e37bb8fb42680670972585"
    type          = "string"
    type_name     = "Reviewer-groups-groupId-MembersDeleteRequest-1"
    values        = []
  }
  depends_on = [
    azurerm_api_management_api.res-12,
  ]
}

resource "azurerm_api_management_api_operation" "res-95" {
  api_management_name = azurerm_api_management.res-1.name
  api_name            = "voycelink-ats-api"
  description         = "Get all reviewer groups with pagination"
  display_name        = "Get all reviewer groups with pagination"
  method              = "GET"
  operation_id        = "ReviewerGroupController_getAll"
  resource_group_name = azurerm_resource_group.res-0.name
  url_template        = "/reviewer-groups"
  request {
    description = ""
    header {
      default_value = ""
      description   = ""
      name          = "x-tenant-id"
      required      = true
      schema_id     = "68e37bb8fb42680670972585"
      type          = ""
      type_name     = "Reviewer-groupsGetRequest-3"
      values        = []
    }
    query_parameter {
      default_value = ""
      description   = "Search reviewer groups by name"
      name          = "search"
      required      = false
      schema_id     = "68e37bb8fb42680670972585"
      type          = "string"
      type_name     = "Reviewer-groupsGetRequest"
      values        = []
    }
    query_parameter {
      default_value = ""
      description   = "Page number for pagination"
      name          = "page"
      required      = false
      schema_id     = "68e37bb8fb42680670972585"
      type          = "number"
      type_name     = "Reviewer-groupsGetRequest-1"
      values        = []
    }
    query_parameter {
      default_value = ""
      description   = "Number of items per page"
      name          = "limit"
      required      = false
      schema_id     = "68e37bb8fb42680670972585"
      type          = "number"
      type_name     = "Reviewer-groupsGetRequest-2"
      values        = []
    }
  }
  response {
    description = "Paginated list of reviewer groups"
    status_code = 200
    representation {
      content_type = "application/json"
      schema_id    = "68e37bb8fb42680670972585"
      type_name    = "Reviewer-groupsGet200ApplicationJsonResponse"
      example {
        description = ""
        name        = "default"
        summary     = ""
        value = jsonencode([{
          createdAt   = "2025-05-21T10:00:00Z"
          description = "Group for technical interviewers"
          id          = "group-id-123"
          members     = [[]]
          name        = "Technical Panel"
          updatedAt   = "2025-05-21T10:05:00Z"
        }])
      }
    }
  }
  depends_on = [
    azurerm_api_management_api.res-12,
  ]
}

resource "azurerm_api_management_api_operation" "res-97" {
  api_management_name = azurerm_api_management.res-1.name
  api_name            = "voycelink-ats-api"
  description         = "Get a reviewer group by id"
  display_name        = "Get a reviewer group by id"
  method              = "GET"
  operation_id        = "ReviewerGroupController_getById"
  resource_group_name = azurerm_resource_group.res-0.name
  url_template        = "/reviewer-groups/{id}"
  request {
    description = ""
    header {
      default_value = ""
      description   = ""
      name          = "x-tenant-id"
      required      = true
      schema_id     = "68e37bb8fb42680670972585"
      type          = ""
      type_name     = "Reviewer-groups-id-GetRequest-1"
      values        = []
    }
  }
  response {
    description = ""
    status_code = 200
    representation {
      content_type = "application/json"
      schema_id    = "68e37bb8fb42680670972585"
      type_name    = "ReviewerGroupDto"
      example {
        description = ""
        name        = "default"
        summary     = ""
        value = jsonencode({
          createdAt   = "2025-05-21T10:00:00Z"
          description = "Group for technical interviewers"
          id          = "group-id-123"
          members     = [[]]
          name        = "Technical Panel"
          updatedAt   = "2025-05-21T10:05:00Z"
        })
      }
    }
  }
  template_parameter {
    default_value = ""
    description   = ""
    name          = "id"
    required      = true
    schema_id     = "68e37bb8fb42680670972585"
    type          = "string"
    type_name     = "Reviewer-groups-id-GetRequest"
    values        = []
  }
  depends_on = [
    azurerm_api_management_api.res-12,
  ]
}

resource "azurerm_api_management_api_operation" "res-99" {
  api_management_name = azurerm_api_management.res-1.name
  api_name            = "voycelink-ats-api"
  description         = "Get members of a reviewer group"
  display_name        = "Get members of a reviewer group"
  method              = "GET"
  operation_id        = "ReviewerGroupController_getMembers"
  resource_group_name = azurerm_resource_group.res-0.name
  url_template        = "/reviewer-groups/{groupId}/members"
  request {
    description = ""
    header {
      default_value = ""
      description   = ""
      name          = "x-tenant-id"
      required      = true
      schema_id     = "68e37bb8fb42680670972585"
      type          = ""
      type_name     = "Reviewer-groups-groupId-MembersGetRequest-3"
      values        = []
    }
    query_parameter {
      default_value = ""
      description   = "(limit)"
      name          = "take"
      required      = false
      schema_id     = "68e37bb8fb42680670972585"
      type          = "number"
      type_name     = "Reviewer-groups-groupId-MembersGetRequest-1"
      values        = []
    }
    query_parameter {
      default_value = ""
      description   = "(offset)"
      name          = "skip"
      required      = false
      schema_id     = "68e37bb8fb42680670972585"
      type          = "number"
      type_name     = "Reviewer-groups-groupId-MembersGetRequest-2"
      values        = []
    }
  }
  response {
    description = "Get Memberes successfully"
    status_code = 200
    representation {
      content_type = "application/json"
      schema_id    = "68e37bb8fb42680670972585"
      type_name    = "ReviewerGroupMembersResponseDto"
      example {
        description = ""
        name        = "default"
        summary     = ""
        value = jsonencode({
          data = [{
            createdAt  = "2025-05-27T10:07:44Z"
            employeeId = "cm9h4cnk700068aumsp80gprl"
            groupId    = "cmb72ho2600001ob0xejg7oy1"
            id         = "cmb72hphx00021ob0zwf0rlr5"
            tenantId   = "develop"
            updatedAt  = "2025-05-27T10:07:44Z"
          }]
          message = "The request was successful"
          metadata = {
            limit = 5
            page  = 1
            total = 2
          }
          status  = 200
          success = true
        })
      }
    }
  }
  template_parameter {
    default_value = ""
    description   = ""
    name          = "groupId"
    required      = true
    schema_id     = "68e37bb8fb42680670972585"
    type          = "string"
    type_name     = "Reviewer-groups-groupId-MembersGetRequest"
    values        = []
  }
  depends_on = [
    azurerm_api_management_api.res-12,
  ]
}

resource "azurerm_api_management_api_operation" "res-101" {
  api_management_name = azurerm_api_management.res-1.name
  api_name            = "voycelink-ats-api"
  description         = "Update a reviewer group"
  display_name        = "Update a reviewer group"
  method              = "PUT"
  operation_id        = "ReviewerGroupController_update"
  resource_group_name = azurerm_resource_group.res-0.name
  url_template        = "/reviewer-groups/{id}"
  request {
    description = ""
    header {
      default_value = ""
      description   = ""
      name          = "x-tenant-id"
      required      = true
      schema_id     = "68e37bb8fb42680670972585"
      type          = ""
      type_name     = "Reviewer-groups-id-PutRequest-1"
      values        = []
    }
    representation {
      content_type = "application/json"
      schema_id    = "68e37bb8fb42680670972585"
      type_name    = "UpdateReviewerGroupRequestDto"
      example {
        description = ""
        name        = "default"
        summary     = ""
        value = jsonencode({
          name = "Technical Panel"
        })
      }
    }
  }
  response {
    description = ""
    status_code = 200
    representation {
      content_type = "application/json"
      schema_id    = "68e37bb8fb42680670972585"
      type_name    = "ReviewerGroupDto"
      example {
        description = ""
        name        = "default"
        summary     = ""
        value = jsonencode({
          createdAt   = "2025-05-21T10:00:00Z"
          description = "Group for technical interviewers"
          id          = "group-id-123"
          members     = [[]]
          name        = "Technical Panel"
          updatedAt   = "2025-05-21T10:05:00Z"
        })
      }
    }
  }
  template_parameter {
    default_value = ""
    description   = ""
    name          = "id"
    required      = true
    schema_id     = "68e37bb8fb42680670972585"
    type          = "string"
    type_name     = "Reviewer-groups-id-PutRequest"
    values        = []
  }
  depends_on = [
    azurerm_api_management_api.res-12,
  ]
}

resource "azurerm_api_management_api_operation" "res-103" {
  api_management_name = azurerm_api_management.res-1.name
  api_name            = "voycelink-ats-api"
  description         = "Create a new stage owner"
  display_name        = "Create a new stage owner"
  method              = "POST"
  operation_id        = "StageOwnerController_create"
  resource_group_name = azurerm_resource_group.res-0.name
  url_template        = "/stage-owner"
  request {
    description = ""
    header {
      default_value = ""
      description   = ""
      name          = "x-tenant-id"
      required      = true
      schema_id     = "68e37bb8fb42680670972585"
      type          = ""
      type_name     = "Stage-ownerPostRequest"
      values        = []
    }
    representation {
      content_type = "application/json"
      schema_id    = "68e37bb8fb42680670972585"
      type_name    = "CreateStageOwnerDto"
      example {
        description = ""
        name        = "default"
        summary     = ""
        value = jsonencode({
          departmentId = "b456c789-d012-ef34-5678-90abcdef1234"
          groupId      = "a123b456-c789-0d12-ef34-567890abcdef"
          stageName    = "send_offer"
          status       = true
          type         = "group"
        })
      }
    }
  }
  response {
    description = "Stage owner created successfully"
    status_code = 201
  }
  depends_on = [
    azurerm_api_management_api.res-12,
  ]
}

resource "azurerm_api_management_api_operation" "res-105" {
  api_management_name = azurerm_api_management.res-1.name
  api_name            = "voycelink-ats-api"
  description         = "Get all stage owners by tenant"
  display_name        = "Get all stage owners by tenant"
  method              = "GET"
  operation_id        = "StageOwnerController_getAll"
  resource_group_name = azurerm_resource_group.res-0.name
  url_template        = "/stage-owner"
  request {
    description = ""
    header {
      default_value = ""
      description   = ""
      name          = "x-tenant-id"
      required      = true
      schema_id     = "68e37bb8fb42680670972585"
      type          = ""
      type_name     = "Stage-ownerGetRequest"
      values        = []
    }
  }
  response {
    description = ""
    status_code = 200
  }
  depends_on = [
    azurerm_api_management_api.res-12,
  ]
}

resource "azurerm_api_management_api_operation" "res-107" {
  api_management_name = azurerm_api_management.res-1.name
  api_name            = "voycelink-ats-api"
  description         = "Get all stage owners for a job opening"
  display_name        = "Get all stage owners for a job opening"
  method              = "GET"
  operation_id        = "StageOwnerController_getAllByJobOpeningiD"
  resource_group_name = azurerm_resource_group.res-0.name
  url_template        = "/stage-owner/{jobOpeningId}"
  request {
    description = ""
    header {
      default_value = ""
      description   = ""
      name          = "x-tenant-id"
      required      = true
      schema_id     = "68e37bb8fb42680670972585"
      type          = ""
      type_name     = "Stage-owner-jobOpeningId-GetRequest-1"
      values        = []
    }
  }
  response {
    description = ""
    status_code = 200
  }
  template_parameter {
    default_value = ""
    description   = ""
    name          = "jobOpeningId"
    required      = true
    schema_id     = "68e37bb8fb42680670972585"
    type          = "string"
    type_name     = "Stage-owner-jobOpeningId-GetRequest"
    values        = []
  }
  depends_on = [
    azurerm_api_management_api.res-12,
  ]
}

resource "azurerm_api_management_api_operation" "res-109" {
  api_management_name = azurerm_api_management.res-1.name
  api_name            = "voycelink-ats-api"
  description         = "Get members of a job opening stage owner"
  display_name        = "Get members of a job opening stage owner"
  method              = "GET"
  operation_id        = "StageOwnerController_getMembersByJobOpeningStageOwnerId"
  resource_group_name = azurerm_resource_group.res-0.name
  url_template        = "/stage-owner/job-opening-stage-owners/{id}/members"
  request {
    description = ""
    header {
      default_value = ""
      description   = ""
      name          = "x-tenant-id"
      required      = true
      schema_id     = "68e37bb8fb42680670972585"
      type          = ""
      type_name     = "Stage-ownerJob-opening-stage-owners-id-MembersGetRequest-1"
      values        = []
    }
  }
  response {
    description = ""
    status_code = 200
  }
  template_parameter {
    default_value = ""
    description   = ""
    name          = "id"
    required      = true
    schema_id     = "68e37bb8fb42680670972585"
    type          = "string"
    type_name     = "Stage-ownerJob-opening-stage-owners-id-MembersGetRequest"
    values        = []
  }
  depends_on = [
    azurerm_api_management_api.res-12,
  ]
}

resource "azurerm_api_management_api_operation" "res-111" {
  api_management_name = azurerm_api_management.res-1.name
  api_name            = "voycelink-ats-api"
  description         = "Update stage owners in batch"
  display_name        = "Update stage owners in batch"
  method              = "PATCH"
  operation_id        = "StageOwnerController_updateBatch"
  resource_group_name = azurerm_resource_group.res-0.name
  url_template        = "/stage-owner"
  request {
    description = ""
    header {
      default_value = ""
      description   = ""
      name          = "x-tenant-id"
      required      = true
      schema_id     = "68e37bb8fb42680670972585"
      type          = ""
      type_name     = "Stage-ownerPatchRequest"
      values        = []
    }
    representation {
      content_type = "application/json"
      schema_id    = "68e37bb8fb42680670972585"
      type_name    = "Stage-ownerPatchRequest-1"
      example {
        description = ""
        name        = "default"
        summary     = ""
        value = jsonencode([{
          ownerId   = "string"
          stageName = "string"
          type      = "group"
        }])
      }
    }
  }
  response {
    description = ""
    status_code = 200
  }
  depends_on = [
    azurerm_api_management_api.res-12,
  ]
}

resource "azurerm_api_management_api_operation" "res-113" {
  api_management_name = azurerm_api_management.res-1.name
  api_name            = "voycelink-ats-api"
  description         = "Create or update tenant customer"
  display_name        = "Create or update tenant customer"
  method              = "POST"
  operation_id        = "TenantController_createConfiguration"
  resource_group_name = azurerm_resource_group.res-0.name
  url_template        = "/ats/configuration"
  request {
    description = ""
    header {
      default_value = ""
      description   = ""
      name          = "x-tenant-id"
      required      = true
      schema_id     = "68e37bb8fb42680670972585"
      type          = "string"
      type_name     = "AtsConfigurationPostRequest"
      values        = []
    }
    representation {
      content_type = "application/json"
      schema_id    = "68e37bb8fb42680670972585"
      type_name    = "CreateTenantAtsRequestDto"
      example {
        description = ""
        name        = "default"
        summary     = ""
        value = jsonencode({
          currency = "USD"
          payUnit  = {}
        })
      }
    }
  }
  response {
    description = "Create or update new customer"
    status_code = 201
    representation {
      content_type = "application/json"
      schema_id    = "68e37bb8fb42680670972585"
      type_name    = "CreateTenantAtsResponseDto"
      example {
        description = ""
        name        = "default"
        summary     = ""
        value = jsonencode({
          data = {
            currency = "USD"
            id       = "cmayb0unc012yjH08zn4sf6g"
            payUnit  = "minute"
            tenantId = "develop"
          }
          message = "The request was successful"
          status  = 200
          success = true
        })
      }
    }
  }
  depends_on = [
    azurerm_api_management_api.res-12,
  ]
}

resource "azurerm_api_management_api_operation" "res-117" {
  api_management_name = azurerm_api_management.res-1.name
  api_name            = "voycelink-authentication-api"
  description         = ""
  display_name        = "DataConsentController_accept"
  method              = "POST"
  operation_id        = "DataConsentController_accept"
  resource_group_name = azurerm_resource_group.res-0.name
  url_template        = "/data-consent/accept"
  request {
    description = ""
    header {
      default_value = ""
      description   = ""
      name          = "x-tenant-id"
      required      = true
      schema_id     = "6a1d9331b949c321249f10d8"
      type          = ""
      type_name     = "Data-consentAcceptPostRequest"
      values        = []
    }
    representation {
      content_type = "application/json"
      schema_id    = "6a1d9331b949c321249f10d8"
      type_name    = "AcceptDataConsentRequestDto"
      example {
        description = ""
        name        = "default"
        summary     = ""
        value = jsonencode({
          version = "1.0.0"
        })
      }
    }
  }
  response {
    description = "Data consent accepted"
    status_code = 200
    representation {
      content_type = "application/json"
      schema_id    = "6a1d9331b949c321249f10d8"
      type_name    = "AcceptDataConsentRequestResponse"
      example {
        description = ""
        name        = "default"
        summary     = ""
        value = jsonencode({
          message = "Data consent accepted successfully"
        })
      }
    }
  }
  depends_on = [
    azurerm_api_management_api.res-116,
  ]
}

resource "azurerm_api_management_api_operation" "res-119" {
  api_management_name = azurerm_api_management.res-1.name
  api_name            = "voycelink-authentication-api"
  description         = ""
  display_name        = "DataConsentController_get"
  method              = "GET"
  operation_id        = "DataConsentController_get"
  resource_group_name = azurerm_resource_group.res-0.name
  url_template        = "/data-consent"
  request {
    description = ""
    header {
      default_value = ""
      description   = ""
      name          = "x-tenant-id"
      required      = true
      schema_id     = "6a1d9331b949c321249f10d8"
      type          = ""
      type_name     = "Data-consentGetRequest"
      values        = []
    }
  }
  response {
    description = "Data consent accepted"
    status_code = 200
    representation {
      content_type = "application/json"
      schema_id    = "6a1d9331b949c321249f10d8"
      type_name    = "GetCurrentTermReponseDto"
      example {
        description = ""
        name        = "default"
        summary     = ""
        value = jsonencode({
          content    = "This is the content of the term"
          created_at = "2021-09-01T12:00:00Z"
          version    = "1.0.0"
        })
      }
    }
  }
  depends_on = [
    azurerm_api_management_api.res-116,
  ]
}

resource "azurerm_api_management_api_operation" "res-121" {
  api_management_name = azurerm_api_management.res-1.name
  api_name            = "voycelink-authentication-api"
  description         = ""
  display_name        = "TermController_acceptTerm"
  method              = "POST"
  operation_id        = "TermController_acceptTerm"
  resource_group_name = azurerm_resource_group.res-0.name
  url_template        = "/term/accept"
  request {
    description = ""
    header {
      default_value = ""
      description   = ""
      name          = "x-tenant-id"
      required      = true
      schema_id     = "6a1d9331b949c321249f10d8"
      type          = ""
      type_name     = "TermAcceptPostRequest"
      values        = []
    }
    representation {
      content_type = "application/json"
      schema_id    = "6a1d9331b949c321249f10d8"
      type_name    = "AcceptTermsRequestDto"
      example {
        description = ""
        name        = "default"
        summary     = ""
        value = jsonencode({
          version = "1.0.0"
        })
      }
    }
  }
  response {
    description = "Term accepted"
    status_code = 200
    representation {
      content_type = "application/json"
      schema_id    = "6a1d9331b949c321249f10d8"
      type_name    = "AcceptTermsRequestResponse"
      example {
        description = ""
        name        = "default"
        summary     = ""
        value = jsonencode({
          message = "Terms accepted successfully"
        })
      }
    }
  }
  depends_on = [
    azurerm_api_management_api.res-116,
  ]
}

resource "azurerm_api_management_api_operation" "res-123" {
  api_management_name = azurerm_api_management.res-1.name
  api_name            = "voycelink-authentication-api"
  description         = ""
  display_name        = "TermController_getCurrentTerm"
  method              = "GET"
  operation_id        = "TermController_getCurrentTerm"
  resource_group_name = azurerm_resource_group.res-0.name
  url_template        = "/term"
  request {
    description = ""
    header {
      default_value = ""
      description   = ""
      name          = "x-tenant-id"
      required      = true
      schema_id     = "6a1d9331b949c321249f10d8"
      type          = ""
      type_name     = "TermGetRequest"
      values        = []
    }
  }
  response {
    description = "Term accepted"
    status_code = 200
    representation {
      content_type = "application/json"
      schema_id    = "6a1d9331b949c321249f10d8"
      type_name    = "GetCurrentTermReponseDto"
      example {
        description = ""
        name        = "default"
        summary     = ""
        value = jsonencode({
          content    = "This is the content of the term"
          created_at = "2021-09-01T12:00:00Z"
          version    = "1.0.0"
        })
      }
    }
  }
  depends_on = [
    azurerm_api_management_api.res-116,
  ]
}

resource "azurerm_api_management_api_operation" "res-125" {
  api_management_name = azurerm_api_management.res-1.name
  api_name            = "voycelink-authentication-api"
  description         = ""
  display_name        = "UserController_createUser"
  method              = "POST"
  operation_id        = "UserController_createUser"
  resource_group_name = azurerm_resource_group.res-0.name
  url_template        = "/users"
  request {
    description = ""
    header {
      default_value = ""
      description   = ""
      name          = "x-tenant-id"
      required      = true
      schema_id     = "6a1d9331b949c321249f10d8"
      type          = ""
      type_name     = "UsersPostRequest"
      values        = []
    }
    representation {
      content_type = "application/json"
      schema_id    = "6a1d9331b949c321249f10d8"
      type_name    = "CreateUserDto"
      example {
        description = ""
        name        = "default"
        summary     = ""
        value = jsonencode({
          email     = "jhon.doe@example.com"
          firstName = "Jhon"
          lastName  = "Doe"
          roles     = ["ADMINISTRATOR"]
          type      = "staff"
        })
      }
    }
  }
  response {
    description = ""
    status_code = 201
  }
  depends_on = [
    azurerm_api_management_api.res-116,
  ]
}

resource "azurerm_api_management_api_operation" "res-127" {
  api_management_name = azurerm_api_management.res-1.name
  api_name            = "voycelink-authentication-api"
  description         = ""
  display_name        = "UserController_deleteUser"
  method              = "DELETE"
  operation_id        = "UserController_deleteUser"
  resource_group_name = azurerm_resource_group.res-0.name
  url_template        = "/users/{id}"
  request {
    description = ""
    header {
      default_value = ""
      description   = ""
      name          = "x-tenant-id"
      required      = true
      schema_id     = "6a1d9331b949c321249f10d8"
      type          = ""
      type_name     = "Users-id-DeleteRequest-1"
      values        = []
    }
  }
  response {
    description = ""
    status_code = 200
  }
  template_parameter {
    default_value = ""
    description   = "User ID"
    name          = "id"
    required      = true
    schema_id     = "6a1d9331b949c321249f10d8"
    type          = "string"
    type_name     = "Users-id-DeleteRequest"
    values        = []
  }
  depends_on = [
    azurerm_api_management_api.res-116,
  ]
}

resource "azurerm_api_management_api_operation" "res-129" {
  api_management_name = azurerm_api_management.res-1.name
  api_name            = "voycelink-authentication-api"
  description         = ""
  display_name        = "UserController_disableUser"
  method              = "POST"
  operation_id        = "UserController_disableUser"
  resource_group_name = azurerm_resource_group.res-0.name
  url_template        = "/users/{id}/disable"
  request {
    description = ""
    header {
      default_value = ""
      description   = ""
      name          = "x-tenant-id"
      required      = true
      schema_id     = "6a1d9331b949c321249f10d8"
      type          = ""
      type_name     = "Users-id-DisablePostRequest-1"
      values        = []
    }
  }
  response {
    description = ""
    status_code = 201
  }
  template_parameter {
    default_value = ""
    description   = "User ID"
    name          = "id"
    required      = true
    schema_id     = "6a1d9331b949c321249f10d8"
    type          = "string"
    type_name     = "Users-id-DisablePostRequest"
    values        = []
  }
  depends_on = [
    azurerm_api_management_api.res-116,
  ]
}

resource "azurerm_api_management_api_operation" "res-131" {
  api_management_name = azurerm_api_management.res-1.name
  api_name            = "voycelink-authentication-api"
  description         = ""
  display_name        = "UserController_getUsers"
  method              = "GET"
  operation_id        = "UserController_getUsers"
  resource_group_name = azurerm_resource_group.res-0.name
  url_template        = "/users/{id}"
  request {
    description = ""
    header {
      default_value = ""
      description   = ""
      name          = "x-tenant-id"
      required      = true
      schema_id     = "6a1d9331b949c321249f10d8"
      type          = ""
      type_name     = "Users-id-GetRequest-1"
      values        = []
    }
  }
  response {
    description = ""
    status_code = 200
  }
  template_parameter {
    default_value = ""
    description   = "User ID"
    name          = "id"
    required      = true
    schema_id     = "6a1d9331b949c321249f10d8"
    type          = "string"
    type_name     = "Users-id-GetRequest"
    values        = []
  }
  depends_on = [
    azurerm_api_management_api.res-116,
  ]
}

resource "azurerm_api_management_api_operation" "res-133" {
  api_management_name = azurerm_api_management.res-1.name
  api_name            = "voycelink-authentication-api"
  description         = ""
  display_name        = "UserController_updateUser"
  method              = "PATCH"
  operation_id        = "UserController_updateUser"
  resource_group_name = azurerm_resource_group.res-0.name
  url_template        = "/users/{id}"
  request {
    description = ""
    header {
      default_value = ""
      description   = ""
      name          = "x-tenant-id"
      required      = true
      schema_id     = "6a1d9331b949c321249f10d8"
      type          = ""
      type_name     = "Users-id-PatchRequest-1"
      values        = []
    }
    representation {
      content_type = "application/json"
      schema_id    = "6a1d9331b949c321249f10d8"
      type_name    = "UpdateUserDto"
      example {
        description = ""
        name        = "default"
        summary     = ""
        value = jsonencode({
          firstName = "Jhon"
          lastName  = "Doe"
          roles     = ["ADMINISTRATOR"]
          type      = "staff"
        })
      }
    }
  }
  response {
    description = ""
    status_code = 200
  }
  template_parameter {
    default_value = ""
    description   = "User ID"
    name          = "id"
    required      = true
    schema_id     = "6a1d9331b949c321249f10d8"
    type          = "string"
    type_name     = "Users-id-PatchRequest"
    values        = []
  }
  depends_on = [
    azurerm_api_management_api.res-116,
  ]
}

resource "azurerm_api_management_api_operation" "res-135" {
  api_management_name = azurerm_api_management.res-1.name
  api_name            = "voycelink-authentication-api"
  description         = ""
  display_name        = "UserController_uploadUserFile"
  method              = "POST"
  operation_id        = "UserController_uploadUserFile"
  resource_group_name = azurerm_resource_group.res-0.name
  url_template        = "/users/{id}/profile-picture"
  request {
    description = ""
    header {
      default_value = ""
      description   = ""
      name          = "x-tenant-id"
      required      = true
      schema_id     = "6a1d9331b949c321249f10d8"
      type          = ""
      type_name     = "Users-id-Profile-picturePostRequest-1"
      values        = []
    }
    representation {
      content_type = "multipart/form-data"
      schema_id    = ""
      type_name    = ""
      form_parameter {
        default_value = ""
        description   = "The image file to upload"
        name          = "file"
        required      = true
        schema_id     = ""
        type          = "string"
        type_name     = ""
        values        = []
      }
    }
  }
  response {
    description = ""
    status_code = 201
  }
  template_parameter {
    default_value = ""
    description   = "User ID"
    name          = "id"
    required      = true
    schema_id     = "6a1d9331b949c321249f10d8"
    type          = "string"
    type_name     = "Users-id-Profile-picturePostRequest"
    values        = []
  }
  depends_on = [
    azurerm_api_management_api.res-116,
  ]
}

resource "azurerm_api_management_api_operation" "res-139" {
  api_management_name = azurerm_api_management.res-1.name
  api_name            = "voycelink-call-center-api"
  description         = "Create Service Line"
  display_name        = "Create Service Line"
  method              = "POST"
  operation_id        = "AcdController_create"
  resource_group_name = azurerm_resource_group.res-0.name
  url_template        = "/acds/service-lines"
  request {
    description = ""
    header {
      default_value = ""
      description   = ""
      name          = "x-tenant-id"
      required      = true
      schema_id     = "6a1d92e4b949c321249f10c2"
      type          = ""
      type_name     = "AcdsService-linesPostRequest"
      values        = []
    }
    representation {
      content_type = "application/json"
      schema_id    = "6a1d92e4b949c321249f10c2"
      type_name    = "CreateServiceLinesRequestDto"
      example {
        description = ""
        name        = "default"
        summary     = ""
        value = jsonencode({
          acdId = "string"
          name  = "string"
        })
      }
    }
  }
  response {
    description = "Service Line created"
    status_code = 201
    representation {
      content_type = "application/json"
      schema_id    = "6a1d92e4b949c321249f10c2"
      type_name    = "CreateServiceLinesRequestDto"
      example {
        description = ""
        name        = "default"
        summary     = ""
        value = jsonencode({
          acdId = "string"
          name  = "string"
        })
      }
    }
  }
  depends_on = [
    azurerm_api_management_api.res-138,
  ]
}

resource "azurerm_api_management_api_operation" "res-141" {
  api_management_name = azurerm_api_management.res-1.name
  api_name            = "voycelink-call-center-api"
  description         = "Create Service Line bulk"
  display_name        = "Create Service Line bulk"
  method              = "POST"
  operation_id        = "AcdController_createMany"
  resource_group_name = azurerm_resource_group.res-0.name
  url_template        = "/acds/service-lines/bulk"
  request {
    description = ""
    header {
      default_value = ""
      description   = ""
      name          = "x-tenant-id"
      required      = true
      schema_id     = "6a1d92e4b949c321249f10c2"
      type          = ""
      type_name     = "AcdsService-linesBulkPostRequest"
      values        = []
    }
    representation {
      content_type = "application/json"
      schema_id    = "6a1d92e4b949c321249f10c2"
      type_name    = "BulkCreateServiceLinesDto"
      example {
        description = ""
        name        = "default"
        summary     = ""
        value = jsonencode({
          serviceLines = [{
            acdId = "string"
            name  = "string"
          }]
        })
      }
    }
  }
  response {
    description = "Service Line created"
    status_code = 201
    representation {
      content_type = "application/json"
      schema_id    = "6a1d92e4b949c321249f10c2"
      type_name    = "BulkCreateServiceLinesDto"
      example {
        description = ""
        name        = "default"
        summary     = ""
        value = jsonencode({
          serviceLines = [{
            acdId = "string"
            name  = "string"
          }]
        })
      }
    }
  }
  depends_on = [
    azurerm_api_management_api.res-138,
  ]
}

resource "azurerm_api_management_api_operation" "res-143" {
  api_management_name = azurerm_api_management.res-1.name
  api_name            = "voycelink-call-center-api"
  description         = "Create Questions"
  display_name        = "Create Questions"
  method              = "POST"
  operation_id        = "AcdController_createQuestions"
  resource_group_name = azurerm_resource_group.res-0.name
  url_template        = "/acds/{acdId}/questions"
  request {
    description = ""
    header {
      default_value = ""
      description   = ""
      name          = "x-tenant-id"
      required      = true
      schema_id     = "6a1d92e4b949c321249f10c2"
      type          = ""
      type_name     = "Acds-acdId-QuestionsPostRequest-1"
      values        = []
    }
    representation {
      content_type = "application/json"
      schema_id    = "6a1d92e4b949c321249f10c2"
      type_name    = "BulkCreateQuestionsDto"
      example {
        description = ""
        name        = "default"
        summary     = ""
        value = jsonencode({
          questions    = ["How are you?"]
          specialityId = 2
        })
      }
    }
  }
  response {
    description = "Questions created"
    status_code = 201
    representation {
      content_type = "application/json"
      schema_id    = "6a1d92e4b949c321249f10c2"
      type_name    = "BulkCreateQuestionsDto"
      example {
        description = ""
        name        = "default"
        summary     = ""
        value = jsonencode({
          questions    = ["How are you?"]
          specialityId = 2
        })
      }
    }
  }
  template_parameter {
    default_value = ""
    description   = ""
    name          = "acdId"
    required      = true
    schema_id     = "6a1d92e4b949c321249f10c2"
    type          = "string"
    type_name     = "Acds-acdId-QuestionsPostRequest"
    values        = []
  }
  depends_on = [
    azurerm_api_management_api.res-138,
  ]
}

resource "azurerm_api_management_api_operation" "res-145" {
  api_management_name = azurerm_api_management.res-1.name
  api_name            = "voycelink-call-center-api"
  description         = "Delete Question"
  display_name        = "Delete Question"
  method              = "DELETE"
  operation_id        = "AcdController_deleteQuestion"
  resource_group_name = azurerm_resource_group.res-0.name
  url_template        = "/acds/{acdId}/questions/{questionId}"
  request {
    description = ""
    header {
      default_value = ""
      description   = ""
      name          = "x-tenant-id"
      required      = true
      schema_id     = "6a1d92e4b949c321249f10c2"
      type          = ""
      type_name     = "Acds-acdId-Questions-questionId-DeleteRequest-2"
      values        = []
    }
  }
  response {
    description = "Question deleted"
    status_code = 200
  }
  template_parameter {
    default_value = ""
    description   = ""
    name          = "acdId"
    required      = true
    schema_id     = "6a1d92e4b949c321249f10c2"
    type          = "string"
    type_name     = "Acds-acdId-Questions-questionId-DeleteRequest"
    values        = []
  }
  template_parameter {
    default_value = ""
    description   = ""
    name          = "questionId"
    required      = true
    schema_id     = "6a1d92e4b949c321249f10c2"
    type          = "string"
    type_name     = "Acds-acdId-Questions-questionId-DeleteRequest-1"
    values        = []
  }
  depends_on = [
    azurerm_api_management_api.res-138,
  ]
}

resource "azurerm_api_management_api_operation" "res-147" {
  api_management_name = azurerm_api_management.res-1.name
  api_name            = "voycelink-call-center-api"
  description         = "Delete Service Line"
  display_name        = "Delete Service Line"
  method              = "DELETE"
  operation_id        = "AcdController_deleteServiceLine"
  resource_group_name = azurerm_resource_group.res-0.name
  url_template        = "/acds/service-lines/{id}"
  request {
    description = ""
    header {
      default_value = ""
      description   = ""
      name          = "x-tenant-id"
      required      = true
      schema_id     = "6a1d92e4b949c321249f10c2"
      type          = ""
      type_name     = "AcdsService-lines-id-DeleteRequest-1"
      values        = []
    }
  }
  response {
    description = "Service Line deleted"
    status_code = 200
  }
  template_parameter {
    default_value = ""
    description   = ""
    name          = "id"
    required      = true
    schema_id     = "6a1d92e4b949c321249f10c2"
    type          = "number"
    type_name     = "AcdsService-lines-id-DeleteRequest"
    values        = []
  }
  depends_on = [
    azurerm_api_management_api.res-138,
  ]
}

resource "azurerm_api_management_api_operation" "res-149" {
  api_management_name = azurerm_api_management.res-1.name
  api_name            = "voycelink-call-center-api"
  description         = ""
  display_name        = "AcdController_getAcd"
  method              = "GET"
  operation_id        = "AcdController_getAcd"
  resource_group_name = azurerm_resource_group.res-0.name
  url_template        = "/acds/{acdId}"
  request {
    description = ""
    header {
      default_value = ""
      description   = ""
      name          = "x-tenant-id"
      required      = true
      schema_id     = "6a1d92e4b949c321249f10c2"
      type          = ""
      type_name     = "Acds-acdId-GetRequest-1"
      values        = []
    }
  }
  response {
    description = ""
    status_code = 200
  }
  template_parameter {
    default_value = ""
    description   = ""
    name          = "acdId"
    required      = true
    schema_id     = "6a1d92e4b949c321249f10c2"
    type          = "string"
    type_name     = "Acds-acdId-GetRequest"
    values        = []
  }
  depends_on = [
    azurerm_api_management_api.res-138,
  ]
}

resource "azurerm_api_management_api_operation" "res-151" {
  api_management_name = azurerm_api_management.res-1.name
  api_name            = "voycelink-call-center-api"
  description         = ""
  display_name        = "AcdController_getAcds"
  method              = "GET"
  operation_id        = "AcdController_getAcds"
  resource_group_name = azurerm_resource_group.res-0.name
  url_template        = "/acds"
  request {
    description = ""
    header {
      default_value = ""
      description   = ""
      name          = "x-tenant-id"
      required      = true
      schema_id     = "6a1d92e4b949c321249f10c2"
      type          = ""
      type_name     = "AcdsGetRequest-5"
      values        = []
    }
    query_parameter {
      default_value = ""
      description   = "Ids"
      name          = "ids"
      required      = false
      schema_id     = "6a1d92e4b949c321249f10c2"
      type          = "array"
      type_name     = "AcdsGetRequest"
      values        = []
    }
    query_parameter {
      default_value = ""
      description   = "Service lines"
      name          = "serviceLines"
      required      = false
      schema_id     = "6a1d92e4b949c321249f10c2"
      type          = "array"
      type_name     = "AcdsGetRequest-1"
      values        = []
    }
    query_parameter {
      default_value = ""
      description   = "The search term"
      name          = "search"
      required      = false
      schema_id     = "6a1d92e4b949c321249f10c2"
      type          = "string"
      type_name     = "AcdsGetRequest-2"
      values        = []
    }
    query_parameter {
      default_value = ""
      description   = "Number of records to skip (pagination)"
      name          = "skip"
      required      = false
      schema_id     = "6a1d92e4b949c321249f10c2"
      type          = "number"
      type_name     = "AcdsGetRequest-3"
      values        = []
    }
    query_parameter {
      default_value = ""
      description   = "Number of records to take (pagination)"
      name          = "take"
      required      = false
      schema_id     = "6a1d92e4b949c321249f10c2"
      type          = "number"
      type_name     = "AcdsGetRequest-4"
      values        = []
    }
  }
  response {
    description = ""
    status_code = 200
  }
  depends_on = [
    azurerm_api_management_api.res-138,
  ]
}

resource "azurerm_api_management_api_operation" "res-153" {
  api_management_name = azurerm_api_management.res-1.name
  api_name            = "voycelink-call-center-api"
  description         = ""
  display_name        = "AcdController_getQuestions"
  method              = "GET"
  operation_id        = "AcdController_getQuestions"
  resource_group_name = azurerm_resource_group.res-0.name
  url_template        = "/acds/{acdId}/questions"
  request {
    description = ""
    header {
      default_value = ""
      description   = ""
      name          = "x-tenant-id"
      required      = true
      schema_id     = "6a1d92e4b949c321249f10c2"
      type          = ""
      type_name     = "Acds-acdId-QuestionsGetRequest-1"
      values        = []
    }
  }
  response {
    description = ""
    status_code = 200
  }
  template_parameter {
    default_value = ""
    description   = ""
    name          = "acdId"
    required      = true
    schema_id     = "6a1d92e4b949c321249f10c2"
    type          = "string"
    type_name     = "Acds-acdId-QuestionsGetRequest"
    values        = []
  }
  depends_on = [
    azurerm_api_management_api.res-138,
  ]
}

resource "azurerm_api_management_api_operation" "res-155" {
  api_management_name = azurerm_api_management.res-1.name
  api_name            = "voycelink-call-center-api"
  description         = ""
  display_name        = "AgentController_connectAgent"
  method              = "POST"
  operation_id        = "AgentController_connectAgent"
  resource_group_name = azurerm_resource_group.res-0.name
  url_template        = "/agents/connect"
  request {
    description = ""
    header {
      default_value = ""
      description   = ""
      name          = "x-tenant-id"
      required      = true
      schema_id     = "6a1d92e4b949c321249f10c2"
      type          = ""
      type_name     = "AgentsConnectPostRequest"
      values        = []
    }
  }
  response {
    description = ""
    status_code = 201
  }
  depends_on = [
    azurerm_api_management_api.res-138,
  ]
}

resource "azurerm_api_management_api_operation" "res-157" {
  api_management_name = azurerm_api_management.res-1.name
  api_name            = "voycelink-call-center-api"
  description         = ""
  display_name        = "AgentController_createAgent"
  method              = "POST"
  operation_id        = "AgentController_createAgent"
  resource_group_name = azurerm_resource_group.res-0.name
  url_template        = "/agents"
  request {
    description = ""
    header {
      default_value = ""
      description   = ""
      name          = "x-tenant-id"
      required      = true
      schema_id     = "6a1d92e4b949c321249f10c2"
      type          = ""
      type_name     = "AgentsPostRequest"
      values        = []
    }
    representation {
      content_type = "application/json"
      schema_id    = "6a1d92e4b949c321249f10c2"
      type_name    = "CreateAgentRequestDto"
      example {
        description = ""
        name        = "default"
        summary     = ""
        value = jsonencode({
          customers    = ["string"]
          email        = "jhon.doe@example.com"
          languages    = ["string"]
          lastName     = "Doe"
          name         = "Jhon"
          phone        = "123456"
          positionId   = "123456"
          specialities = ["string"]
        })
      }
    }
  }
  response {
    description = ""
    status_code = 201
  }
  depends_on = [
    azurerm_api_management_api.res-138,
  ]
}

resource "azurerm_api_management_api_operation" "res-159" {
  api_management_name = azurerm_api_management.res-1.name
  api_name            = "voycelink-call-center-api"
  description         = ""
  display_name        = "AgentController_deleteAgent"
  method              = "DELETE"
  operation_id        = "AgentController_deleteAgent"
  resource_group_name = azurerm_resource_group.res-0.name
  url_template        = "/agents/{id}"
  request {
    description = ""
    header {
      default_value = ""
      description   = ""
      name          = "x-tenant-id"
      required      = true
      schema_id     = "6a1d92e4b949c321249f10c2"
      type          = ""
      type_name     = "Agents-id-DeleteRequest-1"
      values        = []
    }
  }
  response {
    description = ""
    status_code = 200
  }
  template_parameter {
    default_value = ""
    description   = ""
    name          = "id"
    required      = true
    schema_id     = "6a1d92e4b949c321249f10c2"
    type          = "string"
    type_name     = "Agents-id-DeleteRequest"
    values        = []
  }
  depends_on = [
    azurerm_api_management_api.res-138,
  ]
}

resource "azurerm_api_management_api_operation" "res-161" {
  api_management_name = azurerm_api_management.res-1.name
  api_name            = "voycelink-call-center-api"
  description         = ""
  display_name        = "AgentController_disableAgent"
  method              = "POST"
  operation_id        = "AgentController_disableAgent"
  resource_group_name = azurerm_resource_group.res-0.name
  url_template        = "/agents/{id}/disable"
  request {
    description = ""
    header {
      default_value = ""
      description   = ""
      name          = "x-tenant-id"
      required      = true
      schema_id     = "6a1d92e4b949c321249f10c2"
      type          = ""
      type_name     = "Agents-id-DisablePostRequest-1"
      values        = []
    }
  }
  response {
    description = ""
    status_code = 201
  }
  template_parameter {
    default_value = ""
    description   = ""
    name          = "id"
    required      = true
    schema_id     = "6a1d92e4b949c321249f10c2"
    type          = "string"
    type_name     = "Agents-id-DisablePostRequest"
    values        = []
  }
  depends_on = [
    azurerm_api_management_api.res-138,
  ]
}

resource "azurerm_api_management_api_operation" "res-163" {
  api_management_name = azurerm_api_management.res-1.name
  api_name            = "voycelink-call-center-api"
  description         = ""
  display_name        = "AgentController_disconnectAgent"
  method              = "POST"
  operation_id        = "AgentController_disconnectAgent"
  resource_group_name = azurerm_resource_group.res-0.name
  url_template        = "/agents/{id}/disconnect"
  request {
    description = ""
    header {
      default_value = ""
      description   = ""
      name          = "x-tenant-id"
      required      = true
      schema_id     = "6a1d92e4b949c321249f10c2"
      type          = ""
      type_name     = "Agents-id-DisconnectPostRequest-1"
      values        = []
    }
  }
  response {
    description = ""
    status_code = 201
  }
  template_parameter {
    default_value = ""
    description   = ""
    name          = "id"
    required      = true
    schema_id     = "6a1d92e4b949c321249f10c2"
    type          = "string"
    type_name     = "Agents-id-DisconnectPostRequest"
    values        = []
  }
  depends_on = [
    azurerm_api_management_api.res-138,
  ]
}

resource "azurerm_api_management_api_operation" "res-165" {
  api_management_name = azurerm_api_management.res-1.name
  api_name            = "voycelink-call-center-api"
  description         = ""
  display_name        = "AgentController_disconnectCurrentAgent"
  method              = "POST"
  operation_id        = "AgentController_disconnectCurrentAgent"
  resource_group_name = azurerm_resource_group.res-0.name
  url_template        = "/agents/disconnect"
  request {
    description = ""
    header {
      default_value = ""
      description   = ""
      name          = "x-tenant-id"
      required      = true
      schema_id     = "6a1d92e4b949c321249f10c2"
      type          = ""
      type_name     = "AgentsDisconnectPostRequest"
      values        = []
    }
  }
  response {
    description = ""
    status_code = 201
  }
  depends_on = [
    azurerm_api_management_api.res-138,
  ]
}

resource "azurerm_api_management_api_operation" "res-167" {
  api_management_name = azurerm_api_management.res-1.name
  api_name            = "voycelink-call-center-api"
  description         = ""
  display_name        = "AgentController_enableAgent"
  method              = "POST"
  operation_id        = "AgentController_enableAgent"
  resource_group_name = azurerm_resource_group.res-0.name
  url_template        = "/agents/{id}/enable"
  request {
    description = ""
    header {
      default_value = ""
      description   = ""
      name          = "x-tenant-id"
      required      = true
      schema_id     = "6a1d92e4b949c321249f10c2"
      type          = ""
      type_name     = "Agents-id-EnablePostRequest-1"
      values        = []
    }
  }
  response {
    description = ""
    status_code = 201
  }
  template_parameter {
    default_value = ""
    description   = ""
    name          = "id"
    required      = true
    schema_id     = "6a1d92e4b949c321249f10c2"
    type          = "string"
    type_name     = "Agents-id-EnablePostRequest"
    values        = []
  }
  depends_on = [
    azurerm_api_management_api.res-138,
  ]
}

resource "azurerm_api_management_api_operation" "res-169" {
  api_management_name = azurerm_api_management.res-1.name
  api_name            = "voycelink-call-center-api"
  description         = "Get calls for a specific agent with pagination and date filtering"
  display_name        = "Get agent calls"
  method              = "GET"
  operation_id        = "AgentController_getAgentCalls"
  resource_group_name = azurerm_resource_group.res-0.name
  url_template        = "/agents/{id}/calls"
  request {
    description = ""
    header {
      default_value = ""
      description   = ""
      name          = "x-tenant-id"
      required      = true
      schema_id     = "6a1d92e4b949c321249f10c2"
      type          = ""
      type_name     = "Agents-id-CallsGetRequest-4"
      values        = []
    }
    query_parameter {
      default_value = ""
      description   = "Number of records to skip (pagination)"
      name          = "skip"
      required      = false
      schema_id     = "6a1d92e4b949c321249f10c2"
      type          = "number"
      type_name     = "Agents-id-CallsGetRequest-1"
      values        = []
    }
    query_parameter {
      default_value = ""
      description   = "Number of records to take (pagination)"
      name          = "take"
      required      = false
      schema_id     = "6a1d92e4b949c321249f10c2"
      type          = "number"
      type_name     = "Agents-id-CallsGetRequest-2"
      values        = []
    }
    query_parameter {
      default_value = ""
      description   = "Filter calls by date (YYYY-MM-DD)"
      name          = "date"
      required      = false
      schema_id     = "6a1d92e4b949c321249f10c2"
      type          = "string"
      type_name     = "Agents-id-CallsGetRequest-3"
      values        = []
    }
  }
  response {
    description = "Agent calls retrieved successfully"
    status_code = 200
    representation {
      content_type = "application/json"
      schema_id    = "6a1d92e4b949c321249f10c2"
      type_name    = "PaginatedDto"
      example {
        description = ""
        name        = "default"
        summary     = ""
        value = jsonencode({
          count = 0
          data  = [[]]
          skip  = 0
          take  = 0
        })
      }
    }
  }
  template_parameter {
    default_value = ""
    description   = ""
    name          = "id"
    required      = true
    schema_id     = "6a1d92e4b949c321249f10c2"
    type          = "string"
    type_name     = "Agents-id-CallsGetRequest"
    values        = []
  }
  depends_on = [
    azurerm_api_management_api.res-138,
  ]
}

resource "azurerm_api_management_api_operation" "res-171" {
  api_management_name = azurerm_api_management.res-1.name
  api_name            = "voycelink-call-center-api"
  description         = "Get a summary of calls for a specific agent with optional date filtering"
  display_name        = "Get agent calls summary (resume)"
  method              = "GET"
  operation_id        = "AgentController_getAgentCallsResume"
  resource_group_name = azurerm_resource_group.res-0.name
  url_template        = "/agents/{id}/calls/resume"
  request {
    description = ""
    header {
      default_value = ""
      description   = ""
      name          = "x-tenant-id"
      required      = true
      schema_id     = "6a1d92e4b949c321249f10c2"
      type          = ""
      type_name     = "Agents-id-CallsResumeGetRequest-4"
      values        = []
    }
    query_parameter {
      default_value = ""
      description   = "Number of records to skip (pagination)"
      name          = "skip"
      required      = false
      schema_id     = "6a1d92e4b949c321249f10c2"
      type          = "number"
      type_name     = "Agents-id-CallsResumeGetRequest-1"
      values        = []
    }
    query_parameter {
      default_value = ""
      description   = "Number of records to take (pagination)"
      name          = "take"
      required      = false
      schema_id     = "6a1d92e4b949c321249f10c2"
      type          = "number"
      type_name     = "Agents-id-CallsResumeGetRequest-2"
      values        = []
    }
    query_parameter {
      default_value = ""
      description   = "Filter calls by date (YYYY-MM-DD)"
      name          = "date"
      required      = false
      schema_id     = "6a1d92e4b949c321249f10c2"
      type          = "string"
      type_name     = "Agents-id-CallsResumeGetRequest-3"
      values        = []
    }
  }
  response {
    description = "Agent calls summary retrieved successfully"
    status_code = 200
    representation {
      content_type = "application/json"
      schema_id    = "6a1d92e4b949c321249f10c2"
      type_name    = "PaginatedDto"
      example {
        description = ""
        name        = "default"
        summary     = ""
        value = jsonencode({
          count = 0
          data  = [[]]
          skip  = 0
          take  = 0
        })
      }
    }
  }
  template_parameter {
    default_value = ""
    description   = ""
    name          = "id"
    required      = true
    schema_id     = "6a1d92e4b949c321249f10c2"
    type          = "string"
    type_name     = "Agents-id-CallsResumeGetRequest"
    values        = []
  }
  depends_on = [
    azurerm_api_management_api.res-138,
  ]
}

resource "azurerm_api_management_api_operation" "res-173" {
  api_management_name = azurerm_api_management.res-1.name
  api_name            = "voycelink-call-center-api"
  description         = "Get agent statistics"
  display_name        = "Get agent statistics"
  method              = "GET"
  operation_id        = "AgentController_getAgentStats"
  resource_group_name = azurerm_resource_group.res-0.name
  url_template        = "/agents/{id}/stats?from={from}&to={to}"
  request {
    description = ""
    header {
      default_value = ""
      description   = ""
      name          = "x-tenant-id"
      required      = true
      schema_id     = "6a1d92e4b949c321249f10c2"
      type          = ""
      type_name     = "Agents-id-StatsGetRequest-3"
      values        = []
    }
  }
  response {
    description = "Agent statistics"
    status_code = 200
    representation {
      content_type = "application/json"
      schema_id    = "6a1d92e4b949c321249f10c2"
      type_name    = "GetAgentStatsResponseDto"
      example {
        description = ""
        name        = "default"
        summary     = ""
        value = jsonencode({
          answered = 10
          missed   = 5
        })
      }
    }
  }
  template_parameter {
    default_value = ""
    description   = ""
    name          = "id"
    required      = true
    schema_id     = "6a1d92e4b949c321249f10c2"
    type          = "string"
    type_name     = "Agents-id-StatsGetRequest"
    values        = []
  }
  template_parameter {
    default_value = ""
    description   = "Start date"
    name          = "from"
    required      = true
    schema_id     = "6a1d92e4b949c321249f10c2"
    type          = "string"
    type_name     = "Agents-id-StatsGetRequest-1"
    values        = []
  }
  template_parameter {
    default_value = ""
    description   = "End date"
    name          = "to"
    required      = true
    schema_id     = "6a1d92e4b949c321249f10c2"
    type          = "string"
    type_name     = "Agents-id-StatsGetRequest-2"
    values        = []
  }
  depends_on = [
    azurerm_api_management_api.res-138,
  ]
}

resource "azurerm_api_management_api_operation" "res-175" {
  api_management_name = azurerm_api_management.res-1.name
  api_name            = "voycelink-call-center-api"
  description         = ""
  display_name        = "AgentController_getAgents"
  method              = "GET"
  operation_id        = "AgentController_getAgents"
  resource_group_name = azurerm_resource_group.res-0.name
  url_template        = "/agents"
  request {
    description = ""
    header {
      default_value = ""
      description   = ""
      name          = "x-tenant-id"
      required      = true
      schema_id     = "6a1d92e4b949c321249f10c2"
      type          = ""
      type_name     = "AgentsGetRequest-5"
      values        = []
    }
    query_parameter {
      default_value = ""
      description   = "Languages"
      name          = "languages"
      required      = false
      schema_id     = "6a1d92e4b949c321249f10c2"
      type          = "array"
      type_name     = "AgentsGetRequest"
      values        = []
    }
    query_parameter {
      default_value = ""
      description   = "Specialities"
      name          = "specialities"
      required      = false
      schema_id     = "6a1d92e4b949c321249f10c2"
      type          = "array"
      type_name     = "AgentsGetRequest-1"
      values        = []
    }
    query_parameter {
      default_value = ""
      description   = "Statuses"
      name          = "statuses"
      required      = false
      schema_id     = "6a1d92e4b949c321249f10c2"
      type          = "array"
      type_name     = "AgentsGetRequest-2"
      values        = []
    }
    query_parameter {
      default_value = ""
      description   = "Search"
      name          = "search"
      required      = false
      schema_id     = "6a1d92e4b949c321249f10c2"
      type          = "string"
      type_name     = "AgentsGetRequest-3"
      values        = []
    }
    query_parameter {
      default_value = ""
      description   = "Ids"
      name          = "ids"
      required      = false
      schema_id     = "6a1d92e4b949c321249f10c2"
      type          = "array"
      type_name     = "AgentsGetRequest-4"
      values        = []
    }
  }
  response {
    description = ""
    status_code = 200
  }
  depends_on = [
    azurerm_api_management_api.res-138,
  ]
}

resource "azurerm_api_management_api_operation" "res-177" {
  api_management_name = azurerm_api_management.res-1.name
  api_name            = "voycelink-call-center-api"
  description         = "Get agent workloads for a given date range"
  display_name        = "Get agent workloads"
  method              = "GET"
  operation_id        = "AgentController_getAgentsWorkloads"
  resource_group_name = azurerm_resource_group.res-0.name
  url_template        = "/agents/workloads?startTime={startTime}&endTime={endTime}"
  request {
    description = ""
    header {
      default_value = ""
      description   = ""
      name          = "x-tenant-id"
      required      = true
      schema_id     = "6a1d92e4b949c321249f10c2"
      type          = ""
      type_name     = "AgentsWorkloadsGetRequest-7"
      values        = []
    }
    query_parameter {
      default_value = ""
      description   = "Maximum number of records to return"
      name          = "take"
      required      = false
      schema_id     = "6a1d92e4b949c321249f10c2"
      type          = "number"
      type_name     = "AgentsWorkloadsGetRequest-2"
      values        = []
    }
    query_parameter {
      default_value = ""
      description   = "How many records to skip (paging)"
      name          = "skip"
      required      = false
      schema_id     = "6a1d92e4b949c321249f10c2"
      type          = "number"
      type_name     = "AgentsWorkloadsGetRequest-3"
      values        = []
    }
    query_parameter {
      default_value = ""
      description   = "ID of associated customer"
      name          = "customerId"
      required      = false
      schema_id     = "6a1d92e4b949c321249f10c2"
      type          = "string"
      type_name     = "AgentsWorkloadsGetRequest-4"
      values        = []
    }
    query_parameter {
      default_value = ""
      description   = "ID of agents' specialty"
      name          = "specialityId"
      required      = false
      schema_id     = "6a1d92e4b949c321249f10c2"
      type          = "number"
      type_name     = "AgentsWorkloadsGetRequest-5"
      values        = []
    }
    query_parameter {
      default_value = ""
      description   = "ID of language in which agents operate"
      name          = "languageId"
      required      = false
      schema_id     = "6a1d92e4b949c321249f10c2"
      type          = "number"
      type_name     = "AgentsWorkloadsGetRequest-6"
      values        = []
    }
  }
  response {
    description = "Agent workloads retrieved successfully"
    status_code = 200
    representation {
      content_type = "application/json"
      schema_id    = "6a1d92e4b949c321249f10c2"
      type_name    = "GetAgentsWorkloadsResponseDto"
      example {
        description = ""
        name        = "default"
        summary     = ""
        value = jsonencode({
          data = [{
            agentId        = "123"
            agentName      = "John Doe"
            audioCallCount = 10
            audioMinutes   = 120
            callDate       = "2025-07-01"
            photoUrl       = "https://example.com/photo.jpg"
            status         = "AVAILABLE"
            totalMinutes   = 180
            videoCallCount = 5
            videoMinutes   = 60
          }]
          message = "The request was successful"
          status  = 200
          success = true
        })
      }
    }
  }
  response {
    description = "Bad request - Invalid parameters"
    status_code = 400
  }
  template_parameter {
    default_value = ""
    description   = "Date/time of start of period (UTC)"
    name          = "startTime"
    required      = true
    schema_id     = "6a1d92e4b949c321249f10c2"
    type          = "string"
    type_name     = "AgentsWorkloadsGetRequest"
    values        = []
  }
  template_parameter {
    default_value = ""
    description   = "Date/time of end of period (UTC)"
    name          = "endTime"
    required      = true
    schema_id     = "6a1d92e4b949c321249f10c2"
    type          = "string"
    type_name     = "AgentsWorkloadsGetRequest-1"
    values        = []
  }
  depends_on = [
    azurerm_api_management_api.res-138,
  ]
}

resource "azurerm_api_management_api_operation" "res-179" {
  api_management_name = azurerm_api_management.res-1.name
  api_name            = "voycelink-call-center-api"
  description         = ""
  display_name        = "AgentController_getMe"
  method              = "GET"
  operation_id        = "AgentController_getMe"
  resource_group_name = azurerm_resource_group.res-0.name
  url_template        = "/agents/me"
  request {
    description = ""
    header {
      default_value = ""
      description   = ""
      name          = "x-tenant-id"
      required      = true
      schema_id     = "6a1d92e4b949c321249f10c2"
      type          = ""
      type_name     = "AgentsMeGetRequest"
      values        = []
    }
  }
  response {
    description = ""
    status_code = 200
  }
  depends_on = [
    azurerm_api_management_api.res-138,
  ]
}

resource "azurerm_api_management_api_operation" "res-181" {
  api_management_name = azurerm_api_management.res-1.name
  api_name            = "voycelink-call-center-api"
  description         = ""
  display_name        = "AgentController_goOnline"
  method              = "POST"
  operation_id        = "AgentController_goOnline"
  resource_group_name = azurerm_resource_group.res-0.name
  url_template        = "/agents/go-online"
  request {
    description = ""
    header {
      default_value = ""
      description   = ""
      name          = "x-tenant-id"
      required      = true
      schema_id     = "6a1d92e4b949c321249f10c2"
      type          = ""
      type_name     = "AgentsGo-onlinePostRequest"
      values        = []
    }
  }
  response {
    description = ""
    status_code = 201
  }
  depends_on = [
    azurerm_api_management_api.res-138,
  ]
}

resource "azurerm_api_management_api_operation" "res-183" {
  api_management_name = azurerm_api_management.res-1.name
  api_name            = "voycelink-call-center-api"
  description         = ""
  display_name        = "AgentController_restoreAgent"
  method              = "POST"
  operation_id        = "AgentController_restoreAgent"
  resource_group_name = azurerm_resource_group.res-0.name
  url_template        = "/agents/{id}/restore"
  request {
    description = ""
    header {
      default_value = ""
      description   = ""
      name          = "x-tenant-id"
      required      = true
      schema_id     = "6a1d92e4b949c321249f10c2"
      type          = ""
      type_name     = "Agents-id-RestorePostRequest-1"
      values        = []
    }
  }
  response {
    description = ""
    status_code = 201
  }
  template_parameter {
    default_value = ""
    description   = ""
    name          = "id"
    required      = true
    schema_id     = "6a1d92e4b949c321249f10c2"
    type          = "string"
    type_name     = "Agents-id-RestorePostRequest"
    values        = []
  }
  depends_on = [
    azurerm_api_management_api.res-138,
  ]
}

resource "azurerm_api_management_api_operation" "res-185" {
  api_management_name = azurerm_api_management.res-1.name
  api_name            = "voycelink-call-center-api"
  description         = ""
  display_name        = "AgentController_ringingAgent"
  method              = "POST"
  operation_id        = "AgentController_ringingAgent"
  resource_group_name = azurerm_resource_group.res-0.name
  url_template        = "/agents/ringing"
  request {
    description = ""
    header {
      default_value = ""
      description   = ""
      name          = "x-tenant-id"
      required      = true
      schema_id     = "6a1d92e4b949c321249f10c2"
      type          = ""
      type_name     = "AgentsRingingPostRequest"
      values        = []
    }
  }
  response {
    description = ""
    status_code = 201
  }
  depends_on = [
    azurerm_api_management_api.res-138,
  ]
}

resource "azurerm_api_management_api_operation" "res-187" {
  api_management_name = azurerm_api_management.res-1.name
  api_name            = "voycelink-call-center-api"
  description         = ""
  display_name        = "AgentController_setBusy"
  method              = "POST"
  operation_id        = "AgentController_setBusy"
  resource_group_name = azurerm_resource_group.res-0.name
  url_template        = "/agents/busy"
  request {
    description = ""
    header {
      default_value = ""
      description   = ""
      name          = "x-tenant-id"
      required      = true
      schema_id     = "6a1d92e4b949c321249f10c2"
      type          = ""
      type_name     = "AgentsBusyPostRequest"
      values        = []
    }
  }
  response {
    description = ""
    status_code = 201
  }
  depends_on = [
    azurerm_api_management_api.res-138,
  ]
}

resource "azurerm_api_management_api_operation" "res-189" {
  api_management_name = azurerm_api_management.res-1.name
  api_name            = "voycelink-call-center-api"
  description         = ""
  display_name        = "AgentController_setBusyAgent"
  method              = "POST"
  operation_id        = "AgentController_setBusyAgent"
  resource_group_name = azurerm_resource_group.res-0.name
  url_template        = "/agents/{id}/busy"
  request {
    description = ""
    header {
      default_value = ""
      description   = ""
      name          = "x-tenant-id"
      required      = true
      schema_id     = "6a1d92e4b949c321249f10c2"
      type          = ""
      type_name     = "Agents-id-BusyPostRequest-1"
      values        = []
    }
  }
  response {
    description = ""
    status_code = 201
  }
  template_parameter {
    default_value = ""
    description   = ""
    name          = "id"
    required      = true
    schema_id     = "6a1d92e4b949c321249f10c2"
    type          = "string"
    type_name     = "Agents-id-BusyPostRequest"
    values        = []
  }
  depends_on = [
    azurerm_api_management_api.res-138,
  ]
}

resource "azurerm_api_management_api_operation" "res-191" {
  api_management_name = azurerm_api_management.res-1.name
  api_name            = "voycelink-call-center-api"
  description         = ""
  display_name        = "AgentController_updateAgent"
  method              = "PUT"
  operation_id        = "AgentController_updateAgent"
  resource_group_name = azurerm_resource_group.res-0.name
  url_template        = "/agents/{id}"
  request {
    description = ""
    header {
      default_value = ""
      description   = ""
      name          = "x-tenant-id"
      required      = true
      schema_id     = "6a1d92e4b949c321249f10c2"
      type          = ""
      type_name     = "Agents-id-PutRequest-1"
      values        = []
    }
    representation {
      content_type = "application/json"
      schema_id    = "6a1d92e4b949c321249f10c2"
      type_name    = "UpdateAgentRequestDto"
      example {
        description = ""
        name        = "default"
        summary     = ""
        value = jsonencode({
          customers    = ["string"]
          languages    = ["string"]
          lastName     = "Doe"
          name         = "Jhon"
          phone        = "+1234567890"
          specialities = ["string"]
        })
      }
    }
  }
  response {
    description = ""
    status_code = 200
  }
  template_parameter {
    default_value = ""
    description   = ""
    name          = "id"
    required      = true
    schema_id     = "6a1d92e4b949c321249f10c2"
    type          = "string"
    type_name     = "Agents-id-PutRequest"
    values        = []
  }
  depends_on = [
    azurerm_api_management_api.res-138,
  ]
}

resource "azurerm_api_management_api_operation" "res-193" {
  api_management_name = azurerm_api_management.res-1.name
  api_name            = "voycelink-call-center-api"
  description         = ""
  display_name        = "CallLogsController_findAll"
  method              = "GET"
  operation_id        = "CallLogsController_findAll"
  resource_group_name = azurerm_resource_group.res-0.name
  url_template        = "/call-logs"
  request {
    description = ""
    header {
      default_value = ""
      description   = ""
      name          = "x-tenant-id"
      required      = true
      schema_id     = "6a1d92e4b949c321249f10c2"
      type          = ""
      type_name     = "Call-logsGetRequest-10"
      values        = []
    }
    query_parameter {
      default_value = ""
      description   = "Search term to filter call logs by call ID"
      name          = "search"
      required      = false
      schema_id     = "6a1d92e4b949c321249f10c2"
      type          = "string"
      type_name     = "Call-logsGetRequest"
      values        = []
    }
    query_parameter {
      default_value = ""
      description   = "Filter call logs by customer ID"
      name          = "customerId"
      required      = false
      schema_id     = "6a1d92e4b949c321249f10c2"
      type          = "string"
      type_name     = "Call-logsGetRequest-1"
      values        = []
    }
    query_parameter {
      default_value = ""
      description   = "Filter call logs by account ID"
      name          = "accountId"
      required      = false
      schema_id     = "6a1d92e4b949c321249f10c2"
      type          = "string"
      type_name     = "Call-logsGetRequest-2"
      values        = []
    }
    query_parameter {
      default_value = ""
      description   = "Filter call logs by specialization ID"
      name          = "specializationId"
      required      = false
      schema_id     = "6a1d92e4b949c321249f10c2"
      type          = "number"
      type_name     = "Call-logsGetRequest-3"
      values        = []
    }
    query_parameter {
      default_value = ""
      description   = "Filter call logs by call status"
      name          = "status"
      required      = false
      schema_id     = "6a1d92e4b949c321249f10c2"
      type          = "string"
      type_name     = "Call-logsGetRequest-4"
      values        = ["abandoned", "canceled", "completed", "failed", "in-progress", "initiated", "no-answer", "ringing", "routing"]
    }
    query_parameter {
      default_value = ""
      description   = "Filter call logs by service line ID"
      name          = "serviceLineId"
      required      = false
      schema_id     = "6a1d92e4b949c321249f10c2"
      type          = "number"
      type_name     = "Call-logsGetRequest-5"
      values        = []
    }
    query_parameter {
      default_value = ""
      description   = "Number of records to return (pagination limit)"
      name          = "take"
      required      = false
      schema_id     = "6a1d92e4b949c321249f10c2"
      type          = "number"
      type_name     = "Call-logsGetRequest-6"
      values        = []
    }
    query_parameter {
      default_value = ""
      description   = "Number of records to skip (pagination offset)"
      name          = "skip"
      required      = false
      schema_id     = "6a1d92e4b949c321249f10c2"
      type          = "number"
      type_name     = "Call-logsGetRequest-7"
      values        = []
    }
    query_parameter {
      default_value = ""
      description   = "Start date for filtering call logs"
      name          = "startDate"
      required      = false
      schema_id     = "6a1d92e4b949c321249f10c2"
      type          = "string"
      type_name     = "Call-logsGetRequest-8"
      values        = []
    }
    query_parameter {
      default_value = ""
      description   = "End date for filtering call logs"
      name          = "endDate"
      required      = false
      schema_id     = "6a1d92e4b949c321249f10c2"
      type          = "string"
      type_name     = "Call-logsGetRequest-9"
      values        = []
    }
  }
  response {
    description = ""
    status_code = 200
  }
  depends_on = [
    azurerm_api_management_api.res-138,
  ]
}

resource "azurerm_api_management_api_operation" "res-195" {
  api_management_name = azurerm_api_management.res-1.name
  api_name            = "voycelink-call-center-api"
  description         = ""
  display_name        = "CallLogsController_findDetails"
  method              = "GET"
  operation_id        = "CallLogsController_findDetails"
  resource_group_name = azurerm_resource_group.res-0.name
  url_template        = "/call-logs/{callId}/details"
  request {
    description = ""
    header {
      default_value = ""
      description   = ""
      name          = "x-tenant-id"
      required      = true
      schema_id     = "6a1d92e4b949c321249f10c2"
      type          = ""
      type_name     = "Call-logs-callId-DetailsGetRequest-1"
      values        = []
    }
  }
  response {
    description = ""
    status_code = 200
  }
  template_parameter {
    default_value = ""
    description   = ""
    name          = "callId"
    required      = true
    schema_id     = "6a1d92e4b949c321249f10c2"
    type          = "string"
    type_name     = "Call-logs-callId-DetailsGetRequest"
    values        = []
  }
  depends_on = [
    azurerm_api_management_api.res-138,
  ]
}

resource "azurerm_api_management_api_operation" "res-197" {
  api_management_name = azurerm_api_management.res-1.name
  api_name            = "voycelink-call-center-api"
  description         = ""
  display_name        = "CallerController_createCaller"
  method              = "POST"
  operation_id        = "CallerController_createCaller"
  resource_group_name = azurerm_resource_group.res-0.name
  url_template        = "/callers"
  request {
    description = ""
    header {
      default_value = ""
      description   = ""
      name          = "x-tenant-id"
      required      = true
      schema_id     = "6a1d92e4b949c321249f10c2"
      type          = ""
      type_name     = "CallersPostRequest"
      values        = []
    }
    representation {
      content_type = "application/json"
      schema_id    = "6a1d92e4b949c321249f10c2"
      type_name    = "CreateCallerRequestDto"
      example {
        description = ""
        name        = "default"
        summary     = ""
        value = jsonencode({
          accountId = "string"
          email     = "johndoe@example.com"
          lastName  = "Doe"
          name      = "John"
        })
      }
    }
  }
  response {
    description = ""
    status_code = 201
  }
  depends_on = [
    azurerm_api_management_api.res-138,
  ]
}

resource "azurerm_api_management_api_operation" "res-199" {
  api_management_name = azurerm_api_management.res-1.name
  api_name            = "voycelink-call-center-api"
  description         = ""
  display_name        = "CallerController_deleteCaller"
  method              = "DELETE"
  operation_id        = "CallerController_deleteCaller"
  resource_group_name = azurerm_resource_group.res-0.name
  url_template        = "/callers/{id}"
  request {
    description = ""
    header {
      default_value = ""
      description   = ""
      name          = "x-tenant-id"
      required      = true
      schema_id     = "6a1d92e4b949c321249f10c2"
      type          = ""
      type_name     = "Callers-id-DeleteRequest-1"
      values        = []
    }
  }
  response {
    description = ""
    status_code = 200
  }
  template_parameter {
    default_value = ""
    description   = ""
    name          = "id"
    required      = true
    schema_id     = "6a1d92e4b949c321249f10c2"
    type          = "string"
    type_name     = "Callers-id-DeleteRequest"
    values        = []
  }
  depends_on = [
    azurerm_api_management_api.res-138,
  ]
}

resource "azurerm_api_management_api_operation" "res-201" {
  api_management_name = azurerm_api_management.res-1.name
  api_name            = "voycelink-call-center-api"
  description         = ""
  display_name        = "CallerController_disableCaller"
  method              = "POST"
  operation_id        = "CallerController_disableCaller"
  resource_group_name = azurerm_resource_group.res-0.name
  url_template        = "/callers/{id}/disable"
  request {
    description = ""
    header {
      default_value = ""
      description   = ""
      name          = "x-tenant-id"
      required      = true
      schema_id     = "6a1d92e4b949c321249f10c2"
      type          = ""
      type_name     = "Callers-id-DisablePostRequest-1"
      values        = []
    }
  }
  response {
    description = ""
    status_code = 201
  }
  template_parameter {
    default_value = ""
    description   = ""
    name          = "id"
    required      = true
    schema_id     = "6a1d92e4b949c321249f10c2"
    type          = "string"
    type_name     = "Callers-id-DisablePostRequest"
    values        = []
  }
  depends_on = [
    azurerm_api_management_api.res-138,
  ]
}

resource "azurerm_api_management_api_operation" "res-203" {
  api_management_name = azurerm_api_management.res-1.name
  api_name            = "voycelink-call-center-api"
  description         = ""
  display_name        = "CallerController_enableCaller"
  method              = "POST"
  operation_id        = "CallerController_enableCaller"
  resource_group_name = azurerm_resource_group.res-0.name
  url_template        = "/callers/{id}/enable"
  request {
    description = ""
    header {
      default_value = ""
      description   = ""
      name          = "x-tenant-id"
      required      = true
      schema_id     = "6a1d92e4b949c321249f10c2"
      type          = ""
      type_name     = "Callers-id-EnablePostRequest-1"
      values        = []
    }
  }
  response {
    description = ""
    status_code = 201
  }
  template_parameter {
    default_value = ""
    description   = ""
    name          = "id"
    required      = true
    schema_id     = "6a1d92e4b949c321249f10c2"
    type          = "string"
    type_name     = "Callers-id-EnablePostRequest"
    values        = []
  }
  depends_on = [
    azurerm_api_management_api.res-138,
  ]
}

resource "azurerm_api_management_api_operation" "res-205" {
  api_management_name = azurerm_api_management.res-1.name
  api_name            = "voycelink-call-center-api"
  description         = ""
  display_name        = "CallerController_getCallerHistory"
  method              = "GET"
  operation_id        = "CallerController_getCallerHistory"
  resource_group_name = azurerm_resource_group.res-0.name
  url_template        = "/callers/history?startDate={startDate}&endDate={endDate}"
  request {
    description = ""
    header {
      default_value = ""
      description   = ""
      name          = "x-tenant-id"
      required      = true
      schema_id     = "6a1d92e4b949c321249f10c2"
      type          = ""
      type_name     = "CallersHistoryGetRequest-4"
      values        = []
    }
    query_parameter {
      default_value = ""
      description   = "The number of records to take"
      name          = "take"
      required      = false
      schema_id     = "6a1d92e4b949c321249f10c2"
      type          = "number"
      type_name     = "CallersHistoryGetRequest-2"
      values        = []
    }
    query_parameter {
      default_value = ""
      description   = "The number of records to skip"
      name          = "skip"
      required      = false
      schema_id     = "6a1d92e4b949c321249f10c2"
      type          = "number"
      type_name     = "CallersHistoryGetRequest-3"
      values        = []
    }
  }
  response {
    description = ""
    status_code = 200
  }
  template_parameter {
    default_value = ""
    description   = "The start date of the history"
    name          = "startDate"
    required      = true
    schema_id     = "6a1d92e4b949c321249f10c2"
    type          = "string"
    type_name     = "CallersHistoryGetRequest"
    values        = []
  }
  template_parameter {
    default_value = ""
    description   = "The end date of the history"
    name          = "endDate"
    required      = true
    schema_id     = "6a1d92e4b949c321249f10c2"
    type          = "string"
    type_name     = "CallersHistoryGetRequest-1"
    values        = []
  }
  depends_on = [
    azurerm_api_management_api.res-138,
  ]
}

resource "azurerm_api_management_api_operation" "res-207" {
  api_management_name = azurerm_api_management.res-1.name
  api_name            = "voycelink-call-center-api"
  description         = ""
  display_name        = "CallerController_getCallers"
  method              = "GET"
  operation_id        = "CallerController_getCallers"
  resource_group_name = azurerm_resource_group.res-0.name
  url_template        = "/callers"
  request {
    description = ""
    header {
      default_value = ""
      description   = ""
      name          = "x-tenant-id"
      required      = true
      schema_id     = "6a1d92e4b949c321249f10c2"
      type          = ""
      type_name     = "CallersGetRequest-5"
      values        = []
    }
    query_parameter {
      default_value = ""
      description   = "The search term"
      name          = "search"
      required      = false
      schema_id     = "6a1d92e4b949c321249f10c2"
      type          = "string"
      type_name     = "CallersGetRequest"
      values        = []
    }
    query_parameter {
      default_value = ""
      description   = "The status of the caller"
      name          = "status"
      required      = false
      schema_id     = "6a1d92e4b949c321249f10c2"
      type          = ""
      type_name     = "CallersGetRequest-1"
      values        = []
    }
    query_parameter {
      default_value = ""
      description   = "The account id of the caller"
      name          = "accountId"
      required      = false
      schema_id     = "6a1d92e4b949c321249f10c2"
      type          = "string"
      type_name     = "CallersGetRequest-2"
      values        = []
    }
    query_parameter {
      default_value = ""
      description   = "The number of records to take"
      name          = "take"
      required      = false
      schema_id     = "6a1d92e4b949c321249f10c2"
      type          = "number"
      type_name     = "CallersGetRequest-3"
      values        = []
    }
    query_parameter {
      default_value = ""
      description   = "The number of records to skip"
      name          = "skip"
      required      = false
      schema_id     = "6a1d92e4b949c321249f10c2"
      type          = "number"
      type_name     = "CallersGetRequest-4"
      values        = []
    }
  }
  response {
    description = ""
    status_code = 200
  }
  depends_on = [
    azurerm_api_management_api.res-138,
  ]
}

resource "azurerm_api_management_api_operation" "res-209" {
  api_management_name = azurerm_api_management.res-1.name
  api_name            = "voycelink-call-center-api"
  description         = ""
  display_name        = "CallsController_createIntake"
  method              = "POST"
  operation_id        = "CallsController_createIntake"
  resource_group_name = azurerm_resource_group.res-0.name
  url_template        = "/calls/{callId}/intake"
  request {
    description = ""
    header {
      default_value = ""
      description   = ""
      name          = "x-tenant-id"
      required      = true
      schema_id     = "6a1d92e4b949c321249f10c2"
      type          = ""
      type_name     = "Calls-callId-IntakePostRequest-1"
      values        = []
    }
  }
  response {
    description = ""
    status_code = 201
  }
  template_parameter {
    default_value = ""
    description   = "Call ID"
    name          = "callId"
    required      = true
    schema_id     = "6a1d92e4b949c321249f10c2"
    type          = "string"
    type_name     = "Calls-callId-IntakePostRequest"
    values        = []
  }
  depends_on = [
    azurerm_api_management_api.res-138,
  ]
}

resource "azurerm_api_management_api_operation" "res-211" {
  api_management_name = azurerm_api_management.res-1.name
  api_name            = "voycelink-call-center-api"
  description         = ""
  display_name        = "IntakeController_answers"
  method              = "POST"
  operation_id        = "IntakeController_answers"
  resource_group_name = azurerm_resource_group.res-0.name
  url_template        = "/intake/{intakeSessionId}/answers"
  request {
    description = ""
    header {
      default_value = ""
      description   = ""
      name          = "x-tenant-id"
      required      = true
      schema_id     = "6a1d92e4b949c321249f10c2"
      type          = ""
      type_name     = "Intake-intakeSessionId-AnswersPostRequest-1"
      values        = []
    }
    representation {
      content_type = "application/json"
      schema_id    = "6a1d92e4b949c321249f10c2"
      type_name    = "AnswerRequestDto"
      example {
        description = ""
        name        = "default"
        summary     = ""
        value = jsonencode({
          data = "string"
        })
      }
    }
  }
  response {
    description = ""
    status_code = 201
  }
  template_parameter {
    default_value = ""
    description   = ""
    name          = "intakeSessionId"
    required      = true
    schema_id     = "6a1d92e4b949c321249f10c2"
    type          = "string"
    type_name     = "Intake-intakeSessionId-AnswersPostRequest"
    values        = []
  }
  depends_on = [
    azurerm_api_management_api.res-138,
  ]
}

resource "azurerm_api_management_api_operation" "res-213" {
  api_management_name = azurerm_api_management.res-1.name
  api_name            = "voycelink-call-center-api"
  description         = ""
  display_name        = "IntakeController_createQuestions"
  method              = "POST"
  operation_id        = "IntakeController_createQuestions"
  resource_group_name = azurerm_resource_group.res-0.name
  url_template        = "/intake/questions"
  request {
    description = ""
    header {
      default_value = ""
      description   = ""
      name          = "x-tenant-id"
      required      = true
      schema_id     = "6a1d92e4b949c321249f10c2"
      type          = ""
      type_name     = "IntakeQuestionsPostRequest"
      values        = []
    }
  }
  response {
    description = ""
    status_code = 201
  }
  depends_on = [
    azurerm_api_management_api.res-138,
  ]
}

resource "azurerm_api_management_api_operation" "res-215" {
  api_management_name = azurerm_api_management.res-1.name
  api_name            = "voycelink-call-center-api"
  description         = ""
  display_name        = "IntakeController_deleteQuestions"
  method              = "DELETE"
  operation_id        = "IntakeController_deleteQuestions"
  resource_group_name = azurerm_resource_group.res-0.name
  url_template        = "/intake/questions/{id}"
  request {
    description = ""
    header {
      default_value = ""
      description   = ""
      name          = "x-tenant-id"
      required      = true
      schema_id     = "6a1d92e4b949c321249f10c2"
      type          = ""
      type_name     = "IntakeQuestions-id-DeleteRequest-1"
      values        = []
    }
  }
  response {
    description = ""
    status_code = 200
  }
  template_parameter {
    default_value = ""
    description   = ""
    name          = "id"
    required      = true
    schema_id     = "6a1d92e4b949c321249f10c2"
    type          = "string"
    type_name     = "IntakeQuestions-id-DeleteRequest"
    values        = []
  }
  depends_on = [
    azurerm_api_management_api.res-138,
  ]
}

resource "azurerm_api_management_api_operation" "res-217" {
  api_management_name = azurerm_api_management.res-1.name
  api_name            = "voycelink-call-center-api"
  description         = ""
  display_name        = "IntakeController_getPublicKey"
  method              = "GET"
  operation_id        = "IntakeController_getPublicKey"
  resource_group_name = azurerm_resource_group.res-0.name
  url_template        = "/intake/{intakeSessionId}/public-key"
  request {
    description = ""
    header {
      default_value = ""
      description   = ""
      name          = "x-tenant-id"
      required      = true
      schema_id     = "6a1d92e4b949c321249f10c2"
      type          = ""
      type_name     = "Intake-intakeSessionId-Public-keyGetRequest-1"
      values        = []
    }
  }
  response {
    description = ""
    status_code = 200
  }
  template_parameter {
    default_value = ""
    description   = ""
    name          = "intakeSessionId"
    required      = true
    schema_id     = "6a1d92e4b949c321249f10c2"
    type          = "string"
    type_name     = "Intake-intakeSessionId-Public-keyGetRequest"
    values        = []
  }
  depends_on = [
    azurerm_api_management_api.res-138,
  ]
}

resource "azurerm_api_management_api_operation" "res-219" {
  api_management_name = azurerm_api_management.res-1.name
  api_name            = "voycelink-call-center-api"
  description         = ""
  display_name        = "IntakeController_getQuestions"
  method              = "GET"
  operation_id        = "IntakeController_getQuestions"
  resource_group_name = azurerm_resource_group.res-0.name
  url_template        = "/intake/questions"
  request {
    description = ""
    header {
      default_value = ""
      description   = ""
      name          = "x-tenant-id"
      required      = true
      schema_id     = "6a1d92e4b949c321249f10c2"
      type          = ""
      type_name     = "IntakeQuestionsGetRequest"
      values        = []
    }
  }
  response {
    description = ""
    status_code = 200
  }
  depends_on = [
    azurerm_api_management_api.res-138,
  ]
}

resource "azurerm_api_management_api_operation" "res-221" {
  api_management_name = azurerm_api_management.res-1.name
  api_name            = "voycelink-call-center-api"
  description         = ""
  display_name        = "IntakeController_getQuestionsBySessionId"
  method              = "GET"
  operation_id        = "IntakeController_getQuestionsBySessionId"
  resource_group_name = azurerm_resource_group.res-0.name
  url_template        = "/intake/{intakeSessionId}/questions"
  request {
    description = ""
    header {
      default_value = ""
      description   = ""
      name          = "x-tenant-id"
      required      = true
      schema_id     = "6a1d92e4b949c321249f10c2"
      type          = ""
      type_name     = "Intake-intakeSessionId-QuestionsGetRequest-1"
      values        = []
    }
  }
  response {
    description = ""
    status_code = 200
  }
  template_parameter {
    default_value = ""
    description   = ""
    name          = "intakeSessionId"
    required      = true
    schema_id     = "6a1d92e4b949c321249f10c2"
    type          = "string"
    type_name     = "Intake-intakeSessionId-QuestionsGetRequest"
    values        = []
  }
  depends_on = [
    azurerm_api_management_api.res-138,
  ]
}

resource "azurerm_api_management_api_operation" "res-223" {
  api_management_name = azurerm_api_management.res-1.name
  api_name            = "voycelink-call-center-api"
  description         = ""
  display_name        = "IntakeController_startSession"
  method              = "POST"
  operation_id        = "IntakeController_startSession"
  resource_group_name = azurerm_resource_group.res-0.name
  url_template        = "/intake/session"
  request {
    description = ""
    header {
      default_value = ""
      description   = ""
      name          = "x-tenant-id"
      required      = true
      schema_id     = "6a1d92e4b949c321249f10c2"
      type          = ""
      type_name     = "IntakeSessionPostRequest"
      values        = []
    }
  }
  response {
    description = ""
    status_code = 201
  }
  depends_on = [
    azurerm_api_management_api.res-138,
  ]
}

resource "azurerm_api_management_api_operation" "res-225" {
  api_management_name = azurerm_api_management.res-1.name
  api_name            = "voycelink-call-center-api"
  description         = ""
  display_name        = "InvitationsController_handleInvitation"
  method              = "POST"
  operation_id        = "InvitationsController_handleInvitation"
  resource_group_name = azurerm_resource_group.res-0.name
  url_template        = "/invitations"
  request {
    description = ""
    header {
      default_value = ""
      description   = ""
      name          = "x-tenant-id"
      required      = true
      schema_id     = "6a1d92e4b949c321249f10c2"
      type          = ""
      type_name     = "InvitationsPostRequest"
      values        = []
    }
    representation {
      content_type = "application/json"
      schema_id    = "6a1d92e4b949c321249f10c2"
      type_name    = "CreateInvitationRequestDto"
      example {
        description = ""
        name        = "default"
        summary     = ""
        value = jsonencode({
          callId    = "string"
          channel   = "phone"
          recipient = "+1234567890"
        })
      }
    }
  }
  response {
    description = ""
    status_code = 201
  }
  depends_on = [
    azurerm_api_management_api.res-138,
  ]
}

resource "azurerm_api_management_api_operation" "res-227" {
  api_management_name = azurerm_api_management.res-1.name
  api_name            = "voycelink-call-center-api"
  description         = ""
  display_name        = "LanguageController_addLanguage"
  method              = "POST"
  operation_id        = "LanguageController_addLanguage"
  resource_group_name = azurerm_resource_group.res-0.name
  url_template        = "/languages"
  request {
    description = ""
    header {
      default_value = ""
      description   = ""
      name          = "x-tenant-id"
      required      = true
      schema_id     = "6a1d92e4b949c321249f10c2"
      type          = ""
      type_name     = "LanguagesPostRequest"
      values        = []
    }
    representation {
      content_type = "application/json"
      schema_id    = "6a1d92e4b949c321249f10c2"
      type_name    = "CreateLanguageRequestDto"
      example {
        description = ""
        name        = "default"
        summary     = ""
        value = jsonencode({
          isoCode = "en"
          name    = "English"
        })
      }
    }
  }
  response {
    description = ""
    status_code = 201
  }
  depends_on = [
    azurerm_api_management_api.res-138,
  ]
}

resource "azurerm_api_management_api_operation" "res-229" {
  api_management_name = azurerm_api_management.res-1.name
  api_name            = "voycelink-call-center-api"
  description         = ""
  display_name        = "LanguageController_deleteLanguage"
  method              = "DELETE"
  operation_id        = "LanguageController_deleteLanguage"
  resource_group_name = azurerm_resource_group.res-0.name
  url_template        = "/languages/{id}"
  request {
    description = ""
    header {
      default_value = ""
      description   = ""
      name          = "x-tenant-id"
      required      = true
      schema_id     = "6a1d92e4b949c321249f10c2"
      type          = ""
      type_name     = "Languages-id-DeleteRequest-1"
      values        = []
    }
  }
  response {
    description = ""
    status_code = 200
  }
  template_parameter {
    default_value = ""
    description   = ""
    name          = "id"
    required      = true
    schema_id     = "6a1d92e4b949c321249f10c2"
    type          = "number"
    type_name     = "Languages-id-DeleteRequest"
    values        = []
  }
  depends_on = [
    azurerm_api_management_api.res-138,
  ]
}

resource "azurerm_api_management_api_operation" "res-231" {
  api_management_name = azurerm_api_management.res-1.name
  api_name            = "voycelink-call-center-api"
  description         = ""
  display_name        = "LanguageController_getLanguages"
  method              = "GET"
  operation_id        = "LanguageController_getLanguages"
  resource_group_name = azurerm_resource_group.res-0.name
  url_template        = "/languages"
  request {
    description = ""
    header {
      default_value = ""
      description   = ""
      name          = "x-tenant-id"
      required      = true
      schema_id     = "6a1d92e4b949c321249f10c2"
      type          = ""
      type_name     = "LanguagesGetRequest"
      values        = []
    }
  }
  response {
    description = ""
    status_code = 200
  }
  depends_on = [
    azurerm_api_management_api.res-138,
  ]
}

resource "azurerm_api_management_api_operation" "res-233" {
  api_management_name = azurerm_api_management.res-1.name
  api_name            = "voycelink-call-center-api"
  description         = ""
  display_name        = "LanguageController_updateLanguage"
  method              = "PUT"
  operation_id        = "LanguageController_updateLanguage"
  resource_group_name = azurerm_resource_group.res-0.name
  url_template        = "/languages/{id}"
  request {
    description = ""
    header {
      default_value = ""
      description   = ""
      name          = "x-tenant-id"
      required      = true
      schema_id     = "6a1d92e4b949c321249f10c2"
      type          = ""
      type_name     = "Languages-id-PutRequest-1"
      values        = []
    }
    representation {
      content_type = "application/json"
      schema_id    = "6a1d92e4b949c321249f10c2"
      type_name    = "CreateLanguageRequestDto"
      example {
        description = ""
        name        = "default"
        summary     = ""
        value = jsonencode({
          isoCode = "en"
          name    = "English"
        })
      }
    }
  }
  response {
    description = ""
    status_code = 200
  }
  template_parameter {
    default_value = ""
    description   = ""
    name          = "id"
    required      = true
    schema_id     = "6a1d92e4b949c321249f10c2"
    type          = "number"
    type_name     = "Languages-id-PutRequest"
    values        = []
  }
  depends_on = [
    azurerm_api_management_api.res-138,
  ]
}

resource "azurerm_api_management_api_operation" "res-235" {
  api_management_name = azurerm_api_management.res-1.name
  api_name            = "voycelink-call-center-api"
  description         = ""
  display_name        = "MonitorController_main"
  method              = "GET"
  operation_id        = "MonitorController_main"
  resource_group_name = azurerm_resource_group.res-0.name
  url_template        = "/monitor"
  request {
    description = ""
    header {
      default_value = ""
      description   = ""
      name          = "x-tenant-id"
      required      = true
      schema_id     = "6a1d92e4b949c321249f10c2"
      type          = ""
      type_name     = "MonitorGetRequest-2"
      values        = []
    }
    query_parameter {
      default_value = "10"
      description   = "Number of items to return"
      name          = "take"
      required      = false
      schema_id     = "6a1d92e4b949c321249f10c2"
      type          = "number"
      type_name     = "MonitorGetRequest"
      values        = []
    }
    query_parameter {
      default_value = "0"
      description   = "Number of items to skip"
      name          = "skip"
      required      = false
      schema_id     = "6a1d92e4b949c321249f10c2"
      type          = "number"
      type_name     = "MonitorGetRequest-1"
      values        = []
    }
  }
  response {
    description = ""
    status_code = 200
  }
  depends_on = [
    azurerm_api_management_api.res-138,
  ]
}

resource "azurerm_api_management_api_operation" "res-237" {
  api_management_name = azurerm_api_management.res-1.name
  api_name            = "voycelink-call-center-api"
  description         = ""
  display_name        = "SpecialityController_addSpeciality"
  method              = "POST"
  operation_id        = "SpecialityController_addSpeciality"
  resource_group_name = azurerm_resource_group.res-0.name
  url_template        = "/specialities"
  request {
    description = ""
    header {
      default_value = ""
      description   = ""
      name          = "x-tenant-id"
      required      = true
      schema_id     = "6a1d92e4b949c321249f10c2"
      type          = ""
      type_name     = "SpecialitiesPostRequest"
      values        = []
    }
    representation {
      content_type = "application/json"
      schema_id    = "6a1d92e4b949c321249f10c2"
      type_name    = "CreateSpecialityRequestDto"
      example {
        description = ""
        name        = "default"
        summary     = ""
        value = jsonencode({
          description = "Specializes in heart-related conditions"
          name        = "Cardiology"
        })
      }
    }
  }
  response {
    description = ""
    status_code = 201
  }
  depends_on = [
    azurerm_api_management_api.res-138,
  ]
}

resource "azurerm_api_management_api_operation" "res-239" {
  api_management_name = azurerm_api_management.res-1.name
  api_name            = "voycelink-call-center-api"
  description         = ""
  display_name        = "SpecialityController_deleteSpeciality"
  method              = "DELETE"
  operation_id        = "SpecialityController_deleteSpeciality"
  resource_group_name = azurerm_resource_group.res-0.name
  url_template        = "/specialities/{id}"
  request {
    description = ""
    header {
      default_value = ""
      description   = ""
      name          = "x-tenant-id"
      required      = true
      schema_id     = "6a1d92e4b949c321249f10c2"
      type          = ""
      type_name     = "Specialities-id-DeleteRequest-1"
      values        = []
    }
  }
  response {
    description = ""
    status_code = 200
  }
  template_parameter {
    default_value = ""
    description   = ""
    name          = "id"
    required      = true
    schema_id     = "6a1d92e4b949c321249f10c2"
    type          = "number"
    type_name     = "Specialities-id-DeleteRequest"
    values        = []
  }
  depends_on = [
    azurerm_api_management_api.res-138,
  ]
}

resource "azurerm_api_management_api_operation" "res-241" {
  api_management_name = azurerm_api_management.res-1.name
  api_name            = "voycelink-call-center-api"
  description         = ""
  display_name        = "SpecialityController_getSpecialities"
  method              = "GET"
  operation_id        = "SpecialityController_getSpecialities"
  resource_group_name = azurerm_resource_group.res-0.name
  url_template        = "/specialities"
  request {
    description = ""
    header {
      default_value = ""
      description   = ""
      name          = "x-tenant-id"
      required      = true
      schema_id     = "6a1d92e4b949c321249f10c2"
      type          = ""
      type_name     = "SpecialitiesGetRequest"
      values        = []
    }
  }
  response {
    description = ""
    status_code = 200
  }
  depends_on = [
    azurerm_api_management_api.res-138,
  ]
}

resource "azurerm_api_management_api_operation" "res-243" {
  api_management_name = azurerm_api_management.res-1.name
  api_name            = "voycelink-call-center-api"
  description         = ""
  display_name        = "SpecialityController_updateSpeciality"
  method              = "PUT"
  operation_id        = "SpecialityController_updateSpeciality"
  resource_group_name = azurerm_resource_group.res-0.name
  url_template        = "/specialities/{id}"
  request {
    description = ""
    header {
      default_value = ""
      description   = ""
      name          = "x-tenant-id"
      required      = true
      schema_id     = "6a1d92e4b949c321249f10c2"
      type          = ""
      type_name     = "Specialities-id-PutRequest-1"
      values        = []
    }
    representation {
      content_type = "application/json"
      schema_id    = "6a1d92e4b949c321249f10c2"
      type_name    = "CreateSpecialityRequestDto"
      example {
        description = ""
        name        = "default"
        summary     = ""
        value = jsonencode({
          description = "Specializes in heart-related conditions"
          name        = "Cardiology"
        })
      }
    }
  }
  response {
    description = ""
    status_code = 200
  }
  template_parameter {
    default_value = ""
    description   = ""
    name          = "id"
    required      = true
    schema_id     = "6a1d92e4b949c321249f10c2"
    type          = "number"
    type_name     = "Specialities-id-PutRequest"
    values        = []
  }
  depends_on = [
    azurerm_api_management_api.res-138,
  ]
}

resource "azurerm_api_management_api_operation" "res-245" {
  api_management_name = azurerm_api_management.res-1.name
  api_name            = "voycelink-call-center-api"
  description         = ""
  display_name        = "TaskRouterController_handleTaskRouterEvents"
  method              = "POST"
  operation_id        = "TaskRouterController_handleTaskRouterEvents"
  resource_group_name = azurerm_resource_group.res-0.name
  url_template        = "/twilio/task-router/events"
  request {
    description = ""
    header {
      default_value = ""
      description   = ""
      name          = "x-tenant-id"
      required      = true
      schema_id     = "6a1d92e4b949c321249f10c2"
      type          = ""
      type_name     = "TwilioTask-routerEventsPostRequest"
      values        = []
    }
  }
  response {
    description = ""
    status_code = 201
  }
  depends_on = [
    azurerm_api_management_api.res-138,
  ]
}

resource "azurerm_api_management_api_operation" "res-247" {
  api_management_name = azurerm_api_management.res-1.name
  api_name            = "voycelink-call-center-api"
  description         = ""
  display_name        = "TwilioController_handleGetAccessToken"
  method              = "POST"
  operation_id        = "TwilioController_handleGetAccessToken"
  resource_group_name = azurerm_resource_group.res-0.name
  url_template        = "/twilio/token"
  request {
    description = ""
    header {
      default_value = ""
      description   = ""
      name          = "x-tenant-id"
      required      = true
      schema_id     = "6a1d92e4b949c321249f10c2"
      type          = ""
      type_name     = "TwilioTokenPostRequest"
      values        = []
    }
    representation {
      content_type = "application/json"
      schema_id    = "6a1d92e4b949c321249f10c2"
      type_name    = "GetAccessTokenDto"
      example {
        description = ""
        name        = "default"
        summary     = ""
        value = jsonencode({
          callId   = "string"
          channels = ["voice"]
          roomSid  = "string"
          ttl      = 0
        })
      }
    }
  }
  response {
    description = ""
    status_code = 201
  }
  depends_on = [
    azurerm_api_management_api.res-138,
  ]
}

resource "azurerm_api_management_api_operation" "res-249" {
  api_management_name = azurerm_api_management.res-1.name
  api_name            = "voycelink-call-center-api"
  description         = ""
  display_name        = "TwilioController_handleHangup"
  method              = "POST"
  operation_id        = "TwilioController_handleHangup"
  resource_group_name = azurerm_resource_group.res-0.name
  url_template        = "/twilio/hangup"
  request {
    description = ""
    header {
      default_value = ""
      description   = ""
      name          = "x-tenant-id"
      required      = true
      schema_id     = "6a1d92e4b949c321249f10c2"
      type          = ""
      type_name     = "TwilioHangupPostRequest"
      values        = []
    }
  }
  response {
    description = ""
    status_code = 201
  }
  depends_on = [
    azurerm_api_management_api.res-138,
  ]
}

resource "azurerm_api_management_api_operation" "res-251" {
  api_management_name = azurerm_api_management.res-1.name
  api_name            = "voycelink-call-center-api"
  description         = ""
  display_name        = "TwilioController_kickParticipant"
  method              = "POST"
  operation_id        = "TwilioController_kickParticipant"
  resource_group_name = azurerm_resource_group.res-0.name
  url_template        = "/twilio/video/kick"
  request {
    description = ""
    header {
      default_value = ""
      description   = ""
      name          = "x-tenant-id"
      required      = true
      schema_id     = "6a1d92e4b949c321249f10c2"
      type          = ""
      type_name     = "TwilioVideoKickPostRequest"
      values        = []
    }
  }
  response {
    description = ""
    status_code = 201
  }
  depends_on = [
    azurerm_api_management_api.res-138,
  ]
}

resource "azurerm_api_management_api_operation" "res-253" {
  api_management_name = azurerm_api_management.res-1.name
  api_name            = "voycelink-call-center-api"
  description         = ""
  display_name        = "TwilioVideoController_handleVideoEvents"
  method              = "POST"
  operation_id        = "TwilioVideoController_handleVideoEvents"
  resource_group_name = azurerm_resource_group.res-0.name
  url_template        = "/twilio/video/status-callback"
  request {
    description = ""
    header {
      default_value = ""
      description   = ""
      name          = "x-tenant-id"
      required      = true
      schema_id     = "6a1d92e4b949c321249f10c2"
      type          = ""
      type_name     = "TwilioVideoStatus-callbackPostRequest"
      values        = []
    }
  }
  response {
    description = ""
    status_code = 201
  }
  depends_on = [
    azurerm_api_management_api.res-138,
  ]
}

resource "azurerm_api_management_api_operation" "res-255" {
  api_management_name = azurerm_api_management.res-1.name
  api_name            = "voycelink-call-center-api"
  description         = ""
  display_name        = "TwilioVoiceController_handleQueueCall"
  method              = "POST"
  operation_id        = "TwilioVoiceController_handleQueueCall"
  resource_group_name = azurerm_resource_group.res-0.name
  url_template        = "/twilio/voice/queue-call?callId={callId}"
  request {
    description = ""
    header {
      default_value = ""
      description   = ""
      name          = "x-tenant-id"
      required      = true
      schema_id     = "6a1d92e4b949c321249f10c2"
      type          = ""
      type_name     = "TwilioVoiceQueue-callPostRequest-1"
      values        = []
    }
  }
  response {
    description = ""
    status_code = 201
  }
  template_parameter {
    default_value = ""
    description   = ""
    name          = "callId"
    required      = true
    schema_id     = "6a1d92e4b949c321249f10c2"
    type          = "string"
    type_name     = "TwilioVoiceQueue-callPostRequest"
    values        = []
  }
  depends_on = [
    azurerm_api_management_api.res-138,
  ]
}

resource "azurerm_api_management_api_operation" "res-257" {
  api_management_name = azurerm_api_management.res-1.name
  api_name            = "voycelink-call-center-api"
  description         = ""
  display_name        = "TwilioVoiceController_handleServiceLineSelection"
  method              = "POST"
  operation_id        = "TwilioVoiceController_handleServiceLineSelection"
  resource_group_name = azurerm_resource_group.res-0.name
  url_template        = "/twilio/voice/process-service-line?callId={callId}"
  request {
    description = ""
    header {
      default_value = ""
      description   = ""
      name          = "x-tenant-id"
      required      = true
      schema_id     = "6a1d92e4b949c321249f10c2"
      type          = ""
      type_name     = "TwilioVoiceProcess-service-linePostRequest-1"
      values        = []
    }
  }
  response {
    description = ""
    status_code = 201
  }
  template_parameter {
    default_value = ""
    description   = ""
    name          = "callId"
    required      = true
    schema_id     = "6a1d92e4b949c321249f10c2"
    type          = "string"
    type_name     = "TwilioVoiceProcess-service-linePostRequest"
    values        = []
  }
  depends_on = [
    azurerm_api_management_api.res-138,
  ]
}

resource "azurerm_api_management_api_operation" "res-259" {
  api_management_name = azurerm_api_management.res-1.name
  api_name            = "voycelink-call-center-api"
  description         = ""
  display_name        = "TwilioVoiceController_handleShadowing"
  method              = "POST"
  operation_id        = "TwilioVoiceController_handleShadowing"
  resource_group_name = azurerm_resource_group.res-0.name
  url_template        = "/twilio/voice/shadowing"
  request {
    description = ""
    header {
      default_value = ""
      description   = ""
      name          = "x-tenant-id"
      required      = true
      schema_id     = "6a1d92e4b949c321249f10c2"
      type          = ""
      type_name     = "TwilioVoiceShadowingPostRequest"
      values        = []
    }
  }
  response {
    description = ""
    status_code = 201
  }
  depends_on = [
    azurerm_api_management_api.res-138,
  ]
}

resource "azurerm_api_management_api_operation" "res-261" {
  api_management_name = azurerm_api_management.res-1.name
  api_name            = "voycelink-call-center-api"
  description         = ""
  display_name        = "TwilioVoiceController_handleShadowingCallback"
  method              = "POST"
  operation_id        = "TwilioVoiceController_handleShadowingCallback"
  resource_group_name = azurerm_resource_group.res-0.name
  url_template        = "/twilio/voice/shadowing/{sessionId}"
  request {
    description = ""
    header {
      default_value = ""
      description   = ""
      name          = "x-tenant-id"
      required      = true
      schema_id     = "6a1d92e4b949c321249f10c2"
      type          = ""
      type_name     = "TwilioVoiceShadowing-sessionId-PostRequest-1"
      values        = []
    }
  }
  response {
    description = ""
    status_code = 201
  }
  template_parameter {
    default_value = ""
    description   = ""
    name          = "sessionId"
    required      = true
    schema_id     = "6a1d92e4b949c321249f10c2"
    type          = "string"
    type_name     = "TwilioVoiceShadowing-sessionId-PostRequest"
    values        = []
  }
  depends_on = [
    azurerm_api_management_api.res-138,
  ]
}

resource "azurerm_api_management_api_operation" "res-263" {
  api_management_name = azurerm_api_management.res-1.name
  api_name            = "voycelink-call-center-api"
  description         = ""
  display_name        = "TwilioVoiceController_handleSourceLanguageSelection"
  method              = "POST"
  operation_id        = "TwilioVoiceController_handleSourceLanguageSelection"
  resource_group_name = azurerm_resource_group.res-0.name
  url_template        = "/twilio/voice/process-source-language?callId={callId}"
  request {
    description = ""
    header {
      default_value = ""
      description   = ""
      name          = "x-tenant-id"
      required      = true
      schema_id     = "6a1d92e4b949c321249f10c2"
      type          = ""
      type_name     = "TwilioVoiceProcess-source-languagePostRequest-1"
      values        = []
    }
  }
  response {
    description = ""
    status_code = 201
  }
  template_parameter {
    default_value = ""
    description   = ""
    name          = "callId"
    required      = true
    schema_id     = "6a1d92e4b949c321249f10c2"
    type          = "string"
    type_name     = "TwilioVoiceProcess-source-languagePostRequest"
    values        = []
  }
  depends_on = [
    azurerm_api_management_api.res-138,
  ]
}

resource "azurerm_api_management_api_operation" "res-265" {
  api_management_name = azurerm_api_management.res-1.name
  api_name            = "voycelink-call-center-api"
  description         = ""
  display_name        = "TwilioVoiceController_handleSpecialitySelection"
  method              = "POST"
  operation_id        = "TwilioVoiceController_handleSpecialitySelection"
  resource_group_name = azurerm_resource_group.res-0.name
  url_template        = "/twilio/voice/process-speciality?callId={callId}"
  request {
    description = ""
    header {
      default_value = ""
      description   = ""
      name          = "x-tenant-id"
      required      = true
      schema_id     = "6a1d92e4b949c321249f10c2"
      type          = ""
      type_name     = "TwilioVoiceProcess-specialityPostRequest-1"
      values        = []
    }
  }
  response {
    description = ""
    status_code = 201
  }
  template_parameter {
    default_value = ""
    description   = ""
    name          = "callId"
    required      = true
    schema_id     = "6a1d92e4b949c321249f10c2"
    type          = "string"
    type_name     = "TwilioVoiceProcess-specialityPostRequest"
    values        = []
  }
  depends_on = [
    azurerm_api_management_api.res-138,
  ]
}

resource "azurerm_api_management_api_operation" "res-267" {
  api_management_name = azurerm_api_management.res-1.name
  api_name            = "voycelink-call-center-api"
  description         = ""
  display_name        = "TwilioVoiceController_handleTargetLanguageSelection"
  method              = "POST"
  operation_id        = "TwilioVoiceController_handleTargetLanguageSelection"
  resource_group_name = azurerm_resource_group.res-0.name
  url_template        = "/twilio/voice/process-target-language?callId={callId}"
  request {
    description = ""
    header {
      default_value = ""
      description   = ""
      name          = "x-tenant-id"
      required      = true
      schema_id     = "6a1d92e4b949c321249f10c2"
      type          = ""
      type_name     = "TwilioVoiceProcess-target-languagePostRequest-1"
      values        = []
    }
  }
  response {
    description = ""
    status_code = 201
  }
  template_parameter {
    default_value = ""
    description   = ""
    name          = "callId"
    required      = true
    schema_id     = "6a1d92e4b949c321249f10c2"
    type          = "string"
    type_name     = "TwilioVoiceProcess-target-languagePostRequest"
    values        = []
  }
  depends_on = [
    azurerm_api_management_api.res-138,
  ]
}

resource "azurerm_api_management_api_operation" "res-269" {
  api_management_name = azurerm_api_management.res-1.name
  api_name            = "voycelink-call-center-api"
  description         = ""
  display_name        = "TwilioVoiceController_handleVoiceCalls"
  method              = "POST"
  operation_id        = "TwilioVoiceController_handleVoiceCalls"
  resource_group_name = azurerm_resource_group.res-0.name
  url_template        = "/twilio/voice"
  request {
    description = ""
    header {
      default_value = ""
      description   = ""
      name          = "x-tenant-id"
      required      = true
      schema_id     = "6a1d92e4b949c321249f10c2"
      type          = ""
      type_name     = "TwilioVoicePostRequest"
      values        = []
    }
  }
  response {
    description = ""
    status_code = 201
  }
  depends_on = [
    azurerm_api_management_api.res-138,
  ]
}

resource "azurerm_api_management_api_operation" "res-271" {
  api_management_name = azurerm_api_management.res-1.name
  api_name            = "voycelink-call-center-api"
  description         = ""
  display_name        = "TwilioVoiceController_handleVoiceEvents"
  method              = "POST"
  operation_id        = "TwilioVoiceController_handleVoiceEvents"
  resource_group_name = azurerm_resource_group.res-0.name
  url_template        = "/twilio/voice/events"
  request {
    description = ""
    header {
      default_value = ""
      description   = ""
      name          = "x-tenant-id"
      required      = true
      schema_id     = "6a1d92e4b949c321249f10c2"
      type          = ""
      type_name     = "TwilioVoiceEventsPostRequest"
      values        = []
    }
  }
  response {
    description = ""
    status_code = 201
  }
  depends_on = [
    azurerm_api_management_api.res-138,
  ]
}

resource "azurerm_api_management_api_operation" "res-273" {
  api_management_name = azurerm_api_management.res-1.name
  api_name            = "voycelink-call-center-api"
  description         = ""
  display_name        = "VideoController_handleVideoCall"
  method              = "POST"
  operation_id        = "VideoController_handleVideoCall"
  resource_group_name = azurerm_resource_group.res-0.name
  url_template        = "/calls/video"
  request {
    description = ""
    header {
      default_value = ""
      description   = ""
      name          = "x-tenant-id"
      required      = true
      schema_id     = "6a1d92e4b949c321249f10c2"
      type          = ""
      type_name     = "CallsVideoPostRequest"
      values        = []
    }
    representation {
      content_type = "application/json"
      schema_id    = "6a1d92e4b949c321249f10c2"
      type_name    = "CreateCallRequestDto"
      example {
        description = ""
        name        = "default"
        summary     = ""
        value = jsonencode({
          serviceLineId    = 0
          specialityId     = 0
          targetLanguageId = 0
        })
      }
    }
  }
  response {
    description = ""
    status_code = 201
  }
  depends_on = [
    azurerm_api_management_api.res-138,
  ]
}

resource "azurerm_api_management_api_operation" "res-277" {
  api_management_name = azurerm_api_management.res-1.name
  api_name            = "voycelink-crm-api"
  description         = "Delete account"
  display_name        = "Delete account"
  method              = "DELETE"
  operation_id        = "AccountController_delete"
  resource_group_name = azurerm_resource_group.res-0.name
  url_template        = "/Accounts/{account_id}"
  request {
    description = ""
    header {
      default_value = ""
      description   = ""
      name          = "x-tenant-id"
      required      = true
      schema_id     = "68e37b98fb4268067097257f"
      type          = ""
      type_name     = "Accounts-account_id-DeleteRequest-1"
      values        = []
    }
  }
  response {
    description = "Delete account"
    status_code = 201
  }
  template_parameter {
    default_value = ""
    description   = ""
    name          = "account_id"
    required      = true
    schema_id     = "68e37b98fb4268067097257f"
    type          = "string"
    type_name     = "Accounts-account_id-DeleteRequest"
    values        = []
  }
  depends_on = [
    azurerm_api_management_api.res-276,
  ]
}

resource "azurerm_api_management_api_operation" "res-279" {
  api_management_name = azurerm_api_management.res-1.name
  api_name            = "voycelink-crm-api"
  description         = "Get all accounts"
  display_name        = "Get all accounts"
  method              = "GET"
  operation_id        = "AccountController_get"
  resource_group_name = azurerm_resource_group.res-0.name
  url_template        = "/Accounts"
  request {
    description = ""
    header {
      default_value = ""
      description   = ""
      name          = "x-tenant-id"
      required      = true
      schema_id     = "68e37b98fb4268067097257f"
      type          = ""
      type_name     = "AccountsGetRequest"
      values        = []
    }
  }
  response {
    description = "Get all accounts"
    status_code = 201
  }
  depends_on = [
    azurerm_api_management_api.res-276,
  ]
}

resource "azurerm_api_management_api_operation" "res-281" {
  api_management_name = azurerm_api_management.res-1.name
  api_name            = "voycelink-crm-api"
  description         = "Get contacts by account id"
  display_name        = "Get contacts by account id"
  method              = "GET"
  operation_id        = "AccountController_getOne"
  resource_group_name = azurerm_resource_group.res-0.name
  url_template        = "/Accounts/{account_id}"
  request {
    description = ""
    header {
      default_value = ""
      description   = ""
      name          = "x-tenant-id"
      required      = true
      schema_id     = "68e37b98fb4268067097257f"
      type          = ""
      type_name     = "Accounts-account_id-GetRequest-1"
      values        = []
    }
  }
  response {
    description = "Get contacts by account id"
    status_code = 201
    representation {
      content_type = "application/json"
      schema_id    = "68e37b98fb4268067097257f"
      type_name    = "AccountResponseDto"
      example {
        description = ""
        name        = "default"
        summary     = ""
        value = jsonencode({
          accountManager = "emp3r6urhf0000hms8mi8o2eut"
          active         = true
          contacts = {
            email              = "john.doe@example.com"
            image              = "https://example.com/image.png"
            lastName           = "Doe"
            name               = "John"
            phone              = "+1234567890"
            position           = "Manager"
            referenceContactId = "string"
            userId             = "string"
          }
          customerId = "cus3r6urhf0000hms8mi8o2eut"
          id         = "acc3r6urhf0000hms8mi8o2eut"
          industries = ["ind3r6urhf0000hms8mi8o2eut"]
          name       = "Acme Corporation"
          specialty  = "Technology"
        })
      }
    }
  }
  template_parameter {
    default_value = ""
    description   = ""
    name          = "account_id"
    required      = true
    schema_id     = "68e37b98fb4268067097257f"
    type          = "string"
    type_name     = "Accounts-account_id-GetRequest"
    values        = []
  }
  depends_on = [
    azurerm_api_management_api.res-276,
  ]
}

resource "azurerm_api_management_api_operation" "res-283" {
  api_management_name = azurerm_api_management.res-1.name
  api_name            = "voycelink-crm-api"
  description         = "Update account"
  display_name        = "Update account"
  method              = "PATCH"
  operation_id        = "AccountController_update"
  resource_group_name = azurerm_resource_group.res-0.name
  url_template        = "/Accounts/{account_id}"
  request {
    description = ""
    header {
      default_value = ""
      description   = ""
      name          = "x-tenant-id"
      required      = true
      schema_id     = "68e37b98fb4268067097257f"
      type          = ""
      type_name     = "Accounts-account_id-PatchRequest-1"
      values        = []
    }
    representation {
      content_type = "application/json"
      schema_id    = "68e37b98fb4268067097257f"
      type_name    = "UpdateAccountDto"
      example {
        description = ""
        name        = "default"
        summary     = ""
        value = jsonencode({
          accountManager = ""
          industries     = ""
          name           = ""
          speciality     = ""
        })
      }
    }
  }
  response {
    description = "Update account"
    status_code = 201
  }
  template_parameter {
    default_value = ""
    description   = ""
    name          = "account_id"
    required      = true
    schema_id     = "68e37b98fb4268067097257f"
    type          = "string"
    type_name     = "Accounts-account_id-PatchRequest"
    values        = []
  }
  depends_on = [
    azurerm_api_management_api.res-276,
  ]
}

resource "azurerm_api_management_api_operation" "res-285" {
  api_management_name = azurerm_api_management.res-1.name
  api_name            = "voycelink-crm-api"
  description         = "Create a contact for an account"
  display_name        = "Create a contact for an account"
  method              = "POST"
  operation_id        = "ContactController_createAccountContact"
  resource_group_name = azurerm_resource_group.res-0.name
  url_template        = "/contacts/account/{account_id}"
  request {
    description = ""
    header {
      default_value = ""
      description   = ""
      name          = "x-tenant-id"
      required      = true
      schema_id     = "68e37b98fb4268067097257f"
      type          = ""
      type_name     = "ContactsAccount-account_id-PostRequest-1"
      values        = []
    }
    representation {
      content_type = "application/json"
      schema_id    = "68e37b98fb4268067097257f"
      type_name    = "CreateContactDto"
      example {
        description = ""
        name        = "default"
        summary     = ""
        value = jsonencode({
          email              = "john.doe@example.com"
          image              = "https://example.com/image.png"
          lastName           = "Doe"
          name               = "John"
          phone              = "+1234567890"
          position           = "Manager"
          referenceContactId = "string"
          userId             = "string"
        })
      }
    }
  }
  response {
    description = "Create a new contact for an account"
    status_code = 201
    representation {
      content_type = "application/json"
      schema_id    = "68e37b98fb4268067097257f"
      type_name    = "CreateContactDto"
      example {
        description = ""
        name        = "default"
        summary     = ""
        value = jsonencode({
          email              = "john.doe@example.com"
          image              = "https://example.com/image.png"
          lastName           = "Doe"
          name               = "John"
          phone              = "+1234567890"
          position           = "Manager"
          referenceContactId = "string"
          userId             = "string"
        })
      }
    }
  }
  template_parameter {
    default_value = ""
    description   = ""
    name          = "account_id"
    required      = true
    schema_id     = "68e37b98fb4268067097257f"
    type          = "string"
    type_name     = "ContactsAccount-account_id-PostRequest"
    values        = []
  }
  depends_on = [
    azurerm_api_management_api.res-276,
  ]
}

resource "azurerm_api_management_api_operation" "res-287" {
  api_management_name = azurerm_api_management.res-1.name
  api_name            = "voycelink-crm-api"
  description         = "Delete a contact"
  display_name        = "Delete a contact"
  method              = "DELETE"
  operation_id        = "ContactController_deleteContact"
  resource_group_name = azurerm_resource_group.res-0.name
  url_template        = "/contacts/{contact_id}"
  request {
    description = ""
    header {
      default_value = ""
      description   = ""
      name          = "x-tenant-id"
      required      = true
      schema_id     = "68e37b98fb4268067097257f"
      type          = ""
      type_name     = "Contacts-contact_id-DeleteRequest-1"
      values        = []
    }
  }
  response {
    description = "Delete a contact successfully"
    status_code = 204
  }
  template_parameter {
    default_value = ""
    description   = ""
    name          = "contact_id"
    required      = true
    schema_id     = "68e37b98fb4268067097257f"
    type          = "string"
    type_name     = "Contacts-contact_id-DeleteRequest"
    values        = []
  }
  depends_on = [
    azurerm_api_management_api.res-276,
  ]
}

resource "azurerm_api_management_api_operation" "res-289" {
  api_management_name = azurerm_api_management.res-1.name
  api_name            = "voycelink-crm-api"
  description         = "Update a contact"
  display_name        = "Update a contact"
  method              = "PUT"
  operation_id        = "ContactController_updateContact"
  resource_group_name = azurerm_resource_group.res-0.name
  url_template        = "/contacts/{contact_id}"
  request {
    description = ""
    header {
      default_value = ""
      description   = ""
      name          = "x-tenant-id"
      required      = true
      schema_id     = "68e37b98fb4268067097257f"
      type          = ""
      type_name     = "Contacts-contact_id-PutRequest-1"
      values        = []
    }
    representation {
      content_type = "application/json"
      schema_id    = "68e37b98fb4268067097257f"
      type_name    = "UpdateContactDto"
      example {
        description = ""
        name        = "default"
        summary     = ""
        value = jsonencode({
          email              = "john.doe@example.com"
          image              = "https://example.com/image.png"
          name               = "John"
          phone              = "+1234567890"
          position           = "Manager"
          referenceContactId = "123e4567-e89b-12d3-a456-426614174000"
          userId             = "123e4567-e89b-12d3-a456-426614174000"
        })
      }
    }
  }
  response {
    description = "Update an existing contact"
    status_code = 200
    representation {
      content_type = "application/json"
      schema_id    = "68e37b98fb4268067097257f"
      type_name    = "UpdateContactDto"
      example {
        description = ""
        name        = "default"
        summary     = ""
        value = jsonencode({
          email              = "john.doe@example.com"
          image              = "https://example.com/image.png"
          name               = "John"
          phone              = "+1234567890"
          position           = "Manager"
          referenceContactId = "123e4567-e89b-12d3-a456-426614174000"
          userId             = "123e4567-e89b-12d3-a456-426614174000"
        })
      }
    }
  }
  template_parameter {
    default_value = ""
    description   = ""
    name          = "contact_id"
    required      = true
    schema_id     = "68e37b98fb4268067097257f"
    type          = "string"
    type_name     = "Contacts-contact_id-PutRequest"
    values        = []
  }
  depends_on = [
    azurerm_api_management_api.res-276,
  ]
}

resource "azurerm_api_management_api_operation" "res-291" {
  api_management_name = azurerm_api_management.res-1.name
  api_name            = "voycelink-crm-api"
  description         = "Delete customer"
  display_name        = "Delete customer"
  method              = "DELETE"
  operation_id        = "CustomerController_DeActivate"
  resource_group_name = azurerm_resource_group.res-0.name
  url_template        = "/customers/{customerId}"
  request {
    description = ""
    header {
      default_value = ""
      description   = ""
      name          = "x-tenant-id"
      required      = true
      schema_id     = "68e37b98fb4268067097257f"
      type          = ""
      type_name     = "Customers-customerId-DeleteRequest-1"
      values        = []
    }
  }
  response {
    description = "Delete customer"
    status_code = 201
  }
  template_parameter {
    default_value = ""
    description   = ""
    name          = "customerId"
    required      = true
    schema_id     = "68e37b98fb4268067097257f"
    type          = "string"
    type_name     = "Customers-customerId-DeleteRequest"
    values        = []
  }
  depends_on = [
    azurerm_api_management_api.res-276,
  ]
}

resource "azurerm_api_management_api_operation" "res-293" {
  api_management_name = azurerm_api_management.res-1.name
  api_name            = "voycelink-crm-api"
  description         = "Crete account"
  display_name        = "Crete account"
  method              = "POST"
  operation_id        = "CustomerController_account"
  resource_group_name = azurerm_resource_group.res-0.name
  url_template        = "/customers/{customer_id}/accounts"
  request {
    description = ""
    header {
      default_value = ""
      description   = ""
      name          = "x-tenant-id"
      required      = true
      schema_id     = "68e37b98fb4268067097257f"
      type          = ""
      type_name     = "Customers-customer_id-AccountsPostRequest-1"
      values        = []
    }
    representation {
      content_type = "application/json"
      schema_id    = "68e37b98fb4268067097257f"
      type_name    = "CreateAccountDto"
      example {
        description = ""
        name        = "default"
        summary     = ""
        value = jsonencode({
          accountManager = "Mark Thompson"
          contactDetails = {
            email              = "john.doe@example.com"
            image              = "https://example.com/image.png"
            lastName           = "Doe"
            name               = "John"
            phone              = "+1234567890"
            position           = "Manager"
            referenceContactId = "string"
            userId             = "string"
          }
          industries = ["cm9vkwms80001azuszi0pvs8f"]
          name       = "John Doe"
          speciality = "Technology"
        })
      }
    }
  }
  response {
    description = "Create new Customer Account"
    status_code = 201
    representation {
      content_type = "application/json"
      schema_id    = "68e37b98fb4268067097257f"
      type_name    = "AccountDto"
      example {
        description = ""
        name        = "default"
        summary     = ""
        value       = jsonencode({})
      }
    }
  }
  template_parameter {
    default_value = ""
    description   = ""
    name          = "customer_id"
    required      = true
    schema_id     = "68e37b98fb4268067097257f"
    type          = "string"
    type_name     = "Customers-customer_id-AccountsPostRequest"
    values        = []
  }
  depends_on = [
    azurerm_api_management_api.res-276,
  ]
}

resource "azurerm_api_management_api_operation" "res-295" {
  api_management_name = azurerm_api_management.res-1.name
  api_name            = "voycelink-crm-api"
  description         = "Create customer"
  display_name        = "Create customer"
  method              = "POST"
  operation_id        = "CustomerController_create"
  resource_group_name = azurerm_resource_group.res-0.name
  url_template        = "/customers"
  request {
    description = ""
    header {
      default_value = ""
      description   = ""
      name          = "x-tenant-id"
      required      = true
      schema_id     = "68e37b98fb4268067097257f"
      type          = ""
      type_name     = "CustomersPostRequest"
      values        = []
    }
    representation {
      content_type = "application/json"
      schema_id    = "68e37b98fb4268067097257f"
      type_name    = "CreateCustomerRequestDto"
      example {
        description = ""
        name        = "default"
        summary     = ""
        value = jsonencode({
          address = "742 Evergreen Terrace"
          contactDetails = {
            email              = "john.doe@example.com"
            image              = "https://example.com/image.png"
            lastName           = "Doe"
            name               = "John"
            phone              = "+1234567890"
            position           = "Manager"
            referenceContactId = "string"
            userId             = "string"
          }
          country     = "USA"
          imageFileId = "dep3r6urhf0000hms8mi8o2eut"
          imageUrl    = "https://url.com/image.png"
          industries  = ["cm9vkwms80001azuszi0pvs8f"]
          name        = "Jhon"
          status      = "Active"
        })
      }
    }
  }
  response {
    description = "Create new customer"
    status_code = 201
  }
  depends_on = [
    azurerm_api_management_api.res-276,
  ]
}

resource "azurerm_api_management_api_operation" "res-297" {
  api_management_name = azurerm_api_management.res-1.name
  api_name            = "voycelink-crm-api"
  description         = "Get all accounts by Customer"
  display_name        = "Get all accounts by Customer"
  method              = "GET"
  operation_id        = "CustomerController_getByCustomer"
  resource_group_name = azurerm_resource_group.res-0.name
  url_template        = "/customers/{customerId}/accounts"
  request {
    description = ""
    header {
      default_value = ""
      description   = ""
      name          = "x-tenant-id"
      required      = true
      schema_id     = "68e37b98fb4268067097257f"
      type          = ""
      type_name     = "Customers-customerId-AccountsGetRequest-3"
      values        = []
    }
    query_parameter {
      default_value = ""
      description   = "Number of items to skip"
      name          = "skip"
      required      = false
      schema_id     = "68e37b98fb4268067097257f"
      type          = "number"
      type_name     = "Customers-customerId-AccountsGetRequest-1"
      values        = []
    }
    query_parameter {
      default_value = ""
      description   = "Number of items to take"
      name          = "limit"
      required      = false
      schema_id     = "68e37b98fb4268067097257f"
      type          = "number"
      type_name     = "Customers-customerId-AccountsGetRequest-2"
      values        = []
    }
  }
  response {
    description = "Get all accounts"
    status_code = 201
    representation {
      content_type = "application/json"
      schema_id    = "68e37b98fb4268067097257f"
      type_name    = "GetAccountsByCustomerResponseDto"
      example {
        description = ""
        name        = "default"
        summary     = ""
        value = jsonencode({
          data = [{
            accountManager = "emp3r6urhf0000hms8mi8o2eut"
            active         = true
            contacts = {
              email              = "john.doe@example.com"
              image              = "https://example.com/image.png"
              lastName           = "Doe"
              name               = "John"
              phone              = "+1234567890"
              position           = "Manager"
              referenceContactId = "string"
              userId             = "string"
            }
            customerId = "cus3r6urhf0000hms8mi8o2eut"
            id         = "acc3r6urhf0000hms8mi8o2eut"
            industries = ["ind3r6urhf0000hms8mi8o2eut"]
            name       = "Acme Corporation"
            specialty  = "Technology"
          }]
          message = "The request was successful"
          status  = 200
          success = true
        })
      }
    }
  }
  template_parameter {
    default_value = ""
    description   = "Id of the customer"
    name          = "customerId"
    required      = true
    schema_id     = "68e37b98fb4268067097257f"
    type          = "string"
    type_name     = "Customers-customerId-AccountsGetRequest"
    values        = []
  }
  depends_on = [
    azurerm_api_management_api.res-276,
  ]
}

resource "azurerm_api_management_api_operation" "res-299" {
  api_management_name = azurerm_api_management.res-1.name
  api_name            = "voycelink-crm-api"
  description         = "Get Customer by Id "
  display_name        = "Get Customer by Id "
  method              = "GET"
  operation_id        = "CustomerController_getCustomer"
  resource_group_name = azurerm_resource_group.res-0.name
  url_template        = "/customers/{customerId}"
  request {
    description = ""
    header {
      default_value = ""
      description   = ""
      name          = "x-tenant-id"
      required      = true
      schema_id     = "68e37b98fb4268067097257f"
      type          = ""
      type_name     = "Customers-customerId-GetRequest-1"
      values        = []
    }
  }
  response {
    description = "Get customer"
    status_code = 200
  }
  template_parameter {
    default_value = ""
    description   = "Id of the customer"
    name          = "customerId"
    required      = true
    schema_id     = "68e37b98fb4268067097257f"
    type          = "string"
    type_name     = "Customers-customerId-GetRequest"
    values        = []
  }
  depends_on = [
    azurerm_api_management_api.res-276,
  ]
}

resource "azurerm_api_management_api_operation" "res-301" {
  api_management_name = azurerm_api_management.res-1.name
  api_name            = "voycelink-crm-api"
  description         = "Get all customers"
  display_name        = "Get all customers"
  method              = "GET"
  operation_id        = "CustomerController_getCustomers"
  resource_group_name = azurerm_resource_group.res-0.name
  url_template        = "/customers"
  request {
    description = ""
    header {
      default_value = ""
      description   = ""
      name          = "x-tenant-id"
      required      = true
      schema_id     = "68e37b98fb4268067097257f"
      type          = ""
      type_name     = "CustomersGetRequest-4"
      values        = []
    }
    query_parameter {
      default_value = ""
      description   = "Filter customers by Country"
      name          = "country"
      required      = false
      schema_id     = "68e37b98fb4268067097257f"
      type          = "string"
      type_name     = "CustomersGetRequest"
      values        = []
    }
    query_parameter {
      default_value = ""
      description   = "Search customers by: Client Name, Contact and Account"
      name          = "search"
      required      = false
      schema_id     = "68e37b98fb4268067097257f"
      type          = "string"
      type_name     = "CustomersGetRequest-1"
      values        = []
    }
    query_parameter {
      default_value = ""
      description   = "Page number for pagination"
      name          = "page"
      required      = false
      schema_id     = "68e37b98fb4268067097257f"
      type          = "number"
      type_name     = "CustomersGetRequest-2"
      values        = []
    }
    query_parameter {
      default_value = ""
      description   = "Number of items per page"
      name          = "limit"
      required      = false
      schema_id     = "68e37b98fb4268067097257f"
      type          = "number"
      type_name     = "CustomersGetRequest-3"
      values        = []
    }
  }
  response {
    description = "Get all customers"
    status_code = 200
    representation {
      content_type = "application/json"
      schema_id    = "68e37b98fb4268067097257f"
      type_name    = "GetCustomersResponseDto"
      example {
        description = ""
        name        = "default"
        summary     = ""
        value = jsonencode({
          data = [{
            accounts = [{
              accountManager = "emp3r6urhf0000hms8mi8o2eut"
              active         = true
              contacts = {
                email              = "john.doe@example.com"
                image              = "https://example.com/image.png"
                lastName           = "Doe"
                name               = "John"
                phone              = "+1234567890"
                position           = "Manager"
                referenceContactId = "string"
                userId             = "string"
              }
              customerId = "cus3r6urhf0000hms8mi8o2eut"
              id         = "acc3r6urhf0000hms8mi8o2eut"
              industries = ["ind3r6urhf0000hms8mi8o2eut"]
              name       = "Acme Corporation"
              specialty  = "Technology"
            }]
            active  = true
            address = "742 Evergreen Terrace"
            contact = {
              email              = "john.doe@example.com"
              id                 = "123e4567-e89b-12d3-a456-426614174000"
              image              = "https://example.com/image.png"
              lastName           = "Doe"
              name               = "John"
              phone              = "+1234567890"
              position           = "Manager"
              referenceContactId = "123e4567-e89b-12d3-a456-426614174000"
              userId             = "123e4567-e89b-12d3-a456-426614174000"
            }
            country     = "USA"
            currency    = "USD"
            default     = "true"
            id          = "cus3r6urhf0000hms8mi8o2eut"
            imageFileId = "img3r6urhf0000hms8mi8o2eut"
            imageUrl    = "https://example.com/image.jpg"
            industries  = ["ind3r6urhf0000hms8mi8o2eut"]
            name        = "John Doe"
            payUnit     = "hour"
            status      = "Active"
          }]
          message = "The request was successful"
          status  = 200
          success = true
        })
      }
    }
  }
  depends_on = [
    azurerm_api_management_api.res-276,
  ]
}

resource "azurerm_api_management_api_operation" "res-303" {
  api_management_name = azurerm_api_management.res-1.name
  api_name            = "voycelink-crm-api"
  description         = "Update customer"
  display_name        = "Update customer"
  method              = "PATCH"
  operation_id        = "CustomerController_update"
  resource_group_name = azurerm_resource_group.res-0.name
  url_template        = "/customers/{customerId}"
  request {
    description = ""
    header {
      default_value = ""
      description   = ""
      name          = "x-tenant-id"
      required      = true
      schema_id     = "68e37b98fb4268067097257f"
      type          = ""
      type_name     = "Customers-customerId-PatchRequest-1"
      values        = []
    }
    representation {
      content_type = "application/json"
      schema_id    = "68e37b98fb4268067097257f"
      type_name    = "CustomerUpdateDto"
      example {
        description = ""
        name        = "default"
        summary     = ""
        value = jsonencode({
          address = "742 Evergreen Terrace"
          contactDetails = {
            email              = "john.doe@example.com"
            image              = "https://example.com/image.png"
            name               = "John"
            phone              = "+1234567890"
            position           = "Manager"
            referenceContactId = "123e4567-e89b-12d3-a456-426614174000"
            userId             = "123e4567-e89b-12d3-a456-426614174000"
          }
          country     = "USA"
          idIndustry  = "dep3r6urhf0000hms8mi8o2eut"
          imageFileId = "dep3r6urhf0000hms8mi8o2eut"
          imageUrl    = "https://url.com/image.png"
          industries  = ["string"]
          name        = "Jhon"
          status      = "Active"
        })
      }
    }
  }
  response {
    description = "Update customer"
    status_code = 200
  }
  template_parameter {
    default_value = ""
    description   = ""
    name          = "customerId"
    required      = true
    schema_id     = "68e37b98fb4268067097257f"
    type          = "string"
    type_name     = "Customers-customerId-PatchRequest"
    values        = []
  }
  depends_on = [
    azurerm_api_management_api.res-276,
  ]
}

resource "azurerm_api_management_api_operation" "res-305" {
  api_management_name = azurerm_api_management.res-1.name
  api_name            = "voycelink-crm-api"
  description         = ""
  display_name        = "DashboardController_getAccountsByIndustry"
  method              = "GET"
  operation_id        = "DashboardController_getAccountsByIndustry"
  resource_group_name = azurerm_resource_group.res-0.name
  url_template        = "/dashboard/accounts-by-industry"
  request {
    description = ""
    header {
      default_value = ""
      description   = ""
      name          = "x-tenant-id"
      required      = true
      schema_id     = "68e37b98fb4268067097257f"
      type          = ""
      type_name     = "DashboardAccounts-by-industryGetRequest"
      values        = []
    }
  }
  response {
    description = ""
    status_code = 200
  }
  depends_on = [
    azurerm_api_management_api.res-276,
  ]
}

resource "azurerm_api_management_api_operation" "res-307" {
  api_management_name = azurerm_api_management.res-1.name
  api_name            = "voycelink-crm-api"
  description         = ""
  display_name        = "DashboardController_getCustomersByIndustry"
  method              = "GET"
  operation_id        = "DashboardController_getCustomersByIndustry"
  resource_group_name = azurerm_resource_group.res-0.name
  url_template        = "/dashboard/customers-by-industry"
  request {
    description = ""
    header {
      default_value = ""
      description   = ""
      name          = "x-tenant-id"
      required      = true
      schema_id     = "68e37b98fb4268067097257f"
      type          = ""
      type_name     = "DashboardCustomers-by-industryGetRequest"
      values        = []
    }
  }
  response {
    description = ""
    status_code = 200
  }
  depends_on = [
    azurerm_api_management_api.res-276,
  ]
}

resource "azurerm_api_management_api_operation" "res-309" {
  api_management_name = azurerm_api_management.res-1.name
  api_name            = "voycelink-crm-api"
  description         = ""
  display_name        = "DashboardController_getDashboardStats"
  method              = "GET"
  operation_id        = "DashboardController_getDashboardStats"
  resource_group_name = azurerm_resource_group.res-0.name
  url_template        = "/dashboard/dashboard-stats?start_date={start_date}&end_date={end_date}"
  request {
    description = ""
    header {
      default_value = ""
      description   = ""
      name          = "x-tenant-id"
      required      = true
      schema_id     = "68e37b98fb4268067097257f"
      type          = ""
      type_name     = "DashboardDashboard-statsGetRequest-2"
      values        = []
    }
  }
  response {
    description = ""
    status_code = 200
  }
  template_parameter {
    default_value = ""
    description   = "The start date for the filter, must be a valid date."
    name          = "start_date"
    required      = true
    schema_id     = "68e37b98fb4268067097257f"
    type          = "string"
    type_name     = "DashboardDashboard-statsGetRequest"
    values        = []
  }
  template_parameter {
    default_value = ""
    description   = "The end date for the filter, must be a valid date."
    name          = "end_date"
    required      = true
    schema_id     = "68e37b98fb4268067097257f"
    type          = "string"
    type_name     = "DashboardDashboard-statsGetRequest-1"
    values        = []
  }
  depends_on = [
    azurerm_api_management_api.res-276,
  ]
}

resource "azurerm_api_management_api_operation" "res-311" {
  api_management_name = azurerm_api_management.res-1.name
  api_name            = "voycelink-crm-api"
  description         = ""
  display_name        = "DashboardController_getRequestClosedPercentage"
  method              = "GET"
  operation_id        = "DashboardController_getRequestClosedPercentage"
  resource_group_name = azurerm_resource_group.res-0.name
  url_template        = "/dashboard/request-closed-percentage?start_date={start_date}&end_date={end_date}"
  request {
    description = ""
    header {
      default_value = ""
      description   = ""
      name          = "x-tenant-id"
      required      = true
      schema_id     = "68e37b98fb4268067097257f"
      type          = ""
      type_name     = "DashboardRequest-closed-percentageGetRequest-2"
      values        = []
    }
  }
  response {
    description = ""
    status_code = 200
  }
  template_parameter {
    default_value = ""
    description   = "The start date for the filter, must be a valid date."
    name          = "start_date"
    required      = true
    schema_id     = "68e37b98fb4268067097257f"
    type          = "string"
    type_name     = "DashboardRequest-closed-percentageGetRequest"
    values        = []
  }
  template_parameter {
    default_value = ""
    description   = "The end date for the filter, must be a valid date."
    name          = "end_date"
    required      = true
    schema_id     = "68e37b98fb4268067097257f"
    type          = "string"
    type_name     = "DashboardRequest-closed-percentageGetRequest-1"
    values        = []
  }
  depends_on = [
    azurerm_api_management_api.res-276,
  ]
}

resource "azurerm_api_management_api_operation" "res-313" {
  api_management_name = azurerm_api_management.res-1.name
  api_name            = "voycelink-crm-api"
  description         = ""
  display_name        = "DashboardController_getRequestCountByUrgency"
  method              = "GET"
  operation_id        = "DashboardController_getRequestCountByUrgency"
  resource_group_name = azurerm_resource_group.res-0.name
  url_template        = "/dashboard/request-count-by-urgency?start_date={start_date}&end_date={end_date}"
  request {
    description = ""
    header {
      default_value = ""
      description   = ""
      name          = "x-tenant-id"
      required      = true
      schema_id     = "68e37b98fb4268067097257f"
      type          = ""
      type_name     = "DashboardRequest-count-by-urgencyGetRequest-2"
      values        = []
    }
  }
  response {
    description = ""
    status_code = 200
  }
  template_parameter {
    default_value = ""
    description   = "The start date for the filter, must be a valid date."
    name          = "start_date"
    required      = true
    schema_id     = "68e37b98fb4268067097257f"
    type          = "string"
    type_name     = "DashboardRequest-count-by-urgencyGetRequest"
    values        = []
  }
  template_parameter {
    default_value = ""
    description   = "The end date for the filter, must be a valid date."
    name          = "end_date"
    required      = true
    schema_id     = "68e37b98fb4268067097257f"
    type          = "string"
    type_name     = "DashboardRequest-count-by-urgencyGetRequest-1"
    values        = []
  }
  depends_on = [
    azurerm_api_management_api.res-276,
  ]
}

resource "azurerm_api_management_api_operation" "res-315" {
  api_management_name = azurerm_api_management.res-1.name
  api_name            = "voycelink-crm-api"
  description         = ""
  display_name        = "DashboardController_getRequestsCompletedVsOpenThisMonth"
  method              = "GET"
  operation_id        = "DashboardController_getRequestsCompletedVsOpenThisMonth"
  resource_group_name = azurerm_resource_group.res-0.name
  url_template        = "/dashboard/requests-completed-vs-open?start_date={start_date}&end_date={end_date}"
  request {
    description = ""
    header {
      default_value = ""
      description   = ""
      name          = "x-tenant-id"
      required      = true
      schema_id     = "68e37b98fb4268067097257f"
      type          = ""
      type_name     = "DashboardRequests-completed-vs-openGetRequest-2"
      values        = []
    }
  }
  response {
    description = ""
    status_code = 200
  }
  template_parameter {
    default_value = ""
    description   = "The start date for the filter, must be a valid date."
    name          = "start_date"
    required      = true
    schema_id     = "68e37b98fb4268067097257f"
    type          = "string"
    type_name     = "DashboardRequests-completed-vs-openGetRequest"
    values        = []
  }
  template_parameter {
    default_value = ""
    description   = "The end date for the filter, must be a valid date."
    name          = "end_date"
    required      = true
    schema_id     = "68e37b98fb4268067097257f"
    type          = "string"
    type_name     = "DashboardRequests-completed-vs-openGetRequest-1"
    values        = []
  }
  depends_on = [
    azurerm_api_management_api.res-276,
  ]
}

resource "azurerm_api_management_api_operation" "res-317" {
  api_management_name = azurerm_api_management.res-1.name
  api_name            = "voycelink-crm-api"
  description         = ""
  display_name        = "DashboardController_getTop5CustomersByActiveAccountsThisYear"
  method              = "GET"
  operation_id        = "DashboardController_getTop5CustomersByActiveAccountsThisYear"
  resource_group_name = azurerm_resource_group.res-0.name
  url_template        = "/dashboard/top-5-customers-by-active-accounts"
  request {
    description = ""
    header {
      default_value = ""
      description   = ""
      name          = "x-tenant-id"
      required      = true
      schema_id     = "68e37b98fb4268067097257f"
      type          = ""
      type_name     = "DashboardTop-5-customers-by-active-accountsGetRequest"
      values        = []
    }
  }
  response {
    description = ""
    status_code = 200
  }
  depends_on = [
    azurerm_api_management_api.res-276,
  ]
}

resource "azurerm_api_management_api_operation" "res-319" {
  api_management_name = azurerm_api_management.res-1.name
  api_name            = "voycelink-crm-api"
  description         = "Create industry"
  display_name        = "Create industry"
  method              = "POST"
  operation_id        = "IndustryController_create"
  resource_group_name = azurerm_resource_group.res-0.name
  url_template        = "/industry"
  request {
    description = ""
    header {
      default_value = ""
      description   = ""
      name          = "x-tenant-id"
      required      = true
      schema_id     = "68e37b98fb4268067097257f"
      type          = ""
      type_name     = "IndustryPostRequest"
      values        = []
    }
    representation {
      content_type = "application/json"
      schema_id    = "68e37b98fb4268067097257f"
      type_name    = "CreateIndustryRequestDto"
      example {
        description = ""
        name        = "default"
        summary     = ""
        value = jsonencode({
          name = "Jhon"
        })
      }
    }
  }
  response {
    description = "Create new industry"
    status_code = 201
  }
  depends_on = [
    azurerm_api_management_api.res-276,
  ]
}

resource "azurerm_api_management_api_operation" "res-321" {
  api_management_name = azurerm_api_management.res-1.name
  api_name            = "voycelink-crm-api"
  description         = "List industry"
  display_name        = "List industry"
  method              = "GET"
  operation_id        = "IndustryController_get"
  resource_group_name = azurerm_resource_group.res-0.name
  url_template        = "/industry"
  request {
    description = ""
    header {
      default_value = ""
      description   = ""
      name          = "x-tenant-id"
      required      = true
      schema_id     = "68e37b98fb4268067097257f"
      type          = ""
      type_name     = "IndustryGetRequest"
      values        = []
    }
  }
  response {
    description = "List industries"
    status_code = 201
  }
  depends_on = [
    azurerm_api_management_api.res-276,
  ]
}

resource "azurerm_api_management_api_operation" "res-323" {
  api_management_name = azurerm_api_management.res-1.name
  api_name            = "voycelink-crm-api"
  description         = "Create a note for an entity (Customer, Account, Request)"
  display_name        = "Create a note for an entity (Customer, Account, Request)"
  method              = "POST"
  operation_id        = "NotesController_createNote"
  resource_group_name = azurerm_resource_group.res-0.name
  url_template        = "/notes/{entity_type}/{entity_id}"
  request {
    description = ""
    header {
      default_value = ""
      description   = ""
      name          = "x-tenant-id"
      required      = true
      schema_id     = "68e37b98fb4268067097257f"
      type          = ""
      type_name     = "Notes-entity_type-entity_id-PostRequest-2"
      values        = []
    }
    representation {
      content_type = "application/json"
      schema_id    = "68e37b98fb4268067097257f"
      type_name    = "CreateNoteDto"
      example {
        description = ""
        name        = "default"
        summary     = ""
        value = jsonencode({
          fileAttachment = "string"
          text           = "string"
          userId         = "string"
        })
      }
    }
  }
  response {
    description = "Create a new note for an entity"
    status_code = 201
  }
  template_parameter {
    default_value = ""
    description   = "Entity Type"
    name          = "entity_type"
    required      = true
    schema_id     = "68e37b98fb4268067097257f"
    type          = "string"
    type_name     = "Notes-entity_type-entity_id-PostRequest"
    values        = ["ACCOUNT", "CANDIDATE", "CUSTOMER", "REQUEST"]
  }
  template_parameter {
    default_value = ""
    description   = "Id of the entity"
    name          = "entity_id"
    required      = true
    schema_id     = "68e37b98fb4268067097257f"
    type          = "string"
    type_name     = "Notes-entity_type-entity_id-PostRequest-1"
    values        = []
  }
  depends_on = [
    azurerm_api_management_api.res-276,
  ]
}

resource "azurerm_api_management_api_operation" "res-325" {
  api_management_name = azurerm_api_management.res-1.name
  api_name            = "voycelink-crm-api"
  description         = "Delete a note"
  display_name        = "Delete a note"
  method              = "DELETE"
  operation_id        = "NotesController_deleteNote"
  resource_group_name = azurerm_resource_group.res-0.name
  url_template        = "/notes/{note_id}"
  request {
    description = ""
    header {
      default_value = ""
      description   = ""
      name          = "x-tenant-id"
      required      = true
      schema_id     = "68e37b98fb4268067097257f"
      type          = ""
      type_name     = "Notes-note_id-DeleteRequest-1"
      values        = []
    }
  }
  response {
    description = "Note deleted successfully"
    status_code = 204
  }
  template_parameter {
    default_value = ""
    description   = ""
    name          = "note_id"
    required      = true
    schema_id     = "68e37b98fb4268067097257f"
    type          = "string"
    type_name     = "Notes-note_id-DeleteRequest"
    values        = []
  }
  depends_on = [
    azurerm_api_management_api.res-276,
  ]
}

resource "azurerm_api_management_api_operation" "res-327" {
  api_management_name = azurerm_api_management.res-1.name
  api_name            = "voycelink-crm-api"
  description         = "Get all notes for an entity (Customer, Account, Request)"
  display_name        = "Get all notes for an entity (Customer, Account, Request)"
  method              = "GET"
  operation_id        = "NotesController_getNotes"
  resource_group_name = azurerm_resource_group.res-0.name
  url_template        = "/notes/{entity_type}/{entity_id}"
  request {
    description = ""
    header {
      default_value = ""
      description   = ""
      name          = "x-tenant-id"
      required      = true
      schema_id     = "68e37b98fb4268067097257f"
      type          = ""
      type_name     = "Notes-entity_type-entity_id-GetRequest-4"
      values        = []
    }
    query_parameter {
      default_value = ""
      description   = ""
      name          = "page"
      required      = false
      schema_id     = "68e37b98fb4268067097257f"
      type          = "number"
      type_name     = "Notes-entity_type-entity_id-GetRequest-2"
      values        = []
    }
    query_parameter {
      default_value = ""
      description   = ""
      name          = "limit"
      required      = false
      schema_id     = "68e37b98fb4268067097257f"
      type          = "number"
      type_name     = "Notes-entity_type-entity_id-GetRequest-3"
      values        = []
    }
  }
  response {
    description = "Returns all notes associated with the specified entity"
    status_code = 200
    representation {
      content_type = "application/json"
      schema_id    = "68e37b98fb4268067097257f"
      type_name    = "PaginatedNoteResponseDto"
      example {
        description = ""
        name        = "default"
        summary     = ""
        value = jsonencode({
          notes = [{
            createdAt = "string"
            id        = "string"
            text      = "string"
            updatedAt = "string"
            userId    = "string"
          }]
        })
      }
    }
  }
  template_parameter {
    default_value = ""
    description   = "Entity Type"
    name          = "entity_type"
    required      = true
    schema_id     = "68e37b98fb4268067097257f"
    type          = "string"
    type_name     = "Notes-entity_type-entity_id-GetRequest"
    values        = ["ACCOUNT", "CANDIDATE", "CUSTOMER", "REQUEST"]
  }
  template_parameter {
    default_value = ""
    description   = "Id of the entity"
    name          = "entity_id"
    required      = true
    schema_id     = "68e37b98fb4268067097257f"
    type          = "string"
    type_name     = "Notes-entity_type-entity_id-GetRequest-1"
    values        = []
  }
  depends_on = [
    azurerm_api_management_api.res-276,
  ]
}

resource "azurerm_api_management_api_operation" "res-329" {
  api_management_name = azurerm_api_management.res-1.name
  api_name            = "voycelink-crm-api"
  description         = "Update a note"
  display_name        = "Update a note"
  method              = "PUT"
  operation_id        = "NotesController_updateNote"
  resource_group_name = azurerm_resource_group.res-0.name
  url_template        = "/notes/{note_id}"
  request {
    description = ""
    header {
      default_value = ""
      description   = ""
      name          = "x-tenant-id"
      required      = true
      schema_id     = "68e37b98fb4268067097257f"
      type          = ""
      type_name     = "Notes-note_id-PutRequest-1"
      values        = []
    }
    representation {
      content_type = "application/json"
      schema_id    = "68e37b98fb4268067097257f"
      type_name    = "UpdateNoteDto"
      example {
        description = ""
        name        = "default"
        summary     = ""
        value = jsonencode({
          fileAttachment = "string"
          text           = "string"
        })
      }
    }
  }
  response {
    description = "Returns the updated note"
    status_code = 200
  }
  template_parameter {
    default_value = ""
    description   = ""
    name          = "note_id"
    required      = true
    schema_id     = "68e37b98fb4268067097257f"
    type          = "string"
    type_name     = "Notes-note_id-PutRequest"
    values        = []
  }
  depends_on = [
    azurerm_api_management_api.res-276,
  ]
}

resource "azurerm_api_management_api_operation" "res-331" {
  api_management_name = azurerm_api_management.res-1.name
  api_name            = "voycelink-crm-api"
  description         = "Create a new request"
  display_name        = "Create a new request"
  method              = "POST"
  operation_id        = "RequestController_createRequest"
  resource_group_name = azurerm_resource_group.res-0.name
  url_template        = "/requests"
  request {
    description = ""
    header {
      default_value = ""
      description   = ""
      name          = "x-tenant-id"
      required      = true
      schema_id     = "68e37b98fb4268067097257f"
      type          = ""
      type_name     = "RequestsPostRequest"
      values        = []
    }
    representation {
      content_type = "application/json"
      schema_id    = "68e37b98fb4268067097257f"
      type_name    = "CreateRequestDto"
      example {
        description = ""
        name        = "default"
        summary     = ""
        value = jsonencode({
          accountId   = "cma1ehrgn00099kp616e2cqzu"
          description = "The production server is not responding."
          inProgress  = false
          team        = "DevOps Team"
          title       = "Fix server issue"
          urgency     = "HIGH"
        })
      }
    }
  }
  response {
    description = "Returns the created request"
    status_code = 201
    representation {
      content_type = "application/json"
      schema_id    = "68e37b98fb4268067097257f"
      type_name    = "CreateRequestDto"
      example {
        description = ""
        name        = "default"
        summary     = ""
        value = jsonencode({
          accountId   = "cma1ehrgn00099kp616e2cqzu"
          description = "The production server is not responding."
          inProgress  = false
          team        = "DevOps Team"
          title       = "Fix server issue"
          urgency     = "HIGH"
        })
      }
    }
  }
  depends_on = [
    azurerm_api_management_api.res-276,
  ]
}

resource "azurerm_api_management_api_operation" "res-333" {
  api_management_name = azurerm_api_management.res-1.name
  api_name            = "voycelink-crm-api"
  description         = "Delete a request"
  display_name        = "Delete a request"
  method              = "DELETE"
  operation_id        = "RequestController_deleteRequest"
  resource_group_name = azurerm_resource_group.res-0.name
  url_template        = "/requests/{id}"
  request {
    description = ""
    header {
      default_value = ""
      description   = ""
      name          = "x-tenant-id"
      required      = true
      schema_id     = "68e37b98fb4268067097257f"
      type          = ""
      type_name     = "Requests-id-DeleteRequest-1"
      values        = []
    }
  }
  response {
    description = "Request deleted successfully"
    status_code = 204
  }
  response {
    description = "Request not found"
    status_code = 404
  }
  template_parameter {
    default_value = ""
    description   = ""
    name          = "id"
    required      = true
    schema_id     = "68e37b98fb4268067097257f"
    type          = "string"
    type_name     = "Requests-id-DeleteRequest"
    values        = []
  }
  depends_on = [
    azurerm_api_management_api.res-276,
  ]
}

resource "azurerm_api_management_api_operation" "res-335" {
  api_management_name = azurerm_api_management.res-1.name
  api_name            = "voycelink-crm-api"
  description         = "Get all requests "
  display_name        = "Get all requests "
  method              = "GET"
  operation_id        = "RequestController_getAllRequests"
  resource_group_name = azurerm_resource_group.res-0.name
  url_template        = "/requests"
  request {
    description = ""
    header {
      default_value = ""
      description   = ""
      name          = "x-tenant-id"
      required      = true
      schema_id     = "68e37b98fb4268067097257f"
      type          = ""
      type_name     = "RequestsGetRequest-7"
      values        = []
    }
    query_parameter {
      default_value = ""
      description   = ""
      name          = "take"
      required      = false
      schema_id     = "68e37b98fb4268067097257f"
      type          = "number"
      type_name     = "RequestsGetRequest"
      values        = []
    }
    query_parameter {
      default_value = ""
      description   = ""
      name          = "skip"
      required      = false
      schema_id     = "68e37b98fb4268067097257f"
      type          = "number"
      type_name     = "RequestsGetRequest-1"
      values        = []
    }
    query_parameter {
      default_value = ""
      description   = ""
      name          = "status"
      required      = false
      schema_id     = "68e37b98fb4268067097257f"
      type          = "string"
      type_name     = "RequestsGetRequest-2"
      values        = ["CLOSED", "NEW", "REOPEN", "UPDATED"]
    }
    query_parameter {
      default_value = ""
      description   = "Search by account or customer property from Incident entity"
      name          = "search"
      required      = false
      schema_id     = "68e37b98fb4268067097257f"
      type          = "string"
      type_name     = "RequestsGetRequest-3"
      values        = []
    }
    query_parameter {
      default_value = ""
      description   = ""
      name          = "accountId"
      required      = false
      schema_id     = "68e37b98fb4268067097257f"
      type          = "string"
      type_name     = "RequestsGetRequest-4"
      values        = []
    }
    query_parameter {
      default_value = ""
      description   = ""
      name          = "customerId"
      required      = false
      schema_id     = "68e37b98fb4268067097257f"
      type          = "string"
      type_name     = "RequestsGetRequest-5"
      values        = []
    }
    query_parameter {
      default_value = ""
      description   = ""
      name          = "inProgress"
      required      = false
      schema_id     = "68e37b98fb4268067097257f"
      type          = "boolean"
      type_name     = "RequestsGetRequest-6"
      values        = []
    }
  }
  response {
    description = "Returns a list of requests"
    status_code = 200
    representation {
      content_type = "application/json"
      schema_id    = "68e37b98fb4268067097257f"
      type_name    = "PaginatedRequestResponseDto"
      example {
        description = ""
        name        = "default"
        summary     = ""
        value = jsonencode({
          data = [{
            accountId     = "cs77aydghdas7sda"
            accountName   = "Account 2"
            companyName   = "test"
            createdAt     = "2021-01-01"
            createdBy     = "cm9dxdhuo001rc3urzkiqdlxd"
            createdByName = "Luis Bastidas"
            description   = "please change ss"
            id            = "cm9vrxmvl000hazusrwyf6skq"
            inProgress    = false
            status        = "Pending"
            team          = "Call Center / External"
            title         = "change ss"
            updatedAt     = "2021-01-01"
            user = {
              displayName = "Luis Bastidas"
              email       = "luis.bastidas@gmail.com"
              id          = "cm9dxdhuo001rc3urzkiqdlxd"
            }
          }]
        })
      }
    }
  }
  depends_on = [
    azurerm_api_management_api.res-276,
  ]
}

resource "azurerm_api_management_api_operation" "res-337" {
  api_management_name = azurerm_api_management.res-1.name
  api_name            = "voycelink-crm-api"
  description         = "Get one request by id"
  display_name        = "Get one request by id"
  method              = "GET"
  operation_id        = "RequestController_getById"
  resource_group_name = azurerm_resource_group.res-0.name
  url_template        = "/requests/{id}"
  request {
    description = ""
    header {
      default_value = ""
      description   = ""
      name          = "x-tenant-id"
      required      = true
      schema_id     = "68e37b98fb4268067097257f"
      type          = ""
      type_name     = "Requests-id-GetRequest-1"
      values        = []
    }
  }
  response {
    description = "Returns a request by id"
    status_code = 200
    representation {
      content_type = "application/json"
      schema_id    = "68e37b98fb4268067097257f"
      type_name    = "RequestResponseDto"
      example {
        description = ""
        name        = "default"
        summary     = ""
        value = jsonencode({
          accountId     = "cs77aydghdas7sda"
          accountName   = "Account 2"
          companyName   = "test"
          createdAt     = "2021-01-01"
          createdBy     = "cm9dxdhuo001rc3urzkiqdlxd"
          createdByName = "Luis Bastidas"
          description   = "please change ss"
          id            = "cm9vrxmvl000hazusrwyf6skq"
          inProgress    = false
          status        = "Pending"
          team          = "Call Center / External"
          title         = "change ss"
          updatedAt     = "2021-01-01"
          user = {
            displayName = "Luis Bastidas"
            email       = "luis.bastidas@gmail.com"
            id          = "cm9dxdhuo001rc3urzkiqdlxd"
          }
        })
      }
    }
  }
  template_parameter {
    default_value = ""
    description   = ""
    name          = "id"
    required      = true
    schema_id     = "68e37b98fb4268067097257f"
    type          = "string"
    type_name     = "Requests-id-GetRequest"
    values        = []
  }
  depends_on = [
    azurerm_api_management_api.res-276,
  ]
}

resource "azurerm_api_management_api_operation" "res-339" {
  api_management_name = azurerm_api_management.res-1.name
  api_name            = "voycelink-crm-api"
  description         = "Get dashboard "
  display_name        = "Get dashboard "
  method              = "GET"
  operation_id        = "RequestController_getDashboard"
  resource_group_name = azurerm_resource_group.res-0.name
  url_template        = "/requests/dashboard"
  request {
    description = ""
    header {
      default_value = ""
      description   = ""
      name          = "x-tenant-id"
      required      = true
      schema_id     = "68e37b98fb4268067097257f"
      type          = ""
      type_name     = "RequestsDashboardGetRequest"
      values        = []
    }
  }
  response {
    description = "Returns the dashboard"
    status_code = 200
    representation {
      content_type = "application/json"
      schema_id    = "68e37b98fb4268067097257f"
      type_name    = "PaginatedDto"
      example {
        description = ""
        name        = "default"
        summary     = ""
        value       = jsonencode({})
      }
    }
  }
  depends_on = [
    azurerm_api_management_api.res-276,
  ]
}

resource "azurerm_api_management_api_operation" "res-341" {
  api_management_name = azurerm_api_management.res-1.name
  api_name            = "voycelink-crm-api"
  description         = "Complete a request"
  display_name        = "Complete a request"
  method              = "PUT"
  operation_id        = "RequestController_markAsCompleted"
  resource_group_name = azurerm_resource_group.res-0.name
  url_template        = "/requests/{id}/complete"
  request {
    description = ""
    header {
      default_value = ""
      description   = ""
      name          = "x-tenant-id"
      required      = true
      schema_id     = "68e37b98fb4268067097257f"
      type          = ""
      type_name     = "Requests-id-CompletePutRequest-1"
      values        = []
    }
  }
  response {
    description = "Request completed successfully"
    status_code = 204
  }
  response {
    description = "Request not found"
    status_code = 404
  }
  template_parameter {
    default_value = ""
    description   = ""
    name          = "id"
    required      = true
    schema_id     = "68e37b98fb4268067097257f"
    type          = "string"
    type_name     = "Requests-id-CompletePutRequest"
    values        = []
  }
  depends_on = [
    azurerm_api_management_api.res-276,
  ]
}

resource "azurerm_api_management_api_operation" "res-343" {
  api_management_name = azurerm_api_management.res-1.name
  api_name            = "voycelink-crm-api"
  description         = "Reopen a request"
  display_name        = "Reopen a request"
  method              = "PUT"
  operation_id        = "RequestController_reopenRequest"
  resource_group_name = azurerm_resource_group.res-0.name
  url_template        = "/requests/{id}/reopen"
  request {
    description = ""
    header {
      default_value = ""
      description   = ""
      name          = "x-tenant-id"
      required      = true
      schema_id     = "68e37b98fb4268067097257f"
      type          = ""
      type_name     = "Requests-id-ReopenPutRequest-1"
      values        = []
    }
  }
  response {
    description = "Request reopened successfully"
    status_code = 204
  }
  response {
    description = "Request not found"
    status_code = 404
  }
  template_parameter {
    default_value = ""
    description   = ""
    name          = "id"
    required      = true
    schema_id     = "68e37b98fb4268067097257f"
    type          = "string"
    type_name     = "Requests-id-ReopenPutRequest"
    values        = []
  }
  depends_on = [
    azurerm_api_management_api.res-276,
  ]
}

resource "azurerm_api_management_api_operation" "res-345" {
  api_management_name = azurerm_api_management.res-1.name
  api_name            = "voycelink-crm-api"
  description         = "Update a request"
  display_name        = "Update a request"
  method              = "PUT"
  operation_id        = "RequestController_updateRequest"
  resource_group_name = azurerm_resource_group.res-0.name
  url_template        = "/requests/{id}"
  request {
    description = ""
    header {
      default_value = ""
      description   = ""
      name          = "x-tenant-id"
      required      = true
      schema_id     = "68e37b98fb4268067097257f"
      type          = ""
      type_name     = "Requests-id-PutRequest-1"
      values        = []
    }
    representation {
      content_type = "application/json"
      schema_id    = "68e37b98fb4268067097257f"
      type_name    = "UpdateRequestDto"
      example {
        description = ""
        name        = "default"
        summary     = ""
        value = jsonencode({
          description = "Config files need to be updated."
          inProgress  = true
          status      = "REOPEN"
          team        = "Backend Team"
          title       = "Update server config"
          urgency     = "NORMAL"
        })
      }
    }
  }
  response {
    description = "Returns the updated request"
    status_code = 200
    representation {
      content_type = "application/json"
      schema_id    = "68e37b98fb4268067097257f"
      type_name    = "UpdateRequestResponseDto"
      example {
        description = ""
        name        = "default"
        summary     = ""
        value       = jsonencode({})
      }
    }
  }
  response {
    description = "Request not found"
    status_code = 404
  }
  template_parameter {
    default_value = ""
    description   = ""
    name          = "id"
    required      = true
    schema_id     = "68e37b98fb4268067097257f"
    type          = "string"
    type_name     = "Requests-id-PutRequest"
    values        = []
  }
  depends_on = [
    azurerm_api_management_api.res-276,
  ]
}

resource "azurerm_api_management_api_operation" "res-349" {
  api_management_name = azurerm_api_management.res-1.name
  api_name            = "voycelink-human-resources-api"
  description         = ""
  display_name        = "AttendanceController_getAttendance"
  method              = "GET"
  operation_id        = "AttendanceController_getAttendance"
  resource_group_name = azurerm_resource_group.res-0.name
  url_template        = "/attendance"
  request {
    description = ""
    header {
      default_value = ""
      description   = ""
      name          = "x-tenant-id"
      required      = true
      schema_id     = "6a1d9312b949c321249f10d2"
      type          = ""
      type_name     = "AttendanceGetRequest-7"
      values        = []
    }
    query_parameter {
      default_value = ""
      description   = "Search query for filtering records"
      name          = "search"
      required      = false
      schema_id     = "6a1d9312b949c321249f10d2"
      type          = "string"
      type_name     = "AttendanceGetRequest"
      values        = []
    }
    query_parameter {
      default_value = "10"
      description   = "take"
      name          = "take"
      required      = false
      schema_id     = "6a1d9312b949c321249f10d2"
      type          = "number"
      type_name     = "AttendanceGetRequest-1"
      values        = []
    }
    query_parameter {
      default_value = "0"
      description   = "skip"
      name          = "skip"
      required      = false
      schema_id     = "6a1d9312b949c321249f10d2"
      type          = "number"
      type_name     = "AttendanceGetRequest-2"
      values        = []
    }
    query_parameter {
      default_value = ""
      description   = "Filter by whether employee has an agent relation"
      name          = "hasAgent"
      required      = false
      schema_id     = "6a1d9312b949c321249f10d2"
      type          = "boolean"
      type_name     = "AttendanceGetRequest-3"
      values        = []
    }
    query_parameter {
      default_value = ""
      description   = "Status filter for attendance records"
      name          = "status"
      required      = false
      schema_id     = "6a1d9312b949c321249f10d2"
      type          = "string"
      type_name     = "AttendanceGetRequest-4"
      values        = []
    }
    query_parameter {
      default_value = ""
      description   = "Date filter for attendance records"
      name          = "date"
      required      = false
      schema_id     = "6a1d9312b949c321249f10d2"
      type          = "string"
      type_name     = "AttendanceGetRequest-5"
      values        = []
    }
    query_parameter {
      default_value = ""
      description   = "Employee ID to filter attendance records"
      name          = "employeeId"
      required      = false
      schema_id     = "6a1d9312b949c321249f10d2"
      type          = "string"
      type_name     = "AttendanceGetRequest-6"
      values        = []
    }
  }
  response {
    description = ""
    status_code = 200
  }
  depends_on = [
    azurerm_api_management_api.res-348,
  ]
}

resource "azurerm_api_management_api_operation" "res-351" {
  api_management_name = azurerm_api_management.res-1.name
  api_name            = "voycelink-human-resources-api"
  description         = "Get my attendance records"
  display_name        = "Get my attendance records"
  method              = "GET"
  operation_id        = "AttendanceController_getMyAttendance"
  resource_group_name = azurerm_resource_group.res-0.name
  url_template        = "/attendance/me"
  request {
    description = ""
    header {
      default_value = ""
      description   = ""
      name          = "x-tenant-id"
      required      = true
      schema_id     = "6a1d9312b949c321249f10d2"
      type          = ""
      type_name     = "AttendanceMeGetRequest-7"
      values        = []
    }
    query_parameter {
      default_value = ""
      description   = "Search query for filtering records"
      name          = "search"
      required      = false
      schema_id     = "6a1d9312b949c321249f10d2"
      type          = "string"
      type_name     = "AttendanceMeGetRequest"
      values        = []
    }
    query_parameter {
      default_value = "10"
      description   = "take"
      name          = "take"
      required      = false
      schema_id     = "6a1d9312b949c321249f10d2"
      type          = "number"
      type_name     = "AttendanceMeGetRequest-1"
      values        = []
    }
    query_parameter {
      default_value = "0"
      description   = "skip"
      name          = "skip"
      required      = false
      schema_id     = "6a1d9312b949c321249f10d2"
      type          = "number"
      type_name     = "AttendanceMeGetRequest-2"
      values        = []
    }
    query_parameter {
      default_value = ""
      description   = "Filter by whether employee has an agent relation"
      name          = "hasAgent"
      required      = false
      schema_id     = "6a1d9312b949c321249f10d2"
      type          = "boolean"
      type_name     = "AttendanceMeGetRequest-3"
      values        = []
    }
    query_parameter {
      default_value = ""
      description   = "Status filter for attendance records"
      name          = "status"
      required      = false
      schema_id     = "6a1d9312b949c321249f10d2"
      type          = "string"
      type_name     = "AttendanceMeGetRequest-4"
      values        = []
    }
    query_parameter {
      default_value = ""
      description   = "Date filter for attendance records"
      name          = "date"
      required      = false
      schema_id     = "6a1d9312b949c321249f10d2"
      type          = "string"
      type_name     = "AttendanceMeGetRequest-5"
      values        = []
    }
    query_parameter {
      default_value = ""
      description   = "Employee ID to filter attendance records"
      name          = "employeeId"
      required      = false
      schema_id     = "6a1d9312b949c321249f10d2"
      type          = "string"
      type_name     = "AttendanceMeGetRequest-6"
      values        = []
    }
  }
  response {
    description = "Successfully retrieved attendance records"
    status_code = 200
    representation {
      content_type = "application/json"
      schema_id    = "6a1d9312b949c321249f10d2"
      type_name    = "PaginatedDto"
      example {
        description = ""
        name        = "default"
        summary     = ""
        value       = jsonencode({})
      }
    }
  }
  depends_on = [
    azurerm_api_management_api.res-348,
  ]
}

resource "azurerm_api_management_api_operation" "res-353" {
  api_management_name = azurerm_api_management.res-1.name
  api_name            = "voycelink-human-resources-api"
  description         = "Get excel report"
  display_name        = "Get excel report"
  method              = "GET"
  operation_id        = "AttendanceController_reportExcel"
  resource_group_name = azurerm_resource_group.res-0.name
  url_template        = "/attendance/report/excel"
  request {
    description = ""
    header {
      default_value = ""
      description   = ""
      name          = "x-tenant-id"
      required      = true
      schema_id     = "6a1d9312b949c321249f10d2"
      type          = ""
      type_name     = "AttendanceReportExcelGetRequest-7"
      values        = []
    }
    query_parameter {
      default_value = ""
      description   = "Search query for filtering records"
      name          = "search"
      required      = false
      schema_id     = "6a1d9312b949c321249f10d2"
      type          = "string"
      type_name     = "AttendanceReportExcelGetRequest"
      values        = []
    }
    query_parameter {
      default_value = "10"
      description   = "take"
      name          = "take"
      required      = false
      schema_id     = "6a1d9312b949c321249f10d2"
      type          = "number"
      type_name     = "AttendanceReportExcelGetRequest-1"
      values        = []
    }
    query_parameter {
      default_value = "0"
      description   = "skip"
      name          = "skip"
      required      = false
      schema_id     = "6a1d9312b949c321249f10d2"
      type          = "number"
      type_name     = "AttendanceReportExcelGetRequest-2"
      values        = []
    }
    query_parameter {
      default_value = ""
      description   = "Filter by whether employee has an agent relation"
      name          = "hasAgent"
      required      = false
      schema_id     = "6a1d9312b949c321249f10d2"
      type          = "boolean"
      type_name     = "AttendanceReportExcelGetRequest-3"
      values        = []
    }
    query_parameter {
      default_value = ""
      description   = "Status filter for attendance records"
      name          = "status"
      required      = false
      schema_id     = "6a1d9312b949c321249f10d2"
      type          = "string"
      type_name     = "AttendanceReportExcelGetRequest-4"
      values        = []
    }
    query_parameter {
      default_value = ""
      description   = "Date filter for attendance records"
      name          = "date"
      required      = false
      schema_id     = "6a1d9312b949c321249f10d2"
      type          = "string"
      type_name     = "AttendanceReportExcelGetRequest-5"
      values        = []
    }
    query_parameter {
      default_value = ""
      description   = "Employee ID to filter attendance records"
      name          = "employeeId"
      required      = false
      schema_id     = "6a1d9312b949c321249f10d2"
      type          = "string"
      type_name     = "AttendanceReportExcelGetRequest-6"
      values        = []
    }
  }
  response {
    description = ""
    status_code = 200
  }
  depends_on = [
    azurerm_api_management_api.res-348,
  ]
}

resource "azurerm_api_management_api_operation" "res-355" {
  api_management_name = azurerm_api_management.res-1.name
  api_name            = "voycelink-human-resources-api"
  description         = "Get CA, defaults to latest version"
  display_name        = "Get CA, defaults to latest version"
  method              = "GET"
  operation_id        = "CAController_getCA"
  resource_group_name = azurerm_resource_group.res-0.name
  url_template        = "/ca"
  request {
    description = ""
    header {
      default_value = ""
      description   = ""
      name          = "x-tenant-id"
      required      = true
      schema_id     = "6a1d9312b949c321249f10d2"
      type          = ""
      type_name     = "CaGetRequest-1"
      values        = []
    }
    query_parameter {
      default_value = ""
      description   = "CA version"
      name          = "version"
      required      = false
      schema_id     = "6a1d9312b949c321249f10d2"
      type          = "string"
      type_name     = "CaGetRequest"
      values        = []
    }
  }
  response {
    description = "CA found"
    status_code = 200
    representation {
      content_type = "application/json"
      schema_id    = "6a1d9312b949c321249f10d2"
      type_name    = "GetCAResponseRequestDto"
      example {
        description = ""
        name        = "default"
        summary     = ""
        value = jsonencode({
          fileUrl = "https://example.com/ca.pdf"
          version = "1.0.0"
        })
      }
    }
  }
  depends_on = [
    azurerm_api_management_api.res-348,
  ]
}

resource "azurerm_api_management_api_operation" "res-357" {
  api_management_name = azurerm_api_management.res-1.name
  api_name            = "voycelink-human-resources-api"
  description         = "Sign a CA"
  display_name        = "Sign a CA"
  method              = "POST"
  operation_id        = "CAController_signCA"
  resource_group_name = azurerm_resource_group.res-0.name
  url_template        = "/ca/sign"
  request {
    description = ""
    header {
      default_value = ""
      description   = ""
      name          = "x-tenant-id"
      required      = true
      schema_id     = "6a1d9312b949c321249f10d2"
      type          = ""
      type_name     = "CaSignPostRequest"
      values        = []
    }
    representation {
      content_type = "multipart/form-data"
      schema_id    = ""
      type_name    = ""
      form_parameter {
        default_value = ""
        description   = "CA version"
        name          = "version"
        required      = true
        schema_id     = ""
        type          = "string"
        type_name     = ""
        values        = []
      }
      form_parameter {
        default_value = ""
        description   = "PDF File of CA signed"
        name          = "file"
        required      = true
        schema_id     = ""
        type          = "string"
        type_name     = ""
        values        = []
      }
    }
  }
  response {
    description = "CA signed"
    status_code = 200
    representation {
      content_type = "application/json"
      schema_id    = "6a1d9312b949c321249f10d2"
      type_name    = "SignCAResponseDto"
      example {
        description = ""
        name        = "default"
        summary     = ""
        value = jsonencode({
          fileUrl = "https://example.com/signed-ca.pdf"
        })
      }
    }
  }
  depends_on = [
    azurerm_api_management_api.res-348,
  ]
}

resource "azurerm_api_management_api_operation" "res-359" {
  api_management_name = azurerm_api_management.res-1.name
  api_name            = "voycelink-human-resources-api"
  description         = "Accept Clean Desk Policy"
  display_name        = "Accept Clean Desk Policy"
  method              = "POST"
  operation_id        = "CleanDeskController_acceptCleanDesk"
  resource_group_name = azurerm_resource_group.res-0.name
  url_template        = "/clean-desk/accept"
  request {
    description = ""
    header {
      default_value = ""
      description   = ""
      name          = "x-tenant-id"
      required      = true
      schema_id     = "6a1d9312b949c321249f10d2"
      type          = ""
      type_name     = "Clean-deskAcceptPostRequest"
      values        = []
    }
    representation {
      content_type = "application/json"
      schema_id    = "6a1d9312b949c321249f10d2"
      type_name    = "AcceptCleanDeskRequestDto"
      example {
        description = ""
        name        = "default"
        summary     = ""
        value = jsonencode({
          version = "1.0.0"
        })
      }
    }
  }
  response {
    description = "Clean Desk Policy accepted"
    status_code = 200
    representation {
      content_type = "application/json"
      schema_id    = "6a1d9312b949c321249f10d2"
      type_name    = "AcceptCleanDeskResponseRequestDto"
      example {
        description = ""
        name        = "default"
        summary     = ""
        value = jsonencode({
          success = true
          version = "1.0.0"
        })
      }
    }
  }
  response {
    description = "Clean Desk Policy or Employee not found"
    status_code = 404
  }
  response {
    description = "Internal server error"
    status_code = 500
  }
  depends_on = [
    azurerm_api_management_api.res-348,
  ]
}

resource "azurerm_api_management_api_operation" "res-361" {
  api_management_name = azurerm_api_management.res-1.name
  api_name            = "voycelink-human-resources-api"
  description         = "Get Clean Desk Policy"
  display_name        = "Get Clean Desk Policy"
  method              = "GET"
  operation_id        = "CleanDeskController_getCleanDesk"
  resource_group_name = azurerm_resource_group.res-0.name
  url_template        = "/clean-desk"
  request {
    description = ""
    header {
      default_value = ""
      description   = ""
      name          = "x-tenant-id"
      required      = true
      schema_id     = "6a1d9312b949c321249f10d2"
      type          = ""
      type_name     = "Clean-deskGetRequest-1"
      values        = []
    }
    query_parameter {
      default_value = ""
      description   = "Clean Desk version"
      name          = "version"
      required      = false
      schema_id     = "6a1d9312b949c321249f10d2"
      type          = "string"
      type_name     = "Clean-deskGetRequest"
      values        = []
    }
  }
  response {
    description = "Clean Desk Policy found"
    status_code = 200
    representation {
      content_type = "application/json"
      schema_id    = "6a1d9312b949c321249f10d2"
      type_name    = "GetCleanDeskResponseRequestDto"
      example {
        description = ""
        name        = "default"
        summary     = ""
        value = jsonencode({
          content = "This is the content of the clean desk policy..."
          id      = "clfsd1ik2000608l7c9i73x3s"
          version = "1.0.0"
        })
      }
    }
  }
  response {
    description = "Clean Desk Policy not found"
    status_code = 404
  }
  response {
    description = "Internal server error"
    status_code = 500
  }
  depends_on = [
    azurerm_api_management_api.res-348,
  ]
}

resource "azurerm_api_management_api_operation" "res-363" {
  api_management_name = azurerm_api_management.res-1.name
  api_name            = "voycelink-human-resources-api"
  description         = "Accept Code of Conduct"
  display_name        = "Accept Code of Conduct"
  method              = "POST"
  operation_id        = "CodeOfConductController_acceptCodeOfConduct"
  resource_group_name = azurerm_resource_group.res-0.name
  url_template        = "/code-of-conduct/accept"
  request {
    description = ""
    header {
      default_value = ""
      description   = ""
      name          = "x-tenant-id"
      required      = true
      schema_id     = "6a1d9312b949c321249f10d2"
      type          = ""
      type_name     = "Code-of-conductAcceptPostRequest"
      values        = []
    }
    representation {
      content_type = "application/json"
      schema_id    = "6a1d9312b949c321249f10d2"
      type_name    = "AcceptCodeOfConductRequestDto"
      example {
        description = ""
        name        = "default"
        summary     = ""
        value = jsonencode({
          version = "1.0.0"
        })
      }
    }
  }
  response {
    description = "Code of Conduct accepted"
    status_code = 200
    representation {
      content_type = "application/json"
      schema_id    = "6a1d9312b949c321249f10d2"
      type_name    = "AcceptCodeOfConductResponseRequestDto"
      example {
        description = ""
        name        = "default"
        summary     = ""
        value = jsonencode({
          success = true
          version = "1.0.0"
        })
      }
    }
  }
  response {
    description = "Code of Conduct or Employee not found"
    status_code = 404
  }
  response {
    description = "Internal server error"
    status_code = 500
  }
  depends_on = [
    azurerm_api_management_api.res-348,
  ]
}

resource "azurerm_api_management_api_operation" "res-365" {
  api_management_name = azurerm_api_management.res-1.name
  api_name            = "voycelink-human-resources-api"
  description         = "Get Code of Conduct"
  display_name        = "Get Code of Conduct"
  method              = "GET"
  operation_id        = "CodeOfConductController_getCodeOfConduct"
  resource_group_name = azurerm_resource_group.res-0.name
  url_template        = "/code-of-conduct"
  request {
    description = ""
    header {
      default_value = ""
      description   = ""
      name          = "x-tenant-id"
      required      = true
      schema_id     = "6a1d9312b949c321249f10d2"
      type          = ""
      type_name     = "Code-of-conductGetRequest-1"
      values        = []
    }
    query_parameter {
      default_value = ""
      description   = "Code of Conduct version"
      name          = "version"
      required      = false
      schema_id     = "6a1d9312b949c321249f10d2"
      type          = "string"
      type_name     = "Code-of-conductGetRequest"
      values        = []
    }
  }
  response {
    description = "Code of Conduct found"
    status_code = 200
    representation {
      content_type = "application/json"
      schema_id    = "6a1d9312b949c321249f10d2"
      type_name    = "GetCodeOfConductResponseRequestDto"
      example {
        description = ""
        name        = "default"
        summary     = ""
        value = jsonencode({
          content = "This is the content of the code of conduct..."
          id      = "clfsd1ik2000608l7c9i73x3s"
          version = "1.0.0"
        })
      }
    }
  }
  response {
    description = "Code of Conduct not found"
    status_code = 404
  }
  response {
    description = "Internal server error"
    status_code = 500
  }
  depends_on = [
    azurerm_api_management_api.res-348,
  ]
}

resource "azurerm_api_management_api_operation" "res-367" {
  api_management_name = azurerm_api_management.res-1.name
  api_name            = "voycelink-human-resources-api"
  description         = "Accept Company Policy"
  display_name        = "Accept Company Policy"
  method              = "POST"
  operation_id        = "CompanyPolicyController_acceptCompanyPolicy"
  resource_group_name = azurerm_resource_group.res-0.name
  url_template        = "/company-policy/accept"
  request {
    description = ""
    header {
      default_value = ""
      description   = ""
      name          = "x-tenant-id"
      required      = true
      schema_id     = "6a1d9312b949c321249f10d2"
      type          = ""
      type_name     = "Company-policyAcceptPostRequest"
      values        = []
    }
    representation {
      content_type = "application/json"
      schema_id    = "6a1d9312b949c321249f10d2"
      type_name    = "AcceptCompanyPolicyRequestDto"
      example {
        description = ""
        name        = "default"
        summary     = ""
        value = jsonencode({
          version = "1.0.0"
        })
      }
    }
  }
  response {
    description = "Company Policy accepted"
    status_code = 200
    representation {
      content_type = "application/json"
      schema_id    = "6a1d9312b949c321249f10d2"
      type_name    = "AcceptCompanyPolicyResponseRequestDto"
      example {
        description = ""
        name        = "default"
        summary     = ""
        value = jsonencode({
          success = true
          version = "1.0.0"
        })
      }
    }
  }
  response {
    description = "Company Policy or Employee not found"
    status_code = 404
  }
  response {
    description = "Internal server error"
    status_code = 500
  }
  depends_on = [
    azurerm_api_management_api.res-348,
  ]
}

resource "azurerm_api_management_api_operation" "res-369" {
  api_management_name = azurerm_api_management.res-1.name
  api_name            = "voycelink-human-resources-api"
  description         = "Get Company Policy"
  display_name        = "Get Company Policy"
  method              = "GET"
  operation_id        = "CompanyPolicyController_getCompanyPolicy"
  resource_group_name = azurerm_resource_group.res-0.name
  url_template        = "/company-policy"
  request {
    description = ""
    header {
      default_value = ""
      description   = ""
      name          = "x-tenant-id"
      required      = true
      schema_id     = "6a1d9312b949c321249f10d2"
      type          = ""
      type_name     = "Company-policyGetRequest-1"
      values        = []
    }
    query_parameter {
      default_value = ""
      description   = "Company Policy version"
      name          = "version"
      required      = false
      schema_id     = "6a1d9312b949c321249f10d2"
      type          = "string"
      type_name     = "Company-policyGetRequest"
      values        = []
    }
  }
  response {
    description = "Company Policy found"
    status_code = 200
    representation {
      content_type = "application/json"
      schema_id    = "6a1d9312b949c321249f10d2"
      type_name    = "GetCompanyPolicyResponseRequestDto"
      example {
        description = ""
        name        = "default"
        summary     = ""
        value = jsonencode({
          content = "This is the content of the company policy..."
          id      = "clfsd1ik2000608l7c9i73x3s"
          version = "1.0.0"
        })
      }
    }
  }
  response {
    description = "Company Policy not found"
    status_code = 404
  }
  response {
    description = "Internal server error"
    status_code = 500
  }
  depends_on = [
    azurerm_api_management_api.res-348,
  ]
}

resource "azurerm_api_management_api_operation" "res-371" {
  api_management_name = azurerm_api_management.res-1.name
  api_name            = "voycelink-human-resources-api"
  description         = "Get contract by ID"
  display_name        = "Get contract by ID"
  method              = "GET"
  operation_id        = "ContractController_getContract"
  resource_group_name = azurerm_resource_group.res-0.name
  url_template        = "/contracts/{contractId}"
  request {
    description = ""
    header {
      default_value = ""
      description   = ""
      name          = "x-tenant-id"
      required      = true
      schema_id     = "6a1d9312b949c321249f10d2"
      type          = ""
      type_name     = "Contracts-contractId-GetRequest-1"
      values        = []
    }
  }
  response {
    description = "Contract found"
    status_code = 200
    representation {
      content_type = "application/json"
      schema_id    = "6a1d9312b949c321249f10d2"
      type_name    = "GetContractResponseRequestDto"
      example {
        description = ""
        name        = "default"
        summary     = ""
        value = jsonencode({
          fileUrl = "https://example.com/contract.pdf"
          id      = "clfsd1ik2000608l7c9i73x3s"
          name    = "Employee Contract"
          version = "1.0.0"
        })
      }
    }
  }
  template_parameter {
    default_value = ""
    description   = ""
    name          = "contractId"
    required      = true
    schema_id     = "6a1d9312b949c321249f10d2"
    type          = "string"
    type_name     = "Contracts-contractId-GetRequest"
    values        = []
  }
  depends_on = [
    azurerm_api_management_api.res-348,
  ]
}

resource "azurerm_api_management_api_operation" "res-373" {
  api_management_name = azurerm_api_management.res-1.name
  api_name            = "voycelink-human-resources-api"
  description         = "Sign a contract"
  display_name        = "Sign a contract"
  method              = "POST"
  operation_id        = "ContractController_signContract"
  resource_group_name = azurerm_resource_group.res-0.name
  url_template        = "/contracts/{contractId}/sign"
  request {
    description = ""
    header {
      default_value = ""
      description   = ""
      name          = "x-tenant-id"
      required      = true
      schema_id     = "6a1d9312b949c321249f10d2"
      type          = ""
      type_name     = "Contracts-contractId-SignPostRequest-1"
      values        = []
    }
    representation {
      content_type = "multipart/form-data"
      schema_id    = ""
      type_name    = ""
      form_parameter {
        default_value = ""
        description   = "The image file to upload"
        name          = "file"
        required      = true
        schema_id     = ""
        type          = "string"
        type_name     = ""
        values        = []
      }
    }
  }
  response {
    description = "Contract signed"
    status_code = 200
    representation {
      content_type = "application/json"
      schema_id    = "6a1d9312b949c321249f10d2"
      type_name    = "SignContractResponseDto"
      example {
        description = ""
        name        = "default"
        summary     = ""
        value = jsonencode({
          fileUrl = "https://example.com/signed-contract.pdf"
        })
      }
    }
  }
  template_parameter {
    default_value = ""
    description   = ""
    name          = "contractId"
    required      = true
    schema_id     = "6a1d9312b949c321249f10d2"
    type          = "string"
    type_name     = "Contracts-contractId-SignPostRequest"
    values        = []
  }
  depends_on = [
    azurerm_api_management_api.res-348,
  ]
}

resource "azurerm_api_management_api_operation" "res-375" {
  api_management_name = azurerm_api_management.res-1.name
  api_name            = "voycelink-human-resources-api"
  description         = ""
  display_name        = "DashboardController_getEmployeeStats"
  method              = "GET"
  operation_id        = "DashboardController_getEmployeeStats"
  resource_group_name = azurerm_resource_group.res-0.name
  url_template        = "/hrm-dashboard/employee-stats?startDate={startDate}&endDate={endDate}"
  request {
    description = ""
    header {
      default_value = ""
      description   = ""
      name          = "x-tenant-id"
      required      = true
      schema_id     = "6a1d9312b949c321249f10d2"
      type          = ""
      type_name     = "Hrm-dashboardEmployee-statsGetRequest-2"
      values        = []
    }
  }
  response {
    description = ""
    status_code = 200
  }
  template_parameter {
    default_value = ""
    description   = ""
    name          = "startDate"
    required      = true
    schema_id     = "6a1d9312b949c321249f10d2"
    type          = "string"
    type_name     = "Hrm-dashboardEmployee-statsGetRequest"
    values        = []
  }
  template_parameter {
    default_value = ""
    description   = ""
    name          = "endDate"
    required      = true
    schema_id     = "6a1d9312b949c321249f10d2"
    type          = "string"
    type_name     = "Hrm-dashboardEmployee-statsGetRequest-1"
    values        = []
  }
  depends_on = [
    azurerm_api_management_api.res-348,
  ]
}

resource "azurerm_api_management_api_operation" "res-377" {
  api_management_name = azurerm_api_management.res-1.name
  api_name            = "voycelink-human-resources-api"
  description         = "Create a new department"
  display_name        = "Create a new department"
  method              = "POST"
  operation_id        = "DepartmentController_create"
  resource_group_name = azurerm_resource_group.res-0.name
  url_template        = "/departments"
  request {
    description = ""
    header {
      default_value = ""
      description   = ""
      name          = "x-tenant-id"
      required      = true
      schema_id     = "6a1d9312b949c321249f10d2"
      type          = ""
      type_name     = "DepartmentsPostRequest"
      values        = []
    }
    representation {
      content_type = "application/json"
      schema_id    = "6a1d9312b949c321249f10d2"
      type_name    = "CreateDepartmentRequestDto"
      example {
        description = ""
        name        = "default"
        summary     = ""
        value = jsonencode({
          description = "Handles all engineering-related tasks."
          headId      = "emp3r6urhf0000hms8mi8o2eut"
          name        = "Engineering"
        })
      }
    }
  }
  response {
    description = "Department created"
    status_code = 201
    representation {
      content_type = "application/json"
      schema_id    = "6a1d9312b949c321249f10d2"
      type_name    = "CreateDepartmentResponseDto"
      example {
        description = ""
        name        = "default"
        summary     = ""
        value = jsonencode({
          data = {
            createdAt   = "2024-11-24T22:49:16.616Z"
            description = "Handles employee relations and recruitment."
            id          = "cm3w6yext0001bohk5c8r454f"
            name        = "Human Resources"
            updatedAt   = "2024-11-24T22:49:16.616Z"
          }
          message = "The request was successful"
          status  = 200
          success = true
        })
      }
    }
  }
  depends_on = [
    azurerm_api_management_api.res-348,
  ]
}

resource "azurerm_api_management_api_operation" "res-379" {
  api_management_name = azurerm_api_management.res-1.name
  api_name            = "voycelink-human-resources-api"
  description         = "Delete department by id"
  display_name        = "Delete department by id"
  method              = "DELETE"
  operation_id        = "DepartmentController_delete"
  resource_group_name = azurerm_resource_group.res-0.name
  url_template        = "/departments/{departmentId}"
  request {
    description = ""
    header {
      default_value = ""
      description   = ""
      name          = "x-tenant-id"
      required      = true
      schema_id     = "6a1d9312b949c321249f10d2"
      type          = ""
      type_name     = "Departments-departmentId-DeleteRequest-1"
      values        = []
    }
  }
  response {
    description = "Department deleted"
    status_code = 200
    representation {
      content_type = "application/json"
      schema_id    = "6a1d9312b949c321249f10d2"
      type_name    = "DeleteDepartmentResponseDto"
      example {
        description = ""
        name        = "default"
        summary     = ""
        value = jsonencode({
          data = {
            createdAt   = "2024-11-24T22:49:16.616Z"
            description = "Handles employee relations and recruitment."
            id          = "cm3w6yext0001bohk5c8r454f"
            name        = "Human Resources"
            updatedAt   = "2024-11-24T22:49:16.616Z"
          }
          message = "The request was successful"
          status  = 200
          success = true
        })
      }
    }
  }
  template_parameter {
    default_value = ""
    description   = ""
    name          = "departmentId"
    required      = true
    schema_id     = "6a1d9312b949c321249f10d2"
    type          = "string"
    type_name     = "Departments-departmentId-DeleteRequest"
    values        = []
  }
  depends_on = [
    azurerm_api_management_api.res-348,
  ]
}

resource "azurerm_api_management_api_operation" "res-381" {
  api_management_name = azurerm_api_management.res-1.name
  api_name            = "voycelink-human-resources-api"
  description         = "Get a department by id"
  display_name        = "Get a department by id"
  method              = "GET"
  operation_id        = "DepartmentController_get"
  resource_group_name = azurerm_resource_group.res-0.name
  url_template        = "/departments/{departmentId}"
  request {
    description = ""
    header {
      default_value = ""
      description   = ""
      name          = "x-tenant-id"
      required      = true
      schema_id     = "6a1d9312b949c321249f10d2"
      type          = ""
      type_name     = "Departments-departmentId-GetRequest-1"
      values        = []
    }
  }
  response {
    description = "Department found"
    status_code = 200
    representation {
      content_type = "application/json"
      schema_id    = "6a1d9312b949c321249f10d2"
      type_name    = "GetDepartmentResponseDto"
      example {
        description = ""
        name        = "default"
        summary     = ""
        value = jsonencode({
          data = {
            createdAt   = "2024-11-24T22:49:16.616Z"
            description = "Handles employee relations and recruitment."
            id          = "cm3w6yext0001bohk5c8r454f"
            name        = "Human Resources"
            updatedAt   = "2024-11-24T22:49:16.616Z"
          }
          message = "The request was successful"
          status  = 200
          success = true
        })
      }
    }
  }
  template_parameter {
    default_value = ""
    description   = ""
    name          = "departmentId"
    required      = true
    schema_id     = "6a1d9312b949c321249f10d2"
    type          = "string"
    type_name     = "Departments-departmentId-GetRequest"
    values        = []
  }
  depends_on = [
    azurerm_api_management_api.res-348,
  ]
}

resource "azurerm_api_management_api_operation" "res-383" {
  api_management_name = azurerm_api_management.res-1.name
  api_name            = "voycelink-human-resources-api"
  description         = "Get all departments"
  display_name        = "Get all departments"
  method              = "GET"
  operation_id        = "DepartmentController_getAll"
  resource_group_name = azurerm_resource_group.res-0.name
  url_template        = "/departments"
  request {
    description = ""
    header {
      default_value = ""
      description   = ""
      name          = "x-tenant-id"
      required      = true
      schema_id     = "6a1d9312b949c321249f10d2"
      type          = ""
      type_name     = "DepartmentsGetRequest-3"
      values        = []
    }
    query_parameter {
      default_value = ""
      description   = "Search keyword for filtering by name or description"
      name          = "search"
      required      = false
      schema_id     = "6a1d9312b949c321249f10d2"
      type          = "string"
      type_name     = "DepartmentsGetRequest"
      values        = []
    }
    query_parameter {
      default_value = ""
      description   = "Sort order for the results"
      name          = "sortByOrder"
      required      = false
      schema_id     = "6a1d9312b949c321249f10d2"
      type          = "string"
      type_name     = "DepartmentsGetRequest-1"
      values        = ["asc", "desc"]
    }
    query_parameter {
      default_value = ""
      description   = "Field to sort the results by"
      name          = "sortByField"
      required      = false
      schema_id     = "6a1d9312b949c321249f10d2"
      type          = "string"
      type_name     = "DepartmentsGetRequest-2"
      values        = ["created_at", "name", "updated_at"]
    }
  }
  response {
    description = "Departments found"
    status_code = 200
    representation {
      content_type = "application/json"
      schema_id    = "6a1d9312b949c321249f10d2"
      type_name    = "GetDepartmentsResponseDto"
      example {
        description = ""
        name        = "default"
        summary     = ""
        value = jsonencode({
          data = [{
            createdAt   = "2024-11-24T22:49:16.616Z"
            description = "Handles employee relations and recruitment."
            id          = "cm3w6yext0001bohk5c8r454f"
            name        = "Human Resources"
            updatedAt   = "2024-11-24T22:49:16.616Z"
          }]
          message = "The request was successful"
          status  = 200
          success = true
        })
      }
    }
  }
  depends_on = [
    azurerm_api_management_api.res-348,
  ]
}

resource "azurerm_api_management_api_operation" "res-385" {
  api_management_name = azurerm_api_management.res-1.name
  api_name            = "voycelink-human-resources-api"
  description         = "Update a department by id"
  display_name        = "Update a department by id"
  method              = "PATCH"
  operation_id        = "DepartmentController_update"
  resource_group_name = azurerm_resource_group.res-0.name
  url_template        = "/departments/{departmentId}"
  request {
    description = ""
    header {
      default_value = ""
      description   = ""
      name          = "x-tenant-id"
      required      = true
      schema_id     = "6a1d9312b949c321249f10d2"
      type          = ""
      type_name     = "Departments-departmentId-PatchRequest-1"
      values        = []
    }
    representation {
      content_type = "application/json"
      schema_id    = "6a1d9312b949c321249f10d2"
      type_name    = "UpdateDepartmentRequestDto"
      example {
        description = ""
        name        = "default"
        summary     = ""
        value = jsonencode({
          description = "Software development and engineering team"
          headId      = "emp3r6urhf0000hms8mi8o2eut"
          name        = "Engineering"
        })
      }
    }
  }
  response {
    description = "Department updated"
    status_code = 200
    representation {
      content_type = "application/json"
      schema_id    = "6a1d9312b949c321249f10d2"
      type_name    = "UpdateDepartmentResponseDto"
      example {
        description = ""
        name        = "default"
        summary     = ""
        value = jsonencode({
          data = {
            createdAt   = "2024-11-24T22:49:16.616Z"
            description = "Handles employee relations and recruitment."
            id          = "cm3w6yext0001bohk5c8r454f"
            name        = "Human Resources"
            updatedAt   = "2024-11-24T22:49:16.616Z"
          }
          message = "The request was successful"
          status  = 200
          success = true
        })
      }
    }
  }
  template_parameter {
    default_value = ""
    description   = ""
    name          = "departmentId"
    required      = true
    schema_id     = "6a1d9312b949c321249f10d2"
    type          = "string"
    type_name     = "Departments-departmentId-PatchRequest"
    values        = []
  }
  depends_on = [
    azurerm_api_management_api.res-348,
  ]
}

resource "azurerm_api_management_api_operation" "res-387" {
  api_management_name = azurerm_api_management.res-1.name
  api_name            = "voycelink-human-resources-api"
  description         = "Accept terms and conditions"
  display_name        = "Accept terms and conditions"
  method              = "PATCH"
  operation_id        = "EmployeeController_acceptTerms"
  resource_group_name = azurerm_resource_group.res-0.name
  url_template        = "/employees/accept-terms"
  request {
    description = ""
    header {
      default_value = ""
      description   = ""
      name          = "x-tenant-id"
      required      = true
      schema_id     = "6a1d9312b949c321249f10d2"
      type          = ""
      type_name     = "EmployeesAccept-termsPatchRequest"
      values        = []
    }
    representation {
      content_type = "application/json"
      schema_id    = "6a1d9312b949c321249f10d2"
      type_name    = "AcceptTermsRequestDto"
      example {
        description = ""
        name        = "default"
        summary     = ""
        value = jsonencode({
          email = "jhon.doe@example.com"
        })
      }
    }
  }
  response {
    description = "Terms accepted"
    status_code = 200
    representation {
      content_type = "application/json"
      schema_id    = "6a1d9312b949c321249f10d2"
      type_name    = "UpdateEmployeeResponseDto"
      example {
        description = ""
        name        = "default"
        summary     = ""
        value = jsonencode({
          data = {
            createdAt  = "2024-11-24T22:49:16.616Z"
            email      = "jhon.doe@example.com"
            id         = "cm3w6yext0001bohk5c8r454f"
            lastName   = "Doe"
            name       = "John"
            positionId = "cm3r6urhf0000hms8mi8o2eut"
            status     = "Active"
            updatedAt  = "2024-11-24T22:49:16.616Z"
          }
          message = "The request was successful"
          status  = 200
          success = true
        })
      }
    }
  }
  depends_on = [
    azurerm_api_management_api.res-348,
  ]
}

resource "azurerm_api_management_api_operation" "res-389" {
  api_management_name = azurerm_api_management.res-1.name
  api_name            = "voycelink-human-resources-api"
  description         = "Assign position to employee"
  display_name        = "Assign position to employee"
  method              = "PUT"
  operation_id        = "EmployeeController_assingPosition"
  resource_group_name = azurerm_resource_group.res-0.name
  url_template        = "/employees/{employeeId}/position"
  request {
    description = ""
    header {
      default_value = ""
      description   = ""
      name          = "x-tenant-id"
      required      = true
      schema_id     = "6a1d9312b949c321249f10d2"
      type          = ""
      type_name     = "Employees-employeeId-PositionPutRequest-1"
      values        = []
    }
    representation {
      content_type = "application/json"
      schema_id    = "6a1d9312b949c321249f10d2"
      type_name    = "AssingPositionEmployeeRequestDto"
      example {
        description = ""
        name        = "default"
        summary     = ""
        value = jsonencode({
          positionId = "cm3r6urhf0000hms8mi8o2eut"
        })
      }
    }
  }
  response {
    description = "Employee position assigned"
    status_code = 200
    representation {
      content_type = "application/json"
      schema_id    = "6a1d9312b949c321249f10d2"
      type_name    = "AssingPositionEmployeeResponseDto"
      example {
        description = ""
        name        = "default"
        summary     = ""
        value = jsonencode({
          data = {
            createdAt  = "2024-11-24T22:49:16.616Z"
            email      = "jhon.doe@example.com"
            id         = "cm3w6yext0001bohk5c8r454f"
            lastName   = "Doe"
            name       = "John"
            positionId = "cm3r6urhf0000hms8mi8o2eut"
            status     = "Active"
            updatedAt  = "2024-11-24T22:49:16.616Z"
          }
          message = "The request was successful"
          status  = 200
          success = true
        })
      }
    }
  }
  template_parameter {
    default_value = ""
    description   = ""
    name          = "employeeId"
    required      = true
    schema_id     = "6a1d9312b949c321249f10d2"
    type          = "string"
    type_name     = "Employees-employeeId-PositionPutRequest"
    values        = []
  }
  depends_on = [
    azurerm_api_management_api.res-348,
  ]
}

resource "azurerm_api_management_api_operation" "res-391" {
  api_management_name = azurerm_api_management.res-1.name
  api_name            = "voycelink-human-resources-api"
  description         = "Create a new employee"
  display_name        = "Create a new employee"
  method              = "POST"
  operation_id        = "EmployeeController_create"
  resource_group_name = azurerm_resource_group.res-0.name
  url_template        = "/employees"
  request {
    description = ""
    header {
      default_value = ""
      description   = ""
      name          = "x-tenant-id"
      required      = true
      schema_id     = "6a1d9312b949c321249f10d2"
      type          = ""
      type_name     = "EmployeesPostRequest"
      values        = []
    }
    representation {
      content_type = "application/json"
      schema_id    = "6a1d9312b949c321249f10d2"
      type_name    = "CreateEmployeeRequestDto"
      example {
        description = ""
        name        = "default"
        summary     = ""
        value = jsonencode({
          email      = "jhon.doe@example.com"
          lastName   = "Doe"
          name       = "John"
          phone      = "+51 970 123 456"
          positionId = "cm867zu410005nhv705nzixcg"
        })
      }
    }
  }
  response {
    description = "Employees created"
    status_code = 201
    representation {
      content_type = "application/json"
      schema_id    = "6a1d9312b949c321249f10d2"
      type_name    = "CreateEmployeeResponseDto"
      example {
        description = ""
        name        = "default"
        summary     = ""
        value = jsonencode({
          data = {
            createdAt  = "2024-11-24T22:49:16.616Z"
            email      = "jhon.doe@example.com"
            id         = "cm3w6yext0001bohk5c8r454f"
            lastName   = "Doe"
            name       = "John"
            positionId = "cm3r6urhf0000hms8mi8o2eut"
            status     = "Active"
            updatedAt  = "2024-11-24T22:49:16.616Z"
          }
          message = "The request was successful"
          status  = 200
          success = true
        })
      }
    }
  }
  depends_on = [
    azurerm_api_management_api.res-348,
  ]
}

resource "azurerm_api_management_api_operation" "res-393" {
  api_management_name = azurerm_api_management.res-1.name
  api_name            = "voycelink-human-resources-api"
  description         = "Delete employee by id"
  display_name        = "Delete employee by id"
  method              = "DELETE"
  operation_id        = "EmployeeController_delete"
  resource_group_name = azurerm_resource_group.res-0.name
  url_template        = "/employees/{employeeId}"
  request {
    description = ""
    header {
      default_value = ""
      description   = ""
      name          = "x-tenant-id"
      required      = true
      schema_id     = "6a1d9312b949c321249f10d2"
      type          = ""
      type_name     = "Employees-employeeId-DeleteRequest-1"
      values        = []
    }
  }
  response {
    description = "Employee deleted"
    status_code = 200
    representation {
      content_type = "application/json"
      schema_id    = "6a1d9312b949c321249f10d2"
      type_name    = "DeleteEmployeeResponseDto"
      example {
        description = ""
        name        = "default"
        summary     = ""
        value = jsonencode({
          data = {
            createdAt  = "2024-11-24T22:49:16.616Z"
            email      = "jhon.doe@example.com"
            id         = "cm3w6yext0001bohk5c8r454f"
            lastName   = "Doe"
            name       = "John"
            positionId = "cm3r6urhf0000hms8mi8o2eut"
            status     = "Active"
            updatedAt  = "2024-11-24T22:49:16.616Z"
          }
          message = "The request was successful"
          status  = 200
          success = true
        })
      }
    }
  }
  template_parameter {
    default_value = ""
    description   = ""
    name          = "employeeId"
    required      = true
    schema_id     = "6a1d9312b949c321249f10d2"
    type          = "string"
    type_name     = "Employees-employeeId-DeleteRequest"
    values        = []
  }
  depends_on = [
    azurerm_api_management_api.res-348,
  ]
}

resource "azurerm_api_management_api_operation" "res-395" {
  api_management_name = azurerm_api_management.res-1.name
  api_name            = "voycelink-human-resources-api"
  description         = "Get employee by id"
  display_name        = "Get employee by id"
  method              = "GET"
  operation_id        = "EmployeeController_get"
  resource_group_name = azurerm_resource_group.res-0.name
  url_template        = "/employees/{employeeId}"
  request {
    description = ""
    header {
      default_value = ""
      description   = ""
      name          = "x-tenant-id"
      required      = true
      schema_id     = "6a1d9312b949c321249f10d2"
      type          = ""
      type_name     = "Employees-employeeId-GetRequest-1"
      values        = []
    }
  }
  response {
    description = "Employee found"
    status_code = 200
    representation {
      content_type = "application/json"
      schema_id    = "6a1d9312b949c321249f10d2"
      type_name    = "GetEmployeeResponseDto"
      example {
        description = ""
        name        = "default"
        summary     = ""
        value = jsonencode({
          data = {
            createdAt  = "2024-11-24T22:49:16.616Z"
            email      = "jhon.doe@example.com"
            id         = "cm3w6yext0001bohk5c8r454f"
            lastName   = "Doe"
            name       = "John"
            positionId = "cm3r6urhf0000hms8mi8o2eut"
            status     = "Active"
            updatedAt  = "2024-11-24T22:49:16.616Z"
          }
          message = "The request was successful"
          status  = 200
          success = true
        })
      }
    }
  }
  template_parameter {
    default_value = ""
    description   = ""
    name          = "employeeId"
    required      = true
    schema_id     = "6a1d9312b949c321249f10d2"
    type          = "string"
    type_name     = "Employees-employeeId-GetRequest"
    values        = []
  }
  depends_on = [
    azurerm_api_management_api.res-348,
  ]
}

resource "azurerm_api_management_api_operation" "res-397" {
  api_management_name = azurerm_api_management.res-1.name
  api_name            = "voycelink-human-resources-api"
  description         = "Get all employees"
  display_name        = "Get all employees"
  method              = "GET"
  operation_id        = "EmployeeController_getAll"
  resource_group_name = azurerm_resource_group.res-0.name
  url_template        = "/employees"
  request {
    description = ""
    header {
      default_value = ""
      description   = ""
      name          = "x-tenant-id"
      required      = true
      schema_id     = "6a1d9312b949c321249f10d2"
      type          = ""
      type_name     = "EmployeesGetRequest-13"
      values        = []
    }
    query_parameter {
      default_value = ""
      description   = "Number of records to skip (pagination)"
      name          = "skip"
      required      = false
      schema_id     = "6a1d9312b949c321249f10d2"
      type          = "number"
      type_name     = "EmployeesGetRequest"
      values        = []
    }
    query_parameter {
      default_value = ""
      description   = "Number of records to take (pagination)"
      name          = "take"
      required      = false
      schema_id     = "6a1d9312b949c321249f10d2"
      type          = "number"
      type_name     = "EmployeesGetRequest-1"
      values        = []
    }
    query_parameter {
      default_value = ""
      description   = "Filter by status"
      name          = "status"
      required      = false
      schema_id     = "6a1d9312b949c321249f10d2"
      type          = "array"
      type_name     = "EmployeesGetRequest-2"
      values        = []
    }
    query_parameter {
      default_value = ""
      description   = "Search keyword for filtering by name or other fields"
      name          = "search"
      required      = false
      schema_id     = "6a1d9312b949c321249f10d2"
      type          = "string"
      type_name     = "EmployeesGetRequest-3"
      values        = []
    }
    query_parameter {
      default_value = ""
      description   = "Filter by positions (comma-separated values)"
      name          = "position"
      required      = false
      schema_id     = "6a1d9312b949c321249f10d2"
      type          = "array"
      type_name     = "EmployeesGetRequest-4"
      values        = []
    }
    query_parameter {
      default_value = ""
      description   = "Filter by department ID"
      name          = "department"
      required      = false
      schema_id     = "6a1d9312b949c321249f10d2"
      type          = "array"
      type_name     = "EmployeesGetRequest-5"
      values        = []
    }
    query_parameter {
      default_value = jsonencode([])
      description   = "List of employee IDs for which time entries are requested"
      name          = "employeesIds"
      required      = false
      schema_id     = "6a1d9312b949c321249f10d2"
      type          = "array"
      type_name     = "EmployeesGetRequest-6"
      values        = []
    }
    query_parameter {
      default_value = "desc"
      description   = "Sort order for the results"
      name          = "sortByOrder"
      required      = false
      schema_id     = "6a1d9312b949c321249f10d2"
      type          = "string"
      type_name     = "EmployeesGetRequest-7"
      values        = ["asc", "desc"]
    }
    query_parameter {
      default_value = ""
      description   = "Field to sort the results by"
      name          = "sortByField"
      required      = false
      schema_id     = "6a1d9312b949c321249f10d2"
      type          = "string"
      type_name     = "EmployeesGetRequest-8"
      values        = ["created_at", "email", "name", "status"]
    }
    query_parameter {
      default_value = ""
      description   = "Filter by can be head"
      name          = "canBeHead"
      required      = false
      schema_id     = "6a1d9312b949c321249f10d2"
      type          = "boolean"
      type_name     = "EmployeesGetRequest-9"
      values        = []
    }
    query_parameter {
      default_value = ""
      description   = "Filter by is agent"
      name          = "isAgent"
      required      = false
      schema_id     = "6a1d9312b949c321249f10d2"
      type          = "boolean"
      type_name     = "EmployeesGetRequest-10"
      values        = []
    }
    query_parameter {
      default_value = jsonencode([])
      description   = "Filter by customers IDs (employees linked to any of these customers)"
      name          = "customersIds"
      required      = false
      schema_id     = "6a1d9312b949c321249f10d2"
      type          = "array"
      type_name     = "EmployeesGetRequest-11"
      values        = []
    }
    query_parameter {
      default_value = ""
      description   = "Field to filter by role"
      name          = "roles"
      required      = false
      schema_id     = "6a1d9312b949c321249f10d2"
      type          = "array"
      type_name     = "EmployeesGetRequest-12"
      values        = []
    }
  }
  response {
    description = "Employees found"
    status_code = 200
    representation {
      content_type = "application/json"
      schema_id    = "6a1d9312b949c321249f10d2"
      type_name    = "GetEmployeesResponseDto"
      example {
        description = ""
        name        = "default"
        summary     = ""
        value = jsonencode({
          data = [{
            createdAt  = "2024-11-24T22:49:16.616Z"
            email      = "jhon.doe@example.com"
            id         = "cm3w6yext0001bohk5c8r454f"
            lastName   = "Doe"
            name       = "John"
            positionId = "cm3r6urhf0000hms8mi8o2eut"
            status     = "Active"
            updatedAt  = "2024-11-24T22:49:16.616Z"
          }]
          message = "The request was successful"
          status  = 200
          success = true
        })
      }
    }
  }
  depends_on = [
    azurerm_api_management_api.res-348,
  ]
}

resource "azurerm_api_management_api_operation" "res-399" {
  api_management_name = azurerm_api_management.res-1.name
  api_name            = "voycelink-human-resources-api"
  description         = "Get time entries for a specific employee"
  display_name        = "Get time entries for a specific employee"
  method              = "GET"
  operation_id        = "EmployeeController_getEmployeeTimeEntries"
  resource_group_name = azurerm_resource_group.res-0.name
  url_template        = "/employees/{employeeId}/time-entries"
  request {
    description = ""
    header {
      default_value = ""
      description   = ""
      name          = "x-tenant-id"
      required      = true
      schema_id     = "6a1d9312b949c321249f10d2"
      type          = ""
      type_name     = "Employees-employeeId-Time-entriesGetRequest-6"
      values        = []
    }
    query_parameter {
      default_value = ""
      description   = ""
      name          = "skip"
      required      = false
      schema_id     = "6a1d9312b949c321249f10d2"
      type          = "number"
      type_name     = "Employees-employeeId-Time-entriesGetRequest-1"
      values        = []
    }
    query_parameter {
      default_value = ""
      description   = ""
      name          = "take"
      required      = false
      schema_id     = "6a1d9312b949c321249f10d2"
      type          = "number"
      type_name     = "Employees-employeeId-Time-entriesGetRequest-2"
      values        = []
    }
    query_parameter {
      default_value = ""
      description   = ""
      name          = "startTime"
      required      = false
      schema_id     = "6a1d9312b949c321249f10d2"
      type          = "string"
      type_name     = "Employees-employeeId-Time-entriesGetRequest-3"
      values        = []
    }
    query_parameter {
      default_value = ""
      description   = ""
      name          = "endTime"
      required      = false
      schema_id     = "6a1d9312b949c321249f10d2"
      type          = "string"
      type_name     = "Employees-employeeId-Time-entriesGetRequest-4"
      values        = []
    }
    query_parameter {
      default_value = ""
      description   = "Sort order for the results"
      name          = "sortByOrder"
      required      = false
      schema_id     = "6a1d9312b949c321249f10d2"
      type          = "string"
      type_name     = "Employees-employeeId-Time-entriesGetRequest-5"
      values        = ["asc", "desc"]
    }
  }
  response {
    description = ""
    status_code = 200
    representation {
      content_type = "application/json"
      schema_id    = "6a1d9312b949c321249f10d2"
      type_name    = "GetTimeEntriesByIdResponseDto"
      example {
        description = ""
        name        = "default"
        summary     = ""
        value = jsonencode({
          data = [{
            createdAt  = "2024-12-06T08:30:01Z"
            employeeId = "cm48ek7ua00016pon7s23pm9s"
            id         = "1a2b3c4d5e6f"
            status     = "Late"
            time       = "2024-12-06T08:30:00Z"
            type       = "Clock_in"
            updatedAt  = "2024-12-06T08:30:01Z"
          }]
          message = "The request was successful"
          status  = 200
          success = true
        })
      }
    }
  }
  template_parameter {
    default_value = ""
    description   = ""
    name          = "employeeId"
    required      = true
    schema_id     = "6a1d9312b949c321249f10d2"
    type          = "string"
    type_name     = "Employees-employeeId-Time-entriesGetRequest"
    values        = []
  }
  depends_on = [
    azurerm_api_management_api.res-348,
  ]
}

resource "azurerm_api_management_api_operation" "res-401" {
  api_management_name = azurerm_api_management.res-1.name
  api_name            = "voycelink-human-resources-api"
  description         = "Get leave requests for an employee"
  display_name        = "Get leave requests for an employee"
  method              = "GET"
  operation_id        = "EmployeeController_getLeaveRequests"
  resource_group_name = azurerm_resource_group.res-0.name
  url_template        = "/employees/{employeeId}/leave-requests"
  request {
    description = ""
    header {
      default_value = ""
      description   = ""
      name          = "x-tenant-id"
      required      = true
      schema_id     = "6a1d9312b949c321249f10d2"
      type          = ""
      type_name     = "Employees-employeeId-Leave-requestsGetRequest-5"
      values        = []
    }
    query_parameter {
      default_value = ""
      description   = "Start time for filtering leave requests (ISO 8601 format)"
      name          = "timeStart"
      required      = false
      schema_id     = "6a1d9312b949c321249f10d2"
      type          = "string"
      type_name     = "Employees-employeeId-Leave-requestsGetRequest-1"
      values        = []
    }
    query_parameter {
      default_value = ""
      description   = "End time for filtering leave requests (ISO 8601 format)"
      name          = "timeEnd"
      required      = false
      schema_id     = "6a1d9312b949c321249f10d2"
      type          = "string"
      type_name     = "Employees-employeeId-Leave-requestsGetRequest-2"
      values        = []
    }
    query_parameter {
      default_value = ""
      description   = "Number of records to skip (pagination)"
      name          = "skip"
      required      = false
      schema_id     = "6a1d9312b949c321249f10d2"
      type          = "number"
      type_name     = "Employees-employeeId-Leave-requestsGetRequest-3"
      values        = []
    }
    query_parameter {
      default_value = ""
      description   = "Number of records to take (pagination)"
      name          = "take"
      required      = false
      schema_id     = "6a1d9312b949c321249f10d2"
      type          = "number"
      type_name     = "Employees-employeeId-Leave-requestsGetRequest-4"
      values        = []
    }
  }
  response {
    description = "Leave requests retrieved"
    status_code = 200
    representation {
      content_type = "application/json"
      schema_id    = "6a1d9312b949c321249f10d2"
      type_name    = "GetLeaveRequestsByEmployeeIdResponseDto"
      example {
        description = ""
        name        = "default"
        summary     = ""
        value = jsonencode({
          data = [{
            comments   = "Need urgent leave for personal reasons."
            createdAt  = "2024-12-01T00:00:00Z"
            dateEnd    = "2024-12-10"
            dateStart  = "2024-12-01"
            employeeId = "sy989st080002bf0rp2l89m4nj"
            id         = "cm489st080002bf0rp2ld1uxf"
            reason     = "Family emergency"
            status     = "Pending"
            updatedAt  = "2024-12-01T00:00:00Z"
          }]
          message = "The request was successful"
          status  = 200
          success = true
        })
      }
    }
  }
  template_parameter {
    default_value = ""
    description   = ""
    name          = "employeeId"
    required      = true
    schema_id     = "6a1d9312b949c321249f10d2"
    type          = "string"
    type_name     = "Employees-employeeId-Leave-requestsGetRequest"
    values        = []
  }
  depends_on = [
    azurerm_api_management_api.res-348,
  ]
}

resource "azurerm_api_management_api_operation" "res-403" {
  api_management_name = azurerm_api_management.res-1.name
  api_name            = "voycelink-human-resources-api"
  description         = "Get employee by id"
  display_name        = "Get employee by id"
  method              = "GET"
  operation_id        = "EmployeeController_getMe"
  resource_group_name = azurerm_resource_group.res-0.name
  url_template        = "/employees/me"
  request {
    description = ""
    header {
      default_value = ""
      description   = ""
      name          = "x-tenant-id"
      required      = true
      schema_id     = "6a1d9312b949c321249f10d2"
      type          = ""
      type_name     = "EmployeesMeGetRequest"
      values        = []
    }
  }
  response {
    description = "Employee found"
    status_code = 200
    representation {
      content_type = "application/json"
      schema_id    = "6a1d9312b949c321249f10d2"
      type_name    = "GetEmployeeResponseDto"
      example {
        description = ""
        name        = "default"
        summary     = ""
        value = jsonencode({
          data = {
            createdAt  = "2024-11-24T22:49:16.616Z"
            email      = "jhon.doe@example.com"
            id         = "cm3w6yext0001bohk5c8r454f"
            lastName   = "Doe"
            name       = "John"
            positionId = "cm3r6urhf0000hms8mi8o2eut"
            status     = "Active"
            updatedAt  = "2024-11-24T22:49:16.616Z"
          }
          message = "The request was successful"
          status  = 200
          success = true
        })
      }
    }
  }
  depends_on = [
    azurerm_api_management_api.res-348,
  ]
}

resource "azurerm_api_management_api_operation" "res-405" {
  api_management_name = azurerm_api_management.res-1.name
  api_name            = "voycelink-human-resources-api"
  description         = "Get payment method for employee"
  display_name        = "Get payment method for employee"
  method              = "GET"
  operation_id        = "EmployeeController_getPaymentMethods"
  resource_group_name = azurerm_resource_group.res-0.name
  url_template        = "/employees/{employeeId}/payment-method"
  request {
    description = ""
    header {
      default_value = ""
      description   = ""
      name          = "x-tenant-id"
      required      = true
      schema_id     = "6a1d9312b949c321249f10d2"
      type          = ""
      type_name     = "Employees-employeeId-Payment-methodGetRequest-1"
      values        = []
    }
  }
  response {
    description = "Leave requests retrieved"
    status_code = 200
    representation {
      content_type = "application/json"
      schema_id    = "6a1d9312b949c321249f10d2"
      type_name    = "PaymentMethodByEmployeeIdResponseDto"
      example {
        description = ""
        name        = "default"
        summary     = ""
        value = jsonencode({
          data = {
            accountNumber = "123456789"
            bankName      = "National Bank"
            country       = "USA"
            currency      = "USD"
            employeeId    = "a1b2c3d4-e5f6-7890-abcd-1234567890ef"
            id            = "cm97vhtdr0001w35g7tynxbta"
            identifier    = "PR-202304"
            paymentDate   = "2024/08/15"
            routingNumber = "011000015"
            serviceName   = "Payroll"
            swiftCode     = "BOFAUS3N"
            tenantId      = "develop"
            type          = "personal"
          }
          message = "The request was successful"
          status  = 200
          success = true
        })
      }
    }
  }
  response {
    description = "No payment method found"
    status_code = 204
  }
  template_parameter {
    default_value = ""
    description   = ""
    name          = "employeeId"
    required      = true
    schema_id     = "6a1d9312b949c321249f10d2"
    type          = "string"
    type_name     = "Employees-employeeId-Payment-methodGetRequest"
    values        = []
  }
  depends_on = [
    azurerm_api_management_api.res-348,
  ]
}

resource "azurerm_api_management_api_operation" "res-407" {
  api_management_name = azurerm_api_management.res-1.name
  api_name            = "voycelink-human-resources-api"
  description         = "Update employee by id"
  display_name        = "Update employee by id"
  method              = "PATCH"
  operation_id        = "EmployeeController_update"
  resource_group_name = azurerm_resource_group.res-0.name
  url_template        = "/employees/{employeeId}"
  request {
    description = ""
    header {
      default_value = ""
      description   = ""
      name          = "x-tenant-id"
      required      = true
      schema_id     = "6a1d9312b949c321249f10d2"
      type          = ""
      type_name     = "Employees-employeeId-PatchRequest-1"
      values        = []
    }
    representation {
      content_type = "application/json"
      schema_id    = "6a1d9312b949c321249f10d2"
      type_name    = "UpdateEmployeeRequestDto"
      example {
        description = ""
        name        = "default"
        summary     = ""
        value = jsonencode({
          birthday      = "1990-01-01"
          city          = "Lima"
          contractEnd   = "2024-01-01"
          contractStart = "2024-01-01"
          country       = "Peru"
          gender        = "Male"
          lastName      = "Doe"
          name          = "John"
          nationality   = "Peruvian"
          nin           = "1234567890"
          onboardedDate = "2024-01-01"
          phone         = "+51 970 123 456"
          photoUrl      = "https://example.com/photo.jpg"
          status        = "Active"
          streetAddress = "Av. Example 123"
        })
      }
    }
  }
  response {
    description = "Employee updated"
    status_code = 200
    representation {
      content_type = "application/json"
      schema_id    = "6a1d9312b949c321249f10d2"
      type_name    = "UpdateEmployeeResponseDto"
      example {
        description = ""
        name        = "default"
        summary     = ""
        value = jsonencode({
          data = {
            createdAt  = "2024-11-24T22:49:16.616Z"
            email      = "jhon.doe@example.com"
            id         = "cm3w6yext0001bohk5c8r454f"
            lastName   = "Doe"
            name       = "John"
            positionId = "cm3r6urhf0000hms8mi8o2eut"
            status     = "Active"
            updatedAt  = "2024-11-24T22:49:16.616Z"
          }
          message = "The request was successful"
          status  = 200
          success = true
        })
      }
    }
  }
  template_parameter {
    default_value = ""
    description   = ""
    name          = "employeeId"
    required      = true
    schema_id     = "6a1d9312b949c321249f10d2"
    type          = "string"
    type_name     = "Employees-employeeId-PatchRequest"
    values        = []
  }
  depends_on = [
    azurerm_api_management_api.res-348,
  ]
}

resource "azurerm_api_management_api_operation" "res-409" {
  api_management_name = azurerm_api_management.res-1.name
  api_name            = "voycelink-human-resources-api"
  description         = "Upload academic degree"
  display_name        = "Upload academic degree"
  method              = "POST"
  operation_id        = "EmployeeController_uploadAcademicDegree"
  resource_group_name = azurerm_resource_group.res-0.name
  url_template        = "/employees/academic-degree/upload"
  request {
    description = ""
    header {
      default_value = ""
      description   = ""
      name          = "x-tenant-id"
      required      = true
      schema_id     = "6a1d9312b949c321249f10d2"
      type          = ""
      type_name     = "EmployeesAcademic-degreeUploadPostRequest"
      values        = []
    }
    representation {
      content_type = "multipart/form-data"
      schema_id    = ""
      type_name    = ""
      form_parameter {
        default_value = ""
        description   = "The image file to upload"
        name          = "file"
        required      = true
        schema_id     = ""
        type          = "string"
        type_name     = ""
        values        = []
      }
    }
  }
  response {
    description = "Academic degree uploaded"
    status_code = 200
  }
  depends_on = [
    azurerm_api_management_api.res-348,
  ]
}

resource "azurerm_api_management_api_operation" "res-411" {
  api_management_name = azurerm_api_management.res-1.name
  api_name            = "voycelink-human-resources-api"
  description         = "Upload Code of Conduct Document"
  display_name        = "Upload Code of Conduct Document"
  method              = "POST"
  operation_id        = "EmployeeController_uploadCodeOfConduct"
  resource_group_name = azurerm_resource_group.res-0.name
  url_template        = "/employees/code-of-conduct/upload"
  request {
    description = ""
    header {
      default_value = ""
      description   = ""
      name          = "x-tenant-id"
      required      = true
      schema_id     = "6a1d9312b949c321249f10d2"
      type          = ""
      type_name     = "EmployeesCode-of-conductUploadPostRequest"
      values        = []
    }
    representation {
      content_type = "multipart/form-data"
      schema_id    = ""
      type_name    = ""
      form_parameter {
        default_value = ""
        description   = "The image file to upload"
        name          = "file"
        required      = true
        schema_id     = ""
        type          = "string"
        type_name     = ""
        values        = []
      }
    }
  }
  response {
    description = "Code of Conduct Document uploaded"
    status_code = 200
  }
  depends_on = [
    azurerm_api_management_api.res-348,
  ]
}

resource "azurerm_api_management_api_operation" "res-413" {
  api_management_name = azurerm_api_management.res-1.name
  api_name            = "voycelink-human-resources-api"
  description         = "Upload Criminal Record PDF"
  display_name        = "Upload Criminal Record PDF"
  method              = "POST"
  operation_id        = "EmployeeController_uploadCriminalRecord"
  resource_group_name = azurerm_resource_group.res-0.name
  url_template        = "/employees/criminal-record/upload"
  request {
    description = ""
    header {
      default_value = ""
      description   = ""
      name          = "x-tenant-id"
      required      = true
      schema_id     = "6a1d9312b949c321249f10d2"
      type          = ""
      type_name     = "EmployeesCriminal-recordUploadPostRequest"
      values        = []
    }
    representation {
      content_type = "multipart/form-data"
      schema_id    = ""
      type_name    = ""
      form_parameter {
        default_value = ""
        description   = "The image file to upload"
        name          = "file"
        required      = true
        schema_id     = ""
        type          = "string"
        type_name     = ""
        values        = []
      }
    }
  }
  response {
    description = "Criminal Record document uploaded"
    status_code = 200
  }
  depends_on = [
    azurerm_api_management_api.res-348,
  ]
}

resource "azurerm_api_management_api_operation" "res-415" {
  api_management_name = azurerm_api_management.res-1.name
  api_name            = "voycelink-human-resources-api"
  description         = "Upload Document Identity image"
  display_name        = "Upload Document Identity image"
  method              = "POST"
  operation_id        = "EmployeeController_uploadDocumentIdentity"
  resource_group_name = azurerm_resource_group.res-0.name
  url_template        = "/employees/document-identity/upload"
  request {
    description = ""
    header {
      default_value = ""
      description   = ""
      name          = "x-tenant-id"
      required      = true
      schema_id     = "6a1d9312b949c321249f10d2"
      type          = ""
      type_name     = "EmployeesDocument-identityUploadPostRequest"
      values        = []
    }
    representation {
      content_type = "multipart/form-data"
      schema_id    = ""
      type_name    = ""
      form_parameter {
        default_value = ""
        description   = "The image file to upload"
        name          = "file"
        required      = true
        schema_id     = ""
        type          = "string"
        type_name     = ""
        values        = []
      }
    }
  }
  response {
    description = "Document Identity image uploaded"
    status_code = 200
  }
  depends_on = [
    azurerm_api_management_api.res-348,
  ]
}

resource "azurerm_api_management_api_operation" "res-417" {
  api_management_name = azurerm_api_management.res-1.name
  api_name            = "voycelink-human-resources-api"
  description         = "Upload English certification"
  display_name        = "Upload English certification"
  method              = "POST"
  operation_id        = "EmployeeController_uploadEnglishCertification"
  resource_group_name = azurerm_resource_group.res-0.name
  url_template        = "/employees/english-certification/upload"
  request {
    description = ""
    header {
      default_value = ""
      description   = ""
      name          = "x-tenant-id"
      required      = true
      schema_id     = "6a1d9312b949c321249f10d2"
      type          = ""
      type_name     = "EmployeesEnglish-certificationUploadPostRequest"
      values        = []
    }
    representation {
      content_type = "multipart/form-data"
      schema_id    = ""
      type_name    = ""
      form_parameter {
        default_value = ""
        description   = "The image file to upload"
        name          = "file"
        required      = true
        schema_id     = ""
        type          = "string"
        type_name     = ""
        values        = []
      }
    }
  }
  response {
    description = "English certification uploaded"
    status_code = 200
  }
  depends_on = [
    azurerm_api_management_api.res-348,
  ]
}

resource "azurerm_api_management_api_operation" "res-419" {
  api_management_name = azurerm_api_management.res-1.name
  api_name            = "voycelink-human-resources-api"
  description         = "Upload FWA Document"
  display_name        = "Upload FWA Document"
  method              = "POST"
  operation_id        = "EmployeeController_uploadFWA"
  resource_group_name = azurerm_resource_group.res-0.name
  url_template        = "/employees/fwa/upload"
  request {
    description = ""
    header {
      default_value = ""
      description   = ""
      name          = "x-tenant-id"
      required      = true
      schema_id     = "6a1d9312b949c321249f10d2"
      type          = ""
      type_name     = "EmployeesFwaUploadPostRequest"
      values        = []
    }
    representation {
      content_type = "multipart/form-data"
      schema_id    = ""
      type_name    = ""
      form_parameter {
        default_value = ""
        description   = "The image file to upload"
        name          = "file"
        required      = true
        schema_id     = ""
        type          = "string"
        type_name     = ""
        values        = []
      }
    }
  }
  response {
    description = "FWA Document uploaded"
    status_code = 200
  }
  depends_on = [
    azurerm_api_management_api.res-348,
  ]
}

resource "azurerm_api_management_api_operation" "res-421" {
  api_management_name = azurerm_api_management.res-1.name
  api_name            = "voycelink-human-resources-api"
  description         = "Upload HIPPA certification"
  display_name        = "Upload HIPPA certification"
  method              = "POST"
  operation_id        = "EmployeeController_uploadHippaCertification"
  resource_group_name = azurerm_resource_group.res-0.name
  url_template        = "/employees/hippa-certification/upload"
  request {
    description = ""
    header {
      default_value = ""
      description   = ""
      name          = "x-tenant-id"
      required      = true
      schema_id     = "6a1d9312b949c321249f10d2"
      type          = ""
      type_name     = "EmployeesHippa-certificationUploadPostRequest"
      values        = []
    }
    representation {
      content_type = "multipart/form-data"
      schema_id    = ""
      type_name    = ""
      form_parameter {
        default_value = ""
        description   = "The image file to upload"
        name          = "file"
        required      = true
        schema_id     = ""
        type          = "string"
        type_name     = ""
        values        = []
      }
    }
  }
  response {
    description = "HIPPA certification uploaded"
    status_code = 200
  }
  depends_on = [
    azurerm_api_management_api.res-348,
  ]
}

resource "azurerm_api_management_api_operation" "res-423" {
  api_management_name = azurerm_api_management.res-1.name
  api_name            = "voycelink-human-resources-api"
  description         = "Upload interpreter experience"
  display_name        = "Upload interpreter experience"
  method              = "POST"
  operation_id        = "EmployeeController_uploadInterpreterExperience"
  resource_group_name = azurerm_resource_group.res-0.name
  url_template        = "/employees/interpreter-experience/upload"
  request {
    description = ""
    header {
      default_value = ""
      description   = ""
      name          = "x-tenant-id"
      required      = true
      schema_id     = "6a1d9312b949c321249f10d2"
      type          = ""
      type_name     = "EmployeesInterpreter-experienceUploadPostRequest"
      values        = []
    }
    representation {
      content_type = "multipart/form-data"
      schema_id    = ""
      type_name    = ""
      form_parameter {
        default_value = ""
        description   = "The image file to upload"
        name          = "file"
        required      = true
        schema_id     = ""
        type          = "string"
        type_name     = ""
        values        = []
      }
    }
  }
  response {
    description = "Interpreter experience uploaded"
    status_code = 200
  }
  depends_on = [
    azurerm_api_management_api.res-348,
  ]
}

resource "azurerm_api_management_api_operation" "res-425" {
  api_management_name = azurerm_api_management.res-1.name
  api_name            = "voycelink-human-resources-api"
  description         = "Upload LMS Countries Document"
  display_name        = "Upload LMS Countries Document"
  method              = "POST"
  operation_id        = "EmployeeController_uploadLMSCountries"
  resource_group_name = azurerm_resource_group.res-0.name
  url_template        = "/employees/lms-countries/upload"
  request {
    description = ""
    header {
      default_value = ""
      description   = ""
      name          = "x-tenant-id"
      required      = true
      schema_id     = "6a1d9312b949c321249f10d2"
      type          = ""
      type_name     = "EmployeesLms-countriesUploadPostRequest"
      values        = []
    }
    representation {
      content_type = "multipart/form-data"
      schema_id    = ""
      type_name    = ""
      form_parameter {
        default_value = ""
        description   = "The image file to upload"
        name          = "file"
        required      = true
        schema_id     = ""
        type          = "string"
        type_name     = ""
        values        = []
      }
    }
  }
  response {
    description = "LMS Countries Document uploaded"
    status_code = 200
  }
  depends_on = [
    azurerm_api_management_api.res-348,
  ]
}

resource "azurerm_api_management_api_operation" "res-427" {
  api_management_name = azurerm_api_management.res-1.name
  api_name            = "voycelink-human-resources-api"
  description         = "Upload NID image"
  display_name        = "Upload NID image"
  method              = "POST"
  operation_id        = "EmployeeController_uploadNidImage"
  resource_group_name = azurerm_resource_group.res-0.name
  url_template        = "/employees/nid/upload"
  request {
    description = ""
    header {
      default_value = ""
      description   = ""
      name          = "x-tenant-id"
      required      = true
      schema_id     = "6a1d9312b949c321249f10d2"
      type          = ""
      type_name     = "EmployeesNidUploadPostRequest"
      values        = []
    }
    representation {
      content_type = "multipart/form-data"
      schema_id    = ""
      type_name    = ""
      form_parameter {
        default_value = ""
        description   = "The image file to upload"
        name          = "file"
        required      = true
        schema_id     = ""
        type          = "string"
        type_name     = ""
        values        = []
      }
    }
  }
  response {
    description = "NID image uploaded"
    status_code = 200
  }
  depends_on = [
    azurerm_api_management_api.res-348,
  ]
}

resource "azurerm_api_management_api_operation" "res-429" {
  api_management_name = azurerm_api_management.res-1.name
  api_name            = "voycelink-human-resources-api"
  description         = "Upload resume image"
  display_name        = "Upload resume image"
  method              = "POST"
  operation_id        = "EmployeeController_uploadResumeImage"
  resource_group_name = azurerm_resource_group.res-0.name
  url_template        = "/employees/resume/upload"
  request {
    description = ""
    header {
      default_value = ""
      description   = ""
      name          = "x-tenant-id"
      required      = true
      schema_id     = "6a1d9312b949c321249f10d2"
      type          = ""
      type_name     = "EmployeesResumeUploadPostRequest"
      values        = []
    }
    representation {
      content_type = "multipart/form-data"
      schema_id    = ""
      type_name    = ""
      form_parameter {
        default_value = ""
        description   = "The image file to upload"
        name          = "file"
        required      = true
        schema_id     = ""
        type          = "string"
        type_name     = ""
        values        = []
      }
    }
  }
  response {
    description = "Resume image uploaded"
    status_code = 200
  }
  depends_on = [
    azurerm_api_management_api.res-348,
  ]
}

resource "azurerm_api_management_api_operation" "res-431" {
  api_management_name = azurerm_api_management.res-1.name
  api_name            = "voycelink-human-resources-api"
  description         = "Upload W8BEN tax form"
  display_name        = "Upload W8BEN tax form"
  method              = "POST"
  operation_id        = "EmployeeController_uploadW8BENForm"
  resource_group_name = azurerm_resource_group.res-0.name
  url_template        = "/employees/w8ben/upload"
  request {
    description = ""
    header {
      default_value = ""
      description   = ""
      name          = "x-tenant-id"
      required      = true
      schema_id     = "6a1d9312b949c321249f10d2"
      type          = ""
      type_name     = "EmployeesW8benUploadPostRequest"
      values        = []
    }
    representation {
      content_type = "multipart/form-data"
      schema_id    = ""
      type_name    = ""
      form_parameter {
        default_value = ""
        description   = "The image file to upload"
        name          = "file"
        required      = true
        schema_id     = ""
        type          = "string"
        type_name     = ""
        values        = []
      }
    }
  }
  response {
    description = "W8BEN tax form uploaded"
    status_code = 200
  }
  depends_on = [
    azurerm_api_management_api.res-348,
  ]
}

resource "azurerm_api_management_api_operation" "res-433" {
  api_management_name = azurerm_api_management.res-1.name
  api_name            = "voycelink-human-resources-api"
  description         = "Register employee salary rate"
  display_name        = "Register employee salary rate"
  method              = "POST"
  operation_id        = "EmployeeRateController_create"
  resource_group_name = azurerm_resource_group.res-0.name
  url_template        = "/employee-rate"
  request {
    description = ""
    header {
      default_value = ""
      description   = ""
      name          = "x-tenant-id"
      required      = true
      schema_id     = "6a1d9312b949c321249f10d2"
      type          = ""
      type_name     = "Employee-ratePostRequest"
      values        = []
    }
    representation {
      content_type = "application/json"
      schema_id    = "6a1d9312b949c321249f10d2"
      type_name    = "SaveEmployeeRateRequestDto"
      example {
        description = ""
        name        = "default"
        summary     = ""
        value = jsonencode({
          communicationType = "voice"
          currency          = "USD"
          employeeId        = "a1b2c3d4-e5f6-7890-abcd-1234567890ef"
          languageId        = 1
          rate              = 150.34
          specialityId      = 1
        })
      }
    }
  }
  response {
    description = "The employee salary rate has been successfully registered."
    status_code = 201
    representation {
      content_type = "application/json"
      schema_id    = "6a1d9312b949c321249f10d2"
      type_name    = "SaveEmployeeRateResponseDto"
      example {
        description = ""
        name        = "default"
        summary     = ""
        value = jsonencode({
          data = {
            employeeId = "a1b2c3d4-e5f6-7890-abcd-1234567890ef"
            message    = "The request was successful"
          }
          message = "The request was successful"
          status  = 200
          success = true
        })
      }
    }
  }
  response {
    description = "Bad request. Validation failed."
    status_code = 400
  }
  response {
    description = "Unauthorized. JWT is missing or invalid."
    status_code = 401
  }
  depends_on = [
    azurerm_api_management_api.res-348,
  ]
}

resource "azurerm_api_management_api_operation" "res-435" {
  api_management_name = azurerm_api_management.res-1.name
  api_name            = "voycelink-human-resources-api"
  description         = "List employee rates by employee ID with optional filters and pagination"
  display_name        = "List employee rates by employee ID with optional filters and pagination"
  method              = "DELETE"
  operation_id        = "EmployeeRateController_desactive"
  resource_group_name = azurerm_resource_group.res-0.name
  url_template        = "/employee-rate/{id}/desactive"
  request {
    description = ""
    header {
      default_value = ""
      description   = ""
      name          = "x-tenant-id"
      required      = true
      schema_id     = "6a1d9312b949c321249f10d2"
      type          = ""
      type_name     = "Employee-rate-id-DesactiveDeleteRequest-3"
      values        = []
    }
    query_parameter {
      default_value = ""
      description   = ""
      name          = "pageSize"
      required      = false
      schema_id     = "6a1d9312b949c321249f10d2"
      type          = "number"
      type_name     = "Employee-rate-id-DesactiveDeleteRequest-1"
      values        = []
    }
    query_parameter {
      default_value = ""
      description   = ""
      name          = "page"
      required      = false
      schema_id     = "6a1d9312b949c321249f10d2"
      type          = "number"
      type_name     = "Employee-rate-id-DesactiveDeleteRequest-2"
      values        = []
    }
  }
  response {
    description = "The employee salary rate has been successfully registered."
    status_code = 200
    representation {
      content_type = "application/json"
      schema_id    = "6a1d9312b949c321249f10d2"
      type_name    = "SaveEmployeeRateResponseDto"
      example {
        description = ""
        name        = "default"
        summary     = ""
        value = jsonencode({
          data = {
            employeeId = "a1b2c3d4-e5f6-7890-abcd-1234567890ef"
            message    = "The request was successful"
          }
          message = "The request was successful"
          status  = 200
          success = true
        })
      }
    }
  }
  response {
    description = "Bad request. Validation failed."
    status_code = 400
  }
  response {
    description = "Unauthorized. JWT is missing or invalid."
    status_code = 401
  }
  template_parameter {
    default_value = ""
    description   = ""
    name          = "id"
    required      = true
    schema_id     = "6a1d9312b949c321249f10d2"
    type          = "string"
    type_name     = "Employee-rate-id-DesactiveDeleteRequest"
    values        = []
  }
  depends_on = [
    azurerm_api_management_api.res-348,
  ]
}

resource "azurerm_api_management_api_operation" "res-437" {
  api_management_name = azurerm_api_management.res-1.name
  api_name            = "voycelink-human-resources-api"
  description         = "List employee rates by employee ID with optional filters and pagination"
  display_name        = "List employee rates by employee ID with optional filters and pagination"
  method              = "GET"
  operation_id        = "EmployeeRateController_getByEmployeeId"
  resource_group_name = azurerm_resource_group.res-0.name
  url_template        = "/employee-rate/{employeeId}/employee"
  request {
    description = ""
    header {
      default_value = ""
      description   = ""
      name          = "x-tenant-id"
      required      = true
      schema_id     = "6a1d9312b949c321249f10d2"
      type          = ""
      type_name     = "Employee-rate-employeeId-EmployeeGetRequest-3"
      values        = []
    }
    query_parameter {
      default_value = ""
      description   = ""
      name          = "pageSize"
      required      = false
      schema_id     = "6a1d9312b949c321249f10d2"
      type          = "number"
      type_name     = "Employee-rate-employeeId-EmployeeGetRequest-1"
      values        = []
    }
    query_parameter {
      default_value = ""
      description   = ""
      name          = "page"
      required      = false
      schema_id     = "6a1d9312b949c321249f10d2"
      type          = "number"
      type_name     = "Employee-rate-employeeId-EmployeeGetRequest-2"
      values        = []
    }
  }
  response {
    description = "The employee salary rate has been successfully registered."
    status_code = 200
    representation {
      content_type = "application/json"
      schema_id    = "6a1d9312b949c321249f10d2"
      type_name    = "SaveEmployeeRateResponseDto"
      example {
        description = ""
        name        = "default"
        summary     = ""
        value = jsonencode({
          data = {
            employeeId = "a1b2c3d4-e5f6-7890-abcd-1234567890ef"
            message    = "The request was successful"
          }
          message = "The request was successful"
          status  = 200
          success = true
        })
      }
    }
  }
  response {
    description = "Not content employee rate by employeeId."
    status_code = 204
  }
  response {
    description = "Bad request. Validation failed."
    status_code = 400
  }
  response {
    description = "Unauthorized. JWT is missing or invalid."
    status_code = 401
  }
  template_parameter {
    default_value = ""
    description   = ""
    name          = "employeeId"
    required      = true
    schema_id     = "6a1d9312b949c321249f10d2"
    type          = "string"
    type_name     = "Employee-rate-employeeId-EmployeeGetRequest"
    values        = []
  }
  depends_on = [
    azurerm_api_management_api.res-348,
  ]
}

resource "azurerm_api_management_api_operation" "res-439" {
  api_management_name = azurerm_api_management.res-1.name
  api_name            = "voycelink-human-resources-api"
  description         = "Download a file"
  display_name        = "Download a file"
  method              = "GET"
  operation_id        = "FileController_download"
  resource_group_name = azurerm_resource_group.res-0.name
  url_template        = "/files/{fileId}"
  request {
    description = ""
    header {
      default_value = ""
      description   = ""
      name          = "x-tenant-id"
      required      = true
      schema_id     = "6a1d9312b949c321249f10d2"
      type          = ""
      type_name     = "Files-fileId-GetRequest-1"
      values        = []
    }
  }
  response {
    description = "List of files"
    status_code = 201
  }
  template_parameter {
    default_value = ""
    description   = ""
    name          = "fileId"
    required      = true
    schema_id     = "6a1d9312b949c321249f10d2"
    type          = "string"
    type_name     = "Files-fileId-GetRequest"
    values        = []
  }
  depends_on = [
    azurerm_api_management_api.res-348,
  ]
}

resource "azurerm_api_management_api_operation" "res-441" {
  api_management_name = azurerm_api_management.res-1.name
  api_name            = "voycelink-human-resources-api"
  description         = "Get a files"
  display_name        = "Get a files"
  method              = "GET"
  operation_id        = "FileController_getAll"
  resource_group_name = azurerm_resource_group.res-0.name
  url_template        = "/files"
  request {
    description = ""
    header {
      default_value = ""
      description   = ""
      name          = "x-tenant-id"
      required      = true
      schema_id     = "6a1d9312b949c321249f10d2"
      type          = ""
      type_name     = "FilesGetRequest"
      values        = []
    }
  }
  response {
    description = "List of files"
    status_code = 201
  }
  depends_on = [
    azurerm_api_management_api.res-348,
  ]
}

resource "azurerm_api_management_api_operation" "res-443" {
  api_management_name = azurerm_api_management.res-1.name
  api_name            = "voycelink-human-resources-api"
  description         = "Get employee ID"
  display_name        = "Get employee ID"
  method              = "GET"
  operation_id        = "FileController_getEmployee"
  resource_group_name = azurerm_resource_group.res-0.name
  url_template        = "/files/employee/{employeeId}"
  request {
    description = ""
    header {
      default_value = ""
      description   = ""
      name          = "x-tenant-id"
      required      = true
      schema_id     = "6a1d9312b949c321249f10d2"
      type          = ""
      type_name     = "FilesEmployee-employeeId-GetRequest-1"
      values        = []
    }
  }
  response {
    description = "List of files"
    status_code = 201
  }
  template_parameter {
    default_value = ""
    description   = ""
    name          = "employeeId"
    required      = true
    schema_id     = "6a1d9312b949c321249f10d2"
    type          = "string"
    type_name     = "FilesEmployee-employeeId-GetRequest"
    values        = []
  }
  depends_on = [
    azurerm_api_management_api.res-348,
  ]
}

resource "azurerm_api_management_api_operation" "res-445" {
  api_management_name = azurerm_api_management.res-1.name
  api_name            = "voycelink-human-resources-api"
  description         = "Upload a file"
  display_name        = "Upload a file"
  method              = "POST"
  operation_id        = "FileController_upload"
  resource_group_name = azurerm_resource_group.res-0.name
  url_template        = "/files"
  request {
    description = "Upload file with additional metadata"
    header {
      default_value = ""
      description   = ""
      name          = "x-tenant-id"
      required      = true
      schema_id     = "6a1d9312b949c321249f10d2"
      type          = ""
      type_name     = "FilesPostRequest"
      values        = []
    }
    representation {
      content_type = "multipart/form-data"
      schema_id    = ""
      type_name    = ""
      form_parameter {
        default_value = ""
        description   = ""
        name          = "file"
        required      = false
        schema_id     = ""
        type          = "string"
        type_name     = ""
        values        = []
      }
      form_parameter {
        default_value = ""
        description   = ""
        name          = "isPublic"
        required      = false
        schema_id     = ""
        type          = "boolean"
        type_name     = ""
        values        = []
      }
      form_parameter {
        default_value = ""
        description   = ""
        name          = "name"
        required      = false
        schema_id     = ""
        type          = "string"
        type_name     = ""
        values        = []
      }
    }
  }
  response {
    description = "The file is uploaded"
    status_code = 201
    representation {
      content_type = "application/json"
      schema_id    = "6a1d9312b949c321249f10d2"
      type_name    = "CreateFileResponseDto"
      example {
        description = ""
        name        = "default"
        summary     = ""
        value = jsonencode({
          data = {
            id = "cm3w6yext0001bohk5c8r454f"
          }
          message = "The request was successful"
          status  = 200
          success = true
        })
      }
    }
  }
  depends_on = [
    azurerm_api_management_api.res-348,
  ]
}

resource "azurerm_api_management_api_operation" "res-447" {
  api_management_name = azurerm_api_management.res-1.name
  api_name            = "voycelink-human-resources-api"
  description         = ""
  display_name        = "FileController_uploadGeneral"
  method              = "POST"
  operation_id        = "FileController_uploadGeneral"
  resource_group_name = azurerm_resource_group.res-0.name
  url_template        = "/files/general"
  request {
    description = "Upload file with additional metadata"
    header {
      default_value = ""
      description   = ""
      name          = "x-tenant-id"
      required      = true
      schema_id     = "6a1d9312b949c321249f10d2"
      type          = ""
      type_name     = "FilesGeneralPostRequest"
      values        = []
    }
    representation {
      content_type = "multipart/form-data"
      schema_id    = ""
      type_name    = ""
      form_parameter {
        default_value = ""
        description   = ""
        name          = "file"
        required      = false
        schema_id     = ""
        type          = "string"
        type_name     = ""
        values        = []
      }
      form_parameter {
        default_value = ""
        description   = ""
        name          = "folder"
        required      = false
        schema_id     = ""
        type          = "string"
        type_name     = ""
        values        = []
      }
      form_parameter {
        default_value = ""
        description   = ""
        name          = "name"
        required      = false
        schema_id     = ""
        type          = "string"
        type_name     = ""
        values        = []
      }
    }
  }
  response {
    description = "The file is uploaded"
    status_code = 201
  }
  depends_on = [
    azurerm_api_management_api.res-348,
  ]
}

resource "azurerm_api_management_api_operation" "res-449" {
  api_management_name = azurerm_api_management.res-1.name
  api_name            = "voycelink-human-resources-api"
  description         = "Create a new leave request"
  display_name        = "Create a new leave request"
  method              = "POST"
  operation_id        = "LeaveRequestController_create"
  resource_group_name = azurerm_resource_group.res-0.name
  url_template        = "/leave-requests"
  request {
    description = ""
    header {
      default_value = ""
      description   = ""
      name          = "x-tenant-id"
      required      = true
      schema_id     = "6a1d9312b949c321249f10d2"
      type          = ""
      type_name     = "Leave-requestsPostRequest"
      values        = []
    }
    representation {
      content_type = "application/json"
      schema_id    = "6a1d9312b949c321249f10d2"
      type_name    = "CreateLeaveRequestRequestDto"
      example {
        description = ""
        name        = "default"
        summary     = ""
        value = jsonencode({
          comments   = "Need urgent leave for personal reasons."
          dateEnd    = "2024-12-10"
          dateStart  = "2024-12-01"
          employeeId = "cm489fa4p0000bf0r3e4i3byq"
          reason     = "Family emergency"
        })
      }
    }
  }
  response {
    description = "Leave request created"
    status_code = 201
    representation {
      content_type = "application/json"
      schema_id    = "6a1d9312b949c321249f10d2"
      type_name    = "CreateLeaveRequestResponseDto"
      example {
        description = ""
        name        = "default"
        summary     = ""
        value = jsonencode({
          data = {
            comments   = "Need urgent leave for personal reasons."
            createdAt  = "2024-12-01T00:00:00Z"
            dateEnd    = "2024-12-10"
            dateStart  = "2024-12-01"
            employeeId = "sy989st080002bf0rp2l89m4nj"
            id         = "cm489st080002bf0rp2ld1uxf"
            reason     = "Family emergency"
            status     = "Pending"
            updatedAt  = "2024-12-01T00:00:00Z"
          }
          message = "The request was successful"
          status  = 200
          success = true
        })
      }
    }
  }
  depends_on = [
    azurerm_api_management_api.res-348,
  ]
}

resource "azurerm_api_management_api_operation" "res-451" {
  api_management_name = azurerm_api_management.res-1.name
  api_name            = "voycelink-human-resources-api"
  description         = "Get leave requests report"
  display_name        = "Get leave requests report"
  method              = "POST"
  operation_id        = "LeaveRequestController_generateLeaveReport"
  resource_group_name = azurerm_resource_group.res-0.name
  url_template        = "/leave-requests/report"
  request {
    description = ""
    header {
      default_value = ""
      description   = ""
      name          = "x-tenant-id"
      required      = true
      schema_id     = "6a1d9312b949c321249f10d2"
      type          = ""
      type_name     = "Leave-requestsReportPostRequest"
      values        = []
    }
    representation {
      content_type = "application/json"
      schema_id    = "6a1d9312b949c321249f10d2"
      type_name    = "GetLeaveRequestsReportRequestDto"
      example {
        description = ""
        name        = "default"
        summary     = ""
        value = jsonencode({
          dateEnd      = "2024-12-10T18:00:00Z"
          dateStart    = "2024-12-01T08:00:00Z"
          employeesIds = ["cm489fa4p0000bf0r3e4i3byq", "cm489fa4p0000bf0r3e4i3bzq"]
        })
      }
    }
  }
  response {
    description = "Leave requests report generated"
    status_code = 200
    representation {
      content_type = "application/json"
      schema_id    = "6a1d9312b949c321249f10d2"
      type_name    = "Leave-requestsReportPost200ApplicationJsonResponse"
      example {
        description = ""
        name        = "default"
        summary     = ""
        value = jsonencode([{
          data = [{
            comments   = "Need urgent leave for personal reasons."
            createdAt  = "2024-12-01T00:00:00Z"
            dateEnd    = "2024-12-10"
            dateStart  = "2024-12-01"
            employeeId = "sy989st080002bf0rp2l89m4nj"
            id         = "cm489st080002bf0rp2ld1uxf"
            reason     = "Family emergency"
            status     = "Pending"
            updatedAt  = "2024-12-01T00:00:00Z"
          }]
          message = "The request was successful"
          status  = 200
          success = true
        }])
      }
    }
  }
  response {
    description = "Employees not found or invalid time range"
    status_code = 400
  }
  depends_on = [
    azurerm_api_management_api.res-348,
  ]
}

resource "azurerm_api_management_api_operation" "res-453" {
  api_management_name = azurerm_api_management.res-1.name
  api_name            = "voycelink-human-resources-api"
  description         = "Get all leave requests"
  display_name        = "Get all leave requests"
  method              = "GET"
  operation_id        = "LeaveRequestController_getAll"
  resource_group_name = azurerm_resource_group.res-0.name
  url_template        = "/leave-requests?dateStart={dateStart}&dateEnd={dateEnd}"
  request {
    description = ""
    header {
      default_value = ""
      description   = ""
      name          = "x-tenant-id"
      required      = true
      schema_id     = "6a1d9312b949c321249f10d2"
      type          = ""
      type_name     = "Leave-requestsGetRequest-8"
      values        = []
    }
    query_parameter {
      default_value = ""
      description   = "Number of records to skip (pagination)"
      name          = "skip"
      required      = false
      schema_id     = "6a1d9312b949c321249f10d2"
      type          = "number"
      type_name     = "Leave-requestsGetRequest"
      values        = []
    }
    query_parameter {
      default_value = ""
      description   = "Number of records to take (pagination)"
      name          = "take"
      required      = false
      schema_id     = "6a1d9312b949c321249f10d2"
      type          = "number"
      type_name     = "Leave-requestsGetRequest-1"
      values        = []
    }
    query_parameter {
      default_value = ""
      description   = "Search keyword for filtering by name or other fields"
      name          = "search"
      required      = false
      schema_id     = "6a1d9312b949c321249f10d2"
      type          = "string"
      type_name     = "Leave-requestsGetRequest-2"
      values        = []
    }
    query_parameter {
      default_value = ""
      description   = "Filter by positions (comma-separated values)"
      name          = "position"
      required      = false
      schema_id     = "6a1d9312b949c321249f10d2"
      type          = "array"
      type_name     = "Leave-requestsGetRequest-3"
      values        = []
    }
    query_parameter {
      default_value = ""
      description   = "Filter by department ID"
      name          = "department"
      required      = false
      schema_id     = "6a1d9312b949c321249f10d2"
      type          = "array"
      type_name     = "Leave-requestsGetRequest-4"
      values        = []
    }
    query_parameter {
      default_value = ""
      description   = "Filter by status"
      name          = "status"
      required      = false
      schema_id     = "6a1d9312b949c321249f10d2"
      type          = "array"
      type_name     = "Leave-requestsGetRequest-5"
      values        = []
    }
  }
  response {
    description = "Leave requests retrieved"
    status_code = 200
    representation {
      content_type = "application/json"
      schema_id    = "6a1d9312b949c321249f10d2"
      type_name    = "Leave-requestsGet200ApplicationJsonResponse"
      example {
        description = ""
        name        = "default"
        summary     = ""
        value = jsonencode([{
          data = [{
            comments   = "Need urgent leave for personal reasons."
            createdAt  = "2024-12-01T00:00:00Z"
            dateEnd    = "2024-12-10"
            dateStart  = "2024-12-01"
            employeeId = "sy989st080002bf0rp2l89m4nj"
            id         = "cm489st080002bf0rp2ld1uxf"
            reason     = "Family emergency"
            status     = "Pending"
            updatedAt  = "2024-12-01T00:00:00Z"
          }]
          message = "The request was successful"
          status  = 200
          success = true
        }])
      }
    }
  }
  template_parameter {
    default_value = ""
    description   = "The start date and time for the report"
    name          = "dateStart"
    required      = true
    schema_id     = "6a1d9312b949c321249f10d2"
    type          = "string"
    type_name     = "Leave-requestsGetRequest-6"
    values        = []
  }
  template_parameter {
    default_value = ""
    description   = "The end date and time for the report"
    name          = "dateEnd"
    required      = true
    schema_id     = "6a1d9312b949c321249f10d2"
    type          = "string"
    type_name     = "Leave-requestsGetRequest-7"
    values        = []
  }
  depends_on = [
    azurerm_api_management_api.res-348,
  ]
}

resource "azurerm_api_management_api_operation" "res-455" {
  api_management_name = azurerm_api_management.res-1.name
  api_name            = "voycelink-human-resources-api"
  description         = "Get NDA, defaults to latest version"
  display_name        = "Get NDA, defaults to latest version"
  method              = "GET"
  operation_id        = "NDAController_getNDA"
  resource_group_name = azurerm_resource_group.res-0.name
  url_template        = "/nda"
  request {
    description = ""
    header {
      default_value = ""
      description   = ""
      name          = "x-tenant-id"
      required      = true
      schema_id     = "6a1d9312b949c321249f10d2"
      type          = ""
      type_name     = "NdaGetRequest-1"
      values        = []
    }
    query_parameter {
      default_value = ""
      description   = "NDA version"
      name          = "version"
      required      = false
      schema_id     = "6a1d9312b949c321249f10d2"
      type          = "string"
      type_name     = "NdaGetRequest"
      values        = []
    }
  }
  response {
    description = "NDA found"
    status_code = 200
    representation {
      content_type = "application/json"
      schema_id    = "6a1d9312b949c321249f10d2"
      type_name    = "GetNDAResponseRequestDto"
      example {
        description = ""
        name        = "default"
        summary     = ""
        value = jsonencode({
          fileUrl = "https://example.com/nda.pdf"
          version = "string"
        })
      }
    }
  }
  depends_on = [
    azurerm_api_management_api.res-348,
  ]
}

resource "azurerm_api_management_api_operation" "res-457" {
  api_management_name = azurerm_api_management.res-1.name
  api_name            = "voycelink-human-resources-api"
  description         = "Sign an NDA"
  display_name        = "Sign an NDA"
  method              = "POST"
  operation_id        = "NDAController_signNDA"
  resource_group_name = azurerm_resource_group.res-0.name
  url_template        = "/nda/sign"
  request {
    description = ""
    header {
      default_value = ""
      description   = ""
      name          = "x-tenant-id"
      required      = true
      schema_id     = "6a1d9312b949c321249f10d2"
      type          = ""
      type_name     = "NdaSignPostRequest"
      values        = []
    }
    representation {
      content_type = "multipart/form-data"
      schema_id    = ""
      type_name    = ""
      form_parameter {
        default_value = ""
        description   = "NDA version"
        name          = "version"
        required      = true
        schema_id     = ""
        type          = "string"
        type_name     = ""
        values        = []
      }
      form_parameter {
        default_value = ""
        description   = "PDF File of NDA signed"
        name          = "file"
        required      = true
        schema_id     = ""
        type          = "string"
        type_name     = ""
        values        = []
      }
    }
  }
  response {
    description = "NDA signed"
    status_code = 200
    representation {
      content_type = "application/json"
      schema_id    = "6a1d9312b949c321249f10d2"
      type_name    = "SignNDAResponseDto"
      example {
        description = ""
        name        = "default"
        summary     = ""
        value = jsonencode({
          fileUrl = "https://example.com/signed-nda.pdf"
        })
      }
    }
  }
  depends_on = [
    azurerm_api_management_api.res-348,
  ]
}

resource "azurerm_api_management_api_operation" "res-459" {
  api_management_name = azurerm_api_management.res-1.name
  api_name            = "voycelink-human-resources-api"
  description         = "Get onboarding stages and steps filtered by user type and active only"
  display_name        = "Get onboarding stages and steps filtered by user type and active only"
  method              = "GET"
  operation_id        = "OnboardingController_getStages"
  resource_group_name = azurerm_resource_group.res-0.name
  url_template        = "/onboarding/onboarding_stage/{user_type}"
  request {
    description = ""
    header {
      default_value = ""
      description   = ""
      name          = "x-tenant-id"
      required      = true
      schema_id     = "6a1d9312b949c321249f10d2"
      type          = ""
      type_name     = "OnboardingOnboarding_stage-user_type-GetRequest-1"
      values        = []
    }
  }
  response {
    description = ""
    status_code = 200
    representation {
      content_type = "application/json"
      schema_id    = "6a1d9312b949c321249f10d2"
      type_name    = "OnboardingOnboarding_stage-user_type-Get200ApplicationJsonResponse"
      example {
        description = ""
        name        = "default"
        summary     = ""
        value = jsonencode([{
          active      = true
          description = "string"
          id          = 0
          index       = 0
          steps = [{
            active      = true
            description = "string"
            id          = 0
            index       = 0
            optional    = true
            title       = "string"
            type        = "string"
            url_info    = "string"
            usertype    = "string"
          }]
          title = "string"
        }])
      }
    }
  }
  template_parameter {
    default_value = ""
    description   = ""
    name          = "user_type"
    required      = true
    schema_id     = "6a1d9312b949c321249f10d2"
    type          = "string"
    type_name     = "OnboardingOnboarding_stage-user_type-GetRequest"
    values        = []
  }
  depends_on = [
    azurerm_api_management_api.res-348,
  ]
}

resource "azurerm_api_management_api_operation" "res-461" {
  api_management_name = azurerm_api_management.res-1.name
  api_name            = "voycelink-human-resources-api"
  description         = "Update an onboarding stage by id"
  display_name        = "Update an onboarding stage by id"
  method              = "PATCH"
  operation_id        = "OnboardingController_updateStage"
  resource_group_name = azurerm_resource_group.res-0.name
  url_template        = "/onboarding/onboarding_stage/{id}"
  request {
    description = ""
    header {
      default_value = ""
      description   = ""
      name          = "x-tenant-id"
      required      = true
      schema_id     = "6a1d9312b949c321249f10d2"
      type          = ""
      type_name     = "OnboardingOnboarding_stage-id-PatchRequest-1"
      values        = []
    }
    representation {
      content_type = "application/json"
      schema_id    = "6a1d9312b949c321249f10d2"
      type_name    = "UpdateStageRequestDto"
      example {
        description = ""
        name        = "default"
        summary     = ""
        value       = jsonencode({})
      }
    }
  }
  response {
    description = ""
    status_code = 200
  }
  template_parameter {
    default_value = ""
    description   = ""
    name          = "id"
    required      = true
    schema_id     = "6a1d9312b949c321249f10d2"
    type          = "string"
    type_name     = "OnboardingOnboarding_stage-id-PatchRequest"
    values        = []
  }
  depends_on = [
    azurerm_api_management_api.res-348,
  ]
}

resource "azurerm_api_management_api_operation" "res-463" {
  api_management_name = azurerm_api_management.res-1.name
  api_name            = "voycelink-human-resources-api"
  description         = "Update an onboarding step by id. Accepts multipart form with optional file to upload and replace url_info"
  display_name        = "Update an onboarding step by id. Accepts multipart form with optional file to upload and replace url_info"
  method              = "PATCH"
  operation_id        = "OnboardingController_updateStep"
  resource_group_name = azurerm_resource_group.res-0.name
  url_template        = "/onboarding/onboarding_steps/{id}"
  request {
    description = ""
    header {
      default_value = ""
      description   = ""
      name          = "x-tenant-id"
      required      = true
      schema_id     = "6a1d9312b949c321249f10d2"
      type          = ""
      type_name     = "OnboardingOnboarding_steps-id-PatchRequest-1"
      values        = []
    }
    representation {
      content_type = "multipart/form-data"
      schema_id    = ""
      type_name    = ""
      form_parameter {
        default_value = ""
        description   = ""
        name          = "active"
        required      = false
        schema_id     = ""
        type          = "string"
        type_name     = ""
        values        = []
      }
      form_parameter {
        default_value = ""
        description   = ""
        name          = "url_info"
        required      = false
        schema_id     = ""
        type          = "string"
        type_name     = ""
        values        = []
      }
      form_parameter {
        default_value = ""
        description   = ""
        name          = "file"
        required      = false
        schema_id     = ""
        type          = "string"
        type_name     = ""
        values        = []
      }
    }
  }
  response {
    description = ""
    status_code = 200
  }
  template_parameter {
    default_value = ""
    description   = ""
    name          = "id"
    required      = true
    schema_id     = "6a1d9312b949c321249f10d2"
    type          = "string"
    type_name     = "OnboardingOnboarding_steps-id-PatchRequest"
    values        = []
  }
  depends_on = [
    azurerm_api_management_api.res-348,
  ]
}

resource "azurerm_api_management_api_operation" "res-465" {
  api_management_name = azurerm_api_management.res-1.name
  api_name            = "voycelink-human-resources-api"
  description         = "Get a payroll method by employeeId"
  display_name        = "Get a payroll method by employeeId"
  method              = "GET"
  operation_id        = "PayrollController_async"
  resource_group_name = azurerm_resource_group.res-0.name
  url_template        = "/payroll-method/{employeeId}"
  request {
    description = ""
    header {
      default_value = ""
      description   = ""
      name          = "x-tenant-id"
      required      = true
      schema_id     = "6a1d9312b949c321249f10d2"
      type          = ""
      type_name     = "Payroll-method-employeeId-GetRequest-1"
      values        = []
    }
  }
  response {
    description = ""
    status_code = 200
  }
  template_parameter {
    default_value = ""
    description   = ""
    name          = "employeeId"
    required      = true
    schema_id     = "6a1d9312b949c321249f10d2"
    type          = "string"
    type_name     = "Payroll-method-employeeId-GetRequest"
    values        = []
  }
  depends_on = [
    azurerm_api_management_api.res-348,
  ]
}

resource "azurerm_api_management_api_operation" "res-467" {
  api_management_name = azurerm_api_management.res-1.name
  api_name            = "voycelink-human-resources-api"
  description         = "Create a new payroll method"
  display_name        = "Create a new payroll method"
  method              = "POST"
  operation_id        = "PayrollController_createMethod"
  resource_group_name = azurerm_resource_group.res-0.name
  url_template        = "/payroll-method"
  request {
    description = ""
    header {
      default_value = ""
      description   = ""
      name          = "x-tenant-id"
      required      = true
      schema_id     = "6a1d9312b949c321249f10d2"
      type          = ""
      type_name     = "Payroll-methodPostRequest"
      values        = []
    }
    representation {
      content_type = "application/json"
      schema_id    = "6a1d9312b949c321249f10d2"
      type_name    = "CreatePayrollMethodRequestDto"
      example {
        description = ""
        name        = "default"
        summary     = ""
        value = jsonencode({
          accountNumber = ""
          bankName      = ""
          country       = ""
          currency      = ""
          employeeId    = ""
          identifier    = ""
          owner         = "John Doe"
          paymentDate   = ""
          routingNumber = ""
          serviceName   = ""
          swiftCode     = ""
          type          = ""
        })
      }
    }
  }
  response {
    description = ""
    status_code = 201
  }
  depends_on = [
    azurerm_api_management_api.res-348,
  ]
}

resource "azurerm_api_management_api_operation" "res-469" {
  api_management_name = azurerm_api_management.res-1.name
  api_name            = "voycelink-human-resources-api"
  description         = "Dashboard Payroll"
  display_name        = "Dashboard Payroll"
  method              = "GET"
  operation_id        = "PayrollController_dashboard"
  resource_group_name = azurerm_resource_group.res-0.name
  url_template        = "/payrolls/dashboard"
  request {
    description = ""
    header {
      default_value = ""
      description   = ""
      name          = "x-tenant-id"
      required      = true
      schema_id     = "6a1d9312b949c321249f10d2"
      type          = ""
      type_name     = "PayrollsDashboardGetRequest-2"
      values        = []
    }
    query_parameter {
      default_value = ""
      description   = ""
      name          = "year"
      required      = false
      schema_id     = "6a1d9312b949c321249f10d2"
      type          = "number"
      type_name     = "PayrollsDashboardGetRequest"
      values        = []
    }
    query_parameter {
      default_value = ""
      description   = ""
      name          = "month"
      required      = false
      schema_id     = "6a1d9312b949c321249f10d2"
      type          = "number"
      type_name     = "PayrollsDashboardGetRequest-1"
      values        = []
    }
  }
  response {
    description = "Dasboard of payroll"
    status_code = 200
  }
  depends_on = [
    azurerm_api_management_api.res-348,
  ]
}

resource "azurerm_api_management_api_operation" "res-471" {
  api_management_name = azurerm_api_management.res-1.name
  api_name            = "voycelink-human-resources-api"
  description         = "Get a payroll"
  display_name        = "Get a payroll"
  method              = "GET"
  operation_id        = "PayrollController_getAll"
  resource_group_name = azurerm_resource_group.res-0.name
  url_template        = "/payrolls"
  request {
    description = ""
    header {
      default_value = ""
      description   = ""
      name          = "x-tenant-id"
      required      = true
      schema_id     = "6a1d9312b949c321249f10d2"
      type          = ""
      type_name     = "PayrollsGetRequest-9"
      values        = []
    }
    query_parameter {
      default_value = ""
      description   = "Name of employee"
      name          = "search"
      required      = false
      schema_id     = "6a1d9312b949c321249f10d2"
      type          = "string"
      type_name     = "PayrollsGetRequest"
      values        = []
    }
    query_parameter {
      default_value = ""
      description   = "Employee Id"
      name          = "employeeId"
      required      = false
      schema_id     = "6a1d9312b949c321249f10d2"
      type          = "string"
      type_name     = "PayrollsGetRequest-1"
      values        = []
    }
    query_parameter {
      default_value = ""
      description   = "Type of payment"
      name          = "typePayment"
      required      = false
      schema_id     = "6a1d9312b949c321249f10d2"
      type          = "string"
      type_name     = "PayrollsGetRequest-2"
      values        = []
    }
    query_parameter {
      default_value = ""
      description   = "Status of payroll"
      name          = "status"
      required      = false
      schema_id     = "6a1d9312b949c321249f10d2"
      type          = "string"
      type_name     = "PayrollsGetRequest-3"
      values        = []
    }
    query_parameter {
      default_value = ""
      description   = "Number of month"
      name          = "month"
      required      = false
      schema_id     = "6a1d9312b949c321249f10d2"
      type          = "number"
      type_name     = "PayrollsGetRequest-4"
      values        = []
    }
    query_parameter {
      default_value = ""
      description   = "Type of payroll"
      name          = "type"
      required      = false
      schema_id     = "6a1d9312b949c321249f10d2"
      type          = "string"
      type_name     = "PayrollsGetRequest-5"
      values        = []
    }
    query_parameter {
      default_value = ""
      description   = "Current page number (for pagination)"
      name          = "skip"
      required      = false
      schema_id     = "6a1d9312b949c321249f10d2"
      type          = "number"
      type_name     = "PayrollsGetRequest-6"
      values        = []
    }
    query_parameter {
      default_value = ""
      description   = "Number of items per page (for pagination)"
      name          = "take"
      required      = false
      schema_id     = "6a1d9312b949c321249f10d2"
      type          = "number"
      type_name     = "PayrollsGetRequest-7"
      values        = []
    }
    query_parameter {
      default_value = ""
      description   = "Customer Id"
      name          = "customerId"
      required      = false
      schema_id     = "6a1d9312b949c321249f10d2"
      type          = "string"
      type_name     = "PayrollsGetRequest-8"
      values        = []
    }
  }
  response {
    description = "List of payroll"
    status_code = 200
    representation {
      content_type = "application/json"
      schema_id    = "6a1d9312b949c321249f10d2"
      type_name    = "PaginatedPayrollResponseDto"
      example {
        description = ""
        name        = "default"
        summary     = ""
        value = jsonencode({
          data = [{
            changes = [{
              approvedData = {
                date     = "2025-08-03T02:31:55Z"
                email    = "luisbastidas.1993@gmail.com"
                id       = "cmcc6n9lr0004caus8h5o3x3l"
                name     = "Luis Bastidas"
                photoUrl = "https://voycelinkdev.azureedge.net/public/users/cmcc6n9lr0004caus8h5o3x3l/profile-picture-7e95ad7b-0d36-456a-95d2-6eea9ae25ca5/6e5046a2-72a0-4680-81bc-46ddb24338f2.jpg"
              }
              editClose = {
                date     = "2025-08-03T02:31:55Z"
                email    = "luisbastidas.1993@gmail.com"
                id       = "cmcc6n9lr0004caus8h5o3x3l"
                name     = "Luis Bastidas"
                photoUrl = "https://voycelinkdev.azureedge.net/public/users/cmcc6n9lr0004caus8h5o3x3l/profile-picture-7e95ad7b-0d36-456a-95d2-6eea9ae25ca5/6e5046a2-72a0-4680-81bc-46ddb24338f2.jpg"
              }
            }]
            cycle = {
              endDate   = "2025-08-31T05:00:00Z"
              startDate = "2025-08-01T05:00:00Z"
            }
            id              = "cmdvqf8jg0002yjg0rngu1vs1"
            invoice         = "af95c4ba-ec8e-4075-8fe6-4d499dc5c805.pdf"
            paymentDate     = "2025-09-10T05:00:00Z"
            returnedInvoice = false
            totalAmount     = 185.6
          }]
          message = "The request was successful"
          status  = 200
          success = true
        })
      }
    }
  }
  depends_on = [
    azurerm_api_management_api.res-348,
  ]
}

resource "azurerm_api_management_api_operation" "res-473" {
  api_management_name = azurerm_api_management.res-1.name
  api_name            = "voycelink-human-resources-api"
  description         = "Get a payroll by date"
  display_name        = "Get a payroll by date"
  method              = "GET"
  operation_id        = "PayrollController_getAllByDate"
  resource_group_name = azurerm_resource_group.res-0.name
  url_template        = "/payrolls/paid?month={month}&year={year}&skip={skip}&take={take}"
  request {
    description = ""
    header {
      default_value = ""
      description   = ""
      name          = "x-tenant-id"
      required      = true
      schema_id     = "6a1d9312b949c321249f10d2"
      type          = ""
      type_name     = "PayrollsPaidGetRequest-4"
      values        = []
    }
  }
  response {
    description = "List of payroll by date"
    status_code = 200
    representation {
      content_type = "application/json"
      schema_id    = "6a1d9312b949c321249f10d2"
      type_name    = "GetPayrollByDateResponseDto"
      example {
        description = ""
        name        = "default"
        summary     = ""
        value = jsonencode({
          PayCycle    = "string"
          amount      = 0
          id          = "string"
          paymentDate = "string"
          status      = "string"
        })
      }
    }
  }
  template_parameter {
    default_value = ""
    description   = "motth"
    name          = "month"
    required      = true
    schema_id     = "6a1d9312b949c321249f10d2"
    type          = "number"
    type_name     = "PayrollsPaidGetRequest"
    values        = []
  }
  template_parameter {
    default_value = ""
    description   = "year"
    name          = "year"
    required      = true
    schema_id     = "6a1d9312b949c321249f10d2"
    type          = "number"
    type_name     = "PayrollsPaidGetRequest-1"
    values        = []
  }
  template_parameter {
    default_value = ""
    description   = "Current page number (for pagination)"
    name          = "skip"
    required      = true
    schema_id     = "6a1d9312b949c321249f10d2"
    type          = "number"
    type_name     = "PayrollsPaidGetRequest-2"
    values        = []
  }
  template_parameter {
    default_value = ""
    description   = "Number of items per page (for pagination)"
    name          = "take"
    required      = true
    schema_id     = "6a1d9312b949c321249f10d2"
    type          = "number"
    type_name     = "PayrollsPaidGetRequest-3"
    values        = []
  }
  depends_on = [
    azurerm_api_management_api.res-348,
  ]
}

resource "azurerm_api_management_api_operation" "res-475" {
  api_management_name = azurerm_api_management.res-1.name
  api_name            = "voycelink-human-resources-api"
  description         = "Get payroll by Agent - Closed"
  display_name        = "Get payroll by Agent - Closed"
  method              = "GET"
  operation_id        = "PayrollController_getByAgent"
  resource_group_name = azurerm_resource_group.res-0.name
  url_template        = "/payrolls/agent"
  request {
    description = ""
    header {
      default_value = ""
      description   = ""
      name          = "x-tenant-id"
      required      = true
      schema_id     = "6a1d9312b949c321249f10d2"
      type          = ""
      type_name     = "PayrollsAgentGetRequest"
      values        = []
    }
  }
  response {
    description = "Get payroll by Agent - Closed"
    status_code = 200
    representation {
      content_type = "application/json"
      schema_id    = "6a1d9312b949c321249f10d2"
      type_name    = "PaginatedPayrollResponseDto"
      example {
        description = ""
        name        = "default"
        summary     = ""
        value = jsonencode({
          data = [{
            changes = [{
              approvedData = {
                date     = "2025-08-03T02:31:55Z"
                email    = "luisbastidas.1993@gmail.com"
                id       = "cmcc6n9lr0004caus8h5o3x3l"
                name     = "Luis Bastidas"
                photoUrl = "https://voycelinkdev.azureedge.net/public/users/cmcc6n9lr0004caus8h5o3x3l/profile-picture-7e95ad7b-0d36-456a-95d2-6eea9ae25ca5/6e5046a2-72a0-4680-81bc-46ddb24338f2.jpg"
              }
              editClose = {
                date     = "2025-08-03T02:31:55Z"
                email    = "luisbastidas.1993@gmail.com"
                id       = "cmcc6n9lr0004caus8h5o3x3l"
                name     = "Luis Bastidas"
                photoUrl = "https://voycelinkdev.azureedge.net/public/users/cmcc6n9lr0004caus8h5o3x3l/profile-picture-7e95ad7b-0d36-456a-95d2-6eea9ae25ca5/6e5046a2-72a0-4680-81bc-46ddb24338f2.jpg"
              }
            }]
            cycle = {
              endDate   = "2025-08-31T05:00:00Z"
              startDate = "2025-08-01T05:00:00Z"
            }
            id              = "cmdvqf8jg0002yjg0rngu1vs1"
            invoice         = "af95c4ba-ec8e-4075-8fe6-4d499dc5c805.pdf"
            paymentDate     = "2025-09-10T05:00:00Z"
            returnedInvoice = false
            totalAmount     = 185.6
          }]
          message = "The request was successful"
          status  = 200
          success = true
        })
      }
    }
  }
  depends_on = [
    azurerm_api_management_api.res-348,
  ]
}

resource "azurerm_api_management_api_operation" "res-477" {
  api_management_name = azurerm_api_management.res-1.name
  api_name            = "voycelink-human-resources-api"
  description         = "Get payroll by Agent Id"
  display_name        = "Get payroll by Agent Id"
  method              = "GET"
  operation_id        = "PayrollController_getByAgentId"
  resource_group_name = azurerm_resource_group.res-0.name
  url_template        = "/payrolls/agent/{id}"
  request {
    description = ""
    header {
      default_value = ""
      description   = ""
      name          = "x-tenant-id"
      required      = true
      schema_id     = "6a1d9312b949c321249f10d2"
      type          = ""
      type_name     = "PayrollsAgent-id-GetRequest-1"
      values        = []
    }
  }
  response {
    description = "Get payroll by Agent Id"
    status_code = 200
    representation {
      content_type = "application/json"
      schema_id    = "6a1d9312b949c321249f10d2"
      type_name    = "GetPayrollById"
      example {
        description = ""
        name        = "default"
        summary     = ""
        value = jsonencode({
          paymentDate = "2025-09-10T05:00:00Z"
          paymentUnit = "185.6"
          periodicity = "monthly"
        })
      }
    }
  }
  template_parameter {
    default_value = ""
    description   = ""
    name          = "id"
    required      = true
    schema_id     = "6a1d9312b949c321249f10d2"
    type          = "string"
    type_name     = "PayrollsAgent-id-GetRequest"
    values        = []
  }
  depends_on = [
    azurerm_api_management_api.res-348,
  ]
}

resource "azurerm_api_management_api_operation" "res-479" {
  api_management_name = azurerm_api_management.res-1.name
  api_name            = "voycelink-human-resources-api"
  description         = "Get external excel template"
  display_name        = "Get external excel template"
  method              = "GET"
  operation_id        = "PayrollController_getExternalExcelTemplate"
  resource_group_name = azurerm_resource_group.res-0.name
  url_template        = "/payrolls/external-excel-template"
  request {
    description = ""
    header {
      default_value = ""
      description   = ""
      name          = "x-tenant-id"
      required      = true
      schema_id     = "6a1d9312b949c321249f10d2"
      type          = ""
      type_name     = "PayrollsExternal-excel-templateGetRequest"
      values        = []
    }
  }
  response {
    description = "External excel template retrieved successfully"
    status_code = 200
    representation {
      content_type = "application/vnd.openxmlformats-officedocument.spreadsheetml.sheet"
      schema_id    = "6a1d9312b949c321249f10d2"
      type_name    = "PayrollsExternal-excel-templateGet200ApplicationVnd-openxmlformats-officedocument-spreadsheetml-sheetResponse"
      example {
        description = ""
        name        = "default"
        summary     = ""
        value       = "<PayrollsExternal-excel-templateGet200ApplicationVnd-openxmlformats-officedocument-spreadsheetml-sheetResponse>string</PayrollsExternal-excel-templateGet200ApplicationVnd-openxmlformats-officedocument-spreadsheetml-sheetResponse>"
      }
    }
  }
  depends_on = [
    azurerm_api_management_api.res-348,
  ]
}

resource "azurerm_api_management_api_operation" "res-481" {
  api_management_name = azurerm_api_management.res-1.name
  api_name            = "voycelink-human-resources-api"
  description         = "Get invoice by payroll ID"
  display_name        = "Get invoice by payroll ID"
  method              = "GET"
  operation_id        = "PayrollController_getInvoice"
  resource_group_name = azurerm_resource_group.res-0.name
  url_template        = "/payrolls/invoice/{id}"
  request {
    description = ""
    header {
      default_value = ""
      description   = ""
      name          = "x-tenant-id"
      required      = true
      schema_id     = "6a1d9312b949c321249f10d2"
      type          = ""
      type_name     = "PayrollsInvoice-id-GetRequest-1"
      values        = []
    }
  }
  response {
    description = "Invoice retrieved successfully"
    status_code = 200
    representation {
      content_type = "application/json"
      schema_id    = "6a1d9312b949c321249f10d2"
      type_name    = "GetInvoiceResponseDto"
      example {
        description = ""
        name        = "default"
        summary     = ""
        value = jsonencode({
          id      = "string"
          invoice = "string"
        })
      }
    }
  }
  template_parameter {
    default_value = ""
    description   = ""
    name          = "id"
    required      = true
    schema_id     = "6a1d9312b949c321249f10d2"
    type          = "string"
    type_name     = "PayrollsInvoice-id-GetRequest"
    values        = []
  }
  depends_on = [
    azurerm_api_management_api.res-348,
  ]
}

resource "azurerm_api_management_api_operation" "res-483" {
  api_management_name = azurerm_api_management.res-1.name
  api_name            = "voycelink-human-resources-api"
  description         = "Import payroll for Excel"
  display_name        = "Import payroll for Excel"
  method              = "PUT"
  operation_id        = "PayrollController_importPayroll"
  resource_group_name = azurerm_resource_group.res-0.name
  url_template        = "/payrolls/import"
  request {
    description = ""
    header {
      default_value = ""
      description   = ""
      name          = "x-tenant-id"
      required      = true
      schema_id     = "6a1d9312b949c321249f10d2"
      type          = ""
      type_name     = "PayrollsImportPutRequest"
      values        = []
    }
  }
  response {
    description = "Payroll imported successfully"
    status_code = 200
  }
  depends_on = [
    azurerm_api_management_api.res-348,
  ]
}

resource "azurerm_api_management_api_operation" "res-485" {
  api_management_name = azurerm_api_management.res-1.name
  api_name            = "voycelink-human-resources-api"
  description         = "Get excel report"
  display_name        = "Get excel report"
  method              = "GET"
  operation_id        = "PayrollController_reportExcel"
  resource_group_name = azurerm_resource_group.res-0.name
  url_template        = "/payroll-method/report/excel"
  request {
    description = ""
    header {
      default_value = ""
      description   = ""
      name          = "x-tenant-id"
      required      = true
      schema_id     = "6a1d9312b949c321249f10d2"
      type          = ""
      type_name     = "Payroll-methodReportExcelGetRequest"
      values        = []
    }
  }
  response {
    description = ""
    status_code = 200
  }
  depends_on = [
    azurerm_api_management_api.res-348,
  ]
}

resource "azurerm_api_management_api_operation" "res-487" {
  api_management_name = azurerm_api_management.res-1.name
  api_name            = "voycelink-human-resources-api"
  description         = "Payroll payment"
  display_name        = "Payroll payment"
  method              = "GET"
  operation_id        = "PayrollController_sendPayroll"
  resource_group_name = azurerm_resource_group.res-0.name
  url_template        = "/payrolls/pay-export?type={type}"
  request {
    description = ""
    header {
      default_value = ""
      description   = ""
      name          = "x-tenant-id"
      required      = true
      schema_id     = "6a1d9312b949c321249f10d2"
      type          = ""
      type_name     = "PayrollsPay-exportGetRequest-3"
      values        = []
    }
    query_parameter {
      default_value = ""
      description   = ""
      name          = "month"
      required      = false
      schema_id     = "6a1d9312b949c321249f10d2"
      type          = "number"
      type_name     = "PayrollsPay-exportGetRequest-1"
      values        = []
    }
    query_parameter {
      default_value = ""
      description   = ""
      name          = "year"
      required      = false
      schema_id     = "6a1d9312b949c321249f10d2"
      type          = "number"
      type_name     = "PayrollsPay-exportGetRequest-2"
      values        = []
    }
  }
  response {
    description = "Payroll payment"
    status_code = 200
  }
  template_parameter {
    default_value = ""
    description   = ""
    name          = "type"
    required      = true
    schema_id     = "6a1d9312b949c321249f10d2"
    type          = "string"
    type_name     = "PayrollsPay-exportGetRequest"
    values        = []
  }
  depends_on = [
    azurerm_api_management_api.res-348,
  ]
}

resource "azurerm_api_management_api_operation" "res-489" {
  api_management_name = azurerm_api_management.res-1.name
  api_name            = "voycelink-human-resources-api"
  description         = "Update a payroll method"
  display_name        = "Update a payroll method"
  method              = "PATCH"
  operation_id        = "PayrollController_updateMethod"
  resource_group_name = azurerm_resource_group.res-0.name
  url_template        = "/payroll-method/{payrollMethodId}"
  request {
    description = ""
    header {
      default_value = ""
      description   = ""
      name          = "x-tenant-id"
      required      = true
      schema_id     = "6a1d9312b949c321249f10d2"
      type          = ""
      type_name     = "Payroll-method-payrollMethodId-PatchRequest-1"
      values        = []
    }
    representation {
      content_type = "application/json"
      schema_id    = "6a1d9312b949c321249f10d2"
      type_name    = "UpdatePayrollMethodRequestDto"
      example {
        description = ""
        name        = "default"
        summary     = ""
        value = jsonencode({
          accountNumber = ""
          bankName      = ""
          country       = ""
          currency      = ""
          identifier    = ""
          owner         = "John Doe"
          paymentDate   = ""
          routingNumber = ""
          serviceName   = ""
          swiftCode     = ""
          type          = ""
        })
      }
    }
  }
  response {
    description = ""
    status_code = 200
  }
  template_parameter {
    default_value = ""
    description   = ""
    name          = "payrollMethodId"
    required      = true
    schema_id     = "6a1d9312b949c321249f10d2"
    type          = "string"
    type_name     = "Payroll-method-payrollMethodId-PatchRequest"
    values        = []
  }
  depends_on = [
    azurerm_api_management_api.res-348,
  ]
}

resource "azurerm_api_management_api_operation" "res-491" {
  api_management_name = azurerm_api_management.res-1.name
  api_name            = "voycelink-human-resources-api"
  description         = "Toggle returnedInvoice by payroll ID"
  display_name        = "Toggle returnedInvoice by payroll ID"
  method              = "PUT"
  operation_id        = "PayrollController_updateReturnedInvoice"
  resource_group_name = azurerm_resource_group.res-0.name
  url_template        = "/payrolls/returned-invoice/{payrollId}"
  request {
    description = ""
    header {
      default_value = ""
      description   = ""
      name          = "x-tenant-id"
      required      = true
      schema_id     = "6a1d9312b949c321249f10d2"
      type          = ""
      type_name     = "PayrollsReturned-invoice-payrollId-PutRequest-1"
      values        = []
    }
  }
  response {
    description = "returnedInvoice toggled successfully"
    status_code = 200
  }
  template_parameter {
    default_value = ""
    description   = ""
    name          = "payrollId"
    required      = true
    schema_id     = "6a1d9312b949c321249f10d2"
    type          = "string"
    type_name     = "PayrollsReturned-invoice-payrollId-PutRequest"
    values        = []
  }
  depends_on = [
    azurerm_api_management_api.res-348,
  ]
}

resource "azurerm_api_management_api_operation" "res-493" {
  api_management_name = azurerm_api_management.res-1.name
  api_name            = "voycelink-human-resources-api"
  description         = "Update a payroll state closed"
  display_name        = "Update a payroll state closed"
  method              = "PUT"
  operation_id        = "PayrollController_updateState"
  resource_group_name = azurerm_resource_group.res-0.name
  url_template        = "/payrolls/closed/{id}"
  request {
    description = ""
    header {
      default_value = ""
      description   = ""
      name          = "x-tenant-id"
      required      = true
      schema_id     = "6a1d9312b949c321249f10d2"
      type          = ""
      type_name     = "PayrollsClosed-id-PutRequest-1"
      values        = []
    }
  }
  response {
    description = "Payroll state updated"
    status_code = 201
  }
  template_parameter {
    default_value = ""
    description   = ""
    name          = "id"
    required      = true
    schema_id     = "6a1d9312b949c321249f10d2"
    type          = "string"
    type_name     = "PayrollsClosed-id-PutRequest"
    values        = []
  }
  depends_on = [
    azurerm_api_management_api.res-348,
  ]
}

resource "azurerm_api_management_api_operation" "res-495" {
  api_management_name = azurerm_api_management.res-1.name
  api_name            = "voycelink-human-resources-api"
  description         = "Update a payroll state approved"
  display_name        = "Update a payroll state approved"
  method              = "PUT"
  operation_id        = "PayrollController_updateStateApproved"
  resource_group_name = azurerm_resource_group.res-0.name
  url_template        = "/payrolls/approved/{id}"
  request {
    description = ""
    header {
      default_value = ""
      description   = ""
      name          = "x-tenant-id"
      required      = true
      schema_id     = "6a1d9312b949c321249f10d2"
      type          = ""
      type_name     = "PayrollsApproved-id-PutRequest-1"
      values        = []
    }
  }
  response {
    description = "Payroll state updated approved"
    status_code = 201
  }
  template_parameter {
    default_value = ""
    description   = ""
    name          = "id"
    required      = true
    schema_id     = "6a1d9312b949c321249f10d2"
    type          = "string"
    type_name     = "PayrollsApproved-id-PutRequest"
    values        = []
  }
  depends_on = [
    azurerm_api_management_api.res-348,
  ]
}

resource "azurerm_api_management_api_operation" "res-497" {
  api_management_name = azurerm_api_management.res-1.name
  api_name            = "voycelink-human-resources-api"
  description         = "Update a payroll state approved"
  display_name        = "Update a payroll state approved"
  method              = "PUT"
  operation_id        = "PayrollController_updateStatePaid"
  resource_group_name = azurerm_resource_group.res-0.name
  url_template        = "/payrolls/paid/{id}"
  request {
    description = ""
    header {
      default_value = ""
      description   = ""
      name          = "x-tenant-id"
      required      = true
      schema_id     = "6a1d9312b949c321249f10d2"
      type          = ""
      type_name     = "PayrollsPaid-id-PutRequest-1"
      values        = []
    }
  }
  response {
    description = "Payroll state updated approved"
    status_code = 201
  }
  template_parameter {
    default_value = ""
    description   = ""
    name          = "id"
    required      = true
    schema_id     = "6a1d9312b949c321249f10d2"
    type          = "string"
    type_name     = "PayrollsPaid-id-PutRequest"
    values        = []
  }
  depends_on = [
    azurerm_api_management_api.res-348,
  ]
}

resource "azurerm_api_management_api_operation" "res-499" {
  api_management_name = azurerm_api_management.res-1.name
  api_name            = "voycelink-human-resources-api"
  description         = "Upload invoice"
  display_name        = "Upload invoice"
  method              = "PUT"
  operation_id        = "PayrollController_uploadInvoice"
  resource_group_name = azurerm_resource_group.res-0.name
  url_template        = "/payrolls/upload-invoice"
  request {
    description = ""
    header {
      default_value = ""
      description   = ""
      name          = "x-tenant-id"
      required      = true
      schema_id     = "6a1d9312b949c321249f10d2"
      type          = ""
      type_name     = "PayrollsUpload-invoicePutRequest"
      values        = []
    }
    representation {
      content_type = "multipart/form-data"
      schema_id    = ""
      type_name    = ""
      form_parameter {
        default_value = ""
        description   = "Payroll ID"
        name          = "id"
        required      = true
        schema_id     = ""
        type          = "string"
        type_name     = ""
        values        = []
      }
      form_parameter {
        default_value = ""
        description   = "Invoice file"
        name          = "invoice"
        required      = false
        schema_id     = ""
        type          = "string"
        type_name     = ""
        values        = []
      }
    }
  }
  response {
    description = "Invoice uploaded successfully"
    status_code = 200
    representation {
      content_type = "application/json"
      schema_id    = "6a1d9312b949c321249f10d2"
      type_name    = "UploadInvoiceResponseDto"
      example {
        description = ""
        name        = "default"
        summary     = ""
        value = jsonencode({
          id      = "string"
          invoice = "string"
        })
      }
    }
  }
  depends_on = [
    azurerm_api_management_api.res-348,
  ]
}

resource "azurerm_api_management_api_operation" "res-501" {
  api_management_name = azurerm_api_management.res-1.name
  api_name            = "voycelink-human-resources-api"
  description         = "Get a payroll detail by payroll ID"
  display_name        = "Get a payroll detail by payroll ID"
  method              = "GET"
  operation_id        = "PayrollDetailController_getByPayroll"
  resource_group_name = azurerm_resource_group.res-0.name
  url_template        = "/payroll-detail/{payrollId}"
  request {
    description = ""
    header {
      default_value = ""
      description   = ""
      name          = "x-tenant-id"
      required      = true
      schema_id     = "6a1d9312b949c321249f10d2"
      type          = ""
      type_name     = "Payroll-detail-payrollId-GetRequest-1"
      values        = []
    }
  }
  response {
    description = "List of payroll detail"
    status_code = 201
  }
  template_parameter {
    default_value = ""
    description   = ""
    name          = "payrollId"
    required      = true
    schema_id     = "6a1d9312b949c321249f10d2"
    type          = "string"
    type_name     = "Payroll-detail-payrollId-GetRequest"
    values        = []
  }
  depends_on = [
    azurerm_api_management_api.res-348,
  ]
}

resource "azurerm_api_management_api_operation" "res-503" {
  api_management_name = azurerm_api_management.res-1.name
  api_name            = "voycelink-human-resources-api"
  description         = "Assign position to multiple employees"
  display_name        = "Assign position to multiple employees"
  method              = "POST"
  operation_id        = "PositionController_assignToEmployees"
  resource_group_name = azurerm_resource_group.res-0.name
  url_template        = "/positions/{positionId}/employees"
  request {
    description = ""
    header {
      default_value = ""
      description   = ""
      name          = "x-tenant-id"
      required      = true
      schema_id     = "6a1d9312b949c321249f10d2"
      type          = ""
      type_name     = "Positions-positionId-EmployeesPostRequest-1"
      values        = []
    }
    representation {
      content_type = "application/json"
      schema_id    = "6a1d9312b949c321249f10d2"
      type_name    = "AssignPositionToEmployeesRequestDto"
      example {
        description = ""
        name        = "default"
        summary     = ""
        value = jsonencode({
          employeeIds = ["cm3w6yext0001bohk5c8r454f", "cm3w6yext0001bohk5c8r4550"]
        })
      }
    }
  }
  response {
    description = "Employees assigned to the position"
    status_code = 200
    representation {
      content_type = "application/json"
      schema_id    = "6a1d9312b949c321249f10d2"
      type_name    = "AssignPositionToEmployeesResponseDto"
      example {
        description = ""
        name        = "default"
        summary     = ""
        value = jsonencode({
          data = {
            canBeHead = true
            createdAt = "2024-11-24T22:49:16.616Z"
            deletedAt = "2024-11-24T22:49:16.616Z"
            department = {
              createdAt   = "2024-11-24T22:49:16.616Z"
              description = "Handles employee relations and recruitment."
              id          = "cm3w6yext0001bohk5c8r454f"
              name        = "Human Resources"
              updatedAt   = "2024-11-24T22:49:16.616Z"
            }
            departmentId = "cm3r6urhf0000hms8mi8o2eut"
            description  = "Responsible for developing software applications."
            id           = "cm3r6urhf0000hms8mi8o2eut"
            name         = "Software Engineer"
            updatedAt    = "2024-11-24T22:49:16.616Z"
          }
          message = "The request was successful"
          status  = 200
          success = true
        })
      }
    }
  }
  template_parameter {
    default_value = ""
    description   = ""
    name          = "positionId"
    required      = true
    schema_id     = "6a1d9312b949c321249f10d2"
    type          = "string"
    type_name     = "Positions-positionId-EmployeesPostRequest"
    values        = []
  }
  depends_on = [
    azurerm_api_management_api.res-348,
  ]
}

resource "azurerm_api_management_api_operation" "res-505" {
  api_management_name = azurerm_api_management.res-1.name
  api_name            = "voycelink-human-resources-api"
  description         = "Create a new position"
  display_name        = "Create a new position"
  method              = "POST"
  operation_id        = "PositionController_create"
  resource_group_name = azurerm_resource_group.res-0.name
  url_template        = "/positions"
  request {
    description = ""
    header {
      default_value = ""
      description   = ""
      name          = "x-tenant-id"
      required      = true
      schema_id     = "6a1d9312b949c321249f10d2"
      type          = ""
      type_name     = "PositionsPostRequest"
      values        = []
    }
    representation {
      content_type = "application/json"
      schema_id    = "6a1d9312b949c321249f10d2"
      type_name    = "CreatePositionRequestDto"
      example {
        description = ""
        name        = "default"
        summary     = ""
        value = jsonencode({
          canBeHead    = false
          departmentId = "dep3r6urhf0000hms8mi8o2eut"
          description  = "Responsible for developing and maintaining software solutions."
          name         = "Software Engineer"
        })
      }
    }
  }
  response {
    description = ""
    status_code = 201
    representation {
      content_type = "application/json"
      schema_id    = "6a1d9312b949c321249f10d2"
      type_name    = "CreatePositionResponseDto"
      example {
        description = ""
        name        = "default"
        summary     = ""
        value = jsonencode({
          data = {
            canBeHead = true
            createdAt = "2024-11-24T22:49:16.616Z"
            deletedAt = "2024-11-24T22:49:16.616Z"
            department = {
              createdAt   = "2024-11-24T22:49:16.616Z"
              description = "Handles employee relations and recruitment."
              id          = "cm3w6yext0001bohk5c8r454f"
              name        = "Human Resources"
              updatedAt   = "2024-11-24T22:49:16.616Z"
            }
            departmentId = "cm3r6urhf0000hms8mi8o2eut"
            description  = "Responsible for developing software applications."
            id           = "cm3r6urhf0000hms8mi8o2eut"
            name         = "Software Engineer"
            updatedAt    = "2024-11-24T22:49:16.616Z"
          }
          message = "The request was successful"
          status  = 200
          success = true
        })
      }
    }
  }
  depends_on = [
    azurerm_api_management_api.res-348,
  ]
}

resource "azurerm_api_management_api_operation" "res-507" {
  api_management_name = azurerm_api_management.res-1.name
  api_name            = "voycelink-human-resources-api"
  description         = "Delete a position"
  display_name        = "Delete a position"
  method              = "DELETE"
  operation_id        = "PositionController_delete"
  resource_group_name = azurerm_resource_group.res-0.name
  url_template        = "/positions/{positionId}"
  request {
    description = ""
    header {
      default_value = ""
      description   = ""
      name          = "x-tenant-id"
      required      = true
      schema_id     = "6a1d9312b949c321249f10d2"
      type          = ""
      type_name     = "Positions-positionId-DeleteRequest-1"
      values        = []
    }
  }
  response {
    description = "Position deleted"
    status_code = 200
    representation {
      content_type = "application/json"
      schema_id    = "6a1d9312b949c321249f10d2"
      type_name    = "DeletePositionResponseDto"
      example {
        description = ""
        name        = "default"
        summary     = ""
        value = jsonencode({
          data = {
            canBeHead = true
            createdAt = "2024-11-24T22:49:16.616Z"
            deletedAt = "2024-11-24T22:49:16.616Z"
            department = {
              createdAt   = "2024-11-24T22:49:16.616Z"
              description = "Handles employee relations and recruitment."
              id          = "cm3w6yext0001bohk5c8r454f"
              name        = "Human Resources"
              updatedAt   = "2024-11-24T22:49:16.616Z"
            }
            departmentId = "cm3r6urhf0000hms8mi8o2eut"
            description  = "Responsible for developing software applications."
            id           = "cm3r6urhf0000hms8mi8o2eut"
            name         = "Software Engineer"
            updatedAt    = "2024-11-24T22:49:16.616Z"
          }
          message = "The request was successful"
          status  = 200
          success = true
        })
      }
    }
  }
  template_parameter {
    default_value = ""
    description   = ""
    name          = "positionId"
    required      = true
    schema_id     = "6a1d9312b949c321249f10d2"
    type          = "string"
    type_name     = "Positions-positionId-DeleteRequest"
    values        = []
  }
  depends_on = [
    azurerm_api_management_api.res-348,
  ]
}

resource "azurerm_api_management_api_operation" "res-509" {
  api_management_name = azurerm_api_management.res-1.name
  api_name            = "voycelink-human-resources-api"
  description         = "Get a specific position by id"
  display_name        = "Get a specific position by id"
  method              = "GET"
  operation_id        = "PositionController_get"
  resource_group_name = azurerm_resource_group.res-0.name
  url_template        = "/positions/{positionId}"
  request {
    description = ""
    header {
      default_value = ""
      description   = ""
      name          = "x-tenant-id"
      required      = true
      schema_id     = "6a1d9312b949c321249f10d2"
      type          = ""
      type_name     = "Positions-positionId-GetRequest-1"
      values        = []
    }
  }
  response {
    description = ""
    status_code = 200
    representation {
      content_type = "application/json"
      schema_id    = "6a1d9312b949c321249f10d2"
      type_name    = "GetPositionResponseDto"
      example {
        description = ""
        name        = "default"
        summary     = ""
        value = jsonencode({
          data = {
            canBeHead = true
            createdAt = "2024-11-24T22:49:16.616Z"
            deletedAt = "2024-11-24T22:49:16.616Z"
            department = {
              createdAt   = "2024-11-24T22:49:16.616Z"
              description = "Handles employee relations and recruitment."
              id          = "cm3w6yext0001bohk5c8r454f"
              name        = "Human Resources"
              updatedAt   = "2024-11-24T22:49:16.616Z"
            }
            departmentId = "cm3r6urhf0000hms8mi8o2eut"
            description  = "Responsible for developing software applications."
            id           = "cm3r6urhf0000hms8mi8o2eut"
            name         = "Software Engineer"
            updatedAt    = "2024-11-24T22:49:16.616Z"
          }
          message = "The request was successful"
          status  = 200
          success = true
        })
      }
    }
  }
  template_parameter {
    default_value = ""
    description   = ""
    name          = "positionId"
    required      = true
    schema_id     = "6a1d9312b949c321249f10d2"
    type          = "string"
    type_name     = "Positions-positionId-GetRequest"
    values        = []
  }
  depends_on = [
    azurerm_api_management_api.res-348,
  ]
}

resource "azurerm_api_management_api_operation" "res-511" {
  api_management_name = azurerm_api_management.res-1.name
  api_name            = "voycelink-human-resources-api"
  description         = "Get all positions"
  display_name        = "Get all positions"
  method              = "GET"
  operation_id        = "PositionController_getAll"
  resource_group_name = azurerm_resource_group.res-0.name
  url_template        = "/positions"
  request {
    description = ""
    header {
      default_value = ""
      description   = ""
      name          = "x-tenant-id"
      required      = true
      schema_id     = "6a1d9312b949c321249f10d2"
      type          = ""
      type_name     = "PositionsGetRequest-5"
      values        = []
    }
    query_parameter {
      default_value = ""
      description   = "Search keyword for filtering by name or other fields"
      name          = "search"
      required      = false
      schema_id     = "6a1d9312b949c321249f10d2"
      type          = "string"
      type_name     = "PositionsGetRequest"
      values        = []
    }
    query_parameter {
      default_value = ""
      description   = "Filter by department ID"
      name          = "department"
      required      = false
      schema_id     = "6a1d9312b949c321249f10d2"
      type          = "array"
      type_name     = "PositionsGetRequest-1"
      values        = []
    }
    query_parameter {
      default_value = jsonencode([])
      description   = "List of employee IDs for which time entries are requested"
      name          = "positionsIds"
      required      = false
      schema_id     = "6a1d9312b949c321249f10d2"
      type          = "array"
      type_name     = "PositionsGetRequest-2"
      values        = []
    }
    query_parameter {
      default_value = ""
      description   = "Sort order for the results"
      name          = "sortByOrder"
      required      = false
      schema_id     = "6a1d9312b949c321249f10d2"
      type          = "string"
      type_name     = "PositionsGetRequest-3"
      values        = ["asc", "desc"]
    }
    query_parameter {
      default_value = ""
      description   = "Field to sort the results by"
      name          = "sortByField"
      required      = false
      schema_id     = "6a1d9312b949c321249f10d2"
      type          = "string"
      type_name     = "PositionsGetRequest-4"
      values        = ["created_at", "description", "name", "updated_at"]
    }
  }
  response {
    description = "Positions found"
    status_code = 200
    representation {
      content_type = "application/json"
      schema_id    = "6a1d9312b949c321249f10d2"
      type_name    = "GetPositionsResponseDto"
      example {
        description = ""
        name        = "default"
        summary     = ""
        value = jsonencode({
          data = [{
            canBeHead = true
            createdAt = "2024-11-24T22:49:16.616Z"
            deletedAt = "2024-11-24T22:49:16.616Z"
            department = {
              createdAt   = "2024-11-24T22:49:16.616Z"
              description = "Handles employee relations and recruitment."
              id          = "cm3w6yext0001bohk5c8r454f"
              name        = "Human Resources"
              updatedAt   = "2024-11-24T22:49:16.616Z"
            }
            departmentId  = "cm3r6urhf0000hms8mi8o2eut"
            description   = "Responsible for developing software applications."
            employeeCount = 24
            id            = "cm3r6urhf0000hms8mi8o2eut"
            name          = "Software Engineer"
            updatedAt     = "2024-11-24T22:49:16.616Z"
          }]
          message = "The request was successful"
          status  = 200
          success = true
        })
      }
    }
  }
  depends_on = [
    azurerm_api_management_api.res-348,
  ]
}

resource "azurerm_api_management_api_operation" "res-513" {
  api_management_name = azurerm_api_management.res-1.name
  api_name            = "voycelink-human-resources-api"
  description         = "Update an existing position"
  display_name        = "Update an existing position"
  method              = "PATCH"
  operation_id        = "PositionController_update"
  resource_group_name = azurerm_resource_group.res-0.name
  url_template        = "/positions/{positionId}"
  request {
    description = ""
    header {
      default_value = ""
      description   = ""
      name          = "x-tenant-id"
      required      = true
      schema_id     = "6a1d9312b949c321249f10d2"
      type          = ""
      type_name     = "Positions-positionId-PatchRequest-1"
      values        = []
    }
    representation {
      content_type = "application/json"
      schema_id    = "6a1d9312b949c321249f10d2"
      type_name    = "UpdatePositionRequestDto"
      example {
        description = ""
        name        = "default"
        summary     = ""
        value = jsonencode({
          canBeHead    = false
          departmentId = "dep3r6urhf0000hms8mi8o2eut"
          description  = "Responsible for developing and maintaining software solutions."
          name         = "Software Engineer"
        })
      }
    }
  }
  response {
    description = "Position updated"
    status_code = 200
    representation {
      content_type = "application/json"
      schema_id    = "6a1d9312b949c321249f10d2"
      type_name    = "UpdatePositionResponseDto"
      example {
        description = ""
        name        = "default"
        summary     = ""
        value = jsonencode({
          data = {
            canBeHead = true
            createdAt = "2024-11-24T22:49:16.616Z"
            deletedAt = "2024-11-24T22:49:16.616Z"
            department = {
              createdAt   = "2024-11-24T22:49:16.616Z"
              description = "Handles employee relations and recruitment."
              id          = "cm3w6yext0001bohk5c8r454f"
              name        = "Human Resources"
              updatedAt   = "2024-11-24T22:49:16.616Z"
            }
            departmentId = "cm3r6urhf0000hms8mi8o2eut"
            description  = "Responsible for developing software applications."
            id           = "cm3r6urhf0000hms8mi8o2eut"
            name         = "Software Engineer"
            updatedAt    = "2024-11-24T22:49:16.616Z"
          }
          message = "The request was successful"
          status  = 200
          success = true
        })
      }
    }
  }
  template_parameter {
    default_value = ""
    description   = ""
    name          = "positionId"
    required      = true
    schema_id     = "6a1d9312b949c321249f10d2"
    type          = "string"
    type_name     = "Positions-positionId-PatchRequest"
    values        = []
  }
  depends_on = [
    azurerm_api_management_api.res-348,
  ]
}

resource "azurerm_api_management_api_operation" "res-515" {
  api_management_name = azurerm_api_management.res-1.name
  api_name            = "voycelink-human-resources-api"
  description         = "Get Recruitment & Policy document, defaults to latest version"
  display_name        = "Get Recruitment & Policy document, defaults to latest version"
  method              = "GET"
  operation_id        = "RecruitmentDocumentController_getRecruitmentDocument"
  resource_group_name = azurerm_resource_group.res-0.name
  url_template        = "/recruitment-document"
  request {
    description = ""
    header {
      default_value = ""
      description   = ""
      name          = "x-tenant-id"
      required      = true
      schema_id     = "6a1d9312b949c321249f10d2"
      type          = ""
      type_name     = "Recruitment-documentGetRequest-1"
      values        = []
    }
    query_parameter {
      default_value = ""
      description   = "Recruitment & Policy document version"
      name          = "version"
      required      = false
      schema_id     = "6a1d9312b949c321249f10d2"
      type          = "string"
      type_name     = "Recruitment-documentGetRequest"
      values        = []
    }
  }
  response {
    description = "Recruitment & Policy document found"
    status_code = 200
    representation {
      content_type = "application/json"
      schema_id    = "6a1d9312b949c321249f10d2"
      type_name    = "GetRecruitmentDocumentResponseRequestDto"
      example {
        description = ""
        name        = "default"
        summary     = ""
        value = jsonencode({
          fileUrl = "https://example.com/recruitment-policy.pdf"
          version = "string"
        })
      }
    }
  }
  depends_on = [
    azurerm_api_management_api.res-348,
  ]
}

resource "azurerm_api_management_api_operation" "res-517" {
  api_management_name = azurerm_api_management.res-1.name
  api_name            = "voycelink-human-resources-api"
  description         = "Upload signed Recruitment & Policy document"
  display_name        = "Upload signed Recruitment & Policy document"
  method              = "POST"
  operation_id        = "RecruitmentDocumentController_signRecruitmentDocument"
  resource_group_name = azurerm_resource_group.res-0.name
  url_template        = "/recruitment-document/sign"
  request {
    description = ""
    header {
      default_value = ""
      description   = ""
      name          = "x-tenant-id"
      required      = true
      schema_id     = "6a1d9312b949c321249f10d2"
      type          = ""
      type_name     = "Recruitment-documentSignPostRequest"
      values        = []
    }
    representation {
      content_type = "multipart/form-data"
      schema_id    = ""
      type_name    = ""
      form_parameter {
        default_value = ""
        description   = "Recruitment & Policy document version"
        name          = "version"
        required      = true
        schema_id     = ""
        type          = "string"
        type_name     = ""
        values        = []
      }
      form_parameter {
        default_value = ""
        description   = "PDF File of Recruitment & Policy document signed"
        name          = "file"
        required      = true
        schema_id     = ""
        type          = "string"
        type_name     = ""
        values        = []
      }
    }
  }
  response {
    description = "Recruitment & Policy document signed"
    status_code = 200
    representation {
      content_type = "application/json"
      schema_id    = "6a1d9312b949c321249f10d2"
      type_name    = "SignRecruitmentDocumentResponseDto"
      example {
        description = ""
        name        = "default"
        summary     = ""
        value = jsonencode({
          fileUrl = "https://example.com/signed-recruitment-policy.pdf"
        })
      }
    }
  }
  depends_on = [
    azurerm_api_management_api.res-348,
  ]
}

resource "azurerm_api_management_api_operation" "res-519" {
  api_management_name = azurerm_api_management.res-1.name
  api_name            = "voycelink-human-resources-api"
  description         = "Reassign agent to another schedule"
  display_name        = "Reassign agent to another schedule"
  method              = "PATCH"
  operation_id        = "ScheduleController_changeAssignment"
  resource_group_name = azurerm_resource_group.res-0.name
  url_template        = "/schedules/{scheduleId}/assignments/{assignmentId}/change"
  request {
    description = ""
    header {
      default_value = ""
      description   = ""
      name          = "x-tenant-id"
      required      = true
      schema_id     = "6a1d9312b949c321249f10d2"
      type          = ""
      type_name     = "Schedules-scheduleId-Assignments-assignmentId-ChangePatchRequest-2"
      values        = []
    }
    representation {
      content_type = "application/json"
      schema_id    = "6a1d9312b949c321249f10d2"
      type_name    = "ChangeScheduleAssignmentDto"
      example {
        description = ""
        name        = "default"
        summary     = ""
        value = jsonencode({
          newScheduleId = "string"
          reason        = "string"
        })
      }
    }
  }
  response {
    description = "Assignment Updated"
    status_code = 200
    representation {
      content_type = "application/json"
      schema_id    = "6a1d9312b949c321249f10d2"
      type_name    = "ScheduleAssignmentResponseDto"
      example {
        description = ""
        name        = "default"
        summary     = ""
        value       = jsonencode({})
      }
    }
  }
  template_parameter {
    default_value = ""
    description   = "Actual ScheduleId"
    name          = "scheduleId"
    required      = true
    schema_id     = "6a1d9312b949c321249f10d2"
    type          = "string"
    type_name     = "Schedules-scheduleId-Assignments-assignmentId-ChangePatchRequest"
    values        = []
  }
  template_parameter {
    default_value = ""
    description   = "ID of the assignment to be changed"
    name          = "assignmentId"
    required      = true
    schema_id     = "6a1d9312b949c321249f10d2"
    type          = "string"
    type_name     = "Schedules-scheduleId-Assignments-assignmentId-ChangePatchRequest-1"
    values        = []
  }
  depends_on = [
    azurerm_api_management_api.res-348,
  ]
}

resource "azurerm_api_management_api_operation" "res-521" {
  api_management_name = azurerm_api_management.res-1.name
  api_name            = "voycelink-human-resources-api"
  description         = ""
  display_name        = "ScheduleController_changeScheduleMassive"
  method              = "PATCH"
  operation_id        = "ScheduleController_changeScheduleMassive"
  resource_group_name = azurerm_resource_group.res-0.name
  url_template        = "/schedules/{scheduleId}/assignments"
  request {
    description = ""
    header {
      default_value = ""
      description   = ""
      name          = "x-tenant-id"
      required      = true
      schema_id     = "6a1d9312b949c321249f10d2"
      type          = ""
      type_name     = "Schedules-scheduleId-AssignmentsPatchRequest-1"
      values        = []
    }
    representation {
      content_type = "application/json"
      schema_id    = "6a1d9312b949c321249f10d2"
      type_name    = "ChangeScheduleMassiveDto"
      example {
        description = ""
        name        = "default"
        summary     = ""
        value = jsonencode({
          employeeIds   = ["string"]
          newScheduleId = "string"
        })
      }
    }
  }
  response {
    description = ""
    status_code = 200
  }
  template_parameter {
    default_value = ""
    description   = ""
    name          = "scheduleId"
    required      = true
    schema_id     = "6a1d9312b949c321249f10d2"
    type          = "string"
    type_name     = "Schedules-scheduleId-AssignmentsPatchRequest"
    values        = []
  }
  depends_on = [
    azurerm_api_management_api.res-348,
  ]
}

resource "azurerm_api_management_api_operation" "res-523" {
  api_management_name = azurerm_api_management.res-1.name
  api_name            = "voycelink-human-resources-api"
  description         = "Create a new schedule"
  display_name        = "Create a new schedule"
  method              = "POST"
  operation_id        = "ScheduleController_create"
  resource_group_name = azurerm_resource_group.res-0.name
  url_template        = "/schedules"
  request {
    description = ""
    header {
      default_value = ""
      description   = ""
      name          = "x-tenant-id"
      required      = true
      schema_id     = "6a1d9312b949c321249f10d2"
      type          = ""
      type_name     = "SchedulesPostRequest"
      values        = []
    }
    representation {
      content_type = "application/json"
      schema_id    = "6a1d9312b949c321249f10d2"
      type_name    = "CreateScheduleDto"
      example {
        description = ""
        name        = "default"
        summary     = ""
        value = jsonencode({
          days = [{
            dayOfWeek    = 0
            duration     = 0
            endDayOfWeek = 0
            endTime      = "string"
            startTime    = "string"
          }]
          scheduleName = "string"
        })
      }
    }
  }
  response {
    description = "Schedule created"
    status_code = 201
    representation {
      content_type = "application/json"
      schema_id    = "6a1d9312b949c321249f10d2"
      type_name    = "ScheduleResponseDto"
      example {
        description = ""
        name        = "default"
        summary     = ""
        value       = jsonencode({})
      }
    }
  }
  depends_on = [
    azurerm_api_management_api.res-348,
  ]
}

resource "azurerm_api_management_api_operation" "res-525" {
  api_management_name = azurerm_api_management.res-1.name
  api_name            = "voycelink-human-resources-api"
  description         = ""
  display_name        = "ScheduleController_createAssignment"
  method              = "POST"
  operation_id        = "ScheduleController_createAssignment"
  resource_group_name = azurerm_resource_group.res-0.name
  url_template        = "/schedules/{scheduleId}/assignment"
  request {
    description = ""
    header {
      default_value = ""
      description   = ""
      name          = "x-tenant-id"
      required      = true
      schema_id     = "6a1d9312b949c321249f10d2"
      type          = ""
      type_name     = "Schedules-scheduleId-AssignmentPostRequest-1"
      values        = []
    }
    representation {
      content_type = "application/json"
      schema_id    = "6a1d9312b949c321249f10d2"
      type_name    = "CreateAssignmentDto"
      example {
        description = ""
        name        = "default"
        summary     = ""
        value = jsonencode({
          employeeIds = "string"
        })
      }
    }
  }
  response {
    description = ""
    status_code = 201
  }
  template_parameter {
    default_value = ""
    description   = ""
    name          = "scheduleId"
    required      = true
    schema_id     = "6a1d9312b949c321249f10d2"
    type          = "string"
    type_name     = "Schedules-scheduleId-AssignmentPostRequest"
    values        = []
  }
  depends_on = [
    azurerm_api_management_api.res-348,
  ]
}

resource "azurerm_api_management_api_operation" "res-527" {
  api_management_name = azurerm_api_management.res-1.name
  api_name            = "voycelink-human-resources-api"
  description         = "Create a new time entry log"
  display_name        = "Create a new time entry log"
  method              = "POST"
  operation_id        = "ScheduleController_createTimeEntryLog"
  resource_group_name = azurerm_resource_group.res-0.name
  url_template        = "/schedules/time-entry/create-log"
  request {
    description = ""
    header {
      default_value = ""
      description   = ""
      name          = "x-tenant-id"
      required      = true
      schema_id     = "6a1d9312b949c321249f10d2"
      type          = ""
      type_name     = "SchedulesTime-entryCreate-logPostRequest"
      values        = []
    }
    representation {
      content_type = "application/json"
      schema_id    = "6a1d9312b949c321249f10d2"
      type_name    = "CreateScheduleTimeEntryLogDto"
      example {
        description = ""
        name        = "default"
        summary     = ""
        value = jsonencode({
          employeeId    = "string"
          scheduleDayId = "string"
          type          = "string"
        })
      }
    }
  }
  response {
    description = "Time entry log created"
    status_code = 201
    representation {
      content_type = "application/json"
      schema_id    = "6a1d9312b949c321249f10d2"
      type_name    = "ScheduleResponseDto"
      example {
        description = ""
        name        = "default"
        summary     = ""
        value       = jsonencode({})
      }
    }
  }
  depends_on = [
    azurerm_api_management_api.res-348,
  ]
}

resource "azurerm_api_management_api_operation" "res-529" {
  api_management_name = azurerm_api_management.res-1.name
  api_name            = "voycelink-human-resources-api"
  description         = ""
  display_name        = "ScheduleController_getAssignmentByEmployeeId"
  method              = "GET"
  operation_id        = "ScheduleController_getAssignmentByEmployeeId"
  resource_group_name = azurerm_resource_group.res-0.name
  url_template        = "/schedules/assignment/employee/{employeeId}"
  request {
    description = ""
    header {
      default_value = ""
      description   = ""
      name          = "x-tenant-id"
      required      = true
      schema_id     = "6a1d9312b949c321249f10d2"
      type          = ""
      type_name     = "SchedulesAssignmentEmployee-employeeId-GetRequest-1"
      values        = []
    }
  }
  response {
    description = ""
    status_code = 200
  }
  template_parameter {
    default_value = ""
    description   = ""
    name          = "employeeId"
    required      = true
    schema_id     = "6a1d9312b949c321249f10d2"
    type          = "string"
    type_name     = "SchedulesAssignmentEmployee-employeeId-GetRequest"
    values        = []
  }
  depends_on = [
    azurerm_api_management_api.res-348,
  ]
}

resource "azurerm_api_management_api_operation" "res-531" {
  api_management_name = azurerm_api_management.res-1.name
  api_name            = "voycelink-human-resources-api"
  description         = ""
  display_name        = "ScheduleController_getEmployeeById"
  method              = "GET"
  operation_id        = "ScheduleController_getEmployeeById"
  resource_group_name = azurerm_resource_group.res-0.name
  url_template        = "/schedules/history/employees/{employeeId}"
  request {
    description = ""
    header {
      default_value = ""
      description   = ""
      name          = "x-tenant-id"
      required      = true
      schema_id     = "6a1d9312b949c321249f10d2"
      type          = ""
      type_name     = "SchedulesHistoryEmployees-employeeId-GetRequest-1"
      values        = []
    }
  }
  response {
    description = ""
    status_code = 200
  }
  template_parameter {
    default_value = ""
    description   = ""
    name          = "employeeId"
    required      = true
    schema_id     = "6a1d9312b949c321249f10d2"
    type          = "string"
    type_name     = "SchedulesHistoryEmployees-employeeId-GetRequest"
    values        = []
  }
  depends_on = [
    azurerm_api_management_api.res-348,
  ]
}

resource "azurerm_api_management_api_operation" "res-533" {
  api_management_name = azurerm_api_management.res-1.name
  api_name            = "voycelink-human-resources-api"
  description         = ""
  display_name        = "ScheduleController_getEmployeesAvailable"
  method              = "GET"
  operation_id        = "ScheduleController_getEmployeesAvailable"
  resource_group_name = azurerm_resource_group.res-0.name
  url_template        = "/schedules/employees/available"
  request {
    description = ""
    header {
      default_value = ""
      description   = ""
      name          = "x-tenant-id"
      required      = true
      schema_id     = "6a1d9312b949c321249f10d2"
      type          = ""
      type_name     = "SchedulesEmployeesAvailableGetRequest-9"
      values        = []
    }
    query_parameter {
      default_value = "10"
      description   = "Number of items to return"
      name          = "take"
      required      = false
      schema_id     = "6a1d9312b949c321249f10d2"
      type          = "number"
      type_name     = "SchedulesEmployeesAvailableGetRequest"
      values        = []
    }
    query_parameter {
      default_value = "0"
      description   = "Number of items to skip"
      name          = "skip"
      required      = false
      schema_id     = "6a1d9312b949c321249f10d2"
      type          = "number"
      type_name     = "SchedulesEmployeesAvailableGetRequest-1"
      values        = []
    }
    query_parameter {
      default_value = ""
      description   = "Filter if the employee is an agent"
      name          = "isAgent"
      required      = false
      schema_id     = "6a1d9312b949c321249f10d2"
      type          = "string"
      type_name     = "SchedulesEmployeesAvailableGetRequest-2"
      values        = []
    }
    query_parameter {
      default_value = ""
      description   = "Language IDs (applies if agent)"
      name          = "languages"
      required      = false
      schema_id     = "6a1d9312b949c321249f10d2"
      type          = "array"
      type_name     = "SchedulesEmployeesAvailableGetRequest-3"
      values        = []
    }
    query_parameter {
      default_value = ""
      description   = "Speciality IDs (applies if agent)"
      name          = "specialities"
      required      = false
      schema_id     = "6a1d9312b949c321249f10d2"
      type          = "array"
      type_name     = "SchedulesEmployeesAvailableGetRequest-4"
      values        = []
    }
    query_parameter {
      default_value = ""
      description   = "Position IDs (applies if not an agent)"
      name          = "positions"
      required      = false
      schema_id     = "6a1d9312b949c321249f10d2"
      type          = "array"
      type_name     = "SchedulesEmployeesAvailableGetRequest-5"
      values        = []
    }
    query_parameter {
      default_value = ""
      description   = "Department IDs (applies if not an agent)"
      name          = "departments"
      required      = false
      schema_id     = "6a1d9312b949c321249f10d2"
      type          = "array"
      type_name     = "SchedulesEmployeesAvailableGetRequest-6"
      values        = []
    }
    query_parameter {
      default_value = ""
      description   = "Search by name or email"
      name          = "query"
      required      = false
      schema_id     = "6a1d9312b949c321249f10d2"
      type          = "string"
      type_name     = "SchedulesEmployeesAvailableGetRequest-7"
      values        = []
    }
    query_parameter {
      default_value = ""
      description   = "Sorting direction: nearest (newest), farthest (oldest), az (A-Z), za (Z-A)"
      name          = "sortBy"
      required      = false
      schema_id     = "6a1d9312b949c321249f10d2"
      type          = "string"
      type_name     = "SchedulesEmployeesAvailableGetRequest-8"
      values        = ["az", "farthest", "nearest", "za"]
    }
  }
  response {
    description = ""
    status_code = 200
  }
  depends_on = [
    azurerm_api_management_api.res-348,
  ]
}

resource "azurerm_api_management_api_operation" "res-535" {
  api_management_name = azurerm_api_management.res-1.name
  api_name            = "voycelink-human-resources-api"
  description         = ""
  display_name        = "ScheduleController_getScheduleById"
  method              = "GET"
  operation_id        = "ScheduleController_getScheduleById"
  resource_group_name = azurerm_resource_group.res-0.name
  url_template        = "/schedules/{id}"
  request {
    description = ""
    header {
      default_value = ""
      description   = ""
      name          = "x-tenant-id"
      required      = true
      schema_id     = "6a1d9312b949c321249f10d2"
      type          = ""
      type_name     = "Schedules-id-GetRequest-1"
      values        = []
    }
  }
  response {
    description = ""
    status_code = 200
  }
  template_parameter {
    default_value = ""
    description   = ""
    name          = "id"
    required      = true
    schema_id     = "6a1d9312b949c321249f10d2"
    type          = "string"
    type_name     = "Schedules-id-GetRequest"
    values        = []
  }
  depends_on = [
    azurerm_api_management_api.res-348,
  ]
}

resource "azurerm_api_management_api_operation" "res-537" {
  api_management_name = azurerm_api_management.res-1.name
  api_name            = "voycelink-human-resources-api"
  description         = "List schedules"
  display_name        = "List schedules"
  method              = "GET"
  operation_id        = "ScheduleController_list"
  resource_group_name = azurerm_resource_group.res-0.name
  url_template        = "/schedules"
  request {
    description = ""
    header {
      default_value = ""
      description   = ""
      name          = "x-tenant-id"
      required      = true
      schema_id     = "6a1d9312b949c321249f10d2"
      type          = ""
      type_name     = "SchedulesGetRequest-7"
      values        = []
    }
    query_parameter {
      default_value = ""
      description   = "Unique identifier for the record"
      name          = "id"
      required      = false
      schema_id     = "6a1d9312b949c321249f10d2"
      type          = "string"
      type_name     = "SchedulesGetRequest"
      values        = []
    }
    query_parameter {
      default_value = ""
      description   = "Search query for filtering records"
      name          = "search"
      required      = false
      schema_id     = "6a1d9312b949c321249f10d2"
      type          = "string"
      type_name     = "SchedulesGetRequest-1"
      values        = []
    }
    query_parameter {
      default_value = ""
      description   = "Alias for 'search' (frontend may send ?query=...). If provided, it will be used as search."
      name          = "query"
      required      = false
      schema_id     = "6a1d9312b949c321249f10d2"
      type          = "string"
      type_name     = "SchedulesGetRequest-2"
      values        = []
    }
    query_parameter {
      default_value = "1"
      description   = "Page number for pagination"
      name          = "page"
      required      = false
      schema_id     = "6a1d9312b949c321249f10d2"
      type          = "number"
      type_name     = "SchedulesGetRequest-3"
      values        = []
    }
    query_parameter {
      default_value = "10"
      description   = "Number of records per page for pagination"
      name          = "limit"
      required      = false
      schema_id     = "6a1d9312b949c321249f10d2"
      type          = "number"
      type_name     = "SchedulesGetRequest-4"
      values        = []
    }
    query_parameter {
      default_value = ""
      description   = "Number of records to return (overrides limit when provided)"
      name          = "take"
      required      = false
      schema_id     = "6a1d9312b949c321249f10d2"
      type          = "number"
      type_name     = "SchedulesGetRequest-5"
      values        = []
    }
    query_parameter {
      default_value = ""
      description   = "Number of records to skip (overrides page when provided)"
      name          = "skip"
      required      = false
      schema_id     = "6a1d9312b949c321249f10d2"
      type          = "number"
      type_name     = "SchedulesGetRequest-6"
      values        = []
    }
  }
  response {
    description = "List Schedules"
    status_code = 200
    representation {
      content_type = "application/json"
      schema_id    = "6a1d9312b949c321249f10d2"
      type_name    = "PaginatedDto"
      example {
        description = ""
        name        = "default"
        summary     = ""
        value       = jsonencode({})
      }
    }
  }
  depends_on = [
    azurerm_api_management_api.res-348,
  ]
}

resource "azurerm_api_management_api_operation" "res-539" {
  api_management_name = azurerm_api_management.res-1.name
  api_name            = "voycelink-human-resources-api"
  description         = "List of a employees from a schedule"
  display_name        = "List of a employees from a schedule"
  method              = "GET"
  operation_id        = "ScheduleController_listAssignments"
  resource_group_name = azurerm_resource_group.res-0.name
  url_template        = "/schedules/{scheduleId}/assignments"
  request {
    description = ""
    header {
      default_value = ""
      description   = ""
      name          = "x-tenant-id"
      required      = true
      schema_id     = "6a1d9312b949c321249f10d2"
      type          = ""
      type_name     = "Schedules-scheduleId-AssignmentsGetRequest-17"
      values        = []
    }
    query_parameter {
      default_value = ""
      description   = "Unique identifier for the record"
      name          = "id"
      required      = false
      schema_id     = "6a1d9312b949c321249f10d2"
      type          = "string"
      type_name     = "Schedules-scheduleId-AssignmentsGetRequest-1"
      values        = []
    }
    query_parameter {
      default_value = "1"
      description   = "Page number for pagination"
      name          = "page"
      required      = false
      schema_id     = "6a1d9312b949c321249f10d2"
      type          = "number"
      type_name     = "Schedules-scheduleId-AssignmentsGetRequest-2"
      values        = []
    }
    query_parameter {
      default_value = "10"
      description   = "Number of records per page for pagination"
      name          = "limit"
      required      = false
      schema_id     = "6a1d9312b949c321249f10d2"
      type          = "number"
      type_name     = "Schedules-scheduleId-AssignmentsGetRequest-3"
      values        = []
    }
    query_parameter {
      default_value = "10"
      description   = "Number of records per page for pagination"
      name          = "take"
      required      = false
      schema_id     = "6a1d9312b949c321249f10d2"
      type          = "number"
      type_name     = "Schedules-scheduleId-AssignmentsGetRequest-4"
      values        = []
    }
    query_parameter {
      default_value = "0"
      description   = "Number of records to skip for pagination"
      name          = "skip"
      required      = false
      schema_id     = "6a1d9312b949c321249f10d2"
      type          = "number"
      type_name     = "Schedules-scheduleId-AssignmentsGetRequest-5"
      values        = []
    }
    query_parameter {
      default_value = ""
      description   = "Search term to filter results"
      name          = "search"
      required      = false
      schema_id     = "6a1d9312b949c321249f10d2"
      type          = "string"
      type_name     = "Schedules-scheduleId-AssignmentsGetRequest-6"
      values        = []
    }
    query_parameter {
      default_value = ""
      description   = "Query term to filter results"
      name          = "query"
      required      = false
      schema_id     = "6a1d9312b949c321249f10d2"
      type          = "string"
      type_name     = "Schedules-scheduleId-AssignmentsGetRequest-7"
      values        = []
    }
    query_parameter {
      default_value = ""
      description   = "Optional employee ID to filter assignments by employee"
      name          = "employeeId"
      required      = false
      schema_id     = "6a1d9312b949c321249f10d2"
      type          = "string"
      type_name     = "Schedules-scheduleId-AssignmentsGetRequest-8"
      values        = []
    }
    query_parameter {
      default_value = ""
      description   = "Optional flag to filter assignments by whether the user is an agent"
      name          = "isAgent"
      required      = false
      schema_id     = "6a1d9312b949c321249f10d2"
      type          = "boolean"
      type_name     = "Schedules-scheduleId-AssignmentsGetRequest-9"
      values        = []
    }
    query_parameter {
      default_value = ""
      description   = "Optional department ID to filter assignments by department"
      name          = "departmentId"
      required      = false
      schema_id     = "6a1d9312b949c321249f10d2"
      type          = "string"
      type_name     = "Schedules-scheduleId-AssignmentsGetRequest-10"
      values        = []
    }
    query_parameter {
      default_value = ""
      description   = "Optional position ID to filter assignments by position"
      name          = "positionId"
      required      = false
      schema_id     = "6a1d9312b949c321249f10d2"
      type          = "string"
      type_name     = "Schedules-scheduleId-AssignmentsGetRequest-11"
      values        = []
    }
    query_parameter {
      default_value = ""
      description   = "Optional status to filter assignments by status"
      name          = "status"
      required      = false
      schema_id     = "6a1d9312b949c321249f10d2"
      type          = "string"
      type_name     = "Schedules-scheduleId-AssignmentsGetRequest-12"
      values        = ["Active", "Inactive"]
    }
    query_parameter {
      default_value = ""
      description   = "Optional language ID to filter assignments by language"
      name          = "languageId"
      required      = false
      schema_id     = "6a1d9312b949c321249f10d2"
      type          = "number"
      type_name     = "Schedules-scheduleId-AssignmentsGetRequest-13"
      values        = []
    }
    query_parameter {
      default_value = ""
      description   = "Optional specialty ID to filter assignments by specialty"
      name          = "specialtyId"
      required      = false
      schema_id     = "6a1d9312b949c321249f10d2"
      type          = "number"
      type_name     = "Schedules-scheduleId-AssignmentsGetRequest-14"
      values        = []
    }
    query_parameter {
      default_value = ""
      description   = "Optional sort criteria for the assignment list"
      name          = "sort"
      required      = false
      schema_id     = "6a1d9312b949c321249f10d2"
      type          = "string"
      type_name     = "Schedules-scheduleId-AssignmentsGetRequest-15"
      values        = []
    }
    query_parameter {
      default_value = ""
      description   = "Optional date to filter assignments by a specific date"
      name          = "date"
      required      = false
      schema_id     = "6a1d9312b949c321249f10d2"
      type          = "string"
      type_name     = "Schedules-scheduleId-AssignmentsGetRequest-16"
      values        = []
    }
  }
  response {
    description = "Assignments"
    status_code = 200
    representation {
      content_type = "application/json"
      schema_id    = "6a1d9312b949c321249f10d2"
      type_name    = "PaginatedDto"
      example {
        description = ""
        name        = "default"
        summary     = ""
        value       = jsonencode({})
      }
    }
  }
  template_parameter {
    default_value = ""
    description   = ""
    name          = "scheduleId"
    required      = true
    schema_id     = "6a1d9312b949c321249f10d2"
    type          = "string"
    type_name     = "Schedules-scheduleId-AssignmentsGetRequest"
    values        = []
  }
  depends_on = [
    azurerm_api_management_api.res-348,
  ]
}

resource "azurerm_api_management_api_operation" "res-541" {
  api_management_name = azurerm_api_management.res-1.name
  api_name            = "voycelink-human-resources-api"
  description         = ""
  display_name        = "ScheduleController_remove"
  method              = "DELETE"
  operation_id        = "ScheduleController_remove"
  resource_group_name = azurerm_resource_group.res-0.name
  url_template        = "/schedules/{id}"
  request {
    description = ""
    header {
      default_value = ""
      description   = ""
      name          = "x-tenant-id"
      required      = true
      schema_id     = "6a1d9312b949c321249f10d2"
      type          = ""
      type_name     = "Schedules-id-DeleteRequest-1"
      values        = []
    }
  }
  response {
    description = ""
    status_code = 200
  }
  template_parameter {
    default_value = ""
    description   = ""
    name          = "id"
    required      = true
    schema_id     = "6a1d9312b949c321249f10d2"
    type          = "string"
    type_name     = "Schedules-id-DeleteRequest"
    values        = []
  }
  depends_on = [
    azurerm_api_management_api.res-348,
  ]
}

resource "azurerm_api_management_api_operation" "res-543" {
  api_management_name = azurerm_api_management.res-1.name
  api_name            = "voycelink-human-resources-api"
  description         = ""
  display_name        = "ScheduleController_removeAll"
  method              = "DELETE"
  operation_id        = "ScheduleController_removeAll"
  resource_group_name = azurerm_resource_group.res-0.name
  url_template        = "/schedules"
  request {
    description = ""
    header {
      default_value = ""
      description   = ""
      name          = "x-tenant-id"
      required      = true
      schema_id     = "6a1d9312b949c321249f10d2"
      type          = ""
      type_name     = "SchedulesDeleteRequest"
      values        = []
    }
    representation {
      content_type = "application/json"
      schema_id    = "6a1d9312b949c321249f10d2"
      type_name    = "RemoveMassiveSchedulesDto"
      example {
        description = ""
        name        = "default"
        summary     = ""
        value = jsonencode({
          ids = ["string"]
        })
      }
    }
  }
  response {
    description = ""
    status_code = 200
  }
  depends_on = [
    azurerm_api_management_api.res-348,
  ]
}

resource "azurerm_api_management_api_operation" "res-545" {
  api_management_name = azurerm_api_management.res-1.name
  api_name            = "voycelink-human-resources-api"
  description         = ""
  display_name        = "ScheduleController_removeAssignments"
  method              = "DELETE"
  operation_id        = "ScheduleController_removeAssignments"
  resource_group_name = azurerm_resource_group.res-0.name
  url_template        = "/schedules/{id}/assignments"
  request {
    description = ""
    header {
      default_value = ""
      description   = ""
      name          = "x-tenant-id"
      required      = true
      schema_id     = "6a1d9312b949c321249f10d2"
      type          = ""
      type_name     = "Schedules-id-AssignmentsDeleteRequest-1"
      values        = []
    }
    representation {
      content_type = "application/json"
      schema_id    = "6a1d9312b949c321249f10d2"
      type_name    = "RemoveAssignmentDto"
      example {
        description = ""
        name        = "default"
        summary     = ""
        value = jsonencode({
          employeeIds = ["string"]
        })
      }
    }
  }
  response {
    description = ""
    status_code = 200
  }
  template_parameter {
    default_value = ""
    description   = ""
    name          = "id"
    required      = true
    schema_id     = "6a1d9312b949c321249f10d2"
    type          = "string"
    type_name     = "Schedules-id-AssignmentsDeleteRequest"
    values        = []
  }
  depends_on = [
    azurerm_api_management_api.res-348,
  ]
}

resource "azurerm_api_management_api_operation" "res-547" {
  api_management_name = azurerm_api_management.res-1.name
  api_name            = "voycelink-human-resources-api"
  description         = "This endpoint updates a specific schedule day based on its ID."
  display_name        = "Update a schedule day"
  method              = "PUT"
  operation_id        = "ScheduleController_updateDay"
  resource_group_name = azurerm_resource_group.res-0.name
  url_template        = "/schedules/day/{id}"
  request {
    description = ""
    header {
      default_value = ""
      description   = ""
      name          = "x-tenant-id"
      required      = true
      schema_id     = "6a1d9312b949c321249f10d2"
      type          = ""
      type_name     = "SchedulesDay-id-PutRequest-1"
      values        = []
    }
    representation {
      content_type = "application/json"
      schema_id    = "6a1d9312b949c321249f10d2"
      type_name    = "DayDto"
      example {
        description = ""
        name        = "default"
        summary     = ""
        value = jsonencode({
          dayOfWeek    = 0
          duration     = 0
          endDayOfWeek = 0
          endTime      = "string"
          startTime    = "string"
        })
      }
    }
  }
  response {
    description = "The schedule day has been successfully updated."
    status_code = 200
    representation {
      content_type = "application/json"
      schema_id    = "6a1d9312b949c321249f10d2"
      type_name    = "DayDtoResponse"
      example {
        description = ""
        name        = "default"
        summary     = ""
        value       = jsonencode({})
      }
    }
  }
  template_parameter {
    default_value = ""
    description   = ""
    name          = "id"
    required      = true
    schema_id     = "6a1d9312b949c321249f10d2"
    type          = "string"
    type_name     = "SchedulesDay-id-PutRequest"
    values        = []
  }
  depends_on = [
    azurerm_api_management_api.res-348,
  ]
}

resource "azurerm_api_management_api_operation" "res-549" {
  api_management_name = azurerm_api_management.res-1.name
  api_name            = "voycelink-human-resources-api"
  description         = "Get Tax Form, defaults to latest version"
  display_name        = "Get Tax Form, defaults to latest version"
  method              = "GET"
  operation_id        = "TaxFormController_getTaxForm"
  resource_group_name = azurerm_resource_group.res-0.name
  url_template        = "/tax-form"
  request {
    description = ""
    header {
      default_value = ""
      description   = ""
      name          = "x-tenant-id"
      required      = true
      schema_id     = "6a1d9312b949c321249f10d2"
      type          = ""
      type_name     = "Tax-formGetRequest-1"
      values        = []
    }
    query_parameter {
      default_value = ""
      description   = "Tax Form version"
      name          = "version"
      required      = false
      schema_id     = "6a1d9312b949c321249f10d2"
      type          = "string"
      type_name     = "Tax-formGetRequest"
      values        = []
    }
  }
  response {
    description = "Tax Form found"
    status_code = 200
    representation {
      content_type = "application/json"
      schema_id    = "6a1d9312b949c321249f10d2"
      type_name    = "GetTaxFormResponseRequestDto"
      example {
        description = ""
        name        = "default"
        summary     = ""
        value = jsonencode({
          fileUrl = "https://example.com/tax-form.pdf"
          version = "string"
        })
      }
    }
  }
  depends_on = [
    azurerm_api_management_api.res-348,
  ]
}

resource "azurerm_api_management_api_operation" "res-551" {
  api_management_name = azurerm_api_management.res-1.name
  api_name            = "voycelink-human-resources-api"
  description         = "Sign a Tax Form"
  display_name        = "Sign a Tax Form"
  method              = "POST"
  operation_id        = "TaxFormController_signTaxForm"
  resource_group_name = azurerm_resource_group.res-0.name
  url_template        = "/tax-form/sign"
  request {
    description = ""
    header {
      default_value = ""
      description   = ""
      name          = "x-tenant-id"
      required      = true
      schema_id     = "6a1d9312b949c321249f10d2"
      type          = ""
      type_name     = "Tax-formSignPostRequest"
      values        = []
    }
    representation {
      content_type = "multipart/form-data"
      schema_id    = ""
      type_name    = ""
      form_parameter {
        default_value = ""
        description   = "Tax Form version"
        name          = "version"
        required      = true
        schema_id     = ""
        type          = "string"
        type_name     = ""
        values        = []
      }
      form_parameter {
        default_value = ""
        description   = "PDF File of Tax Form signed"
        name          = "file"
        required      = true
        schema_id     = ""
        type          = "string"
        type_name     = ""
        values        = []
      }
    }
  }
  response {
    description = "Tax Form signed"
    status_code = 200
    representation {
      content_type = "application/json"
      schema_id    = "6a1d9312b949c321249f10d2"
      type_name    = "SignTaxFormResponseDto"
      example {
        description = ""
        name        = "default"
        summary     = ""
        value = jsonencode({
          fileUrl = "https://example.com/signed-tax-form.pdf"
        })
      }
    }
  }
  depends_on = [
    azurerm_api_management_api.res-348,
  ]
}

resource "azurerm_api_management_api_operation" "res-553" {
  api_management_name = azurerm_api_management.res-1.name
  api_name            = "voycelink-human-resources-api"
  description         = "Create a new time entry"
  display_name        = "Create a new time entry"
  method              = "POST"
  operation_id        = "TimeEntryController_create"
  resource_group_name = azurerm_resource_group.res-0.name
  url_template        = "/time-entries"
  request {
    description = ""
    header {
      default_value = ""
      description   = ""
      name          = "x-tenant-id"
      required      = true
      schema_id     = "6a1d9312b949c321249f10d2"
      type          = ""
      type_name     = "Time-entriesPostRequest"
      values        = []
    }
    representation {
      content_type = "application/json"
      schema_id    = "6a1d9312b949c321249f10d2"
      type_name    = "CreateTimeEntryRequestDto"
      example {
        description = ""
        name        = "default"
        summary     = ""
        value = jsonencode({
          employeeId = "cm48ek7ua00016pon7s23pm9s"
          eventType  = "Clock_in"
          timestamp  = "2024-12-06T08:30:00Z"
        })
      }
    }
  }
  response {
    description = ""
    status_code = 201
    representation {
      content_type = "application/json"
      schema_id    = "6a1d9312b949c321249f10d2"
      type_name    = "CreateTimeEntryResponseDto"
      example {
        description = ""
        name        = "default"
        summary     = ""
        value = jsonencode({
          data = {
            createdAt  = "2024-12-06T08:30:01Z"
            employeeId = "cm48ek7ua00016pon7s23pm9s"
            id         = "1a2b3c4d5e6f"
            status     = "Late"
            time       = "2024-12-06T08:30:00Z"
            type       = "Clock_in"
            updatedAt  = "2024-12-06T08:30:01Z"
          }
          message = "The request was successful"
          status  = 200
          success = true
        })
      }
    }
  }
  depends_on = [
    azurerm_api_management_api.res-348,
  ]
}

resource "azurerm_api_management_api_operation" "res-555" {
  api_management_name = azurerm_api_management.res-1.name
  api_name            = "voycelink-human-resources-api"
  description         = "Get time entries"
  display_name        = "Get time entries"
  method              = "GET"
  operation_id        = "TimeEntryController_findMany"
  resource_group_name = azurerm_resource_group.res-0.name
  url_template        = "/time-entries?take={take}&skip={skip}"
  request {
    description = ""
    header {
      default_value = ""
      description   = ""
      name          = "x-tenant-id"
      required      = true
      schema_id     = "6a1d9312b949c321249f10d2"
      type          = ""
      type_name     = "Time-entriesGetRequest-7"
      values        = []
    }
    query_parameter {
      default_value = ""
      description   = "Search query for time entries"
      name          = "search"
      required      = false
      schema_id     = "6a1d9312b949c321249f10d2"
      type          = "string"
      type_name     = "Time-entriesGetRequest"
      values        = []
    }
    query_parameter {
      default_value = "2024-12-01T00:00:00Z"
      description   = "Start time of the requested period"
      name          = "startTime"
      required      = false
      schema_id     = "6a1d9312b949c321249f10d2"
      type          = "string"
      type_name     = "Time-entriesGetRequest-1"
      values        = []
    }
    query_parameter {
      default_value = "2025-12-09T23:59:59Z"
      description   = "End time of the requested period"
      name          = "endTime"
      required      = false
      schema_id     = "6a1d9312b949c321249f10d2"
      type          = "string"
      type_name     = "Time-entriesGetRequest-2"
      values        = []
    }
    query_parameter {
      default_value = ""
      description   = "Filter by positions (comma-separated values)"
      name          = "position"
      required      = false
      schema_id     = "6a1d9312b949c321249f10d2"
      type          = "array"
      type_name     = "Time-entriesGetRequest-5"
      values        = []
    }
    query_parameter {
      default_value = ""
      description   = "Filter by department ID"
      name          = "department"
      required      = false
      schema_id     = "6a1d9312b949c321249f10d2"
      type          = "array"
      type_name     = "Time-entriesGetRequest-6"
      values        = []
    }
  }
  response {
    description = ""
    status_code = 200
    representation {
      content_type = "application/json"
      schema_id    = "6a1d9312b949c321249f10d2"
      type_name    = "GetTimeEntriesResponseDto"
      example {
        description = ""
        name        = "default"
        summary     = ""
        value = jsonencode({
          data = [{
            createdAt  = "2024-12-06T08:30:01Z"
            employeeId = "cm48ek7ua00016pon7s23pm9s"
            id         = "1a2b3c4d5e6f"
            status     = "Late"
            time       = "2024-12-06T08:30:00Z"
            type       = "Clock_in"
            updatedAt  = "2024-12-06T08:30:01Z"
          }]
          message = "The request was successful"
          status  = 200
          success = true
        })
      }
    }
  }
  template_parameter {
    default_value = ""
    description   = "Number of time entries to take"
    name          = "take"
    required      = true
    schema_id     = "6a1d9312b949c321249f10d2"
    type          = "number"
    type_name     = "Time-entriesGetRequest-3"
    values        = []
  }
  template_parameter {
    default_value = ""
    description   = "Number of time entries to skip"
    name          = "skip"
    required      = true
    schema_id     = "6a1d9312b949c321249f10d2"
    type          = "number"
    type_name     = "Time-entriesGetRequest-4"
    values        = []
  }
  depends_on = [
    azurerm_api_management_api.res-348,
  ]
}

resource "azurerm_api_management_api_operation" "res-557" {
  api_management_name = azurerm_api_management.res-1.name
  api_name            = "voycelink-human-resources-api"
  description         = ""
  display_name        = "TimeEntryController_getHistory"
  method              = "GET"
  operation_id        = "TimeEntryController_getHistory"
  resource_group_name = azurerm_resource_group.res-0.name
  url_template        = "/time-entries/history"
  request {
    description = ""
    header {
      default_value = ""
      description   = ""
      name          = "x-tenant-id"
      required      = true
      schema_id     = "6a1d9312b949c321249f10d2"
      type          = ""
      type_name     = "Time-entriesHistoryGetRequest-4"
      values        = []
    }
    query_parameter {
      default_value = ""
      description   = "Indicates if the request is for an agent"
      name          = "isAgent"
      required      = false
      schema_id     = "6a1d9312b949c321249f10d2"
      type          = "boolean"
      type_name     = "Time-entriesHistoryGetRequest"
      values        = []
    }
    query_parameter {
      default_value = ""
      description   = "The number of records to return"
      name          = "take"
      required      = false
      schema_id     = "6a1d9312b949c321249f10d2"
      type          = "number"
      type_name     = "Time-entriesHistoryGetRequest-1"
      values        = []
    }
    query_parameter {
      default_value = ""
      description   = "The number of records to skip for pagination"
      name          = "skip"
      required      = false
      schema_id     = "6a1d9312b949c321249f10d2"
      type          = "number"
      type_name     = "Time-entriesHistoryGetRequest-2"
      values        = []
    }
    query_parameter {
      default_value = ""
      description   = "Query to filter time entries"
      name          = "query"
      required      = false
      schema_id     = "6a1d9312b949c321249f10d2"
      type          = "string"
      type_name     = "Time-entriesHistoryGetRequest-3"
      values        = []
    }
  }
  response {
    description = ""
    status_code = 200
  }
  depends_on = [
    azurerm_api_management_api.res-348,
  ]
}

resource "azurerm_api_management_api_operation" "res-559" {
  api_management_name = azurerm_api_management.res-1.name
  api_name            = "voycelink-human-resources-api"
  description         = "Get time entries report"
  display_name        = "Get time entries report"
  method              = "POST"
  operation_id        = "TimeEntryController_report"
  resource_group_name = azurerm_resource_group.res-0.name
  url_template        = "/time-entries/report"
  request {
    description = ""
    header {
      default_value = ""
      description   = ""
      name          = "x-tenant-id"
      required      = true
      schema_id     = "6a1d9312b949c321249f10d2"
      type          = ""
      type_name     = "Time-entriesReportPostRequest"
      values        = []
    }
    representation {
      content_type = "application/json"
      schema_id    = "6a1d9312b949c321249f10d2"
      type_name    = "GetTimeEntriesReportRequestDto"
      example {
        description = ""
        name        = "default"
        summary     = ""
        value = jsonencode({
          employeesIds = ["cm489st080002bf0rp2ld1uxf", "cm48ek7ua00016pon7s23pm9s"]
          endTime      = "2024-12-09T23:59:59Z"
          startTime    = "2024-12-09T00:00:00Z"
        })
      }
    }
  }
  response {
    description = ""
    status_code = 200
    representation {
      content_type = "application/json"
      schema_id    = "6a1d9312b949c321249f10d2"
      type_name    = "GetTimeEntriesReportRequestDto"
      example {
        description = ""
        name        = "default"
        summary     = ""
        value = jsonencode({
          employeesIds = ["cm489st080002bf0rp2ld1uxf", "cm48ek7ua00016pon7s23pm9s"]
          endTime      = "2024-12-09T23:59:59Z"
          startTime    = "2024-12-09T00:00:00Z"
        })
      }
    }
  }
  depends_on = [
    azurerm_api_management_api.res-348,
  ]
}

resource "azurerm_api_management_api_operation" "res-563" {
  api_management_name = azurerm_api_management.res-1.name
  api_name            = "voycelink-payroll-api"
  description         = "Create agent payroll"
  display_name        = "Create agent payroll"
  method              = "POST"
  operation_id        = "AgentPayrollController_saveAgent"
  resource_group_name = azurerm_resource_group.res-0.name
  url_template        = "/agent-payroll"
  request {
    description = ""
    header {
      default_value = ""
      description   = ""
      name          = "x-tenant-id"
      required      = true
      schema_id     = "68e37bd7fb4268067097258b"
      type          = ""
      type_name     = "Agent-payrollPostRequest"
      values        = []
    }
    representation {
      content_type = "application/json"
      schema_id    = "68e37bd7fb4268067097258b"
      type_name    = "CreateAgentPayrollDto"
      example {
        description = ""
        name        = "default"
        summary     = ""
        value = jsonencode({
          agentId     = "agent-123"
          employeeId  = "employee-456"
          paymentUnit = "hour"
          peridiocity = "monthly"
        })
      }
    }
  }
  response {
    description = "Create agent payroll"
    status_code = 201
  }
  depends_on = [
    azurerm_api_management_api.res-562,
  ]
}

resource "azurerm_api_management_api_operation" "res-565" {
  api_management_name = azurerm_api_management.res-1.name
  api_name            = "voycelink-payroll-api"
  description         = "Delete agent rate"
  display_name        = "Delete agent rate"
  method              = "DELETE"
  operation_id        = "AgentRateController_delete"
  resource_group_name = azurerm_resource_group.res-0.name
  url_template        = "/agent-rate/{id}"
  request {
    description = ""
    header {
      default_value = ""
      description   = ""
      name          = "x-tenant-id"
      required      = true
      schema_id     = "68e37bd7fb4268067097258b"
      type          = ""
      type_name     = "Agent-rate-id-DeleteRequest-1"
      values        = []
    }
  }
  response {
    description = "Delete agent rate"
    status_code = 200
  }
  template_parameter {
    default_value = ""
    description   = ""
    name          = "id"
    required      = true
    schema_id     = "68e37bd7fb4268067097258b"
    type          = "string"
    type_name     = "Agent-rate-id-DeleteRequest"
    values        = []
  }
  depends_on = [
    azurerm_api_management_api.res-562,
  ]
}

resource "azurerm_api_management_api_operation" "res-567" {
  api_management_name = azurerm_api_management.res-1.name
  api_name            = "voycelink-payroll-api"
  description         = "list agent rate"
  display_name        = "list agent rate"
  method              = "GET"
  operation_id        = "AgentRateController_getListRate"
  resource_group_name = azurerm_resource_group.res-0.name
  url_template        = "/agent-rate/paginated?employeeId={employeeId}"
  request {
    description = ""
    header {
      default_value = ""
      description   = ""
      name          = "x-tenant-id"
      required      = true
      schema_id     = "68e37bd7fb4268067097258b"
      type          = ""
      type_name     = "Agent-ratePaginatedGetRequest-3"
      values        = []
    }
    query_parameter {
      default_value = ""
      description   = "Current page number (for pagination)"
      name          = "skip"
      required      = false
      schema_id     = "68e37bd7fb4268067097258b"
      type          = "number"
      type_name     = "Agent-ratePaginatedGetRequest-1"
      values        = []
    }
    query_parameter {
      default_value = ""
      description   = "Number of items per page (for pagination)"
      name          = "take"
      required      = false
      schema_id     = "68e37bd7fb4268067097258b"
      type          = "number"
      type_name     = "Agent-ratePaginatedGetRequest-2"
      values        = []
    }
  }
  response {
    description = "list agent rate"
    status_code = 200
  }
  template_parameter {
    default_value = ""
    description   = "Employee Id"
    name          = "employeeId"
    required      = true
    schema_id     = "68e37bd7fb4268067097258b"
    type          = "string"
    type_name     = "Agent-ratePaginatedGetRequest"
    values        = []
  }
  depends_on = [
    azurerm_api_management_api.res-562,
  ]
}

resource "azurerm_api_management_api_operation" "res-569" {
  api_management_name = azurerm_api_management.res-1.name
  api_name            = "voycelink-payroll-api"
  description         = "Get agent rate"
  display_name        = "Get agent rate"
  method              = "GET"
  operation_id        = "AgentRateController_getRate"
  resource_group_name = azurerm_resource_group.res-0.name
  url_template        = "/agent-rate/{employeeId}"
  request {
    description = ""
    header {
      default_value = ""
      description   = ""
      name          = "x-tenant-id"
      required      = true
      schema_id     = "68e37bd7fb4268067097258b"
      type          = ""
      type_name     = "Agent-rate-employeeId-GetRequest-1"
      values        = []
    }
  }
  response {
    description = "Get agent rate"
    status_code = 200
  }
  template_parameter {
    default_value = ""
    description   = ""
    name          = "employeeId"
    required      = true
    schema_id     = "68e37bd7fb4268067097258b"
    type          = "string"
    type_name     = "Agent-rate-employeeId-GetRequest"
    values        = []
  }
  depends_on = [
    azurerm_api_management_api.res-562,
  ]
}

resource "azurerm_api_management_api_operation" "res-571" {
  api_management_name = azurerm_api_management.res-1.name
  api_name            = "voycelink-payroll-api"
  description         = "Create agent payroll"
  display_name        = "Create agent payroll"
  method              = "POST"
  operation_id        = "AgentRateController_saveAgent"
  resource_group_name = azurerm_resource_group.res-0.name
  url_template        = "/agent-rate"
  request {
    description = ""
    header {
      default_value = ""
      description   = ""
      name          = "x-tenant-id"
      required      = true
      schema_id     = "68e37bd7fb4268067097258b"
      type          = ""
      type_name     = "Agent-ratePostRequest"
      values        = []
    }
    representation {
      content_type = "application/json"
      schema_id    = "68e37bd7fb4268067097258b"
      type_name    = "CreateAgentRateDto"
      example {
        description = ""
        name        = "default"
        summary     = ""
        value = jsonencode({
          agentId      = "agent-123"
          amount       = 150.5
          channel      = "voice"
          currency     = "USD"
          languageId   = 1
          specialityId = 3
        })
      }
    }
  }
  response {
    description = "Create agent payroll"
    status_code = 201
  }
  depends_on = [
    azurerm_api_management_api.res-562,
  ]
}

resource "azurerm_api_management_api_operation" "res-573" {
  api_management_name = azurerm_api_management.res-1.name
  api_name            = "voycelink-payroll-api"
  description         = "Update agent payroll"
  display_name        = "Update agent payroll"
  method              = "PATCH"
  operation_id        = "AgentRateController_updateAgent"
  resource_group_name = azurerm_resource_group.res-0.name
  url_template        = "/agent-rate/{rateId}"
  request {
    description = ""
    header {
      default_value = ""
      description   = ""
      name          = "x-tenant-id"
      required      = true
      schema_id     = "68e37bd7fb4268067097258b"
      type          = ""
      type_name     = "Agent-rate-rateId-PatchRequest-1"
      values        = []
    }
    representation {
      content_type = "application/json"
      schema_id    = "68e37bd7fb4268067097258b"
      type_name    = "UpdateAgentRateDto"
      example {
        description = ""
        name        = "default"
        summary     = ""
        value = jsonencode({
          amount       = 150.5
          channel      = "voice"
          languageId   = 1
          specialityId = 3
        })
      }
    }
  }
  response {
    description = "update agent payroll"
    status_code = 200
  }
  template_parameter {
    default_value = ""
    description   = ""
    name          = "rateId"
    required      = true
    schema_id     = "68e37bd7fb4268067097258b"
    type          = "string"
    type_name     = "Agent-rate-rateId-PatchRequest"
    values        = []
  }
  depends_on = [
    azurerm_api_management_api.res-562,
  ]
}

resource "azurerm_api_management_api_operation" "res-575" {
  api_management_name = azurerm_api_management.res-1.name
  api_name            = "voycelink-payroll-api"
  description         = ""
  display_name        = "LogPayrollDetailController_get"
  method              = "GET"
  operation_id        = "LogPayrollDetailController_get"
  resource_group_name = azurerm_resource_group.res-0.name
  url_template        = "/log-payroll-details/{payrollId}"
  request {
    description = ""
    header {
      default_value = ""
      description   = ""
      name          = "x-tenant-id"
      required      = true
      schema_id     = "68e37bd7fb4268067097258b"
      type          = ""
      type_name     = "Log-payroll-details-payrollId-GetRequest-1"
      values        = []
    }
  }
  response {
    description = ""
    status_code = 200
  }
  template_parameter {
    default_value = ""
    description   = ""
    name          = "payrollId"
    required      = true
    schema_id     = "68e37bd7fb4268067097258b"
    type          = "string"
    type_name     = "Log-payroll-details-payrollId-GetRequest"
    values        = []
  }
  depends_on = [
    azurerm_api_management_api.res-562,
  ]
}

resource "azurerm_api_management_api_operation" "res-577" {
  api_management_name = azurerm_api_management.res-1.name
  api_name            = "voycelink-payroll-api"
  description         = ""
  display_name        = "LogPayrollDetailController_getUpdateClose"
  method              = "GET"
  operation_id        = "LogPayrollDetailController_getUpdateClose"
  resource_group_name = azurerm_resource_group.res-0.name
  url_template        = "/log-payroll-details/close/{payrollId}"
  request {
    description = ""
    header {
      default_value = ""
      description   = ""
      name          = "x-tenant-id"
      required      = true
      schema_id     = "68e37bd7fb4268067097258b"
      type          = ""
      type_name     = "Log-payroll-detailsClose-payrollId-GetRequest-1"
      values        = []
    }
  }
  response {
    description = ""
    status_code = 200
  }
  template_parameter {
    default_value = ""
    description   = ""
    name          = "payrollId"
    required      = true
    schema_id     = "68e37bd7fb4268067097258b"
    type          = "string"
    type_name     = "Log-payroll-detailsClose-payrollId-GetRequest"
    values        = []
  }
  depends_on = [
    azurerm_api_management_api.res-562,
  ]
}

resource "azurerm_api_management_api_operation" "res-579" {
  api_management_name = azurerm_api_management.res-1.name
  api_name            = "voycelink-payroll-api"
  description         = "Create operation"
  display_name        = "Create operation"
  method              = "POST"
  operation_id        = "OperationController_create"
  resource_group_name = azurerm_resource_group.res-0.name
  url_template        = "/operation"
  request {
    description = ""
    header {
      default_value = ""
      description   = ""
      name          = "x-tenant-id"
      required      = true
      schema_id     = "68e37bd7fb4268067097258b"
      type          = ""
      type_name     = "OperationPostRequest"
      values        = []
    }
    representation {
      content_type = "application/json"
      schema_id    = "68e37bd7fb4268067097258b"
      type_name    = "CreateOperationRequestDto"
      example {
        description = ""
        name        = "default"
        summary     = ""
        value = jsonencode({
          employeeId = "cmcnfmpfq000108js3xiwcq0k"
          evidence   = "data:image/jpeg;base64,/9j/4AAQSkZJRgABAQEAYABgAAD/2wBDAAMCAgMCAgMDAwMEAwMEBQgFBQQEBQoHBwYIDAoMDAsKCwsNDhIQDQ4RDgsLEBYQERMUFRUVDA8XGBYUGBIUFRT/2wBDAQMEBAUEBQkFBQkUDQsNFBQUFBQUFBQUFBQUFBQUFBQUFBQUFBQUFBQUFBQUFBQUFBQUFBQUFBQUFBQUFBQUFBT/wAARCAA6ADoDASIAAhEBAxEB/8QAHwAAAQUBAQEBAQEAAAAAAAAAAAECAwQFBgcICQoL/8QAtRAAAgEDAwIEAwUFBAQAAAF9AQIDAAQRBRIhMUEGE1FhByJxFDKBkaEII0KxwRVS0fAkM2JyggkKFhcYGRolJicoKSo0NTY3ODk6Q0RFRkdISUpTVFVWV1hZWmNkZWZnaGlqc3R1dnd4eXqDhIWGh4iJipKTlJWWl5iZmqKjpKWmp6ipqrKztLW2t7i5usLDxMXGx8jJytLT1NXW19jZ2uHi4+Tl5ufo6erx8vP09fb3+Pn6/8QAHwEAAwEBAQEBAQEBAQAAAAAAAAECAwQFBgcICQoL/8QAtREAAgECBAQDBAcFBAQAAQJ3AAECAxEEBSExBhJBUQdhcRMiMoEIFEKRobHBCSMzUvAVYnLRChYkNOEl8RcYGRomJygpKjU2Nzg5OkNERUZHSElKU1RVVldYWVpjZGVmZ2hpanN0dXZ3eHl6goOEhYaHiImKkpOUlZaXmJmaoqOkpaanqKmqsrO0tba3uLm6wsPExcbHyMnK0tPU1dbX2Nna4uPk5ebn6Onq8vP09fb3+Pn6/9oADAMBAAIRAxEAPwD9UicAmsXxh4y0LwH4fvNb8RavZ6HpFmm+4vb+ZYoox7sxx9B1PYVS+JXxE0L4U+Bda8XeJL5dP0TSbdrm5nIydo4CqP4nYkKq9SxA71+OeofH/wAN/t2fHwzfGz4gn4afC3SmMul+G4fM2yjPCNIqlElZRl5X5wSqKOwB9RfF/wD4LIeAfCt1PY+AfDGoeNXjyo1K6k/s+0J9UypkYdOqr1rzBv8AgrN8b5fEVjpcHwb00Xl7a/b7XTTDfPdXFttZvNjXILJtR23bcYUnpWZ+wl8EPAv7Sn7QviX4k3miaRo3w98MXS2nhrwquxVlZeYXlQktJsXEjM+d8knJIQrXrPxKCr/wWN+GuW4/4R3AI4z/AKNe/wCcfh6UxXK3wp/4LOeFNZvILL4g+CtQ8Mbm2HUtKm+3wKeOWQhJAPZQx6DFffXw6+J3hX4seGbXxD4R16z8QaPcDCXVlKHAburD7yMO6tgjnIr82P8Agpn8CPDnwn8deHfjl4c0vRbkTXyw+JvDVyIzBf7s/vWiPUSDdG7KAQWR8hstXiHiT4v+DP2QvixoPjn9m/x+dW0HXIo7jWfAd55zxWysA32eaQqEbG5guMyxFT94GiwXP2/DA9DnvS1578B/jT4e/aA+GWjeNvDUhNhqEX7y3kI821mBxJDKB0dGyPfqOCK9B3D1pDPzp/4KYeINW+MHxc+En7OWg3j2w8RXkep6q8Z5WPeyRsQOoRUnlwe6IfSt7/got8E/hR8L/wBjvULyz8D6PDq2jwWWjaJqCWyx3VvmWNA3mLhnIjV2O7OSM14T+0j8WvEHwq/4Knap4o0PwTefEHVdH0e3t7PRrPzDJtkslDSDYjthfNft/FXG/tyftjfEf47fBW28MeKPgtrHw60r+1YLr+1b77TskdEkCxYkhQZIYnrn5OlMR7P8GP8Agkx4A+InwR8DeJtT8R+JtC8VatpNvqF2bK4hMStMokACPGWACsBjd2rwPxX+w3pug/t1eFfgpF4312ay1bShenXJFT7ZABFcP5a4ONv7rH/Aq+hfBn/BRb4v+HfB+h6VZfsw+Irq0sbKC1hmja8KyokaoGXFqeCADwT7Zr528W/tXePtW/bo8KfFC5+D2rWXivTdM+xweDH+0fabmPyp08xcweZjEznIQ/doEfUOsf8ABHX4c6d4Q128HivxVrevR6fO9g1xcQJF9oEbGPcBHlhuAyMjjNU/+CTPwv8Ahv48+AeratqngrRdR8WWeq3Ol3uoXtqk8zwtHG6L84IUbZGTC4zt55NWv+HlXxqK4b9lfxKQeD/x+49CP+PWvmP9hv8Aaw8efATTfHdl4U+DurePrfVNWW7nWxafGnyAMvlNsgk5x67T8vSmB9IfsXLP+yn+298SP2fZJpD4W1pf7Y0FZHztKoJI8HuTAWRj1Jtx+P6R+Sp5PWvx5t/jt4q+M3/BRj4IeKfEXw6vvhpq4aPTTY3/AJwe5hJuB5v7yNCRiV16dq/YdUDKDlvzqRo/N/8Aakuh+z5/wUu+EfxOu28jw54ms10m9u24SNsNbOzHthZbds/7J9Dj1T/grN4Xk8S/sb6xdQJ5n9japY6i+3nCeYYSfymr0r9t79mOH9qL4H3/AIeh8uLxLYv9v0S4lO1VuVUjyyeySKWU+mQ3avzZ8D+Lvj/+13rUvwC8UfE/T/ALaTZDTbvRdagNvc6i0PymN9qlppRtBYF1GPmAPWmB+p37OPxG0rxL+zh8NvEVxqNvbxXfh+xMkk86oPMWFUcEnHIdWB+hr4q+I3i7QpP+CvPw71VNa046ZF4f8uS9F3GYUP2W9G0yA4DZOMZzkivn39in9jXwZ+0J4q8aeBfiT4k8SeH/ABl4RuWiOgWk0SIbdW8uQr5iMQUkBDADGHQ881qeLv2G/h1oP/BQLwd8FLa61p/B+r6QL64me8i+1+YIbh/lcRbcZhT+HoTQI/XbXPH2i6T4P1rxBDqVrd2ml2E19LJDOsgCRxlySVJ4wv6V8Sf8EcNDnj+B/jfxRcgq2veJZGTJyXEcKZI45+aRx/wE+lfMn7d37Fvw0/ZO8K6I/g/xV4puvFniC7FnZ6DcTxSedDjErNsjU4+ZEGQclx1wcU/EXiD47f8ABO228N+DdE+J2katNrdr53/CFWsBurjTppgC26MqSrGRyEZX+dhnbjmmB9EWt0P2iv8AgrdDeWDfbdA+GelNBJOpDRmaNHVlB9RcXLDj/nkfSv0gDbQBhjjjNfKf/BPH9lu9/Z1+FdzqXidS/wAQfFci6hrMkp3SwjBMduWPUrvdnP8AfduuBX1dtqRgy7hXy5+1x+wT4S/abaLX7S4bwh8QbNR9l8RWKcylcFFnQY3gY4cEOuBgkDFfUtMm4jYjg4oGfiJ8SPgH+1l8A/jJZ/EyXS9R8SeI9NCbfFfh+IX4vURSmblUXzGBTCN5q5YYyScZp65+19461f8Aa08K/Gq/+F96mv6LpH9myaKkdykNxP5M0fmgmPci5m3bMEjZjceo/cC4YrJFgkZPP60/+FPdsGmKx+IWn/DX9q/9qz4423xLHhXULDW43A0/VNZsxY6fpca/6sQJOOkZYsu1Xbdl+Wya/QP9lX/gnronwR8QDx7441d/iH8UZ3Mz6xeFnhtJDnc0Iclmk5P71/m54C19dOAqMQMHOMipl+6KAsNRSvbFPoopDP/Z"
          minutes    = "12"
          origin     = "internal"
          rates = [{
            minutes = 30
            rateId  = "rate1"
            }, {
            minutes = 20
            rateId  = "rate2"
          }]
        })
      }
    }
  }
  response {
    description = "Operation created successfully"
    status_code = 200
    representation {
      content_type = "application/json"
      schema_id    = "68e37bd7fb4268067097258b"
      type_name    = "CreateOperationResponseDto"
      example {
        description = ""
        name        = "default"
        summary     = ""
        value = jsonencode({
          employeeId = "cmfcnwwdwô013b60rk5vn911"
          evidence   = "https://azure.blobs.com/ipU_vceursM"
          id         = "cmfcs8rpb004w304xquk1tzo"
          minutes    = 12
          origin     = "internal"
          rateId     = null
          type       = "general"
        })
      }
    }
  }
  depends_on = [
    azurerm_api_management_api.res-562,
  ]
}

resource "azurerm_api_management_api_operation" "res-581" {
  api_management_name = azurerm_api_management.res-1.name
  api_name            = "voycelink-payroll-api"
  description         = "list operations"
  display_name        = "list operations"
  method              = "GET"
  operation_id        = "OperationController_getAll"
  resource_group_name = azurerm_resource_group.res-0.name
  url_template        = "/operation"
  request {
    description = ""
    header {
      default_value = ""
      description   = ""
      name          = "x-tenant-id"
      required      = true
      schema_id     = "68e37bd7fb4268067097258b"
      type          = ""
      type_name     = "OperationGetRequest-7"
      values        = []
    }
    query_parameter {
      default_value = ""
      description   = "Start date in YYYY-MM-DD format"
      name          = "startDate"
      required      = false
      schema_id     = "68e37bd7fb4268067097258b"
      type          = "string"
      type_name     = "OperationGetRequest"
      values        = []
    }
    query_parameter {
      default_value = ""
      description   = "End date in YYYY-MM-DD format"
      name          = "endDate"
      required      = false
      schema_id     = "68e37bd7fb4268067097258b"
      type          = "string"
      type_name     = "OperationGetRequest-1"
      values        = []
    }
    query_parameter {
      default_value = ""
      description   = "Search text for email, first name, or last name"
      name          = "search"
      required      = false
      schema_id     = "68e37bd7fb4268067097258b"
      type          = "string"
      type_name     = "OperationGetRequest-2"
      values        = []
    }
    query_parameter {
      default_value = ""
      description   = "Customer IDs"
      name          = "customerId"
      required      = false
      schema_id     = "68e37bd7fb4268067097258b"
      type          = "string"
      type_name     = "OperationGetRequest-3"
      values        = []
    }
    query_parameter {
      default_value = ""
      description   = "Number of records to skip (for pagination)"
      name          = "skip"
      required      = false
      schema_id     = "68e37bd7fb4268067097258b"
      type          = "number"
      type_name     = "OperationGetRequest-4"
      values        = []
    }
    query_parameter {
      default_value = ""
      description   = "Number of records to return (page size)"
      name          = "take"
      required      = false
      schema_id     = "68e37bd7fb4268067097258b"
      type          = "number"
      type_name     = "OperationGetRequest-5"
      values        = []
    }
    query_parameter {
      default_value = ""
      description   = "Origin of the operation"
      name          = "origin"
      required      = false
      schema_id     = "68e37bd7fb4268067097258b"
      type          = "string"
      type_name     = "OperationGetRequest-6"
      values        = []
    }
  }
  response {
    description = "List operations"
    status_code = 200
  }
  depends_on = [
    azurerm_api_management_api.res-562,
  ]
}

resource "azurerm_api_management_api_operation" "res-583" {
  api_management_name = azurerm_api_management.res-1.name
  api_name            = "voycelink-payroll-api"
  description         = "Register payment detail"
  display_name        = "Register payment detail"
  method              = "POST"
  operation_id        = "PaymentDetailController_create"
  resource_group_name = azurerm_resource_group.res-0.name
  url_template        = "/payment-detail"
  request {
    description = ""
    header {
      default_value = ""
      description   = ""
      name          = "x-tenant-id"
      required      = true
      schema_id     = "68e37bd7fb4268067097258b"
      type          = ""
      type_name     = "Payment-detailPostRequest"
      values        = []
    }
    representation {
      content_type = "application/json"
      schema_id    = "68e37bd7fb4268067097258b"
      type_name    = "CreatePaymentDetailRequestDto"
      example {
        description = ""
        name        = "default"
        summary     = ""
        value = jsonencode({
          agent_id      = "agent10"
          call_id       = "call10"
          channel       = "voice"
          duration      = 10
          language_id   = 1
          speciality_id = 1
          timestamp     = "2025-10-06T08:17:03Z"
        })
      }
    }
  }
  response {
    description = "Event registered successfully"
    status_code = 201
  }
  depends_on = [
    azurerm_api_management_api.res-562,
  ]
}

resource "azurerm_api_management_api_operation" "res-585" {
  api_management_name = azurerm_api_management.res-1.name
  api_name            = "voycelink-payroll-api"
  description         = "Get a payroll method by employeeId"
  display_name        = "Get a payroll method by employeeId"
  method              = "GET"
  operation_id        = "PayrollController_async"
  resource_group_name = azurerm_resource_group.res-0.name
  url_template        = "/payroll-method/{employeeId}"
  request {
    description = ""
    header {
      default_value = ""
      description   = ""
      name          = "x-tenant-id"
      required      = true
      schema_id     = "68e37bd7fb4268067097258b"
      type          = ""
      type_name     = "Payroll-method-employeeId-GetRequest-1"
      values        = []
    }
  }
  response {
    description = ""
    status_code = 200
  }
  template_parameter {
    default_value = ""
    description   = ""
    name          = "employeeId"
    required      = true
    schema_id     = "68e37bd7fb4268067097258b"
    type          = "string"
    type_name     = "Payroll-method-employeeId-GetRequest"
    values        = []
  }
  depends_on = [
    azurerm_api_management_api.res-562,
  ]
}

resource "azurerm_api_management_api_operation" "res-587" {
  api_management_name = azurerm_api_management.res-1.name
  api_name            = "voycelink-payroll-api"
  description         = "Create a new payroll method"
  display_name        = "Create a new payroll method"
  method              = "POST"
  operation_id        = "PayrollController_createMethod"
  resource_group_name = azurerm_resource_group.res-0.name
  url_template        = "/payroll-method"
  request {
    description = ""
    header {
      default_value = ""
      description   = ""
      name          = "x-tenant-id"
      required      = true
      schema_id     = "68e37bd7fb4268067097258b"
      type          = ""
      type_name     = "Payroll-methodPostRequest"
      values        = []
    }
    representation {
      content_type = "application/json"
      schema_id    = "68e37bd7fb4268067097258b"
      type_name    = "CreatePayrollMethodRequestDto"
      example {
        description = ""
        name        = "default"
        summary     = ""
        value = jsonencode({
          accountNumber = ""
          bankName      = ""
          country       = ""
          currency      = ""
          employeeId    = ""
          identifier    = ""
          owner         = "John Doe"
          paymentDate   = ""
          routingNumber = ""
          serviceName   = ""
          swiftCode     = ""
          type          = ""
        })
      }
    }
  }
  response {
    description = ""
    status_code = 201
  }
  depends_on = [
    azurerm_api_management_api.res-562,
  ]
}

resource "azurerm_api_management_api_operation" "res-589" {
  api_management_name = azurerm_api_management.res-1.name
  api_name            = "voycelink-payroll-api"
  description         = "Dashboard Payroll"
  display_name        = "Dashboard Payroll"
  method              = "GET"
  operation_id        = "PayrollController_dashboard"
  resource_group_name = azurerm_resource_group.res-0.name
  url_template        = "/payrolls/dashboard"
  request {
    description = ""
    header {
      default_value = ""
      description   = ""
      name          = "x-tenant-id"
      required      = true
      schema_id     = "68e37bd7fb4268067097258b"
      type          = ""
      type_name     = "PayrollsDashboardGetRequest-2"
      values        = []
    }
    query_parameter {
      default_value = ""
      description   = ""
      name          = "year"
      required      = false
      schema_id     = "68e37bd7fb4268067097258b"
      type          = "number"
      type_name     = "PayrollsDashboardGetRequest"
      values        = []
    }
    query_parameter {
      default_value = ""
      description   = ""
      name          = "month"
      required      = false
      schema_id     = "68e37bd7fb4268067097258b"
      type          = "number"
      type_name     = "PayrollsDashboardGetRequest-1"
      values        = []
    }
  }
  response {
    description = "Dasboard of payroll"
    status_code = 200
  }
  depends_on = [
    azurerm_api_management_api.res-562,
  ]
}

resource "azurerm_api_management_api_operation" "res-591" {
  api_management_name = azurerm_api_management.res-1.name
  api_name            = "voycelink-payroll-api"
  description         = "Get a payroll"
  display_name        = "Get a payroll"
  method              = "GET"
  operation_id        = "PayrollController_getAll"
  resource_group_name = azurerm_resource_group.res-0.name
  url_template        = "/payrolls"
  request {
    description = ""
    header {
      default_value = ""
      description   = ""
      name          = "x-tenant-id"
      required      = true
      schema_id     = "68e37bd7fb4268067097258b"
      type          = ""
      type_name     = "PayrollsGetRequest-9"
      values        = []
    }
    query_parameter {
      default_value = ""
      description   = "Name of employee"
      name          = "search"
      required      = false
      schema_id     = "68e37bd7fb4268067097258b"
      type          = "string"
      type_name     = "PayrollsGetRequest"
      values        = []
    }
    query_parameter {
      default_value = ""
      description   = "Employee Id"
      name          = "employeeId"
      required      = false
      schema_id     = "68e37bd7fb4268067097258b"
      type          = "string"
      type_name     = "PayrollsGetRequest-1"
      values        = []
    }
    query_parameter {
      default_value = ""
      description   = "Type of payment"
      name          = "typePayment"
      required      = false
      schema_id     = "68e37bd7fb4268067097258b"
      type          = "string"
      type_name     = "PayrollsGetRequest-2"
      values        = []
    }
    query_parameter {
      default_value = ""
      description   = "Status of payroll"
      name          = "status"
      required      = false
      schema_id     = "68e37bd7fb4268067097258b"
      type          = "string"
      type_name     = "PayrollsGetRequest-3"
      values        = []
    }
    query_parameter {
      default_value = ""
      description   = "Number of month"
      name          = "month"
      required      = false
      schema_id     = "68e37bd7fb4268067097258b"
      type          = "number"
      type_name     = "PayrollsGetRequest-4"
      values        = []
    }
    query_parameter {
      default_value = ""
      description   = "Type of payroll"
      name          = "type"
      required      = false
      schema_id     = "68e37bd7fb4268067097258b"
      type          = "string"
      type_name     = "PayrollsGetRequest-5"
      values        = []
    }
    query_parameter {
      default_value = ""
      description   = "Current page number (for pagination)"
      name          = "skip"
      required      = false
      schema_id     = "68e37bd7fb4268067097258b"
      type          = "number"
      type_name     = "PayrollsGetRequest-6"
      values        = []
    }
    query_parameter {
      default_value = ""
      description   = "Number of items per page (for pagination)"
      name          = "take"
      required      = false
      schema_id     = "68e37bd7fb4268067097258b"
      type          = "number"
      type_name     = "PayrollsGetRequest-7"
      values        = []
    }
    query_parameter {
      default_value = ""
      description   = "Customer Id"
      name          = "customerId"
      required      = false
      schema_id     = "68e37bd7fb4268067097258b"
      type          = "string"
      type_name     = "PayrollsGetRequest-8"
      values        = []
    }
  }
  response {
    description = "List of payroll"
    status_code = 200
    representation {
      content_type = "application/json"
      schema_id    = "68e37bd7fb4268067097258b"
      type_name    = "PaginatedPayrollResponseDto"
      example {
        description = ""
        name        = "default"
        summary     = ""
        value = jsonencode({
          data = [{
            changes = [{
              approvedData = {
                date     = "2025-08-03T02:31:55Z"
                email    = "luisbastidas.1993@gmail.com"
                id       = "cmcc6n9lr0004caus8h5o3x3l"
                name     = "Luis Bastidas"
                photoUrl = "https://voycelinkdev.azureedge.net/public/users/cmcc6n9lr0004caus8h5o3x3l/profile-picture-7e95ad7b-0d36-456a-95d2-6eea9ae25ca5/6e5046a2-72a0-4680-81bc-46ddb24338f2.jpg"
              }
              editClose = {
                date     = "2025-08-03T02:31:55Z"
                email    = "luisbastidas.1993@gmail.com"
                id       = "cmcc6n9lr0004caus8h5o3x3l"
                name     = "Luis Bastidas"
                photoUrl = "https://voycelinkdev.azureedge.net/public/users/cmcc6n9lr0004caus8h5o3x3l/profile-picture-7e95ad7b-0d36-456a-95d2-6eea9ae25ca5/6e5046a2-72a0-4680-81bc-46ddb24338f2.jpg"
              }
            }]
            cycle = {
              endDate   = "2025-08-31T05:00:00Z"
              startDate = "2025-08-01T05:00:00Z"
            }
            id              = "cmdvqf8jg0002yjg0rngu1vs1"
            invoice         = "af95c4ba-ec8e-4075-8fe6-4d499dc5c805.pdf"
            paymentDate     = "2025-09-10T05:00:00Z"
            returnedInvoice = false
            totalAmount     = 185.6
          }]
          message = "The request was successful"
          status  = 200
          success = true
        })
      }
    }
  }
  depends_on = [
    azurerm_api_management_api.res-562,
  ]
}

resource "azurerm_api_management_api_operation" "res-593" {
  api_management_name = azurerm_api_management.res-1.name
  api_name            = "voycelink-payroll-api"
  description         = "Get a payroll by date"
  display_name        = "Get a payroll by date"
  method              = "GET"
  operation_id        = "PayrollController_getAllByDate"
  resource_group_name = azurerm_resource_group.res-0.name
  url_template        = "/payrolls/paid?month={month}&year={year}&skip={skip}&take={take}"
  request {
    description = ""
    header {
      default_value = ""
      description   = ""
      name          = "x-tenant-id"
      required      = true
      schema_id     = "68e37bd7fb4268067097258b"
      type          = ""
      type_name     = "PayrollsPaidGetRequest-4"
      values        = []
    }
  }
  response {
    description = "List of payroll by date"
    status_code = 200
    representation {
      content_type = "application/json"
      schema_id    = "68e37bd7fb4268067097258b"
      type_name    = "GetPayrollByDateResponseDto"
      example {
        description = ""
        name        = "default"
        summary     = ""
        value = jsonencode({
          PayCycle    = "string"
          amount      = 0
          id          = "string"
          paymentDate = "string"
          status      = "string"
        })
      }
    }
  }
  template_parameter {
    default_value = ""
    description   = "motth"
    name          = "month"
    required      = true
    schema_id     = "68e37bd7fb4268067097258b"
    type          = "number"
    type_name     = "PayrollsPaidGetRequest"
    values        = []
  }
  template_parameter {
    default_value = ""
    description   = "year"
    name          = "year"
    required      = true
    schema_id     = "68e37bd7fb4268067097258b"
    type          = "number"
    type_name     = "PayrollsPaidGetRequest-1"
    values        = []
  }
  template_parameter {
    default_value = ""
    description   = "Current page number (for pagination)"
    name          = "skip"
    required      = true
    schema_id     = "68e37bd7fb4268067097258b"
    type          = "number"
    type_name     = "PayrollsPaidGetRequest-2"
    values        = []
  }
  template_parameter {
    default_value = ""
    description   = "Number of items per page (for pagination)"
    name          = "take"
    required      = true
    schema_id     = "68e37bd7fb4268067097258b"
    type          = "number"
    type_name     = "PayrollsPaidGetRequest-3"
    values        = []
  }
  depends_on = [
    azurerm_api_management_api.res-562,
  ]
}

resource "azurerm_api_management_api_operation" "res-595" {
  api_management_name = azurerm_api_management.res-1.name
  api_name            = "voycelink-payroll-api"
  description         = "Get payroll by Agent - Closed"
  display_name        = "Get payroll by Agent - Closed"
  method              = "GET"
  operation_id        = "PayrollController_getByAgent"
  resource_group_name = azurerm_resource_group.res-0.name
  url_template        = "/payrolls/agent"
  request {
    description = ""
    header {
      default_value = ""
      description   = ""
      name          = "x-tenant-id"
      required      = true
      schema_id     = "68e37bd7fb4268067097258b"
      type          = ""
      type_name     = "PayrollsAgentGetRequest"
      values        = []
    }
  }
  response {
    description = "Get payroll by Agent - Closed"
    status_code = 200
    representation {
      content_type = "application/json"
      schema_id    = "68e37bd7fb4268067097258b"
      type_name    = "PaginatedPayrollResponseDto"
      example {
        description = ""
        name        = "default"
        summary     = ""
        value = jsonencode({
          data = [{
            changes = [{
              approvedData = {
                date     = "2025-08-03T02:31:55Z"
                email    = "luisbastidas.1993@gmail.com"
                id       = "cmcc6n9lr0004caus8h5o3x3l"
                name     = "Luis Bastidas"
                photoUrl = "https://voycelinkdev.azureedge.net/public/users/cmcc6n9lr0004caus8h5o3x3l/profile-picture-7e95ad7b-0d36-456a-95d2-6eea9ae25ca5/6e5046a2-72a0-4680-81bc-46ddb24338f2.jpg"
              }
              editClose = {
                date     = "2025-08-03T02:31:55Z"
                email    = "luisbastidas.1993@gmail.com"
                id       = "cmcc6n9lr0004caus8h5o3x3l"
                name     = "Luis Bastidas"
                photoUrl = "https://voycelinkdev.azureedge.net/public/users/cmcc6n9lr0004caus8h5o3x3l/profile-picture-7e95ad7b-0d36-456a-95d2-6eea9ae25ca5/6e5046a2-72a0-4680-81bc-46ddb24338f2.jpg"
              }
            }]
            cycle = {
              endDate   = "2025-08-31T05:00:00Z"
              startDate = "2025-08-01T05:00:00Z"
            }
            id              = "cmdvqf8jg0002yjg0rngu1vs1"
            invoice         = "af95c4ba-ec8e-4075-8fe6-4d499dc5c805.pdf"
            paymentDate     = "2025-09-10T05:00:00Z"
            returnedInvoice = false
            totalAmount     = 185.6
          }]
          message = "The request was successful"
          status  = 200
          success = true
        })
      }
    }
  }
  depends_on = [
    azurerm_api_management_api.res-562,
  ]
}

resource "azurerm_api_management_api_operation" "res-597" {
  api_management_name = azurerm_api_management.res-1.name
  api_name            = "voycelink-payroll-api"
  description         = "Get payroll by Agent Id"
  display_name        = "Get payroll by Agent Id"
  method              = "GET"
  operation_id        = "PayrollController_getByAgentId"
  resource_group_name = azurerm_resource_group.res-0.name
  url_template        = "/payrolls/agent/{id}"
  request {
    description = ""
    header {
      default_value = ""
      description   = ""
      name          = "x-tenant-id"
      required      = true
      schema_id     = "68e37bd7fb4268067097258b"
      type          = ""
      type_name     = "PayrollsAgent-id-GetRequest-1"
      values        = []
    }
  }
  response {
    description = "Get payroll by Agent Id"
    status_code = 200
    representation {
      content_type = "application/json"
      schema_id    = "68e37bd7fb4268067097258b"
      type_name    = "GetPayrollById"
      example {
        description = ""
        name        = "default"
        summary     = ""
        value = jsonencode({
          paymentDate = "2025-09-10T05:00:00Z"
          paymentUnit = "185.6"
          periodicity = "monthly"
        })
      }
    }
  }
  template_parameter {
    default_value = ""
    description   = ""
    name          = "id"
    required      = true
    schema_id     = "68e37bd7fb4268067097258b"
    type          = "string"
    type_name     = "PayrollsAgent-id-GetRequest"
    values        = []
  }
  depends_on = [
    azurerm_api_management_api.res-562,
  ]
}

resource "azurerm_api_management_api_operation" "res-599" {
  api_management_name = azurerm_api_management.res-1.name
  api_name            = "voycelink-payroll-api"
  description         = "Get external excel template"
  display_name        = "Get external excel template"
  method              = "GET"
  operation_id        = "PayrollController_getExternalExcelTemplate"
  resource_group_name = azurerm_resource_group.res-0.name
  url_template        = "/payrolls/external-excel-template"
  request {
    description = ""
    header {
      default_value = ""
      description   = ""
      name          = "x-tenant-id"
      required      = true
      schema_id     = "68e37bd7fb4268067097258b"
      type          = ""
      type_name     = "PayrollsExternal-excel-templateGetRequest"
      values        = []
    }
  }
  response {
    description = "External excel template retrieved successfully"
    status_code = 200
    representation {
      content_type = "application/vnd.openxmlformats-officedocument.spreadsheetml.sheet"
      schema_id    = "68e37bd7fb4268067097258b"
      type_name    = "PayrollsExternal-excel-templateGet200ApplicationVnd-openxmlformats-officedocument-spreadsheetml-sheetResponse"
      example {
        description = ""
        name        = "default"
        summary     = ""
        value       = "<PayrollsExternal-excel-templateGet200ApplicationVnd-openxmlformats-officedocument-spreadsheetml-sheetResponse>string</PayrollsExternal-excel-templateGet200ApplicationVnd-openxmlformats-officedocument-spreadsheetml-sheetResponse>"
      }
    }
  }
  depends_on = [
    azurerm_api_management_api.res-562,
  ]
}

resource "azurerm_api_management_api_operation" "res-601" {
  api_management_name = azurerm_api_management.res-1.name
  api_name            = "voycelink-payroll-api"
  description         = "Get invoice by payroll ID"
  display_name        = "Get invoice by payroll ID"
  method              = "GET"
  operation_id        = "PayrollController_getInvoice"
  resource_group_name = azurerm_resource_group.res-0.name
  url_template        = "/payrolls/invoice/{id}"
  request {
    description = ""
    header {
      default_value = ""
      description   = ""
      name          = "x-tenant-id"
      required      = true
      schema_id     = "68e37bd7fb4268067097258b"
      type          = ""
      type_name     = "PayrollsInvoice-id-GetRequest-1"
      values        = []
    }
  }
  response {
    description = "Invoice retrieved successfully"
    status_code = 200
    representation {
      content_type = "application/json"
      schema_id    = "68e37bd7fb4268067097258b"
      type_name    = "GetInvoiceResponseDto"
      example {
        description = ""
        name        = "default"
        summary     = ""
        value = jsonencode({
          id      = "string"
          invoice = "string"
        })
      }
    }
  }
  template_parameter {
    default_value = ""
    description   = ""
    name          = "id"
    required      = true
    schema_id     = "68e37bd7fb4268067097258b"
    type          = "string"
    type_name     = "PayrollsInvoice-id-GetRequest"
    values        = []
  }
  depends_on = [
    azurerm_api_management_api.res-562,
  ]
}

resource "azurerm_api_management_api_operation" "res-603" {
  api_management_name = azurerm_api_management.res-1.name
  api_name            = "voycelink-payroll-api"
  description         = "Import payroll for Excel"
  display_name        = "Import payroll for Excel"
  method              = "PUT"
  operation_id        = "PayrollController_importPayroll"
  resource_group_name = azurerm_resource_group.res-0.name
  url_template        = "/payrolls/import"
  request {
    description = ""
    header {
      default_value = ""
      description   = ""
      name          = "x-tenant-id"
      required      = true
      schema_id     = "68e37bd7fb4268067097258b"
      type          = ""
      type_name     = "PayrollsImportPutRequest"
      values        = []
    }
  }
  response {
    description = "Payroll imported successfully"
    status_code = 200
  }
  depends_on = [
    azurerm_api_management_api.res-562,
  ]
}

resource "azurerm_api_management_api_operation" "res-605" {
  api_management_name = azurerm_api_management.res-1.name
  api_name            = "voycelink-payroll-api"
  description         = "Get excel report"
  display_name        = "Get excel report"
  method              = "GET"
  operation_id        = "PayrollController_reportExcel"
  resource_group_name = azurerm_resource_group.res-0.name
  url_template        = "/payroll-method/report/excel"
  request {
    description = ""
    header {
      default_value = ""
      description   = ""
      name          = "x-tenant-id"
      required      = true
      schema_id     = "68e37bd7fb4268067097258b"
      type          = ""
      type_name     = "Payroll-methodReportExcelGetRequest"
      values        = []
    }
  }
  response {
    description = ""
    status_code = 200
  }
  depends_on = [
    azurerm_api_management_api.res-562,
  ]
}

resource "azurerm_api_management_api_operation" "res-607" {
  api_management_name = azurerm_api_management.res-1.name
  api_name            = "voycelink-payroll-api"
  description         = "Payroll payment"
  display_name        = "Payroll payment"
  method              = "GET"
  operation_id        = "PayrollController_sendPayroll"
  resource_group_name = azurerm_resource_group.res-0.name
  url_template        = "/payrolls/pay-export?type={type}"
  request {
    description = ""
    header {
      default_value = ""
      description   = ""
      name          = "x-tenant-id"
      required      = true
      schema_id     = "68e37bd7fb4268067097258b"
      type          = ""
      type_name     = "PayrollsPay-exportGetRequest-3"
      values        = []
    }
    query_parameter {
      default_value = ""
      description   = ""
      name          = "month"
      required      = false
      schema_id     = "68e37bd7fb4268067097258b"
      type          = "number"
      type_name     = "PayrollsPay-exportGetRequest-1"
      values        = []
    }
    query_parameter {
      default_value = ""
      description   = ""
      name          = "year"
      required      = false
      schema_id     = "68e37bd7fb4268067097258b"
      type          = "number"
      type_name     = "PayrollsPay-exportGetRequest-2"
      values        = []
    }
  }
  response {
    description = "Payroll payment"
    status_code = 200
  }
  template_parameter {
    default_value = ""
    description   = ""
    name          = "type"
    required      = true
    schema_id     = "68e37bd7fb4268067097258b"
    type          = "string"
    type_name     = "PayrollsPay-exportGetRequest"
    values        = []
  }
  depends_on = [
    azurerm_api_management_api.res-562,
  ]
}

resource "azurerm_api_management_api_operation" "res-609" {
  api_management_name = azurerm_api_management.res-1.name
  api_name            = "voycelink-payroll-api"
  description         = "Update a payroll method"
  display_name        = "Update a payroll method"
  method              = "PATCH"
  operation_id        = "PayrollController_updateMethod"
  resource_group_name = azurerm_resource_group.res-0.name
  url_template        = "/payroll-method/{payrollMethodId}"
  request {
    description = ""
    header {
      default_value = ""
      description   = ""
      name          = "x-tenant-id"
      required      = true
      schema_id     = "68e37bd7fb4268067097258b"
      type          = ""
      type_name     = "Payroll-method-payrollMethodId-PatchRequest-1"
      values        = []
    }
    representation {
      content_type = "application/json"
      schema_id    = "68e37bd7fb4268067097258b"
      type_name    = "UpdatePayrollMethodRequestDto"
      example {
        description = ""
        name        = "default"
        summary     = ""
        value = jsonencode({
          accountNumber = ""
          bankName      = ""
          country       = ""
          currency      = ""
          identifier    = ""
          owner         = "John Doe"
          paymentDate   = ""
          routingNumber = ""
          serviceName   = ""
          swiftCode     = ""
          type          = ""
        })
      }
    }
  }
  response {
    description = ""
    status_code = 200
  }
  template_parameter {
    default_value = ""
    description   = ""
    name          = "payrollMethodId"
    required      = true
    schema_id     = "68e37bd7fb4268067097258b"
    type          = "string"
    type_name     = "Payroll-method-payrollMethodId-PatchRequest"
    values        = []
  }
  depends_on = [
    azurerm_api_management_api.res-562,
  ]
}

resource "azurerm_api_management_api_operation" "res-611" {
  api_management_name = azurerm_api_management.res-1.name
  api_name            = "voycelink-payroll-api"
  description         = "Toggle returnedInvoice by payroll ID"
  display_name        = "Toggle returnedInvoice by payroll ID"
  method              = "PUT"
  operation_id        = "PayrollController_updateReturnedInvoice"
  resource_group_name = azurerm_resource_group.res-0.name
  url_template        = "/payrolls/returned-invoice/{payrollId}"
  request {
    description = ""
    header {
      default_value = ""
      description   = ""
      name          = "x-tenant-id"
      required      = true
      schema_id     = "68e37bd7fb4268067097258b"
      type          = ""
      type_name     = "PayrollsReturned-invoice-payrollId-PutRequest-1"
      values        = []
    }
  }
  response {
    description = "returnedInvoice toggled successfully"
    status_code = 200
  }
  template_parameter {
    default_value = ""
    description   = ""
    name          = "payrollId"
    required      = true
    schema_id     = "68e37bd7fb4268067097258b"
    type          = "string"
    type_name     = "PayrollsReturned-invoice-payrollId-PutRequest"
    values        = []
  }
  depends_on = [
    azurerm_api_management_api.res-562,
  ]
}

resource "azurerm_api_management_api_operation" "res-613" {
  api_management_name = azurerm_api_management.res-1.name
  api_name            = "voycelink-payroll-api"
  description         = "Update a payroll state closed"
  display_name        = "Update a payroll state closed"
  method              = "PUT"
  operation_id        = "PayrollController_updateState"
  resource_group_name = azurerm_resource_group.res-0.name
  url_template        = "/payrolls/closed/{id}"
  request {
    description = ""
    header {
      default_value = ""
      description   = ""
      name          = "x-tenant-id"
      required      = true
      schema_id     = "68e37bd7fb4268067097258b"
      type          = ""
      type_name     = "PayrollsClosed-id-PutRequest-1"
      values        = []
    }
  }
  response {
    description = "Payroll state updated"
    status_code = 201
  }
  template_parameter {
    default_value = ""
    description   = ""
    name          = "id"
    required      = true
    schema_id     = "68e37bd7fb4268067097258b"
    type          = "string"
    type_name     = "PayrollsClosed-id-PutRequest"
    values        = []
  }
  depends_on = [
    azurerm_api_management_api.res-562,
  ]
}

resource "azurerm_api_management_api_operation" "res-615" {
  api_management_name = azurerm_api_management.res-1.name
  api_name            = "voycelink-payroll-api"
  description         = "Update a payroll state approved"
  display_name        = "Update a payroll state approved"
  method              = "PUT"
  operation_id        = "PayrollController_updateStateApproved"
  resource_group_name = azurerm_resource_group.res-0.name
  url_template        = "/payrolls/approved/{id}"
  request {
    description = ""
    header {
      default_value = ""
      description   = ""
      name          = "x-tenant-id"
      required      = true
      schema_id     = "68e37bd7fb4268067097258b"
      type          = ""
      type_name     = "PayrollsApproved-id-PutRequest-1"
      values        = []
    }
  }
  response {
    description = "Payroll state updated approved"
    status_code = 201
  }
  template_parameter {
    default_value = ""
    description   = ""
    name          = "id"
    required      = true
    schema_id     = "68e37bd7fb4268067097258b"
    type          = "string"
    type_name     = "PayrollsApproved-id-PutRequest"
    values        = []
  }
  depends_on = [
    azurerm_api_management_api.res-562,
  ]
}

resource "azurerm_api_management_api_operation" "res-617" {
  api_management_name = azurerm_api_management.res-1.name
  api_name            = "voycelink-payroll-api"
  description         = "Update a payroll state approved"
  display_name        = "Update a payroll state approved"
  method              = "PUT"
  operation_id        = "PayrollController_updateStatePaid"
  resource_group_name = azurerm_resource_group.res-0.name
  url_template        = "/payrolls/paid/{id}"
  request {
    description = ""
    header {
      default_value = ""
      description   = ""
      name          = "x-tenant-id"
      required      = true
      schema_id     = "68e37bd7fb4268067097258b"
      type          = ""
      type_name     = "PayrollsPaid-id-PutRequest-1"
      values        = []
    }
  }
  response {
    description = "Payroll state updated approved"
    status_code = 201
  }
  template_parameter {
    default_value = ""
    description   = ""
    name          = "id"
    required      = true
    schema_id     = "68e37bd7fb4268067097258b"
    type          = "string"
    type_name     = "PayrollsPaid-id-PutRequest"
    values        = []
  }
  depends_on = [
    azurerm_api_management_api.res-562,
  ]
}

resource "azurerm_api_management_api_operation" "res-619" {
  api_management_name = azurerm_api_management.res-1.name
  api_name            = "voycelink-payroll-api"
  description         = "Upload invoice"
  display_name        = "Upload invoice"
  method              = "PUT"
  operation_id        = "PayrollController_uploadInvoice"
  resource_group_name = azurerm_resource_group.res-0.name
  url_template        = "/payrolls/upload-invoice"
  request {
    description = ""
    header {
      default_value = ""
      description   = ""
      name          = "x-tenant-id"
      required      = true
      schema_id     = "68e37bd7fb4268067097258b"
      type          = ""
      type_name     = "PayrollsUpload-invoicePutRequest"
      values        = []
    }
    representation {
      content_type = "multipart/form-data"
      schema_id    = ""
      type_name    = ""
      form_parameter {
        default_value = ""
        description   = "Payroll ID"
        name          = "id"
        required      = true
        schema_id     = ""
        type          = "string"
        type_name     = ""
        values        = []
      }
      form_parameter {
        default_value = ""
        description   = "Invoice file"
        name          = "invoice"
        required      = false
        schema_id     = ""
        type          = "string"
        type_name     = ""
        values        = []
      }
    }
  }
  response {
    description = "Invoice uploaded successfully"
    status_code = 200
    representation {
      content_type = "application/json"
      schema_id    = "68e37bd7fb4268067097258b"
      type_name    = "UploadInvoiceResponseDto"
      example {
        description = ""
        name        = "default"
        summary     = ""
        value = jsonencode({
          id      = "string"
          invoice = "string"
        })
      }
    }
  }
  depends_on = [
    azurerm_api_management_api.res-562,
  ]
}

resource "azurerm_api_management_api_operation" "res-621" {
  api_management_name = azurerm_api_management.res-1.name
  api_name            = "voycelink-payroll-api"
  description         = "Create a payroll detail"
  display_name        = "Create a payroll detail"
  method              = "POST"
  operation_id        = "PayrollDetailController_create"
  resource_group_name = azurerm_resource_group.res-0.name
  url_template        = "/payroll-details"
  request {
    description = ""
    header {
      default_value = ""
      description   = ""
      name          = "x-tenant-id"
      required      = true
      schema_id     = "68e37bd7fb4268067097258b"
      type          = ""
      type_name     = "Payroll-detailsPostRequest"
      values        = []
    }
    representation {
      content_type = "application/json"
      schema_id    = "68e37bd7fb4268067097258b"
      type_name    = "CreatePayrollDetailRequestDto"
      example {
        description = ""
        name        = "default"
        summary     = ""
        value = jsonencode({
          description = "Payment of services by payment date"
          payroll_id  = "cmd3gddf60007w3tsrs2wsbzm"
          subtotal    = 12
          type        = "deductions"
        })
      }
    }
  }
  response {
    description = "Payroll detail created"
    status_code = 201
    representation {
      content_type = "application/json"
      schema_id    = "68e37bd7fb4268067097258b"
      type_name    = "CreatePayrollDetailResponseDto"
      example {
        description = ""
        name        = "default"
        summary     = ""
        value = jsonencode({
          audio_minute = 0
          createdAt    = "2025-07-23T15:32:33.845Z"
          description  = "cmdg4h3260000w31gzk7ngmly"
          employeeId   = "cmbiblhar0000w32kde87uwik"
          id           = "cmdg4h3260000w31gzk7ngmly"
          paymentDate  = "2025-07-15T05:00:00Z"
          payroll_id   = "cmd3gddf60007w3tsrs2wsbzm"
          rate_id      = null
          status       = "closed"
          subtotal     = 12
          type         = "service_payment"
          type_payment = "hour"
          updatedAt    = "2025-07-23T15:32:34.878Z"
          video_minute = 0
        })
      }
    }
  }
  depends_on = [
    azurerm_api_management_api.res-562,
  ]
}

resource "azurerm_api_management_api_operation" "res-623" {
  api_management_name = azurerm_api_management.res-1.name
  api_name            = "voycelink-payroll-api"
  description         = "Create a group payroll detail"
  display_name        = "Create a group payroll detail"
  method              = "POST"
  operation_id        = "PayrollDetailController_createGroup"
  resource_group_name = azurerm_resource_group.res-0.name
  url_template        = "/payroll-details/group"
  request {
    description = ""
    header {
      default_value = ""
      description   = ""
      name          = "x-tenant-id"
      required      = true
      schema_id     = "68e37bd7fb4268067097258b"
      type          = ""
      type_name     = "Payroll-detailsGroupPostRequest"
      values        = []
    }
    representation {
      content_type = "application/json"
      schema_id    = "68e37bd7fb4268067097258b"
      type_name    = "CreateGroupPayrollDetailRequestDto"
      example {
        description = ""
        name        = "default"
        summary     = ""
        value = jsonencode({
          data = [{
            description = "Monthly base salary"
            subtotal    = 1200.5
            type        = "bonnus"
          }]
          payroll_id = "cmd3gddf60007w3tsrs2wsbzm"
          servicePayment = [{
            duration    = 30
            new_rate_id = "1"
            rate_id     = "1"
            update      = true
          }]
        })
      }
    }
  }
  response {
    description = "Payroll detail created"
    status_code = 200
    representation {
      content_type = "application/json"
      schema_id    = "68e37bd7fb4268067097258b"
      type_name    = "CreateGroupPayrollDetailResponseListDto"
      example {
        description = ""
        name        = "default"
        summary     = ""
        value       = jsonencode({})
      }
    }
  }
  depends_on = [
    azurerm_api_management_api.res-562,
  ]
}

resource "azurerm_api_management_api_operation" "res-625" {
  api_management_name = azurerm_api_management.res-1.name
  api_name            = "voycelink-payroll-api"
  description         = "Delete deductions from a payroll detail"
  display_name        = "Delete deductions from a payroll detail"
  method              = "DELETE"
  operation_id        = "PayrollDetailController_deleteDeductions"
  resource_group_name = azurerm_resource_group.res-0.name
  url_template        = "/payroll-details/{payrollId}/details/{payrollDetailId}/deductions"
  request {
    description = ""
    header {
      default_value = ""
      description   = ""
      name          = "x-tenant-id"
      required      = true
      schema_id     = "68e37bd7fb4268067097258b"
      type          = ""
      type_name     = "Payroll-details-payrollId-Details-payrollDetailId-DeductionsDeleteRequest-2"
      values        = []
    }
  }
  response {
    description = "Deductions successfully deleted from payroll detail"
    status_code = 200
  }
  template_parameter {
    default_value = ""
    description   = ""
    name          = "payrollId"
    required      = true
    schema_id     = "68e37bd7fb4268067097258b"
    type          = "string"
    type_name     = "Payroll-details-payrollId-Details-payrollDetailId-DeductionsDeleteRequest"
    values        = []
  }
  template_parameter {
    default_value = ""
    description   = ""
    name          = "payrollDetailId"
    required      = true
    schema_id     = "68e37bd7fb4268067097258b"
    type          = "string"
    type_name     = "Payroll-details-payrollId-Details-payrollDetailId-DeductionsDeleteRequest-1"
    values        = []
  }
  depends_on = [
    azurerm_api_management_api.res-562,
  ]
}

resource "azurerm_api_management_api_operation" "res-627" {
  api_management_name = azurerm_api_management.res-1.name
  api_name            = "voycelink-payroll-api"
  description         = "Get payroll details by ID"
  display_name        = "Get payroll details by ID"
  method              = "GET"
  operation_id        = "PayrollDetailController_getAll"
  resource_group_name = azurerm_resource_group.res-0.name
  url_template        = "/payroll-details/{payrollId}"
  request {
    description = ""
    header {
      default_value = ""
      description   = ""
      name          = "x-tenant-id"
      required      = true
      schema_id     = "68e37bd7fb4268067097258b"
      type          = ""
      type_name     = "Payroll-details-payrollId-GetRequest-1"
      values        = []
    }
  }
  response {
    description = "Payroll details retrieved successfully"
    status_code = 200
    representation {
      content_type = "application/json"
      schema_id    = "68e37bd7fb4268067097258b"
      type_name    = "PayrollDetailResponseDto"
      example {
        description = ""
        name        = "default"
        summary     = ""
        value = jsonencode({
          data = {
            bonnus = {
              subtotal = 0
            }
            deductions = {
              detail = [{
                description = "string"
                subtotal    = 0
              }]
              subtotal = 0
            }
            information = {
              changes = [{
                approved = {
                  email    = "string"
                  id       = "string"
                  name     = "string"
                  photoUrl = "string"
                }
                edited = {
                  email    = "string"
                  id       = "string"
                  name     = "string"
                  photoUrl = "string"
                }
              }]
              payUnit     = "string"
              paymentDate = "string"
              period      = "string"
              status      = "string"
              total       = 0
            }
            service_payment = [{
              audio_minute = 0
              createdAt    = "string"
              description  = "string"
              employeeId   = "string"
              id           = "string"
              paymentDate  = "string"
              payroll_id   = "string"
              rate_id      = "string"
              status       = "string"
              subtotal     = 0
              type         = "string"
              type_payment = "string"
              updatedAt    = "string"
              video_minute = 0
            }]
          }
          message = "The request was successful"
          status  = 200
          success = true
        })
      }
    }
  }
  template_parameter {
    default_value = ""
    description   = "ID of the payroll to retrieve"
    name          = "payrollId"
    required      = true
    schema_id     = "68e37bd7fb4268067097258b"
    type          = "string"
    type_name     = "Payroll-details-payrollId-GetRequest"
    values        = []
  }
  depends_on = [
    azurerm_api_management_api.res-562,
  ]
}

resource "azurerm_api_management_api_operation" "res-629" {
  api_management_name = azurerm_api_management.res-1.name
  api_name            = "voycelink-payroll-api"
  description         = "Update a payroll detail"
  display_name        = "Update a payroll detail"
  method              = "PUT"
  operation_id        = "PayrollDetailController_update"
  resource_group_name = azurerm_resource_group.res-0.name
  url_template        = "/payroll-details/{id}"
  request {
    description = ""
    header {
      default_value = ""
      description   = ""
      name          = "x-tenant-id"
      required      = true
      schema_id     = "68e37bd7fb4268067097258b"
      type          = ""
      type_name     = "Payroll-details-id-PutRequest-1"
      values        = []
    }
    representation {
      content_type = "application/json"
      schema_id    = "68e37bd7fb4268067097258b"
      type_name    = "UpdatePayrollDetailRequestDto"
      example {
        description = ""
        name        = "default"
        summary     = ""
        value = jsonencode({
          payroll_id = "cmd3gddf60007w3tsrs2wsbzm"
          subtotal   = 12
        })
      }
    }
  }
  response {
    description = "Payroll detail updated"
    status_code = 200
    representation {
      content_type = "application/json"
      schema_id    = "68e37bd7fb4268067097258b"
      type_name    = "CreatePayrollDetailResponseDto"
      example {
        description = ""
        name        = "default"
        summary     = ""
        value = jsonencode({
          audio_minute = 0
          createdAt    = "2025-07-23T15:32:33.845Z"
          description  = "cmdg4h3260000w31gzk7ngmly"
          employeeId   = "cmbiblhar0000w32kde87uwik"
          id           = "cmdg4h3260000w31gzk7ngmly"
          paymentDate  = "2025-07-15T05:00:00Z"
          payroll_id   = "cmd3gddf60007w3tsrs2wsbzm"
          rate_id      = null
          status       = "closed"
          subtotal     = 12
          type         = "service_payment"
          type_payment = "hour"
          updatedAt    = "2025-07-23T15:32:34.878Z"
          video_minute = 0
        })
      }
    }
  }
  template_parameter {
    default_value = ""
    description   = ""
    name          = "id"
    required      = true
    schema_id     = "68e37bd7fb4268067097258b"
    type          = "string"
    type_name     = "Payroll-details-id-PutRequest"
    values        = []
  }
  depends_on = [
    azurerm_api_management_api.res-562,
  ]
}

resource "azurerm_api_management_api_operation" "res-631" {
  api_management_name = azurerm_api_management.res-1.name
  api_name            = "voycelink-payroll-api"
  description         = "Create payroll service"
  display_name        = "Create payroll service"
  method              = "POST"
  operation_id        = "PayrollServiceController_create"
  resource_group_name = azurerm_resource_group.res-0.name
  url_template        = "/payroll-service"
  request {
    description = ""
    header {
      default_value = ""
      description   = ""
      name          = "x-tenant-id"
      required      = true
      schema_id     = "68e37bd7fb4268067097258b"
      type          = ""
      type_name     = "Payroll-servicePostRequest"
      values        = []
    }
    representation {
      content_type = "application/json"
      schema_id    = "68e37bd7fb4268067097258b"
      type_name    = "CreatePayrollServiceRequestDto"
      example {
        description = ""
        name        = "default"
        summary     = ""
        value = jsonencode({
          agentPaymentDetailId = "cmcnfmpfq000108js3xiwcq0k"
          employee_id          = "cmcnfmpfq000108js3xiwcq0k"
          peridiocity          = "Monthly"
          subtotal             = 10
        })
      }
    }
  }
  response {
    description = "Event registered successfully"
    status_code = 201
  }
  depends_on = [
    azurerm_api_management_api.res-562,
  ]
}

resource "azurerm_api_management_api_operation" "res-633" {
  api_management_name = azurerm_api_management.res-1.name
  api_name            = "voycelink-payroll-api"
  description         = ""
  display_name        = "PayrollTenantController_create"
  method              = "POST"
  operation_id        = "PayrollTenantController_create"
  resource_group_name = azurerm_resource_group.res-0.name
  url_template        = "/payroll-tenant"
  request {
    description = ""
    header {
      default_value = ""
      description   = ""
      name          = "x-tenant-id"
      required      = true
      schema_id     = "68e37bd7fb4268067097258b"
      type          = ""
      type_name     = "Payroll-tenantPostRequest"
      values        = []
    }
    representation {
      content_type = "application/json"
      schema_id    = "68e37bd7fb4268067097258b"
      type_name    = "CreatePayrollTenantRequestDto"
      example {
        description = ""
        name        = "default"
        summary     = ""
        value = jsonencode({
          currency = "USD"
          id       = "cmb021mgg0003yjbhbe4kq9ay"
          payUnit  = {}
        })
      }
    }
  }
  response {
    description = "Get job openings"
    status_code = 200
    representation {
      content_type = "application/json"
      schema_id    = "68e37bd7fb4268067097258b"
      type_name    = "CreatePayrollTenantResponseDto"
      example {
        description = ""
        name        = "default"
        summary     = ""
        value = jsonencode({
          data = [{
            createdAt = "2025-06-26T20:16:36Z"
            currency  = "USD"
            id        = "cmcdtqo380000w3b8gg4hvb7r"
            payUnit   = "hour"
            status    = true
            tenantId  = "develop"
            updatedAt = "2025-06-26T20:16:36Z"
          }]
          message = "The request was successful"
          status  = 200
          success = true
        })
      }
    }
  }
  response {
    description = "Create new tenant payroll"
    status_code = 201
  }
  depends_on = [
    azurerm_api_management_api.res-562,
  ]
}

resource "azurerm_api_management_api_operation" "res-637" {
  api_management_name = azurerm_api_management.res-1.name
  api_name            = "voycelink-stage-api"
  description         = ""
  display_name        = "DashboardIncidentController_getDashboardByCustomer"
  method              = "GET"
  operation_id        = "DashboardIncidentController_getDashboardByCustomer"
  resource_group_name = azurerm_resource_group.res-0.name
  url_template        = "/dashboard-incidents/by-customer?start_date={start_date}&end_date={end_date}"
  request {
    description = ""
    header {
      default_value = ""
      description   = ""
      name          = "x-tenant-id"
      required      = true
      schema_id     = "68e37b78fb4268067097257a"
      type          = ""
      type_name     = "Dashboard-incidentsBy-customerGetRequest-2"
      values        = []
    }
  }
  response {
    description = ""
    status_code = 200
  }
  template_parameter {
    default_value = ""
    description   = "The start date for the filter, must be a valid date."
    name          = "start_date"
    required      = true
    schema_id     = "68e37b78fb4268067097257a"
    type          = "string"
    type_name     = "Dashboard-incidentsBy-customerGetRequest"
    values        = []
  }
  template_parameter {
    default_value = ""
    description   = "The end date for the filter, must be a valid date."
    name          = "end_date"
    required      = true
    schema_id     = "68e37b78fb4268067097257a"
    type          = "string"
    type_name     = "Dashboard-incidentsBy-customerGetRequest-1"
    values        = []
  }
  depends_on = [
    azurerm_api_management_api.res-636,
  ]
}

resource "azurerm_api_management_api_operation" "res-639" {
  api_management_name = azurerm_api_management.res-1.name
  api_name            = "voycelink-stage-api"
  description         = ""
  display_name        = "DashboardIncidentController_getDashboardByTypeCall"
  method              = "GET"
  operation_id        = "DashboardIncidentController_getDashboardByTypeCall"
  resource_group_name = azurerm_resource_group.res-0.name
  url_template        = "/dashboard-incidents/by-type?start_date={start_date}&end_date={end_date}"
  request {
    description = ""
    header {
      default_value = ""
      description   = ""
      name          = "x-tenant-id"
      required      = true
      schema_id     = "68e37b78fb4268067097257a"
      type          = ""
      type_name     = "Dashboard-incidentsBy-typeGetRequest-2"
      values        = []
    }
  }
  response {
    description = ""
    status_code = 200
  }
  template_parameter {
    default_value = ""
    description   = "The start date for the filter, must be a valid date."
    name          = "start_date"
    required      = true
    schema_id     = "68e37b78fb4268067097257a"
    type          = "string"
    type_name     = "Dashboard-incidentsBy-typeGetRequest"
    values        = []
  }
  template_parameter {
    default_value = ""
    description   = "The end date for the filter, must be a valid date."
    name          = "end_date"
    required      = true
    schema_id     = "68e37b78fb4268067097257a"
    type          = "string"
    type_name     = "Dashboard-incidentsBy-typeGetRequest-1"
    values        = []
  }
  depends_on = [
    azurerm_api_management_api.res-636,
  ]
}

resource "azurerm_api_management_api_operation" "res-641" {
  api_management_name = azurerm_api_management.res-1.name
  api_name            = "voycelink-stage-api"
  description         = ""
  display_name        = "DashboardIncidentController_getDashboardCurrentInfo"
  method              = "GET"
  operation_id        = "DashboardIncidentController_getDashboardCurrentInfo"
  resource_group_name = azurerm_resource_group.res-0.name
  url_template        = "/dashboard-incidents/current-info"
  request {
    description = ""
    header {
      default_value = ""
      description   = ""
      name          = "x-tenant-id"
      required      = true
      schema_id     = "68e37b78fb4268067097257a"
      type          = ""
      type_name     = "Dashboard-incidentsCurrent-infoGetRequest"
      values        = []
    }
  }
  response {
    description = ""
    status_code = 200
  }
  depends_on = [
    azurerm_api_management_api.res-636,
  ]
}

resource "azurerm_api_management_api_operation" "res-643" {
  api_management_name = azurerm_api_management.res-1.name
  api_name            = "voycelink-stage-api"
  description         = ""
  display_name        = "DashboardIncidentController_getDashboardLastMonthsInfo"
  method              = "GET"
  operation_id        = "DashboardIncidentController_getDashboardLastMonthsInfo"
  resource_group_name = azurerm_resource_group.res-0.name
  url_template        = "/dashboard-incidents/last-months-info?start_date={start_date}&end_date={end_date}"
  request {
    description = ""
    header {
      default_value = ""
      description   = ""
      name          = "x-tenant-id"
      required      = true
      schema_id     = "68e37b78fb4268067097257a"
      type          = ""
      type_name     = "Dashboard-incidentsLast-months-infoGetRequest-2"
      values        = []
    }
  }
  response {
    description = ""
    status_code = 200
  }
  template_parameter {
    default_value = ""
    description   = "The start date for the filter, must be a valid date."
    name          = "start_date"
    required      = true
    schema_id     = "68e37b78fb4268067097257a"
    type          = "string"
    type_name     = "Dashboard-incidentsLast-months-infoGetRequest"
    values        = []
  }
  template_parameter {
    default_value = ""
    description   = "The end date for the filter, must be a valid date."
    name          = "end_date"
    required      = true
    schema_id     = "68e37b78fb4268067097257a"
    type          = "string"
    type_name     = "Dashboard-incidentsLast-months-infoGetRequest-1"
    values        = []
  }
  depends_on = [
    azurerm_api_management_api.res-636,
  ]
}

resource "azurerm_api_management_api_operation" "res-645" {
  api_management_name = azurerm_api_management.res-1.name
  api_name            = "voycelink-stage-api"
  description         = "Create a new incident"
  display_name        = "Create a new incident"
  method              = "POST"
  operation_id        = "IncidentController_createIncident"
  resource_group_name = azurerm_resource_group.res-0.name
  url_template        = "/incidents"
  request {
    description = ""
    header {
      default_value = ""
      description   = ""
      name          = "x-tenant-id"
      required      = true
      schema_id     = "68e37b78fb4268067097257a"
      type          = ""
      type_name     = "IncidentsPostRequest"
      values        = []
    }
    representation {
      content_type = "application/json"
      schema_id    = "68e37b78fb4268067097257a"
      type_name    = "CreateIncidentRequestDto"
      example {
        description = ""
        name        = "default"
        summary     = ""
        value = jsonencode({
          accountId             = "ACCT-45678"
          actionToBeTaken       = "Upgrade firmware to latest version."
          actionToPrevent       = "Scheduled monthly checks to avoid recurrence."
          agentId               = "agent_12345"
          agentResponse         = "Reset the router and checked system logs."
          callId                = "CALL-98765"
          callType              = "Technical Support"
          clientName            = "Acme Corp"
          complaintDescription  = "Customer experienced connectivity issues during the call."
          complaintReceivedDate = "2025-04-14T10:00:00Z"
          incidentDate          = "2025-04-13T02:30:00Z"
          qaId                  = "qa_112233"
          status                = "Open"
        })
      }
    }
  }
  response {
    description = "Returns the created incident"
    status_code = 201
    representation {
      content_type = "application/json"
      schema_id    = "68e37b78fb4268067097257a"
      type_name    = "GetIncidentResponseDto"
      example {
        description = ""
        name        = "default"
        summary     = ""
        value = jsonencode({
          accountId             = "string"
          accountName           = "string"
          actionToBeTaken       = "string"
          actionToPrevent       = "string"
          agentCode             = "string"
          agentId               = "string"
          agentResponse         = "string"
          callId                = "string"
          callType              = "string"
          clientName            = "string"
          complaintDescription  = "string"
          complaintReceivedDate = "string"
          createdAt             = "string"
          customerName          = "string"
          id                    = "string"
          incidentDate          = "string"
          qaId                  = "string"
          status                = "string"
          updatedAt             = "string"
        })
      }
    }
  }
  depends_on = [
    azurerm_api_management_api.res-636,
  ]
}

resource "azurerm_api_management_api_operation" "res-647" {
  api_management_name = azurerm_api_management.res-1.name
  api_name            = "voycelink-stage-api"
  description         = "Delete an incident"
  display_name        = "Delete an incident"
  method              = "DELETE"
  operation_id        = "IncidentController_deleteIncident"
  resource_group_name = azurerm_resource_group.res-0.name
  url_template        = "/incidents/{id}"
  request {
    description = ""
    header {
      default_value = ""
      description   = ""
      name          = "x-tenant-id"
      required      = true
      schema_id     = "68e37b78fb4268067097257a"
      type          = ""
      type_name     = "Incidents-id-DeleteRequest-1"
      values        = []
    }
  }
  response {
    description = "Incident deleted successfully"
    status_code = 204
    representation {
      content_type = "application/json"
      schema_id    = "68e37b78fb4268067097257a"
      type_name    = "GetIncidentResponseDto"
      example {
        description = ""
        name        = "default"
        summary     = ""
        value = jsonencode({
          accountId             = "string"
          accountName           = "string"
          actionToBeTaken       = "string"
          actionToPrevent       = "string"
          agentCode             = "string"
          agentId               = "string"
          agentResponse         = "string"
          callId                = "string"
          callType              = "string"
          clientName            = "string"
          complaintDescription  = "string"
          complaintReceivedDate = "string"
          createdAt             = "string"
          customerName          = "string"
          id                    = "string"
          incidentDate          = "string"
          qaId                  = "string"
          status                = "string"
          updatedAt             = "string"
        })
      }
    }
  }
  response {
    description = "Incident not found"
    status_code = 404
  }
  template_parameter {
    default_value = ""
    description   = ""
    name          = "id"
    required      = true
    schema_id     = "68e37b78fb4268067097257a"
    type          = "string"
    type_name     = "Incidents-id-DeleteRequest"
    values        = []
  }
  depends_on = [
    azurerm_api_management_api.res-636,
  ]
}

resource "azurerm_api_management_api_operation" "res-649" {
  api_management_name = azurerm_api_management.res-1.name
  api_name            = "voycelink-stage-api"
  description         = "Get all incidents"
  display_name        = "Get all incidents"
  method              = "GET"
  operation_id        = "IncidentController_getAllIncidents"
  resource_group_name = azurerm_resource_group.res-0.name
  url_template        = "/incidents"
  request {
    description = ""
    header {
      default_value = ""
      description   = ""
      name          = "x-tenant-id"
      required      = true
      schema_id     = "68e37b78fb4268067097257a"
      type          = ""
      type_name     = "IncidentsGetRequest-6"
      values        = []
    }
    query_parameter {
      default_value = ""
      description   = "Page number (minimum 1)"
      name          = "page"
      required      = false
      schema_id     = "68e37b78fb4268067097257a"
      type          = "number"
      type_name     = "IncidentsGetRequest"
      values        = []
    }
    query_parameter {
      default_value = ""
      description   = "Number of items per page (minimum 1)"
      name          = "limit"
      required      = false
      schema_id     = "68e37b78fb4268067097257a"
      type          = "number"
      type_name     = "IncidentsGetRequest-1"
      values        = []
    }
    query_parameter {
      default_value = ""
      description   = "Filter by status"
      name          = "status"
      required      = false
      schema_id     = "68e37b78fb4268067097257a"
      type          = "string"
      type_name     = "IncidentsGetRequest-2"
      values        = []
    }
    query_parameter {
      default_value = ""
      description   = "Search by account or customer names"
      name          = "search"
      required      = false
      schema_id     = "68e37b78fb4268067097257a"
      type          = "string"
      type_name     = "IncidentsGetRequest-3"
      values        = []
    }
    query_parameter {
      default_value = ""
      description   = "Start date of Incident entity creation (inclusive)"
      name          = "startDate"
      required      = false
      schema_id     = "68e37b78fb4268067097257a"
      type          = "string"
      type_name     = "IncidentsGetRequest-4"
      values        = []
    }
    query_parameter {
      default_value = ""
      description   = "End date of Incident entity creation (inclusive)"
      name          = "endDate"
      required      = false
      schema_id     = "68e37b78fb4268067097257a"
      type          = "string"
      type_name     = "IncidentsGetRequest-5"
      values        = []
    }
  }
  response {
    description = "Paginated response"
    status_code = 200
    representation {
      content_type = "application/json"
      schema_id    = "68e37b78fb4268067097257a"
      type_name    = "IncidentsGet200ApplicationJsonResponse"
      example {
        description = ""
        name        = "default"
        summary     = ""
        value = jsonencode({
          count = 0
          data  = [[]]
          skip  = 0
          take  = 0
        })
      }
    }
  }
  depends_on = [
    azurerm_api_management_api.res-636,
  ]
}

resource "azurerm_api_management_api_operation" "res-651" {
  api_management_name = azurerm_api_management.res-1.name
  api_name            = "voycelink-stage-api"
  description         = "Get incident by ID"
  display_name        = "Get incident by ID"
  method              = "GET"
  operation_id        = "IncidentController_getIncident"
  resource_group_name = azurerm_resource_group.res-0.name
  url_template        = "/incidents/{id}"
  request {
    description = ""
    header {
      default_value = ""
      description   = ""
      name          = "x-tenant-id"
      required      = true
      schema_id     = "68e37b78fb4268067097257a"
      type          = ""
      type_name     = "Incidents-id-GetRequest-1"
      values        = []
    }
  }
  response {
    description = "Returns an incident by ID"
    status_code = 200
    representation {
      content_type = "application/json"
      schema_id    = "68e37b78fb4268067097257a"
      type_name    = "GetIncidentResponseDto"
      example {
        description = ""
        name        = "default"
        summary     = ""
        value = jsonencode({
          accountId             = "string"
          accountName           = "string"
          actionToBeTaken       = "string"
          actionToPrevent       = "string"
          agentCode             = "string"
          agentId               = "string"
          agentResponse         = "string"
          callId                = "string"
          callType              = "string"
          clientName            = "string"
          complaintDescription  = "string"
          complaintReceivedDate = "string"
          createdAt             = "string"
          customerName          = "string"
          id                    = "string"
          incidentDate          = "string"
          qaId                  = "string"
          status                = "string"
          updatedAt             = "string"
        })
      }
    }
  }
  response {
    description = "Incident not found"
    status_code = 404
  }
  template_parameter {
    default_value = ""
    description   = ""
    name          = "id"
    required      = true
    schema_id     = "68e37b78fb4268067097257a"
    type          = "string"
    type_name     = "Incidents-id-GetRequest"
    values        = []
  }
  depends_on = [
    azurerm_api_management_api.res-636,
  ]
}

resource "azurerm_api_management_api_operation" "res-653" {
  api_management_name = azurerm_api_management.res-1.name
  api_name            = "voycelink-stage-api"
  description         = "Get incident status"
  display_name        = "Get incident status"
  method              = "GET"
  operation_id        = "IncidentController_getIncidentStatus"
  resource_group_name = azurerm_resource_group.res-0.name
  url_template        = "/incidents/{id}/status"
  request {
    description = ""
    header {
      default_value = ""
      description   = ""
      name          = "x-tenant-id"
      required      = true
      schema_id     = "68e37b78fb4268067097257a"
      type          = ""
      type_name     = "Incidents-id-StatusGetRequest-1"
      values        = []
    }
  }
  response {
    description = "Returns the status of an incident"
    status_code = 200
    representation {
      content_type = "application/json"
      schema_id    = "68e37b78fb4268067097257a"
      type_name    = "Incidents-id-StatusGet200ApplicationJsonResponse"
      example {
        description = ""
        name        = "default"
        summary     = ""
        value       = "string"
      }
    }
  }
  response {
    description = "Incident not found"
    status_code = 404
  }
  template_parameter {
    default_value = ""
    description   = ""
    name          = "id"
    required      = true
    schema_id     = "68e37b78fb4268067097257a"
    type          = "string"
    type_name     = "Incidents-id-StatusGetRequest"
    values        = []
  }
  depends_on = [
    azurerm_api_management_api.res-636,
  ]
}

resource "azurerm_api_management_api_operation" "res-655" {
  api_management_name = azurerm_api_management.res-1.name
  api_name            = "voycelink-stage-api"
  description         = "Update an incident"
  display_name        = "Update an incident"
  method              = "PUT"
  operation_id        = "IncidentController_updateIncident"
  resource_group_name = azurerm_resource_group.res-0.name
  url_template        = "/incidents/{id}"
  request {
    description = ""
    header {
      default_value = ""
      description   = ""
      name          = "x-tenant-id"
      required      = true
      schema_id     = "68e37b78fb4268067097257a"
      type          = ""
      type_name     = "Incidents-id-PutRequest-1"
      values        = []
    }
    representation {
      content_type = "application/json"
      schema_id    = "68e37b78fb4268067097257a"
      type_name    = "UpdateIncidentRequestDto"
      example {
        description = ""
        name        = "default"
        summary     = ""
        value = jsonencode({
          accountId             = "ACCT-45678"
          actionToBeTaken       = "Upgrade firmware to latest version."
          actionToPrevent       = "Scheduled monthly checks to avoid recurrence."
          agentId               = "agent_12345"
          agentResponse         = "Reset the router and checked system logs."
          callId                = "CALL-98765"
          callType              = "Technical Support"
          clientName            = "Acme Corp"
          complaintDescription  = "Customer experienced connectivity issues during the call."
          complaintReceivedDate = "2025-04-14T10:00:00Z"
          id                    = "ckvl6t0g10001z8l68x8lq5m1"
          incidentDate          = "2025-04-13T02:30:00Z"
          qaId                  = "qa_112233"
          status                = "In Progress"
        })
      }
    }
  }
  response {
    description = "Returns the updated incident"
    status_code = 200
    representation {
      content_type = "application/json"
      schema_id    = "68e37b78fb4268067097257a"
      type_name    = "GetIncidentResponseDto"
      example {
        description = ""
        name        = "default"
        summary     = ""
        value = jsonencode({
          accountId             = "string"
          accountName           = "string"
          actionToBeTaken       = "string"
          actionToPrevent       = "string"
          agentCode             = "string"
          agentId               = "string"
          agentResponse         = "string"
          callId                = "string"
          callType              = "string"
          clientName            = "string"
          complaintDescription  = "string"
          complaintReceivedDate = "string"
          createdAt             = "string"
          customerName          = "string"
          id                    = "string"
          incidentDate          = "string"
          qaId                  = "string"
          status                = "string"
          updatedAt             = "string"
        })
      }
    }
  }
  response {
    description = "Incident not found"
    status_code = 404
  }
  template_parameter {
    default_value = ""
    description   = ""
    name          = "id"
    required      = true
    schema_id     = "68e37b78fb4268067097257a"
    type          = "string"
    type_name     = "Incidents-id-PutRequest"
    values        = []
  }
  depends_on = [
    azurerm_api_management_api.res-636,
  ]
}

resource "azurerm_api_management_api_operation" "res-659" {
  api_management_name = azurerm_api_management.res-1.name
  api_name            = "voycelink-sales-api"
  description         = ""
  display_name        = "ClientController_assignPhoneNumber"
  method              = "POST"
  operation_id        = "ClientController_assignPhoneNumber"
  resource_group_name = azurerm_resource_group.res-0.name
  url_template        = "/clients/{clientId}/phone"
  request {
    description = ""
    header {
      default_value = ""
      description   = ""
      name          = "x-tenant-id"
      required      = true
      schema_id     = "6a1d930db949c321249f10cd"
      type          = ""
      type_name     = "Clients-clientId-PhonePostRequest-1"
      values        = []
    }
    representation {
      content_type = "application/json"
      schema_id    = "6a1d930db949c321249f10cd"
      type_name    = "AssignPhoneNumberRequestDto"
      example {
        description = ""
        name        = "default"
        summary     = ""
        value = jsonencode({
          phoneNumber = "string"
        })
      }
    }
  }
  response {
    description = ""
    status_code = 201
  }
  template_parameter {
    default_value = ""
    description   = ""
    name          = "clientId"
    required      = true
    schema_id     = "6a1d930db949c321249f10cd"
    type          = "string"
    type_name     = "Clients-clientId-PhonePostRequest"
    values        = []
  }
  depends_on = [
    azurerm_api_management_api.res-658,
  ]
}

resource "azurerm_api_management_api_operation" "res-661" {
  api_management_name = azurerm_api_management.res-1.name
  api_name            = "voycelink-sales-api"
  description         = ""
  display_name        = "ClientController_createClient"
  method              = "POST"
  operation_id        = "ClientController_createClient"
  resource_group_name = azurerm_resource_group.res-0.name
  url_template        = "/clients"
  request {
    description = ""
    header {
      default_value = ""
      description   = ""
      name          = "x-tenant-id"
      required      = true
      schema_id     = "6a1d930db949c321249f10cd"
      type          = ""
      type_name     = "ClientsPostRequest"
      values        = []
    }
    representation {
      content_type = "application/json"
      schema_id    = "6a1d930db949c321249f10cd"
      type_name    = "CreateClientRequestDto"
      example {
        description = ""
        name        = "default"
        summary     = ""
        value = jsonencode({
          id = "string"
        })
      }
    }
  }
  response {
    description = ""
    status_code = 201
  }
  depends_on = [
    azurerm_api_management_api.res-658,
  ]
}

resource "azurerm_api_management_api_operation" "res-665" {
  api_management_name = azurerm_api_management.res-1.name
  api_name            = "voycelink-tenants-api"
  description         = ""
  display_name        = "TenantController_activateTenant"
  method              = "PUT"
  operation_id        = "TenantController_activateTenant"
  resource_group_name = azurerm_resource_group.res-0.name
  url_template        = "/tenants/{id}/activate"
  request {
    description = ""
    header {
      default_value = ""
      description   = ""
      name          = "x-tenant-id"
      required      = true
      schema_id     = "6a1d930bb949c321249f10c8"
      type          = ""
      type_name     = "Tenants-id-ActivatePutRequest-1"
      values        = []
    }
  }
  response {
    description = ""
    status_code = 200
  }
  template_parameter {
    default_value = ""
    description   = ""
    name          = "id"
    required      = true
    schema_id     = "6a1d930bb949c321249f10c8"
    type          = "string"
    type_name     = "Tenants-id-ActivatePutRequest"
    values        = []
  }
  depends_on = [
    azurerm_api_management_api.res-664,
  ]
}

resource "azurerm_api_management_api_operation" "res-667" {
  api_management_name = azurerm_api_management.res-1.name
  api_name            = "voycelink-tenants-api"
  description         = "Create customer"
  display_name        = "Create customer"
  method              = "POST"
  operation_id        = "TenantController_createCustomerConfiguration"
  resource_group_name = azurerm_resource_group.res-0.name
  url_template        = "/tenants/customer/configuration"
  request {
    description = ""
    header {
      default_value = ""
      description   = ""
      name          = "x-tenant-id"
      required      = true
      schema_id     = "6a1d930bb949c321249f10c8"
      type          = ""
      type_name     = "TenantsCustomerConfigurationPostRequest"
      values        = []
    }
    representation {
      content_type = "application/json"
      schema_id    = "6a1d930bb949c321249f10c8"
      type_name    = "CustomerConfiguration"
      example {
        description = ""
        name        = "default"
        summary     = ""
        value       = jsonencode({})
      }
    }
  }
  response {
    description = "Create customer"
    status_code = 201
  }
  depends_on = [
    azurerm_api_management_api.res-664,
  ]
}

resource "azurerm_api_management_api_operation" "res-669" {
  api_management_name = azurerm_api_management.res-1.name
  api_name            = "voycelink-tenants-api"
  description         = ""
  display_name        = "TenantController_createTenant"
  method              = "POST"
  operation_id        = "TenantController_createTenant"
  resource_group_name = azurerm_resource_group.res-0.name
  url_template        = "/tenants"
  request {
    description = ""
    header {
      default_value = ""
      description   = ""
      name          = "x-tenant-id"
      required      = true
      schema_id     = "6a1d930bb949c321249f10c8"
      type          = ""
      type_name     = "TenantsPostRequest"
      values        = []
    }
    representation {
      content_type = "application/json"
      schema_id    = "6a1d930bb949c321249f10c8"
      type_name    = "CreateTenantRequestDto"
      example {
        description = ""
        name        = "default"
        summary     = ""
        value = jsonencode({
          id   = ""
          name = "tenant-name"
        })
      }
    }
  }
  response {
    description = ""
    status_code = 201
  }
  depends_on = [
    azurerm_api_management_api.res-664,
  ]
}

resource "azurerm_api_management_api_operation" "res-671" {
  api_management_name = azurerm_api_management.res-1.name
  api_name            = "voycelink-tenants-api"
  description         = "List tenant configuration"
  display_name        = "List tenant configuration"
  method              = "GET"
  operation_id        = "TenantController_get"
  resource_group_name = azurerm_resource_group.res-0.name
  url_template        = "/tenants/configuration"
  request {
    description = ""
    header {
      default_value = ""
      description   = ""
      name          = "x-tenant-id"
      required      = true
      schema_id     = "6a1d930bb949c321249f10c8"
      type          = ""
      type_name     = "TenantsConfigurationGetRequest"
      values        = []
    }
  }
  response {
    description = "List tenant configuration"
    status_code = 200
    representation {
      content_type = "application/json"
      schema_id    = "6a1d930bb949c321249f10c8"
      type_name    = "ListTenantConfigurationResponseDto"
      example {
        description = ""
        name        = "default"
        summary     = ""
        value = jsonencode({
          data = {
            currency = "USD"
            id       = "cmayb0unc012yjH08zn4sf6g"
            payUnit  = "minute"
            tenantId = "develop"
          }
          message = "The request was successful"
          status  = 200
          success = true
        })
      }
    }
  }
  depends_on = [
    azurerm_api_management_api.res-664,
  ]
}

resource "azurerm_api_management_api_operation" "res-673" {
  api_management_name = azurerm_api_management.res-1.name
  api_name            = "voycelink-tenants-api"
  description         = "List tenant configuration"
  display_name        = "List tenant configuration"
  method              = "GET"
  operation_id        = "TenantController_listCustomers"
  resource_group_name = azurerm_resource_group.res-0.name
  url_template        = "/tenants/customer/configuration"
  request {
    description = ""
    header {
      default_value = ""
      description   = ""
      name          = "x-tenant-id"
      required      = true
      schema_id     = "6a1d930bb949c321249f10c8"
      type          = ""
      type_name     = "TenantsCustomerConfigurationGetRequest-2"
      values        = []
    }
    query_parameter {
      default_value = ""
      description   = "Current page number (for pagination)"
      name          = "skip"
      required      = false
      schema_id     = "6a1d930bb949c321249f10c8"
      type          = "number"
      type_name     = "TenantsCustomerConfigurationGetRequest"
      values        = []
    }
    query_parameter {
      default_value = ""
      description   = "Number of items per page (for pagination)"
      name          = "take"
      required      = false
      schema_id     = "6a1d930bb949c321249f10c8"
      type          = "number"
      type_name     = "TenantsCustomerConfigurationGetRequest-1"
      values        = []
    }
  }
  response {
    description = "List tenant configuration"
    status_code = 200
    representation {
      content_type = "application/json"
      schema_id    = "6a1d930bb949c321249f10c8"
      type_name    = "ListTenantConfigurationResponseDto"
      example {
        description = ""
        name        = "default"
        summary     = ""
        value = jsonencode({
          data = {
            currency = "USD"
            id       = "cmayb0unc012yjH08zn4sf6g"
            payUnit  = "minute"
            tenantId = "develop"
          }
          message = "The request was successful"
          status  = 200
          success = true
        })
      }
    }
  }
  depends_on = [
    azurerm_api_management_api.res-664,
  ]
}

resource "azurerm_api_management_api_operation" "res-675" {
  api_management_name = azurerm_api_management.res-1.name
  api_name            = "voycelink-tenants-api"
  description         = "Save tenant configuration"
  display_name        = "Save tenant configuration"
  method              = "POST"
  operation_id        = "TenantController_saveConfiguration"
  resource_group_name = azurerm_resource_group.res-0.name
  url_template        = "/tenants/configuration"
  request {
    description = ""
    header {
      default_value = ""
      description   = ""
      name          = "x-tenant-id"
      required      = true
      schema_id     = "6a1d930bb949c321249f10c8"
      type          = ""
      type_name     = "TenantsConfigurationPostRequest"
      values        = []
    }
    representation {
      content_type = "application/json"
      schema_id    = "6a1d930bb949c321249f10c8"
      type_name    = "CreateTenantConfigurationRequestDto"
      example {
        description = ""
        name        = "default"
        summary     = ""
        value = jsonencode({
          currency = "USD"
          payUnit  = {}
        })
      }
    }
  }
  response {
    description = "Save tenant configuration"
    status_code = 201
    representation {
      content_type = "application/json"
      schema_id    = "6a1d930bb949c321249f10c8"
      type_name    = "CreateTenantConfigurationResponseDto"
      example {
        description = ""
        name        = "default"
        summary     = ""
        value = jsonencode({
          data = {
            currency = "USD"
            id       = "cmayb0unc012yjH08zn4sf6g"
            payUnit  = "minute"
            tenantId = "develop"
          }
          message = "The request was successful"
          status  = 201
          success = true
        })
      }
    }
  }
  depends_on = [
    azurerm_api_management_api.res-664,
  ]
}

resource "azurerm_api_management_api_operation" "res-677" {
  api_management_name = azurerm_api_management.res-1.name
  api_name            = "voycelink-tenants-api"
  description         = "Update customer pay_unit"
  display_name        = "Update customer pay_unit"
  method              = "PUT"
  operation_id        = "TenantController_updatePayUnit"
  resource_group_name = azurerm_resource_group.res-0.name
  url_template        = "/tenants/customer/configuration/{customer_id}"
  request {
    description = ""
    header {
      default_value = ""
      description   = ""
      name          = "x-tenant-id"
      required      = true
      schema_id     = "6a1d930bb949c321249f10c8"
      type          = ""
      type_name     = "TenantsCustomerConfiguration-customer_id-PutRequest-1"
      values        = []
    }
    representation {
      content_type = "application/json"
      schema_id    = "6a1d930bb949c321249f10c8"
      type_name    = "UpdateConfigurationCustomerRequestDto"
      example {
        description = ""
        name        = "default"
        summary     = ""
        value = jsonencode({
          payUnit = {}
        })
      }
    }
  }
  response {
    description = "Update customer pay_unit"
    status_code = 200
  }
  template_parameter {
    default_value = ""
    description   = ""
    name          = "customer_id"
    required      = true
    schema_id     = "6a1d930bb949c321249f10c8"
    type          = "string"
    type_name     = "TenantsCustomerConfiguration-customer_id-PutRequest"
    values        = []
  }
  depends_on = [
    azurerm_api_management_api.res-664,
  ]
}

