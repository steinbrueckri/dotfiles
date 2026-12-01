function tsh-login --description "Log in to Teleport with credentials and OTP from 1Password"
    set -l item puplqwf6crrpaogvtlcdwl4gwa
    set -l vault Employee

    set -l proxy teleport.userlike.com

    # Skip 1Password entirely while the local session is still valid.
    # tsh status exits non-zero when not logged in or when the certificate expired.
    if tsh status --proxy=$proxy >/dev/null 2>&1
        tsh status --proxy=$proxy
        return 0
    end

    # Exported only for the lifetime of this function, so expect can read them
    # from its environment and the secrets never show up in the process list.
    set -lx TSH_LOGIN_PROXY $proxy
    set -lx TSH_LOGIN_USER (op read "op://$vault/$item/username")
    or return 1
    set -lx TSH_LOGIN_PASSWORD (op read "op://$vault/$item/password")
    or return 1
    # Fetch the OTP last so it is as fresh as possible when tsh asks for it.
    set -lx TSH_LOGIN_OTP (op item get $item --vault $vault --otp)
    or return 1

    # tsh insists on a terminal for the password prompt, so piping the
    # credentials into stdin does not work. expect answers the prompts instead.
    expect -c '
        set timeout 60
        spawn -noecho tsh login --proxy=$env(TSH_LOGIN_PROXY) --user=$env(TSH_LOGIN_USER) --auth=local --mfa-mode=otp
        expect {
            -re "Enter password\[^\n\]*:" { send -- "$env(TSH_LOGIN_PASSWORD)\r"; exp_continue }
            -re "OTP code\[^\n\]*:" { send -- "$env(TSH_LOGIN_OTP)\r"; exp_continue }
            timeout { puts stderr "tsh-login: timed out waiting for tsh"; exit 1 }
            eof
        }
        # Pass the exit status of tsh on to the caller.
        lassign [wait] pid spawn_id os_error status
        exit $status
    '
end
