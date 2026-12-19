$(function () {

  // 若操作为变更时的操作
  if ($('#flag').val() == 1) {

    // 1、获取select选中的文本，并做保存
    $('select').each(function() {
      $(this).attr('ltext', $(this).find('option:selected').text());
      console.log($(this).attr('ltext'));
    });
    // 2、获取radio中的文本并保存
    $('input:radio').each(function() {
      // 保存选中项的值
      if ($(this).attr('checked') == 'checked') {
        $(this).attr('ltext', $(this).prev('label').text());
        // 在父div下增加hidden保存值
        $(this).parent().append(
            '<input type="hidden" id="'+ $(this).attr('name') +'Text" value="'+$(this).prev('label').text()+'">'
        );
        console.log('radio默认值：'+ $(this).attr('lname') +'-'+ $(this).attr('ltext'));
      }
    });
    // 3、获取text中的文本并保存
    $('input:text').each(function() {
      // 保存选中项的值
      $(this).attr('ltext', $(this).val());
      console.log('text默认值：'+ $(this).attr('lname') +'-'+ $(this).val());
    });

    // 4、获取number中的文本并保存
    $('input[type=number]').each(function() {
      // 保存选中项的值
      $(this).attr('ltext', $(this).val());
      console.log('text默认值：'+ $(this).attr('lname') +'-'+ $(this).val());
    });

    // 加载时，清空变更项目
    $("#qtxz").children().remove();

    var bgText = $('#ccrqStr').val();
    // 监听出车日期变化
    setInterval(function(event) {
      var ltext = $('#ccrqStr').attr('ltext');
      var ctext = $('#ccrqStr').val();
      // console.log('出车日期前后对比值：'+ ltext +'-'+ ctext);
      // 发生变换
      if (bgText != ctext) {
        $('#ccrqStr').parent().css('color', '#8e44ad');
        console.log("发生变换啦！");
        xxbg("ccrqStr", ltext, ctext, $('#ccrqStr').attr('lname'), ctext);
        bgText = ctext;

        // 变回原来值
        if (bgText == ltext) {
          $('#ccrqStr').parent().css('color', '#000');
          console.log("还原原值！");
        }
      }
    }, 1000);

    // 获取变更数据并对变更内容变为绿色，显示出变更内容
    $('select').change(function () {
      if ($(this).attr('lname') === undefined) {
        return;
      }
      /*// 遍历是否有存在重复项，要删除
      $("#qtxz").children().each(function () {
        if ($(this).attr('id') == idBg) {
          $(this).remove();
          alert('已取消该项变更！');
          return false;
        }
      });*/

      // 变更后的选项
      var ctext = $(this).find('option:selected').text();
      // 变更前的数据
      var ltext = $(this).attr('ltext');

      xxbg($(this).attr('name'), ltext, ctext, $(this).attr('lname'), $(this).val());

      if (ctext != ltext) {
        $(this).parent().css('color', '#8e44ad');
        $(this).selectmenu('refresh');
        console.log($(this).attr('lname')+"从"+ltext+'变更为'+ctext+'。');

        // // 新增变更项目
        // $("#qtxz").append(
        //     '<div class="ui-grid-a" id="'+ $(this).attr("id") +'Bg">' +
        //     '<div class="ui-block-a" style="width: 73%">' +
        //     '<textarea rows="2" cols="50" id="bz'+ser+'" readOnly="true" name="bzList">'+$(this).attr('lname')+"从"+ltext+'变更为'+ctext+'。</textarea>' +
        //     '</div>' +
        //     '<div class="ui-block-b" style="width:25%;float:right">' +
        //     '<input type="text" id="cprice'+ser+'" name="cpriceList" class="cprice_input" onkeyup="this.value=numberCheck(this.value,0)" placeholder="差价">' +
        //     '</div>' +
        //     '</div>'
        // ).trigger("create");
      }
      else {
        // 恢复样式
        $(this).parent().css('color', '#000');
        $(this).selectmenu('refresh');
      }
    });

    // 单选按钮事件
    $('input:radio').change(function () {
      if ($(this).attr('lname') === undefined) {
        return;
      }
      var rname = $(this).attr('name');
      var clabel = $(this).prev('label');
      var ctext = clabel.text();
      var ltext = $('#'+$(this).attr('name')+'Text').val();

      xxbg($(this).attr('name'), ltext, ctext, $(this).attr('lname'), $(this).val());
      // 将所有选项字体变更为黑色
      $('[name='+rname+']').prev('label').css('color', '#000');
      // 若前后名称不同
      if (ctext != ltext) {
        // 该name下的选项变为白色
        clabel.css('color', '#8e44ad');
      }
      else {
        clabel.css('color', '#fff');
      }
    });

    // 文本项目变更
    $('input:text').change(function () {
      if ($(this).attr('lname') == undefined) {
        console.log('不含变更项');
        return;
      }
      var ctext = $.trim($(this).val());
      var ltext = $.trim($(this).attr('ltext'));

      xxbg($(this).attr('name'), ltext, ctext, $(this).attr('lname'), $(this).val());
      if (ctext != ltext) {
        $(this).parent().css('color', '#8e44ad');
      }
      else {
        $(this).parent().css('color', '#000');
      }
      console.log("变更后的值："+ctext);
    });

    // 文本项目变更
    $('input[type=number]').change(function () {
      if ($(this).attr('lname') == undefined) {
        console.log('不含变更项');
        return;
      }
      var ctext = Number($.trim($(this).val()));
      var ltext = Number($.trim($(this).attr('ltext')));

      xxbg($(this).attr('name'), ltext, ctext, $(this).attr('lname'), $(this).val());
      if (ctext != ltext) {
        $(this).parent().css('color', '#8e44ad');
      }
      else {
        $(this).parent().css('color', '#000');
      }
      console.log("变更后的值："+ctext);
    });
  }
});


// 选项变更（变更id， 初始值， 当前文本， 项目名称, 当前值）
function xxbg (idBg, ltext, ctext, lname ,cval) {

  // 遍历是否有存在重复项，要删除
  $("#qtxz").children().each(function () {
    console.log("遍历数据：。。。。。。。。。。。")
    console.log("遍历数据 id：" + $(this).attr('id'));
    console.log("遍历数据 idBg：" + idBg);
    if ($(this).attr('id') == (idBg + 'Bg')) {
      $(this).remove();
      return false;
    }
  });

  // 若当前值与初始值不同时，新增变更项目
  if (ctext != ltext) {
    ctext = ($.trim(ctext) == '') ? '[无]' : ctext;
    ltext = ($.trim(ltext) == '') ? '[无]' : ltext;
    // 新增变更项目
    $("#qtxz").append(
        '<div class="ui-grid-a" id="' + idBg + 'Bg">' +
        '<div class="ui-block-a" style="width: 73%">' +
        '<textarea rows="2" cols="50" readOnly="true" modelId="' + idBg + '" type="htbg" cval="' + cval + '" name="bzList">' + lname + "从" + ltext + '变更为' + ctext + '。</textarea>' +
        '</div>' +
        '<div class="ui-block-b" style="width:25%;float:right">' +
        '<input type="text" name="cpriceList" class="cprice_input" onkeyup="this.value=numberCheck(this.value,0)" placeholder="差价">' +
        '</div>' +
        '</div>'
    ).trigger("create");
  }
}
  // 生成变更项json
  function geBgzc() {
    var bgData = {};
    // 循环合同变更明细，获取符合选项配置的项目
    $('textarea[name=bzList]').each(function () {
      console.log($(this).val() + '-' + $(this).attr('modelId') + '-' + $(this).attr('type') + '-' + $(this).attr('cval'));
      bgData[$(this).attr('modelId')] = $(this).attr('cval');
    });
    var bgDataStr = JSON.stringify(bgData);
    if (bgDataStr != "{}") {
      $('#bgzc').val(bgDataStr);
    }
  }















/*
轻：老幼住24伴侣闭走道
中：
  1、食品家电
  2、上帝我要台835超级库车，商场面积≥5000或≥1000，舞台（除葡萄架），书库，车库，净空不超8货不高于3.5m的超市；工业建筑（丙类）
严重
  1、超市大于3.5m，印刷 酒精制品
  2、葡萄架，摄影棚，沥青制品 （易燃工业）
仓库：超市净空超8仓库
  1、食品烟酒1
  2、丙类
  3、沥青制品

民用建筑和厂房采用湿式系统的设计基本参数
民用建筑和厂房采用湿式系统的设计基本参数

 火灾危险等级 净空高度    喷水强度L/min*㎡       作用面积
轻危险级 净空不超8          4                   160  走道面积
中一                      6
中二                      8                    160
严一                      12                  260
严二                      16
网格栅板吊顶喷头喷水强度按规定值1.3倍。
双连锁作用面积作用面积1.3倍
喷水强度 作用面积 喷头间距

防火分隔水幕 不大于12m L/sm 2      动压0.1Mpa
防护冷却水幕  不大于4m 0.5 L/s*m 每增加1m+0.1超过9m按照1

防护冷却系统 喷头间距1.8-2.4m，设施水平距离不超0.3m，流量高度不大于4m 0.5L/sm 不超过8m
持续喷水时间：
  用于灭火时，应不小于1h，局部应用0.5h
  防护冷却时，应不小于设计所需防火冷却时间
  防火分隔时，应不小于防火分隔处设计耐火时间
橙  红  黄  绿
57 68  79  93
预作用：勿喷 勿充水
雨淋：严重危险二级
自动启泵：
  1、高位消防水箱出水管上的流量开关
  2、消防水泵出水干管的压力开关
  3、报警阀组压力开关

  火灾自动报警系统/传动管传动
  干式 充水时间不能大于1min。打开末端试水装置，排气出水，压力0.05Mpa。自喷系统工作压力不能低于0.05Mpa。
  预作用：単连锁不超2min；

  闭式：
    湿式
    干式
    预作用
    重复启闭的预作用
    防护冷却系统：湿式阀
  开式：
    雨淋系统
    水幕系统：
      防火分隔水幕
      防护冷却水幕


有压水和有压气启动系统用环境温度低于4度和大于70度。
轻：老幼住24伴侣闭走道
中：
  1、
  2、舞台（除葡萄架）、书库、商场≥5000和≥1000地下、停车场（库）、超市<8m物品高度不超3.5m
严重：
  1、超市<8m物品高度超3.5、食品家电
  2、葡萄架下，丙类厂房
仓库：
 1、超市超8位仓库
 2、
 3、

 出吊顶型洒水喷头i吊顶下

 pvc-c 轻中1 湿式，快速响应喷头
 不超过dn80配水干管

 在吊顶下方不只喷头时，吊顶型或下垂型。顶板为水平的轻中一的住宅、宿舍、旅馆办公室 病房 可用边墙型

 喷头的设置要求包括：
  1、同一根配水支管上喷头的间距及相邻配水管的距离，应根据系统设置场所的火灾危险等级、喷头类型和工作压力决定
  2、同一场所内的喷头应布置在用一个平面上，并应贴近顶板安装，使闭式喷头处于有利于接触火灾热气流的位置。直立型、下垂型标准覆盖面积喷头和扩大覆盖面积喷头
  的溅水盘与顶板的距离75,150
  3、在梁间布置喷头，在符合喷头与梁等障碍物之间距离规定的前提下，喷头溅水盘与顶板的距离不应大于550，以避免喷水遭受阻挡，仍不达标时，应在梁底面下方布置喷头。

  局部应用，轻中一，净空不超8，保护区域总建筑面积不超过1千，快速响应喷头，强度不低6L/min*㎡，持续时间0.5h。
  自喷系统同一根配水支管上喷头间距及相邻配水支管间距，根据系统的喷头类型、火灾危险等级、工作压力。 喷头类型 火灾危险等级 工作压力（喷头压力危险）

  配水管道两侧每根配水支管控制的标准流量洒水喷头数量，轻中危险级场所不应超过8只，同时在吊顶上下设置喷头的配水支管，上下侧均不应超过8只。严重危险级及仓库危险级
  严重仓库危险级均不应超过6只。每根配水支管所带喷头数目总计不能超过16个。

  喷头外观标志检查要求：喷头溅水盘或者本体上至少具有型号规格、生产厂商名称（代号）或者商标、生产日期、响应时间指数（RTI）
  严重危险1级：印刷厂、酒精制品、可燃液体制品等工厂的备料与车间，净空高度不超8的物品高度不超3.5的商场
耐火等级不低于二级，且建筑物体积小于等于3000m³的戊类厂房或居住区人数不超500人且建筑高度不超2层的居住区，可不设室外消防给水。
二级三千无，500两层居  不用室外消防给水
54宅男250，不用设备用泵。 住宅小于54 室外≤25 10
室外消火栓保护半径不超过150m，在市政栓保护半径150m内，当室外栓用水量小于15L/s时，可不设室外栓。
消火栓的栓口直径应为65mm，水带长度不超过25m，水枪口径不小于19mm

高层 厂房 库房 室内净空超8的民用，栓口动压不超0.35 13m， 其他0.25 10m

流速 >DN250 2-2.5

高层建筑，最低消火栓口静压大于1MPa，采取分区供水。

一类高公建不应低于0.1MPa，建筑高度超过100m时，不应低于0.15Mpa.
两支两股30m，一支一股50m
减压阀应设置在报警阀前，当连接两个及以上报警阀组时，应设置备用减压阀。
高层民用建筑、总建筑面积超过1万平且层数超过2层的公共建筑和其它重要建筑。
室外消火栓的数量应按其保护半径和室外消防用水量等综合计算确定。
消防水泵应设置备用泵，其性能与工作泵性能一致。
消火栓系统与自动喷水灭火系统宜分别设置消防泵。
室内消火栓官网应布置成环状，当室外栓设计流量不大于20L/s，且室内栓不超过10个时，可枝状。

消防水池补水时间不超过48h，容积超过2000立补水时间不超过96h，容积大于500两格，大于1000两座。设置就地水位显示装置，信号能传到消控室或值班室
同时应有最高和最低报警水位，应设置通气管。
高位消防水池在建筑内设置时，应采用极限不低于2h的隔墙和1.5h楼板与其他部位隔开，甲级门。2+1.5+甲。高位消防水池2+1.5+甲

高位消防水箱有效容积：
1、一类公建36，H》100 50， H>150 100
2、多二公建和一住18，（儿多养猪要发财） 一住>100 36
3、二住12             单二住612
4、21住6
二单住126

高位消防水箱：高层民建、总建筑面积大于1万平且层数超2层公建、重要建筑。
干式消防竖管
1、宜设置在楼梯间休息平台，且仅应配置消火栓栓口
2、应设置消防车供水接口
3、消防车供水接口应设置在首层便于消防车接近和安全的地点
4、竖管顶端应设置自动排气阀。

消防水泵吸水管：
  1、吸水口无吸水井时，应设置旋流防止器；
  2、坡度0.005
  3、避免形成气囊
  4、管径小于DN250时流速1-1.2；≥250流速1.2-1.6m/s

  水泵接合器距离室外消防水泵或消防水池在15-40m
  设置室外消防给水系统：
    1、在城市居住区、工厂、仓库等规划和建筑设计中，必须同时设计消防给水系统；城镇应沿可通行消防车的沿街设置市政消火栓系统。
    2、民用建筑、厂房（仓库）、储罐区、堆场周围；
    3、用于消防救援和消防车停靠的屋面上；
    4、耐火等级不低于二级，且建筑物体积≤3000立的戊类厂房或居住区人数不超500人，且建筑层数不超二层的居住区，可不设置室外消防给水系统。

  消防水泵流量-扬程性能曲线应为无驼峰、无拐点的光滑曲线。
  消火栓：
    1、栓口动压不应大于0.5mpa，超过0.7Mpa时应设置减压装置。
    2、消火栓口直径为65mm，水带长度25m，水枪口径不应小于19mm。
  室内消火栓设置条件：
    1、建筑面积大于300的厂房；
    2、体积大于5000的车站码头机场、商展、病房楼、图书馆等；
    3、特等、甲等，超过800座的剧场电影院、1200座礼堂体育场
    4、建筑高度大于15m或体积大于1万立的办公楼、教学楼、非住宅建筑。
    5、建筑高度大于21m的住宅，高度不大于27m住宅干式消防竖管65栓
    6、国家级文物保护单位的重点砖木或木结构的古建筑
  室外消火栓：
    1、间距120，保护半径150
    2、流量按10-15L/s计算
    3、停车场的室外栓宜沿停车场周围均匀布置，且与最近一排车不宜小于7m，距离加油站或油库不低于15m
    4、甲乙丙类液体储罐区和液化烃石油储罐区，应设在防火堤或防护墙外，数量根据每个储罐的设计流量计算确定，但距离管壁15m范围内的消火栓，不应
    计算在该灌可使用的数量内。
*/
