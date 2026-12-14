# README

The idea here is to recreate the issues highlighted in 

- [Golang Issue 81199](https://github.com/golang/go/issues/81199)
- [Golang Issue 82536](https://github.com/golang/go/issues/82536)
- [Golang Issue 84037](https://github.com/golang/go/issues/84037)

<img src="./ss/sample-1.png" width="100%">Sample Report Image</img>

## Requirements

- Podman 
- Docker-Compose
- Rake (Host)

## Usage 

```
rake all
```

This will create a set of `pairings-x.yaml` files, each of which are docker/podman compose files,
where the client service is chosen one of the client-x docker images, and the server service is one 
of the server-x services, as defined in their respectively named subdirectories. 

It will then 'podman up' each of these pairing services. The client entrypoint will make an HTTPS 
call to the server, and write out some log files and exitstatus. 
These files are written out to `reports/{pairing-name}`, where pairing name is a shortening the server-client pairing.

The files are:

```
- client.log      -- stdout+stderr of the client HTTPS call.
- client_exit.log -- exitstatus of the client program.
- client_info.txt -- Information about the client, such as openssl version or Golang version.
- server_info.txt -- Information about the server
```

Extra files specific to OpenSSL s_server
```
- server_keys.log -- OpenSSL s_server -keylogfile
- server_msg.log  -- OpenSSL s_server -trace -msgfile
```

These collectively define the pairing report. 

```
rake summarize
```

This will generate a summary table of the results in `reports/index.html`.

The general idea is that we can test as many pairings of HTTPS servers different cryptography stacks as needed,
so long as the entrypoint scripts generate the necessary files.
It should be easy to add images, and re-run the test for a human to glance at the table of results. 

## SCRAP 

Design notes.
- We want maximum flexibility on:
  - The program that generates the certificate:
    - OpenSSL (most common)
    - Golang
  - The server program + cryptography stack
  - The client program + cryptography stack

We can get away with Docker/Podman intead of Vagrant because we won't be needing to test FIPS/non-FIPS related issues.
I don't think we need to do FIPS/non-FIPS host-guest combinations (yet).

```
server-x/
  - Dockerfile
  - Expose 443 HTTPS
client-x/
  - Some Golang version
  - Dockerfile
```

