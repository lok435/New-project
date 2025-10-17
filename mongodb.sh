#!/bin/bash
R="\e[31m"
G="\e[32m"
Y="\e[33m"
N="\e[0m"

TIMESTAMP=$(date)

TIMESTAMP=$(date)
LOGFILE="/tmp/$0-$TIMESTAMP.log"

echo "this script is started execution at : $TIMESTAMP" &>> $LOGFILE

VALIDATE(){
    if [ $1 -ne 0 ]
    then
        echo  -e "$2..$R failed $N"
    else
        echo -e "$2 .. $G success $N"
    fi
}

cp /root/Loknath/roboshop-shell-1/mongodb-org.repo /etc/yum.repos.d/mongodb-org.repo

VALIDATE $? "copying mongo-file"

mongod --version &>> LOGFILE
if [ $? -ne 0 ]
then
    yum install -y mongodb-org  &>> $LOGFILE
    VALIDATE $? "installation of mongodb"

else
    echo -e "$G Mongod is already installed $N"
fi

VALIDATE $? "installation of mongodb"

systemctl enable mongod &>> $LOGFILE

VALIDATE $? "enabling mongodb"

systemctl start mongod &>> $LOGFILE

VALIDATE $? "starting mongodb"

sed -i 's/127.0.0.1/0.0.0.0/g' /etc/mongod.conf &>> $LOGFILE

systemctl restart mongod &>> $LOGFILE

VALIDATE $? "restarting mongodb"