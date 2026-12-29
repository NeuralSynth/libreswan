# valid Last Substruc; should work

ipsec whack --impair none
../../guestbin/libreswan-up-down.sh west --up -I 192.0.1.254 192.0.2.254

# proposal: unknown value

ipsec whack --impair none
ipsec whack --impair revival
ipsec whack --impair emitting
ipsec whack --impair v2_proposal_last_substruc:1
../../guestbin/libreswan-up-down.sh west --down -I 192.0.1.254 192.0.2.254

# proposal: first proposal claims to be the last

ipsec whack --impair none
ipsec whack --impair revival
ipsec whack --impair emitting
ipsec whack --impair v2_proposal_last_substruc:0
../../guestbin/libreswan-up-down.sh west --down -I 192.0.1.254 192.0.2.254

# transform: unknown value

ipsec whack --impair none
ipsec whack --impair revival
ipsec whack --impair emitting
ipsec whack --impair v2_transform_last_substruc:1
../../guestbin/libreswan-up-down.sh west --down -I 192.0.1.254 192.0.2.254

# transform: first transform claims to be the last

ipsec whack --impair none
ipsec whack --impair revival
ipsec whack --impair emitting
ipsec whack --impair v2_transform_last_substruc:0
../../guestbin/libreswan-up-down.sh west --down -I 192.0.1.254 192.0.2.254

# transform: last transform claims there are more

ipsec whack --impair none
ipsec whack --impair revival
ipsec whack --impair emitting
ipsec whack --impair v2_transform_last_substruc:3
../../guestbin/libreswan-up-down.sh west --down -I 192.0.1.254 192.0.2.254

echo done
