
ASSETS_DIR=../../../../..
if [ "$PROJECT_DIR" != "" ]; then
    ASSETS_DIR=$PROJECT_DIR/../../..
fi
if [ ! -d $ASSETS_DIR/res ]; then
    ASSETS_DIR=.
fi
MOD_FILE="$ASSETS_DIR/res/sound/*/*mp3"
RET_DIR="sy_res_src"

randomString()
{
openssl rand -base64 64 | tr -cd 'a-zA-Z' |head -c $1

}

#获得随机数返回值，shell函数里算出随机数后，更新该值
function random()
{
    if [ "$1" = "$2" ]; then
        echo $1
        return
    fi
    min=$1;
    max=$2-$1;
    num=1$(openssl rand -base64 256 | tr -cd '0-9'|head -c 12);
    # num=$(date +%s+%N);
    ((retnum=num%max+min));
    #进行求余数运算即可
    echo $retnum;
}

function rand_dir()
{
    dir=$RET_DIR
    num=$(random 1 4)
    while(( $num>0 )); do
        dir="$dir/$(randomString 5)"
        let "num--"
    done
    echo $dir
}

function handle_dir()
{
    dir=$(rand_dir)
    mkdir -p $ASSETS_DIR/$dir
    fnum=$(random 1 12)
    while(( $fnum>0 )); do
        file=$(randomString 16)
        handle_file $dir $file
        let "fnum--"
    done
}

function handle_file()
{
    dir=$1
    file=sy_$2
    handle_file_create "$ASSETS_DIR/$dir/$file.luac"
    handle_file_create "$ASSETS_DIR/$dir/$file.jpg"
}

function handle_file_create()
{
    let n1=$(random 1 $line_num)
    let n2=$n1+$(random 1 20)
    # echo "===== $n1 ==> $n2"
    cat $MOD_FILE | sed -n "$n1,${n2}p" > $1
}

rm -rf $ASSETS_DIR/$RET_DIR
mkdir $ASSETS_DIR/$RET_DIR
line_num=$( cat $MOD_FILE |wc -l )
dirnum=$(random 10 50)
echo "line_num=$line_num dirnum=$dirnum"
while(( $dirnum>0 )); do
    handle_dir
    let "dirnum--"
done
