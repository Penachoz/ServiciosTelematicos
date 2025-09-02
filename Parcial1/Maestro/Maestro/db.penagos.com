$TTL    604800
@       IN      SOA     penagos.com. root.penagos.com. (
                              8         ; Serial
                         604800         ; Refresh
                          86400         ; Retry
                        2419200         ; Expire
                         604800 )       ; Negative Cache TTL
;
@       IN      NS      maestro.penagos.com.
@       IN      NS      esclavo.penagos.com.

maestro.penagos.com.  IN  A   192.168.50.3
esclavo.penagos.com.  IN  A   192.168.50.2
parcial               IN  A   192.168.50.3
cliente                  IN  A   192.168.50.4
server                IN  CNAME   parcial
mail                  IN  CNAME   parcial
www                   IN  CNAME   parcial