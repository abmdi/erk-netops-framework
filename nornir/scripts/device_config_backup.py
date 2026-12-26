python
from nornir import InitNornir
from nornir.plugins.tasks.networking import netmiko_send_command
from nornir.plugins.functions.text import print_result

def backup_config(task):
    # Send the command to retrieve the running configuration
    command = "show running-config"
    result = task.run(task=netmiko_send_command, command_string=command)
    
    # Write the configuration to a file named after the device host
    backup_filename = f"backups/{task.host}.txt"
    with open(backup_filename, 'w') as backup_file:
        backup_file.write(result.result)

def main():
    # Initialize Nornir with the default configuration
    nr = InitNornir(config_file="config.yaml")
    
    # Run the backup_config task on all devices
    result = nr.run(task=backup_config)
    
    # Print the result of the task execution
    print_result(result)

if __name__ == "__main__":
    main()
