 
#1779173418
sudo apt-get update && sudo apt-get upgrade -y
#1779173727
sudo apt-get install git g++ make libevent-dev libssl-dev -y
#1779173758
wget https://golang.google.cn/dl/go1.21.6.linux-amd64.tar.gz
#1779173776
ls
#1779173783
sudo tar -C /usr/local -xzf go1.21.6.linux-amd64.tar.gz
#1779173788
ls
#1779173799
cd /sur/local
#1779173803
cd /usr/local
#1779173805
ls
#1779173815
cd go
#1779173816
ls
#1779173818
cd ..
#1779173821
cd
#1779173822
ls
#1779173829
rm go1.21.6.linux-amd64.tar.gz 
#1779173830
ls
#1779173841
vim ~/.bashrc
#1779173855
echo "export PATH=\$PATH:/usr/local/go/bin" >> ~/.bashrc
#1779173860
echo "export GOPATH=\$HOME/gopath" >> ~/.bashrc
#1779173865
echo "export PATH=\$PATH:\$GOPATH/bin" >> ~/.bashrc
#1779173872
source ~/.bashrc
#1779173874
go -v
#1779173880
go version
#1779173911
sudo apt-get install coturn -y
#1779174257
sudo nano /etc/turnserver.conf
#1779174584
sudo
#1779174591
su
#1779174856
sudo nano /etc/turnserver.conf
#1779174903
su
#1779174920
sudo turnadmin -a -u webrtc -p 123456 -r webrtc-dyb
#1779174940
sudo systemctl start coturn
#1779174944
sudo systemctl enable coturn
#1779174968
cd $GOPATH
#1779174972
ls
#1779174977
mkdir -p $GOPATH/src/github.com/pion
#1779174978
ls
#1779174979
cd 
#1779174982
cd gopath/
#1779174982
ls
#1779174984
cd src/
#1779174984
ls
#1779174992
cd
#1779174993
cd $GOPATH/src/github.com/pion
#1779175006
git clone https://github.com/pion/collider.git
#1779175026
git clone https://github.com/pion/collider.gitcsaa
#1779175045
git clone https://github.com/pion/collide
#1779175086
git clone https://github.com/pion/collider.git
#1779175759
ls
#1779175762
cd collider/
#1779175763
ls
#1779175764
cd..
#1779175765
cd ..
#1779175766
ks
#1779175767
ls
#1779176053
unzip main.zip 
#1779176056
sudo apt-get install unzip -y 
#1779176060
unzip sudo apt-get install unzip -y 
#1779176063
unzip main.zip 
#1779176080
ls
#1779176082
cd 
#1779176087
cd gopath/src/github.com/pion/
#1779176088
ls
#1779176090
unzip main.zip 
#1779176197
cd
#1779176205
ls
#1779176208
cd gopath/src/github.com/
#1779176210
cd ..
#1779176219
rm -rf github.com/
#1779176226
cd
#1779176232
rm -rf gopath/
#1779176246
mkdir collider
#1779176247
cd collider/
#1779176258
git clone https://github.com/webrtc/apprtc.git
#1779176487
cd
#1779176494
rm -rf collider/
#1779176503
sudo apt-get install -y apt-transport-https ca-certificates curl gnupg-agent software-properties-common
#1779176519
curl -fsSL https://download.docker.com/linux/ubuntu/gpg | sudo apt-key add -
#1779176528
sudo add-apt-repository "deb [arch=amd64] https://download.docker.com/linux/ubuntu $(lsb_release -cs) stable"
#1779176543
sudo apt-get update
#1779176550
sudo apt-get install -y docker-ce docker-ce-cli containerd.io
#1779176671
curl -fsSL https://download.docker.com/linux/ubuntu/gpg | sudo apt-key add -
#1779176676
cd
#1779176677
ls
#1779176684
rm -rf Documents/
#1779176688
mkdir temp
#1779176690
ls
#1779176715
sudo apt-get install -y docker-ce docker-ce-cli containerd.io
#1779176791
sudo add-apt-repository "deb [arch=amd64] https://mirrors.aliyun.com/docker-ce/linux/ubuntu $(lsb_release -cs) stable"
#1779176801
sudo apt-get update
#1779176808
sudo apt-get install -y docker-ce docker-ce-cli containerd.io
#1779176871
sudo docker run hello-world
#1779176990
sudo systemctl daemon-reload
#1779176997
sudo systemctl restart docker
#1779177001
sudo docker info
#1779177072
sudo docker run hello-world
#1779177107
sudo mkdir -p /etc/docker
#1779177113
sudo tee /etc/docker/daemon.json <<-'EOF'
{
  "registry-mirrors": [
    "https://mirror.ccs.tencentyun.com",
    "https://registry.docker-cn.com",
    "https://hub-mirror.c.163.com"
  ]
}
EOF

#1779177118
sudo systemctl daemon-reload
#1779177123
sudo systemctl restart docker
#1779177129
sudo docker info
#1779177135
sudo docker run hello-world
#1779177181
sudo docker run -d --net=host --name webrtc-server piasy/apprtc-server
#1779177250
ls
#1779177254
cd Documents/
#1779177254
ls
#1779177256
cd trae_projects/
#1779177257
ls
#1779177258
cd temp/
#1779177259
ls
#1779177262
cd
#1779177266
cd temp/
#1779177267
ls
#1779177268
cd ..
#1779177271
rm -rf temp
#1779177320
sudo apt-get install -y nginx certbot python3-certbot-nginx
#1779177349
sudo nano /etc/nginx/sites-available/default
#1779177489
fg
#1779177533
sudo nginx -t
#1779177539
sudo systemctl reload nginx
#1779177546
sudo certbot --nginx -d webrtc-dyb -d www.webrtc-dyb
#1779177641
sudo nano /etc/nginx/sites-available/default
#1779177665
sudo nginx -t
#1779177668
sudo systemctl reload nginx
#1779177671
sudo certbot --nginx -d webrtc-dyb -d www.webrtc-dyb
#1779177684
sudo nano /etc/nginx/sites-available/default
#1779177778
sudo certbot --nginx -d webrtc-dyb.online -d www.webrtc-dyb.online
#1779177845
sudo nginx -t
#1779177848
sudo systemctl reload nginx
#1779177961
sudo docker logs webrtc-server
#1779177972
sudo docker port webrtc-server
#1779177993
sudo docker ps -a
#1779178010
sudo docker rm webrtc-server
#1779178018
sudo docker run -d --net=host --name webrtc-server piasy/apprtc-server
#1779178024
sudo docker ps -a
#1779178035
sudo docker port webrtc-server
#1779178044
sudo docker ps -a
#1779178046
sudo docker port webrtc-server
#1779178097
sudo docker logs webrtc-server
#1779178161
sudo systemctl stop coturn
#1779178168
sudo systemctl disable coturn
#1779178176
sudo docker rm -f webrtc-server
#1779178184
sudo docker run -d   -p 8080:8080   -p 3478:3478   -p 3478:3478/udp   -p 5349:5349   -p 5349:5349/udp   -p 49152-49160:49152-49160   -p 49152-49160:49152-49160/udp   --name webrtc-server   piasy/apprtc-server
#1779178193
sudo docker logs webrtc-server
#1779178412
nano /etc/nginx/conf.d/default.conf
#1779178430
sudo nano /etc/nginx/sites-available/default
#1779178523
sudo docker logs webrtc-server
#1779178528
sudo nginx -t
#1779178534
sudo systemctl reload nginx
#1779178655
sudo docker exec -it webrtc-server /bin/bash
#1779178753
sudo docker restart webrtc-server
#1779178832
nano /etc/nginx/conf.d/default.conf
#1779178853
sudo nano /etc/nginx/sites-available/default
#1779179062
sudo nginx -t
#1779179107
sudo nano /etc/nginx/sites-available/default
#1779179138
sudo nginx -t
#1779179218
> /etc/nginx/sites-available/default
#1779179224
truncate -s 0 /etc/nginx/sites-available/default
#1779179238
sudo truncate -s 0 /etc/nginx/sites-available/default
#1779179242
sudo nano /etc/nginx/sites-available/default
#1779179284
sudo nginx -t
#1779179307
sudo ls -l /etc/letsencrypt/live/
#1779179318
sudo ls -l /etc/letsencrypt/live/webrtc-dyb/
#1779179342
sudo ls -l /etc/letsencrypt/live/
#1779179352
sudo ls -l /etc/letsencrypt/live/webrtc-dyb.omline/
#1779179355
sudo ls -l /etc/letsencrypt/live/webrtc-dyb.online/
#1779179363
sudo nano /etc/nginx/sites-available/default
#1779179406
sudo nginx -t
#1779179415
sudo nano /etc/nginx/sites-available/defaultsudo systemctl reload nginx
#1779179427
sudo systemctl reload nginx
#1779179640
sudo docker exec -it webrtc-server /bin/bash
#1779179887
sudo docker restart webrtc-server
#1779179994
sudo docker exec -it webrtc-server /bin/bash
#1779180641
sudo docker logs webrtc-server
#1779180793
sudo nano /etc/nginx/sites-available/default
#1779180838
sudo echo -n > /etc/nginx/sites-available/default
#1779180847
echo -n > /etc/nginx/sites-available/default
#1779180866
sudo nano /etc/nginx/sites-available/default
#1779180930
sudo nano /etc/nginx/sites-available/defa
#1779180937
sudo nano /etc/nginx/sites-available/default
#1779181154
sudo nginx -t
#1779181159
sudo systemctl reload nginx
#1779181498
docker stop $(docker ps -aq)
#1779181502
sudo systemctl stop docker docker.socket containerd
#1779181513
sudo apt purge docker-ce docker-ce-cli containerd.io docker-buildx-plugin docker-compose-plugin -y
#1779181528
sudo rm -rf /var/lib/docker
#1779181538
sudo rm -rf /var/lib/containerd
#1779181538
sudo rm -rf /etc/docker
#1779181547
sudo rm -f /var/run/docker.sock
#1779181550
sudo apt autoremove -y
#1779181573
sudo groupdel docker
#1779181578
docker --version
#1779181609
ls
#1779181616
rm -rf Documents/
#1779181632
apt install -y nodejs-legacy npm python python-webtest golang-go unzip git-core tar wget
#1779181641
sudo apt install -y nodejs-legacy npm python python-webtest golang-go unzip git-core tar wget
#1779181651
apt-get upgrade
#1779181667
su
#1779181678
sudo apt-get upgrade
#1779181682
sudo apt install -y nodejs-legacy npm python python-webtest golang-go unzip git-core tar wget
#1779181943
mesa libglx-mesa0 mesa-vulkan-drivers python3-update-manager sosreport thermald ubuntu-advantage-tools
#1779181955
apt-get upgrade
#1779181956
apt install -y nodejs-legacy npm python python-webtest golang-go unzip git-core tar wgetapt-get update 
#1779181956
apt-get upgrade
#1779181957
apt install -y nodejs-legacy npm python python-webtest golang-go unzip git-core tar wget
#1779181959
apt-get update 
#1779181959
apt-get upgrade
#1779181967
apt install -y nodejs-legacy npm python python-webtest golang-go unzip git-core tar wget
#1779184004
cd ~/.claude
#1779184006
ls
#1779184669
vim settings.json
#1779185102
cd ~/.claude
#1779185103
ls
#1779185138
vim settings.json
#1779195968
docker
#1779195971
ls
#1779196945
sudo apt -y install net-tools
#1779196950
sudo netstat -tulpn | egrep ':80 |:443 '
#1779196969
nslookup webrtc-dyb.online
#1779196976
sudo ufw status
#1779197026
sudo apt -y install certbot python3-certbot-nginx
#1779197041
ls -l /etc/nginx/sites-enabled
#1779197046
sudo nginx -T | sed -n '1,160p'
#1779197096
sudo tee /etc/nginx/sites-available/webrtc-dyb.online >/dev/null <<'EOF'
server {
  listen 80;
  listen [::]:80;

  server_name webrtc-dyb.online;

  # 先给一个最小页面，保证 80 正常服务，便于签发证书

  root /var/www/webrtc-dyb.online;
  index index.html;

  location / {
    try_files $uri $uri/ =404;
  }
}
EOF

#1779197109
sudo mkdir -p /var/www/webrtc-dyb.online
#1779197118
echo "webrtc-dyb.online ok" | sudo tee /var/www/webrtc-dyb.online/index.html
#1779197125
sudo ln -sf /etc/nginx/sites-available/webrtc-dyb.online /etc/nginx/sites-enabled/webrtc-dyb.online
#1779197142
sudo nginx -t
#1779197202
sudo nginx -T | grep -n "server_name webrtc-dyb.online"
#1779197212
ls -l /etc/nginx/sites-enabled
#1779197236
sudo cp /etc/nginx/sites-available/default /etc/nginx/sites-available/default.bak.$(date +%F-%H%M%S)
#1779197240
sudo rm -f /etc/nginx/sites-enabled/default
#1779197243
sudo nginx -t
#1779197248
sudo systemctl reload nginx
#1779197252
sudo nginx -T | grep -n "server_name webrtc-dyb.online"
#1779197326
sudo certbot --nginx -d webrtc-dyb.online --agree-tos -m markfile029@gmail.com --redirect
#1779197348
sudo nginx -t
#1779197353
sudo systemctl reload nginx
#1779197355
sudo certbot certificates
#1779197380
sudo nginx -T | sed -n '1,260p'
#1779197470
sudo vim /etc/nginx/sites-available/webrtc-dyb.online
#1779197520
sudo nginx -t
#1779197534
sudo vim /etc/nginx/sites-available/webrtc-dyb.online
#1779197544
sudo nginx -t
#1779197551
sudo systemctl reload nginx
#1779197555
curl -I http://webrtc-dyb.online
#1779197560
curl -I https://webrtc-dyb.online
#1779197622
node -v
#1779197642
sudo apt -y install nodejs
#1779197649
mkdir -p ~/webrtc-signal
#1779197652
cd
#1779197653
ls
#1779197658
cd ~/webrtc-signal
#1779197661
npm init -y
#1779197667
npm i express socket.io
#1779197686
ls
#1779197799
cd webrtc-signal/
#1779197800
ls
#1779197801
node server.js
#1779197840
curl -fsSL https://deb.nodesource.com/setup_20.x | sudo -E bash -
#1779197904
grep -R "download.docker.com" /etc/apt/sources.list /etc/apt/sources.list.d/* 2>/dev/null
#1779197992
sudo mv /etc/apt/sources.list /etc/apt/sources.list.disabled
#1779197995
sudo apt update
#1779197999
curl -fsSL https://deb.nodesource.com/setup_20.x | sudo -E bash -
#1779198011
sudo apt install -y nodejs
#1779198059
node -v
#1779198065
ls
#1779198088
ss -lntp | grep 3333
#1779198116
curl -I https://webrtc-dyb.online/socket.io/
#1779198065
node server.js
#1779198918
ls
#1779198919
cd webrtc-signal/
#1779198920
ls
#1779198946
cd src
#1779198946
ls
#1779198947
npm install
#1779198962
npm run build
#1779767401
ls
#1779767442
cd nginx-1.24.0/ && ls && cd ..
#1779767473
cd webrtc1v1/
#1779767474
ls
#1779767477
cd webc
#1779767481
cd web-client/
#1779767483
ls
#1779767511
vim index.html 
#1779767609
cd src
#1779767611
ls
#1779767626
vim main.js
#1779767639
vim App.vue 
#1779767647
cd pages
#1779767648
ls
#1779767651
vim Video.vue 
#1779767886
cd ..
#1779767887
ls
#1779767888
cd ,,
#1779767890
cd ..
#1779767891
cd 
#1779767893
ls
#1779767939
git init
#1779768042
ls
#1779768044
cd webrtc1v1/
#1779768045
ls
#1779768060
cd web-client/
#1779768061
ls
#1779768069
cd public/
#1779768069
ls
#1779768072
cd ..
#1779768072
ls
#1779768075
cd src/
#1779768075
ls
#1779768085
cd webrtc/
#1779768085
ls
#1779768089
vim socket.js 
#1779768183
cd ..
#1779768183
ls
#1779768189
cd pages/
#1779768190
ls
#1779768193
cd ..
#1779768193
ls
#1779768195
cd ..
#1779768196
ls
#1779768199
cd ..
#1779768205
cd web-client/
#1779768209
vim README.md 
#1779768215
cd ..
#1779768216
ls
#1779768220
cd webrtc-signal/
#1779768221
ls
#1779768228
vim server.js 
#1779768418
cd
#1779768423
git init
#1779768430
git add .
#1779768455
rm -rf trae
#1779768458
rm -rf .trae-cn
#1779768462
rm -rf .trae-cn-server/
