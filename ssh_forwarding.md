# SSH Forwarding

## Diagram

```bash
----    ----    --------
|PC| => |VM| => |Server|
----    ----    --------

pc@192.168.101.130:22 => vm@192.168.101.145:22 => server@192.168.10.13:22
```

## SSH Jump

```bash
ssh -J vm@192.168.101.145 server@192.168.10.13
```

## SSHFS Jump

```bash
sshfs -o ProxyCommand="ssh -W %h:%p vm@192.168.101.145" server@192.168.10.13:/home/server/Desktop /home/vm/Desktop/LAN/SERVER
```

## Port Mapping on Localhost e.g., 3000

```bash
ssh -L 3000:192.168.10.13:3000 vm@192.168.101.145

# On localhost web browser
http://localhost:3000

# On localhost terminal
telnet localhost 3000

# On localhost terminal
ssh server@localhost -p 3000
```

## 1x Jump Box and 4x Backend Machines

```bash
Local System: 172.25.168.125/16
JumpBox: 172.25.90.231/16
Backend Machine 1: 172.16.0.69/24
Backend Machine 2: 172.16.0.71/24
Backend Machine 3: 172.16.0.72/24
Backend Machine 4: 172.16.0.73/24


#nvim ~/.ssh/config

# Jump box (publicly reachable)
Host jumpbox
    HostName 172.25.90.231
    User network
    IdentityFile ~/.ssh/id_ed25519

# Machine 1 (192.168.0.69)
Host node69
    HostName 192.168.0.69
    User network
    ProxyJump jumpbox
    LocalForward 3000 192.168.0.69:3000
    LocalForward 5000 192.168.0.69:5000

# Machine 2 (192.168.0.71)
Host node71
    HostName 192.168.0.71
    User network
    ProxyJump jumpbox
    LocalForward 3001 192.168.0.71:3000
    LocalForward 5001 192.168.0.71:5000

# Machine 3 (192.168.0.72)
Host node72
    HostName 192.168.0.72
    User network
    ProxyJump jumpbox
    LocalForward 3002 192.168.0.72:3000
    LocalForward 5002 192.168.0.72:5000

# Machine 4 (192.168.0.73)
Host node73
    HostName 192.168.0.73
    User network
    ProxyJump jumpbox
    LocalForward 3003 192.168.0.73:3000
    LocalForward 5003 192.168.0.73:5000




ssh -fN node69
ssh -fN node71
ssh -fN node72
ssh -fN node73


# Kill All sessions
ps aux | grep '[s]sh -fN'
pkill -f 'ssh -fN'



```
