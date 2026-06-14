# lsdap

lsdap is a set of programs used to manage, install and configure an LDAP domain, it also can add clients to a Domain. 
You can list, add, move and remove objects from the Domain.
You will also be able to connect to your client devices via AnyDesk and SSH, saving their passwords. This feature must be enabled if you want to use it.

![Showcase Image](assets/ldap_ls_example.png)

## Installation and Updates
To run this script, simply clone the repository (make sure you have git installed), make the file executable, and run it. Follow the on-screen prompts to successfully install lsdap."

```bash
cd
git clone https://github.com/cl0b3r/lsdap.git
cd lsdap
chmod +x set-up.sh
sudo ./set-up.sh 
```

To update LDAP, simply go to your repository directory and run the following command:
```bash
sudo ./update.sh
```

## Usage
Always use sudo to run the script, NEVER run it directaly as root, ALWAYS use sudo.
The syntax is very simple, you can always see it running `lsdap -h`.
Here is how to use it:

```bash
Usage: lsdap [option] [arguments]
     Options:
      -ls  [object]         List objects in LDAP domain. Object is optional.
      -new [object] [name]  Create a new object in LDAP domain. 
      -mv  [object] [name]  Move an object to another location in LDAP domain.
      -rm  [object] [name]  Delete an object from LDAP domain. 
      -ssh [host]           Configure SSH access for a user in LDAP domain.
      -menu                 Use lsdap using an interactive menu.
      -uninstall            Uninstall the lsdap features and all its data.
      -h                    Display this help message.

Object can be 'ou', 'user' or 'group'.
Host is always required.
```

## Usage via Menu
Run ```lsdap -menu``` to use all the features with an interactive Menu.

# [REALIZAR NUEVA IMAGEN WIP ]
![Menu Image](assets/menu.png)

## Global directory and configuration
The main folder for lsdap is /usr/local/share/lsdap, you can change your configuration editing data.conf.
In that folder you will find:
- bins (Folder who contains all the binaries who use lsdap)
- data.conf (main configuration file)
- file.ldif (This is the file where goes LDAP objects schemas)
- AnyDeskSSH  (Folder with scripts, and logs for SSH and AnyDesk connections) 

## Users and Groups
Every time you use lsdap to create a user or group, it is also created on your local machine; this is required for services like Samba for shared folders, if you use them.

In data.conf, there are two sections called "lastuid" and "lastgid". These options have a value of 5000 by default. lsdap will start with that uid/gid every time you create a new user or group. You can change it if you need to.

## SSH and Services
LSDAP also enables connections to your clients via SSH. All SSH and configuration and scripts are stored in the "logs" directory inside the main installation path. 

You can connect using either command-line arguments or the interactive menu. The following sections explain how these features work.

### Set up
To set up SSH, you should run `setup.sh` inside the "services" folder with `sudo`.
```bash
cd /usr/local/share/lsdap/services
sudo set-up.sh
```
After executing our script, you will have your getcr service enabled on your server.


### Get User Credentials "getcr.service"
There is a script in "services" called "getcr.sh". This script listens on port 45678 using `ncat` with SSL enabled to encrypt data transmission. 



If the incoming message starts with:
- ssh: It is saved to "ssh_hosts.logs"
- ad: It is saved to "ad_hosts.logs"
 
Otherwise, the message will be redirected to "error.log".

### Update IP-Hostname "ipupdater.service"
To connect to a client via SSH we can use IP or hostname, but we have a problem here, if our network is using DHCP the IP will change after some time, and we need an updated log with IPs and Hostnames to connect them succesfully.
For this reason i created a service in the client who store the IP and hostname in the Server every time it changes. 

Since you set up the client this service is up.

### SSH
During the client installation, a new local user called "sshuser" is created with a random secure password, along with the IP and hostname. This information is then sent to the server using `ncat`.


## DISCLAIMER
If you read my code, you will see unused parts of code that would be used for a remote AnyDesk connection. I tried to implement it, but we have a problem: screen forwarding is not possible on traditional servers without a desktop environment. I didn't find a solution for it, so I gave up and didn't implement the AnyDesk feature. Probably in the future, I will try again.
