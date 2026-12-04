python
from nornir import InitNornir
from nornir.core.task import Task, Result
from nornir_netmiko import netmiko_send_config

def configure_ospf(task: Task, ospf_process_id: int, ospf_networks: list, area: int) -> Result:
    """
    Configures OSPF on a network device using provided parameters.

    :param task: Nornir task object
    :param ospf_process_id: OSPF process ID to be configured
    :param ospf_networks: List of networks to include in OSPF
    :param area: OSPF area to assign networks to
    :return: Result object with the status of the task
    """
    # Create OSPF configuration commands
    config_commands = [
        f"router ospf {ospf_process_id}"
    ]

    # Add network commands for each network in ospf_networks
    for network in ospf_networks:
        config_commands.append(f"network {network} area {area}")

    # Send configuration commands to the device
    result = task.run(
        task=netmiko_send_config,
        config_commands=config_commands
    )

    # Return the result of the configuration task
    return Result(
        host=task.host,
        result=f"Configured OSPF on {task.host}"
    )

def main():
    # Initialize Nornir
    nr = InitNornir(config_file="config.yaml")

    # Define OSPF configuration parameters
    ospf_process_id = 1
    ospf_networks = ["10.0.0.0 0.0.0.255", "192.168.1.0 0.0.0.255"]
    area = 0

    # Run the configuration task
    results = nr.run(
        task=configure_ospf,
        ospf_process_id=ospf_process_id,
        ospf_networks=ospf_networks,
        area=area
    )

    # Print the results
    for host, result in results.items():
        print(f"{host}: {result[1].result}")

if __name__ == "__main__":
    main()
