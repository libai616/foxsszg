%%----------------------------------------------------
%% 此文件由数据工具生成 subscriber_data.xml
%% 配置数据
%%----------------------------------------------------
-module(subscriber_data).
-export([
	get_const/1,
	get_id_reward/1,
	get_days/1,
	get_day_reward/1
]).
-include("common.hrl").

get_const(rules) -> 1; %% ?T("1.获得专属猫咪物语头像框使用权\n2.每日额外一次免费高级召唤\n3.每7天额外获得一颗永恒晶石")
get_const(agreement_ios) -> 1; %% ?T("1、订阅可以由用户管理，并且可以在购买后前往用户账号设置内取消自动续订 \n2、账号将在当前期间结束前24小时内收取续订费用，并确定自动续费费用 \n3、除非在当前期间结束前至少24小时关闭自动续订，订阅将自动续订 \n4、付款将在确认购买时从iTunes账户中扣除 \n5、苹果将对所有通过iTunes进行的支付操作进行监控和管理\n6、季度按90天计算，月度按30天计算\n7、幸运冒险召唤卷及永恒晶石将会通过邮件发放，请注意查收\n8、幸运冒险召唤卷需要在高级召唤库使用")
get_const(agreement2_and) -> 1; %% ?T("1、季度按90天计算，月度按30天计算\n2、幸运冒险召唤卷及永恒晶石将会通过邮件发放，请注意查收\n3、幸运冒险召唤卷需要在高级召唤库使用")
get_const(circle_id) -> 5000; %% ?T("头像框资源")
get_const(item_avatar) -> 50034; %% ?T("头像框id")
get_const(item_recuit) -> 10409; %% ?T("特权召唤卷id")
get_const(item_stone) -> 10034; %% ?T("永恒晶石id")
get_const(_)->undefined.

get_id_reward(1701) -> {1, [{50034,1}]};
get_id_reward(1702) -> {2, [{50035,1}]};
get_id_reward(_)->undefined.

get_days(1) -> 30;
get_days(2) -> 90;
get_days(_)->undefined.

get_day_reward(1) -> {[{10409,1}], [{10034,1}]};
get_day_reward(2) -> {[{10409,1}], [{10034,1}]};
get_day_reward(_)->undefined.