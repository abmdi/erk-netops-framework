from nornir import InitNornir
from nornir.plugins.tasks.networking import netmiko_send_command
from nornir.plugins.tasks.files import write_file
from datetime import datetime

def backup_configurations(task):
    # Send command to retrieve the running configuration
    result = task.run(task=netmiko_send_command, command_string="show running-config")
    
    # Format the filename with device name and current date
    filename = f"{task.host.name}_backup_{datetime.now().strftime('%Y%m%d')}.txt"
    
    # Write the configuration to a local file
    task.run(task=write_file, content=result.result, filename=f"./backups/{filename}")

def main():
    # Initialize Nornir
    nr = InitNornir(config_file="config.yaml")
    
    # Run the backup_configurations task on all devices
    nr.run(task=backup_configurations)

if __name__ == "__main__":
    main()