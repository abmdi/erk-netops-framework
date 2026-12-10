from nornir import InitNornir
from nornir_netmiko.tasks import netmiko_send_config
from nornir_utils.plugins.functions import print_result

def configure_vlan(task, vlan_id, vlan_name):
    """
    Configures a VLAN on a network device.

    :param task: Nornir task object
    :param vlan_id: VLAN ID to configure
    :param vlan_name: Name of the VLAN
    """
    # Prepare the VLAN configuration command
    config_commands = [
        f"vlan {vlan_id}",
        f"name {vlan_name}"
    ]
    
    # Send the configuration commands to the device
    task.run(task=netmiko_send_config, config_commands=config_commands)

def main():
    # Initialize Nornir with the default configuration
    nr = InitNornir(config_file="config.yaml")
    
    # Run the task to configure VLAN on all devices in the inventory
    result = nr.run(task=configure_vlan, vlan_id=10, vlan_name="Production")
    
    # Print the result of the VLAN configuration task
    print_result(result)

if __name__ == "__main__":
    main()