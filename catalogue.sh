#!/bin/bash
R="\e[31m"
G="\e[32m"
Y="\e[33m"
N="\e[0m"

echo "This script is started execution at : $TIMESTAMP" &>> $LOGFILE
TIMESTAMP=$(date)
LOGFILE="/tmp/$0-$TIMESTAMP.log"
VALIDATE(){
    if [ $1 -ne 0 ]
    then
        echo -e "$R $2 .. failed$N"
    else
        echo -e "$G $2 .. success$N"
    fi
}

dnf module disable nodejs -y &>> $LOGFILE
VALIDATE $? "disabling nodejs"

dnf module enable nodejs:18 -y &>> $LOGFILE
VALIDATE $? "enabling nodejs"

dnf install nodejs -y &>> $LOGFILE
VALIDATE $? "installing nodejs"

useradd roboshop &>> $LOGFILE
VALIDATE $? "creating user"

mkdir /app &>> $LOGFILE
VALIDATE $? "creating directory"

curl -o /tmp/catalogue.zip https://roboshop-builds.s3.amazonaws.com/catalogue.zip &>> $LOGFILE
VALIDATE $? "download link"

unzip /tmp/catalogue.zip &>> $LOGFILE
VALIDATE $? "unzip the catalouge"

cd /app

npm install  &>> $LOGFILE
VALIDATE $? "installing npm"

cp .catalogue.service /etc/systemd/system/catalogue.service &>> $LOGFILE
VALIDATE $? "copying files"

systemctl daemon-reload &>> $LOGFILE
VALIDATE $? "daemon reload"

systemctl enable catalogue &>> $LOGFILE
VALIDATE $? "enabling catalouge"


systemctl start catalogue &>> $LOGFILE
VALIDATE $? "starting catalouge"

cp /root/Loknath/roboshop-shell-1/mongodb-org.repo /etc/yum.repos.d/mongodb-org.repo  
VALIDATE $? "copying"

dnf install mongodb-org-shell -y
VALIDATE $? "installing mongodb client"

 mongo --host 13.60.6.53 </app/schema/catalogue.js
 VALIDATE $? "loading catalog data into mongodb"