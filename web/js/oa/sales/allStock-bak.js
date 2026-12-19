function initF() {
  $(function () {
    $.ajax({
      type: 'POST',
      url: 'queryAllKucun',
      contentType: 'application/json;charset=UTF-8', //发送信息至服务器时内容编码类型
      traditional: true, //传统的方式来序列化数据
      // data:JSON.stringify($("#salesTask").serializeObject()),
      success: function (br) {
        var one = beforeBs(br);
        var t2 = getSt(one);
        var jj = getBsJson(one, t2);
        var jjj = JSON.parse(jj);

        $('#total').html(jjj.total + '台');

        var ywtr = '<tr><td align="center">业务订单</td>';
        var txtr = '<tr><td align="center">投降订单</td>';
        var gstr = '<tr><td align="center">公司订单</td>';
        var hjtr = '<tr><td align="center" style="color: blue">合计数量</td>';

        var ywt = 0;
        var txt = 0;
        var gst = 0;
        var hjt = 0;

        var len = jjj.gsList.length;
        for (var i = 0; i < len; i++) {
          var yw = jjj.ywList[i];
          var tx = jjj.txList[i];
          var gs = jjj.gsList[i];
          var hj = jjj.hjList[i];
          ywtr += '<td align="center">' + ((yw == 0) ? '' : yw) + '</td>';
          txtr += '<td align="center">' + ((tx == 0) ? '' : tx) + '</td>';
          gstr += '<td align="center">' + ((gs == 0) ? '' : gs) + '</td>';
          hjtr += '<td align="center" style="color: blue">' + hj + '</td>';

          ywt += parseInt(yw);
          txt += parseInt(tx);
          gst += parseInt(gs);
          hjt += parseInt(hj);
        }
        $('#stockTable').append(ywtr + '<td align="center" style="color: blue">' + ywt + '</td></tr>');
        $('#stockTable').append(txtr + '<td align="center" style="color: blue">' + txt + '</td></tr>');
        $('#stockTable').append(gstr + '<td align="center" style="color: blue">' + gst + '</td></tr>');
        $('#stockTable').append(hjtr + '<td align="center" style="color: red">' + hjt + '</td></tr>');

        $("#stockTable tr:even").addClass("even");


        // 图表
        var dom = document.getElementById('allStockBi');
        var myChart = echarts.init(dom, 'd', {
          renderer: 'canvas',
          useDirtyRect: false
        });
        // console.log(result);
        var option = {
          "grid": {
            "bottom": "3%",
            "containLabel": true,
            "left": "3%",
            "right": "4%"
          },
          "legend": {
            "data": ["业务订单", "投降订单", "公司订单"]
          },
          "series": [{
            "data": [],
            "itemStyle": {
              "normal": {
                "show": true
              }
            },
            "name": "业务订单",
            "type": "line",
            smooth: true
          }, {
            "data": [],
            "itemStyle": {
              "normal": {
                "show": true
              }
            },
            "name": "投降订单",
            "type": "line",
            smooth: true
          }, {
            "data": [],
            "itemStyle": {
              "normal": {
                "show": true
              }
            },
            "name": "公司订单",
            "type": "line",
            smooth: true
          }],
          "title": {
            "text": "订单库存"
          },
          "toolbox": {
            "toolbox": {
              "feature": true
            }
          },
          "tooltip": {
            "trigger": "axis"
          },
          "xAxis": {
            "boundaryGap": false,
            "data": ["7天内", "7-15天", "15-45天", "1.5-2月", "2-3月", "3-6月", "6-12月", "1-1.5年", "1.5-2年", "2-2.5年", "2.5年以上"],
            "type": "category"
          },
          "yAxis": {
            "type": "value"
          }
        };

        if (option && typeof option === 'object') {
          myChart.setOption(option);
        }
        window.addEventListener('resize', myChart.resize);

        myChart.setOption({
          series: [{
            data: jjj.ywList,
            name: "业务订单"
          }, {
            data: jjj.txList,
            name: "投降订单"
          }, {
            data: jjj.gsList,
            name: "公司订单"
          }]
        })
      }
    });
  })
}