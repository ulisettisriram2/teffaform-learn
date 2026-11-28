variable "ingress_values" {
    default = {
        ssh = {
            port_no = 22
            cidr_blocks = ["0.0.0.0/0"]
            descriptio = "ssh protocol"

        }
        http = {
            port_no = 80
            cidr_blocks = ["0.0.0.0/0"]
            description = "http protocol"
        }

    }
}