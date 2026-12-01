function ssh_agent_init
    # ssh-agent sockets can be attached to a ssh daemon process
    # or an ssh-agent process.
    set -l AGENTFOUND 0

    # Try current environment first
    if sshagent_testsocket ;
        set AGENTFOUND 1
    end

    # Search /tmp for reusable agents before starting a new one
    if [ $AGENTFOUND = 0 ];
        for agentsocket in (sshagent_findsockets)
            if [ $AGENTFOUND != 0 ] ;
                break
            end

            if sshagent_testsocket $agentsocket ;
                set AGENTFOUND 1
            end
        end
    end

    # Start a new agent if none was found
    if [ $AGENTFOUND = 0 ] ;
        echo need to start a new agent
        eval (ssh-agent -c)
    end
end
