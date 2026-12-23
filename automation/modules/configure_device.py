from netmiko import ConnectHandler

def configure_device(device_params, config_commands):
    """
    Connect to a network device and apply configuration commands.

    :param device_params: Dictionary containing device connection parameters
    :param config_commands: List of configuration commands to apply
    :return: Dictionary containing the result of the configuration
    """
    try:
        # Establish SSH connection to the device
        with ConnectHandler(**device_params) as net_connect:
            # Send configuration commands
            output = net_connect.send_config_set(config_commands)
            # Verify if the configuration was successful
            verification_result = net_connect.send_command('show running-config')
            
        return {
            'status': 'success',
            'output': output,
            'verification': verification_result
        }
    except Exception as e:
        # Handle exceptions and return an error status
        return {
            'status': 'error',
            'message': str(e)
        }
        
# Example usage
if __name__ == "__main__":
    device = {
        'device_type': 'cisco_ios',
        'host': '192.168.1.1',
        'username': 'admin',
        'password': 'password',
        'secret': 'secret',  # Enable password if needed
    }
    commands = [
        'interface GigabitEthernet0/1',
        'description Configured by Netmiko',
        'no shutdown'
    ]
    
    result = configure_device(device, commands)
    print(result)