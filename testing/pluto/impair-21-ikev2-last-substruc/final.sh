# east should explain why each was rejected
grep -v '^|' /tmp/pluto.log | grep -e 'proposal [0-9].*Last Substruc' -e 'followed by more data'
