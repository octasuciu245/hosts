echo -n "Scrie un nume de fisier: "
while read filename
do
longformat=$(ls -ld "$filename" 2>/dev/null)
case "${longformat:0:!)" in
-) echo "$filename" is a regular file" ;;
d) echo "$filename is a directory" ;;
*) echo "Scuze, nu stiu nimic despre $filename" ;;
esac
echo -n " Scrie un nume de fisier: "
done 
