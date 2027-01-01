from nornir import InitNornir
from nornir.core.filter import F
from nornir.plugins.tasks.networking import netmiko_send_config

def configure_devices(task):
    # Example configuration commands to send to the device
    config_commands = [
        "interface GigabitEthernet0/1",
        "description Configured by Nornir",
        "ip address 192.168.1.1 255.255.255.0",
        "no shutdown"
    ]
    # Send configuration commands to the device
    task.run(task=netmiko_send_config, config_commands=config_commands)

def main():
    # Initialize Nornir with the default configuration
    nr = InitNornir(config_file="config.yaml")
    
    # Filter devices based on specific criteria, e.g., by role or group
    devices = nr.filter(F(groups__contains="network_devices"))
    
    # Run the configuration task on the filtered devices
    result = devices.run(task=configure_devices)
    
    # Print the result of the task for verification
    print(result)

if __name__ == "__main__":
    main()