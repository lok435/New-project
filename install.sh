for package in $@
do
    yum list installed $package
    if [ $? -ne 0 ]
    then 
     echo "installing $package"
     yum install $package -y
    else 
    echo "$package is already installed"
    fi
done 