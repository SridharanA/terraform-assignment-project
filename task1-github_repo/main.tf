# To setup a github repository using terraform

# Steps:
# step 1 -> to setup github provider
provider "github" {
  token = var.github_token
}

# step 2 -> to setup github repo resource
resource "github_repository" "repo" {
  name        = "github-repo-using-terraform-upload-csv"
  description = "This is a sample github repo created using terraform to upload csv file"

  visibility = "public"

  auto_init = true  # Creates initial main branch + README
}

# step 3 -> upload a file and commit
resource "github_repository_file" "people_csv" {
  repository          = github_repository.repo.name
  branch              = "main"
  file                = "people-100.csv"
  content             = "Index,User Id,First Name,Last Name,Sex,Email,Phone,Date of birth,Job Title\n1,88F7B33d2bcf9f5,Shelby,Terrell,Male,elijah57@example.net,001-084-906-7849x73518,1945-10-26,Games developer\n2,f90cD3E76f1A9b9,Phillip,Summers,Female,bethany14@example.com,214.112.6044x4913,1910-03-24,Phytotherapist\n3,DbeAb8CcdfeFC2c,Kristine,Travis,Male,bthompson@example.com,277.609.7938,1992-07-02,Homeopath\n4,A31Bee3c201ef58,Yesenia,Martinez,Male,kaitlinkaiser@example.com,584.094.6111,2017-08-03,Market researcher\n5,1bA7A3dc874da3c,Lori,Todd,Male,buchananmanuel@example.net,689-207-3558x7233,1938-12-01,Veterinary surgeon\n6,bfDD7CDEF5D865B,Erin,Day,Male,tconner@example.org,001-171-649-9856x5553,2015-10-28,Waste management officer\n7,bE9EEf34cB72AF7,Katherine,Buck,Female,conniecowan@example.com,+1-773-151-6685x49162,1989-01-22,Intelligence analyst\n8,2EFC6A4e77FaEaC,Ricardo,Hinton,Male,wyattbishop@example.com,001-447-699-7998x88612,1924-03-26,Hydrogeologist\n9,baDcC4DeefD8dEB,Dave,Farrell,Male,nmccann@example.net,603-428-2429x27392,2018-10-06,Lawyer"
  commit_message      = "Add 1 file(people-100.csv) via Terraform"
  commit_author       = "Terraform User"
  commit_email        = "sridharan.a2022cse@sece.ac.in"
  overwrite_on_create = true
  autocreate_branch   = true
}