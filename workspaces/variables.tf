variable "project" {
    default = "Roboshop"
  
}

variable "instance_type" {
    type = map 
    default = {
        dev = "t3.micro"
        prod = "t3.small"
        uat = "t3.micro"
    }
  
}

variable "name" {
  type = list(string)
  default = ["backend", "database", "fronend"]
}