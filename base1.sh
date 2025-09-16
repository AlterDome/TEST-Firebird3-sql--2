#
#  
#  Author Rybochkin Aleksei
#  September 2025
#
#  



# base
###  1 
function aa() {
echo " "
echo " 1 - Установить firebird и sql в Debian 13 "

apt-get check
apt-get install firebird3.0-server-core \
firebird3.0-common \
firebird-dev \
firebird3.0-common-doc \
firebird3.0-server \
firebird3.0-utils \
firebird3.0-examples \
firebird3.0-doc \
sqlcl-package \
sqlite3-doc \
sqlreduce \
sqlformat \
sqldeveloper-package \
sqlfluff \
sqlmap \
sqlline \
sqlobject-admin \
sqlcipher \
sqlite3-tools \
sqlgrey \
sqlite-utils \
sqlitebrowser \
sqlite3-pcre \
sqlsmith \
sqlite3 \
sqlfluff-doc \
sqlite-modern-cpp-dev \
sql-ledger \
sql-migrate
apt-get check



}




###   2 - Create Database ...   
function ba() { 
echo "  "
echo " 2 - Create Database ...   "
echo "      Введите название файла     "

#read filename

#isql-fb CREATE DATABASE './1.fdb' USER 'SYSDBA' PASSWORD 'masterkey' PAGE_SIZE 16384 DEFAULT CHARACTER SET UNICODE_FSS;

isql-fb -input 1.sql

#$filename

}

###   3 - CONNECT "./1.fdb" user 'SYSDBA' password 'masterkey';
function ca() { 
echo " 3 - CONNECT   to   Database  and   Create  Table   "
echo "      Введите название файла     "

#read filename
#isql-fb CONNECT "./1.fdb" user 'SYSDBA' password 'masterkey';

isql-fb -input 1.sql


echo " "

}




### 4 - Select into ... 
function da() { 
echo " 4 - Select ...  "
echo "   Введите слово поиска  "
#read poisk

isql-fb -input 50000.sql

echo " "
}


### 5 - isql-fb -input 1.sql
function ea() { 
echo " 5 - isql-fb -input 1.sql  Запуск из файла  "
#read poisk

isql-fb -input 1.sql
#$filename


echo " "
}

### 6 - isql-fb -input 50000.sql  Запуск из файла на  50 000 записей
function fa() { 
echo " 5 - isql-fb -input 1.sql  Запуск из файла  "
#read poisk

isql-fb -input 50000.sql
#$filename


echo " "
}

### 7 - isql-fb    Connect   и   Select
function ga() { 
echo " 7 - isql-fb    Connect   и   Select  "
echo "   Подключение к существующей БД "
 # echo " Введите  столбец "
 # read stolb

#echo "Введите значение для поиска"
#read znach

isql-fb -input connectSelect.sql 
#isql-fb 
#CONNECT "./1.fdb" user 'SYSDBA' password 'masterkey'

#isql-fb

#SELECT $stolb FROM kassa WHERE $stolb = $znach; # kassa в 1.sql и 50000.sql


echo " "
}


### 8 - isql-fb   DROP Database  ./1.fbd
function ha() { 
echo " 8 - isql-fb   DROP Database  ./1.fbd  "
echo ""

isql-fb -input DROP.sql


#$filename
echo " "
}

### 9 - Output in file  isql-fb  
function ia() { 
echo " 9 - Output in file  isql-fb connectSelect.sql  "
echo ""
#isql -o output.log
isql-fb -input connectSelect.sql isql -o output.log


#$filename
echo " "
}



##########################
### - 0  ВЫХОД ИЗ СКРИПТА
function zz() { 
echo " ВЫХОД ИЗ СКРИПТА "
echo " 5 Exit ..."
exit 0;
}
####################################################################
function mainn() {
echo " 1 - Установить firebird и sql в Debian 12 "
echo ""

echo " 2 - Create Database ...       "
echo ""

echo " 3 - CONNECT   to   Database  and   Create  Table  "
echo ""

echo " 4 - Select ...   "
echo ""

echo " 5 - isql-fb -input 1.sql  Запуск из файла на  10 записей "
echo ""

echo " 6 - isql-fb -input 50000.sql  Запуск из файла на  50 000 записей "
echo ""

echo " 7 - isql-fb    Connect   и   Select "
echo ""

echo " 8 - DROP  Database  isql-fb  ./1.fbd "
echo ""

echo " 9 - Output in file  isql-fb connectSelect.sql  "
echo ""



echo " 0 - Exit  "
echo ""

echo " Введите значение ... "

main
}
######################################
function main() {

read number

case $number in

1) aa
;;
2) ba
;;
3) ca
;;
4) da
;;
5) ea
;;
6) fa
;;
7) ga
;;
8) ha # Drop
;;
9) ia # Output
;;


0) zz
;;


*) mainn
;;
esac
}
##########################
#! /bin/bash
### ГЛАВНОЕ МЕНЮ 
echo " "
echo "       **********         "
echo "  Работа с firebird3 sql в Debian 13   # 2 "
mainn
