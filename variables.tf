variable "ec2_config" {
  type = list(object({
    ami = string
    instance_type = string
  }))
}

 variable "ec2_map" {
#key = value means objects which includes ami and instance_type
    type = map(object({
      ami = string
      instance_type = string
    }))
 }