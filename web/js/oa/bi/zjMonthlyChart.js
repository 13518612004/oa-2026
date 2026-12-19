function doChart() {

  var compChart = echarts.init(document.getElementById('complete'));
  var compOption;

  compOption = {
    title: {
      text:'总合格率',
      textStyle: {
        color: '#fff'
      }
    },
    series: [
      {
        type: 'gauge',
        radius: '80%',
        center: ['50%', '50%'],
        min: 0,
        max: 100,
        splitNumber: 4,
        axisLine: {
          lineStyle: {
            width: 15, // 弧边宽度
            color: [
              [0.25, '#67e0e3'],
              [0.5, '#37a2da'],
              [0.75, '#11666d'],
              [1, '#fd666d']
            ]
          }
        },
        pointer: { // 指针颜色
          // length: 25,
          itemStyle: {
            color: 'auto'
          }
        },
        axisTick: { // 内点
          distance: 6,
          // length: 4,
          lineStyle: {
            color: '#fff',
            width: 1
          }
        },
        splitLine: { // 外长线
          distance: -10,
          // length: 10,
          lineStyle: {
            color: '#fff',
            width: 0
          }
        },
        // 控制内环字
        axisLabel: {
          color: 'auto',
          distance: 30,
          fontSize: 14
        },
        detail: {
          valueAnimation: true,
          offsetCenter: [0, '100%'],
          formatter: '{value}%',
          color: 'auto'
        },
        data: [
          {
            value: 100
          }
        ]
      }
    ]
  };

  // setInterval(function () {
  //   compChart.setOption({series: [{data: [{value: +(Math.random() * 100).toFixed(0)}]}]});
  // }, 2000);

  if (compOption && typeof compOption === 'object') {
    compChart.setOption(compOption);
  }
  window.addEventListener('resize', compChart.resize);

  ///////////////月销售风云榜/////////////////
  var yxsfybChart = echarts.init(document.getElementById('yxsfyb'), null, {
    renderer: 'canvas',
    useDirtyRect: false
  });

  var yxsfybOption;

  yxsfybOption = {
    title: {
      text: '班组台数',
      textStyle: {
        color: '#fff'
      }
    },
    grid: { // 折线边距
      x:70,
      y:40,
      x2:20,
      y2:20
    },
    // grid: {
    //   containLabel: true
    // },
    yAxis: {
      type: 'category',
      axisLabel: {
        textStyle: {
          color: '#fff'
        }
      },
      data: ['大梁组', '底盘焊接'],
      splitLine: {
        show: false
      },
      axisLine: {
        show: false
      },
      axisTick: {
        show: false
      }
    },
    xAxis: {
      type: 'value',
      show: false
    },
    series: [
      {
        data: [0],
        label: {
          position: 'insideRight',
          show: true
        },

        type: 'bar',
        showBackground: false,
        backgroundStyle: {
          color: 'rgba(180, 180, 180, 0.1)'
        }
      }
    ]
  };

  if (yxsfybOption && typeof yxsfybOption === 'object') {
    yxsfybChart.setOption(yxsfybOption);
  }

  window.addEventListener('resize', yxsfybChart.resize);

  //////////////////////////// 产品分析 ///////////////////////////////
  var prodInfoChart = echarts.init(document.getElementById('prodInfo'));
  var prodInfoOption;

  prodInfoOption = {
    title: {text:'班组合格率',
      textStyle: {
        color: '#fff'
      }},
    grid: { // 折线边距
      x:40,
      y:55,
      x2:40,
      y2:40
    },
    xAxis: {
      type: 'category',
      axisLabel: {
        textStyle: {
          color: '#fff'
        }
      },
      // data: ['新国标', '老国标', 'Wed', 'Thu', 'Fri', 'Sat', 'Sun'],

      axisTick: {
        //取消刻度线
        show: false
      },
      axisLine: {
        show: true
      }
    },
    yAxis: {
      type: 'value',
      axisLabel: {
        textStyle: {
          color: '#fff'
        }
      }
      // y轴分隔线
      ,splitLine: {
        show: true,
        lineStyle: {
          color: "#0A0D49" // 31
        }
      }
    },
    series: [
      {
        data: [0, 0, 0, 0, 0, 0, 0],
        label: { // 数据标签
          position: 'outside', // right 位置
          show: true,
          color: "#fff",
          // textStyle: {
          //   color: "#fff"
          // }
          // fontSize: 14,
          // distance: 10, // 距离
          // formatter: '{c} 台' // 显示的数据
        },
        type: 'bar',
        barWidth: 30, // 柱子宽度
        // showBackground: true, 背景色
        // backgroundStyle: {
        //   color: 'rgba(180, 180, 180, 0.01)'
        // },
        itemStyle: {
          // 柱形图圆角左上角 右上角 右下角 左下角
          barBorderRadius: [5, 5, 0, 0],
          color: new echarts.graphic.LinearGradient(0, 0, 0, 1, [
            { offset: 0, color: '#14BFF8' },
            { offset: 0.5, color: '#073BfD' },
            { offset: 1, color: '#073B7D' }
          ])
        }
      }
    ]
  };

  prodInfoOption && prodInfoChart.setOption(prodInfoOption);
  //////////////////////////////////////////
  var monthlyCom = document.getElementById('monthlyCom');
  var monthlyComChart = echarts.init(monthlyCom, null, {
    renderer: 'canvas',
    useDirtyRect: false
  });

  var monthlyComOption;

  monthlyComOption = {
    title: {
      text: '趋势分析',
      textStyle: {
        color: '#fff'
      }
    },
    tooltip: {
      trigger: 'axis',
      axisPointer: {
        type: 'cross',
        label: {
          backgroundColor: '#6a79ff'
        }
      }
    },
    toolbox: {
      feature: {
        // saveAsImage: {}
      }
    },
    grid: {
      left: '3%',
      right: '4%',
      bottom: '3%',
      containLabel: true
    },
    xAxis: [
      {
        type: 'category',
        boundaryGap: false,
        axisLabel: {
          textStyle: {
            color: '#fff'
          }
        },
        data: ['1月', '2月', '3月', '4月', '5月', '6月', '7月', '8月', '9月', '10月', '11月', '12月']
      }
    ],
    yAxis: [{
      type: 'value',
      axisLabel: {
        textStyle: {
          color: '#fff'
        }
      },
      splitLine: {
        lineStyle: {
          color: "#0A0D49" // 31
        }
      }
    }
    ],
    series: [
      {
        type: 'line',
        stack: 'Total',
        smooth: true,
        areaStyle: {},
        emphasis: {
          focus: 'series'
        },
        label: { // 数据标签
          position: 'outside', // right 位置
          show: true,
          color: "#fff",
          // textStyle: {
          //   color: "#fff"
          // }
          // fontSize: 14,
          // distance: 10, // 距离
          // formatter: '{c} 台' // 显示的数据
        },
        data: [0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0]
      }
    ]
  };

  if (monthlyComOption && typeof monthlyComOption === 'object') {
    monthlyComChart.setOption(monthlyComOption);
  }

  window.addEventListener('resize', monthlyComChart.resize);


  // 占比 ==========
  var accounted = document.getElementById('accounted');
  var accountedChart = echarts.init(accounted, null, {
    renderer: 'canvas',
    useDirtyRect: false
  });

  var accountedOption;

  accountedOption = {
    title: {
      text: '班组考核',
      textStyle: {
        color: '#fff'
      }
    },
    grid: { // 折线边距
      x:65,
      y:40,
      x2:40,
      y2:40
    },
    yAxis: {
      type: 'category',
      axisLabel: {
        textStyle: {
          color: '#fff'
        }
      },
      data: ['下料组', '大梁组', '底盘组装', '底盘焊接'],
      splitLine: {
        show: false
      },
      axisLine: {
        show: false
      },
      axisTick: {
        show: false
      }
    },
    xAxis: {
      type: 'value',
      show: false
    },
    series: [
      {
        data: [0, 0, 0, 0],
        label: {
          position: 'insideRight',
          show: true
        },

        type: 'bar',
        showBackground: false,
        backgroundStyle: {
          color: 'rgba(180, 180, 180, 0.1)'
        }
      }
    ]
  };
  /*  setInterval(function () {
      gaugeData[0].value = +(Math.random() * 100).toFixed(2);
      gaugeData[1].value = +(Math.random() * 100).toFixed(2);
      accountedChart.setOption({
        series: [
          {
            data: gaugeData,
            pointer: {
              show: false
            }
          }
        ]
      });
    }, 2000);*/

  if (accountedOption && typeof accountedOption === 'object') {
    accountedChart.setOption(accountedOption);
  }

  window.addEventListener('resize', accountedChart.resize);


  ////////////////////////// 战区排名 ////////////////////////
  var zjpmChart = echarts.init(document.getElementById('zjpm'), null, {
    renderer: 'canvas',
    useDirtyRect: false
  });

  var zjpmOption;

  zjpmOption = {
    title: {
      text: '战区销量',
      textStyle: {
        color: '#fff'
      }
    },
    grid: { // 折线边距
      x:65,
      y:40,
      x2:40,
      y2:40
    },

    lineStyle:{
      color:"#333", //颜色，'rgb(128, 128, 128)'，'rgba(128, 128, 128, 0.5)'，支持线性渐变，径向渐变，纹理填充
      shadowColor:"red", //阴影颜色
      shadowOffsetX:0, //阴影水平方向上的偏移距离。
      shadowOffsetY:0, //阴影垂直方向上的偏移距离
      shadowBlur:10, //图形阴影的模糊大小。
      type:"solid", //坐标轴线线的类型，solid，dashed，dotted
      width:1, //坐标轴线线宽
      opacity:1, //图形透明度。支持从 0 到 1 的数字，为 0 时不绘制该图形
    },


    // grid: {
    //   containLabel: true
    // },
    yAxis: {
      type: 'category',
      axisLabel: {
        textStyle: {
          color: '#fff'
        }
      },
      data: ['华北战区', '华南战区', '鲁南战区', '网销大区'],
      splitLine: {
        show: false
      },
      axisLine: {
        show: false
      },
      axisTick: {
        show: false
      }
    },
    xAxis: {
      type: 'value',
      show: false
    },
    series: [
      {
        data: [0, 0, 0, 0],
        label: {
          position: 'insideRight',
          show: true
        },

        type: 'bar',
        showBackground: false,
        backgroundStyle: {
          color: 'rgba(180, 180, 180, 0.1)'
        }
      }
    ]
  };

  if (zjpmOption && typeof zjpmOption === 'object') {
    zjpmChart.setOption(zjpmOption);
  }

  window.addEventListener('resize', zjpmChart.resize);
  ////////////////////////// 环比例 ////////////////////////
  //基于准备好的DOM，初始化ECharts图表
  // var myChart = echarts.init(document.getElementById("main"));

  var fenleiHuan = document.getElementById('fenleiHuan');
  var fenleiHuanChart = echarts.init(fenleiHuan, null, {
    renderer: 'canvas',
    useDirtyRect: false
  });

  //指定图表的配置项和数据
  var fenleiHuanOption = {  //指定图表的配置项和数据
    // backgroundColor: 'rgba(128, 128, 128, 0.9)',  //rgba设置透明度0.1
    title: {  //配置标题组件
      text: '考核统计',
      x: 'left',
      // y: 100,
      show: true,  //设置是否显示标题，默认true
      offsetCenter: [50, "20%"],  //设置相对于仪表盘中心的偏移
      textStyle: {
        // fontFamily: "黑体",  //设置字体名称，默认宋体
        // color: "blue",  //设置字体颜色，默认#333
        color: "#fff",
        // fontSize: 20,  //设置字体大小，默认15
      }
    },
    tooltip: { formatter: "{a} <br/>{c}" },  //配置提示框组件
    series: [  //配置数据系列，共有4个仪表盘
      {   //设置数据系列之3：油表
        name: '总额',
        type: 'gauge',
        center: ['50%', '52%'],  //设置油表仪表盘中心点的位置，默认全局居中
        radius: '80%',  //设置油表仪表盘的大小
        min: 0,  //设置油表仪表盘的最小值
        max: 6000,  //设置油表仪表盘的最小值
        startAngle: 180,
        endAngle: 0,
        splitNumber: 4,  //设置油表的分隔数目为10
        //设置属性lineStyle控制线条样式
        axisTick: {  //设置坐标轴小标记
          splitNumber: 2,  //设置小标记分隔数目为5
          length: 5,  //设置属性length控制线长
          lineStyle: {  //设置属性lineStyle控制线条样式
            color: 'auto'
            // color: '#f00'
          }
        },
        axisLine: {            // 坐标轴线 弧度
          lineStyle: {       // 属性lineStyle控制线条样式
            width: 8,
            // color: [[0.2, '#c23531'], [0.8, '#63869e'], [1, '#91c7ae']]
            color: [[2, '#D1816F']]
          }
        },
        axisLabel: { // 格式化值的显示
          // formatter: function (v) {
          // 	switch (v + '') {
          // 		case '0': return 'E';
          // 		case '10': return '月度';
          // 		case '20': return 'F';
          // 	}
          // }
          textStyle: {
            // color: '#fff'
            color: 'auto'
          }
        },
        splitLine: {  //设置分隔线 刻度线
          length: 5,  //设置属性length控制线长
          lineStyle: {  //设置属性lineStyle（详见lineStyle）控制线条样式
            color: 'auto'
            // color: '#f00'
          }
        },
        pointer: { // 指针
          width: 3,
          length: 10,
          offsetCenter: [0, '-78%'], // 距离中间位置
          itemStyle: {  //设置属性lineStyle（详见lineStyle）控制线条样式
            color: 'auto'
            // color: '#f00'
          }
        },  //设置油表的指针宽度为4; 长度默认
        title: { show: true,
          offsetCenter: [0, '-0%'],
          textStyle: {
            fontSize: 16,
            color: '#fff'
          }
        },
        detail: {
          show: true,
          offsetCenter: [0, '-25%'],
          formatter: function(v) {
            return v+'元'
          },
          textStyle: {
            fontSize: 12,
            color: '#fff'
          }
        },
        data: [{ value: 0, name:'总额' }]
      },
      {   //设置数据系列之4：水表
        name: '单台',
        type: 'gauge',
        center: ['50%', '60%'],  //设置水表仪表盘中心点的位置，默认全局居中
        radius: '80%',  //设置水表仪表盘的大小
        min: 0,  //设置水表的最小值
        max: 500,  //设置水表的最大值
        startAngle: 315,
        endAngle: 225,
        splitNumber: 2,  //设置分隔数目
        axisLine: {  //设置坐标轴线
          lineStyle: {       // 属性lineStyle控制线条样式
            width: 8,
            // color: [[0.2, '#c23531'], [0.8, '#63869e'], [1, '#91c7ae']]
            // color: [[2, '#D19A66']]
            color: [[2, '#D19A66']]
          }
        },
        axisTick: { show: false },  //设置不显示坐标轴小标记
        axisLabel: {
          textStyle: {
            color: 'auto'
          }
        },
        splitLine: {  //设置分隔线
          length: 5,  //设置属性length控制线长
          lineStyle: {  //设置属性lineStyle（详见lineStyle）控制线条样式
            color: 'auto'
          }
        },
        pointer: {
          //设置水表的指针宽度为2
          width: 3,
          //设置指针长短
          // length: "12%"
          length: 12,
          offsetCenter: [0, '-78%'],
          itemStyle: {
            color: 'auto'
          }
        },
        title: {
          show: true,
          offsetCenter: [0, '20%'],
          textStyle: {
            fontSize: 16,
            color: '#fff'
          }
        },
        detail: {
          show: true,
          offsetCenter: [0, '40%'],
          formatter: function(v) {
            return v+'元'
          },
          textStyle: {
            fontSize: 12,
            color: '#fff'
          }
        },
        data: [{ value: 0, name: '单台'}]
      }
    ]
  };

  if (fenleiHuanOption && typeof fenleiHuanOption === 'object') {
    fenleiHuanChart.setOption(fenleiHuanOption);
  }

  window.addEventListener('resize', fenleiHuanChart.resize);

  setTimeout(function () {
    queryM_D(compChart, yxsfybChart, prodInfoChart, monthlyComChart, accountedChart, zjpmChart, fenleiHuanChart);
  }, 1000);

  setInterval(function () {
    queryM_D(compChart, yxsfybChart, prodInfoChart, monthlyComChart, fenleiHuanChart);
  }, 1000*60*30);
}
function queryM_D(compChart, yxsfybChart, prodInfoChart, monthlyComChart, accountedChart, zjpmChart, fenleiHuanChart) {
  if ($('#yearMonthV').val() < $('#yearMonth').val()) {
    alert("【"+$('#yearMonth').val()+"】查无数据!");
  } else {
    $.ajax({
      url: "queryZjMonthly",//请求路径
      type: 'post',
      data: JSON.stringify({'yearMonth': $('#yearMonth').val()}),
      // dataType: 'json',
      contentType: "application/json;charset=utf-8",
      success: function (data) {
        showd(data, compChart, yxsfybChart, prodInfoChart, monthlyComChart, accountedChart, zjpmChart, fenleiHuanChart);
      },
      error: function (data) {
        // alert("失败啦：" + data);
        console.log("加载失败:" + JSON.stringify(data));
      }
    });
  }
}

// 显示数据
function showd(d, compChart, yxsfybChart, prodInfoChart, monthlyComChart, accountedChart, zjpmChart, fenleiHuanChart) {
  var b = beforeBs(d);
  var s = getSt(b);
  var data = JSON.parse(getBsJson(b,s));
  // alert(data);
  console.log(data);
  $('#ymt').html($('#yearMonth').val().replace("-", '年') + '月');
  // compChart.setOption({series: [{data: [{value: Math.round(data.teamsHglTotal == null ? 0 : data.teamsHglTotal)}]}]});
  compChart.setOption({series: [{data: [{value: data.teamsHglTotal}]}]});
  /*$('#m11xd').html('');
  $('#m11tc').html('');
  $('#m11td').html('0');
  $('#m11xd').html((data.m11xd != null) ? data.m11xd : 0);
  $('#m11tx').html((data.m11tx != null) ? data.m11tx : 0);
  $('#m11td').html((data.m11td != null) ? data.m11td : 0);*/

  // console.log(data);
  zjpmOption = {
    yAxis: {data: data.teams},
    series: [{data: data.teamsCount}]
  };

  // console.log(zjpmOption);
  yxsfybChart.setOption(zjpmOption);
  prodInfoChart.setOption({xAxis: {data: data.teams}, series: [{data: data.teamsHgl}]});

  $('#mt').remove();
  $('#m01').html('');
 /* $('#m221').html('');
  $('#m222').html('');
  $('#m223').html('');
  $('#m224').html('');
  $('#m225').html('');*/
  $('#m01').html(data.qualityCount);
  /*$('#m221').html(data.m221d);
  $('#m222').html(data.m222d);
  $('#m223').html(data.m223d);
  $('#m224').html(data.m224d);
  $('#m225').html(data.m225d);*/
  // $('#monthlyXl').append('<p id="mt" style="margin-top: -18px;">' + (data.m21t === undefined ? 0 : data.m21t) + '</p>');

  monthlyComChart.setOption({xAxis: {data: data.m23n}, series: [{data: data.m23d}]});

  // gaugeData[0].value = data.m31[0];
  // gaugeData[1].value = data.m31[1];
  // accountedChart.setOption({
  //   series: [
  //     {
  //       data: gaugeData,
  //       pointer: {
  //         show: false
  //       }
  //     }
  //   ]
  // });
  accountedChart.setOption({yAxis: {data: data.teamKhNames}, series: [{data: data.teamKhMoneyList}]});
  zjpmChart.setOption({yAxis: {data: data.m32n}, series: [{data: data.m32d}]});
  // fenleiHuanChart.setOption({series: [{data: data.monthSales},{data: data.yearSales}]});
  fenleiHuanChart.setOption({series: [{data: [{ value: (data.teamKhTotal == null ? 0 : data.teamKhTotal), name:'总额' }]},{data: [{ value: (data.teamKhUinit == null ? 0 : data.teamKhUinit), name:'单台' }]}]});


  // 不合格明细
  var bhgDetials = data.teamBhgDetails;
  if (bhgDetials.length > 0) {
    var tableTr = "<tr style='color: #fff'>";
    var index;
    for (index in bhgDetials) {
      console.log(bhgDetials[index].teamName);
      tableTr += "<tr style='color: #fff'>"
        + "<td>"+ (Number(index)+1) +"</td>"
        + "<td>"+bhgDetials[index].teamName+"</td>"
        + "<td>"+bhgDetials[index].contractNo+"</td>"
        + "<td>"+bhgDetials[index].remark+"</td>"
        + "<td align='right'>"+(bhgDetials[index].khMoney != null ? bhgDetials[index].khMoney : 0) +"</td>"
        + "</tr>";
    }
    $('#teamBhgDetail tbody').empty();
    $('#teamBhgDetail tbody').append(tableTr);
    $('#teamBhgDetail tbody tr:even').css("background", "#1F2030");
  }
}

$(function () {
  jeDate("#yearMonth",{format: "YYYY-MM", isinitVal:true});
  // 绑定change监听
  $('#yearMonth').bind('input propertychange', function() {
    $('#result').html($(this).val().length + ' characters');
  });
  $('#result').hover(function () {
    $('#sel').show(200);
  });
  $('#query').click(function () {
    if($('#yearMonth').val() == '') {
      alert('销售年月不能为空！');
    }else {
      doChart();
    }
    $('#sel').hide(200);
  });
});