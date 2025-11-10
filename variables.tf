variable "ami_id" {
    type= string 
}

variable "instance_type" {
    type=string
    validation {
      condition = contains(["t3.micro", "t3.small","t3.medium"], var.instance_type)
      error_message="please choose from these instance_types=t3.micro or small or medium"
    }
  
}
variable "sg_ids" {
    type=list
  
}
variable "tags" {
    type= map
    default= {
     Name= "module-demo-instance"
     environment= "dev"
    }
}