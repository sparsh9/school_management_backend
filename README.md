# School Management Backend

A Ruby on Rails API-only application for managing schools, courses, batches,
and students with role-based access control.

---

##  Features

### User Roles
- **Admin**
    - Create schools
    - Create school admins
- **SchoolAdmin**
    - Manage courses and batches
    - Approve or reject student enrollments
    - Update student progress
- **Student**
    - Request enrollment in batches
    - View classmates and progress

---

##  Tech Stack

- Ruby 3.x
- Rails 7 (API-only)
- PostgreSQL
- JWT Authentication
- Pundit Authorization
- RSpec Testing

---

##  Setup Instructions

```bash
git clone <repository_url>
cd school_management_backend
bundle install
rails db:create db:migrate
rails s
