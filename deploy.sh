# Deploy Sensor-Files via esprimo und docker.citysensor.de 
# 2023-12-17  rxf
#

# set -x

LINUX='esprimo'
path="/home/rxf/Projekte/Sensors"
name=readin

rsync -avn --exclude=node_modules --exclude=.git --exclude=deploy.sh --exclude=TRANSFERE --exclude=INFLUXSERVER --exclude=data --exclude=log --exclude=.idea --exclude=.vscode --exclude=docs ./ $LINUX:$path/$name
exit 0

ssh $LINUX  "cd $path/$name; 
    ./build_and_copy.sh localhost;
    docker tag $name docker.citysensor.de/$name;
    docker push docker.citysensor.de/$name;"

exit 0