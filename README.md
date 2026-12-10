# pocketprotector

A framework for managing infrastructure services using the puppet programming language.  It is designed to be an all-on-one solution to manage multiple server environments.

Pocketprotector is meant to be deployed through a related control repository, which we call a "pocket."  A pocket contains users, server names, and other relevant business logic for a specific multi-server site or environment.  An example pocket for QA is deployed at <https://github.com/barryking93/pocket-qa>

# WARNING:

**This is an alpha product under active development.  Expect breaking changes.**

# VISION:

- full stack support for rhel/centos/opensuse/sles/ubuntu(LTS)
- as much of possible config coming from yaml
- sane, but customizeable defaults for services/configs

# PROGRESS:

Now tracked in github here:  <https://github.com/barryking93/pocketprotector/issues>

# HOWTO:

## Server

Server deployment takes several steps, which are laid out here in order:

### initial package deployment 

#### Debian

[to do]

#### Ubuntu

[to do]

#### SuSE

`` PVER=$(grep -o -P '(?<=VERSION_ID=").*(?=\.)' /etc/os-release) ; wget http://yum.puppet.com/puppet-release-sles-$``{PVER}.noarch.rpm ; rpm -Uvh puppet-release-sles-${PVER}.noarch.rpm ; zypper install puppet-agent

### initial code deployment (UNIVERSAL)

create /etc/puppetlabs/r10k/r10k.yaml:

```
# The location to use for storing cached Git repos
:cachedir: '/var/cache/r10k'

# A list of git repositories to create
:sources:
  # This will clone the git repository and instantiate an environment per
  # branch in /etc/puppetlabs/code/environments
  :my-pocket:
    remote: 'yourpockethere'
    basedir: '/etc/puppetlabs/code/environments'
```

Use r10k to deploy your code.

```
 # r10k deploy environment -p
```

generate keys

## Client

### bootstrap client 

#### SuSE

```
PVER=$(grep -o -P '(?<=VERSION_ID=").*(?=\.)' /etc/os-release)
wget http://yum.puppet.com/puppet-release-sles-${PVER}.noarch.rpm
rpm -Uvh puppet-release-sles-${PVER}.noarch.rpm
zypper install puppet-agent
```

answer 'always' or 'a' when it prompts you about accepting the key

#### Ubuntu

```
# PVER=$(grep VERSION_CODENAME /etc/os-release | sed 's/.*=//g')
# wget https://apt.puppet.com/puppet8-release-${PVER}.deb
# dpkg -i puppet8-release-${PVER}.deb
# apt update;apt -y install puppet-agent r10k
# puppetserver gem install hiera-eyaml
```
