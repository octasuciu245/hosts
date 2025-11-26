echo -n "Scrie un nume de fisier: "
if [ -z "$1" ]; then
	echo "Usage: $0 <hosts-file>"
	exit 1
fi

if [ ! -f "$1" ]; then
	echo "Error: file '$1' does not exist!"
	exit 1
fi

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
