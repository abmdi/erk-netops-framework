python
from nornir import InitNornir
from nornir.plugins.tasks.networking import netmiko_send_config
from nornir.plugins.tasks.data import load_yaml
from nornir.plugins.functions.text import print_result

def configure_vlan(task, vlan_id, vlan_name):
    """
    Configures a VLAN on the network device with the given VLAN ID and name.
    """
    # Define the VLAN configuration commands
    commands = [
        f"vlan {vlan_id}",
        f"name {vlan_name}"
    ]
    # Send configuration commands to the device
    task.run(task=netmiko_send_config, config_commands=commands)

def main():
    # Initialize Nornir with configuration from config.yaml
    nr = InitNornir(config_file="config.yaml")
    
    # Load VLAN data from vlans.yaml
    vlans = load_yaml(task=nr.run, file="vlans.yaml")
    
    # Iterate over each VLAN entry and apply configuration
    for vlan in vlans.result:
        vlan_id = vlan['id']
        vlan_name = vlan['name']
        # Run the configure_vlan task for each host in the inventory
        nr.run(task=configure_vlan, vlan_id=vlan_id, vlan_name=vlan_name)
    
    # Print the result of the execution
    print_result(nr)

if __name__ == "__main__":
    main()
