system_health(){
    echo
    echo "memory usage"
    echo
    free -h
    echo
    echo "disk uasage"
    echo
    df -h
    echo
    uptime
}
service_management(){
echo
echo "1. Check SSH"
ps aux | grep "[s]sh"
echo
echo "2. Check Cron"
ps aux | grep cron
echo
echo "Show top processes"
top
}
ssh_monitoring(){
    echo
    echo "Show SSH Monitoring"
    cat /etc/ssh/ssh_config
    echo
    echo "Check SSH Process"
    ps aux | grep ssh
    echo
    echo "Enter hostname:"
    read host
    ping -c 4 $host
}
process_monitoring(){
    echo "process monitor"
    ps aux | head -15
}
cron_management(){
    echo "cron jobs"
    crontab -l
}
log_analysis(){
    echo " log analysis"
    dmesg | tail -10
}
environment_variables(){
    echo "environment variable"
    echo "USER=$USER"
    echo "HOME=$HOME"
    echo "PATH=$PATH"
}
generate_report(){
    echo "generating report...."
    {
        echo "server report"
        date
        echo
        free -h
        echo
        df -h
        echo
        uptime
        echo
        echo "USER=$USER"
    } > report.txt
    echo "report saved to report.txt"
}
while true
do
echo "enter choice
1 system health check
2 service management
3 ssh monitoring
4 process monitoring
5 cron management
6 log analysis
7 environment variables
8 generate report
9 exit"
read choice
if [ $choice -eq 1 ]
then
system_health
elif [ $choice -eq 2 ]
then
service_management
elif [ $choice -eq 3 ]
then
ssh_monitoring
elif [ $choice -eq 4 ]
then
process_monitoring
elif [ $choice -eq 5 ]
then
cron_management
elif [ $choice -eq 6 ]
then
log_analysis
elif [ $choice -eq 7 ]
then
environment_variables
elif [ $choice -eq 8 ]
then
generate_report
elif [ $choice -eq 9 ]
then
echo "Thankyou for using linux server management suite"
break
exit 0
else
echo "invalid choice"
fi
done





