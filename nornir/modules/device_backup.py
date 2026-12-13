import logging
from nornir import InitNornir
from nornir.plugins.tasks.networking import netmiko_send_command
from nornir.plugins.tasks.files import write_file

# Initialize logging
logging.basicConfig(level=logging.INFO)
logger = logging.getLogger(__name__)

def backup_device_configuration(task):
    """
    This task retrieves the running configuration from a network device
    and saves it to a local file.
    """
    # Send command to get the running configuration
    result = task.run(task=netmiko_send_command, command_string="show running-config")
    
    # Define the backup file path based on the device name
    backup_file_path = f"backups/{task.host.name}_running_config.txt"
    
    # Write the configuration to the file
    task.run(task=write_file, filename=backup_file_path, content=result.result)
    
    # Log the backup operation
    logger.info(f"Configuration backup complete for {task.host.name}")

def main():
    """
    Main function to initiate Nornir and run the backup task.
    """
    # Initialize Nornir with default configuration file
    nr = InitNornir(config_file="config.yaml")
    
    # Run the backup task on all devices in the inventory
    nr.run(task=backup_device_configuration)

if __name__ == "__main__":
    main()