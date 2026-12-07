python
from netmiko import ConnectHandler
from typing import List

def configure_cisco_router(ip: str, username: str, password: str, commands: List[str]) -> str:
    """
    Connect to a Cisco router and execute a list of configuration commands.

    :param ip: IP address of the Cisco router
    :param username: Username for SSH login
    :param password: Password for SSH login
    :param commands: List of commands to execute on the router
    :return: Output from the router after executing the commands
    """
    # Define the device parameters for Netmiko
    cisco_device = {
        'device_type': 'cisco_ios',
        'host': ip,
        'username': username,
        'password': password,
        'secret': password,  # Assuming enable secret is the same as login password
    }

    # Establish SSH connection to the device
    with ConnectHandler(**cisco_device) as net_connect:
        # Enter enable mode
        net_connect.enable()
        
        # Send configuration commands to the device
        output = net_connect.send_config_set(commands)
        
        # Save the configuration to NVRAM
        net_connect.save_config()
    
    return output

# Example usage
if __name__ == "__main__":
    router_ip = "192.168.1.1"
    router_username = "admin"
    router_password = "admin123"
    config_commands = [
        "interface GigabitEthernet0/1",
        "description Connected to LAN",
        "ip address 192.168.10.1 255.255.255.0",
        "no shutdown"
    ]

    # Execute configuration and print the result
    result = configure_cisco_router(router_ip, router_username, router_password, config_commands)
    print(result)
