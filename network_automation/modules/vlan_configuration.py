python
from nornir import InitNornir
from nornir.core.task import Task, Result
from nornir_netmiko.tasks import netmiko_send_config

def configure_vlan(task: Task, vlan_id: int, vlan_name: str) -> Result:
    """
    Configures a VLAN on a Cisco device using Nornir and Netmiko.
    
    :param task: Nornir task instance
    :param vlan_id: VLAN ID to be configured
    :param vlan_name: Name for the VLAN
    :return: Result of the configuration command
    """
    # Define the VLAN configuration commands
    commands = [
        f"vlan {vlan_id}",
        f"name {vlan_name}"
    ]
    
    # Send configuration commands to the device
    result = task.run(
        task=netmiko_send_config,
        config_commands=commands
    )
    
    # Return the result of the configuration
    return Result(
        host=task.host,
        result=f"Configured VLAN {vlan_id} with name {vlan_name}",
        changed=result.changed
    )

if __name__ == "__main__":
    # Initialize Nornir with the configuration file
    nr = InitNornir(config_file="config.yaml")
    
    # Run the configure_vlan task for each host
    result = nr.run(
        task=configure_vlan,
        vlan_id=10,  # Example VLAN ID
        vlan_name="Engineering"  # Example VLAN Name
    )
    
    # Print the results of the VLAN configuration
    print(result)
