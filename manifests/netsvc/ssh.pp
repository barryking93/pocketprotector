# manifests/netsvc/sshd.pp
#

class pocketprotector::netsvc::ssh {

  file {
    '/etc/ssh/sshd_config':
      content => template('pocketprotector/netsvc/ssh/sshd_config.erb'),
      mode    => '0644',
      notify  => Service[lookup('pocketprotector::netsvc::ssh::server::svcname')],
  }

  service {lookup('pocketprotector::netsvc::ssh::server::svcname'):
    ensure => 'running',
    enable => lookup('pocketprotector::netsvc::ssh::server::enable')
  }
}
