# Developing with DevContainers

## Prerequisites

- [Docker](https://www.docker.com/)
- [VSCode](https://code.visualstudio.com/) (optional)

## Getting Started

1. Clone the repository
2. Open the repository in VSCode
3. Follow prompts to open the repository as a [devcontainer](https://code.visualstudio.com/docs/remote/containers)
4. visit `http://localhost:5000` to view application
5. visit `http://localhost:5050` to access pgadmin - databse viewer

# Developing

## Prerequisites

- [Ruby v3.3.5](https://www.ruby-lang.org/en/)
- [NodeJS v22.9.0](https://nodejs.org/en/)
- [PostgreSQL v16](https://www.postgresql.org/)
- [asdf](https://asdf-vm.com/) (optional)
  - `.tool-versions` file included for asdf

## Getting Started

1. Clone the repository
2. Setup repository
   ```sh
   bin/setup
   ```
3. Start the development server
   ```sh
   bin/dev
   ```
4. visit `http://localhost:5000` to view application

# Features

Following the [usage scenarios](https://www.apply-for-teacher-training.service.gov.uk/api-docs/usage-scenarios) detailed on the Apply documentations.

- [ ] A successful application
  - [x] Provider retrieves the application 
  - [ ] The provider makes an offer
  - [ ] Confirm that the conditions are met
- [ ] When the candidate fails to meet their offer conditions
- [ ] Rejecting an application 
  - [ ] Get rejection codes 
  - [ ] Reject by codes
- [ ] Not listed
  - [ ] Confirm enrolment
  - [ ] Defer an offer
  - [ ] Confirm a deferred offer
  - [ ] Withdraw an application on behalf of the candidate
  - [ ] Interviews
    - [x] Create an interview
    - [ ] Update an interview
    - [x] Cancel an interview
  - [x] Create a Note

## API endpoint usage

- [x] GET /applications
- [ ] GET /applications/{application_id}
- [x] POST /applications/{application_id}/notes/create
- [ ] ~~POST /applications/{application_id}/confirm-enrolment~~
- [ ] ~~POST /applications/{application_id}/reject~~
- [ ] POST /applications/{application_id}/reject-by-codes
- [ ] POST /applications/{application_id}/withdraw
- [x] POST /applications/{application_id}/interviews/create
- [ ] POST /applications/{application_id}/interviews/{interview_id}/update
- [x] POST /applications/{application_id}/interviews/{interview_id}/cancel
- [ ] POST /applications/{application_id}/offer
- [ ] POST /applications/{application_id}/conditions-not-met
- [ ] POST /applications/{application_id}/confirm-conditions-met
- [ ] POST /applications/{application_id}/defer-offer
- [ ] POST /applications/{application_id}/confirm-deferred-offer
- [ ] GET /reference-data/a-and-as-level-subjects
- [ ] GET /reference-data/a-and-as-level-grades
- [ ] GET /reference-data/gcse-grades
- [ ] GET /reference-data/gcse-subjects
- [ ] GET /reference-data/rejection-reason-codes
- [x] POST /test-data/clear
- [x] POST /test-data/generate
- [ ] POST /reference/{reference_id}/success
- [ ] POST /reference/{reference_id}/failure
- [ ] ~~POST /test-data/regenerate~~
