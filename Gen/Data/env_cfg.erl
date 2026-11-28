%%----------------------------------------------------
% 数据生成工具环境配置信息
%% @author whjing2011@gmail.com
%%----------------------------------------------------
-module(env_cfg).
-export([
    get/1
]).

%% @doc 获取环境参数
-spec get(cn|jp|zh_tw|atom()) -> list().
get(_) ->
    [
       {encoding, unicode}
       %% 模式 all | erl | cli
       ,{mod, all}              
       %% 进程数
       ,{proc_num, 1}              
       %% 数据目录
       ,{data_dir, "../../docs/trunk/xml_gy/"}
       ,{core_data_dir, "../../docs/trunk/xml_gy/core/"}
       ,{core_s_data_dir, "../../docs/trunk/xml_gy/core_s/"}
       ,{vm_data_dir, "../../docs_vm/trunk/xml_gy/"}
       ,{vm_core_data_dir, "../../docs_vm/trunk/xml_gy/core/"}
       ,{vm_core_s_data_dir, "../../docs_vm/trunk/xml_gy/core_s/"}
       %% 服务端数据生成目录
       ,{srv_path, "../../server_core_data/data/"}       
       %% 服务端hrl生成目录
       ,{inc_path, "../../server/inc/"}       
       %% 客户端数据生成目录
       ,{cli_path, "../../client_config_core/src/config/"}       
       ,{cli_h5_path, "../../client_h5/data/"}       
       ,{cli_json_path, "../../client_h5/data/"}       
       %% php数据生成目录
       ,{php_path, "out/"}       
       %% xml数据模板生成目录
       %% ,{temp_path, "template/"}       
       ,{temp_path, "../../docs/trunk/xml_gy/"}
    ].

