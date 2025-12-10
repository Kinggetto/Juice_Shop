# Windows Command Promp
**The Windows Command Prompt (CMD) offers a range of useful commands for managing files, directories, networks, and system settings. Here are some of the most frequently used and valuable commands:**
## File & Directory Management commands:

1. dir: Lists files and directories within the current directory.
    
        dir

2. cd: Changes the current directory.

        cd [directory_name]

        cd ..  # Go up one level

3. mkdir or md: Creates a new directory.

        mkdir NewFolder

        md Newfolder

4. rmdiror rd: Removes an empty directory.

        
        rmdir OldFolder

5. copy: Copies one or more files.

        copy file.txt C:\NewLocation


Note: To copy files across systems using the Command Prompt in Windows, you can utilize the copyor xcopycommands, specifying the network path to the target machine.

    copy C:\local_path\local_file.txt \\target_machine_name_or_IP\c$\destination_path\destination_file.txt

Replace C:\local_path\local_file.txt with the full path to the file on your local machine.

Replace \\target_machine_name_or_IP with the hostname or IP address of the remote computer.

c$refers to the C drive on the remote machine. You can substitute this with d$, e$, etc., for other drives. 

Replace destination_path\destination_file.txt with the desired path and filename on the remote machine.

Example:
        copy C:\Users\windows_8\Desktop\hackme.docx \\192.168.1.11\c$
         \\target_machine_name_or_IP\c$\destination_path\destination_file.txt


6. del: Delete one or more files.

    del unwanted_file.txt

7. ren: Renames a file or directory.

    ren oldname.txt newname.txt

8. type: Displays the content of a text file.

    type document.txt

## Network & System Information commands:
1. ipconfig: Displays IP configuration information for network adapters.

        ipconfig /all

2. ping: Tests network connectivity to a specified host.

        ping google.com

3. tracert: Traces the route that packets take to reach a network destination.

        tracert google.com

4. netstat: Displays active network connections, listening ports, and other network statistics.

        netstat -an

5. systeminfo: Displays detailed system information.

        systeminfo

## System Utilities:

1. tasklist: Displays a list of currently running processes

        tasklist

2. taskkill: Terminates one or more running processes.

        taskkill /pid [process_id]
        
        taskkill /im [image_name.exe]

3. chkdsk: Checks a disk for errors and attempts to repair them.

        chkdsk C: /f

4. sfc /scannow: Scans for and repairs corrupted Windows system files.

        sfc /scannow

5. cls: Clears the Command Prompt screen

        cls

6. help: Provides information about CMD commands.

        help dir

7. exit: Closes the Command Prompt window.

        exit


