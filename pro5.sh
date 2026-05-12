#!/bin/bash

echo "criando diretórios..."

mkdir /bra
mkdir /arg
mkdir /fra
mkdir /esp
mkdir /por

echo "criando grupos..."

groupadd GRP-BRA
groupadd GRP-ARG
groupadd GRP-FRA
groupadd GRP-ESP
groupadd GRP-POR

echo "criando usuários..."

useradd neymar -m -s /bin/bash -p $(openssl passwd -6 123) -G GRP-BRA
useradd ronaldo -m -s /bin/bash -p $(openssl passwd -6 123) -G GRP-BRA
useradd kaka -m -s /bin/bash -p $(openssl passwd -6 123) -G GRP-BRA

useradd messi -m -s /bin/bash -p $(openssl passwd -6 123) -G GRP-ARG
useradd maradona -m -s /bin/bash -p $(openssl passwd -6 123) -G GRP-ARG
useradd tevez -m -s /bin/bash -p $(openssl passwd -6 123) -G GRP-ARG

useradd zidane -m -s /bin/bash -p $(openssl passwd -6 123) -G GRP-FRA
useradd henry -m -s /bin/bash -p $(openssl passwd -6 123) -G GRP-FRA
useradd mbappe -m -s /bin/bash -p $(openssl passwd -6 123) -G GRP-FRA

useradd xavi -m -s /bin/bash -p $(openssl passwd -6 123) -G GRP-ESP
useradd iniesta -m -s /bin/bash -p $(openssl passwd -6 123) -G GRP-ESP
useradd xabi -m -s /bin/bash -p $(openssl passwd -6 123) -G GRP-ESP

useradd cristiano -m -s /bin/bash -p $(openssl passwd -6 123) -G GRP-POR
useradd deco -m -s /bin/bash -p $(openssl passwd -6 123) -G GRP-POR
useradd pepe -m -s /bin/bash -p $(openssl passwd -6 123) -G GRP-POR

echo "fornecendo permissões..."

chown root:GRP-BRA /bra
chown root:GRP-ARG /arg
chown root:GRP-FRA /fra
chown root:GRP-ESP /esp
chown root:GRP-POR /por 

chmod 777 /bra
chmod 777 /arg
chmod 777 /fra
chmod 777 /esp
chmod 777 /por
