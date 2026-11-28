#!/usr/bin/python
# coding=utf-8

#生成的压缩包包含了res和src


import shutil
import os
# import common_function
import zipfile
import sys
import random
type = sys.getfilesystemencoding()

#存放需要压缩的代码和资源的父级目录
DST_ZIP_PATH = ""

#源代码
SRC_PATH = "src"

#源资源
RES_PATH = "res"

#不需要压缩的代码
SRC_FILTER_LIST = {
    "/cocos/",
    "common_function.lua",
    "config/color_data.lua",
    "config/loading_desc_data.lua",
    "version_view.lua",
    "util/pathtool.lua",
    "util/util.lua",
    "base/baseclass.lua",
    "src/cli_log.lua",
    "src/config_demo.lua",
    "src/config.lua",
    "src/file_update.lua",
    "src/language.lua",
    "src/LuaDebug.lua",
    "src/main.lua",
    "src/sdk_function.lua",
    "src/UserDefault.xml",
}

#不需要压缩的资源
RES_FILTER_LIST = {
    "login/login_version_view.csb",
    "/fonts/",
    "resource/login/",
    "/sound/",
    "spine/E88888/",
    "spine/E51016",
    "spine/E51172",
    "spine/E51174",
}

#4
def print_code(str):
  print convert_code(str)

#5
def convert_code(str):
  str = str.decode('utf-8').encode(type)
  return str

#10:拷贝文件，如果文件夹不存在，则先创建
def copyFile(src_path, dst_path):
    dst_dir = os.path.split(dst_path)[0]
    if not os.path.isdir(dst_dir):
        os.makedirs(dst_dir)
    if os.path.isfile(dst_path):
        os.remove(dst_path)
    shutil.copy(src_path, dst_dir)

#return true:不需要压缩 false:需要压缩
def isFilterSrc(full_file_path, fileter_list):
    for filter_file in fileter_list:
        if full_file_path.find(filter_file) > -1:   #在过滤列表中
            return True
    return False

#生成随机名字
def genZipRandomName():
    zip_name = ""
    for num in range(0, 10):
        zip_name = zip_name + chr(random.randint(97, 122))
    zip_name = zip_name + ".zip"
    return zip_name

if __name__ == '__main__':
    SRC_ASSETS_DIR = sys.argv[1].replace("\\", "/")  #源目录
    DST_ROOT_DIR = sys.argv[2].replace("\\", "/")    #目标文件夹的根目录
    SRC_PATH = os.path.join(SRC_ASSETS_DIR, "src").replace("\\", "/")
    RES_PATH = os.path.join(SRC_ASSETS_DIR, "res").replace("\\", "/")
    print('SRC_ASSETS_DIR = ' + SRC_ASSETS_DIR)
    print('DST_ROOT_DIR = ' + DST_ROOT_DIR)
    print('SRC_PATH = ' + SRC_PATH)
    print('RES_PATH = ' + RES_PATH)
    if SRC_ASSETS_DIR == DST_ROOT_DIR:
        print_code("!!!!!!!!!Warning：参数一(源目录)和参数三(目标目录)相同了,程序退出")
        sys.exit(0)
    DST_ZIP_PATH = os.path.join(DST_ROOT_DIR, "zip").replace("\\", "/")
    DST_SRC_UNZIP = os.path.join(DST_ROOT_DIR, "src").replace("\\", "/")
    DST_RES_UNZIP = os.path.join(DST_ROOT_DIR, "res").replace("\\", "/")

    DST_SRC_ZIP = os.path.join(DST_ZIP_PATH, "src").replace("\\", "/")
    DST_RES_ZIP = os.path.join(DST_ZIP_PATH, "res").replace("\\", "/")
    if os.path.isdir(DST_ZIP_PATH):
        shutil.rmtree(DST_ZIP_PATH)
    os.makedirs(DST_ZIP_PATH)
    #分离代码
    print_code("=======开始代码分离=======")
    if os.path.isdir(DST_SRC_UNZIP):
        shutil.rmtree(DST_SRC_UNZIP)
    if os.path.isdir(DST_SRC_ZIP):
        shutil.rmtree(DST_SRC_ZIP)
    for root, dirs, files in os.walk(SRC_PATH):
        for filename in files:
            full_file_path = os.path.join(root, filename)
            full_file_path = full_file_path.replace("\\", "/")
            if full_file_path.find(".vscode") > -1 or full_file_path.find("src/assets/") > -1 or full_file_path.find("fmod.log") > -1:
                continue
            result = isFilterSrc(full_file_path, SRC_FILTER_LIST)
            if result: #不需要压缩
                dst_full_path = full_file_path.replace(SRC_PATH, DST_SRC_UNZIP)
            else:
                dst_full_path = full_file_path.replace(SRC_PATH, DST_SRC_ZIP)
            copyFile(full_file_path, dst_full_path)
    print_code("=======代码分离完成=======")

    print_code("=======开始分离资源=======")
    if os.path.isdir(DST_RES_ZIP):
        shutil.rmtree(DST_RES_ZIP)
    if os.path.isdir(DST_RES_UNZIP):
        shutil.rmtree(DST_RES_UNZIP)
    for root, dirs, files in os.walk(RES_PATH):
        for filename in files:
            full_file_path = os.path.join(root, filename)
            full_file_path = full_file_path.replace("\\", "/")
            result = isFilterSrc(full_file_path, RES_FILTER_LIST)
            if result: #不需要压缩
                dst_full_path = full_file_path.replace(RES_PATH, DST_RES_UNZIP)
            else:
                dst_full_path = full_file_path.replace(RES_PATH, DST_RES_ZIP)
            copyFile(full_file_path, dst_full_path)
    print_code("=======资源分离完成=======")
    print_code("=======开始压缩========")
    os.chdir(DST_ZIP_PATH)
    res_zip_name = genZipRandomName()
    zip_full_path = os.path.join(DST_ZIP_PATH, res_zip_name)
    if os.path.isfile(zip_full_path):
        os.remove(zip_full_path)
    zip_file = zipfile.ZipFile(res_zip_name, 'w', zipfile.ZIP_DEFLATED)
    for root, dirs, files in os.walk(DST_SRC_ZIP):
        for file in files:
            file_full_path = os.path.join(root, file).replace("\\", "/")
            sub_path = file_full_path.replace(DST_ZIP_PATH+"/", "")
            zip_file.write(sub_path)

    for root, dirs, files in os.walk(DST_RES_ZIP):
        for file in files:
            file_full_path = os.path.join(root, file).replace("\\", "/")
            sub_path = file_full_path.replace(DST_ZIP_PATH+"/", "")
            zip_file.write(sub_path)
    zip_file.close()
    print_code("=======压缩完成========")
    print_code("=======把zip拷贝到目标的res目录")
    shutil.copy(zip_full_path, DST_RES_UNZIP)
    print_code("=======zip名字写入config.lua======")
    if os.path.isfile(DST_SRC_UNZIP + "/config.luac"):
        CONFIG_PATH = DST_SRC_UNZIP + "/config.luac"
    elif os.path.isfile(DST_SRC_UNZIP + "/config.lua"):
        CONFIG_PATH = DST_SRC_UNZIP + "/config.lua"
    elif os.path.isfile(DST_SRC_UNZIP + "/config_demo.luac"):
        CONFIG_PATH = DST_SRC_UNZIP + "/config_demo.luac"
    elif os.path.isfile(DST_SRC_UNZIP + "/config_demo.lua"):
        CONFIG_PATH = DST_SRC_UNZIP + "/config_demo.lua"
    print('CONFIG_PATH = ', CONFIG_PATH)
    ZIP_NAME_VAR_CONST = "RES_ZIP_NAME"
    has_zip_name = False
    s_file = open(CONFIG_PATH, 'r+')
    d_file = open(CONFIG_PATH + '.tmp', 'w')
    for line in s_file.readlines():
        if ZIP_NAME_VAR_CONST in line:
            has_zip_name = True
            line = '{0} = "res/{1}"'.format(ZIP_NAME_VAR_CONST, res_zip_name)
        d_file.writelines(line)
    d_file.close()
    s_file.close()
    os.remove(CONFIG_PATH)
    os.rename(CONFIG_PATH + '.tmp', CONFIG_PATH)
    if has_zip_name == False:
        zip_name_var = '\n{0} = "res/{1}"'.format(ZIP_NAME_VAR_CONST, res_zip_name)
        print_code("===zip_name_var = " + zip_name_var)
        config_file = open(CONFIG_PATH, 'a')
        config_file.write(zip_name_var)
        config_file.close()


