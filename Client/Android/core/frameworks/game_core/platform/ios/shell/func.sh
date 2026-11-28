
SHELL_DIR=.
if [ "$PROJECT_DIR" != "" ]; then
    SHELL_DIR=$PROJECT_DIR/../../game_core/platform/ios/shell
fi
MOD_FILE=hiYue_Component_One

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
    num=$(date +%s+%N);
    ((retnum=num%max+min));
    #进行求余数运算即可
    echo $retnum;
}

function rand_dir()
{
    dir="rand_func"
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
    mkdir -p $SHELL_DIR/$dir
    fnum=$(random 2 10)
    while(( $fnum>0 )); do
        file=$(randomString 16)
        handle_file $dir $file
        let "fnum--"
    done
}

function handle_file()
{
    dir=$1
    file=Sy$2
    hfile="$file.h"
    mfile="$file.m"
    sed "s/[s|S]$MOD_FILE/$file/g" $SHELL_DIR/others/S$MOD_FILE.h > $SHELL_DIR/$dir/$file.h
    sed "s/[s|S]$MOD_FILE/$file/g" $SHELL_DIR/others/S$MOD_FILE.m > $SHELL_DIR/$dir/$file.m
    h_all_file_str="$h_all_file_str \n#import \"$file.h\""
    m_all_file_str="$m_all_file_str \n\t[$file ${file}_Function_Void_Void_test];"
}

h_all_file_str=""
m_all_file_str=""
rm -rf $SHELL_DIR/rand_func
mkdir $SHELL_DIR/rand_func
dirnum=$(random 10 20)
while(( $dirnum>0 )); do
    handle_dir
    let "dirnum--"
done

m_all_file=$SHELL_DIR/sy_func_all_t.m
cat > $m_all_file <<EOF
//  Created by whjing2012 on  `date`
#import "sy_func_all_t.h"
#import "ShiYue_Component_All.h"
$(echo -e $h_all_file_str)

@implementation SyFuncAllT

+ (void)test_all {
    [ShiYue_Component_All ShiYue_Component_All_test_all];
$(echo -e $m_all_file_str)
}

@end
EOF
