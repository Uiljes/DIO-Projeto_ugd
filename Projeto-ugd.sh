#!/bin/bash

echo "Criando Diretórios..."

mkdir -p /publico
mkdir -p /adm
mkdir -p /ven
mkdir -p /sec

echo "Criando Grupos..."

groupadd GRP_ADM
groupadd GRP_VEN
groupadd GRP_SEC

echo "Criando Usuários..."

useradd carlos -c "Carlos Silva" -m -s /bin/bash -p $(openssl passwd -6 senha123) -G GRP_ADM
useradd maria -c "Maria de Jesus" -m -s /bin/bash -p $(openssl passwd -6 senha123) -G GRP_ADM
useradd joao -c "Joao Maria" -m -s /bin/bash -p $(openssl passwd -6 senha123) -G GRP_ADM

useradd debora -c "Debora Aquino" -m -s /bin/bash -p $(openssl passwd -6 senha123) -G GRP_VEN
useradd sebastiana -c "Sebastiana Fonseca" -m -s /bin/bash -p $(openssl passwd -6 senha123) -G GRP_VEN
useradd roberto -c "Roberto Carlos" -m -s /bin/bash -p $(openssl passwd -6 senha123) -G GRP_VEN

useradd josefina -c "Josefina Correia" -m -s /bin/bash -p $(openssl passwd -6 senha123) -G GRP_SEC
useradd amanda -c "Amanda Ribeiro" -m -s /bin/bash -p $(openssl passwd -6 senha123) -G GRP_SEC
useradd rogerio -c "Rogerio Luiz" -m -s /bin/bash -p $(openssl passwd -6 senha123) -G GRP_SEC

echo "Configurando Permissões dos Diretórios..."

chown root:GRP_ADM /adm
chown root:GRP_VEN /ven
chown root:GRP_SEC /sec

chmod 770 /adm
chmod 770 /ven
chmod 770 /sec
chmod 777 /publico

echo "Script finalizado com sucesso!"


#Neste projeto foi ciado um script onde toda a infraestrutura de usuários, grupos de usuários,
#diretórios e permissões serão criadas automaticamente, no linux.
