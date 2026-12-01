# Start ssh-agent, load key from 1password and add it to ssh-agent
function loadsshkey
    eval $(op signin --account pixel-combo.1password.com)
    op item get xo5tj3nxex65km7gdj5r4algni --fields=Private-Key --reveal | sed 's/\"//g' | sed '$d' | sed '1,1d' | ssh-add -
end
