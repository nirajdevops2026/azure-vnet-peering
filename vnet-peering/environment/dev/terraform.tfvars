rg = {
  rg-01 = {
    name     = "frontend-rg"
    location = "westcentralus"
  }
}
vnet = {
  vnet-01 = {
    name                = "frontend-vnet"
    location            = "westcentralus"
    resource_group_name = "frontend-rg"
    address_space       = ["192.168.1.0/24"]
  }
  vnet-02 = {
    name                = "frontend-vnet-02"
    location            = "westcentralus"
    resource_group_name = "frontend-rg"
    address_space       = ["192.168.2.0/24"]
  }
}

subnet = {
  subnet-01 = {
    name                 = "frontend-subnet"
    resource_group_name  = "frontend-rg"
    virtual_network_name = "frontend-vnet"
    address_prefixes     = ["192.168.1.0/27"]
  }
  subnet-02 = {
    name                 = "frontend-subnet-02"
    resource_group_name  = "frontend-rg"
    virtual_network_name = "frontend-vnet"
    address_prefixes     = ["192.168.1.32/27"]
  }
}

pip = {
  pip-01 = {
    name                = "frontend-pip"
    location            = "westcentralus"
    resource_group_name = "frontend-rg"
    allocation_method   = "Static"
    sku                 = "Standard"
  }
}

nic = {
  nic-01 = {
    name        = "frontend-nic"
    location    = "westcentralus"
    rg_name     = "frontend-rg"
    subnet_name = "frontend-subnet"
    vnet_name   = "frontend-vnet"
    pip_name    = "frontend-pip"

    ip_configuration = {
      name                          = "internal"
      subnet_id                     = "frontend-subnet"
      private_ip_address_allocation = "Dynamic"
      public_ip_address_id          = "frontend-pip"
    }
  }
}

nsg = {
  nsg-01 = {
    name                      = "frontend-nsg"
    location                  = "westcentralus"
    resource_group_name       = "frontend-rg"
    nic_name                  = "frontend-nic"
    network_security_group_id = "frontend-nsg"

    security_rule = {
      name                       = "allow-ssh"
      priority                   = 100
      direction                  = "Inbound"
      access                     = "Allow"
      protocol                   = "Tcp"
      source_port_range          = "*"
      destination_port_range     = 22
      source_address_prefix      = "*"
      destination_address_prefix = "*"
    }
  }
}

peering = {
  peering-01 = {
    name                         = "vnet1-to-vnet2"
    resource_group_name          = "frontend-rg"
    virtual_network_name         = "frontend-vnet"
    remote_virtual_network_id    = "frontend-vnet-02"
    allow_virtual_network_access = true
    allow_forwarded_traffic      = true

  }
}

peering-02 = {
  peering-02 = {
    name                         = "vnet2-to-vnet1"
    resource_group_name          = "frontend-rg"
    virtual_network_name         = "frontend-vnet-02"
    remote_virtual_network_id    = "frontend-vnet"
    allow_virtual_network_access = true
    allow_forwarded_traffic      = true
  }
}

vm = {
  linux-vm01 = {
    name                = "frontend-vm-01"
    location            = "westcentralus"
    resource_group_name = "frontend-rg"
    size                = "Standard_D2s_v3"
    nic_name            = "frontend-nic"
    priority            = "Spot"
    eviction_policy = "Deallocate"
    network_interface_ids = "frontend-nic"
    admin_username        = "azureuser"
    admin_password        = "123@niraj"

    disable_password_authentication = false

    os_disk = {
      caching              = "ReadWrite"
      storage_account_type = "Standard_LRS"
    }

    source_image_reference = {
      publisher = "Canonical"
      offer     = "ubuntu-24_04-lts"
      sku       = "server"
      version   = "latest"
    }
  }
}
