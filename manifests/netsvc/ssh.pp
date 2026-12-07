# manifests/netsvc/sshd.pp
#

class netsvc::ssh {
  service {lookup('pocketprotector::netsvc::ssh::server::svcname'):
    ensure => 'running',
    enable => lookup('pocketprotector::netsvc::ssh::server::enable')
  }
}
