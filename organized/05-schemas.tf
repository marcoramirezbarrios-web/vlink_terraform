/*
  Schemas / definiciones de componentes de APIM
*/

resource "azurerm_api_management_api_schema" "res-115" {
  api_management_name = azurerm_api_management.res-1.name
  api_name            = "voycelink-ats-api"
  components = jsonencode({
    schemas = {
      AddAssignmentsRequestDto = {
        properties = {
          candidates = {
            description = "List of candidate IDs"
            items = {
              type = "string"
            }
            type = "array"
          }
          recruiterId = {
            default     = ""
            description = "Recruiter Id"
            type        = "string"
          }
        }
        required = ["candidates"]
        type     = "object"
      }
      AssignReviewerToJobAssignmentRequestDto = {
        properties = {
          reviewerId = {
            description = "Reviewer ID"
            type        = "string"
          }
          stageName = {
            description = "Stage name"
            enum        = ["Technical Review", "Quality Review", "Training", "Send To HR"]
            type        = "string"
          }
        }
        required = ["stageName", "reviewerId"]
        type     = "object"
      }
      Assignments-id-EvaluatePatchRequest = {
        type          = "string"
        x-apim-inline = true
      }
      Assignments-id-EvaluatePatchRequest-1 = {
        example       = "develop"
        x-apim-inline = true
      }
      Assignments-id-GetRequest = {
        type          = "string"
        x-apim-inline = true
      }
      Assignments-id-GetRequest-1 = {
        example       = "develop"
        x-apim-inline = true
      }
      Assignments-id-TimelineGetRequest = {
        type          = "string"
        x-apim-inline = true
      }
      Assignments-id-TimelineGetRequest-1 = {
        example       = "develop"
        x-apim-inline = true
      }
      AssignmentsGetRequest = {
        type          = "string"
        x-apim-inline = true
      }
      AssignmentsGetRequest-1 = {
        type          = "string"
        x-apim-inline = true
      }
      AssignmentsGetRequest-2 = {
        type          = "string"
        x-apim-inline = true
      }
      AssignmentsGetRequest-3 = {
        type          = "string"
        x-apim-inline = true
      }
      AssignmentsGetRequest-4 = {
        type          = "string"
        x-apim-inline = true
      }
      AssignmentsGetRequest-5 = {
        type          = "string"
        x-apim-inline = true
      }
      AssignmentsGetRequest-6 = {
        example       = 0
        minimum       = 0
        type          = "number"
        x-apim-inline = true
      }
      AssignmentsGetRequest-7 = {
        example       = 10
        minimum       = 1
        type          = "number"
        x-apim-inline = true
      }
      AssignmentsGetRequest-8 = {
        example       = "develop"
        x-apim-inline = true
      }
      AssignmentsReviewerResponseDto = {
        properties = {
          candidateId = {
            description = "Candidate ID"
            type        = "string"
          }
          status = {
            description = "Status of the job assignment"
            enum        = ["in_progress", "passed", "failed"]
            type        = "string"
          }
        }
        required = ["status"]
        type     = "object"
      }
      AssignmentsValidateGetRequest = {
        type          = "string"
        x-apim-inline = true
      }
      AssignmentsValidateGetRequest-1 = {
        type          = "string"
        x-apim-inline = true
      }
      AssignmentsValidateGetRequest-2 = {
        example       = "develop"
        x-apim-inline = true
      }
      Ats-dashboardGetRequest = {
        example       = "2025-05-25"
        type          = "string"
        x-apim-inline = true
      }
      Ats-dashboardGetRequest-1 = {
        example       = "2025-05-25"
        type          = "string"
        x-apim-inline = true
      }
      Ats-dashboardGetRequest-2 = {
        example = ["InProgress", "Rejected"]
        items = {
          enum = ["InProgress", "Accepted", "Rejected"]
          type = "string"
        }
        type          = "array"
        x-apim-inline = true
      }
      Ats-dashboardGetRequest-3 = {
        example       = "Peru"
        type          = "string"
        x-apim-inline = true
      }
      Ats-dashboardGetRequest-4 = {
        example       = "cm9ul0nga0000f8d8xal09apb"
        type          = "string"
        x-apim-inline = true
      }
      Ats-dashboardGetRequest-5 = {
        example       = "develop"
        x-apim-inline = true
      }
      AtsConfigurationPostRequest = {
        type          = "string"
        x-apim-inline = true
      }
      CallType = {
        enum = ["opi", "vri"]
        type = "string"
      }
      CandidateCVResponseDto = {
        properties = {
          url = {
            description = "The signed URL for downloading the CV"
            type        = "string"
          }
        }
        required = ["url"]
        type     = "object"
      }
      CandidateChartDataResponse = {
        properties = {
          averageDays = {
            description = "Average duration in days for each status category per month"
            example = {
              accepted   = [14, 12, 10, 0, 1, 4]
              inProgress = [7, 6, 5, 1, 3, 6]
              rejected   = [3, 2, 1, 14, 12, 10]
            }
            type = "object"
          }
          candidateCounts = {
            description = "Total number of candidates per month"
            example     = ["14", "12", "10", "0", "1", "4"]
            items = {
              type = "string"
            }
            type = "array"
          }
          data = {
            allOf = [{
              "$ref" = "#/components/schemas/StatusCounts"
            }]
            description = "Breakdown of candidate counts by status for each month"
          }
          labels = {
            description = "Labels for the chart, months"
            example     = ["December", "January", "February", "March", "April", "May"]
            items = {
              type = "string"
            }
            type = "array"
          }
        }
        required = ["labels", "candidateCounts", "averageDays", "data"]
        type     = "object"
      }
      CandidateCreateResponseDto = {
        properties = {
          address = {
            example = "123 Main St, City"
            type    = "string"
          }
          appliedAt = {
            example = "2024-06-01T12:00:00Z"
            format  = "date-time"
            type    = "string"
          }
          avatarUrl = {
            example = "https://example.com/avatar.jpg"
            type    = "string"
          }
          completedName = {
            example = "John Doe"
            type    = "string"
          }
          country = {
            example = "USA"
            type    = "string"
          }
          createdAt = {
            example = "2024-06-01T12:00:00Z"
            format  = "date-time"
            type    = "string"
          }
          dateOfBirth = {
            example = "1990-01-01T12:00:00Z"
            format  = "date-time"
            type    = "string"
          }
          degree = {
            example = "Bachelor of Science"
            type    = "string"
          }
          deletedAt = {
            example = "2024-06-03T12:00:00Z"
            format  = "date-time"
            type    = "string"
          }
          email = {
            example = "john.doe@example.com"
            type    = "string"
          }
          gender = {
            example = "male"
            type    = "string"
          }
          hasOpeningAssignment = {
            example = true
            type    = "boolean"
          }
          id = {
            example = "cand1j8l2x0005yj2lnijlug1i"
            type    = "string"
          }
          languages = {
            items = {
              "$ref" = "#/components/schemas/LanguageDto"
            }
            type = "array"
          }
          lastName = {
            example = "Doe"
            type    = "string"
          }
          name = {
            example = "John"
            type    = "string"
          }
          phone = {
            example = "+1234567890"
            type    = "string"
          }
          resumeUrl = {
            example = "https://example.com/resume.pdf"
            type    = "string"
          }
          skills = {
            items = {
              "$ref" = "#/components/schemas/SkillDto"
            }
            type = "array"
          }
          updatedAt = {
            example = "2024-06-02T12:00:00Z"
            format  = "date-time"
            type    = "string"
          }
          yearsOfExperience = {
            example = 5
            type    = "number"
          }
        }
        required = ["id", "name", "lastName", "completedName", "email", "phone", "country", "gender", "address", "degree", "dateOfBirth", "yearsOfExperience", "avatarUrl", "resumeUrl", "appliedAt", "createdAt", "updatedAt", "deletedAt", "hasOpeningAssignment", "skills", "languages"]
        type     = "object"
      }
      CandidateDto = {
        properties = {
          address = {
            type = "string"
          }
          appliedAt = {
            type = "string"
          }
          assignments = {
            items = {
              type = "object"
            }
            type = "array"
          }
          avatarUrl = {
            type = "string"
          }
          country = {
            type = "string"
          }
          createdAt = {
            type = "string"
          }
          createdBy = {
            nullable = true
            type     = "object"
          }
          createdById = {
            type = "string"
          }
          dateOfBirth = {
            type = "string"
          }
          degree = {
            type = "string"
          }
          email = {
            type = "string"
          }
          gender = {
            type = "string"
          }
          id = {
            type = "string"
          }
          languages = {
            items = {
              type = "string"
            }
            type = "array"
          }
          lastName = {
            type = "string"
          }
          name = {
            type = "string"
          }
          phone = {
            nullable = true
            type     = "object"
          }
          resumeUrl = {
            nullable = true
            type     = "object"
          }
          skills = {
            items = {
              type = "string"
            }
            type = "array"
          }
          updatedAt = {
            type = "string"
          }
          yearsOfExperience = {
            type = "number"
          }
        }
        required = ["id", "name", "lastName", "email", "phone", "createdById", "avatarUrl", "resumeUrl", "appliedAt", "createdAt", "updatedAt", "country", "gender", "address", "dateOfBirth", "degree", "yearsOfExperience", "skills", "languages", "assignments", "createdBy"]
        type     = "object"
      }
      CandidateUpdateResponseDto = {
        properties = {
          address = {
            example = "123 Main St, City"
            type    = "string"
          }
          appliedAt = {
            example = "2024-06-01T12:00:00Z"
            format  = "date-time"
            type    = "string"
          }
          avatarUrl = {
            example = "https://example.com/avatar.jpg"
            type    = "string"
          }
          completedName = {
            example = "John Doe"
            type    = "string"
          }
          country = {
            example = "USA"
            type    = "string"
          }
          createdAt = {
            example = "2024-06-01T12:00:00Z"
            format  = "date-time"
            type    = "string"
          }
          dateOfBirth = {
            example = "1990-01-01T12:00:00Z"
            format  = "date-time"
            type    = "string"
          }
          degree = {
            example = "Bachelor of Science"
            type    = "string"
          }
          deletedAt = {
            example = "2024-06-03T12:00:00Z"
            format  = "date-time"
            type    = "string"
          }
          email = {
            example = "john.doe@example.com"
            type    = "string"
          }
          gender = {
            example = "male"
            type    = "string"
          }
          hasOpeningAssignment = {
            example = true
            type    = "boolean"
          }
          id = {
            example = "cand1j8l2x0005yj2lnijlug1i"
            type    = "string"
          }
          languages = {
            items = {
              "$ref" = "#/components/schemas/LanguageDto"
            }
            type = "array"
          }
          lastName = {
            example = "Doe"
            type    = "string"
          }
          name = {
            example = "John"
            type    = "string"
          }
          phone = {
            example = "+1234567890"
            type    = "string"
          }
          resumeUrl = {
            example = "https://example.com/resume.pdf"
            type    = "string"
          }
          skills = {
            items = {
              "$ref" = "#/components/schemas/SkillDto"
            }
            type = "array"
          }
          tenantId = {
            example = "tenant123"
            type    = "string"
          }
          updatedAt = {
            example = "2024-06-02T12:00:00Z"
            format  = "date-time"
            type    = "string"
          }
          yearsOfExperience = {
            example = 5
            type    = "number"
          }
        }
        required = ["id", "name", "lastName", "completedName", "email", "phone", "country", "gender", "address", "degree", "dateOfBirth", "yearsOfExperience", "avatarUrl", "resumeUrl", "appliedAt", "createdAt", "updatedAt", "deletedAt", "tenantId", "hasOpeningAssignment", "skills", "languages"]
        type     = "object"
      }
      Candidates-id-CvGetRequest = {
        type          = "string"
        x-apim-inline = true
      }
      Candidates-id-CvGetRequest-1 = {
        example       = "develop"
        x-apim-inline = true
      }
      Candidates-id-GetRequest = {
        type          = "string"
        x-apim-inline = true
      }
      Candidates-id-GetRequest-1 = {
        example       = "develop"
        x-apim-inline = true
      }
      Candidates-id-PutRequest = {
        type          = "string"
        x-apim-inline = true
      }
      Candidates-id-PutRequest-1 = {
        example       = "develop"
        x-apim-inline = true
      }
      CandidatesDelete200ApplicationJsonResponse = {
        properties = {
          deletedCount = {
            description = "Number of candidates deleted"
            example     = 2
            type        = "number"
          }
        }
        type          = "object"
        x-apim-inline = true
      }
      CandidatesDeleteRequest = {
        example       = "develop"
        x-apim-inline = true
      }
      CandidatesGetByIdResponseDto = {
        properties = {
          data = {
            items = {
              "$ref" = "#/components/schemas/CandidateDto"
            }
            type = "array"
          }
          message = {
            example = "The request was successful"
            type    = "string"
          }
          status = {
            example = 200
            type    = "number"
          }
          success = {
            example = true
            type    = "boolean"
          }
        }
        required = ["data", "message", "status", "success"]
        type     = "object"
      }
      CandidatesGetRequest = {
        default       = 10
        type          = "number"
        x-apim-inline = true
      }
      CandidatesGetRequest-1 = {
        default       = 0
        type          = "number"
        x-apim-inline = true
      }
      CandidatesGetRequest-2 = {
        type          = "string"
        x-apim-inline = true
      }
      CandidatesGetRequest-3 = {
        example       = "2023-10"
        type          = "string"
        x-apim-inline = true
      }
      CandidatesGetRequest-4 = {
        example = ["Acholi", "Achi"]
        items = {
          type = "string"
        }
        type          = "array"
        x-apim-inline = true
      }
      CandidatesGetRequest-5 = {
        example       = "develop"
        x-apim-inline = true
      }
      CandidatesGetResponseDto = {
        properties = {
          data = {
            items = {
              "$ref" = "#/components/schemas/CandidateDto"
            }
            type = "array"
          }
          message = {
            example = "The request was successful"
            type    = "string"
          }
          metadata = {
            "$ref" = "#/components/schemas/MetadataDto"
          }
          status = {
            example = 200
            type    = "number"
          }
          success = {
            example = true
            type    = "boolean"
          }
        }
        required = ["data", "metadata", "message", "status", "success"]
        type     = "object"
      }
      CandidatesLanguagesGet200ApplicationJsonResponse = {
        items = {
          type = "string"
        }
        type          = "array"
        x-apim-inline = true
      }
      CandidatesLanguagesGetRequest = {
        example       = "develop"
        x-apim-inline = true
      }
      CandidatesPostRequest = {
        example       = "develop"
        x-apim-inline = true
      }
      CreateCandidateRequestDto = {
        properties = {
          address = {
            description = "Candidate address"
            type        = "string"
          }
          appliedAt = {
            description = "Candidate applied at date"
            format      = "date-time"
            type        = "string"
          }
          avatar = {
            description = "Candidate avatar image"
            format      = "binary"
            type        = "string"
          }
          country = {
            description = "Candidate country"
            type        = "string"
          }
          dateOfBirth = {
            description = "Candidate date of birth"
            format      = "date-time"
            type        = "string"
          }
          degree = {
            description = "Candidate degree"
            type        = "string"
          }
          email = {
            description = "Candidate email address"
            type        = "string"
          }
          gender = {
            allOf = [{
              "$ref" = "#/components/schemas/Gender"
            }]
            description = "Gender of the candidate"
            example     = "Male"
          }
          languages = {
            description = "Candidate languages"
            items = {
              type = "string"
            }
            type = "array"
          }
          lastName = {
            description = "Candidate last name"
            type        = "string"
          }
          name = {
            description = "Candidate name"
            type        = "string"
          }
          phone = {
            description = "Candidate phone number"
            type        = "string"
          }
          resume = {
            description = "Candidate resume file"
            format      = "binary"
            type        = "string"
          }
          skills = {
            description = "Candidate skills"
            items = {
              type = "string"
            }
            type = "array"
          }
          yearsOfExperience = {
            description = "Candidate years of experience"
            type        = "number"
          }
        }
        required = ["name", "email"]
        type     = "object"
      }
      CreateJobOfferDto = {
        properties = {
          amount = {
            example = 15
            type    = "number"
          }
          callType = {
            example = "opi"
            type    = "string"
          }
          candidateId = {
            example = "cmafmiqgn0019gj3ot0aar8ds"
            type    = "string"
          }
          jobOpeningId = {
            example = "jobOpeningId"
            type    = "string"
          }
          languages = {
            example = [1, 2, 3]
            items = {
              type = "number"
            }
            type = "array"
          }
          rates = {
            items = {
              properties = {
                amount = {
                  example = 1
                  type    = "number"
                }
                rateId = {
                  example = "rate_cuid"
                  type    = "string"
                }
              }
              type = "object"
            }
            type = "array"
          }
          scheduleId = {
            example = "schedule-id"
            type    = "string"
          }
          schedule_id = {
            example = "schedule-id"
            type    = "string"
          }
        }
        required = ["jobOpeningId", "scheduleId", "candidateId"]
        type     = "object"
      }
      CreateJobOpeningRequestDto = {
        properties = {
          amount = {
            description = "Rate value default for the job opening. Required. Defaults to 0 if payUnit is \"minutes\"."
            example     = 5.24
            type        = "number"
          }
          callTypes = {
            description = "Call types for the job opening"
            items = {
              "$ref" = "#/components/schemas/CallType"
            }
            type = "array"
          }
          customerId = {
            description = "Customer ID"
            example     = null
            type        = "string"
          }
          description = {
            description = "Job description"
            example     = "Remote"
            type        = "string"
          }
          detailLocation = {
            description = "State or another country outside of United States"
            example     = "State"
            type        = "string"
          }
          languages = {
            description = "Languages required for the job"
            items = {
              type = "number"
            }
            type = "array"
          }
          location = {
            description = "Location"
            example     = "Egypt"
            type        = "string"
          }
          payUnit = {
            description = "Time unit for the job opening"
            enum        = ["hour", "minute"]
            example     = "minutes"
            type        = "string"
          }
          rates = {
            description = "Required if payUnit is \"minutes\". Will be cleared automatically if payUnit is \"hours\"."
            example = [{
              amount = 5.24
            }]
            items = {
              "$ref" = "#/components/schemas/JobOpeningRateDto"
            }
            type = "array"
          }
          recruiterId = {
            description = "ID opcional del reclutador asignado a la oferta"
            example     = "c4e05b2df094a8b9b0e2e1b5a9c7a23"
            type        = "string"
          }
          requirements = {
            description = "Job requirements"
            example     = "Bachelor's degree in Computer Science"
            type        = "string"
          }
          skillId = {
            description = "Skill ID"
            example     = null
            type        = "number"
          }
          stageOwners = {
            description = "Stage owners assigned per job opening"
            items = {
              "$ref" = "#/components/schemas/CreateJobOpeningStageOwnerDto"
            }
            type = "array"
          }
          title = {
            description = "Job title"
            example     = "Software Engineer"
            type        = "string"
          }
          typeWork = {
            allOf = [{
              "$ref" = "#/components/schemas/JobOpeningTypeWork"
            }]
            description = "Job type Work"
            example     = "Remote"
          }
          vacancies = {
            description = "Limit of vacancies for this job opening"
            example     = "1"
            type        = "string"
          }
        }
        required = ["title", "customerId", "typeWork", "amount", "stageOwners"]
        type     = "object"
      }
      CreateJobOpeningResponseDto = {
        properties = {
          data = {
            "$ref" = "#/components/schemas/JobOpeningResponseDto"
          }
          message = {
            example = "The request was successful"
            type    = "string"
          }
          status = {
            example = 200
            type    = "number"
          }
          success = {
            example = true
            type    = "boolean"
          }
        }
        required = ["data", "message", "status", "success"]
        type     = "object"
      }
      CreateJobOpeningStageOwnerDto = {
        properties = {
          departmentId = {
            example = "b456c789-d012-ef34-5678-90abcdef1234"
            type    = "string"
          }
          groupId = {
            example = "a123b456-c789-0d12-ef34-567890abcdef"
            type    = "string"
          }
          position = {
            example = 1
            type    = "number"
          }
          stageName = {
            example = "Applied"
            type    = "string"
          }
          type = {
            example = "internal"
            type    = "string"
          }
        }
        required = ["stageName", "type", "position"]
        type     = "object"
      }
      CreateReviewerGroupRequestDto = {
        properties = {
          description = {
            description = "Optional description of the reviewer group"
            type        = "string"
          }
          members = {
            description = "Array of employee IDs who are members of this group"
            example     = ["employee-id-1", "employee-id-2"]
            items = {
              type = "string"
            }
            type = "array"
          }
          name = {
            description = "Name of the reviewer group"
            example     = "Technical Panel"
            type        = "string"
          }
        }
        required = ["name", "members"]
        type     = "object"
      }
      CreateStageOwnerDto = {
        properties = {
          departmentId = {
            description = "Department ID if type is department"
            example     = "b456c789-d012-ef34-5678-90abcdef1234"
            type        = "string"
          }
          groupId = {
            description = "Group ID if type is group"
            example     = "a123b456-c789-0d12-ef34-567890abcdef"
            type        = "string"
          }
          stageName = {
            description = "Name of the stage"
            enum        = ["send_offer", "technical_review", "quality_review", "training"]
            example     = "send_offer"
            type        = "string"
          }
          status = {
            description = "Status of the stage owner"
            example     = true
            type        = "boolean"
          }
          type = {
            description = "Type of owner"
            enum        = ["group", "department"]
            example     = "group"
            type        = "string"
          }
        }
        required = ["stageName", "status"]
        type     = "object"
      }
      CreateTenantAtsRequestDto = {
        properties = {
          currency = {
            description = "The currency"
            example     = "USD"
            type        = "string"
          }
          payUnit = {
            allOf = [{
              "$ref" = "#/components/schemas/payUnitType"
            }]
            description = "The pay unit"
          }
        }
        required = ["payUnit", "currency"]
        type     = "object"
      }
      CreateTenantAtsResponseDto = {
        properties = {
          data = {
            "$ref" = "#/components/schemas/TenantAtsResponseDto"
          }
          message = {
            example = "The request was successful"
            type    = "string"
          }
          status = {
            example = 200
            type    = "number"
          }
          success = {
            example = true
            type    = "boolean"
          }
        }
        required = ["data", "message", "status", "success"]
        type     = "object"
      }
      CustomerDto = {
        properties = {
          id = {
            example = "cmasdr9me000108l4cwy0d2yt"
            type    = "string"
          }
          name = {
            example = "Claro"
            type    = "string"
          }
        }
        required = ["id", "name"]
        type     = "object"
      }
      DashboardDataResponse = {
        properties = {
          avgHor = {
            description = "Average Hour data for the dashboard"
            items = {
              type = "string"
            }
            type = "array"
          }
          funnel = {
            description = "Funnel data for the dashboard"
            items = {
              type = "string"
            }
            type = "array"
          }
          genders = {
            description = "Gender counts for the dashboard"
            items = {
              type = "string"
            }
            type = "array"
          }
          kpi = {
            allOf = [{
              "$ref" = "#/components/schemas/KpiDataResponse"
            }]
            description = "Key Performance Indicators (KPIs) for the dashboard"
          }
          map = {
            description = "Map data for the dashboard"
            items = {
              type = "string"
            }
            type = "array"
          }
          stats = {
            allOf = [{
              "$ref" = "#/components/schemas/CandidateChartDataResponse"
            }]
            description = "Candidate chart data for the dashboard"
          }
          topLanguages = {
            description = "Top languages data for the dashboard"
            items = {
              type = "string"
            }
            type = "array"
          }
        }
        required = ["kpi", "funnel", "avgHor", "map", "topLanguages", "stats", "genders"]
        type     = "object"
      }
      DeleteCandidatesRequestDto = {
        properties = {
          candidateIds = {
            description = "List of candidate IDs to delete"
            example     = ["candidate-id-1", "candidate-id-2"]
            items = {
              type = "string"
            }
            type = "array"
          }
        }
        required = ["candidateIds"]
        type     = "object"
      }
      EvaluateJobAssignmentsRequestDto = {
        properties = {
          status = {
            description = "Status of the job assignment"
            enum        = ["in_progress", "passed", "failed"]
            type        = "string"
          }
        }
        required = ["status"]
        type     = "object"
      }
      Gender = {
        enum = ["Male", "Female", "Non-binary", "Other"]
        type = "string"
      }
      GetJobAssignmentsResponseDto = {
        properties = {
          candidateId = {
            example = "cmafirxeu0003gjeku22b53r8"
            type    = "string"
          }
          country = {
            example = "Argentina"
            type    = "string"
          }
          createdAt = {
            example = "2025-05-08T17:57:26.224Z"
            type    = "string"
          }
          currentStage = {
            enum    = ["Applied", "Interview", "Send Offer", "Technical Review", "Quality Review", "Training", "Send To HR"]
            example = "Interview"
            type    = "string"
          }
          email = {
            example = "miguel.torres@example.com"
            type    = "string"
          }
          fullName = {
            example = "Miguel Torres"
            type    = "string"
          }
          id = {
            example = "cmafo6mog00066susplby7yad"
            type    = "string"
          }
          jobOpening = {
            "$ref" = "#/components/schemas/JobOpeningDto"
          }
          jobOpeningId = {
            example = "cmabbls3g00029lurb5jq0y7k"
            type    = "string"
          }
          languages = {
            example = ["Spanish"]
            items = {
              type = "string"
            }
            type = "array"
          }
          note = {
            example = null
            type    = "object"
          }
          phone = {
            example = "+54 11 5555 9012"
            type    = "string"
          }
          recruiterId = {
            example = null
            type    = "object"
          }
          result = {
            enum    = ["HIRED", "REJECTED", "WITHDRAWN", "UNKNOWN"]
            example = "UNKNOWN"
            type    = "string"
          }
          resultReason = {
            example = null
            type    = "object"
          }
          reviewerStatus = {
            enum    = ["pending", "in_progress", "passed", "failed"]
            example = "pending"
            type    = "string"
          }
          updatedAt = {
            example = "2025-05-08T17:57:26.224Z"
            type    = "string"
          }
          yearsOfExperience = {
            example = 5
            type    = "number"
          }
        }
        required = ["currentStage", "result", "reviewerStatus", "id", "jobOpeningId", "jobOpening", "candidateId", "resultReason", "fullName", "email", "phone", "note", "country", "recruiterId", "languages", "yearsOfExperience", "createdAt", "updatedAt"]
        type     = "object"
      }
      GetJobOpeningResponseDto = {
        properties = {
          data = {
            items = {
              "$ref" = "#/components/schemas/JobOpeningDto"
            }
            type = "array"
          }
          message = {
            example = "The request was successful"
            type    = "string"
          }
          metadata = {
            "$ref" = "#/components/schemas/MetadataDto"
          }
          status = {
            example = 200
            type    = "number"
          }
          success = {
            example = true
            type    = "boolean"
          }
        }
        required = ["data", "metadata", "message", "status", "success"]
        type     = "object"
      }
      Job-offerPostRequest = {
        example       = "develop"
        x-apim-inline = true
      }
      Job-openings-id-Candidates-candidateId-AcceptPostRequest = {
        type          = "string"
        x-apim-inline = true
      }
      Job-openings-id-Candidates-candidateId-AcceptPostRequest-1 = {
        type          = "string"
        x-apim-inline = true
      }
      Job-openings-id-Candidates-candidateId-AcceptPostRequest-2 = {
        example       = "develop"
        x-apim-inline = true
      }
      Job-openings-id-Candidates-candidateId-Assign-reviewerPostRequest = {
        type          = "string"
        x-apim-inline = true
      }
      Job-openings-id-Candidates-candidateId-Assign-reviewerPostRequest-1 = {
        type          = "string"
        x-apim-inline = true
      }
      Job-openings-id-Candidates-candidateId-Assign-reviewerPostRequest-2 = {
        example       = "develop"
        x-apim-inline = true
      }
      Job-openings-id-Candidates-candidateId-NotePatchRequest = {
        type          = "string"
        x-apim-inline = true
      }
      Job-openings-id-Candidates-candidateId-NotePatchRequest-1 = {
        type          = "string"
        x-apim-inline = true
      }
      Job-openings-id-Candidates-candidateId-NotePatchRequest-2 = {
        example       = "develop"
        x-apim-inline = true
      }
      Job-openings-id-Candidates-candidateId-Reassign-recruiterPostRequest = {
        type          = "string"
        x-apim-inline = true
      }
      Job-openings-id-Candidates-candidateId-Reassign-recruiterPostRequest-1 = {
        type          = "string"
        x-apim-inline = true
      }
      Job-openings-id-Candidates-candidateId-Reassign-recruiterPostRequest-2 = {
        example       = "develop"
        x-apim-inline = true
      }
      Job-openings-id-Candidates-candidateId-Reassign-reviewerPostRequest = {
        type          = "string"
        x-apim-inline = true
      }
      Job-openings-id-Candidates-candidateId-Reassign-reviewerPostRequest-1 = {
        type          = "string"
        x-apim-inline = true
      }
      Job-openings-id-Candidates-candidateId-Reassign-reviewerPostRequest-2 = {
        example       = "develop"
        x-apim-inline = true
      }
      Job-openings-id-Candidates-candidateId-RejectPostRequest = {
        type          = "string"
        x-apim-inline = true
      }
      Job-openings-id-Candidates-candidateId-RejectPostRequest-1 = {
        type          = "string"
        x-apim-inline = true
      }
      Job-openings-id-Candidates-candidateId-RejectPostRequest-2 = {
        example       = "develop"
        x-apim-inline = true
      }
      Job-openings-id-Candidates-candidateId-Send-offerPostRequest = {
        type          = "string"
        x-apim-inline = true
      }
      Job-openings-id-Candidates-candidateId-Send-offerPostRequest-1 = {
        type          = "string"
        x-apim-inline = true
      }
      Job-openings-id-Candidates-candidateId-Send-offerPostRequest-2 = {
        example       = "develop"
        x-apim-inline = true
      }
      Job-openings-id-Candidates-candidateId-StagePatchRequest = {
        type          = "string"
        x-apim-inline = true
      }
      Job-openings-id-Candidates-candidateId-StagePatchRequest-1 = {
        type          = "string"
        x-apim-inline = true
      }
      Job-openings-id-Candidates-candidateId-StagePatchRequest-2 = {
        example       = "develop"
        x-apim-inline = true
      }
      Job-openings-id-CandidatesGetRequest = {
        type          = "string"
        x-apim-inline = true
      }
      Job-openings-id-CandidatesGetRequest-1 = {
        default       = ""
        type          = "string"
        x-apim-inline = true
      }
      Job-openings-id-CandidatesGetRequest-2 = {
        type          = "string"
        x-apim-inline = true
      }
      Job-openings-id-CandidatesGetRequest-3 = {
        enum          = ["pending", "in_progress", "passed", "failed"]
        type          = "string"
        x-apim-inline = true
      }
      Job-openings-id-CandidatesGetRequest-4 = {
        example = ["Acholi", "Achi"]
        items = {
          type = "string"
        }
        type          = "array"
        x-apim-inline = true
      }
      Job-openings-id-CandidatesGetRequest-5 = {
        example       = "develop"
        x-apim-inline = true
      }
      Job-openings-id-CandidatesPostRequest = {
        type          = "string"
        x-apim-inline = true
      }
      Job-openings-id-CandidatesPostRequest-1 = {
        example       = "develop"
        x-apim-inline = true
      }
      Job-openings-id-DeleteRequest = {
        type          = "string"
        x-apim-inline = true
      }
      Job-openings-id-DeleteRequest-1 = {
        example       = "develop"
        x-apim-inline = true
      }
      Job-openings-id-NewJobOpening-newJobOpeningId-CandidatesPostRequest = {
        type          = "string"
        x-apim-inline = true
      }
      Job-openings-id-NewJobOpening-newJobOpeningId-CandidatesPostRequest-1 = {
        type          = "string"
        x-apim-inline = true
      }
      Job-openings-id-NewJobOpening-newJobOpeningId-CandidatesPostRequest-2 = {
        example       = "develop"
        x-apim-inline = true
      }
      Job-openings-id-PatchRequest = {
        type          = "string"
        x-apim-inline = true
      }
      Job-openings-id-PatchRequest-1 = {
        example       = "develop"
        x-apim-inline = true
      }
      Job-openings-id-PutRequest = {
        type          = "string"
        x-apim-inline = true
      }
      Job-openings-id-PutRequest-1 = {
        example       = "develop"
        x-apim-inline = true
      }
      Job-openings-id-RatesGetRequest = {
        type          = "string"
        x-apim-inline = true
      }
      Job-openings-id-RatesGetRequest-1 = {
        type          = "number"
        x-apim-inline = true
      }
      Job-openings-id-RatesGetRequest-2 = {
        type          = "number"
        x-apim-inline = true
      }
      Job-openings-id-RatesGetRequest-3 = {
        example       = "develop"
        x-apim-inline = true
      }
      Job-openings-jobOpeningId-Candidate-candidateId-PatchRequest = {
        type          = "string"
        x-apim-inline = true
      }
      Job-openings-jobOpeningId-Candidate-candidateId-PatchRequest-1 = {
        type          = "string"
        x-apim-inline = true
      }
      Job-openings-jobOpeningId-Candidate-candidateId-PatchRequest-2 = {
        example       = "develop"
        x-apim-inline = true
      }
      Job-openings-rates-jobOpeningId-GetRequest = {
        type          = "string"
        x-apim-inline = true
      }
      Job-openings-rates-jobOpeningId-GetRequest-1 = {
        type          = "number"
        x-apim-inline = true
      }
      Job-openings-rates-jobOpeningId-GetRequest-2 = {
        type          = "number"
        x-apim-inline = true
      }
      Job-openings-rates-jobOpeningId-GetRequest-3 = {
        example       = "develop"
        x-apim-inline = true
      }
      Job-openingsGetRequest = {
        default       = 10
        type          = "number"
        x-apim-inline = true
      }
      Job-openingsGetRequest-1 = {
        default       = 0
        type          = "number"
        x-apim-inline = true
      }
      Job-openingsGetRequest-2 = {
        default       = ""
        type          = "string"
        x-apim-inline = true
      }
      Job-openingsGetRequest-3 = {
        default       = ""
        type          = "string"
        x-apim-inline = true
      }
      Job-openingsGetRequest-4 = {
        type          = "string"
        x-apim-inline = true
      }
      Job-openingsGetRequest-5 = {
        type          = "string"
        x-apim-inline = true
      }
      Job-openingsGetRequest-6 = {
        type          = "string"
        x-apim-inline = true
      }
      Job-openingsGetRequest-7 = {
        type          = "string"
        x-apim-inline = true
      }
      Job-openingsGetRequest-8 = {
        type          = "string"
        x-apim-inline = true
      }
      Job-openingsGetRequest-9 = {
        example       = "develop"
        x-apim-inline = true
      }
      Job-openingsPostRequest = {
        example       = "develop"
        x-apim-inline = true
      }
      JobOpeningDto = {
        properties = {
          amount = {
            example  = "11.24"
            nullable = true
            type     = "object"
          }
          assignmentCount = {
            example = 0
            type    = "number"
          }
          created_at = {
            example = "2025-05-24T01:09:55.256Z"
            type    = "string"
          }
          customer = {
            "$ref" = "#/components/schemas/CustomerDto"
          }
          customerId = {
            example = "cmasdr9me000108l4cwy0d2yt"
            type    = "string"
          }
          description = {
            example = "Remote para qa"
            type    = "string"
          }
          detailLocation = {
            example = "State"
            type    = "string"
          }
          id = {
            example = "cmb1j8l2x0005yj2lnijlug1i"
            type    = "string"
          }
          languageIds = {
            items = {
              type = "string"
            }
            type = "array"
          }
          languages = {
            items = {
              "$ref" = "#/components/schemas/LanguageDto"
            }
            type = "array"
          }
          location = {
            example = "Egypt"
            type    = "string"
          }
          payUnit = {
            example = "hour"
            type    = "string"
          }
          rates = {
            items = {
              "$ref" = "#/components/schemas/RateDto"
            }
            type = "array"
          }
          requirements = {
            example = "Bachelor's degree in Computer Science"
            type    = "string"
          }
          stageOwners = {
            items = {
              "$ref" = "#/components/schemas/StageOwnerDto"
            }
            type = "array"
          }
          status = {
            example = "Open"
            type    = "string"
          }
          title = {
            example = "Vacante para QA"
            type    = "string"
          }
          typeWork = {
            example = "Remote"
            type    = "string"
          }
          updated_at = {
            example = "2025-05-27T18:52:25.156Z"
            type    = "string"
          }
          vacancies = {
            example = 1
            type    = "number"
          }
        }
        required = ["status", "typeWork", "languageIds", "languages", "stageOwners", "id", "title", "customerId", "location", "detailLocation", "description", "requirements", "created_at", "updated_at", "vacancies", "payUnit", "amount", "customer", "rates", "assignmentCount"]
        type     = "object"
      }
      JobOpeningRateDto = {
        properties = {
          amount = {
            example = "1.20"
            type    = "number"
          }
          channel = {
            description = "Call channel type: voice or video"
            enum        = ["voice", "video"]
            example     = "voice"
            type        = "string"
          }
          languageId = {
            example = "language-id-789"
            type    = "string"
          }
          specialityId = {
            example = "speciality-id-321"
            type    = "string"
          }
        }
        required = ["languageId", "specialityId", "channel", "amount"]
        type     = "object"
      }
      JobOpeningResponseDto = {
        properties = {
          amount = {
            example = 5.24
            type    = "number"
          }
          created_at = {
            example = "2025-05-23T06:02:38Z"
            format  = "date-time"
            type    = "string"
          }
          customer = {
            "$ref" = "#/components/schemas/CustomerDto"
          }
          customerId = {
            example = "cmasdr9me000108l4cwy0d2yt"
            type    = "string"
          }
          description = {
            example = "Remote"
            type    = "string"
          }
          id = {
            example = "cmb13z3gx0001w314ghjc7ke6"
            type    = "string"
          }
          languageIds = {
            items = {
              type = "string"
            }
            type = "array"
          }
          location = {
            example = "Egypt"
            type    = "string"
          }
          payUnit = {
            example = "hour"
            type    = "string"
          }
          requirements = {
            example = "Bachelor's degree in Computer Science"
            type    = "string"
          }
          status = {
            example = "On-hold"
            type    = "string"
          }
          title = {
            example = "Software Engineer-1"
            type    = "string"
          }
          updated_at = {
            example = "2025-05-23T11:57:37Z"
            format  = "date-time"
            type    = "string"
          }
          vacancies = {
            example = 1
            type    = "number"
          }
        }
        required = ["status", "languageIds", "id", "title", "customerId", "location", "description", "requirements", "created_at", "updated_at", "vacancies", "payUnit", "amount", "customer"]
        type     = "object"
      }
      JobOpeningStatus = {
        enum = ["Open", "Closed", "On-hold"]
        type = "string"
      }
      JobOpeningTypeWork = {
        enum = ["Remote", "On-site"]
        type = "string"
      }
      KpiDataResponse = {
        properties = {
          active_candidates = {
            description = "Active candidates"
            type        = "number"
          }
          candidates_in_pipeline = {
            description = "Candidates in pipeline"
            type        = "number"
          }
          closed_positions_percentage = {
            description = "Closed positions percentage"
            type        = "number"
          }
          new_candidates = {
            description = "New candidates"
            type        = "number"
          }
          open_positions_percentage = {
            description = "Open positions percentage"
            type        = "number"
          }
          total_assignments = {
            description = "Total assignments"
            type        = "number"
          }
        }
        required = ["total_assignments", "active_candidates", "new_candidates", "candidates_in_pipeline", "closed_positions_percentage", "open_positions_percentage"]
        type     = "object"
      }
      LanguageDto = {
        properties = {
          candidateId = {
            example = "cand1j8l2x0005yj2lnijlug1i"
            type    = "string"
          }
          languageId = {
            example = "lang1j8l2x0005yj2lnijlug1i"
            type    = "string"
          }
          tenantId = {
            example = "tenant123"
            type    = "string"
          }
        }
        required = ["languageId", "tenantId", "candidateId"]
        type     = "object"
      }
      MetadataDto = {
        properties = {
          limit = {
            example = 10
            type    = "number"
          }
          page = {
            example = 1
            type    = "number"
          }
          total = {
            example = 1
            type    = "number"
          }
        }
        required = ["page", "limit", "total"]
        type     = "object"
      }
      NotificationsTest-emailPostRequest = {
        example       = "develop"
        x-apim-inline = true
      }
      PipelineStage = {
        enum = ["Applied", "Interview", "Send Offer", "Technical Review", "Quality Review", "Training", "Send To HR"]
        type = "string"
      }
      RateDto = {
        properties = {
          amount = {
            example = 5.26
            type    = "number"
          }
          channel = {
            example = "video"
            type    = "string"
          }
          created_at = {
            example = "2025-05-23T23:23:51.184Z"
            type    = "string"
          }
          customer_id = {
            example = "cmasdr9me000108l4cwy0d2yt"
            type    = "string"
          }
          id = {
            example = "cmb1fgb130001w3agc1j8e1q4"
            type    = "string"
          }
          job_opening_id = {
            example = "cmb1fg4vi0000w3ag3nfv2mpt"
            type    = "string"
          }
          language_id = {
            example = "1"
            type    = "string"
          }
          speacility_id = {
            example = "1"
            type    = "string"
          }
          status = {
            example = true
            type    = "boolean"
          }
          tenant_id = {
            example  = "develop"
            nullable = true
            type     = "object"
          }
          updated_at = {
            example  = null
            nullable = true
            type     = "object"
          }
        }
        required = ["id", "customer_id", "job_opening_id", "language_id", "speacility_id", "channel", "tenant_id", "amount", "created_at", "updated_at", "status"]
        type     = "object"
      }
      ReassignRecruiterToJobAssignmentRequestDto = {
        properties = {
          recruiterId = {
            description = "Recruiter ID"
            type        = "string"
          }
          source = {
            default     = "candidateStageRecruiterModal"
            description = "Source of the reassignment"
            type        = "string"
          }
          stageName = {
            description = "Stage name"
            enum        = ["Technical Review", "Quality Review", "Training", "Send To HR"]
            type        = "string"
          }
        }
        required = ["stageName", "recruiterId"]
        type     = "object"
      }
      ReassignReviewerToJobAssignmentRequestDto = {
        properties = {
          reviewerId = {
            description = "Reviewer ID"
            type        = "string"
          }
          source = {
            default     = "candidateStageReviewerModal"
            description = "Source of the reassignment"
            type        = "string"
          }
          stageName = {
            description = "Stage name"
            enum        = ["Technical Review", "Quality Review", "Training", "Send To HR"]
            type        = "string"
          }
        }
        required = ["stageName", "reviewerId"]
        type     = "object"
      }
      ReassignedAssignmentRequestDto = {
        properties = {
          candidate = {
            description = "List of candidate IDs"
            items = {
              type = "string"
            }
            type = "array"
          }
          recruiterId = {
            default     = ""
            description = "Recruiter Id"
            type        = "string"
          }
        }
        required = ["candidate"]
        type     = "object"
      }
      RejectJobAssignmentRequestDto = {
        properties = {
          reason = {
            description = "Termination reason"
            type        = "string"
          }
        }
        required = ["reason"]
        type     = "object"
      }
      Reviewer-groups-groupId-MembersDeleteRequest = {
        type          = "string"
        x-apim-inline = true
      }
      Reviewer-groups-groupId-MembersDeleteRequest-1 = {
        type          = "string"
        x-apim-inline = true
      }
      Reviewer-groups-groupId-MembersDeleteRequest-2 = {
        example       = "develop"
        x-apim-inline = true
      }
      Reviewer-groups-groupId-MembersGetRequest = {
        type          = "string"
        x-apim-inline = true
      }
      Reviewer-groups-groupId-MembersGetRequest-1 = {
        example       = 10
        type          = "number"
        x-apim-inline = true
      }
      Reviewer-groups-groupId-MembersGetRequest-2 = {
        example       = 0
        type          = "number"
        x-apim-inline = true
      }
      Reviewer-groups-groupId-MembersGetRequest-3 = {
        example       = "develop"
        x-apim-inline = true
      }
      Reviewer-groups-groupId-MembersPostRequest = {
        type          = "string"
        x-apim-inline = true
      }
      Reviewer-groups-groupId-MembersPostRequest-1 = {
        example       = "develop"
        x-apim-inline = true
      }
      Reviewer-groups-groupId-MembersPostRequest-2 = {
        items = {
          type = "string"
        }
        type          = "array"
        x-apim-inline = true
      }
      Reviewer-groups-id-DeleteRequest = {
        type          = "string"
        x-apim-inline = true
      }
      Reviewer-groups-id-DeleteRequest-1 = {
        example       = "develop"
        x-apim-inline = true
      }
      Reviewer-groups-id-GetRequest = {
        type          = "string"
        x-apim-inline = true
      }
      Reviewer-groups-id-GetRequest-1 = {
        example       = "develop"
        x-apim-inline = true
      }
      Reviewer-groups-id-PutRequest = {
        type          = "string"
        x-apim-inline = true
      }
      Reviewer-groups-id-PutRequest-1 = {
        example       = "develop"
        x-apim-inline = true
      }
      Reviewer-groupsGet200ApplicationJsonResponse = {
        items = {
          "$ref" = "#/components/schemas/ReviewerGroupDto"
        }
        type          = "array"
        x-apim-inline = true
      }
      Reviewer-groupsGetRequest = {
        type          = "string"
        x-apim-inline = true
      }
      Reviewer-groupsGetRequest-1 = {
        example       = 1
        minimum       = 1
        type          = "number"
        x-apim-inline = true
      }
      Reviewer-groupsGetRequest-2 = {
        example       = 10
        minimum       = 1
        type          = "number"
        x-apim-inline = true
      }
      Reviewer-groupsGetRequest-3 = {
        example       = "develop"
        x-apim-inline = true
      }
      Reviewer-groupsPostRequest = {
        example       = "develop"
        x-apim-inline = true
      }
      ReviewerGroupDto = {
        properties = {
          createdAt = {
            example = "2025-05-21T10:00:00Z"
            format  = "date-time"
            type    = "string"
          }
          description = {
            example = "Group for technical interviewers"
            type    = "string"
          }
          id = {
            example = "group-id-123"
            type    = "string"
          }
          members = {
            items = {
              type = "array"
            }
            type = "array"
          }
          name = {
            example = "Technical Panel"
            type    = "string"
          }
          updatedAt = {
            example = "2025-05-21T10:05:00Z"
            format  = "date-time"
            type    = "string"
          }
        }
        required = ["id", "name", "members", "createdAt", "updatedAt"]
        type     = "object"
      }
      ReviewerGroupMemberResponseDto = {
        properties = {
          createdAt = {
            description = "Timestamp when the member was created"
            example     = "2025-05-27T10:07:44Z"
            format      = "date-time"
            type        = "string"
          }
          employeeId = {
            description = "ID of the employee who is a member of the reviewer group"
            example     = "cm9h4cnk700068aumsp80gprl"
            type        = "string"
          }
          groupId = {
            description = "ID of the reviewer group this member belongs to"
            example     = "cmb72ho2600001ob0xejg7oy1"
            type        = "string"
          }
          id = {
            description = "Unique identifier for the reviewer group member"
            example     = "cmb72hphx00021ob0zwf0rlr5"
            type        = "string"
          }
          tenantId = {
            description = "Tenant ID for multi-tenancy support"
            example     = "develop"
            type        = "string"
          }
          updatedAt = {
            description = "Timestamp when the member was last updated"
            example     = "2025-05-27T10:07:44Z"
            format      = "date-time"
            type        = "string"
          }
        }
        required = ["id", "groupId", "employeeId", "tenantId", "createdAt", "updatedAt"]
        type     = "object"
      }
      ReviewerGroupMembersResponseDto = {
        properties = {
          data = {
            description = "List of reviewer group members"
            items = {
              "$ref" = "#/components/schemas/ReviewerGroupMemberResponseDto"
            }
            type = "array"
          }
          message = {
            description = "Message indicating the success of the request"
            example     = "The request was successful"
            type        = "string"
          }
          metadata = {
            description = "Metadata about the response, such as pagination info"
            example = {
              limit = 5
              page  = 1
              total = 2
            }
            type = "object"
          }
          status = {
            description = "HTTP status code of the response"
            example     = 200
            type        = "number"
          }
          success = {
            description = "Indicates whether the request was successful"
            example     = true
            type        = "boolean"
          }
        }
        required = ["data", "metadata", "message", "status", "success"]
        type     = "object"
      }
      SettingsEmail-templates-id-GetRequest = {
        type          = "string"
        x-apim-inline = true
      }
      SettingsEmail-templates-id-GetRequest-1 = {
        example       = "develop"
        x-apim-inline = true
      }
      SettingsEmail-templates-id-PutRequest = {
        type          = "string"
        x-apim-inline = true
      }
      SettingsEmail-templates-id-PutRequest-1 = {
        example       = "develop"
        x-apim-inline = true
      }
      SettingsEmail-templatesGetRequest = {
        example       = "develop"
        x-apim-inline = true
      }
      SkillDto = {
        properties = {
          createdAt = {
            example = "2023-01-01T12:00:00Z"
            format  = "date-time"
            type    = "string"
          }
          id = {
            example = "sk1j8l2x0005yj2lnijlug1i"
            type    = "string"
          }
          name = {
            example = "JavaScript"
            type    = "string"
          }
          tenantId = {
            example = "tenant123"
            type    = "string"
          }
          updatedAt = {
            example = "2023-06-01T12:00:00Z"
            format  = "date-time"
            type    = "string"
          }
        }
        required = ["id", "name", "createdAt", "updatedAt", "tenantId"]
        type     = "object"
      }
      Stage-owner-jobOpeningId-GetRequest = {
        type          = "string"
        x-apim-inline = true
      }
      Stage-owner-jobOpeningId-GetRequest-1 = {
        example       = "develop"
        x-apim-inline = true
      }
      Stage-ownerGetRequest = {
        example       = "develop"
        x-apim-inline = true
      }
      Stage-ownerJob-opening-stage-owners-id-MembersGetRequest = {
        type          = "string"
        x-apim-inline = true
      }
      Stage-ownerJob-opening-stage-owners-id-MembersGetRequest-1 = {
        example       = "develop"
        x-apim-inline = true
      }
      Stage-ownerPatchRequest = {
        example       = "develop"
        x-apim-inline = true
      }
      Stage-ownerPatchRequest-1 = {
        items = {
          "$ref" = "#/components/schemas/UpdateStageOwnerDto"
        }
        type          = "array"
        x-apim-inline = true
      }
      Stage-ownerPostRequest = {
        example       = "develop"
        x-apim-inline = true
      }
      StageOwnerDto = {
        properties = {
          createdAt = {
            example = "2025-05-23T23:23:51.184Z"
            type    = "string"
          }
          departmentId = {
            example = "cmb1fg4vi0000w3ag3nfv2mpt"
            type    = "string"
          }
          groupId = {
            example = "cmb1fg4vi0000w3ag3nfv2mpt"
            type    = "string"
          }
          id = {
            example = "cmb1fgb130001w3agc1j8e1q4"
            type    = "string"
          }
          jobOpeningId = {
            example = "cmb1fg4vi0000w3ag3nfv2mpt"
            type    = "string"
          }
          position = {
            example = 1
            type    = "number"
          }
          stageName = {
            example = "QA"
            type    = "string"
          }
          status = {
            example = true
            type    = "boolean"
          }
          tenantId = {
            example = "develop"
            type    = "string"
          }
          type = {
            example = "department"
            type    = "string"
          }
          updatedAt = {
            example = "2025-05-23T23:23:51.184Z"
            type    = "object"
          }
        }
        required = ["id", "jobOpeningId", "stageName", "type", "position", "status", "departmentId", "groupId", "tenantId", "createdAt", "updatedAt"]
        type     = "object"
      }
      StatusCounts = {
        properties = {
          acceptedCounts = {
            description = "Accepted counts per month"
            example     = ["10", "5", "7", "4", "5", "1"]
            items = {
              type = "string"
            }
            type = "array"
          }
          inProgressCounts = {
            description = "In-progress counts per month"
            example     = ["5", "4", "6", "2", "3", "1"]
            items = {
              type = "string"
            }
            type = "array"
          }
          rejectedCounts = {
            description = "Rejected counts per month"
            example     = ["2", "3", "1", "10", "5", "7"]
            items = {
              type = "string"
            }
            type = "array"
          }
        }
        required = ["acceptedCounts", "rejectedCounts", "inProgressCounts"]
        type     = "object"
      }
      TenantAtsResponseDto = {
        properties = {
          currency = {
            example = "USD"
            type    = "string"
          }
          id = {
            example = "cmayb0unc012yjH08zn4sf6g"
            type    = "string"
          }
          payUnit = {
            example = "minute"
            type    = "string"
          }
          tenantId = {
            example = "develop"
            type    = "string"
          }
        }
        required = ["id", "tenantId", "payUnit", "currency"]
        type     = "object"
      }
      UpdateCandidateRequestDto = {
        properties = {
          address = {
            description = "Candidate address"
            type        = "string"
          }
          appliedAt = {
            description = "Candidate applied at date"
            format      = "date-time"
            type        = "string"
          }
          avatar = {
            description = "Candidate avatar image"
            format      = "binary"
            type        = "string"
          }
          country = {
            description = "Candidate country"
            type        = "string"
          }
          dateOfBirth = {
            description = "Candidate date of birth"
            format      = "date-time"
            type        = "string"
          }
          degree = {
            description = "Candidate degree"
            type        = "string"
          }
          email = {
            description = "Candidate email address"
            type        = "string"
          }
          gender = {
            allOf = [{
              "$ref" = "#/components/schemas/Gender"
            }]
            description = "Gender of the candidate"
            example     = "Male"
          }
          languages = {
            description = "Candidate languages"
            items = {
              type = "string"
            }
            type = "array"
          }
          lastName = {
            description = "Candidate last name"
            type        = "string"
          }
          name = {
            description = "Candidate name"
            type        = "string"
          }
          phone = {
            description = "Candidate phone number"
            type        = "string"
          }
          resume = {
            description = "Candidate resume file"
            format      = "binary"
            type        = "string"
          }
          skills = {
            description = "Candidate skills"
            items = {
              type = "string"
            }
            type = "array"
          }
          yearsOfExperience = {
            description = "Candidate years of experience"
            type        = "number"
          }
        }
        required = ["name", "email"]
        type     = "object"
      }
      UpdateJobAssignmentNoteRequestDto = {
        properties = {
          note = {
            description = "Note"
            type        = "string"
          }
        }
        required = ["note"]
        type     = "object"
      }
      UpdateJobAssignmentStageRequestDto = {
        properties = {
          stage = {
            allOf = [{
              "$ref" = "#/components/schemas/PipelineStage"
            }]
            description = "Pipeline stage"
            example     = "Applied"
          }
        }
        required = ["stage"]
        type     = "object"
      }
      UpdateJobOpeningRateDto = {
        properties = {
          amount = {
            description = "Rate value default for the job opening. Required. Defaults to 0 if payUnit is \"minutes\"."
            example     = 5.24
            type        = "number"
          }
          id = {
            example = "cuadahf14nau1"
            type    = "string"
          }
        }
        required = ["amount"]
        type     = "object"
      }
      UpdateJobOpeningRequestDto = {
        properties = {
          amount = {
            description = "Rate value default for the job opening. Required. Defaults to 0 if payUnit is \"minutes\"."
            example     = 5.24
            type        = "number"
          }
          callTypes = {
            description = "Call types for the job opening"
            items = {
              "$ref" = "#/components/schemas/CallType"
            }
            type = "array"
          }
          description = {
            description = "Job description"
            example     = "Remote"
            type        = "string"
          }
          payUnit = {
            description = "Time unit for the job opening"
            enum        = ["hour", "minute"]
            example     = "minutes"
            type        = "string"
          }
          rates = {
            description = "Required if payUnit is \"minutes\". Will be cleared automatically if payUnit is \"hours\"."
            example = [{
              amount = 5.24
            }]
            items = {
              "$ref" = "#/components/schemas/UpdateJobOpeningRateDto"
            }
            type = "array"
          }
          requirements = {
            description = "Job requirements"
            example     = "Bachelor's degree in Computer Science"
            type        = "string"
          }
          status = {
            allOf = [{
              "$ref" = "#/components/schemas/JobOpeningStatus"
            }]
            description = "Job status"
            example     = "Open"
          }
          vacancies = {
            description = "Limit of vacancies for this job opening"
            example     = "1"
            type        = "string"
          }
        }
        required = ["status"]
        type     = "object"
      }
      UpdateJobOpeningResponseDto = {
        properties = {
          data = {
            "$ref" = "#/components/schemas/JobOpeningResponseDto"
          }
          message = {
            example = "The request was successful"
            type    = "string"
          }
          status = {
            example = 200
            type    = "number"
          }
          success = {
            example = true
            type    = "boolean"
          }
        }
        required = ["data", "message", "status", "success"]
        type     = "object"
      }
      UpdateRecruiterDto = {
        properties = {
          recruiterId = {
            type = "string"
          }
        }
        required = ["recruiterId"]
        type     = "object"
      }
      UpdateReviewerGroupRequestDto = {
        properties = {
          name = {
            description = "Name of the reviewer group"
            example     = "Technical Panel"
            type        = "string"
          }
        }
        required = ["name"]
        type     = "object"
      }
      UpdateStageOwnerDto = {
        properties = {
          ownerId = {
            description = "ID Owner"
            type        = "string"
          }
          stageName = {
            description = "Stage Name"
            type        = "string"
          }
          type = {
            description = "Type like group or department"
            enum        = ["group", "department"]
            example     = "group"
            type        = "string"
          }
        }
        required = ["stageName", "ownerId", "type"]
        type     = "object"
      }
      UpdateStatusJobOpeningRequestDto = {
        properties = {
          status = {
            allOf = [{
              "$ref" = "#/components/schemas/JobOpeningStatus"
            }]
            description = "Job status"
            example     = "Open"
          }
        }
        required = ["status"]
        type     = "object"
      }
      UpdateStatusJobOpeningResponseDto = {
        properties = {
          data = {
            "$ref" = "#/components/schemas/UpdatedJobOpeningDto"
          }
          message = {
            example = "The request was successful"
            type    = "string"
          }
          status = {
            example = 200
            type    = "number"
          }
          success = {
            example = true
            type    = "boolean"
          }
        }
        required = ["data", "message", "status", "success"]
        type     = "object"
      }
      UpdatedJobOpeningDto = {
        properties = {
          amount = {
            example = 5.24
            type    = "number"
          }
          created_at = {
            example = "2025-05-23T06:02:38Z"
            format  = "date-time"
            type    = "string"
          }
          customerId = {
            example = "cmasdr9me000108l4cwy0d2yt"
            type    = "string"
          }
          description = {
            example = "Remote"
            type    = "string"
          }
          id = {
            example = "cmb13z3gx0001w314ghjc7ke6"
            type    = "string"
          }
          location = {
            example = "Egypt"
            type    = "string"
          }
          payUnit = {
            example = "hour"
            type    = "string"
          }
          requirements = {
            example = "Bachelor's degree in Computer Science"
            type    = "string"
          }
          status = {
            example = "On-hold"
            type    = "string"
          }
          title = {
            example = "Software Engineer-1"
            type    = "string"
          }
          updated_at = {
            example = "2025-05-23T11:57:37Z"
            format  = "date-time"
            type    = "string"
          }
          vacancies = {
            example = 1
            type    = "number"
          }
        }
        required = ["id", "title", "customerId", "location", "status", "description", "requirements", "vacancies", "payUnit", "amount", "created_at", "updated_at"]
        type     = "object"
      }
      payUnitType = {
        enum = ["hour", "minute", "biweekly", "monthly"]
        type = "string"
      }
    }
  })
  content_type        = "application/vnd.oai.openapi.components+json"
  resource_group_name = azurerm_resource_group.res-0.name
  schema_id           = "68e37bb8fb42680670972585"
  depends_on = [
    azurerm_api_management_api.res-12,
  ]
}

resource "azurerm_api_management_api_schema" "res-137" {
  api_management_name = azurerm_api_management.res-1.name
  api_name            = "voycelink-authentication-api"
  components = jsonencode({
    schemas = {
      AcceptDataConsentRequestDto = {
        properties = {
          version = {
            default     = "1.0.0"
            description = "Version"
            example     = "1.0.0"
            type        = "string"
          }
        }
        required = ["version"]
        type     = "object"
      }
      AcceptDataConsentRequestResponse = {
        properties = {
          message = {
            description = "Message of success"
            example     = "Data consent accepted successfully"
            type        = "string"
          }
        }
        required = ["message"]
        type     = "object"
      }
      AcceptTermsRequestDto = {
        properties = {
          version = {
            default     = "1.0.0"
            description = "Version of the term to accept"
            example     = "1.0.0"
            type        = "string"
          }
        }
        required = ["version"]
        type     = "object"
      }
      AcceptTermsRequestResponse = {
        properties = {
          message = {
            description = "Message of success"
            example     = "Terms accepted successfully"
            type        = "string"
          }
        }
        required = ["message"]
        type     = "object"
      }
      CreateUserDto = {
        properties = {
          email = {
            description = "Email address of the user. This will be used as the user principal name."
            example     = "jhon.doe@example.com"
            type        = "string"
          }
          firstName = {
            description = "First name of the user."
            example     = "Jhon"
            type        = "string"
          }
          lastName = {
            description = "Last name of the user."
            example     = "Doe"
            type        = "string"
          }
          roles = {
            description = "Roles of the user."
            example     = ["ADMINISTRATOR"]
            items = {
              enum = ["ADMINISTRATOR", "HR_MANAGER", "HR_COORDINATOR", "HR_EMPLOYEE", "OPERATIONS_MANAGER", "RECRUITER"]
              type = "string"
            }
            type = "array"
          }
          type = {
            description = "Type of the user."
            enum        = ["agent", "caller", "client", "staff"]
            example     = "staff"
            type        = "string"
          }
        }
        required = ["email", "firstName", "lastName", "roles", "type"]
        type     = "object"
      }
      Data-consentAcceptPostRequest = {
        example       = "develop"
        x-apim-inline = true
      }
      Data-consentGetRequest = {
        example       = "develop"
        x-apim-inline = true
      }
      GetCurrentTermReponseDto = {
        properties = {
          content = {
            description = "Content of the term"
            example     = "This is the content of the term"
            type        = "string"
          }
          created_at = {
            description = "Date of creation"
            example     = "2021-09-01T12:00:00Z"
            format      = "date-time"
            type        = "string"
          }
          version = {
            description = "Version of the term"
            example     = "1.0.0"
            type        = "string"
          }
        }
        required = ["version", "content", "created_at"]
        type     = "object"
      }
      TermAcceptPostRequest = {
        example       = "develop"
        x-apim-inline = true
      }
      TermGetRequest = {
        example       = "develop"
        x-apim-inline = true
      }
      UpdateUserDto = {
        properties = {
          firstName = {
            description = "First name of the user."
            example     = "Jhon"
            type        = "string"
          }
          lastName = {
            description = "Last name of the user."
            example     = "Doe"
            type        = "string"
          }
          roles = {
            description = "Roles of the user."
            example     = ["ADMINISTRATOR"]
            items = {
              enum = ["ADMINISTRATOR", "HR_MANAGER", "HR_COORDINATOR", "HR_EMPLOYEE", "OPERATIONS_MANAGER", "RECRUITER"]
              type = "string"
            }
            type = "array"
          }
          type = {
            description = "Type of the user."
            enum        = ["agent", "caller", "client", "staff"]
            example     = "staff"
            type        = "string"
          }
        }
        required = ["firstName", "lastName", "roles", "type"]
        type     = "object"
      }
      Users-id-DeleteRequest = {
        type          = "string"
        x-apim-inline = true
      }
      Users-id-DeleteRequest-1 = {
        example       = "develop"
        x-apim-inline = true
      }
      Users-id-DisablePostRequest = {
        type          = "string"
        x-apim-inline = true
      }
      Users-id-DisablePostRequest-1 = {
        example       = "develop"
        x-apim-inline = true
      }
      Users-id-GetRequest = {
        type          = "string"
        x-apim-inline = true
      }
      Users-id-GetRequest-1 = {
        example       = "develop"
        x-apim-inline = true
      }
      Users-id-PatchRequest = {
        type          = "string"
        x-apim-inline = true
      }
      Users-id-PatchRequest-1 = {
        example       = "develop"
        x-apim-inline = true
      }
      Users-id-Profile-picturePostRequest = {
        type          = "string"
        x-apim-inline = true
      }
      Users-id-Profile-picturePostRequest-1 = {
        example       = "develop"
        x-apim-inline = true
      }
      UsersPostRequest = {
        example       = "develop"
        x-apim-inline = true
      }
    }
  })
  content_type        = "application/vnd.oai.openapi.components+json"
  resource_group_name = azurerm_resource_group.res-0.name
  schema_id           = "6a1d9331b949c321249f10d8"
  depends_on = [
    azurerm_api_management_api.res-116,
  ]
}

resource "azurerm_api_management_api_schema" "res-275" {
  api_management_name = azurerm_api_management.res-1.name
  api_name            = "voycelink-call-center-api"
  components = jsonencode({
    schemas = {
      Acds-acdId-GetRequest = {
        type          = "string"
        x-apim-inline = true
      }
      Acds-acdId-GetRequest-1 = {
        example       = "develop"
        x-apim-inline = true
      }
      Acds-acdId-Questions-questionId-DeleteRequest = {
        type          = "string"
        x-apim-inline = true
      }
      Acds-acdId-Questions-questionId-DeleteRequest-1 = {
        type          = "string"
        x-apim-inline = true
      }
      Acds-acdId-Questions-questionId-DeleteRequest-2 = {
        example       = "develop"
        x-apim-inline = true
      }
      Acds-acdId-QuestionsGetRequest = {
        type          = "string"
        x-apim-inline = true
      }
      Acds-acdId-QuestionsGetRequest-1 = {
        example       = "develop"
        x-apim-inline = true
      }
      Acds-acdId-QuestionsPostRequest = {
        type          = "string"
        x-apim-inline = true
      }
      Acds-acdId-QuestionsPostRequest-1 = {
        example       = "develop"
        x-apim-inline = true
      }
      AcdsGetRequest = {
        items = {
          type = "string"
        }
        type          = "array"
        x-apim-inline = true
      }
      AcdsGetRequest-1 = {
        items = {
          type = "string"
        }
        type          = "array"
        x-apim-inline = true
      }
      AcdsGetRequest-2 = {
        type          = "string"
        x-apim-inline = true
      }
      AcdsGetRequest-3 = {
        example       = 0
        minimum       = 0
        type          = "number"
        x-apim-inline = true
      }
      AcdsGetRequest-4 = {
        example       = 10
        minimum       = 1
        type          = "number"
        x-apim-inline = true
      }
      AcdsGetRequest-5 = {
        example       = "develop"
        x-apim-inline = true
      }
      AcdsService-lines-id-DeleteRequest = {
        type          = "number"
        x-apim-inline = true
      }
      AcdsService-lines-id-DeleteRequest-1 = {
        example       = "develop"
        x-apim-inline = true
      }
      AcdsService-linesBulkPostRequest = {
        example       = "develop"
        x-apim-inline = true
      }
      AcdsService-linesPostRequest = {
        example       = "develop"
        x-apim-inline = true
      }
      AgentWorkloadResponseDto = {
        properties = {
          agentId = {
            description = "ID of the agent"
            example     = "123"
            type        = "string"
          }
          agentName = {
            description = "Name of the agent"
            example     = "John Doe"
            type        = "string"
          }
          audioCallCount = {
            description = "Number of audio calls"
            example     = 10
            type        = "number"
          }
          audioMinutes = {
            description = "Minutes spent on audio calls"
            example     = 120
            type        = "number"
          }
          callDate = {
            description = "Date of the workload"
            example     = "2025-07-01"
            type        = "string"
          }
          photoUrl = {
            description = "URL of the agent photo"
            example     = "https://example.com/photo.jpg"
            type        = "string"
          }
          status = {
            description = "Status of the agent"
            example     = "AVAILABLE"
            type        = "string"
          }
          totalMinutes = {
            description = "Total minutes spent on calls"
            example     = 180
            type        = "number"
          }
          videoCallCount = {
            description = "Number of video calls"
            example     = 5
            type        = "number"
          }
          videoMinutes = {
            description = "Minutes spent on video calls"
            example     = 60
            type        = "number"
          }
        }
        required = ["agentName", "photoUrl", "agentId", "status", "callDate", "audioCallCount", "audioMinutes", "videoCallCount", "videoMinutes", "totalMinutes"]
        type     = "object"
      }
      Agents-id-BusyPostRequest = {
        type          = "string"
        x-apim-inline = true
      }
      Agents-id-BusyPostRequest-1 = {
        example       = "develop"
        x-apim-inline = true
      }
      Agents-id-CallsGetRequest = {
        type          = "string"
        x-apim-inline = true
      }
      Agents-id-CallsGetRequest-1 = {
        example       = 0
        type          = "number"
        x-apim-inline = true
      }
      Agents-id-CallsGetRequest-2 = {
        example       = 10
        type          = "number"
        x-apim-inline = true
      }
      Agents-id-CallsGetRequest-3 = {
        example       = "2023-01-01"
        type          = "string"
        x-apim-inline = true
      }
      Agents-id-CallsGetRequest-4 = {
        example       = "develop"
        x-apim-inline = true
      }
      Agents-id-CallsResumeGetRequest = {
        type          = "string"
        x-apim-inline = true
      }
      Agents-id-CallsResumeGetRequest-1 = {
        example       = 0
        type          = "number"
        x-apim-inline = true
      }
      Agents-id-CallsResumeGetRequest-2 = {
        example       = 10
        type          = "number"
        x-apim-inline = true
      }
      Agents-id-CallsResumeGetRequest-3 = {
        example       = "2023-01-01"
        type          = "string"
        x-apim-inline = true
      }
      Agents-id-CallsResumeGetRequest-4 = {
        example       = "develop"
        x-apim-inline = true
      }
      Agents-id-DeleteRequest = {
        type          = "string"
        x-apim-inline = true
      }
      Agents-id-DeleteRequest-1 = {
        example       = "develop"
        x-apim-inline = true
      }
      Agents-id-DisablePostRequest = {
        type          = "string"
        x-apim-inline = true
      }
      Agents-id-DisablePostRequest-1 = {
        example       = "develop"
        x-apim-inline = true
      }
      Agents-id-DisconnectPostRequest = {
        type          = "string"
        x-apim-inline = true
      }
      Agents-id-DisconnectPostRequest-1 = {
        example       = "develop"
        x-apim-inline = true
      }
      Agents-id-EnablePostRequest = {
        type          = "string"
        x-apim-inline = true
      }
      Agents-id-EnablePostRequest-1 = {
        example       = "develop"
        x-apim-inline = true
      }
      Agents-id-PutRequest = {
        type          = "string"
        x-apim-inline = true
      }
      Agents-id-PutRequest-1 = {
        example       = "develop"
        x-apim-inline = true
      }
      Agents-id-RestorePostRequest = {
        type          = "string"
        x-apim-inline = true
      }
      Agents-id-RestorePostRequest-1 = {
        example       = "develop"
        x-apim-inline = true
      }
      Agents-id-StatsGetRequest = {
        type          = "string"
        x-apim-inline = true
      }
      Agents-id-StatsGetRequest-1 = {
        example       = "2023-01-01T12:00:00Z"
        format        = "date-time"
        type          = "string"
        x-apim-inline = true
      }
      Agents-id-StatsGetRequest-2 = {
        example       = "2023-01-31T11:59:59Z"
        format        = "date-time"
        type          = "string"
        x-apim-inline = true
      }
      Agents-id-StatsGetRequest-3 = {
        example       = "develop"
        x-apim-inline = true
      }
      AgentsBusyPostRequest = {
        example       = "develop"
        x-apim-inline = true
      }
      AgentsConnectPostRequest = {
        example       = "develop"
        x-apim-inline = true
      }
      AgentsDisconnectPostRequest = {
        example       = "develop"
        x-apim-inline = true
      }
      AgentsGetRequest = {
        items = {
          type = "string"
        }
        type          = "array"
        x-apim-inline = true
      }
      AgentsGetRequest-1 = {
        items = {
          type = "string"
        }
        type          = "array"
        x-apim-inline = true
      }
      AgentsGetRequest-2 = {
        items = {
          type = "string"
        }
        type          = "array"
        x-apim-inline = true
      }
      AgentsGetRequest-3 = {
        example       = ""
        type          = "string"
        x-apim-inline = true
      }
      AgentsGetRequest-4 = {
        items = {
          type = "string"
        }
        type          = "array"
        x-apim-inline = true
      }
      AgentsGetRequest-5 = {
        example       = "develop"
        x-apim-inline = true
      }
      AgentsGo-onlinePostRequest = {
        example       = "develop"
        x-apim-inline = true
      }
      AgentsMeGetRequest = {
        example       = "develop"
        x-apim-inline = true
      }
      AgentsPostRequest = {
        example       = "develop"
        x-apim-inline = true
      }
      AgentsRingingPostRequest = {
        example       = "develop"
        x-apim-inline = true
      }
      AgentsWorkloadsGetRequest = {
        example       = "2025-06-30T22:00:00Z"
        type          = "string"
        x-apim-inline = true
      }
      AgentsWorkloadsGetRequest-1 = {
        example       = "2025-07-03T21:59:59.999Z"
        type          = "string"
        x-apim-inline = true
      }
      AgentsWorkloadsGetRequest-2 = {
        example       = 100
        minimum       = 1
        type          = "number"
        x-apim-inline = true
      }
      AgentsWorkloadsGetRequest-3 = {
        example       = 0
        minimum       = 0
        type          = "number"
        x-apim-inline = true
      }
      AgentsWorkloadsGetRequest-4 = {
        example       = "1"
        type          = "string"
        x-apim-inline = true
      }
      AgentsWorkloadsGetRequest-5 = {
        example       = 2
        type          = "number"
        x-apim-inline = true
      }
      AgentsWorkloadsGetRequest-6 = {
        example       = 3
        type          = "number"
        x-apim-inline = true
      }
      AgentsWorkloadsGetRequest-7 = {
        example       = "develop"
        x-apim-inline = true
      }
      AnswerRequestDto = {
        properties = {
          data = {
            description = "Answer encrypted"
            type        = "string"
          }
        }
        required = ["data"]
        type     = "object"
      }
      BulkCreateQuestionsDto = {
        properties = {
          questions = {
            description = "Array of questions to create"
            example     = ["How are you?"]
            items = {
              type = "string"
            }
            type = "array"
          }
          specialityId = {
            description = "Speciality id"
            example     = 2
            type        = "number"
          }
        }
        required = ["specialityId", "questions"]
        type     = "object"
      }
      BulkCreateServiceLinesDto = {
        properties = {
          serviceLines = {
            description = "Array of service lines to create"
            items = {
              "$ref" = "#/components/schemas/CreateServiceLinesRequestDto"
            }
            type = "array"
          }
        }
        required = ["serviceLines"]
        type     = "object"
      }
      Call-logs-callId-DetailsGetRequest = {
        type          = "string"
        x-apim-inline = true
      }
      Call-logs-callId-DetailsGetRequest-1 = {
        example       = "develop"
        x-apim-inline = true
      }
      Call-logsGetRequest = {
        example       = "cm2a1ehrgn00099kp616e2cqzu"
        type          = "string"
        x-apim-inline = true
      }
      Call-logsGetRequest-1 = {
        example       = "cm2a1ehrgn00099kp616e2cqzu"
        type          = "string"
        x-apim-inline = true
      }
      Call-logsGetRequest-10 = {
        example       = "develop"
        x-apim-inline = true
      }
      Call-logsGetRequest-2 = {
        example       = "cm2a1ehrgn00099kp616e2cqzu"
        type          = "string"
        x-apim-inline = true
      }
      Call-logsGetRequest-3 = {
        example       = 1
        type          = "number"
        x-apim-inline = true
      }
      Call-logsGetRequest-4 = {
        enum          = ["initiated", "routing", "ringing", "in-progress", "completed", "canceled", "failed", "no-answer", "abandoned"]
        example       = "completed"
        type          = "string"
        x-apim-inline = true
      }
      Call-logsGetRequest-5 = {
        example       = 1
        type          = "number"
        x-apim-inline = true
      }
      Call-logsGetRequest-6 = {
        example       = 20
        maximum       = 100
        minimum       = 1
        type          = "number"
        x-apim-inline = true
      }
      Call-logsGetRequest-7 = {
        example       = 0
        minimum       = 0
        type          = "number"
        x-apim-inline = true
      }
      Call-logsGetRequest-8 = {
        example       = "2023-01-01T12:00:00Z"
        format        = "date-time"
        type          = "string"
        x-apim-inline = true
      }
      Call-logsGetRequest-9 = {
        example       = "2023-01-31T11:59:59Z"
        format        = "date-time"
        type          = "string"
        x-apim-inline = true
      }
      Callers-id-DeleteRequest = {
        type          = "string"
        x-apim-inline = true
      }
      Callers-id-DeleteRequest-1 = {
        example       = "develop"
        x-apim-inline = true
      }
      Callers-id-DisablePostRequest = {
        type          = "string"
        x-apim-inline = true
      }
      Callers-id-DisablePostRequest-1 = {
        example       = "develop"
        x-apim-inline = true
      }
      Callers-id-EnablePostRequest = {
        type          = "string"
        x-apim-inline = true
      }
      Callers-id-EnablePostRequest-1 = {
        example       = "develop"
        x-apim-inline = true
      }
      CallersGetRequest = {
        type          = "string"
        x-apim-inline = true
      }
      CallersGetRequest-1 = {
        x-apim-inline = true
      }
      CallersGetRequest-2 = {
        type          = "string"
        x-apim-inline = true
      }
      CallersGetRequest-3 = {
        type          = "number"
        x-apim-inline = true
      }
      CallersGetRequest-4 = {
        type          = "number"
        x-apim-inline = true
      }
      CallersGetRequest-5 = {
        example       = "develop"
        x-apim-inline = true
      }
      CallersHistoryGetRequest = {
        type          = "string"
        x-apim-inline = true
      }
      CallersHistoryGetRequest-1 = {
        type          = "string"
        x-apim-inline = true
      }
      CallersHistoryGetRequest-2 = {
        type          = "number"
        x-apim-inline = true
      }
      CallersHistoryGetRequest-3 = {
        type          = "number"
        x-apim-inline = true
      }
      CallersHistoryGetRequest-4 = {
        example       = "develop"
        x-apim-inline = true
      }
      CallersPostRequest = {
        example       = "develop"
        x-apim-inline = true
      }
      Calls-callId-IntakePostRequest = {
        type          = "string"
        x-apim-inline = true
      }
      Calls-callId-IntakePostRequest-1 = {
        example       = "develop"
        x-apim-inline = true
      }
      CallsVideoPostRequest = {
        example       = "develop"
        x-apim-inline = true
      }
      CreateAgentRequestDto = {
        properties = {
          customers = {
            description = "Clients"
            items = {
              type = "string"
            }
            type = "array"
          }
          email = {
            description = "Email of the agent"
            example     = "jhon.doe@example.com"
            type        = "string"
          }
          languages = {
            description = "Languages"
            items = {
              type = "string"
            }
            type = "array"
          }
          lastName = {
            description = "Last name of the agent"
            example     = "Doe"
            type        = "string"
          }
          name = {
            description = "First name of the agent"
            example     = "Jhon"
            type        = "string"
          }
          phone = {
            description = "Agent Phone"
            example     = "123456"
            type        = "string"
          }
          positionId = {
            description = "Position Id"
            example     = "123456"
            type        = "string"
          }
          specialities = {
            description = "Specialities"
            items = {
              type = "string"
            }
            type = "array"
          }
        }
        required = ["name", "lastName", "email", "positionId", "phone", "languages", "customers", "specialities"]
        type     = "object"
      }
      CreateCallRequestDto = {
        properties = {
          serviceLineId = {
            description = "Source Language ID"
            type        = "number"
          }
          specialityId = {
            description = "Speciality ID"
            type        = "number"
          }
          targetLanguageId = {
            description = "Target Language ID"
            type        = "number"
          }
        }
        type = "object"
      }
      CreateCallerRequestDto = {
        properties = {
          accountId = {
            description = "The account id of the caller"
            type        = "string"
          }
          email = {
            description = "The email of the caller"
            example     = "johndoe@example.com"
            type        = "string"
          }
          lastName = {
            description = "The last name of the caller"
            example     = "Doe"
            type        = "string"
          }
          name = {
            description = "The first name of the caller"
            example     = "John"
            type        = "string"
          }
        }
        required = ["name", "lastName", "email", "accountId"]
        type     = "object"
      }
      CreateInvitationRequestDto = {
        properties = {
          callId = {
            description = "The call ID to which the invitation belongs"
            type        = "string"
          }
          channel = {
            description = "The channel to send the invitation"
            enum        = ["phone"]
            example     = "phone"
            type        = "string"
          }
          recipient = {
            description = "The recipient of the invitation"
            example     = "+1234567890"
            type        = "string"
          }
        }
        required = ["channel", "recipient", "callId"]
        type     = "object"
      }
      CreateLanguageRequestDto = {
        properties = {
          isoCode = {
            description = "The ISO code of the language"
            example     = "en"
            type        = "string"
          }
          name = {
            description = "The name of the language"
            example     = "English"
            type        = "string"
          }
        }
        required = ["name", "isoCode"]
        type     = "object"
      }
      CreateServiceLinesRequestDto = {
        properties = {
          acdId = {
            description = "ACD id"
            type        = "string"
          }
          name = {
            description = "Service Line Name"
            type        = "string"
          }
        }
        required = ["name", "acdId"]
        type     = "object"
      }
      CreateSpecialityRequestDto = {
        properties = {
          description = {
            description = "The description of the speciality"
            example     = "Specializes in heart-related conditions"
            type        = "string"
          }
          name = {
            description = "The name of the speciality"
            example     = "Cardiology"
            type        = "string"
          }
        }
        required = ["name", "description"]
        type     = "object"
      }
      GetAccessTokenDto = {
        properties = {
          callId = {
            description = "Call ID for the call center"
            type        = "string"
          }
          channels = {
            description = "Channel types to be used"
            items = {
              enum = ["voice", "video"]
              type = "string"
            }
            type = "array"
          }
          roomSid = {
            description = "Room SID for video channel"
            type        = "string"
          }
          ttl = {
            description = "Time to live for the token in seconds"
            type        = "number"
          }
        }
        required = ["channels"]
        type     = "object"
      }
      GetAgentStatsResponseDto = {
        properties = {
          answered = {
            description = "Number of calls answered"
            example     = 10
            type        = "number"
          }
          missed = {
            description = "Number of calls missed"
            example     = 5
            type        = "number"
          }
        }
        required = ["answered", "missed"]
        type     = "object"
      }
      GetAgentsWorkloadsResponseDto = {
        properties = {
          data = {
            items = {
              "$ref" = "#/components/schemas/AgentWorkloadResponseDto"
            }
            type = "array"
          }
          message = {
            example = "The request was successful"
            type    = "string"
          }
          status = {
            example = 200
            type    = "number"
          }
          success = {
            example = true
            type    = "boolean"
          }
        }
        required = ["message", "status", "success", "data"]
        type     = "object"
      }
      Intake-intakeSessionId-AnswersPostRequest = {
        type          = "string"
        x-apim-inline = true
      }
      Intake-intakeSessionId-AnswersPostRequest-1 = {
        example       = "develop"
        x-apim-inline = true
      }
      Intake-intakeSessionId-Public-keyGetRequest = {
        type          = "string"
        x-apim-inline = true
      }
      Intake-intakeSessionId-Public-keyGetRequest-1 = {
        example       = "develop"
        x-apim-inline = true
      }
      Intake-intakeSessionId-QuestionsGetRequest = {
        type          = "string"
        x-apim-inline = true
      }
      Intake-intakeSessionId-QuestionsGetRequest-1 = {
        example       = "develop"
        x-apim-inline = true
      }
      IntakeQuestions-id-DeleteRequest = {
        type          = "string"
        x-apim-inline = true
      }
      IntakeQuestions-id-DeleteRequest-1 = {
        example       = "develop"
        x-apim-inline = true
      }
      IntakeQuestionsGetRequest = {
        example       = "develop"
        x-apim-inline = true
      }
      IntakeQuestionsPostRequest = {
        example       = "develop"
        x-apim-inline = true
      }
      IntakeSessionPostRequest = {
        example       = "develop"
        x-apim-inline = true
      }
      InvitationsPostRequest = {
        example       = "develop"
        x-apim-inline = true
      }
      Languages-id-DeleteRequest = {
        type          = "number"
        x-apim-inline = true
      }
      Languages-id-DeleteRequest-1 = {
        example       = "develop"
        x-apim-inline = true
      }
      Languages-id-PutRequest = {
        type          = "number"
        x-apim-inline = true
      }
      Languages-id-PutRequest-1 = {
        example       = "develop"
        x-apim-inline = true
      }
      LanguagesGetRequest = {
        example       = "develop"
        x-apim-inline = true
      }
      LanguagesPostRequest = {
        example       = "develop"
        x-apim-inline = true
      }
      MonitorGetRequest = {
        default       = 10
        type          = "number"
        x-apim-inline = true
      }
      MonitorGetRequest-1 = {
        default       = 0
        type          = "number"
        x-apim-inline = true
      }
      MonitorGetRequest-2 = {
        example       = "develop"
        x-apim-inline = true
      }
      PaginatedDto = {
        properties = {
          count = {
            type = "number"
          }
          data = {
            items = {
              type = "array"
            }
            type = "array"
          }
          skip = {
            type = "number"
          }
          take = {
            type = "number"
          }
        }
        required = ["data", "count", "take", "skip"]
        type     = "object"
      }
      Specialities-id-DeleteRequest = {
        type          = "number"
        x-apim-inline = true
      }
      Specialities-id-DeleteRequest-1 = {
        example       = "develop"
        x-apim-inline = true
      }
      Specialities-id-PutRequest = {
        type          = "number"
        x-apim-inline = true
      }
      Specialities-id-PutRequest-1 = {
        example       = "develop"
        x-apim-inline = true
      }
      SpecialitiesGetRequest = {
        example       = "develop"
        x-apim-inline = true
      }
      SpecialitiesPostRequest = {
        example       = "develop"
        x-apim-inline = true
      }
      TwilioHangupPostRequest = {
        example       = "develop"
        x-apim-inline = true
      }
      TwilioTask-routerEventsPostRequest = {
        example       = "develop"
        x-apim-inline = true
      }
      TwilioTokenPostRequest = {
        example       = "develop"
        x-apim-inline = true
      }
      TwilioVideoKickPostRequest = {
        example       = "develop"
        x-apim-inline = true
      }
      TwilioVideoStatus-callbackPostRequest = {
        example       = "develop"
        x-apim-inline = true
      }
      TwilioVoiceEventsPostRequest = {
        example       = "develop"
        x-apim-inline = true
      }
      TwilioVoicePostRequest = {
        example       = "develop"
        x-apim-inline = true
      }
      TwilioVoiceProcess-service-linePostRequest = {
        type          = "string"
        x-apim-inline = true
      }
      TwilioVoiceProcess-service-linePostRequest-1 = {
        example       = "develop"
        x-apim-inline = true
      }
      TwilioVoiceProcess-source-languagePostRequest = {
        type          = "string"
        x-apim-inline = true
      }
      TwilioVoiceProcess-source-languagePostRequest-1 = {
        example       = "develop"
        x-apim-inline = true
      }
      TwilioVoiceProcess-specialityPostRequest = {
        type          = "string"
        x-apim-inline = true
      }
      TwilioVoiceProcess-specialityPostRequest-1 = {
        example       = "develop"
        x-apim-inline = true
      }
      TwilioVoiceProcess-target-languagePostRequest = {
        type          = "string"
        x-apim-inline = true
      }
      TwilioVoiceProcess-target-languagePostRequest-1 = {
        example       = "develop"
        x-apim-inline = true
      }
      TwilioVoiceQueue-callPostRequest = {
        type          = "string"
        x-apim-inline = true
      }
      TwilioVoiceQueue-callPostRequest-1 = {
        example       = "develop"
        x-apim-inline = true
      }
      TwilioVoiceShadowing-sessionId-PostRequest = {
        type          = "string"
        x-apim-inline = true
      }
      TwilioVoiceShadowing-sessionId-PostRequest-1 = {
        example       = "develop"
        x-apim-inline = true
      }
      TwilioVoiceShadowingPostRequest = {
        example       = "develop"
        x-apim-inline = true
      }
      UpdateAgentRequestDto = {
        properties = {
          customers = {
            description = "Clients"
            items = {
              type = "string"
            }
            type = "array"
          }
          languages = {
            description = "Languages"
            items = {
              type = "string"
            }
            type = "array"
          }
          lastName = {
            description = "Last name of the agent"
            example     = "Doe"
            type        = "string"
          }
          name = {
            description = "First name of the agent"
            example     = "Jhon"
            type        = "string"
          }
          phone = {
            description = "Phone number of the agent"
            example     = "+1234567890"
            type        = "string"
          }
          specialities = {
            description = "Specialities"
            items = {
              type = "string"
            }
            type = "array"
          }
        }
        required = ["name", "lastName", "phone", "languages", "customers", "specialities"]
        type     = "object"
      }
    }
  })
  content_type        = "application/vnd.oai.openapi.components+json"
  resource_group_name = azurerm_resource_group.res-0.name
  schema_id           = "6a1d92e4b949c321249f10c2"
  depends_on = [
    azurerm_api_management_api.res-138,
  ]
}

resource "azurerm_api_management_api_schema" "res-347" {
  api_management_name = azurerm_api_management.res-1.name
  api_name            = "voycelink-crm-api"
  components = jsonencode({
    schemas = {
      AccountDto = {
        type = "object"
      }
      AccountResponseDto = {
        properties = {
          accountManager = {
            description = "The account manager's ID"
            example     = "emp3r6urhf0000hms8mi8o2eut"
            type        = "string"
          }
          active = {
            description = "Whether the account is active"
            example     = true
            type        = "boolean"
          }
          contacts = {
            allOf = [{
              "$ref" = "#/components/schemas/CreateContactDto"
            }]
            description = "The contact details associated with the account"
          }
          customerId = {
            description = "The ID of the customer this account belongs to"
            example     = "cus3r6urhf0000hms8mi8o2eut"
            type        = "string"
          }
          id = {
            description = "The unique identifier of the account"
            example     = "acc3r6urhf0000hms8mi8o2eut"
            type        = "string"
          }
          industries = {
            description = "The industries associated with the account"
            example     = ["ind3r6urhf0000hms8mi8o2eut"]
            items = {
              type = "string"
            }
            type = "array"
          }
          name = {
            description = "The name of the account"
            example     = "Acme Corporation"
            type        = "string"
          }
          specialty = {
            description = "The specialty of the account"
            example     = "Technology"
            type        = "string"
          }
        }
        required = ["id", "name", "specialty", "customerId", "active", "accountManager"]
        type     = "object"
      }
      Accounts-account_id-DeleteRequest = {
        type          = "string"
        x-apim-inline = true
      }
      Accounts-account_id-DeleteRequest-1 = {
        example       = "develop"
        x-apim-inline = true
      }
      Accounts-account_id-GetRequest = {
        type          = "string"
        x-apim-inline = true
      }
      Accounts-account_id-GetRequest-1 = {
        example       = "develop"
        x-apim-inline = true
      }
      Accounts-account_id-PatchRequest = {
        type          = "string"
        x-apim-inline = true
      }
      Accounts-account_id-PatchRequest-1 = {
        example       = "develop"
        x-apim-inline = true
      }
      AccountsGetRequest = {
        example       = "develop"
        x-apim-inline = true
      }
      ContactReponseDto = {
        properties = {
          email = {
            description = "The email of the contact"
            example     = "john.doe@example.com"
            type        = "string"
          }
          id = {
            description = "The ID of the contact"
            example     = "123e4567-e89b-12d3-a456-426614174000"
            type        = "string"
          }
          image = {
            description = "The image of the contact"
            example     = "https://example.com/image.png"
            type        = "string"
          }
          lastName = {
            description = "The last name of the contact"
            example     = "Doe"
            type        = "string"
          }
          name = {
            description = "The name of the contact"
            example     = "John"
            type        = "string"
          }
          phone = {
            description = "The phone number of the contact"
            example     = "+1234567890"
            type        = "string"
          }
          position = {
            description = "The position of the contact"
            example     = "Manager"
            type        = "string"
          }
          referenceContactId = {
            description = "The reference contact ID"
            example     = "123e4567-e89b-12d3-a456-426614174000"
            type        = "string"
          }
          userId = {
            description = "The user ID"
            example     = "123e4567-e89b-12d3-a456-426614174000"
            type        = "string"
          }
        }
        required = ["id", "name", "lastName", "referenceContactId", "userId", "position", "email", "phone", "image"]
        type     = "object"
      }
      Contacts-contact_id-DeleteRequest = {
        type          = "string"
        x-apim-inline = true
      }
      Contacts-contact_id-DeleteRequest-1 = {
        example       = "develop"
        x-apim-inline = true
      }
      Contacts-contact_id-PutRequest = {
        type          = "string"
        x-apim-inline = true
      }
      Contacts-contact_id-PutRequest-1 = {
        example       = "develop"
        x-apim-inline = true
      }
      ContactsAccount-account_id-PostRequest = {
        type          = "string"
        x-apim-inline = true
      }
      ContactsAccount-account_id-PostRequest-1 = {
        example       = "develop"
        x-apim-inline = true
      }
      CreateAccountDto = {
        properties = {
          accountManager = {
            description = "The account manager of the account"
            example     = "Mark Thompson"
            type        = "string"
          }
          contactDetails = {
            allOf = [{
              "$ref" = "#/components/schemas/CreateContactDto"
            }]
            description = "The contact details associated with the customer"
          }
          industries = {
            description = "The industries of the account"
            example     = ["cm9vkwms80001azuszi0pvs8f"]
            items = {
              type = "string"
            }
            type = "array"
          }
          name = {
            description = "The name of the account"
            example     = "John Doe"
            type        = "string"
          }
          speciality = {
            description = "The speciality of the account"
            example     = "Technology"
            type        = "string"
          }
        }
        required = ["name", "speciality", "accountManager", "industries", "contactDetails"]
        type     = "object"
      }
      CreateContactDto = {
        properties = {
          email = {
            description = "The email of the contact"
            example     = "john.doe@example.com"
            type        = "string"
          }
          image = {
            description = "The image associated with the contact"
            example     = "https://example.com/image.png"
            type        = "string"
          }
          lastName = {
            description = "The last name of the contact"
            example     = "Doe"
            type        = "string"
          }
          name = {
            description = "The name of the contact"
            example     = "John"
            type        = "string"
          }
          phone = {
            description = "The phone number of the contact"
            example     = "+1234567890"
            type        = "string"
          }
          position = {
            description = "The position of the contact in the company"
            example     = "Manager"
            type        = "string"
          }
          referenceContactId = {
            description = "Reference contact ID if the contact is related to another contact"
            type        = "string"
          }
          userId = {
            description = "The user ID who created the contact"
            type        = "string"
          }
        }
        required = ["name", "lastName", "email"]
        type     = "object"
      }
      CreateCustomerRequestDto = {
        properties = {
          address = {
            description = "The customer address"
            example     = "742 Evergreen Terrace"
            type        = "string"
          }
          contactDetails = {
            allOf = [{
              "$ref" = "#/components/schemas/CreateContactDto"
            }]
            description = "The contact details associated with the customer"
          }
          country = {
            description = "The customer country"
            example     = "USA"
            type        = "string"
          }
          imageFileId = {
            description = "The image file Id"
            example     = "dep3r6urhf0000hms8mi8o2eut"
            type        = "string"
          }
          imageUrl = {
            description = "The url image"
            example     = "https://url.com/image.png"
            type        = "string"
          }
          industries = {
            description = "Industries Ids"
            example     = ["cm9vkwms80001azuszi0pvs8f"]
            items = {
              type = "string"
            }
            type = "array"
          }
          name = {
            description = "The customer name"
            example     = "Jhon"
            type        = "string"
          }
          status = {
            description = "The status customer"
            example     = "Active"
            type        = "string"
          }
        }
        required = ["name", "country", "address", "imageUrl", "imageFileId", "status", "contactDetails", "industries"]
        type     = "object"
      }
      CreateIndustryRequestDto = {
        properties = {
          name = {
            description = "The customer name"
            example     = "Jhon"
            type        = "string"
          }
        }
        required = ["name"]
        type     = "object"
      }
      CreateNoteDto = {
        properties = {
          fileAttachment = {
            description = "Optional file attachment associated with the note"
            type        = "string"
          }
          text = {
            description = "The content of the note"
            type        = "string"
          }
          userId = {
            description = "The ID of the user creating the note"
            type        = "string"
          }
        }
        required = ["text", "userId", "fileAttachment"]
        type     = "object"
      }
      CreateRequestDto = {
        properties = {
          accountId = {
            example = "cma1ehrgn00099kp616e2cqzu"
            type    = "string"
          }
          description = {
            example = "The production server is not responding."
            type    = "string"
          }
          inProgress = {
            example = false
            type    = "boolean"
          }
          team = {
            example = "DevOps Team"
            type    = "string"
          }
          title = {
            example = "Fix server issue"
            type    = "string"
          }
          urgency = {
            enum    = ["CRITICAL", "HIGH", "NORMAL"]
            example = "HIGH"
            type    = "string"
          }
        }
        required = ["accountId", "title", "urgency", "team", "description"]
        type     = "object"
      }
      CustomerResponseDto = {
        properties = {
          accounts = {
            description = "The accounts associated with the customer"
            items = {
              "$ref" = "#/components/schemas/AccountResponseDto"
            }
            type = "array"
          }
          active = {
            description = "Whether the customer is active"
            example     = true
            type        = "boolean"
          }
          address = {
            description = "The address of the customer"
            example     = "742 Evergreen Terrace"
            type        = "string"
          }
          contact = {
            allOf = [{
              "$ref" = "#/components/schemas/ContactReponseDto"
            }]
            description = "The contact information of the customer"
          }
          country = {
            description = "The country of the customer"
            example     = "USA"
            type        = "string"
          }
          currency = {
            description = "Common values: USD, EUR, PEN, GBP."
            example     = "USD"
            items = {
              type = "string"
            }
            type = "array"
          }
          default = {
            example = "true"
            type    = "boolean"
          }
          id = {
            description = "The unique identifier of the customer"
            example     = "cus3r6urhf0000hms8mi8o2eut"
            type        = "string"
          }
          imageFileId = {
            description = "The file ID of the customer's image"
            example     = "img3r6urhf0000hms8mi8o2eut"
            type        = "string"
          }
          imageUrl = {
            description = "The URL of the customer's image"
            example     = "https://example.com/image.jpg"
            type        = "string"
          }
          industries = {
            description = "The industries associated with the customer"
            example     = ["ind3r6urhf0000hms8mi8o2eut"]
            items = {
              type = "string"
            }
            type = "array"
          }
          name = {
            description = "The name of the customer"
            example     = "John Doe"
            type        = "string"
          }
          payUnit = {
            description = "Can be \"hour\" or \"minute\"."
            example     = "hour"
            items = {
              type = "string"
            }
            type = "array"
          }
          status = {
            description = "The status of the customer"
            example     = "Active"
            type        = "string"
          }
        }
        required = ["id", "name", "country", "address", "active", "payUnit", "currency", "default"]
        type     = "object"
      }
      CustomerUpdateDto = {
        properties = {
          address = {
            description = "The customer address"
            example     = "742 Evergreen Terrace"
            type        = "string"
          }
          contactDetails = {
            allOf = [{
              "$ref" = "#/components/schemas/UpdateContactDto"
            }]
            description = "The contact details associated with the customer"
          }
          country = {
            description = "The customer country"
            example     = "USA"
            type        = "string"
          }
          idIndustry = {
            description = "The ID industry"
            example     = "dep3r6urhf0000hms8mi8o2eut"
            type        = "string"
          }
          imageFileId = {
            description = "The image file Id"
            example     = "dep3r6urhf0000hms8mi8o2eut"
            type        = "string"
          }
          imageUrl = {
            description = "The url image"
            example     = "https://url.com/image.png"
            type        = "string"
          }
          industries = {
            description = "Industries Ids"
            items = {
              type = "string"
            }
            type = "array"
          }
          name = {
            description = "The customer name"
            example     = "Jhon"
            type        = "string"
          }
          status = {
            description = "The status customer"
            example     = "Active"
            type        = "string"
          }
        }
        required = ["name", "country", "address", "idIndustry", "imageUrl", "imageFileId", "status", "contactDetails", "industries"]
        type     = "object"
      }
      Customers-customerId-AccountsGetRequest = {
        type          = "string"
        x-apim-inline = true
      }
      Customers-customerId-AccountsGetRequest-1 = {
        example       = 0
        minimum       = 0
        type          = "number"
        x-apim-inline = true
      }
      Customers-customerId-AccountsGetRequest-2 = {
        example       = 10
        minimum       = 1
        type          = "number"
        x-apim-inline = true
      }
      Customers-customerId-AccountsGetRequest-3 = {
        example       = "develop"
        x-apim-inline = true
      }
      Customers-customerId-DeleteRequest = {
        type          = "string"
        x-apim-inline = true
      }
      Customers-customerId-DeleteRequest-1 = {
        example       = "develop"
        x-apim-inline = true
      }
      Customers-customerId-GetRequest = {
        type          = "string"
        x-apim-inline = true
      }
      Customers-customerId-GetRequest-1 = {
        example       = "develop"
        x-apim-inline = true
      }
      Customers-customerId-PatchRequest = {
        type          = "string"
        x-apim-inline = true
      }
      Customers-customerId-PatchRequest-1 = {
        example       = "develop"
        x-apim-inline = true
      }
      Customers-customer_id-AccountsPostRequest = {
        type          = "string"
        x-apim-inline = true
      }
      Customers-customer_id-AccountsPostRequest-1 = {
        example       = "develop"
        x-apim-inline = true
      }
      CustomersGetRequest = {
        type          = "string"
        x-apim-inline = true
      }
      CustomersGetRequest-1 = {
        type          = "string"
        x-apim-inline = true
      }
      CustomersGetRequest-2 = {
        example       = 1
        minimum       = 1
        type          = "number"
        x-apim-inline = true
      }
      CustomersGetRequest-3 = {
        example       = 10
        minimum       = 1
        type          = "number"
        x-apim-inline = true
      }
      CustomersGetRequest-4 = {
        example       = "develop"
        x-apim-inline = true
      }
      CustomersPostRequest = {
        example       = "develop"
        x-apim-inline = true
      }
      DashboardAccounts-by-industryGetRequest = {
        example       = "develop"
        x-apim-inline = true
      }
      DashboardCustomers-by-industryGetRequest = {
        example       = "develop"
        x-apim-inline = true
      }
      DashboardDashboard-statsGetRequest = {
        example       = "2025-03-01"
        type          = "string"
        x-apim-inline = true
      }
      DashboardDashboard-statsGetRequest-1 = {
        example       = "2025-05-31"
        type          = "string"
        x-apim-inline = true
      }
      DashboardDashboard-statsGetRequest-2 = {
        example       = "develop"
        x-apim-inline = true
      }
      DashboardRequest-closed-percentageGetRequest = {
        example       = "2025-03-01"
        type          = "string"
        x-apim-inline = true
      }
      DashboardRequest-closed-percentageGetRequest-1 = {
        example       = "2025-05-31"
        type          = "string"
        x-apim-inline = true
      }
      DashboardRequest-closed-percentageGetRequest-2 = {
        example       = "develop"
        x-apim-inline = true
      }
      DashboardRequest-count-by-urgencyGetRequest = {
        example       = "2025-03-01"
        type          = "string"
        x-apim-inline = true
      }
      DashboardRequest-count-by-urgencyGetRequest-1 = {
        example       = "2025-05-31"
        type          = "string"
        x-apim-inline = true
      }
      DashboardRequest-count-by-urgencyGetRequest-2 = {
        example       = "develop"
        x-apim-inline = true
      }
      DashboardRequests-completed-vs-openGetRequest = {
        example       = "2025-03-01"
        type          = "string"
        x-apim-inline = true
      }
      DashboardRequests-completed-vs-openGetRequest-1 = {
        example       = "2025-05-31"
        type          = "string"
        x-apim-inline = true
      }
      DashboardRequests-completed-vs-openGetRequest-2 = {
        example       = "develop"
        x-apim-inline = true
      }
      DashboardTop-5-customers-by-active-accountsGetRequest = {
        example       = "develop"
        x-apim-inline = true
      }
      GetAccountsByCustomerResponseDto = {
        properties = {
          data = {
            description = "List of employees"
            items = {
              "$ref" = "#/components/schemas/AccountResponseDto"
            }
            type = "array"
          }
          message = {
            example = "The request was successful"
            type    = "string"
          }
          status = {
            example = 200
            type    = "number"
          }
          success = {
            example = true
            type    = "boolean"
          }
        }
        required = ["message", "status", "success", "data"]
        type     = "object"
      }
      GetCustomersResponseDto = {
        properties = {
          data = {
            description = "The list of customers"
            items = {
              "$ref" = "#/components/schemas/CustomerResponseDto"
            }
            type = "array"
          }
          message = {
            example = "The request was successful"
            type    = "string"
          }
          status = {
            example = 200
            type    = "number"
          }
          success = {
            example = true
            type    = "boolean"
          }
        }
        required = ["message", "status", "success", "data"]
        type     = "object"
      }
      IndustryGetRequest = {
        example       = "develop"
        x-apim-inline = true
      }
      IndustryPostRequest = {
        example       = "develop"
        x-apim-inline = true
      }
      NoteResponseDto = {
        properties = {
          createdAt = {
            description = "The date the note was created"
            format      = "date-time"
            type        = "string"
          }
          id = {
            description = "The ID of the note"
            type        = "string"
          }
          text = {
            description = "The content of the note"
            type        = "string"
          }
          updatedAt = {
            description = "The date the note was updated"
            format      = "date-time"
            type        = "string"
          }
          userId = {
            description = "The ID of the user creating the note"
            type        = "string"
          }
        }
        required = ["id", "text", "userId", "createdAt", "updatedAt"]
        type     = "object"
      }
      Notes-entity_type-entity_id-GetRequest = {
        enum          = ["CUSTOMER", "ACCOUNT", "REQUEST", "CANDIDATE"]
        type          = "string"
        x-apim-inline = true
      }
      Notes-entity_type-entity_id-GetRequest-1 = {
        type          = "string"
        x-apim-inline = true
      }
      Notes-entity_type-entity_id-GetRequest-2 = {
        example       = 1
        type          = "number"
        x-apim-inline = true
      }
      Notes-entity_type-entity_id-GetRequest-3 = {
        example       = 10
        type          = "number"
        x-apim-inline = true
      }
      Notes-entity_type-entity_id-GetRequest-4 = {
        example       = "develop"
        x-apim-inline = true
      }
      Notes-entity_type-entity_id-PostRequest = {
        enum          = ["CUSTOMER", "ACCOUNT", "REQUEST", "CANDIDATE"]
        type          = "string"
        x-apim-inline = true
      }
      Notes-entity_type-entity_id-PostRequest-1 = {
        type          = "string"
        x-apim-inline = true
      }
      Notes-entity_type-entity_id-PostRequest-2 = {
        example       = "develop"
        x-apim-inline = true
      }
      Notes-note_id-DeleteRequest = {
        type          = "string"
        x-apim-inline = true
      }
      Notes-note_id-DeleteRequest-1 = {
        example       = "develop"
        x-apim-inline = true
      }
      Notes-note_id-PutRequest = {
        type          = "string"
        x-apim-inline = true
      }
      Notes-note_id-PutRequest-1 = {
        example       = "develop"
        x-apim-inline = true
      }
      PaginatedDto = {
        type = "object"
      }
      PaginatedNoteResponseDto = {
        properties = {
          notes = {
            description = "The notes"
            items = {
              "$ref" = "#/components/schemas/NoteResponseDto"
            }
            type = "array"
          }
        }
        required = ["notes"]
        type     = "object"
      }
      PaginatedRequestResponseDto = {
        properties = {
          data = {
            description = "List of requests"
            items = {
              "$ref" = "#/components/schemas/RequestResponseDto"
            }
            type = "array"
          }
        }
        required = ["data"]
        type     = "object"
      }
      RequestResponseDto = {
        properties = {
          accountId = {
            description = "Id of the account"
            example     = "cs77aydghdas7sda"
            type        = "string"
          }
          accountName = {
            description = "Name of the account"
            example     = "Account 2"
            type        = "string"
          }
          companyName = {
            description = "Name of the company"
            example     = "test"
            type        = "string"
          }
          createdAt = {
            description = "Date of creation of the request"
            example     = "2021-01-01"
            type        = "string"
          }
          createdBy = {
            description = "Id of the user who created the request"
            example     = "cm9dxdhuo001rc3urzkiqdlxd"
            type        = "string"
          }
          createdByName = {
            description = "Name of the user who created the request"
            example     = "Luis Bastidas"
            type        = "string"
          }
          description = {
            description = "Description of the request"
            example     = "please change ss"
            type        = "string"
          }
          id = {
            description = "Id of the request"
            example     = "cm9vrxmvl000hazusrwyf6skq"
            type        = "string"
          }
          inProgress = {
            description = "If the request is in progress"
            example     = false
            type        = "boolean"
          }
          status = {
            description = "Status of the request"
            example     = "Pending"
            type        = "string"
          }
          team = {
            description = "Team of the request"
            example     = "Call Center / External"
            type        = "string"
          }
          title = {
            description = "Title of the request"
            example     = "change ss"
            type        = "string"
          }
          updatedAt = {
            description = "Date of update of the request"
            example     = "2021-01-01"
            type        = "string"
          }
          user = {
            allOf = [{
              "$ref" = "#/components/schemas/UserResponseDto"
            }]
            description = "User who created the request"
          }
        }
        required = ["status", "id", "accountId", "title", "inProgress", "team", "description", "createdBy", "companyName", "accountName", "createdByName", "createdAt", "updatedAt", "user"]
        type     = "object"
      }
      Requests-id-CompletePutRequest = {
        type          = "string"
        x-apim-inline = true
      }
      Requests-id-CompletePutRequest-1 = {
        example       = "develop"
        x-apim-inline = true
      }
      Requests-id-DeleteRequest = {
        type          = "string"
        x-apim-inline = true
      }
      Requests-id-DeleteRequest-1 = {
        example       = "develop"
        x-apim-inline = true
      }
      Requests-id-GetRequest = {
        type          = "string"
        x-apim-inline = true
      }
      Requests-id-GetRequest-1 = {
        example       = "develop"
        x-apim-inline = true
      }
      Requests-id-PutRequest = {
        type          = "string"
        x-apim-inline = true
      }
      Requests-id-PutRequest-1 = {
        example       = "develop"
        x-apim-inline = true
      }
      Requests-id-ReopenPutRequest = {
        type          = "string"
        x-apim-inline = true
      }
      Requests-id-ReopenPutRequest-1 = {
        example       = "develop"
        x-apim-inline = true
      }
      RequestsDashboardGetRequest = {
        example       = "develop"
        x-apim-inline = true
      }
      RequestsGetRequest = {
        example       = 10
        type          = "number"
        x-apim-inline = true
      }
      RequestsGetRequest-1 = {
        example       = 0
        type          = "number"
        x-apim-inline = true
      }
      RequestsGetRequest-2 = {
        enum          = ["NEW", "UPDATED", "CLOSED", "REOPEN"]
        example       = "REOPEN"
        type          = "string"
        x-apim-inline = true
      }
      RequestsGetRequest-3 = {
        type          = "string"
        x-apim-inline = true
      }
      RequestsGetRequest-4 = {
        type          = "string"
        x-apim-inline = true
      }
      RequestsGetRequest-5 = {
        type          = "string"
        x-apim-inline = true
      }
      RequestsGetRequest-6 = {
        type          = "boolean"
        x-apim-inline = true
      }
      RequestsGetRequest-7 = {
        example       = "develop"
        x-apim-inline = true
      }
      RequestsPostRequest = {
        example       = "develop"
        x-apim-inline = true
      }
      UpdateAccountDto = {
        properties = {
          accountManager = {
            description = "The account manager"
            example     = ""
            type        = "string"
          }
          industries = {
            description = "Industries"
            example     = ""
            items = {
              type = "string"
            }
            type = "array"
          }
          name = {
            description = "The account name"
            example     = ""
            type        = "string"
          }
          speciality = {
            description = "The speciality name"
            example     = ""
            type        = "string"
          }
        }
        required = ["name", "speciality", "accountManager", "industries"]
        type     = "object"
      }
      UpdateContactDto = {
        properties = {
          email = {
            description = "The email of the contact"
            example     = "john.doe@example.com"
            type        = "string"
          }
          image = {
            description = "The image of the contact"
            example     = "https://example.com/image.png"
            type        = "string"
          }
          name = {
            description = "The name of the contact"
            example     = "John"
            type        = "string"
          }
          phone = {
            description = "The phone number of the contact"
            example     = "+1234567890"
            type        = "string"
          }
          position = {
            description = "The position of the contact"
            example     = "Manager"
            type        = "string"
          }
          referenceContactId = {
            description = "The reference contact ID"
            example     = "123e4567-e89b-12d3-a456-426614174000"
            type        = "string"
          }
          userId = {
            description = "The user ID"
            example     = "123e4567-e89b-12d3-a456-426614174000"
            type        = "string"
          }
        }
        required = ["name", "referenceContactId", "userId", "position", "email", "phone", "image"]
        type     = "object"
      }
      UpdateNoteDto = {
        properties = {
          fileAttachment = {
            description = "Optional file attachment associated with the note"
            type        = "string"
          }
          text = {
            description = "The content of the note"
            type        = "string"
          }
        }
        required = ["text", "fileAttachment"]
        type     = "object"
      }
      UpdateRequestDto = {
        properties = {
          description = {
            example = "Config files need to be updated."
            type    = "string"
          }
          inProgress = {
            example = true
            type    = "boolean"
          }
          status = {
            enum    = ["NEW", "UPDATED", "CLOSED", "REOPEN"]
            example = "REOPEN"
            type    = "string"
          }
          team = {
            example = "Backend Team"
            type    = "string"
          }
          title = {
            example = "Update server config"
            type    = "string"
          }
          urgency = {
            enum    = ["CRITICAL", "HIGH", "NORMAL"]
            example = "NORMAL"
            type    = "string"
          }
        }
        type = "object"
      }
      UpdateRequestResponseDto = {
        type = "object"
      }
      UserResponseDto = {
        properties = {
          displayName = {
            example = "Luis Bastidas"
            type    = "string"
          }
          email = {
            example = "luis.bastidas@gmail.com"
            type    = "string"
          }
          id = {
            example = "cm9dxdhuo001rc3urzkiqdlxd"
            type    = "string"
          }
        }
        required = ["id", "displayName", "email"]
        type     = "object"
      }
    }
  })
  content_type        = "application/vnd.oai.openapi.components+json"
  resource_group_name = azurerm_resource_group.res-0.name
  schema_id           = "68e37b98fb4268067097257f"
  depends_on = [
    azurerm_api_management_api.res-276,
  ]
}

resource "azurerm_api_management_api_schema" "res-561" {
  api_management_name = azurerm_api_management.res-1.name
  api_name            = "voycelink-human-resources-api"
  components = jsonencode({
    schemas = {
      AcceptCleanDeskRequestDto = {
        properties = {
          version = {
            description = "Clean Desk version"
            example     = "1.0.0"
            type        = "string"
          }
        }
        required = ["version"]
        type     = "object"
      }
      AcceptCleanDeskResponseRequestDto = {
        properties = {
          success = {
            description = "Operation success status"
            example     = true
            type        = "boolean"
          }
          version = {
            description = "Clean Desk version accepted"
            example     = "1.0.0"
            type        = "string"
          }
        }
        required = ["success", "version"]
        type     = "object"
      }
      AcceptCodeOfConductRequestDto = {
        properties = {
          version = {
            description = "Code of Conduct version"
            example     = "1.0.0"
            type        = "string"
          }
        }
        required = ["version"]
        type     = "object"
      }
      AcceptCodeOfConductResponseRequestDto = {
        properties = {
          success = {
            description = "Operation success status"
            example     = true
            type        = "boolean"
          }
          version = {
            description = "Code of Conduct version accepted"
            example     = "1.0.0"
            type        = "string"
          }
        }
        required = ["success", "version"]
        type     = "object"
      }
      AcceptCompanyPolicyRequestDto = {
        properties = {
          version = {
            description = "Company Policy version"
            example     = "1.0.0"
            type        = "string"
          }
        }
        required = ["version"]
        type     = "object"
      }
      AcceptCompanyPolicyResponseRequestDto = {
        properties = {
          success = {
            description = "Operation success status"
            example     = true
            type        = "boolean"
          }
          version = {
            description = "Company Policy version accepted"
            example     = "1.0.0"
            type        = "string"
          }
        }
        required = ["success", "version"]
        type     = "object"
      }
      AcceptTermsRequestDto = {
        properties = {
          email = {
            description = "The employee email"
            example     = "jhon.doe@example.com"
            type        = "string"
          }
        }
        required = ["email"]
        type     = "object"
      }
      AssignPositionToEmployeesRequestDto = {
        properties = {
          employeeIds = {
            description = "List of employee IDs to assign the position to"
            example     = ["cm3w6yext0001bohk5c8r454f", "cm3w6yext0001bohk5c8r4550"]
            items = {
              type = "string"
            }
            type = "array"
          }
        }
        required = ["employeeIds"]
        type     = "object"
      }
      AssignPositionToEmployeesResponseDto = {
        properties = {
          data = {
            "$ref" = "#/components/schemas/PositionResponseDto"
          }
          message = {
            example = "The request was successful"
            type    = "string"
          }
          status = {
            example = 200
            type    = "number"
          }
          success = {
            example = true
            type    = "boolean"
          }
        }
        required = ["message", "status", "success", "data"]
        type     = "object"
      }
      AssingPositionEmployeeRequestDto = {
        properties = {
          positionId = {
            description = "Id of the position"
            example     = "cm3r6urhf0000hms8mi8o2eut"
            type        = "string"
          }
        }
        required = ["positionId"]
        type     = "object"
      }
      AssingPositionEmployeeResponseDto = {
        properties = {
          data = {
            "$ref" = "#/components/schemas/EmployeeResponseDto"
          }
          message = {
            example = "The request was successful"
            type    = "string"
          }
          status = {
            example = 200
            type    = "number"
          }
          success = {
            example = true
            type    = "boolean"
          }
        }
        required = ["message", "status", "success", "data"]
        type     = "object"
      }
      AttendanceGetRequest = {
        type          = "string"
        x-apim-inline = true
      }
      AttendanceGetRequest-1 = {
        default       = 10
        type          = "number"
        x-apim-inline = true
      }
      AttendanceGetRequest-2 = {
        default       = 0
        type          = "number"
        x-apim-inline = true
      }
      AttendanceGetRequest-3 = {
        type          = "boolean"
        x-apim-inline = true
      }
      AttendanceGetRequest-4 = {
        type          = "string"
        x-apim-inline = true
      }
      AttendanceGetRequest-5 = {
        format        = "date-time"
        type          = "string"
        x-apim-inline = true
      }
      AttendanceGetRequest-6 = {
        type          = "string"
        x-apim-inline = true
      }
      AttendanceGetRequest-7 = {
        example       = "develop"
        x-apim-inline = true
      }
      AttendanceMeGetRequest = {
        type          = "string"
        x-apim-inline = true
      }
      AttendanceMeGetRequest-1 = {
        default       = 10
        type          = "number"
        x-apim-inline = true
      }
      AttendanceMeGetRequest-2 = {
        default       = 0
        type          = "number"
        x-apim-inline = true
      }
      AttendanceMeGetRequest-3 = {
        type          = "boolean"
        x-apim-inline = true
      }
      AttendanceMeGetRequest-4 = {
        type          = "string"
        x-apim-inline = true
      }
      AttendanceMeGetRequest-5 = {
        format        = "date-time"
        type          = "string"
        x-apim-inline = true
      }
      AttendanceMeGetRequest-6 = {
        type          = "string"
        x-apim-inline = true
      }
      AttendanceMeGetRequest-7 = {
        example       = "develop"
        x-apim-inline = true
      }
      AttendanceReportExcelGetRequest = {
        type          = "string"
        x-apim-inline = true
      }
      AttendanceReportExcelGetRequest-1 = {
        default       = 10
        type          = "number"
        x-apim-inline = true
      }
      AttendanceReportExcelGetRequest-2 = {
        default       = 0
        type          = "number"
        x-apim-inline = true
      }
      AttendanceReportExcelGetRequest-3 = {
        type          = "boolean"
        x-apim-inline = true
      }
      AttendanceReportExcelGetRequest-4 = {
        type          = "string"
        x-apim-inline = true
      }
      AttendanceReportExcelGetRequest-5 = {
        format        = "date-time"
        type          = "string"
        x-apim-inline = true
      }
      AttendanceReportExcelGetRequest-6 = {
        type          = "string"
        x-apim-inline = true
      }
      AttendanceReportExcelGetRequest-7 = {
        example       = "develop"
        x-apim-inline = true
      }
      CaGetRequest = {
        example       = "1.0.0"
        type          = "string"
        x-apim-inline = true
      }
      CaGetRequest-1 = {
        example       = "develop"
        x-apim-inline = true
      }
      CaSignPostRequest = {
        example       = "develop"
        x-apim-inline = true
      }
      ChangeScheduleAssignmentDto = {
        properties = {
          newScheduleId = {
            description = "New Id Schedule"
            type        = "string"
          }
          reason = {
            description = "Reason for the change"
            type        = "string"
          }
        }
        required = ["newScheduleId"]
        type     = "object"
      }
      ChangeScheduleMassiveDto = {
        properties = {
          employeeIds = {
            description = "List of agent IDs to be reassigned to the new schedule"
            items = {
              type = "string"
            }
            type = "array"
          }
          newScheduleId = {
            description = "The ID of the new schedule"
            type        = "string"
          }
        }
        required = ["employeeIds", "newScheduleId"]
        type     = "object"
      }
      ChangesApprovedDto = {
        properties = {
          date = {
            description = "Date of change"
            example     = "2025-08-03T02:31:55Z"
            format      = "date-time"
            type        = "string"
          }
          email = {
            description = "Email of employee"
            example     = "luisbastidas.1993@gmail.com"
            type        = "string"
          }
          id = {
            description = "Payroll ID"
            example     = "cmcc6n9lr0004caus8h5o3x3l"
            type        = "string"
          }
          name = {
            description = "Name of employee"
            example     = "Luis Bastidas"
            type        = "string"
          }
          photoUrl = {
            description = "Photo URL of employee"
            example     = "https://voycelinkdev.azureedge.net/public/users/cmcc6n9lr0004caus8h5o3x3l/profile-picture-7e95ad7b-0d36-456a-95d2-6eea9ae25ca5/6e5046a2-72a0-4680-81bc-46ddb24338f2.jpg"
            type        = "string"
          }
        }
        required = ["id", "name", "email", "photoUrl", "date"]
        type     = "object"
      }
      Clean-deskAcceptPostRequest = {
        example       = "develop"
        x-apim-inline = true
      }
      Clean-deskGetRequest = {
        example       = "1.0.0"
        type          = "string"
        x-apim-inline = true
      }
      Clean-deskGetRequest-1 = {
        example       = "develop"
        x-apim-inline = true
      }
      Code-of-conductAcceptPostRequest = {
        example       = "develop"
        x-apim-inline = true
      }
      Code-of-conductGetRequest = {
        example       = "1.0.0"
        type          = "string"
        x-apim-inline = true
      }
      Code-of-conductGetRequest-1 = {
        example       = "develop"
        x-apim-inline = true
      }
      Company-policyAcceptPostRequest = {
        example       = "develop"
        x-apim-inline = true
      }
      Company-policyGetRequest = {
        example       = "1.0.0"
        type          = "string"
        x-apim-inline = true
      }
      Company-policyGetRequest-1 = {
        example       = "develop"
        x-apim-inline = true
      }
      Contracts-contractId-GetRequest = {
        type          = "string"
        x-apim-inline = true
      }
      Contracts-contractId-GetRequest-1 = {
        example       = "develop"
        x-apim-inline = true
      }
      Contracts-contractId-SignPostRequest = {
        type          = "string"
        x-apim-inline = true
      }
      Contracts-contractId-SignPostRequest-1 = {
        example       = "develop"
        x-apim-inline = true
      }
      CreateAssignmentDto = {
        properties = {
          employeeIds = {
            description = "The ID of the employee assigned to the schedule"
            type        = "string"
          }
        }
        required = ["employeeIds"]
        type     = "object"
      }
      CreateDepartmentRequestDto = {
        properties = {
          description = {
            description = "The department description"
            example     = "Handles all engineering-related tasks."
            type        = "string"
          }
          headId = {
            description = "The ID of the employee to be assigned as department head"
            example     = "emp3r6urhf0000hms8mi8o2eut"
            type        = "string"
          }
          name = {
            description = "The department name"
            example     = "Engineering"
            type        = "string"
          }
        }
        required = ["name", "description"]
        type     = "object"
      }
      CreateDepartmentResponseDto = {
        properties = {
          data = {
            "$ref" = "#/components/schemas/DepartmentResponseDto"
          }
          message = {
            example = "The request was successful"
            type    = "string"
          }
          status = {
            example = 200
            type    = "number"
          }
          success = {
            example = true
            type    = "boolean"
          }
        }
        required = ["message", "status", "success", "data"]
        type     = "object"
      }
      CreateEmployeeRequestDto = {
        properties = {
          email = {
            description = "The employee email"
            example     = "jhon.doe@example.com"
            type        = "string"
          }
          lastName = {
            description = "The employee last name"
            example     = "Doe"
            type        = "string"
          }
          name = {
            description = "The employee name"
            example     = "John"
            type        = "string"
          }
          phone = {
            description = "The employee phone"
            example     = "+51 970 123 456"
            type        = "string"
          }
          positionId = {
            description = "The employee role id"
            example     = "cm867zu410005nhv705nzixcg"
            type        = "string"
          }
        }
        required = ["name", "lastName", "email", "positionId", "phone"]
        type     = "object"
      }
      CreateEmployeeResponseDto = {
        properties = {
          data = {
            "$ref" = "#/components/schemas/EmployeeResponseDto"
          }
          message = {
            example = "The request was successful"
            type    = "string"
          }
          status = {
            example = 200
            type    = "number"
          }
          success = {
            example = true
            type    = "boolean"
          }
        }
        required = ["message", "status", "success", "data"]
        type     = "object"
      }
      CreateFileResponseDto = {
        properties = {
          data = {
            "$ref" = "#/components/schemas/FileResponseDto"
          }
          message = {
            example = "The request was successful"
            type    = "string"
          }
          status = {
            example = 200
            type    = "number"
          }
          success = {
            example = true
            type    = "boolean"
          }
        }
        required = ["message", "status", "success", "data"]
        type     = "object"
      }
      CreateLeaveRequestRequestDto = {
        properties = {
          comments = {
            description = "Optional comments for the leave request"
            example     = "Need urgent leave for personal reasons."
            type        = "string"
          }
          dateEnd = {
            description = "The end date of the leave"
            example     = "2024-12-10"
            type        = "string"
          }
          dateStart = {
            description = "The start date of the leave"
            example     = "2024-12-01"
            type        = "string"
          }
          employeeId = {
            description = "The employee ID requesting the leave"
            example     = "cm489fa4p0000bf0r3e4i3byq"
            type        = "string"
          }
          reason = {
            description = "The reason for the leave request"
            example     = "Family emergency"
            type        = "string"
          }
        }
        required = ["employeeId", "dateStart", "dateEnd", "reason", "comments"]
        type     = "object"
      }
      CreateLeaveRequestResponseDto = {
        properties = {
          data = {
            "$ref" = "#/components/schemas/LeaveRequestResponseDto"
          }
          message = {
            example = "The request was successful"
            type    = "string"
          }
          status = {
            example = 200
            type    = "number"
          }
          success = {
            example = true
            type    = "boolean"
          }
        }
        required = ["message", "status", "success", "data"]
        type     = "object"
      }
      CreatePayrollMethodRequestDto = {
        properties = {
          accountNumber = {
            description = ""
            example     = ""
            type        = "string"
          }
          bankName = {
            description = ""
            example     = ""
            type        = "string"
          }
          country = {
            description = ""
            example     = ""
            type        = "string"
          }
          currency = {
            description = ""
            example     = ""
            type        = "string"
          }
          employeeId = {
            description = ""
            example     = ""
            type        = "string"
          }
          identifier = {
            description = ""
            example     = ""
            type        = "string"
          }
          owner = {
            description = "Nombre del titular de la cuenta"
            example     = "John Doe"
            type        = "string"
          }
          paymentDate = {
            description = ""
            example     = ""
            type        = "string"
          }
          routingNumber = {
            description = ""
            example     = ""
            type        = "string"
          }
          serviceName = {
            description = ""
            example     = ""
            type        = "string"
          }
          swiftCode = {
            description = ""
            example     = ""
            type        = "string"
          }
          type = {
            description = ""
            example     = ""
            type        = "string"
          }
        }
        required = ["type", "owner", "bankName", "accountNumber", "routingNumber", "swiftCode", "country", "serviceName", "identifier", "currency", "paymentDate", "employeeId"]
        type     = "object"
      }
      CreatePositionRequestDto = {
        properties = {
          canBeHead = {
            default     = false
            description = "Whether this position can be assigned as a department head"
            example     = false
            type        = "boolean"
          }
          departmentId = {
            description = "The department ID associated with the position"
            example     = "dep3r6urhf0000hms8mi8o2eut"
            type        = "string"
          }
          description = {
            description = "A brief description of the position"
            example     = "Responsible for developing and maintaining software solutions."
            type        = "string"
          }
          name = {
            description = "The name of the position"
            example     = "Software Engineer"
            type        = "string"
          }
        }
        required = ["name", "description", "departmentId"]
        type     = "object"
      }
      CreatePositionResponseDto = {
        properties = {
          data = {
            "$ref" = "#/components/schemas/PositionResponseDto"
          }
          message = {
            example = "The request was successful"
            type    = "string"
          }
          status = {
            example = 200
            type    = "number"
          }
          success = {
            example = true
            type    = "boolean"
          }
        }
        required = ["message", "status", "success", "data"]
        type     = "object"
      }
      CreateScheduleDto = {
        properties = {
          days = {
            description = "List of days for the schedule"
            items = {
              "$ref" = "#/components/schemas/DayDto"
            }
            type = "array"
          }
          scheduleName = {
            description = "The name of the schedule"
            type        = "string"
          }
        }
        required = ["scheduleName", "days"]
        type     = "object"
      }
      CreateScheduleTimeEntryLogDto = {
        properties = {
          employeeId = {
            description = "Reference to employee table"
            type        = "string"
          }
          scheduleDayId = {
            description = "Reference to schedule_day table"
            type        = "string"
          }
          type = {
            description = "Reference to schedule_day table"
            type        = "string"
          }
        }
        required = ["employeeId", "scheduleDayId", "type"]
        type     = "object"
      }
      CreateTimeEntryRequestDto = {
        properties = {
          employeeId = {
            description = "The ID of the employee creating the time entry"
            example     = "cm48ek7ua00016pon7s23pm9s"
            type        = "string"
          }
          eventType = {
            description = "The type of time entry event (e.g., START_BREAK, END_BREAK, etc.)"
            enum        = ["Clock_in", "Clock_Out", "Break_start", "Break_end"]
            example     = "Clock_in"
            type        = "string"
          }
          timestamp = {
            description = "The timestamp of the time entry (ISO 8601 format)"
            example     = "2024-12-06T08:30:00Z"
            type        = "string"
          }
        }
        required = ["employeeId", "eventType", "timestamp"]
        type     = "object"
      }
      CreateTimeEntryResponseDto = {
        properties = {
          data = {
            "$ref" = "#/components/schemas/TimeEntryResponseDto"
          }
          message = {
            example = "The request was successful"
            type    = "string"
          }
          status = {
            example = 200
            type    = "number"
          }
          success = {
            example = true
            type    = "boolean"
          }
        }
        required = ["message", "status", "success", "data"]
        type     = "object"
      }
      DayDto = {
        properties = {
          dayOfWeek = {
            description = "The day of the week (Monday = 1, Tuesday = 2)"
            type        = "number"
          }
          duration = {
            description = "The duration of the schedule in minutes"
            type        = "number"
          }
          endDayOfWeek = {
            description = "The day of the week (Monday = 1, Tuesday = 2)"
            type        = "number"
          }
          endTime = {
            description = "The end time of the schedule"
            format      = "date-time"
            type        = "string"
          }
          startTime = {
            description = "The start time of the schedule"
            format      = "date-time"
            type        = "string"
          }
        }
        required = ["dayOfWeek", "startTime", "duration", "endTime", "endDayOfWeek"]
        type     = "object"
      }
      DayDtoResponse = {
        type = "object"
      }
      DeleteDepartmentResponseDto = {
        properties = {
          data = {
            "$ref" = "#/components/schemas/DepartmentResponseDto"
          }
          message = {
            example = "The request was successful"
            type    = "string"
          }
          status = {
            example = 200
            type    = "number"
          }
          success = {
            example = true
            type    = "boolean"
          }
        }
        required = ["message", "status", "success", "data"]
        type     = "object"
      }
      DeleteEmployeeResponseDto = {
        properties = {
          data = {
            "$ref" = "#/components/schemas/EmployeeResponseDto"
          }
          message = {
            example = "The request was successful"
            type    = "string"
          }
          status = {
            example = 200
            type    = "number"
          }
          success = {
            example = true
            type    = "boolean"
          }
        }
        required = ["message", "status", "success", "data"]
        type     = "object"
      }
      DeletePositionResponseDto = {
        properties = {
          data = {
            "$ref" = "#/components/schemas/PositionResponseDto"
          }
          message = {
            example = "The request was successful"
            type    = "string"
          }
          status = {
            example = 200
            type    = "number"
          }
          success = {
            example = true
            type    = "boolean"
          }
        }
        required = ["message", "status", "success", "data"]
        type     = "object"
      }
      DepartmentResponseDto = {
        properties = {
          createdAt = {
            description = "Creation timestamp of the department record"
            example     = "2024-11-24T22:49:16.616Z"
            type        = "string"
          }
          description = {
            description = "Description of the department"
            example     = "Handles employee relations and recruitment."
            type        = "string"
          }
          id = {
            description = "Unique identifier of the department"
            example     = "cm3w6yext0001bohk5c8r454f"
            type        = "string"
          }
          name = {
            description = "Name of the department"
            example     = "Human Resources"
            type        = "string"
          }
          updatedAt = {
            description = "Last updated timestamp of the department record"
            example     = "2024-11-24T22:49:16.616Z"
            type        = "string"
          }
        }
        required = ["id", "name", "createdAt", "updatedAt"]
        type     = "object"
      }
      Departments-departmentId-DeleteRequest = {
        type          = "string"
        x-apim-inline = true
      }
      Departments-departmentId-DeleteRequest-1 = {
        example       = "develop"
        x-apim-inline = true
      }
      Departments-departmentId-GetRequest = {
        type          = "string"
        x-apim-inline = true
      }
      Departments-departmentId-GetRequest-1 = {
        example       = "develop"
        x-apim-inline = true
      }
      Departments-departmentId-PatchRequest = {
        type          = "string"
        x-apim-inline = true
      }
      Departments-departmentId-PatchRequest-1 = {
        example       = "develop"
        x-apim-inline = true
      }
      DepartmentsGetRequest = {
        type          = "string"
        x-apim-inline = true
      }
      DepartmentsGetRequest-1 = {
        enum          = ["asc", "desc"]
        example       = "asc"
        type          = "string"
        x-apim-inline = true
      }
      DepartmentsGetRequest-2 = {
        enum          = ["name", "created_at", "updated_at"]
        example       = "name"
        type          = "string"
        x-apim-inline = true
      }
      DepartmentsGetRequest-3 = {
        example       = "develop"
        x-apim-inline = true
      }
      DepartmentsPostRequest = {
        example       = "develop"
        x-apim-inline = true
      }
      Employee-rate-employeeId-EmployeeGetRequest = {
        type          = "string"
        x-apim-inline = true
      }
      Employee-rate-employeeId-EmployeeGetRequest-1 = {
        type          = "number"
        x-apim-inline = true
      }
      Employee-rate-employeeId-EmployeeGetRequest-2 = {
        type          = "number"
        x-apim-inline = true
      }
      Employee-rate-employeeId-EmployeeGetRequest-3 = {
        example       = "develop"
        x-apim-inline = true
      }
      Employee-rate-id-DesactiveDeleteRequest = {
        type          = "string"
        x-apim-inline = true
      }
      Employee-rate-id-DesactiveDeleteRequest-1 = {
        type          = "number"
        x-apim-inline = true
      }
      Employee-rate-id-DesactiveDeleteRequest-2 = {
        type          = "number"
        x-apim-inline = true
      }
      Employee-rate-id-DesactiveDeleteRequest-3 = {
        example       = "develop"
        x-apim-inline = true
      }
      Employee-ratePostRequest = {
        example       = "develop"
        x-apim-inline = true
      }
      EmployeeResponseDto = {
        properties = {
          createdAt = {
            description = "Creation timestamp of the employee record"
            example     = "2024-11-24T22:49:16.616Z"
            type        = "string"
          }
          email = {
            description = "Email of the employee"
            example     = "jhon.doe@example.com"
            type        = "string"
          }
          id = {
            description = "Unique identifier of the employee"
            example     = "cm3w6yext0001bohk5c8r454f"
            type        = "string"
          }
          lastName = {
            description = "Last name of the employee"
            example     = "Doe"
            type        = "string"
          }
          name = {
            description = "First name of the employee"
            example     = "John"
            type        = "string"
          }
          positionId = {
            description = "Position ID associated with the employee"
            example     = "cm3r6urhf0000hms8mi8o2eut"
            type        = "string"
          }
          status = {
            description = "Status of the employee"
            example     = "Active"
            type        = "string"
          }
          updatedAt = {
            description = "Last updated timestamp of the employee record"
            example     = "2024-11-24T22:49:16.616Z"
            type        = "string"
          }
        }
        required = ["id", "name", "lastName", "email", "status", "positionId", "createdAt", "updatedAt"]
        type     = "object"
      }
      Employees-employeeId-DeleteRequest = {
        type          = "string"
        x-apim-inline = true
      }
      Employees-employeeId-DeleteRequest-1 = {
        example       = "develop"
        x-apim-inline = true
      }
      Employees-employeeId-GetRequest = {
        type          = "string"
        x-apim-inline = true
      }
      Employees-employeeId-GetRequest-1 = {
        example       = "develop"
        x-apim-inline = true
      }
      Employees-employeeId-Leave-requestsGetRequest = {
        type          = "string"
        x-apim-inline = true
      }
      Employees-employeeId-Leave-requestsGetRequest-1 = {
        example       = "2024-01-01T00:00:00Z"
        type          = "string"
        x-apim-inline = true
      }
      Employees-employeeId-Leave-requestsGetRequest-2 = {
        example       = "2024-12-31T23:59:59Z"
        type          = "string"
        x-apim-inline = true
      }
      Employees-employeeId-Leave-requestsGetRequest-3 = {
        example       = 0
        minimum       = 0
        type          = "number"
        x-apim-inline = true
      }
      Employees-employeeId-Leave-requestsGetRequest-4 = {
        example       = 10
        minimum       = 1
        type          = "number"
        x-apim-inline = true
      }
      Employees-employeeId-Leave-requestsGetRequest-5 = {
        example       = "develop"
        x-apim-inline = true
      }
      Employees-employeeId-PatchRequest = {
        type          = "string"
        x-apim-inline = true
      }
      Employees-employeeId-PatchRequest-1 = {
        example       = "develop"
        x-apim-inline = true
      }
      Employees-employeeId-Payment-methodGetRequest = {
        type          = "string"
        x-apim-inline = true
      }
      Employees-employeeId-Payment-methodGetRequest-1 = {
        example       = "develop"
        x-apim-inline = true
      }
      Employees-employeeId-PositionPutRequest = {
        type          = "string"
        x-apim-inline = true
      }
      Employees-employeeId-PositionPutRequest-1 = {
        example       = "develop"
        x-apim-inline = true
      }
      Employees-employeeId-Time-entriesGetRequest = {
        type          = "string"
        x-apim-inline = true
      }
      Employees-employeeId-Time-entriesGetRequest-1 = {
        type          = "number"
        x-apim-inline = true
      }
      Employees-employeeId-Time-entriesGetRequest-2 = {
        type          = "number"
        x-apim-inline = true
      }
      Employees-employeeId-Time-entriesGetRequest-3 = {
        type          = "string"
        x-apim-inline = true
      }
      Employees-employeeId-Time-entriesGetRequest-4 = {
        type          = "string"
        x-apim-inline = true
      }
      Employees-employeeId-Time-entriesGetRequest-5 = {
        enum          = ["asc", "desc"]
        example       = "asc"
        type          = "string"
        x-apim-inline = true
      }
      Employees-employeeId-Time-entriesGetRequest-6 = {
        example       = "develop"
        x-apim-inline = true
      }
      EmployeesAcademic-degreeUploadPostRequest = {
        example       = "develop"
        x-apim-inline = true
      }
      EmployeesAccept-termsPatchRequest = {
        example       = "develop"
        x-apim-inline = true
      }
      EmployeesCode-of-conductUploadPostRequest = {
        example       = "develop"
        x-apim-inline = true
      }
      EmployeesCriminal-recordUploadPostRequest = {
        example       = "develop"
        x-apim-inline = true
      }
      EmployeesDocument-identityUploadPostRequest = {
        example       = "develop"
        x-apim-inline = true
      }
      EmployeesEnglish-certificationUploadPostRequest = {
        example       = "develop"
        x-apim-inline = true
      }
      EmployeesFwaUploadPostRequest = {
        example       = "develop"
        x-apim-inline = true
      }
      EmployeesGetRequest = {
        example       = 0
        minimum       = 0
        type          = "number"
        x-apim-inline = true
      }
      EmployeesGetRequest-1 = {
        example       = 10
        minimum       = 1
        type          = "number"
        x-apim-inline = true
      }
      EmployeesGetRequest-10 = {
        type          = "boolean"
        x-apim-inline = true
      }
      EmployeesGetRequest-11 = {
        items = {
          type = "string"
        }
        type          = "array"
        x-apim-inline = true
      }
      EmployeesGetRequest-12 = {
        items = {
          type = "string"
        }
        type          = "array"
        x-apim-inline = true
      }
      EmployeesGetRequest-13 = {
        example       = "develop"
        x-apim-inline = true
      }
      EmployeesGetRequest-2 = {
        items = {
          type = "string"
        }
        type          = "array"
        x-apim-inline = true
      }
      EmployeesGetRequest-3 = {
        type          = "string"
        x-apim-inline = true
      }
      EmployeesGetRequest-4 = {
        items = {
          type = "string"
        }
        type          = "array"
        x-apim-inline = true
      }
      EmployeesGetRequest-5 = {
        items = {
          type = "string"
        }
        type          = "array"
        x-apim-inline = true
      }
      EmployeesGetRequest-6 = {
        items = {
          type = "string"
        }
        type          = "array"
        x-apim-inline = true
      }
      EmployeesGetRequest-7 = {
        default       = "desc"
        enum          = ["asc", "desc"]
        example       = "asc"
        type          = "string"
        x-apim-inline = true
      }
      EmployeesGetRequest-8 = {
        enum          = ["name", "email", "status", "created_at"]
        example       = "name"
        type          = "string"
        x-apim-inline = true
      }
      EmployeesGetRequest-9 = {
        type          = "boolean"
        x-apim-inline = true
      }
      EmployeesHippa-certificationUploadPostRequest = {
        example       = "develop"
        x-apim-inline = true
      }
      EmployeesInterpreter-experienceUploadPostRequest = {
        example       = "develop"
        x-apim-inline = true
      }
      EmployeesLms-countriesUploadPostRequest = {
        example       = "develop"
        x-apim-inline = true
      }
      EmployeesMeGetRequest = {
        example       = "develop"
        x-apim-inline = true
      }
      EmployeesNidUploadPostRequest = {
        example       = "develop"
        x-apim-inline = true
      }
      EmployeesPostRequest = {
        example       = "develop"
        x-apim-inline = true
      }
      EmployeesResumeUploadPostRequest = {
        example       = "develop"
        x-apim-inline = true
      }
      EmployeesW8benUploadPostRequest = {
        example       = "develop"
        x-apim-inline = true
      }
      FileResponseDto = {
        properties = {
          id = {
            description = "Unique identifier of the department"
            example     = "cm3w6yext0001bohk5c8r454f"
            type        = "string"
          }
        }
        required = ["id"]
        type     = "object"
      }
      Files-fileId-GetRequest = {
        type          = "string"
        x-apim-inline = true
      }
      Files-fileId-GetRequest-1 = {
        example       = "develop"
        x-apim-inline = true
      }
      FilesEmployee-employeeId-GetRequest = {
        type          = "string"
        x-apim-inline = true
      }
      FilesEmployee-employeeId-GetRequest-1 = {
        example       = "develop"
        x-apim-inline = true
      }
      FilesGeneralPostRequest = {
        example       = "develop"
        x-apim-inline = true
      }
      FilesGetRequest = {
        example       = "develop"
        x-apim-inline = true
      }
      FilesPostRequest = {
        example       = "develop"
        x-apim-inline = true
      }
      GetCAResponseRequestDto = {
        properties = {
          fileUrl = {
            description = "CA file URL"
            example     = "https://example.com/ca.pdf"
            type        = "string"
          }
          version = {
            description = "CA version"
            example     = "1.0.0"
            type        = "string"
          }
        }
        required = ["version", "fileUrl"]
        type     = "object"
      }
      GetCleanDeskResponseRequestDto = {
        properties = {
          content = {
            description = "Clean Desk content"
            example     = "This is the content of the clean desk policy..."
            type        = "string"
          }
          id = {
            description = "Clean Desk ID"
            example     = "clfsd1ik2000608l7c9i73x3s"
            type        = "string"
          }
          version = {
            description = "Clean Desk version"
            example     = "1.0.0"
            type        = "string"
          }
        }
        required = ["id", "version", "content"]
        type     = "object"
      }
      GetCodeOfConductResponseRequestDto = {
        properties = {
          content = {
            description = "Code of Conduct content"
            example     = "This is the content of the code of conduct..."
            type        = "string"
          }
          id = {
            description = "Code of Conduct ID"
            example     = "clfsd1ik2000608l7c9i73x3s"
            type        = "string"
          }
          version = {
            description = "Code of Conduct version"
            example     = "1.0.0"
            type        = "string"
          }
        }
        required = ["id", "version", "content"]
        type     = "object"
      }
      GetCompanyPolicyResponseRequestDto = {
        properties = {
          content = {
            description = "Company Policy content"
            example     = "This is the content of the company policy..."
            type        = "string"
          }
          id = {
            description = "Company Policy ID"
            example     = "clfsd1ik2000608l7c9i73x3s"
            type        = "string"
          }
          version = {
            description = "Company Policy version"
            example     = "1.0.0"
            type        = "string"
          }
        }
        required = ["id", "version", "content"]
        type     = "object"
      }
      GetContractResponseRequestDto = {
        properties = {
          fileUrl = {
            description = "Contract file URL"
            example     = "https://example.com/contract.pdf"
            type        = "string"
          }
          id = {
            description = "Contract ID"
            example     = "clfsd1ik2000608l7c9i73x3s"
            type        = "string"
          }
          name = {
            description = "Contract name"
            example     = "Employee Contract"
            type        = "string"
          }
          version = {
            description = "Contract version"
            example     = "1.0.0"
            type        = "string"
          }
        }
        required = ["id", "name", "version", "fileUrl"]
        type     = "object"
      }
      GetDepartmentResponseDto = {
        properties = {
          data = {
            "$ref" = "#/components/schemas/DepartmentResponseDto"
          }
          message = {
            example = "The request was successful"
            type    = "string"
          }
          status = {
            example = 200
            type    = "number"
          }
          success = {
            example = true
            type    = "boolean"
          }
        }
        required = ["message", "status", "success", "data"]
        type     = "object"
      }
      GetDepartmentsResponseDto = {
        properties = {
          data = {
            description = "List of departments"
            items = {
              "$ref" = "#/components/schemas/DepartmentResponseDto"
            }
            type = "array"
          }
          message = {
            example = "The request was successful"
            type    = "string"
          }
          status = {
            example = 200
            type    = "number"
          }
          success = {
            example = true
            type    = "boolean"
          }
        }
        required = ["message", "status", "success", "data"]
        type     = "object"
      }
      GetEmployeeResponseDto = {
        properties = {
          data = {
            "$ref" = "#/components/schemas/EmployeeResponseDto"
          }
          message = {
            example = "The request was successful"
            type    = "string"
          }
          status = {
            example = 200
            type    = "number"
          }
          success = {
            example = true
            type    = "boolean"
          }
        }
        required = ["message", "status", "success", "data"]
        type     = "object"
      }
      GetEmployeesResponseDto = {
        properties = {
          data = {
            description = "List of employees"
            items = {
              "$ref" = "#/components/schemas/EmployeeResponseDto"
            }
            type = "array"
          }
          message = {
            example = "The request was successful"
            type    = "string"
          }
          status = {
            example = 200
            type    = "number"
          }
          success = {
            example = true
            type    = "boolean"
          }
        }
        required = ["message", "status", "success", "data"]
        type     = "object"
      }
      GetInvoiceResponseDto = {
        properties = {
          id = {
            description = "Payroll ID"
            type        = "string"
          }
          invoice = {
            description = "Invoice file url"
            type        = "string"
          }
        }
        required = ["id"]
        type     = "object"
      }
      GetLeaveRequestsByEmployeeIdResponseDto = {
        properties = {
          data = {
            items = {
              "$ref" = "#/components/schemas/LeaveRequestResponseDto"
            }
            type = "array"
          }
          message = {
            example = "The request was successful"
            type    = "string"
          }
          status = {
            example = 200
            type    = "number"
          }
          success = {
            example = true
            type    = "boolean"
          }
        }
        required = ["message", "status", "success", "data"]
        type     = "object"
      }
      GetLeaveRequestsReportRequestDto = {
        properties = {
          dateEnd = {
            description = "The end date and time for the report"
            example     = "2024-12-10T18:00:00Z"
            type        = "string"
          }
          dateStart = {
            description = "The start date and time for the report"
            example     = "2024-12-01T08:00:00Z"
            type        = "string"
          }
          employeesIds = {
            description = "The list of employee IDs to generate the report for"
            example     = ["cm489fa4p0000bf0r3e4i3byq", "cm489fa4p0000bf0r3e4i3bzq"]
            items = {
              type = "string"
            }
            type = "array"
          }
        }
        required = ["employeesIds", "dateStart", "dateEnd"]
        type     = "object"
      }
      GetLeaveRequestsReportResponseDto = {
        properties = {
          data = {
            description = "The list of leave requests matching the report criteria"
            items = {
              "$ref" = "#/components/schemas/LeaveRequestResponseDto"
            }
            type = "array"
          }
          message = {
            example = "The request was successful"
            type    = "string"
          }
          status = {
            example = 200
            type    = "number"
          }
          success = {
            example = true
            type    = "boolean"
          }
        }
        required = ["message", "status", "success", "data"]
        type     = "object"
      }
      GetLeaveRequestsResponseDto = {
        properties = {
          data = {
            description = "The list of leave requests matching the report criteria"
            items = {
              "$ref" = "#/components/schemas/LeaveRequestResponseDto"
            }
            type = "array"
          }
          message = {
            example = "The request was successful"
            type    = "string"
          }
          status = {
            example = 200
            type    = "number"
          }
          success = {
            example = true
            type    = "boolean"
          }
        }
        required = ["message", "status", "success", "data"]
        type     = "object"
      }
      GetNDAResponseRequestDto = {
        properties = {
          fileUrl = {
            description = "NDA file URL"
            example     = "https://example.com/nda.pdf"
            type        = "string"
          }
          version = {
            description = "NDA version"
            type        = "string"
          }
        }
        required = ["version", "fileUrl"]
        type     = "object"
      }
      GetPayrollByDateResponseDto = {
        properties = {
          PayCycle = {
            type = "string"
          }
          amount = {
            type = "number"
          }
          id = {
            type = "string"
          }
          paymentDate = {
            format = "date-time"
            type   = "string"
          }
          status = {
            type = "string"
          }
        }
        required = ["PayCycle", "id", "paymentDate", "status", "amount"]
        type     = "object"
      }
      GetPayrollById = {
        properties = {
          paymentDate = {
            description = "Payment date"
            example     = "2025-09-10T05:00:00Z"
            format      = "date-time"
            type        = "string"
          }
          paymentUnit = {
            description = "minute"
            example     = "185.6"
            type        = "string"
          }
          periodicity = {
            description = "Periodicity"
            example     = "monthly"
            type        = "string"
          }
        }
        required = ["periodicity", "paymentUnit"]
        type     = "object"
      }
      GetPositionResponseDto = {
        properties = {
          data = {
            "$ref" = "#/components/schemas/PositionResponseDto"
          }
          message = {
            example = "The request was successful"
            type    = "string"
          }
          status = {
            example = 200
            type    = "number"
          }
          success = {
            example = true
            type    = "boolean"
          }
        }
        required = ["message", "status", "success", "data"]
        type     = "object"
      }
      GetPositionsResponseDto = {
        properties = {
          data = {
            description = "List of positions"
            items = {
              "$ref" = "#/components/schemas/PositionWithEmployeeCountResponseDto"
            }
            type = "array"
          }
          message = {
            example = "The request was successful"
            type    = "string"
          }
          status = {
            example = 200
            type    = "number"
          }
          success = {
            example = true
            type    = "boolean"
          }
        }
        required = ["message", "status", "success", "data"]
        type     = "object"
      }
      GetRecruitmentDocumentResponseRequestDto = {
        properties = {
          fileUrl = {
            description = "Recruitment & Policy document file URL"
            example     = "https://example.com/recruitment-policy.pdf"
            type        = "string"
          }
          version = {
            description = "Recruitment & Policy document version"
            type        = "string"
          }
        }
        required = ["version", "fileUrl"]
        type     = "object"
      }
      GetStagesResponseDto = {
        properties = {
          active = {
            type = "boolean"
          }
          description = {
            type = "string"
          }
          id = {
            type = "number"
          }
          index = {
            type = "number"
          }
          steps = {
            items = {
              "$ref" = "#/components/schemas/OnboardingStepDto"
            }
            type = "array"
          }
          title = {
            type = "string"
          }
        }
        required = ["id", "title", "index", "active", "steps"]
        type     = "object"
      }
      GetTaxFormResponseRequestDto = {
        properties = {
          fileUrl = {
            description = "Tax Form file URL"
            example     = "https://example.com/tax-form.pdf"
            type        = "string"
          }
          version = {
            description = "Tax Form version"
            type        = "string"
          }
        }
        required = ["version", "fileUrl"]
        type     = "object"
      }
      GetTimeEntriesByIdResponseDto = {
        properties = {
          data = {
            items = {
              "$ref" = "#/components/schemas/TimeEntryResponseDto"
            }
            type = "array"
          }
          message = {
            example = "The request was successful"
            type    = "string"
          }
          status = {
            example = 200
            type    = "number"
          }
          success = {
            example = true
            type    = "boolean"
          }
        }
        required = ["message", "status", "success", "data"]
        type     = "object"
      }
      GetTimeEntriesReportRequestDto = {
        properties = {
          employeesIds = {
            description = "List of employee IDs for which time entries are requested"
            example     = ["cm489st080002bf0rp2ld1uxf", "cm48ek7ua00016pon7s23pm9s"]
            items = {
              type = "string"
            }
            type = "array"
          }
          endTime = {
            description = "End time of the requested period"
            example     = "2024-12-09T23:59:59Z"
            type        = "string"
          }
          startTime = {
            description = "Start time of the requested period"
            example     = "2024-12-09T00:00:00Z"
            type        = "string"
          }
        }
        required = ["employeesIds", "startTime", "endTime"]
        type     = "object"
      }
      GetTimeEntriesResponseDto = {
        properties = {
          data = {
            items = {
              "$ref" = "#/components/schemas/TimeEntryResponseDto"
            }
            type = "array"
          }
          message = {
            example = "The request was successful"
            type    = "string"
          }
          status = {
            example = 200
            type    = "number"
          }
          success = {
            example = true
            type    = "boolean"
          }
        }
        required = ["message", "status", "success", "data"]
        type     = "object"
      }
      Hrm-dashboardEmployee-statsGetRequest = {
        format        = "date-time"
        type          = "string"
        x-apim-inline = true
      }
      Hrm-dashboardEmployee-statsGetRequest-1 = {
        format        = "date-time"
        type          = "string"
        x-apim-inline = true
      }
      Hrm-dashboardEmployee-statsGetRequest-2 = {
        example       = "develop"
        x-apim-inline = true
      }
      Leave-requestsGet200ApplicationJsonResponse = {
        items = {
          "$ref" = "#/components/schemas/GetLeaveRequestsResponseDto"
        }
        type          = "array"
        x-apim-inline = true
      }
      Leave-requestsGetRequest = {
        example       = 0
        minimum       = 0
        type          = "number"
        x-apim-inline = true
      }
      Leave-requestsGetRequest-1 = {
        example       = 10
        minimum       = 1
        type          = "number"
        x-apim-inline = true
      }
      Leave-requestsGetRequest-2 = {
        type          = "string"
        x-apim-inline = true
      }
      Leave-requestsGetRequest-3 = {
        items = {
          type = "string"
        }
        type          = "array"
        x-apim-inline = true
      }
      Leave-requestsGetRequest-4 = {
        items = {
          type = "string"
        }
        type          = "array"
        x-apim-inline = true
      }
      Leave-requestsGetRequest-5 = {
        items = {
          type = "string"
        }
        type          = "array"
        x-apim-inline = true
      }
      Leave-requestsGetRequest-6 = {
        example       = "2021-12-01T08:00:00Z"
        type          = "string"
        x-apim-inline = true
      }
      Leave-requestsGetRequest-7 = {
        example       = "2028-12-10T18:00:00Z"
        type          = "string"
        x-apim-inline = true
      }
      Leave-requestsGetRequest-8 = {
        example       = "develop"
        x-apim-inline = true
      }
      Leave-requestsPostRequest = {
        example       = "develop"
        x-apim-inline = true
      }
      Leave-requestsReportPost200ApplicationJsonResponse = {
        items = {
          "$ref" = "#/components/schemas/GetLeaveRequestsReportResponseDto"
        }
        type          = "array"
        x-apim-inline = true
      }
      Leave-requestsReportPostRequest = {
        example       = "develop"
        x-apim-inline = true
      }
      LeaveRequestResponseDto = {
        properties = {
          comments = {
            description = "Optional comments for the leave request"
            example     = "Need urgent leave for personal reasons."
            type        = "string"
          }
          createdAt = {
            description = "The creation timestamp"
            example     = "2024-12-01T00:00:00Z"
            type        = "string"
          }
          dateEnd = {
            description = "The end date of the leave"
            example     = "2024-12-10"
            type        = "string"
          }
          dateStart = {
            description = "The start date of the leave"
            example     = "2024-12-01"
            type        = "string"
          }
          employeeId = {
            description = "The employee ID"
            example     = "sy989st080002bf0rp2l89m4nj"
            type        = "string"
          }
          id = {
            description = "The unique ID of the leave request"
            example     = "cm489st080002bf0rp2ld1uxf"
            type        = "string"
          }
          reason = {
            description = "The reason for the leave request"
            example     = "Family emergency"
            type        = "string"
          }
          status = {
            description = "The status of the leave request"
            enum        = ["Approved", "Rejected", "Pending"]
            example     = "Pending"
            type        = "string"
          }
          updatedAt = {
            description = "The last update timestamp"
            example     = "2024-12-01T00:00:00Z"
            type        = "string"
          }
        }
        required = ["id", "employeeId", "dateStart", "dateEnd", "status", "reason", "comments", "createdAt", "updatedAt"]
        type     = "object"
      }
      NdaGetRequest = {
        example       = "1.0.0"
        type          = "string"
        x-apim-inline = true
      }
      NdaGetRequest-1 = {
        example       = "develop"
        x-apim-inline = true
      }
      NdaSignPostRequest = {
        example       = "develop"
        x-apim-inline = true
      }
      OnboardingOnboarding_stage-id-PatchRequest = {
        type          = "string"
        x-apim-inline = true
      }
      OnboardingOnboarding_stage-id-PatchRequest-1 = {
        example       = "develop"
        x-apim-inline = true
      }
      OnboardingOnboarding_stage-user_type-Get200ApplicationJsonResponse = {
        items = {
          "$ref" = "#/components/schemas/GetStagesResponseDto"
        }
        type          = "array"
        x-apim-inline = true
      }
      OnboardingOnboarding_stage-user_type-GetRequest = {
        type          = "string"
        x-apim-inline = true
      }
      OnboardingOnboarding_stage-user_type-GetRequest-1 = {
        example       = "develop"
        x-apim-inline = true
      }
      OnboardingOnboarding_steps-id-PatchRequest = {
        type          = "string"
        x-apim-inline = true
      }
      OnboardingOnboarding_steps-id-PatchRequest-1 = {
        example       = "develop"
        x-apim-inline = true
      }
      OnboardingStepDto = {
        properties = {
          active = {
            type = "boolean"
          }
          description = {
            type = "string"
          }
          id = {
            type = "number"
          }
          index = {
            type = "number"
          }
          optional = {
            type = "boolean"
          }
          title = {
            type = "string"
          }
          type = {
            type = "string"
          }
          url_info = {
            type = "string"
          }
          usertype = {
            type = "string"
          }
        }
        required = ["id", "title", "index", "optional", "active"]
        type     = "object"
      }
      PaginatedDto = {
        type = "object"
      }
      PaginatedPayrollResponseDto = {
        properties = {
          data = {
            items = {
              "$ref" = "#/components/schemas/PayrollListResponseDto"
            }
            type = "array"
          }
          message = {
            example = "The request was successful"
            type    = "string"
          }
          status = {
            example = 200
            type    = "number"
          }
          success = {
            example = true
            type    = "boolean"
          }
        }
        required = ["data", "message", "status", "success"]
        type     = "object"
      }
      PaymentMethodByEmployeeIdDto = {
        properties = {
          accountNumber = {
            description = "Número de cuenta bancaria"
            example     = "123456789"
            type        = "string"
          }
          bankName = {
            description = "Nombre del banco"
            example     = "National Bank"
            type        = "string"
          }
          country = {
            description = "País donde se encuentra el banco"
            example     = "USA"
            type        = "string"
          }
          currency = {
            description = "Moneda de la cuenta"
            example     = "USD"
            type        = "string"
          }
          employeeId = {
            description = "ID del empleado asociado a la cuenta"
            example     = "a1b2c3d4-e5f6-7890-abcd-1234567890ef"
            type        = "string"
          }
          id = {
            description = "ID metodo de pago"
            example     = "cm97vhtdr0001w35g7tynxbta"
            type        = "string"
          }
          identifier = {
            description = "Identificador único del servicio"
            example     = "PR-202304"
            type        = "string"
          }
          paymentDate = {
            description = "Scheduled payment date"
            example     = "2024/08/15"
            type        = "string"
          }
          routingNumber = {
            description = "Número de ruta bancaria (routing number)"
            example     = "011000015"
            type        = "string"
          }
          serviceName = {
            description = "Nombre del servicio asociado (si aplica)"
            example     = "Payroll"
            type        = "string"
          }
          swiftCode = {
            description = "Código SWIFT del banco"
            example     = "BOFAUS3N"
            type        = "string"
          }
          tenantId = {
            description = "ID del tenant (entorno o cliente)"
            example     = "develop"
            type        = "string"
          }
          type = {
            description = "Tipo de cuenta bancaria o categoría"
            example     = "personal"
            type        = "string"
          }
        }
        required = ["id", "type", "bankName", "accountNumber", "routingNumber", "swiftCode", "country", "serviceName", "identifier", "currency", "tenantId", "employeeId", "paymentDate"]
        type     = "object"
      }
      PaymentMethodByEmployeeIdResponseDto = {
        properties = {
          data = {
            "$ref" = "#/components/schemas/PaymentMethodByEmployeeIdDto"
          }
          message = {
            example = "The request was successful"
            type    = "string"
          }
          status = {
            example = 200
            type    = "number"
          }
          success = {
            example = true
            type    = "boolean"
          }
        }
        required = ["message", "status", "success", "data"]
        type     = "object"
      }
      Payroll-detail-payrollId-GetRequest = {
        type          = "string"
        x-apim-inline = true
      }
      Payroll-detail-payrollId-GetRequest-1 = {
        example       = "develop"
        x-apim-inline = true
      }
      Payroll-method-employeeId-GetRequest = {
        type          = "string"
        x-apim-inline = true
      }
      Payroll-method-employeeId-GetRequest-1 = {
        example       = "develop"
        x-apim-inline = true
      }
      Payroll-method-payrollMethodId-PatchRequest = {
        type          = "string"
        x-apim-inline = true
      }
      Payroll-method-payrollMethodId-PatchRequest-1 = {
        example       = "develop"
        x-apim-inline = true
      }
      Payroll-methodPostRequest = {
        example       = "develop"
        x-apim-inline = true
      }
      Payroll-methodReportExcelGetRequest = {
        example       = "develop"
        x-apim-inline = true
      }
      PayrollListResponseChangesDto = {
        properties = {
          approvedData = {
            "$ref" = "#/components/schemas/ChangesApprovedDto"
          }
          editClose = {
            "$ref" = "#/components/schemas/ChangesApprovedDto"
          }
        }
        required = ["approvedData", "editClose"]
        type     = "object"
      }
      PayrollListResponseCycleDto = {
        properties = {
          endDate = {
            description = "End date of cycle"
            example     = "2025-08-31T05:00:00Z"
            format      = "date-time"
            type        = "string"
          }
          startDate = {
            description = "Start date of cycle"
            example     = "2025-08-01T05:00:00Z"
            format      = "date-time"
            type        = "string"
          }
        }
        required = ["startDate", "endDate"]
        type     = "object"
      }
      PayrollListResponseDto = {
        properties = {
          changes = {
            description = "Changes"
            items = {
              "$ref" = "#/components/schemas/PayrollListResponseChangesDto"
            }
            type = "array"
          }
          cycle = {
            allOf = [{
              "$ref" = "#/components/schemas/PayrollListResponseCycleDto"
            }]
            description = "Cycle"
          }
          id = {
            description = "Payroll ID"
            example     = "cmdvqf8jg0002yjg0rngu1vs1"
            type        = "string"
          }
          invoice = {
            description = "Invoice file"
            example     = "af95c4ba-ec8e-4075-8fe6-4d499dc5c805.pdf"
            type        = "string"
          }
          paymentDate = {
            description = "Payment date"
            example     = "2025-09-10T05:00:00Z"
            format      = "date-time"
            type        = "string"
          }
          returnedInvoice = {
            description = "Invoice returned"
            example     = false
            type        = "boolean"
          }
          totalAmount = {
            description = "Total amount"
            example     = 185.6
            type        = "number"
          }
        }
        required = ["id", "paymentDate", "totalAmount", "returnedInvoice", "changes", "cycle"]
        type     = "object"
      }
      PayrollsAgent-id-GetRequest = {
        type          = "string"
        x-apim-inline = true
      }
      PayrollsAgent-id-GetRequest-1 = {
        example       = "develop"
        x-apim-inline = true
      }
      PayrollsAgentGetRequest = {
        example       = "develop"
        x-apim-inline = true
      }
      PayrollsApproved-id-PutRequest = {
        type          = "string"
        x-apim-inline = true
      }
      PayrollsApproved-id-PutRequest-1 = {
        example       = "develop"
        x-apim-inline = true
      }
      PayrollsClosed-id-PutRequest = {
        type          = "string"
        x-apim-inline = true
      }
      PayrollsClosed-id-PutRequest-1 = {
        example       = "develop"
        x-apim-inline = true
      }
      PayrollsDashboardGetRequest = {
        type          = "number"
        x-apim-inline = true
      }
      PayrollsDashboardGetRequest-1 = {
        type          = "number"
        x-apim-inline = true
      }
      PayrollsDashboardGetRequest-2 = {
        example       = "develop"
        x-apim-inline = true
      }
      PayrollsExternal-excel-templateGet200ApplicationVnd-openxmlformats-officedocument-spreadsheetml-sheetResponse = {
        format        = "binary"
        type          = "string"
        x-apim-inline = true
      }
      PayrollsExternal-excel-templateGetRequest = {
        example       = "develop"
        x-apim-inline = true
      }
      PayrollsGetRequest = {
        example       = "Jane"
        type          = "string"
        x-apim-inline = true
      }
      PayrollsGetRequest-1 = {
        example       = "employee-id-456"
        type          = "string"
        x-apim-inline = true
      }
      PayrollsGetRequest-2 = {
        example       = "hour"
        type          = "string"
        x-apim-inline = true
      }
      PayrollsGetRequest-3 = {
        example       = "in_progress"
        type          = "string"
        x-apim-inline = true
      }
      PayrollsGetRequest-4 = {
        example       = "1"
        type          = "number"
        x-apim-inline = true
      }
      PayrollsGetRequest-5 = {
        example       = "internal"
        type          = "string"
        x-apim-inline = true
      }
      PayrollsGetRequest-6 = {
        example       = 1
        type          = "number"
        x-apim-inline = true
      }
      PayrollsGetRequest-7 = {
        example       = 10
        type          = "number"
        x-apim-inline = true
      }
      PayrollsGetRequest-8 = {
        example       = ""
        type          = "string"
        x-apim-inline = true
      }
      PayrollsGetRequest-9 = {
        example       = "develop"
        x-apim-inline = true
      }
      PayrollsImportPutRequest = {
        example       = "develop"
        x-apim-inline = true
      }
      PayrollsInvoice-id-GetRequest = {
        type          = "string"
        x-apim-inline = true
      }
      PayrollsInvoice-id-GetRequest-1 = {
        example       = "develop"
        x-apim-inline = true
      }
      PayrollsPaid-id-PutRequest = {
        type          = "string"
        x-apim-inline = true
      }
      PayrollsPaid-id-PutRequest-1 = {
        example       = "develop"
        x-apim-inline = true
      }
      PayrollsPaidGetRequest = {
        example       = "1"
        type          = "number"
        x-apim-inline = true
      }
      PayrollsPaidGetRequest-1 = {
        example       = "2015"
        type          = "number"
        x-apim-inline = true
      }
      PayrollsPaidGetRequest-2 = {
        example       = 1
        type          = "number"
        x-apim-inline = true
      }
      PayrollsPaidGetRequest-3 = {
        example       = 10
        type          = "number"
        x-apim-inline = true
      }
      PayrollsPaidGetRequest-4 = {
        example       = "develop"
        x-apim-inline = true
      }
      PayrollsPay-exportGetRequest = {
        type          = "string"
        x-apim-inline = true
      }
      PayrollsPay-exportGetRequest-1 = {
        type          = "number"
        x-apim-inline = true
      }
      PayrollsPay-exportGetRequest-2 = {
        type          = "number"
        x-apim-inline = true
      }
      PayrollsPay-exportGetRequest-3 = {
        example       = "develop"
        x-apim-inline = true
      }
      PayrollsReturned-invoice-payrollId-PutRequest = {
        type          = "string"
        x-apim-inline = true
      }
      PayrollsReturned-invoice-payrollId-PutRequest-1 = {
        example       = "develop"
        x-apim-inline = true
      }
      PayrollsUpload-invoicePutRequest = {
        example       = "develop"
        x-apim-inline = true
      }
      PositionResponseDto = {
        properties = {
          canBeHead = {
            description = "Can the position be a head"
            example     = true
            type        = "boolean"
          }
          createdAt = {
            description = "Creation timestamp of the position record"
            example     = "2024-11-24T22:49:16.616Z"
            type        = "string"
          }
          deletedAt = {
            description = "Deletion timestamp of the position record"
            example     = "2024-11-24T22:49:16.616Z"
            type        = "string"
          }
          department = {
            allOf = [{
              "$ref" = "#/components/schemas/DepartmentResponseDto"
            }]
            description = "Department associated with the position"
          }
          departmentId = {
            description = "Department ID associated with the position"
            example     = "cm3r6urhf0000hms8mi8o2eut"
            type        = "string"
          }
          description = {
            description = "Description of the position"
            example     = "Responsible for developing software applications."
            type        = "string"
          }
          id = {
            description = "Unique identifier of the position"
            example     = "cm3r6urhf0000hms8mi8o2eut"
            type        = "string"
          }
          name = {
            description = "Name of the position"
            example     = "Software Engineer"
            type        = "string"
          }
          updatedAt = {
            description = "Last updated timestamp of the position record"
            example     = "2024-11-24T22:49:16.616Z"
            type        = "string"
          }
        }
        required = ["id", "name", "canBeHead", "createdAt", "updatedAt"]
        type     = "object"
      }
      PositionWithEmployeeCountResponseDto = {
        properties = {
          canBeHead = {
            description = "Can the position be a head"
            example     = true
            type        = "boolean"
          }
          createdAt = {
            description = "Creation timestamp of the position record"
            example     = "2024-11-24T22:49:16.616Z"
            type        = "string"
          }
          deletedAt = {
            description = "Deletion timestamp of the position record"
            example     = "2024-11-24T22:49:16.616Z"
            type        = "string"
          }
          department = {
            allOf = [{
              "$ref" = "#/components/schemas/DepartmentResponseDto"
            }]
            description = "Department associated with the position"
          }
          departmentId = {
            description = "Department ID associated with the position"
            example     = "cm3r6urhf0000hms8mi8o2eut"
            type        = "string"
          }
          description = {
            description = "Description of the position"
            example     = "Responsible for developing software applications."
            type        = "string"
          }
          employeeCount = {
            description = "Number of employees associated with the position"
            example     = 24
            type        = "number"
          }
          id = {
            description = "Unique identifier of the position"
            example     = "cm3r6urhf0000hms8mi8o2eut"
            type        = "string"
          }
          name = {
            description = "Name of the position"
            example     = "Software Engineer"
            type        = "string"
          }
          updatedAt = {
            description = "Last updated timestamp of the position record"
            example     = "2024-11-24T22:49:16.616Z"
            type        = "string"
          }
        }
        required = ["id", "name", "canBeHead", "createdAt", "updatedAt", "employeeCount"]
        type     = "object"
      }
      Positions-positionId-DeleteRequest = {
        type          = "string"
        x-apim-inline = true
      }
      Positions-positionId-DeleteRequest-1 = {
        example       = "develop"
        x-apim-inline = true
      }
      Positions-positionId-EmployeesPostRequest = {
        type          = "string"
        x-apim-inline = true
      }
      Positions-positionId-EmployeesPostRequest-1 = {
        example       = "develop"
        x-apim-inline = true
      }
      Positions-positionId-GetRequest = {
        type          = "string"
        x-apim-inline = true
      }
      Positions-positionId-GetRequest-1 = {
        example       = "develop"
        x-apim-inline = true
      }
      Positions-positionId-PatchRequest = {
        type          = "string"
        x-apim-inline = true
      }
      Positions-positionId-PatchRequest-1 = {
        example       = "develop"
        x-apim-inline = true
      }
      PositionsGetRequest = {
        type          = "string"
        x-apim-inline = true
      }
      PositionsGetRequest-1 = {
        items = {
          type = "string"
        }
        type          = "array"
        x-apim-inline = true
      }
      PositionsGetRequest-2 = {
        items = {
          type = "string"
        }
        type          = "array"
        x-apim-inline = true
      }
      PositionsGetRequest-3 = {
        enum          = ["asc", "desc"]
        example       = "asc"
        type          = "string"
        x-apim-inline = true
      }
      PositionsGetRequest-4 = {
        enum          = ["name", "description", "created_at", "updated_at"]
        example       = "name"
        type          = "string"
        x-apim-inline = true
      }
      PositionsGetRequest-5 = {
        example       = "develop"
        x-apim-inline = true
      }
      PositionsPostRequest = {
        example       = "develop"
        x-apim-inline = true
      }
      Recruitment-documentGetRequest = {
        example       = "1.0.0"
        type          = "string"
        x-apim-inline = true
      }
      Recruitment-documentGetRequest-1 = {
        example       = "develop"
        x-apim-inline = true
      }
      Recruitment-documentSignPostRequest = {
        example       = "develop"
        x-apim-inline = true
      }
      RemoveAssignmentDto = {
        properties = {
          employeeIds = {
            description = "List of employee IDs to be removed"
            items = {
              type = "string"
            }
            type = "array"
          }
        }
        required = ["employeeIds"]
        type     = "object"
      }
      RemoveMassiveSchedulesDto = {
        properties = {
          ids = {
            description = "List of schedule IDs to be removed"
            items = {
              type = "string"
            }
            type = "array"
          }
        }
        required = ["ids"]
        type     = "object"
      }
      SaveEmployeeRateDto = {
        properties = {
          employeeId = {
            description = "Employee Id"
            example     = "a1b2c3d4-e5f6-7890-abcd-1234567890ef"
            type        = "string"
          }
          message = {
            example = "The request was successful"
            type    = "string"
          }
        }
        required = ["message", "employeeId"]
        type     = "object"
      }
      SaveEmployeeRateRequestDto = {
        properties = {
          communicationType = {
            description = "Type of communication with the employee"
            enum        = ["voice", "video"]
            example     = "voice"
            type        = "string"
          }
          currency = {
            description = "Currency used for the salary rate"
            enum        = ["USD", "US", "EUR", "PEN"]
            example     = "USD"
            type        = "string"
          }
          employeeId = {
            description = "Unique identifier of the employee"
            example     = "a1b2c3d4-e5f6-7890-abcd-1234567890ef"
            type        = "string"
          }
          languageId = {
            description = "Unique identifier of the programming language"
            example     = 1
            type        = "number"
          }
          rate = {
            description = "Salary rate for the employee based on speciality, language, and type"
            example     = 150.34
            type        = "number"
          }
          specialityId = {
            description = "Unique identifier of the speciality"
            example     = 1
            type        = "number"
          }
        }
        required = ["employeeId", "specialityId", "languageId", "rate", "currency", "communicationType"]
        type     = "object"
      }
      SaveEmployeeRateResponseDto = {
        properties = {
          data = {
            "$ref" = "#/components/schemas/SaveEmployeeRateDto"
          }
          message = {
            example = "The request was successful"
            type    = "string"
          }
          status = {
            example = 200
            type    = "number"
          }
          success = {
            example = true
            type    = "boolean"
          }
        }
        required = ["message", "status", "success", "data"]
        type     = "object"
      }
      ScheduleAssignmentResponseDto = {
        type = "object"
      }
      ScheduleResponseDto = {
        type = "object"
      }
      Schedules-id-AssignmentsDeleteRequest = {
        type          = "string"
        x-apim-inline = true
      }
      Schedules-id-AssignmentsDeleteRequest-1 = {
        example       = "develop"
        x-apim-inline = true
      }
      Schedules-id-DeleteRequest = {
        type          = "string"
        x-apim-inline = true
      }
      Schedules-id-DeleteRequest-1 = {
        example       = "develop"
        x-apim-inline = true
      }
      Schedules-id-GetRequest = {
        type          = "string"
        x-apim-inline = true
      }
      Schedules-id-GetRequest-1 = {
        example       = "develop"
        x-apim-inline = true
      }
      Schedules-scheduleId-AssignmentPostRequest = {
        type          = "string"
        x-apim-inline = true
      }
      Schedules-scheduleId-AssignmentPostRequest-1 = {
        example       = "develop"
        x-apim-inline = true
      }
      Schedules-scheduleId-Assignments-assignmentId-ChangePatchRequest = {
        type          = "string"
        x-apim-inline = true
      }
      Schedules-scheduleId-Assignments-assignmentId-ChangePatchRequest-1 = {
        type          = "string"
        x-apim-inline = true
      }
      Schedules-scheduleId-Assignments-assignmentId-ChangePatchRequest-2 = {
        example       = "develop"
        x-apim-inline = true
      }
      Schedules-scheduleId-AssignmentsGetRequest = {
        type          = "string"
        x-apim-inline = true
      }
      Schedules-scheduleId-AssignmentsGetRequest-1 = {
        type          = "string"
        x-apim-inline = true
      }
      Schedules-scheduleId-AssignmentsGetRequest-10 = {
        type          = "string"
        x-apim-inline = true
      }
      Schedules-scheduleId-AssignmentsGetRequest-11 = {
        type          = "string"
        x-apim-inline = true
      }
      Schedules-scheduleId-AssignmentsGetRequest-12 = {
        enum          = ["Active", "Inactive"]
        type          = "string"
        x-apim-inline = true
      }
      Schedules-scheduleId-AssignmentsGetRequest-13 = {
        type          = "number"
        x-apim-inline = true
      }
      Schedules-scheduleId-AssignmentsGetRequest-14 = {
        type          = "number"
        x-apim-inline = true
      }
      Schedules-scheduleId-AssignmentsGetRequest-15 = {
        type          = "string"
        x-apim-inline = true
      }
      Schedules-scheduleId-AssignmentsGetRequest-16 = {
        type          = "string"
        x-apim-inline = true
      }
      Schedules-scheduleId-AssignmentsGetRequest-17 = {
        example       = "develop"
        x-apim-inline = true
      }
      Schedules-scheduleId-AssignmentsGetRequest-2 = {
        default       = 1
        type          = "number"
        x-apim-inline = true
      }
      Schedules-scheduleId-AssignmentsGetRequest-3 = {
        default       = 10
        type          = "number"
        x-apim-inline = true
      }
      Schedules-scheduleId-AssignmentsGetRequest-4 = {
        default       = 10
        type          = "number"
        x-apim-inline = true
      }
      Schedules-scheduleId-AssignmentsGetRequest-5 = {
        default       = 0
        type          = "number"
        x-apim-inline = true
      }
      Schedules-scheduleId-AssignmentsGetRequest-6 = {
        type          = "string"
        x-apim-inline = true
      }
      Schedules-scheduleId-AssignmentsGetRequest-7 = {
        type          = "string"
        x-apim-inline = true
      }
      Schedules-scheduleId-AssignmentsGetRequest-8 = {
        type          = "string"
        x-apim-inline = true
      }
      Schedules-scheduleId-AssignmentsGetRequest-9 = {
        type          = "boolean"
        x-apim-inline = true
      }
      Schedules-scheduleId-AssignmentsPatchRequest = {
        type          = "string"
        x-apim-inline = true
      }
      Schedules-scheduleId-AssignmentsPatchRequest-1 = {
        example       = "develop"
        x-apim-inline = true
      }
      SchedulesAssignmentEmployee-employeeId-GetRequest = {
        type          = "string"
        x-apim-inline = true
      }
      SchedulesAssignmentEmployee-employeeId-GetRequest-1 = {
        example       = "develop"
        x-apim-inline = true
      }
      SchedulesDay-id-PutRequest = {
        type          = "string"
        x-apim-inline = true
      }
      SchedulesDay-id-PutRequest-1 = {
        example       = "develop"
        x-apim-inline = true
      }
      SchedulesDeleteRequest = {
        example       = "develop"
        x-apim-inline = true
      }
      SchedulesEmployeesAvailableGetRequest = {
        default       = 10
        type          = "number"
        x-apim-inline = true
      }
      SchedulesEmployeesAvailableGetRequest-1 = {
        default       = 0
        type          = "number"
        x-apim-inline = true
      }
      SchedulesEmployeesAvailableGetRequest-2 = {
        type          = "string"
        x-apim-inline = true
      }
      SchedulesEmployeesAvailableGetRequest-3 = {
        items = {
          type = "number"
        }
        type          = "array"
        x-apim-inline = true
      }
      SchedulesEmployeesAvailableGetRequest-4 = {
        items = {
          type = "number"
        }
        type          = "array"
        x-apim-inline = true
      }
      SchedulesEmployeesAvailableGetRequest-5 = {
        items = {
          type = "string"
        }
        type          = "array"
        x-apim-inline = true
      }
      SchedulesEmployeesAvailableGetRequest-6 = {
        items = {
          type = "string"
        }
        type          = "array"
        x-apim-inline = true
      }
      SchedulesEmployeesAvailableGetRequest-7 = {
        type          = "string"
        x-apim-inline = true
      }
      SchedulesEmployeesAvailableGetRequest-8 = {
        enum          = ["nearest", "farthest", "az", "za"]
        type          = "string"
        x-apim-inline = true
      }
      SchedulesEmployeesAvailableGetRequest-9 = {
        example       = "develop"
        x-apim-inline = true
      }
      SchedulesGetRequest = {
        type          = "string"
        x-apim-inline = true
      }
      SchedulesGetRequest-1 = {
        type          = "string"
        x-apim-inline = true
      }
      SchedulesGetRequest-2 = {
        type          = "string"
        x-apim-inline = true
      }
      SchedulesGetRequest-3 = {
        default       = 1
        type          = "number"
        x-apim-inline = true
      }
      SchedulesGetRequest-4 = {
        default       = 10
        type          = "number"
        x-apim-inline = true
      }
      SchedulesGetRequest-5 = {
        type          = "number"
        x-apim-inline = true
      }
      SchedulesGetRequest-6 = {
        type          = "number"
        x-apim-inline = true
      }
      SchedulesGetRequest-7 = {
        example       = "develop"
        x-apim-inline = true
      }
      SchedulesHistoryEmployees-employeeId-GetRequest = {
        type          = "string"
        x-apim-inline = true
      }
      SchedulesHistoryEmployees-employeeId-GetRequest-1 = {
        example       = "develop"
        x-apim-inline = true
      }
      SchedulesPostRequest = {
        example       = "develop"
        x-apim-inline = true
      }
      SchedulesTime-entryCreate-logPostRequest = {
        example       = "develop"
        x-apim-inline = true
      }
      SignCAResponseDto = {
        properties = {
          fileUrl = {
            description = "URL to the signed CA file"
            example     = "https://example.com/signed-ca.pdf"
            type        = "string"
          }
        }
        required = ["fileUrl"]
        type     = "object"
      }
      SignContractResponseDto = {
        properties = {
          fileUrl = {
            description = "URL to the signed contract file"
            example     = "https://example.com/signed-contract.pdf"
            type        = "string"
          }
        }
        required = ["fileUrl"]
        type     = "object"
      }
      SignNDAResponseDto = {
        properties = {
          fileUrl = {
            description = "URL to the signed NDA file"
            example     = "https://example.com/signed-nda.pdf"
            type        = "string"
          }
        }
        required = ["fileUrl"]
        type     = "object"
      }
      SignRecruitmentDocumentResponseDto = {
        properties = {
          fileUrl = {
            description = "URL to the signed Recruitment & Policy document file"
            example     = "https://example.com/signed-recruitment-policy.pdf"
            type        = "string"
          }
        }
        required = ["fileUrl"]
        type     = "object"
      }
      SignTaxFormResponseDto = {
        properties = {
          fileUrl = {
            description = "Signed Tax Form file URL"
            example     = "https://example.com/signed-tax-form.pdf"
            type        = "string"
          }
        }
        required = ["fileUrl"]
        type     = "object"
      }
      Tax-formGetRequest = {
        example       = "1.0.0"
        type          = "string"
        x-apim-inline = true
      }
      Tax-formGetRequest-1 = {
        example       = "develop"
        x-apim-inline = true
      }
      Tax-formSignPostRequest = {
        example       = "develop"
        x-apim-inline = true
      }
      Time-entriesGetRequest = {
        type          = "string"
        x-apim-inline = true
      }
      Time-entriesGetRequest-1 = {
        default       = "2024-12-01T00:00:00Z"
        example       = "2024-12-01T00:00:00Z"
        type          = "string"
        x-apim-inline = true
      }
      Time-entriesGetRequest-2 = {
        default       = "2025-12-09T23:59:59Z"
        example       = "2025-12-09T23:59:59Z"
        type          = "string"
        x-apim-inline = true
      }
      Time-entriesGetRequest-3 = {
        example       = 10
        type          = "number"
        x-apim-inline = true
      }
      Time-entriesGetRequest-4 = {
        example       = 0
        type          = "number"
        x-apim-inline = true
      }
      Time-entriesGetRequest-5 = {
        items = {
          type = "string"
        }
        type          = "array"
        x-apim-inline = true
      }
      Time-entriesGetRequest-6 = {
        items = {
          type = "string"
        }
        type          = "array"
        x-apim-inline = true
      }
      Time-entriesGetRequest-7 = {
        example       = "develop"
        x-apim-inline = true
      }
      Time-entriesHistoryGetRequest = {
        example       = true
        type          = "boolean"
        x-apim-inline = true
      }
      Time-entriesHistoryGetRequest-1 = {
        example       = 10
        type          = "number"
        x-apim-inline = true
      }
      Time-entriesHistoryGetRequest-2 = {
        example       = 0
        type          = "number"
        x-apim-inline = true
      }
      Time-entriesHistoryGetRequest-3 = {
        type          = "string"
        x-apim-inline = true
      }
      Time-entriesHistoryGetRequest-4 = {
        example       = "develop"
        x-apim-inline = true
      }
      Time-entriesPostRequest = {
        example       = "develop"
        x-apim-inline = true
      }
      Time-entriesReportPostRequest = {
        example       = "develop"
        x-apim-inline = true
      }
      TimeEntryResponseDto = {
        properties = {
          createdAt = {
            description = "The timestamp when the time entry was created"
            example     = "2024-12-06T08:30:01Z"
            type        = "string"
          }
          employeeId = {
            description = "The ID of the employee associated with the time entry"
            example     = "cm48ek7ua00016pon7s23pm9s"
            type        = "string"
          }
          id = {
            description = "The unique ID of the time entry"
            example     = "1a2b3c4d5e6f"
            type        = "string"
          }
          status = {
            description = "The status of the time entry"
            enum        = ["on-time", "late", "absence"]
            example     = "Late"
            type        = "string"
          }
          time = {
            description = "The timestamp of the time entry"
            example     = "2024-12-06T08:30:00Z"
            type        = "string"
          }
          type = {
            description = "The type of the time entry event"
            enum        = ["Clock_in", "Clock_Out", "Break_start", "Break_end"]
            example     = "Clock_in"
            type        = "string"
          }
          updatedAt = {
            description = "The timestamp when the time entry was last updated"
            example     = "2024-12-06T08:30:01Z"
            type        = "string"
          }
        }
        required = ["id", "time", "type", "status", "employeeId", "createdAt", "updatedAt"]
        type     = "object"
      }
      UpdateDepartmentRequestDto = {
        properties = {
          description = {
            description = "A brief description of the department"
            example     = "Software development and engineering team"
            type        = "string"
          }
          headId = {
            description = "The ID of the employee to be assigned as department head"
            example     = "emp3r6urhf0000hms8mi8o2eut"
            type        = "string"
          }
          name = {
            description = "The name of the department"
            example     = "Engineering"
            type        = "string"
          }
        }
        required = ["name", "description"]
        type     = "object"
      }
      UpdateDepartmentResponseDto = {
        properties = {
          data = {
            "$ref" = "#/components/schemas/DepartmentResponseDto"
          }
          message = {
            example = "The request was successful"
            type    = "string"
          }
          status = {
            example = 200
            type    = "number"
          }
          success = {
            example = true
            type    = "boolean"
          }
        }
        required = ["message", "status", "success", "data"]
        type     = "object"
      }
      UpdateEmployeeRequestDto = {
        properties = {
          birthday = {
            description = "The employee birthday"
            example     = "1990-01-01"
            type        = "string"
          }
          city = {
            description = "The employee city"
            example     = "Lima"
            type        = "string"
          }
          contractEnd = {
            description = "The employee contract end date"
            example     = "2024-01-01"
            type        = "string"
          }
          contractStart = {
            description = "The employee contract start date"
            example     = "2024-01-01"
            type        = "string"
          }
          country = {
            description = "The employee country"
            example     = "Peru"
            type        = "string"
          }
          gender = {
            description = "The employee gender"
            enum        = ["Male", "Female", "Non-binary", "Other"]
            example     = "Male"
            type        = "string"
          }
          lastName = {
            description = "The employee last name"
            example     = "Doe"
            type        = "string"
          }
          name = {
            description = "The employee name"
            example     = "John"
            type        = "string"
          }
          nationality = {
            description = "The employee nationality"
            example     = "Peruvian"
            type        = "string"
          }
          nin = {
            description = "The employee NIN"
            example     = "1234567890"
            type        = "string"
          }
          onboardedDate = {
            description = "The employee onboarded date"
            example     = "2024-01-01"
            type        = "string"
          }
          phone = {
            description = "The employee phone"
            example     = "+51 970 123 456"
            type        = "string"
          }
          photoUrl = {
            description = "The employee photo URL"
            example     = "https://example.com/photo.jpg"
            type        = "string"
          }
          status = {
            description = "The employee status"
            enum        = ["Active", "Deactivated", "On_Leave", "Pending"]
            example     = "Active"
            type        = "string"
          }
          streetAddress = {
            description = "The employee street address"
            example     = "Av. Example 123"
            type        = "string"
          }
        }
        required = ["name", "lastName", "status", "phone", "gender", "nin", "nationality", "birthday", "contractStart", "contractEnd", "onboardedDate", "photoUrl", "city", "streetAddress", "country"]
        type     = "object"
      }
      UpdateEmployeeResponseDto = {
        properties = {
          data = {
            "$ref" = "#/components/schemas/EmployeeResponseDto"
          }
          message = {
            example = "The request was successful"
            type    = "string"
          }
          status = {
            example = 200
            type    = "number"
          }
          success = {
            example = true
            type    = "boolean"
          }
        }
        required = ["message", "status", "success", "data"]
        type     = "object"
      }
      UpdatePayrollMethodRequestDto = {
        properties = {
          accountNumber = {
            description = ""
            example     = ""
            type        = "string"
          }
          bankName = {
            description = ""
            example     = ""
            type        = "string"
          }
          country = {
            description = ""
            example     = ""
            type        = "string"
          }
          currency = {
            description = ""
            example     = ""
            type        = "string"
          }
          identifier = {
            description = ""
            example     = ""
            type        = "string"
          }
          owner = {
            description = "Nombre del titular de la cuenta"
            example     = "John Doe"
            type        = "string"
          }
          paymentDate = {
            description = ""
            example     = ""
            type        = "string"
          }
          routingNumber = {
            description = ""
            example     = ""
            type        = "string"
          }
          serviceName = {
            description = ""
            example     = ""
            type        = "string"
          }
          swiftCode = {
            description = ""
            example     = ""
            type        = "string"
          }
          type = {
            description = ""
            example     = ""
            type        = "string"
          }
        }
        required = ["type", "bankName", "owner", "accountNumber", "routingNumber", "swiftCode", "country", "serviceName", "identifier", "currency", "paymentDate"]
        type     = "object"
      }
      UpdatePositionRequestDto = {
        properties = {
          canBeHead = {
            description = "Whether this position can be assigned as a department head"
            example     = false
            type        = "boolean"
          }
          departmentId = {
            description = "The ID of the associated department"
            example     = "dep3r6urhf0000hms8mi8o2eut"
            type        = "string"
          }
          description = {
            description = "A brief description of the position"
            example     = "Responsible for developing and maintaining software solutions."
            type        = "string"
          }
          name = {
            description = "The name of the position"
            example     = "Software Engineer"
            type        = "string"
          }
        }
        required = ["name", "description", "departmentId"]
        type     = "object"
      }
      UpdatePositionResponseDto = {
        properties = {
          data = {
            "$ref" = "#/components/schemas/PositionResponseDto"
          }
          message = {
            example = "The request was successful"
            type    = "string"
          }
          status = {
            example = 200
            type    = "number"
          }
          success = {
            example = true
            type    = "boolean"
          }
        }
        required = ["message", "status", "success", "data"]
        type     = "object"
      }
      UpdateStageRequestDto = {
        type = "object"
      }
      UploadInvoiceRequestDto = {
        properties = {
          id = {
            description = "Payroll ID"
            type        = "string"
          }
          invoice = {
            description = "Invoice file"
            format      = "binary"
            type        = "string"
          }
        }
        required = ["id"]
        type     = "object"
      }
      UploadInvoiceResponseDto = {
        properties = {
          id = {
            description = "Payroll ID"
            type        = "string"
          }
          invoice = {
            description = "Invoice file"
            format      = "binary"
            type        = "string"
          }
        }
        required = ["id"]
        type     = "object"
      }
    }
  })
  content_type        = "application/vnd.oai.openapi.components+json"
  resource_group_name = azurerm_resource_group.res-0.name
  schema_id           = "6a1d9312b949c321249f10d2"
  depends_on = [
    azurerm_api_management_api.res-348,
  ]
}

resource "azurerm_api_management_api_schema" "res-635" {
  api_management_name = azurerm_api_management.res-1.name
  api_name            = "voycelink-payroll-api"
  components = jsonencode({
    schemas = {
      Agent-payrollPostRequest = {
        example       = "develop"
        x-apim-inline = true
      }
      Agent-rate-employeeId-GetRequest = {
        type          = "string"
        x-apim-inline = true
      }
      Agent-rate-employeeId-GetRequest-1 = {
        example       = "develop"
        x-apim-inline = true
      }
      Agent-rate-id-DeleteRequest = {
        type          = "string"
        x-apim-inline = true
      }
      Agent-rate-id-DeleteRequest-1 = {
        example       = "develop"
        x-apim-inline = true
      }
      Agent-rate-rateId-PatchRequest = {
        type          = "string"
        x-apim-inline = true
      }
      Agent-rate-rateId-PatchRequest-1 = {
        example       = "develop"
        x-apim-inline = true
      }
      Agent-ratePaginatedGetRequest = {
        example       = "employee-id-456"
        type          = "string"
        x-apim-inline = true
      }
      Agent-ratePaginatedGetRequest-1 = {
        example       = 1
        type          = "number"
        x-apim-inline = true
      }
      Agent-ratePaginatedGetRequest-2 = {
        example       = 10
        type          = "number"
        x-apim-inline = true
      }
      Agent-ratePaginatedGetRequest-3 = {
        example       = "develop"
        x-apim-inline = true
      }
      Agent-ratePostRequest = {
        example       = "develop"
        x-apim-inline = true
      }
      BonnusDto = {
        properties = {
          subtotal = {
            type = "number"
          }
        }
        required = ["subtotal"]
        type     = "object"
      }
      ChangeInfoDto = {
        properties = {
          approved = {
            "$ref" = "#/components/schemas/UserInfoDto"
          }
          edited = {
            "$ref" = "#/components/schemas/UserInfoDto"
          }
        }
        required = ["approved", "edited"]
        type     = "object"
      }
      ChangesApprovedDto = {
        properties = {
          date = {
            description = "Date of change"
            example     = "2025-08-03T02:31:55Z"
            format      = "date-time"
            type        = "string"
          }
          email = {
            description = "Email of employee"
            example     = "luisbastidas.1993@gmail.com"
            type        = "string"
          }
          id = {
            description = "Payroll ID"
            example     = "cmcc6n9lr0004caus8h5o3x3l"
            type        = "string"
          }
          name = {
            description = "Name of employee"
            example     = "Luis Bastidas"
            type        = "string"
          }
          photoUrl = {
            description = "Photo URL of employee"
            example     = "https://voycelinkdev.azureedge.net/public/users/cmcc6n9lr0004caus8h5o3x3l/profile-picture-7e95ad7b-0d36-456a-95d2-6eea9ae25ca5/6e5046a2-72a0-4680-81bc-46ddb24338f2.jpg"
            type        = "string"
          }
        }
        required = ["id", "name", "email", "photoUrl", "date"]
        type     = "object"
      }
      CreateAgentPayrollDto = {
        properties = {
          agentId = {
            description = "Unique identifier of the agent"
            example     = "agent-123"
            type        = "string"
          }
          employeeId = {
            description = "Unique identifier of the employee"
            example     = "employee-456"
            type        = "string"
          }
          paymentUnit = {
            description = "Unit of payment (e.g., hour, minute)"
            example     = "hour"
            type        = "string"
          }
          peridiocity = {
            description = "Periodicity of the payroll (e.g., monthly, weekly)"
            example     = "monthly"
            type        = "string"
          }
        }
        required = ["agentId", "employeeId", "peridiocity", "paymentUnit"]
        type     = "object"
      }
      CreateAgentRateDto = {
        properties = {
          agentId = {
            description = "Unique identifier of the agent"
            example     = "agent-123"
            type        = "string"
          }
          amount = {
            description = "Amount of the rate"
            example     = 150.5
            type        = "number"
          }
          channel = {
            description = "Channel where the agent provides service"
            example     = "voice"
            type        = "string"
          }
          currency = {
            description = "Currency of the rate"
            example     = "USD"
            type        = "string"
          }
          languageId = {
            description = "Identifier of the language"
            example     = 1
            type        = "number"
          }
          specialityId = {
            description = "Identifier of the speciality"
            example     = 3
            type        = "number"
          }
        }
        required = ["amount", "currency", "agentId", "languageId", "specialityId", "channel"]
        type     = "object"
      }
      CreateGroupPayrollDetailMinDto = {
        properties = {
          description = {
            description = "Optional description of the payroll detail"
            example     = "Monthly base salary"
            type        = "string"
          }
          subtotal = {
            description = "Subtotal for the payroll detail"
            example     = 1200.5
            type        = "number"
          }
          type = {
            description = "Type of payroll detail"
            enum        = ["additional_earnings", "bonnus", "paid_vacation"]
            example     = "bonnus"
            type        = "string"
          }
        }
        required = ["subtotal", "type"]
        type     = "object"
      }
      CreateGroupPayrollDetailRequestDto = {
        properties = {
          data = {
            description = "data"
            items = {
              "$ref" = "#/components/schemas/CreateGroupPayrollDetailMinDto"
            }
            type = "array"
          }
          payroll_id = {
            description = "Payroll id"
            example     = "cmd3gddf60007w3tsrs2wsbzm"
            type        = "string"
          }
          servicePayment = {
            description = "data"
            items = {
              "$ref" = "#/components/schemas/UpdateServicePaymentDto"
            }
            type = "array"
          }
        }
        required = ["payroll_id", "data", "servicePayment"]
        type     = "object"
      }
      CreateGroupPayrollDetailResponseListDto = {
        type = "object"
      }
      CreateOperationRequestDto = {
        properties = {
          employeeId = {
            description = "Employee ID"
            example     = "cmcnfmpfq000108js3xiwcq0k"
            type        = "string"
          }
          evidence = {
            description = "Evidence"
            example     = "data:image/jpeg;base64,/9j/4AAQSkZJRgABAQEAYABgAAD/2wBDAAMCAgMCAgMDAwMEAwMEBQgFBQQEBQoHBwYIDAoMDAsKCwsNDhIQDQ4RDgsLEBYQERMUFRUVDA8XGBYUGBIUFRT/2wBDAQMEBAUEBQkFBQkUDQsNFBQUFBQUFBQUFBQUFBQUFBQUFBQUFBQUFBQUFBQUFBQUFBQUFBQUFBQUFBQUFBQUFBT/wAARCAA6ADoDASIAAhEBAxEB/8QAHwAAAQUBAQEBAQEAAAAAAAAAAAECAwQFBgcICQoL/8QAtRAAAgEDAwIEAwUFBAQAAAF9AQIDAAQRBRIhMUEGE1FhByJxFDKBkaEII0KxwRVS0fAkM2JyggkKFhcYGRolJicoKSo0NTY3ODk6Q0RFRkdISUpTVFVWV1hZWmNkZWZnaGlqc3R1dnd4eXqDhIWGh4iJipKTlJWWl5iZmqKjpKWmp6ipqrKztLW2t7i5usLDxMXGx8jJytLT1NXW19jZ2uHi4+Tl5ufo6erx8vP09fb3+Pn6/8QAHwEAAwEBAQEBAQEBAQAAAAAAAAECAwQFBgcICQoL/8QAtREAAgECBAQDBAcFBAQAAQJ3AAECAxEEBSExBhJBUQdhcRMiMoEIFEKRobHBCSMzUvAVYnLRChYkNOEl8RcYGRomJygpKjU2Nzg5OkNERUZHSElKU1RVVldYWVpjZGVmZ2hpanN0dXZ3eHl6goOEhYaHiImKkpOUlZaXmJmaoqOkpaanqKmqsrO0tba3uLm6wsPExcbHyMnK0tPU1dbX2Nna4uPk5ebn6Onq8vP09fb3+Pn6/9oADAMBAAIRAxEAPwD9UicAmsXxh4y0LwH4fvNb8RavZ6HpFmm+4vb+ZYoox7sxx9B1PYVS+JXxE0L4U+Bda8XeJL5dP0TSbdrm5nIydo4CqP4nYkKq9SxA71+OeofH/wAN/t2fHwzfGz4gn4afC3SmMul+G4fM2yjPCNIqlElZRl5X5wSqKOwB9RfF/wD4LIeAfCt1PY+AfDGoeNXjyo1K6k/s+0J9UypkYdOqr1rzBv8AgrN8b5fEVjpcHwb00Xl7a/b7XTTDfPdXFttZvNjXILJtR23bcYUnpWZ+wl8EPAv7Sn7QviX4k3miaRo3w98MXS2nhrwquxVlZeYXlQktJsXEjM+d8knJIQrXrPxKCr/wWN+GuW4/4R3AI4z/AKNe/wCcfh6UxXK3wp/4LOeFNZvILL4g+CtQ8Mbm2HUtKm+3wKeOWQhJAPZQx6DFffXw6+J3hX4seGbXxD4R16z8QaPcDCXVlKHAburD7yMO6tgjnIr82P8Agpn8CPDnwn8deHfjl4c0vRbkTXyw+JvDVyIzBf7s/vWiPUSDdG7KAQWR8hstXiHiT4v+DP2QvixoPjn9m/x+dW0HXIo7jWfAd55zxWysA32eaQqEbG5guMyxFT94GiwXP2/DA9DnvS1578B/jT4e/aA+GWjeNvDUhNhqEX7y3kI821mBxJDKB0dGyPfqOCK9B3D1pDPzp/4KYeINW+MHxc+En7OWg3j2w8RXkep6q8Z5WPeyRsQOoRUnlwe6IfSt7/got8E/hR8L/wBjvULyz8D6PDq2jwWWjaJqCWyx3VvmWNA3mLhnIjV2O7OSM14T+0j8WvEHwq/4Knap4o0PwTefEHVdH0e3t7PRrPzDJtkslDSDYjthfNft/FXG/tyftjfEf47fBW28MeKPgtrHw60r+1YLr+1b77TskdEkCxYkhQZIYnrn5OlMR7P8GP8Agkx4A+InwR8DeJtT8R+JtC8VatpNvqF2bK4hMStMokACPGWACsBjd2rwPxX+w3pug/t1eFfgpF4312ay1bShenXJFT7ZABFcP5a4ONv7rH/Aq+hfBn/BRb4v+HfB+h6VZfsw+Irq0sbKC1hmja8KyokaoGXFqeCADwT7Zr528W/tXePtW/bo8KfFC5+D2rWXivTdM+xweDH+0fabmPyp08xcweZjEznIQ/doEfUOsf8ABHX4c6d4Q128HivxVrevR6fO9g1xcQJF9oEbGPcBHlhuAyMjjNU/+CTPwv8Ahv48+AeratqngrRdR8WWeq3Ol3uoXtqk8zwtHG6L84IUbZGTC4zt55NWv+HlXxqK4b9lfxKQeD/x+49CP+PWvmP9hv8Aaw8efATTfHdl4U+DurePrfVNWW7nWxafGnyAMvlNsgk5x67T8vSmB9IfsXLP+yn+298SP2fZJpD4W1pf7Y0FZHztKoJI8HuTAWRj1Jtx+P6R+Sp5PWvx5t/jt4q+M3/BRj4IeKfEXw6vvhpq4aPTTY3/AJwe5hJuB5v7yNCRiV16dq/YdUDKDlvzqRo/N/8Aakuh+z5/wUu+EfxOu28jw54ms10m9u24SNsNbOzHthZbds/7J9Dj1T/grN4Xk8S/sb6xdQJ5n9japY6i+3nCeYYSfymr0r9t79mOH9qL4H3/AIeh8uLxLYv9v0S4lO1VuVUjyyeySKWU+mQ3avzZ8D+Lvj/+13rUvwC8UfE/T/ALaTZDTbvRdagNvc6i0PymN9qlppRtBYF1GPmAPWmB+p37OPxG0rxL+zh8NvEVxqNvbxXfh+xMkk86oPMWFUcEnHIdWB+hr4q+I3i7QpP+CvPw71VNa046ZF4f8uS9F3GYUP2W9G0yA4DZOMZzkivn39in9jXwZ+0J4q8aeBfiT4k8SeH/ABl4RuWiOgWk0SIbdW8uQr5iMQUkBDADGHQ881qeLv2G/h1oP/BQLwd8FLa61p/B+r6QL64me8i+1+YIbh/lcRbcZhT+HoTQI/XbXPH2i6T4P1rxBDqVrd2ml2E19LJDOsgCRxlySVJ4wv6V8Sf8EcNDnj+B/jfxRcgq2veJZGTJyXEcKZI45+aRx/wE+lfMn7d37Fvw0/ZO8K6I/g/xV4puvFniC7FnZ6DcTxSedDjErNsjU4+ZEGQclx1wcU/EXiD47f8ABO228N+DdE+J2katNrdr53/CFWsBurjTppgC26MqSrGRyEZX+dhnbjmmB9EWt0P2iv8AgrdDeWDfbdA+GelNBJOpDRmaNHVlB9RcXLDj/nkfSv0gDbQBhjjjNfKf/BPH9lu9/Z1+FdzqXidS/wAQfFci6hrMkp3SwjBMduWPUrvdnP8AfduuBX1dtqRgy7hXy5+1x+wT4S/abaLX7S4bwh8QbNR9l8RWKcylcFFnQY3gY4cEOuBgkDFfUtMm4jYjg4oGfiJ8SPgH+1l8A/jJZ/EyXS9R8SeI9NCbfFfh+IX4vURSmblUXzGBTCN5q5YYyScZp65+19461f8Aa08K/Gq/+F96mv6LpH9myaKkdykNxP5M0fmgmPci5m3bMEjZjceo/cC4YrJFgkZPP60/+FPdsGmKx+IWn/DX9q/9qz4423xLHhXULDW43A0/VNZsxY6fpca/6sQJOOkZYsu1Xbdl+Wya/QP9lX/gnronwR8QDx7441d/iH8UZ3Mz6xeFnhtJDnc0Iclmk5P71/m54C19dOAqMQMHOMipl+6KAsNRSvbFPoopDP/Z"
            type        = "string"
          }
          minutes = {
            description = "Minutes"
            example     = "12"
            type        = "string"
          }
          origin = {
            description = "Origin"
            example     = "internal"
            type        = "string"
          }
          rates = {
            example = [{
              minutes = 30
              rateId  = "rate1"
              }, {
              minutes = 20
              rateId  = "rate2"
            }]
            items = {
              "$ref" = "#/components/schemas/RatesDto"
            }
            type = "array"
          }
        }
        required = ["employeeId", "minutes"]
        type     = "object"
      }
      CreateOperationResponseDto = {
        properties = {
          employeeId = {
            description = "Employee ID associated with the record"
            example     = "cmfcnwwdwô013b60rk5vn911"
            type        = "string"
          }
          evidence = {
            description = "Evidence file URL"
            example     = "https://azure.blobs.com/ipU_vceursM"
            type        = "string"
          }
          id = {
            description = "Unique ID of the record"
            example     = "cmfcs8rpb004w304xquk1tzo"
            type        = "string"
          }
          minutes = {
            description = "Total time in minutes"
            example     = 12
            type        = "number"
          }
          origin = {
            description = "Origin of the record"
            example     = "internal"
            type        = "string"
          }
          rateId = {
            description = "Rate ID associated with the record"
            example     = null
            type        = "string"
          }
          type = {
            description = "Type of record (e.g., general, specific)"
            example     = "general"
            type        = "string"
          }
        }
        required = ["id", "employeeId", "type", "minutes"]
        type     = "object"
      }
      CreatePaymentDetailRequestDto = {
        properties = {
          agent_id = {
            description = "Agent id"
            example     = "agent10"
            type        = "string"
          }
          call_id = {
            description = "Call id"
            example     = "call10"
            type        = "string"
          }
          channel = {
            description = "Channel"
            example     = "voice"
            type        = "string"
          }
          duration = {
            description = "Duration"
            example     = 10
            type        = "number"
          }
          language_id = {
            description = "Language id"
            example     = 1
            type        = "number"
          }
          speciality_id = {
            description = "Speciality id"
            example     = 1
            type        = "number"
          }
          timestamp = {
            description = "Timestamp"
            example     = "2025-10-06T08:17:03Z"
            format      = "date-time"
            type        = "string"
          }
        }
        required = ["call_id", "agent_id", "speciality_id", "duration", "channel", "language_id", "timestamp"]
        type     = "object"
      }
      CreatePayrollDetailRequestDto = {
        properties = {
          description = {
            description = "Description"
            example     = "Payment of services by payment date"
            type        = "string"
          }
          payroll_id = {
            description = "Payroll id"
            example     = "cmd3gddf60007w3tsrs2wsbzm"
            type        = "string"
          }
          subtotal = {
            description = "Subtotal"
            example     = 12
            type        = "number"
          }
          type = {
            description = "Type"
            example     = "deductions"
            type        = "string"
          }
        }
        required = ["payroll_id", "subtotal", "type"]
        type     = "object"
      }
      CreatePayrollDetailResponseDto = {
        properties = {
          audio_minute = {
            description = "Audio minute"
            example     = 0
            type        = "number"
          }
          createdAt = {
            description = "Created at"
            example     = "2025-07-23T15:32:33.845Z"
            type        = "string"
          }
          description = {
            description = "Description"
            example     = "cmdg4h3260000w31gzk7ngmly"
            type        = "string"
          }
          employeeId = {
            description = "Employee id"
            example     = "cmbiblhar0000w32kde87uwik"
            type        = "string"
          }
          id = {
            description = "Payroll Id"
            example     = "cmdg4h3260000w31gzk7ngmly"
            type        = "string"
          }
          paymentDate = {
            description = "Payment date"
            example     = "2025-07-15T05:00:00Z"
            type        = "string"
          }
          payroll_id = {
            description = "Payroll id"
            example     = "cmd3gddf60007w3tsrs2wsbzm"
            type        = "string"
          }
          rate_id = {
            description = "Rate id"
            example     = null
            type        = "string"
          }
          status = {
            description = "Status"
            example     = "closed"
            type        = "string"
          }
          subtotal = {
            description = "Subtotal"
            example     = 12
            type        = "number"
          }
          type = {
            description = "Type"
            example     = "service_payment"
            type        = "string"
          }
          type_payment = {
            description = "Type payment"
            example     = "hour"
            type        = "string"
          }
          updatedAt = {
            description = "Updated at"
            example     = "2025-07-23T15:32:34.878Z"
            type        = "string"
          }
          video_minute = {
            description = "Video minute"
            example     = 0
            type        = "number"
          }
        }
        type = "object"
      }
      CreatePayrollMethodRequestDto = {
        properties = {
          accountNumber = {
            description = ""
            example     = ""
            type        = "string"
          }
          bankName = {
            description = ""
            example     = ""
            type        = "string"
          }
          country = {
            description = ""
            example     = ""
            type        = "string"
          }
          currency = {
            description = ""
            example     = ""
            type        = "string"
          }
          employeeId = {
            description = ""
            example     = ""
            type        = "string"
          }
          identifier = {
            description = ""
            example     = ""
            type        = "string"
          }
          owner = {
            description = "Nombre del titular de la cuenta"
            example     = "John Doe"
            type        = "string"
          }
          paymentDate = {
            description = ""
            example     = ""
            type        = "string"
          }
          routingNumber = {
            description = ""
            example     = ""
            type        = "string"
          }
          serviceName = {
            description = ""
            example     = ""
            type        = "string"
          }
          swiftCode = {
            description = ""
            example     = ""
            type        = "string"
          }
          type = {
            description = ""
            example     = ""
            type        = "string"
          }
        }
        required = ["type", "owner", "bankName", "accountNumber", "routingNumber", "swiftCode", "country", "serviceName", "identifier", "currency", "paymentDate", "employeeId"]
        type     = "object"
      }
      CreatePayrollServiceRequestDto = {
        properties = {
          agentPaymentDetailId = {
            description = "Agent Payment Detail Id"
            example     = "cmcnfmpfq000108js3xiwcq0k"
            type        = "string"
          }
          employee_id = {
            description = "Employee id"
            example     = "cmcnfmpfq000108js3xiwcq0k"
            type        = "string"
          }
          peridiocity = {
            description = "Peridiocity"
            example     = "Monthly"
            type        = "string"
          }
          subtotal = {
            description = "Subtotal"
            example     = 10
            type        = "number"
          }
        }
        required = ["employee_id", "agentPaymentDetailId", "peridiocity", "subtotal"]
        type     = "object"
      }
      CreatePayrollTenantRequestDto = {
        properties = {
          currency = {
            description = "The currency"
            example     = "USD"
            type        = "string"
          }
          id = {
            description = "Payroll tenandId"
            example     = "cmb021mgg0003yjbhbe4kq9ay"
            type        = "string"
          }
          payUnit = {
            allOf = [{
              "$ref" = "#/components/schemas/payUnitType"
            }]
            description = "The pay unit"
          }
        }
        required = ["payUnit", "currency"]
        type     = "object"
      }
      CreatePayrollTenantResponseDto = {
        properties = {
          data = {
            items = {
              "$ref" = "#/components/schemas/PayrollTenantDto"
            }
            type = "array"
          }
          message = {
            example = "The request was successful"
            type    = "string"
          }
          status = {
            example = 200
            type    = "number"
          }
          success = {
            example = true
            type    = "boolean"
          }
        }
        required = ["data", "message", "status", "success"]
        type     = "object"
      }
      DeductionDetailDto = {
        properties = {
          description = {
            type = "string"
          }
          subtotal = {
            type = "number"
          }
        }
        required = ["subtotal", "description"]
        type     = "object"
      }
      DeductionsDto = {
        properties = {
          detail = {
            items = {
              "$ref" = "#/components/schemas/DeductionDetailDto"
            }
            type = "array"
          }
          subtotal = {
            type = "number"
          }
        }
        required = ["subtotal", "detail"]
        type     = "object"
      }
      GetInvoiceResponseDto = {
        properties = {
          id = {
            description = "Payroll ID"
            type        = "string"
          }
          invoice = {
            description = "Invoice file url"
            type        = "string"
          }
        }
        required = ["id"]
        type     = "object"
      }
      GetPayrollByDateResponseDto = {
        properties = {
          PayCycle = {
            type = "string"
          }
          amount = {
            type = "number"
          }
          id = {
            type = "string"
          }
          paymentDate = {
            format = "date-time"
            type   = "string"
          }
          status = {
            type = "string"
          }
        }
        required = ["PayCycle", "id", "paymentDate", "status", "amount"]
        type     = "object"
      }
      GetPayrollById = {
        properties = {
          paymentDate = {
            description = "Payment date"
            example     = "2025-09-10T05:00:00Z"
            format      = "date-time"
            type        = "string"
          }
          paymentUnit = {
            description = "minute"
            example     = "185.6"
            type        = "string"
          }
          periodicity = {
            description = "Periodicity"
            example     = "monthly"
            type        = "string"
          }
        }
        required = ["periodicity", "paymentUnit"]
        type     = "object"
      }
      InformationDto = {
        properties = {
          changes = {
            items = {
              "$ref" = "#/components/schemas/ChangeInfoDto"
            }
            type = "array"
          }
          payUnit = {
            type = "string"
          }
          paymentDate = {
            format = "date-time"
            type   = "string"
          }
          period = {
            type = "string"
          }
          status = {
            type = "string"
          }
          total = {
            type = "number"
          }
        }
        required = ["payUnit", "period", "paymentDate", "total", "status", "changes"]
        type     = "object"
      }
      Log-payroll-details-payrollId-GetRequest = {
        type          = "string"
        x-apim-inline = true
      }
      Log-payroll-details-payrollId-GetRequest-1 = {
        example       = "develop"
        x-apim-inline = true
      }
      Log-payroll-detailsClose-payrollId-GetRequest = {
        type          = "string"
        x-apim-inline = true
      }
      Log-payroll-detailsClose-payrollId-GetRequest-1 = {
        example       = "develop"
        x-apim-inline = true
      }
      OperationGetRequest = {
        example       = "2025-09-07"
        type          = "string"
        x-apim-inline = true
      }
      OperationGetRequest-1 = {
        example       = "2025-09-17"
        type          = "string"
        x-apim-inline = true
      }
      OperationGetRequest-2 = {
        example       = "Jose"
        type          = "string"
        x-apim-inline = true
      }
      OperationGetRequest-3 = {
        example       = "cmf5x9ay9002zpkvomhciplk4,cmf5x5hnb002wpkvonyn8hmqc"
        type          = "string"
        x-apim-inline = true
      }
      OperationGetRequest-4 = {
        example       = 0
        type          = "number"
        x-apim-inline = true
      }
      OperationGetRequest-5 = {
        example       = 10
        type          = "number"
        x-apim-inline = true
      }
      OperationGetRequest-6 = {
        example       = "external"
        type          = "string"
        x-apim-inline = true
      }
      OperationGetRequest-7 = {
        example       = "develop"
        x-apim-inline = true
      }
      OperationPostRequest = {
        example       = "develop"
        x-apim-inline = true
      }
      PaginatedPayrollResponseDto = {
        properties = {
          data = {
            items = {
              "$ref" = "#/components/schemas/PayrollListResponseDto"
            }
            type = "array"
          }
          message = {
            example = "The request was successful"
            type    = "string"
          }
          status = {
            example = 200
            type    = "number"
          }
          success = {
            example = true
            type    = "boolean"
          }
        }
        required = ["data", "message", "status", "success"]
        type     = "object"
      }
      Payment-detailPostRequest = {
        example       = "develop"
        x-apim-inline = true
      }
      Payroll-details-id-PutRequest = {
        type          = "string"
        x-apim-inline = true
      }
      Payroll-details-id-PutRequest-1 = {
        example       = "develop"
        x-apim-inline = true
      }
      Payroll-details-payrollId-Details-payrollDetailId-DeductionsDeleteRequest = {
        type          = "string"
        x-apim-inline = true
      }
      Payroll-details-payrollId-Details-payrollDetailId-DeductionsDeleteRequest-1 = {
        type          = "string"
        x-apim-inline = true
      }
      Payroll-details-payrollId-Details-payrollDetailId-DeductionsDeleteRequest-2 = {
        example       = "develop"
        x-apim-inline = true
      }
      Payroll-details-payrollId-GetRequest = {
        example       = "cmd3gddf60007w3tsrs2wsbzm"
        type          = "string"
        x-apim-inline = true
      }
      Payroll-details-payrollId-GetRequest-1 = {
        example       = "develop"
        x-apim-inline = true
      }
      Payroll-detailsGroupPostRequest = {
        example       = "develop"
        x-apim-inline = true
      }
      Payroll-detailsPostRequest = {
        example       = "develop"
        x-apim-inline = true
      }
      Payroll-method-employeeId-GetRequest = {
        type          = "string"
        x-apim-inline = true
      }
      Payroll-method-employeeId-GetRequest-1 = {
        example       = "develop"
        x-apim-inline = true
      }
      Payroll-method-payrollMethodId-PatchRequest = {
        type          = "string"
        x-apim-inline = true
      }
      Payroll-method-payrollMethodId-PatchRequest-1 = {
        example       = "develop"
        x-apim-inline = true
      }
      Payroll-methodPostRequest = {
        example       = "develop"
        x-apim-inline = true
      }
      Payroll-methodReportExcelGetRequest = {
        example       = "develop"
        x-apim-inline = true
      }
      Payroll-servicePostRequest = {
        example       = "develop"
        x-apim-inline = true
      }
      Payroll-tenantPostRequest = {
        example       = "develop"
        x-apim-inline = true
      }
      PayrollDetailDto = {
        properties = {
          bonnus = {
            "$ref" = "#/components/schemas/BonnusDto"
          }
          deductions = {
            "$ref" = "#/components/schemas/DeductionsDto"
          }
          information = {
            "$ref" = "#/components/schemas/InformationDto"
          }
          service_payment = {
            items = {
              "$ref" = "#/components/schemas/ServicePaymentDto"
            }
            type = "array"
          }
        }
        required = ["service_payment", "information", "deductions", "bonnus"]
        type     = "object"
      }
      PayrollDetailResponseDto = {
        properties = {
          data = {
            "$ref" = "#/components/schemas/PayrollDetailDto"
          }
          message = {
            example = "The request was successful"
            type    = "string"
          }
          status = {
            example = 200
            type    = "number"
          }
          success = {
            example = true
            type    = "boolean"
          }
        }
        required = ["data", "message", "status", "success"]
        type     = "object"
      }
      PayrollListResponseChangesDto = {
        properties = {
          approvedData = {
            "$ref" = "#/components/schemas/ChangesApprovedDto"
          }
          editClose = {
            "$ref" = "#/components/schemas/ChangesApprovedDto"
          }
        }
        required = ["approvedData", "editClose"]
        type     = "object"
      }
      PayrollListResponseCycleDto = {
        properties = {
          endDate = {
            description = "End date of cycle"
            example     = "2025-08-31T05:00:00Z"
            format      = "date-time"
            type        = "string"
          }
          startDate = {
            description = "Start date of cycle"
            example     = "2025-08-01T05:00:00Z"
            format      = "date-time"
            type        = "string"
          }
        }
        required = ["startDate", "endDate"]
        type     = "object"
      }
      PayrollListResponseDto = {
        properties = {
          changes = {
            description = "Changes"
            items = {
              "$ref" = "#/components/schemas/PayrollListResponseChangesDto"
            }
            type = "array"
          }
          cycle = {
            allOf = [{
              "$ref" = "#/components/schemas/PayrollListResponseCycleDto"
            }]
            description = "Cycle"
          }
          id = {
            description = "Payroll ID"
            example     = "cmdvqf8jg0002yjg0rngu1vs1"
            type        = "string"
          }
          invoice = {
            description = "Invoice file"
            example     = "af95c4ba-ec8e-4075-8fe6-4d499dc5c805.pdf"
            type        = "string"
          }
          paymentDate = {
            description = "Payment date"
            example     = "2025-09-10T05:00:00Z"
            format      = "date-time"
            type        = "string"
          }
          returnedInvoice = {
            description = "Invoice returned"
            example     = false
            type        = "boolean"
          }
          totalAmount = {
            description = "Total amount"
            example     = 185.6
            type        = "number"
          }
        }
        required = ["id", "paymentDate", "totalAmount", "returnedInvoice", "changes", "cycle"]
        type     = "object"
      }
      PayrollTenantDto = {
        properties = {
          createdAt = {
            example = "2025-06-26T20:16:36Z"
            type    = "string"
          }
          currency = {
            example = "USD"
            type    = "string"
          }
          id = {
            example = "cmcdtqo380000w3b8gg4hvb7r"
            type    = "string"
          }
          payUnit = {
            example = "hour"
            type    = "string"
          }
          status = {
            example = true
            type    = "boolean"
          }
          tenantId = {
            example = "develop"
            type    = "string"
          }
          updatedAt = {
            example = "2025-06-26T20:16:36Z"
            type    = "string"
          }
        }
        required = ["id", "tenantId", "payUnit", "currency", "status", "createdAt", "updatedAt"]
        type     = "object"
      }
      PayrollsAgent-id-GetRequest = {
        type          = "string"
        x-apim-inline = true
      }
      PayrollsAgent-id-GetRequest-1 = {
        example       = "develop"
        x-apim-inline = true
      }
      PayrollsAgentGetRequest = {
        example       = "develop"
        x-apim-inline = true
      }
      PayrollsApproved-id-PutRequest = {
        type          = "string"
        x-apim-inline = true
      }
      PayrollsApproved-id-PutRequest-1 = {
        example       = "develop"
        x-apim-inline = true
      }
      PayrollsClosed-id-PutRequest = {
        type          = "string"
        x-apim-inline = true
      }
      PayrollsClosed-id-PutRequest-1 = {
        example       = "develop"
        x-apim-inline = true
      }
      PayrollsDashboardGetRequest = {
        type          = "number"
        x-apim-inline = true
      }
      PayrollsDashboardGetRequest-1 = {
        type          = "number"
        x-apim-inline = true
      }
      PayrollsDashboardGetRequest-2 = {
        example       = "develop"
        x-apim-inline = true
      }
      PayrollsExternal-excel-templateGet200ApplicationVnd-openxmlformats-officedocument-spreadsheetml-sheetResponse = {
        format        = "binary"
        type          = "string"
        x-apim-inline = true
      }
      PayrollsExternal-excel-templateGetRequest = {
        example       = "develop"
        x-apim-inline = true
      }
      PayrollsGetRequest = {
        example       = "Jane"
        type          = "string"
        x-apim-inline = true
      }
      PayrollsGetRequest-1 = {
        example       = "employee-id-456"
        type          = "string"
        x-apim-inline = true
      }
      PayrollsGetRequest-2 = {
        example       = "hour"
        type          = "string"
        x-apim-inline = true
      }
      PayrollsGetRequest-3 = {
        example       = "in_progress"
        type          = "string"
        x-apim-inline = true
      }
      PayrollsGetRequest-4 = {
        example       = "1"
        type          = "number"
        x-apim-inline = true
      }
      PayrollsGetRequest-5 = {
        example       = "internal"
        type          = "string"
        x-apim-inline = true
      }
      PayrollsGetRequest-6 = {
        example       = 1
        type          = "number"
        x-apim-inline = true
      }
      PayrollsGetRequest-7 = {
        example       = 10
        type          = "number"
        x-apim-inline = true
      }
      PayrollsGetRequest-8 = {
        example       = ""
        type          = "string"
        x-apim-inline = true
      }
      PayrollsGetRequest-9 = {
        example       = "develop"
        x-apim-inline = true
      }
      PayrollsImportPutRequest = {
        example       = "develop"
        x-apim-inline = true
      }
      PayrollsInvoice-id-GetRequest = {
        type          = "string"
        x-apim-inline = true
      }
      PayrollsInvoice-id-GetRequest-1 = {
        example       = "develop"
        x-apim-inline = true
      }
      PayrollsPaid-id-PutRequest = {
        type          = "string"
        x-apim-inline = true
      }
      PayrollsPaid-id-PutRequest-1 = {
        example       = "develop"
        x-apim-inline = true
      }
      PayrollsPaidGetRequest = {
        example       = "1"
        type          = "number"
        x-apim-inline = true
      }
      PayrollsPaidGetRequest-1 = {
        example       = "2015"
        type          = "number"
        x-apim-inline = true
      }
      PayrollsPaidGetRequest-2 = {
        example       = 1
        type          = "number"
        x-apim-inline = true
      }
      PayrollsPaidGetRequest-3 = {
        example       = 10
        type          = "number"
        x-apim-inline = true
      }
      PayrollsPaidGetRequest-4 = {
        example       = "develop"
        x-apim-inline = true
      }
      PayrollsPay-exportGetRequest = {
        type          = "string"
        x-apim-inline = true
      }
      PayrollsPay-exportGetRequest-1 = {
        type          = "number"
        x-apim-inline = true
      }
      PayrollsPay-exportGetRequest-2 = {
        type          = "number"
        x-apim-inline = true
      }
      PayrollsPay-exportGetRequest-3 = {
        example       = "develop"
        x-apim-inline = true
      }
      PayrollsReturned-invoice-payrollId-PutRequest = {
        type          = "string"
        x-apim-inline = true
      }
      PayrollsReturned-invoice-payrollId-PutRequest-1 = {
        example       = "develop"
        x-apim-inline = true
      }
      PayrollsUpload-invoicePutRequest = {
        example       = "develop"
        x-apim-inline = true
      }
      RatesDto = {
        properties = {
          minutes = {
            example = 30
            type    = "number"
          }
          rateId = {
            example = "rateId123"
            type    = "string"
          }
        }
        required = ["rateId", "minutes"]
        type     = "object"
      }
      ServicePaymentDto = {
        properties = {
          audio_minute = {
            type = "number"
          }
          createdAt = {
            format = "date-time"
            type   = "string"
          }
          description = {
            type = "string"
          }
          employeeId = {
            type = "string"
          }
          id = {
            type = "string"
          }
          paymentDate = {
            format = "date-time"
            type   = "string"
          }
          payroll_id = {
            type = "string"
          }
          rate_id = {
            nullable = true
            type     = "string"
          }
          status = {
            type = "string"
          }
          subtotal = {
            type = "number"
          }
          type = {
            type = "string"
          }
          type_payment = {
            nullable = true
            type     = "string"
          }
          updatedAt = {
            format   = "date-time"
            nullable = true
            type     = "string"
          }
          video_minute = {
            type = "number"
          }
        }
        required = ["id", "description", "subtotal", "type", "paymentDate", "employeeId", "status", "audio_minute", "video_minute", "rate_id", "type_payment", "payroll_id", "createdAt", "updatedAt"]
        type     = "object"
      }
      UpdateAgentRateDto = {
        properties = {
          amount = {
            description = "Amount of the rate"
            example     = 150.5
            type        = "number"
          }
          channel = {
            description = "Channel where the agent provides service"
            example     = "voice"
            type        = "string"
          }
          languageId = {
            description = "Identifier of the language"
            example     = 1
            type        = "number"
          }
          specialityId = {
            description = "Identifier of the speciality"
            example     = 3
            type        = "number"
          }
        }
        required = ["amount", "languageId", "specialityId", "channel"]
        type     = "object"
      }
      UpdatePayrollDetailRequestDto = {
        properties = {
          payroll_id = {
            description = "Payroll tenandId"
            example     = "cmd3gddf60007w3tsrs2wsbzm"
            type        = "string"
          }
          subtotal = {
            description = "Payroll tenandId"
            example     = 12
            type        = "number"
          }
        }
        type = "object"
      }
      UpdatePayrollMethodRequestDto = {
        properties = {
          accountNumber = {
            description = ""
            example     = ""
            type        = "string"
          }
          bankName = {
            description = ""
            example     = ""
            type        = "string"
          }
          country = {
            description = ""
            example     = ""
            type        = "string"
          }
          currency = {
            description = ""
            example     = ""
            type        = "string"
          }
          identifier = {
            description = ""
            example     = ""
            type        = "string"
          }
          owner = {
            description = "Nombre del titular de la cuenta"
            example     = "John Doe"
            type        = "string"
          }
          paymentDate = {
            description = ""
            example     = ""
            type        = "string"
          }
          routingNumber = {
            description = ""
            example     = ""
            type        = "string"
          }
          serviceName = {
            description = ""
            example     = ""
            type        = "string"
          }
          swiftCode = {
            description = ""
            example     = ""
            type        = "string"
          }
          type = {
            description = ""
            example     = ""
            type        = "string"
          }
        }
        required = ["type", "bankName", "owner", "accountNumber", "routingNumber", "swiftCode", "country", "serviceName", "identifier", "currency", "paymentDate"]
        type     = "object"
      }
      UpdateServicePaymentDto = {
        properties = {
          duration = {
            description = "Duration in minutes"
            example     = 30
            type        = "number"
          }
          new_rate_id = {
            description = "New ID of rate"
            example     = "1"
            type        = "string"
          }
          rate_id = {
            description = "ID of rate"
            example     = "1"
            type        = "string"
          }
          update = {
            description = "true or false"
            example     = true
            type        = "boolean"
          }
        }
        required = ["rate_id", "duration", "update"]
        type     = "object"
      }
      UploadInvoiceRequestDto = {
        properties = {
          id = {
            description = "Payroll ID"
            type        = "string"
          }
          invoice = {
            description = "Invoice file"
            format      = "binary"
            type        = "string"
          }
        }
        required = ["id"]
        type     = "object"
      }
      UploadInvoiceResponseDto = {
        properties = {
          id = {
            description = "Payroll ID"
            type        = "string"
          }
          invoice = {
            description = "Invoice file"
            format      = "binary"
            type        = "string"
          }
        }
        required = ["id"]
        type     = "object"
      }
      UserInfoDto = {
        properties = {
          email = {
            type = "string"
          }
          id = {
            type = "string"
          }
          name = {
            type = "string"
          }
          photoUrl = {
            type = "string"
          }
        }
        required = ["id", "name", "email", "photoUrl"]
        type     = "object"
      }
      payUnitType = {
        enum = ["hour", "minute", "biweekly", "monthly"]
        type = "string"
      }
    }
  })
  content_type        = "application/vnd.oai.openapi.components+json"
  resource_group_name = azurerm_resource_group.res-0.name
  schema_id           = "68e37bd7fb4268067097258b"
  depends_on = [
    azurerm_api_management_api.res-562,
  ]
}

resource "azurerm_api_management_api_schema" "res-657" {
  api_management_name = azurerm_api_management.res-1.name
  api_name            = "voycelink-stage-api"
  components = jsonencode({
    schemas = {
      CreateIncidentRequestDto = {
        properties = {
          accountId = {
            example = "ACCT-45678"
            type    = "string"
          }
          actionToBeTaken = {
            example = "Upgrade firmware to latest version."
            type    = "string"
          }
          actionToPrevent = {
            example = "Scheduled monthly checks to avoid recurrence."
            type    = "string"
          }
          agentId = {
            example = "agent_12345"
            type    = "string"
          }
          agentResponse = {
            example = "Reset the router and checked system logs."
            type    = "string"
          }
          callId = {
            example = "CALL-98765"
            type    = "string"
          }
          callType = {
            example = "Technical Support"
            type    = "string"
          }
          clientName = {
            example = "Acme Corp"
            type    = "string"
          }
          complaintDescription = {
            example = "Customer experienced connectivity issues during the call."
            type    = "string"
          }
          complaintReceivedDate = {
            example = "2025-04-14T10:00:00Z"
            format  = "date-time"
            type    = "string"
          }
          incidentDate = {
            example = "2025-04-13T02:30:00Z"
            format  = "date-time"
            type    = "string"
          }
          qaId = {
            example = "qa_112233"
            type    = "string"
          }
          status = {
            example = "Open"
            type    = "string"
          }
        }
        required = ["clientName", "accountId", "callId", "callType", "agentId", "complaintReceivedDate", "incidentDate", "qaId", "complaintDescription", "status"]
        type     = "object"
      }
      Dashboard-incidentsBy-customerGetRequest = {
        example       = "2025-03-01"
        type          = "string"
        x-apim-inline = true
      }
      Dashboard-incidentsBy-customerGetRequest-1 = {
        example       = "2025-05-31"
        type          = "string"
        x-apim-inline = true
      }
      Dashboard-incidentsBy-customerGetRequest-2 = {
        example       = "develop"
        x-apim-inline = true
      }
      Dashboard-incidentsBy-typeGetRequest = {
        example       = "2025-03-01"
        type          = "string"
        x-apim-inline = true
      }
      Dashboard-incidentsBy-typeGetRequest-1 = {
        example       = "2025-05-31"
        type          = "string"
        x-apim-inline = true
      }
      Dashboard-incidentsBy-typeGetRequest-2 = {
        example       = "develop"
        x-apim-inline = true
      }
      Dashboard-incidentsCurrent-infoGetRequest = {
        example       = "develop"
        x-apim-inline = true
      }
      Dashboard-incidentsLast-months-infoGetRequest = {
        example       = "2025-03-01"
        type          = "string"
        x-apim-inline = true
      }
      Dashboard-incidentsLast-months-infoGetRequest-1 = {
        example       = "2025-05-31"
        type          = "string"
        x-apim-inline = true
      }
      Dashboard-incidentsLast-months-infoGetRequest-2 = {
        example       = "develop"
        x-apim-inline = true
      }
      GetIncidentResponseDto = {
        properties = {
          accountId = {
            type = "string"
          }
          accountName = {
            type = "string"
          }
          actionToBeTaken = {
            type = "string"
          }
          actionToPrevent = {
            type = "string"
          }
          agentCode = {
            type = "string"
          }
          agentId = {
            type = "string"
          }
          agentResponse = {
            type = "string"
          }
          callId = {
            type = "string"
          }
          callType = {
            type = "string"
          }
          clientName = {
            type = "string"
          }
          complaintDescription = {
            type = "string"
          }
          complaintReceivedDate = {
            format = "date-time"
            type   = "string"
          }
          createdAt = {
            format = "date-time"
            type   = "string"
          }
          customerName = {
            type = "string"
          }
          id = {
            type = "string"
          }
          incidentDate = {
            format = "date-time"
            type   = "string"
          }
          qaId = {
            type = "string"
          }
          status = {
            type = "string"
          }
          updatedAt = {
            format = "date-time"
            type   = "string"
          }
        }
        required = ["id", "clientName", "accountId", "callId", "callType", "agentId", "complaintReceivedDate", "incidentDate", "qaId", "complaintDescription", "status", "createdAt", "updatedAt"]
        type     = "object"
      }
      Incidents-id-DeleteRequest = {
        type          = "string"
        x-apim-inline = true
      }
      Incidents-id-DeleteRequest-1 = {
        example       = "develop"
        x-apim-inline = true
      }
      Incidents-id-GetRequest = {
        type          = "string"
        x-apim-inline = true
      }
      Incidents-id-GetRequest-1 = {
        example       = "develop"
        x-apim-inline = true
      }
      Incidents-id-PutRequest = {
        type          = "string"
        x-apim-inline = true
      }
      Incidents-id-PutRequest-1 = {
        example       = "develop"
        x-apim-inline = true
      }
      Incidents-id-StatusGet200ApplicationJsonResponse = {
        type          = "string"
        x-apim-inline = true
      }
      Incidents-id-StatusGetRequest = {
        type          = "string"
        x-apim-inline = true
      }
      Incidents-id-StatusGetRequest-1 = {
        example       = "develop"
        x-apim-inline = true
      }
      IncidentsGet200ApplicationJsonResponse = {
        allOf = [{
          "$ref" = "#/components/schemas/PaginatedDto"
        }]
        properties = {
          count = {
            example = 42
            type    = "number"
          }
          data = {
            items = {
              "$ref" = "#/components/schemas/GetIncidentResponseDto"
            }
            type = "array"
          }
          skip = {
            example = 0
            type    = "number"
          }
          take = {
            example = 10
            type    = "number"
          }
        }
        x-apim-inline = true
      }
      IncidentsGetRequest = {
        example       = 1
        type          = "number"
        x-apim-inline = true
      }
      IncidentsGetRequest-1 = {
        example       = 10
        type          = "number"
        x-apim-inline = true
      }
      IncidentsGetRequest-2 = {
        example       = "pending"
        type          = "string"
        x-apim-inline = true
      }
      IncidentsGetRequest-3 = {
        example       = "ac"
        type          = "string"
        x-apim-inline = true
      }
      IncidentsGetRequest-4 = {
        example       = "2025-04-16T12:00:00Z"
        format        = "date-time"
        type          = "string"
        x-apim-inline = true
      }
      IncidentsGetRequest-5 = {
        example       = "2025-04-16T12:00:00Z"
        format        = "date-time"
        type          = "string"
        x-apim-inline = true
      }
      IncidentsGetRequest-6 = {
        example       = "develop"
        x-apim-inline = true
      }
      IncidentsPostRequest = {
        example       = "develop"
        x-apim-inline = true
      }
      PaginatedDto = {
        properties = {
          count = {
            type = "number"
          }
          data = {
            items = {
              type = "array"
            }
            type = "array"
          }
          skip = {
            type = "number"
          }
          take = {
            type = "number"
          }
        }
        required = ["data", "count", "take", "skip"]
        type     = "object"
      }
      UpdateIncidentRequestDto = {
        properties = {
          accountId = {
            example = "ACCT-45678"
            type    = "string"
          }
          actionToBeTaken = {
            example = "Upgrade firmware to latest version."
            type    = "string"
          }
          actionToPrevent = {
            example = "Scheduled monthly checks to avoid recurrence."
            type    = "string"
          }
          agentId = {
            example = "agent_12345"
            type    = "string"
          }
          agentResponse = {
            example = "Reset the router and checked system logs."
            type    = "string"
          }
          callId = {
            example = "CALL-98765"
            type    = "string"
          }
          callType = {
            example = "Technical Support"
            type    = "string"
          }
          clientName = {
            example = "Acme Corp"
            type    = "string"
          }
          complaintDescription = {
            example = "Customer experienced connectivity issues during the call."
            type    = "string"
          }
          complaintReceivedDate = {
            example = "2025-04-14T10:00:00Z"
            format  = "date-time"
            type    = "string"
          }
          id = {
            example = "ckvl6t0g10001z8l68x8lq5m1"
            type    = "string"
          }
          incidentDate = {
            example = "2025-04-13T02:30:00Z"
            format  = "date-time"
            type    = "string"
          }
          qaId = {
            example = "qa_112233"
            type    = "string"
          }
          status = {
            example = "In Progress"
            type    = "string"
          }
        }
        type = "object"
      }
    }
  })
  content_type        = "application/vnd.oai.openapi.components+json"
  resource_group_name = azurerm_resource_group.res-0.name
  schema_id           = "68e37b78fb4268067097257a"
  depends_on = [
    azurerm_api_management_api.res-636,
  ]
}

resource "azurerm_api_management_api_schema" "res-663" {
  api_management_name = azurerm_api_management.res-1.name
  api_name            = "voycelink-sales-api"
  components = jsonencode({
    schemas = {
      AssignPhoneNumberRequestDto = {
        properties = {
          phoneNumber = {
            description = "The phone number to assign to the client"
            type        = "string"
          }
        }
        required = ["phoneNumber"]
        type     = "object"
      }
      Clients-clientId-PhonePostRequest = {
        type          = "string"
        x-apim-inline = true
      }
      Clients-clientId-PhonePostRequest-1 = {
        example       = "develop"
        x-apim-inline = true
      }
      ClientsPostRequest = {
        example       = "develop"
        x-apim-inline = true
      }
      CreateClientRequestDto = {
        properties = {
          id = {
            description = "The id of the client"
            type        = "string"
          }
        }
        required = ["id"]
        type     = "object"
      }
    }
  })
  content_type        = "application/vnd.oai.openapi.components+json"
  resource_group_name = azurerm_resource_group.res-0.name
  schema_id           = "6a1d930db949c321249f10cd"
  depends_on = [
    azurerm_api_management_api.res-658,
  ]
}

resource "azurerm_api_management_api_schema" "res-679" {
  api_management_name = azurerm_api_management.res-1.name
  api_name            = "voycelink-tenants-api"
  components = jsonencode({
    schemas = {
      CreateTenantConfigurationRequestDto = {
        properties = {
          currency = {
            description = "The currency"
            example     = "USD"
            type        = "string"
          }
          payUnit = {
            allOf = [{
              "$ref" = "#/components/schemas/payUnitType"
            }]
            description = "The pay unit"
          }
        }
        required = ["payUnit", "currency"]
        type     = "object"
      }
      CreateTenantConfigurationResponseDto = {
        properties = {
          data = {
            "$ref" = "#/components/schemas/TenantConfigurationResponseDto"
          }
          message = {
            example = "The request was successful"
            type    = "string"
          }
          status = {
            example = 201
            type    = "number"
          }
          success = {
            example = true
            type    = "boolean"
          }
        }
        required = ["data", "message", "status", "success"]
        type     = "object"
      }
      CreateTenantRequestDto = {
        properties = {
          id = {
            description = "The tenant id"
            example     = ""
            type        = "string"
          }
          name = {
            description = "The tenant name"
            example     = "tenant-name"
            type        = "string"
          }
        }
        required = ["id", "name"]
        type     = "object"
      }
      CustomerConfiguration = {
        type = "object"
      }
      ListTenantConfigurationResponseDto = {
        properties = {
          data = {
            "$ref" = "#/components/schemas/TenantConfigurationResponseDto"
          }
          message = {
            example = "The request was successful"
            type    = "string"
          }
          status = {
            example = 200
            type    = "number"
          }
          success = {
            example = true
            type    = "boolean"
          }
        }
        required = ["data", "message", "status", "success"]
        type     = "object"
      }
      TenantConfigurationResponseDto = {
        properties = {
          currency = {
            example = "USD"
            type    = "string"
          }
          id = {
            example = "cmayb0unc012yjH08zn4sf6g"
            type    = "string"
          }
          payUnit = {
            example = "minute"
            type    = "string"
          }
          tenantId = {
            example = "develop"
            type    = "string"
          }
        }
        required = ["id", "tenantId", "payUnit", "currency"]
        type     = "object"
      }
      Tenants-id-ActivatePutRequest = {
        type          = "string"
        x-apim-inline = true
      }
      Tenants-id-ActivatePutRequest-1 = {
        example       = "develop"
        x-apim-inline = true
      }
      TenantsConfigurationGetRequest = {
        example       = "develop"
        x-apim-inline = true
      }
      TenantsConfigurationPostRequest = {
        example       = "develop"
        x-apim-inline = true
      }
      TenantsCustomerConfiguration-customer_id-PutRequest = {
        type          = "string"
        x-apim-inline = true
      }
      TenantsCustomerConfiguration-customer_id-PutRequest-1 = {
        example       = "develop"
        x-apim-inline = true
      }
      TenantsCustomerConfigurationGetRequest = {
        example       = 1
        type          = "number"
        x-apim-inline = true
      }
      TenantsCustomerConfigurationGetRequest-1 = {
        example       = 10
        type          = "number"
        x-apim-inline = true
      }
      TenantsCustomerConfigurationGetRequest-2 = {
        example       = "develop"
        x-apim-inline = true
      }
      TenantsCustomerConfigurationPostRequest = {
        example       = "develop"
        x-apim-inline = true
      }
      TenantsPostRequest = {
        example       = "develop"
        x-apim-inline = true
      }
      UpdateConfigurationCustomerRequestDto = {
        properties = {
          payUnit = {
            allOf = [{
              "$ref" = "#/components/schemas/payUnitType"
            }]
            description = "The pay unit"
          }
        }
        required = ["payUnit"]
        type     = "object"
      }
      payUnitType = {
        enum = ["hour", "minute", "biweekly", "monthly"]
        type = "string"
      }
    }
  })
  content_type        = "application/vnd.oai.openapi.components+json"
  resource_group_name = azurerm_resource_group.res-0.name
  schema_id           = "6a1d930bb949c321249f10c8"
  depends_on = [
    azurerm_api_management_api.res-664,
  ]
}

