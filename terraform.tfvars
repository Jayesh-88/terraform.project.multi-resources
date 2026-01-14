#for creating multiple ec2 instances 
ec2_config = [ {
#ami id of sutable images
  ami = "ami-02b8269d5e85954ef"    #ubuntu        
  instance_type = "t3.micro"
} , {
#ami id of sutable images
    ami = "ami-00ca570c1b6d79f36"   #amazon
    instance_type = "t3.micro"
}]

ec2_map = {
  "ubuntu" = {
     ami = "ami-02b8269d5e85954ef"           
     instance_type = "t3.micro"
  },
  "amazon-linux" = {
     ami = "ami-00ca570c1b6d79f36"   
     instance_type = "t3.micro"
  }
}