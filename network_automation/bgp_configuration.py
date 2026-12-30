from nornir import InitNornir
from nornir.core.task import Task, Result
from nornir_netmiko.tasks import netmiko_send_config
from typing import List

def configure_bgp(task: Task, bgp_as: int, neighbors: List[str]) -> Result:
    """
    Configure BGP on the network device.

    :param task: Nornir Task instance
    :param bgp_as: Autonomous System number for BGP
    :param neighbors: List of BGP neighbor IP addresses
    :return: Result of configuration task
    """
    # Prepare BGP configuration commands
    commands = [f"router bgp {bgp_as}"]
    for neighbor in neighbors:
        commands.append(f"neighbor {neighbor} remote-as {bgp_as}")

    # Send configuration commands to the device
    result = task.run(
        task=netmiko_send_config,
        config_commands=commands
    )

    return Result(
        host=task.host,
        result=f"BGP configuration applied on {task.host.name}"
    )

def main():
    # Initialize Nornir with the default configuration
    nr = InitNornir(config_file="config.yaml")

    # Define BGP Autonomous System number and neighbors
    bgp_as = 65000
    neighbors = ["192.0.2.1", "192.0.2.2"]

    # Run the BGP configuration task on all devices in the inventory
    result = nr.run(
        task=configure_bgp,
        bgp_as=bgp_as,
        neighbors=neighbors
    )

    # Print the result of the task
    for host, host_result in result.items():
        print(f"{host}: {host_result.result}")

if __name__ == "__main__":
    main()