for package in $@
do
 if [ $package -ne 0 ]
 then
 echo "yum install $package -y"
 else 
 echo "$package is already installed"
 fi
done 