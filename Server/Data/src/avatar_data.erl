%%----------------------------------------------------
%% 此文件由数据工具生成 avatar_data.xml
%% 头像框数据
%%----------------------------------------------------
-module(avatar_data).
-export([
	get/1,
	const/1
]).
-include("common.hrl").
-include("avatar.hrl").

get(1000) -> 
	#avatar_frame_data{
		base_id = 1000
		,name = ?T("冒险徽章")
		,group = 100
		,expire_type = 0
	};
get(2000) -> 
	#avatar_frame_data{
		base_id = 2000
		,name = ?T("王者之姿")
		,group = 200
		,loss = [{50001,1}]
		,overlap = 0
		,expire_type = 1
		,expire_time = 10080
		,is_panel = 1
	};
get(2100) -> 
	#avatar_frame_data{
		base_id = 2100
		,name = ?T("竞技达人")
		,group = 210
		,loss = [{50002,1}]
		,overlap = 0
		,expire_type = 1
		,expire_time = 10080
		,is_panel = 1
	};
get(2200) -> 
	#avatar_frame_data{
		base_id = 2200
		,name = ?T("无畏斗士")
		,group = 220
		,loss = [{50003,1}]
		,overlap = 0
		,expire_type = 1
		,expire_time = 10080
		,is_panel = 1
	};
get(2300) -> 
	#avatar_frame_data{
		base_id = 2300
		,name = ?T("贵族气质")
		,group = 230
		,loss = [{60101,1}]
		,overlap = 0
		,expire_type = 0
		,is_panel = 1
	};
get(2400) -> 
	#avatar_frame_data{
		base_id = 2400
		,name = ?T("冒险领主")
		,group = 240
		,loss = [{60102,1}]
		,overlap = 0
		,expire_type = 0
		,is_panel = 1
	};
get(2500) -> 
	#avatar_frame_data{
		base_id = 2500
		,name = ?T("冠世王者")
		,group = 250
		,loss = [{50010,1}]
		,overlap = 0
		,expire_type = 2
		,expire_time = 17280
		,is_panel = 1
	};
get(2600) -> 
	#avatar_frame_data{
		base_id = 2600
		,name = ?T("英灵勇者")
		,group = 260
		,loss = [{50005,1}]
		,overlap = 0
		,expire_type = 0
		,is_panel = 1
	};
get(2700) -> 
	#avatar_frame_data{
		base_id = 2700
		,name = ?T("众星捧月")
		,group = 270
		,loss = [{50004,1}]
		,overlap = 0
		,expire_type = 1
		,expire_time = 10080
		,is_panel = 1
	};
get(2800) -> 
	#avatar_frame_data{
		base_id = 2800
		,name = ?T("逐浪之夏")
		,group = 280
		,loss = [{50006,1}]
		,overlap = 0
		,expire_type = 0
		,is_panel = 1
	};
get(2900) -> 
	#avatar_frame_data{
		base_id = 2900
		,name = ?T("缤纷盛夏")
		,group = 290
		,loss = [{50007,1}]
		,overlap = 0
		,expire_type = 0
		,is_panel = 1
	};
get(3000) -> 
	#avatar_frame_data{
		base_id = 3000
		,name = ?T("音舞绚蝶")
		,group = 300
		,loss = [{50008,1}]
		,overlap = 0
		,expire_type = 0
		,is_panel = 1
	};
get(3100) -> 
	#avatar_frame_data{
		base_id = 3100
		,name = ?T("三好学生")
		,group = 310
		,loss = [{50009,1}]
		,overlap = 0
		,expire_type = 0
		,is_panel = 1
	};
get(3200) -> 
	#avatar_frame_data{
		base_id = 3200
		,name = ?T("我的王之力")
		,group = 320
		,loss = [{50016,1}]
		,overlap = 0
		,expire_type = 0
		,is_panel = 1
	};
get(3300) -> 
	#avatar_frame_data{
		base_id = 3300
		,name = ?T("深藏功与名")
		,group = 330
		,loss = [{50017,1}]
		,overlap = 0
		,expire_type = 0
		,is_panel = 1
	};
get(3400) -> 
	#avatar_frame_data{
		base_id = 3400
		,name = ?T("被选中之人")
		,group = 340
		,loss = [{50018,1}]
		,overlap = 0
		,expire_type = 0
		,is_panel = 1
	};
get(3500) -> 
	#avatar_frame_data{
		base_id = 3500
		,name = ?T("指导员")
		,group = 350
		,loss = [{50019,1}]
		,overlap = 0
		,expire_type = 1
		,expire_time = 1440
		,is_panel = 1
	};
get(3600) -> 
	#avatar_frame_data{
		base_id = 3600
		,name = ?T("秋日私语")
		,group = 360
		,loss = [{50020,1}]
		,overlap = 0
		,expire_type = 0
		,is_panel = 1
	};
get(3700) -> 
	#avatar_frame_data{
		base_id = 3700
		,name = ?T("万圣南瓜夜")
		,group = 370
		,loss = [{50021,1}]
		,overlap = 0
		,expire_type = 0
		,is_panel = 1
	};
get(3800) -> 
	#avatar_frame_data{
		base_id = 3800
		,name = ?T("恶魔之息")
		,group = 380
		,loss = [{50022,1}]
		,overlap = 0
		,expire_type = 0
		,is_panel = 1
	};
get(3900) -> 
	#avatar_frame_data{
		base_id = 3900
		,name = ?T("纯白雪舞")
		,group = 390
		,loss = [{50023,1}]
		,overlap = 0
		,expire_type = 0
		,is_panel = 1
	};
get(4000) -> 
	#avatar_frame_data{
		base_id = 4000
		,name = ?T("巅峰至尊")
		,group = 400
		,loss = [{50024,1}]
		,overlap = 0
		,expire_type = 1
		,expire_time = 20160
		,is_panel = 1
	};
get(4100) -> 
	#avatar_frame_data{
		base_id = 4100
		,name = ?T("巅峰王者")
		,group = 410
		,loss = [{50025,1}]
		,overlap = 0
		,expire_type = 1
		,expire_time = 20160
		,is_panel = 1
	};
get(4200) -> 
	#avatar_frame_data{
		base_id = 4200
		,name = ?T("巅峰斗者")
		,group = 420
		,loss = [{50026,1}]
		,overlap = 0
		,expire_type = 1
		,expire_time = 20160
		,is_panel = 1
	};
get(4300) -> 
	#avatar_frame_data{
		base_id = 4300
		,name = ?T("巅峰勇者")
		,group = 430
		,loss = [{50027,1}]
		,overlap = 0
		,expire_type = 1
		,expire_time = 20160
		,is_panel = 1
	};
get(4400) -> 
	#avatar_frame_data{
		base_id = 4400
		,name = ?T("岁初礼赞")
		,group = 440
		,loss = [{50028,1}]
		,overlap = 0
		,expire_type = 0
		,is_panel = 1
	};
get(4500) -> 
	#avatar_frame_data{
		base_id = 4500
		,name = ?T("金鼠贺岁")
		,group = 450
		,loss = [{50029,1}]
		,overlap = 0
		,expire_type = 0
		,is_panel = 1
	};
get(4600) -> 
	#avatar_frame_data{
		base_id = 4600
		,name = ?T("祥瑞送福")
		,group = 460
		,loss = [{50030,1}]
		,overlap = 0
		,expire_type = 0
		,is_panel = 1
	};
get(4700) -> 
	#avatar_frame_data{
		base_id = 4700
		,name = ?T("祥瑞贺岁")
		,group = 470
		,loss = [{50031,1}]
		,overlap = 0
		,expire_type = 0
		,is_panel = 1
	};
get(4800) -> 
	#avatar_frame_data{
		base_id = 4800
		,name = ?T("初春新芽")
		,group = 480
		,loss = [{50032,1}]
		,overlap = 0
		,expire_type = 0
		,is_panel = 1
	};
get(4900) -> 
	#avatar_frame_data{
		base_id = 4900
		,name = ?T("玫瑰恋人")
		,group = 490
		,loss = [{50033,1}]
		,overlap = 0
		,expire_type = 0
		,is_panel = 1
	};
get(5000) -> 
	#avatar_frame_data{
		base_id = 5000
		,name = ?T("猫咪物语")
		,group = 500
		,loss = [{50034,1}]
		,overlap = 1
		,expire_type = 1
		,expire_time = 43200
		,is_panel = 1
	};
get(5100) -> 
	#avatar_frame_data{
		base_id = 5100
		,name = ?T("猫咪物语")
		,group = 510
		,loss = [{50035,1}]
		,overlap = 1
		,expire_type = 1
		,expire_time = 129600
		,is_panel = 1
	};
get(5200) -> 
	#avatar_frame_data{
		base_id = 5200
		,name = ?T("星光熠熠")
		,group = 520
		,loss = [{50036,1}]
		,overlap = 0
		,expire_type = 0
		,is_panel = 1
	};
get(5300) -> 
	#avatar_frame_data{
		base_id = 5300
		,name = ?T("英灵武神")
		,group = 530
		,loss = [{50037,1}]
		,overlap = 0
		,expire_type = 0
		,is_panel = 1
	};
get(6000) -> 
	#avatar_frame_data{
		base_id = 6000
		,name = ?T("巅峰至尊")
		,group = 600
		,loss = [{60131,1}]
		,overlap = 0
		,expire_type = 0
		,is_panel = 1
	};
get(6100) -> 
	#avatar_frame_data{
		base_id = 6100
		,name = ?T("不凡传说")
		,group = 610
		,loss = [{60132,1}]
		,overlap = 0
		,expire_type = 0
		,is_panel = 1
	};
get(6200) -> 
	#avatar_frame_data{
		base_id = 6200
		,name = ?T("卓尔不群")
		,group = 620
		,loss = [{60133,1}]
		,overlap = 0
		,expire_type = 0
		,is_panel = 1
	};
get(6300) -> 
	#avatar_frame_data{
		base_id = 6300
		,name = ?T("合作至上")
		,group = 630
		,loss = [{60134,1}]
		,overlap = 0
		,expire_type = 0
		,is_panel = 1
	};
get(_Info)-> ?ERR("get_data_not_exist===>~w", [_Info]), undefined.

const(default_avatar) -> 1000; %% ?T("默认头像框ID")
const(_Info)-> ?ERR("const_data_not_exist===>~w", [_Info]), undefined.