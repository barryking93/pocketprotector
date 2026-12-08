# manifests/roles.pp
#

class pocketprotector::roles {
  #
  # see if roles exist, see if any are assigned, then parse the assignments
  #
  if lookup('pocketprotector::roles',undef,'deep',false) {
    if lookup('pocketprotector::roles::assigned',undef,'deep',false) {
      lookup('pocketprotector::roles::assigned', 'strategy' => 'deep', 'merge_hash_arrays' => true).each | String $rolename | {
        lookup("pocketprotector::roles.${rolename}", 'strategy' => 'deep', 'merge_hash_arrays' => true).each | String $roletype, Hash $roletypehash | {
          case $roletype {
            'accounts': {
              pocketprotector::accounts::parse{"pocketprotector::roles.${rolename}.accounts":}
            }
            'cron': {
              pocketprotector::cron::parse{"pocketprotector::roles.${rolename}.cron":}
            }
            'exec': {
              pocketprotector::exec::parse{"pocketprotector::roles.${rolename}.exec":}
            }
            'files': {
              pocketprotector::files::parse{"pocketprotector::roles.${rolename}.files":}
            }
            'groups': {
              pocketprotector::groups::parse{"pocketprotector::roles.${rolename}.groups":}
            }
            'includes': {
              include lookup("pocketprotector::roles.${rolename}.includes", Array[String], 'unique', [])
            }
            'mount': {
              pocketprotector::files::parse{"pocketprotector::roles.${rolename}.mount":}
            }
            'repositories': {
              pocketprotector::packages::repositories::parse{"pocketprotector::roles.${rolename}.repositories":}
            }
            'packages': {
              pocketprotector::packages::parse{"pocketprotector::roles.${rolename}.packages":}
            }
            'templates': {
              pocketprotector::files::templates::parse{"pocketprotector::roles.${rolename}.templates":}
            }
            'services':{
              pocketprotector::services::parse{"pocketprotector::roles.${rolename}.services":}
            }
            default: {}
          }
        }
      }
    } else {
      #notify{"pocketprotector::roles no roles assigned":}
    }
  }
}
