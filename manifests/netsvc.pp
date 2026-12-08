# manifests/netsvc.pp
#
# network services
#

class pocketprotector::netsvc {
  include pocketprotector::netsvc::apache
  include pocketprotector::netsvc::freeradius
  if lookup('pocketprotector::netsvc::nginx', undef, 'deep', false) {
    include pocketprotector::netsvc::nginx
  }
  include pocketprotector::netsvc::ntp
  include pocketprotector::netsvc::ssh
}
