function doChart() {

  var compChart = echarts.init(document.getElementById('complete'));
  var compOption;

  compOption = {
    title: {
      text:'业绩分析',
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
          offsetCenter: [0, '80%'],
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
      text: '销售风云榜',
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
      data: ['首达区'],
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
    title: {text:'产品分析',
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

  // var gaugeData = [
  //   {
  //     value: 20,
  //     name: '新国标',
  //     title: {
  //       offsetCenter: ['0%', '-30%']
  //     },
  //     detail: {
  //       valueAnimation: true,
  //       offsetCenter: ['0%', '-10%']
  //     }
  //   },
  //   {
  //     value: 40,
  //     name: '环比',
  //     title: {
  //       offsetCenter: ['0%', '15%']
  //     },
  //     detail: {
  //       valueAnimation: true,
  //       offsetCenter: ['0%', '35%']
  //     }
  //   }
  // ];
  // accountedOption = {
  //   title: { text: '数据占比',
  //     textStyle: {
  //       color: '#fff'
  //     }},
  //   series: [
  //     {
  //       type: 'gauge',
  //       radius: '85%',
  //       center: ['50%', '50%'],
  //       startAngle: 90,
  //       endAngle: -270,
  //       pointer: {
  //         show: false
  //       },
  //       progress: {
  //         show: true,
  //         overlap: false,
  //         roundCap: true,
  //         clip: false,
  //         itemStyle: {
  //           borderWidth: 1,
  //           borderColor: '#464646'
  //         }
  //       },
  //       axisLine: {
  //         lineStyle: {
  //           width: 35 // 环宽度
  //         }
  //       },
  //       splitLine: {
  //         show: false,
  //         distance: 0,
  //         length: 10
  //       },
  //       axisTick: {
  //         show: false
  //       },
  //       axisLabel: {
  //         show: false,
  //         distance: 50
  //       },
  //       data: gaugeData,
  //       title: {
  //         fontSize: 14
  //       },
  //       detail: {
  //         width: 50,
  //         height: 14,
  //         fontSize: 14,
  //         color: 'auto',
  //         borderColor: 'auto',
  //         borderRadius: 20,
  //         borderWidth: 1,
  //         formatter: '{value}%'
  //       }
  //     }
  //   ]
  // };

  accountedOption = {
    title: {
      text: '国内外销售数量统计',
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
      text: '销售额分析',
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
      // {   //设置数据系列之1：速度
      // 	name: '速度', type: 'gauge', z: 3,
      // 	min: 0,  //设置速度仪表盘的最小值
      // 	max: 220,  //设置速度仪表盘的最大值
      // 	splitNumber: 22,  //设置速度仪表盘的分隔数目为22
      // 	radius: '50%',  //设置速度仪表盘的大小
      // 	axisLine: { lineStyle: { width: 10 } },
      // 	axisTick: {  //设置坐标轴小标记
      // 		length: 15,  //设置属性length控制线长
      // 		splitNumber: 5,  //设置坐标轴小标记的分隔数目为5
      // 		lineStyle: {  //设置属性lineStyle控制线条样式
      // 			color: 'auto'
      // 		}
      // 	},
      // 	splitLine: { length: 20, lineStyle: { color: 'auto' } },
      // 	title: { textStyle: { fontWeight: 'bolder', fontSize: 20, fontStyle: 'italic' } },
      // 	detail: { textStyle: { fontWeight: 'bolder' } },
      // 	data: [{ value: 40, name: '车速(km/h)' }]
      // },
      // {   //设置数据系列之2：转速
      // 	name: '转速', type: 'gauge',
      // 	center: ['20%', '55%'],  //设置转速仪表盘中心点的位置，默认全局居中
      // 	radius: '35%',  //设置转速油表仪表盘的大小
      // 	min: 0,  //设置转速仪表盘的最小值
      // 	max: 7,  //设置转速仪表盘的最大值
      // 	endAngle: 45,
      // 	splitNumber: 7,  //设置转速仪表盘的分隔数目为7
      // 	axisLine: { lineStyle: { width: 8 } },  //设置属性lineStyle控制线条样式
      // 	axisTick: {  //设置坐标轴小标记
      // 		length: 12,  //设置属性length控制线长
      // 		splitNumber: 5,  //设置坐标轴小标记的分隔数目为5
      // 		lineStyle: {  //设置属性lineStyle控制线条样式
      // 			color: 'auto'
      // 		}
      // 	},
      // 	splitLine: {  //设置分隔线
      // 		length: 20,  //设置属性length控制线长
      // 		lineStyle: {  //设置属性lineStyle（详见lineStyle）控制线条样式
      // 			color: 'auto'
      // 		}
      // 	},
      // 	pointer: { width: 5 },
      // 	title: { offsetCenter: [0, '-30%'], },
      // 	detail: { textStyle: { fontWeight: 'bolder' } },
      // 	data: [{ value: 1.5, name: '转速(x1000 r/min)' }]
      // },
      {   //设置数据系列之3：油表
        name: '月度',
        type: 'gauge',
        center: ['50%', '52%'],  //设置油表仪表盘中心点的位置，默认全局居中
        radius: '80%',  //设置油表仪表盘的大小
        min: 0,  //设置油表仪表盘的最小值
        max: 12,  //设置油表仪表盘的最小值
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
            return v+'百万'
          },
          textStyle: {
            fontSize: 12,
            color: '#fff'
          }
        },
        data: [{ value: 0, name:'月度' }]
      },
      {   //设置数据系列之4：水表
        name: '年度',
        type: 'gauge',
        center: ['50%', '60%'],  //设置水表仪表盘中心点的位置，默认全局居中
        radius: '80%',  //设置水表仪表盘的大小
        min: 0,  //设置水表的最小值
        max: 2,  //设置水表的最大值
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

          // formatter: function (v) {
          // 	switch (v + '') {
          // 		case '2': return 'H';
          // 		case '1': return '年度';
          // 		case '0': return 'C';
          // 	}
          // }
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
            return v+'亿'
          },
          textStyle: {
            fontSize: 12,
            color: '#fff'
          }
        },
        data: [{ value: 0, name: '年度'}]
      }
    ]
  };

  if (fenleiHuanOption && typeof fenleiHuanOption === 'object') {
    fenleiHuanChart.setOption(fenleiHuanOption);
  }

  window.addEventListener('resize', fenleiHuanChart.resize);
  // setInterval(function () {
  // 	// option.series[0].data[0].value = (Math.random() * 100).toFixed(2) - 0;
  // 	// option.series[1].data[0].value = (Math.random() * 7).toFixed(2) - 0;
  // 	option.series[2].data[0].value = (Math.random() * 2).toFixed(2) - 0;
  // 	option.series[3].data[0].value = (Math.random() * 2).toFixed(2) - 0;
  // 	myChart.setOption(option, true);
  // }, 2000);  //每间2秒重新渲染一次，以实现动态效果

  // myChart.setOption(option, true);
  // var fenleiHuan = document.getElementById('fenleiHuan');
  // var fenleiHuanChart = echarts.init(fenleiHuan, null, {
  //   renderer: 'canvas',
  //   useDirtyRect: false
  // });
  // // 定义图表缩放
  // var clientWidth = document.documentElement.clientWidth;
  // // var chartScale = clientWidth / 800;
  // var chartScale = 1.2;
  // var fenleiHuanOption;
  //
  // var blueRich = {
  //   total: {
  //     color: "#000",
  //     fontSize: 12 * chartScale,
  //     align: 'center'
  //   },
  //   white: {
  //     color: "#000",
  //     align: 'center',
  //     fontSize: 22 * chartScale,
  //     padding: [8 * chartScale, 0]
  //   },
  //   hr: {
  //     borderColor: '#bb5566',
  //     width: '100%',
  //     borderWidth: 2 * chartScale,
  //     height: 0
  //   },
  //   e: {
  //     // lineHeight: 10,
  //     height:10* chartScale
  //   }
  // };
  //
  // // var chartColor = ['#40D8C6','#27BCE7', '#4649D3', '#15CEB9','#2F99FF', '#71B5F5','#439CF3','#35B7DC','#42D7E9','#439FF8','#58A6EF','#5456D9'];
  // var pieData = [{
  //   value: 100,
  //   name: '加载中'
  // }];
  //
  // var fenleiHuanOption = {
  //   title: {
  //     text:'销售额分析',
  //     textStyle: {
  //       color: '#fff'
  //     }
  //   },
  //   backgroundColor: 'transparent',
  //   grid: {
  //     top: '5%',
  //     bottom: '5%',
  //     left: '5%',
  //     right: '5%',
  //     containLabel: true
  //   },
  //   // color:chartColor,
  //   // graphic: [{ // 环内txt
  //   //   type: 'text',
  //   //   left: 'center',
  //   //   top: '52%',
  //   //   style: {
  //   //     text: '49',
  //   //     textAlign: 'center',
  //   //     fill: '#000',
  //   //     width: 30,
  //   //     height: 30,
  //   //     fontSize: 30 * chartScale,
  //   //     fontFamily: "Microsoft YaHei"
  //   //   }
  //   // }
  //   // ,{
  //   //   type: 'text',
  //   //   left: 'center',
  //   //   top: '60%',
  //   //   style: {
  //   //     text:'合计',
  //   //     textAlign: 'center',
  //   //     fill: '#000',
  //   //     width: 30,
  //   //     height: 30,
  //   //     fontSize: 28 * chartScale,
  //   //     fontFamily: "Microsoft YaHei"
  //   //   }
  //   // }
  //   // ],
  //   series: [{
  //     type: 'pie',
  //     radius: ['30%', '75%'], //将内半径设大显示成圆环图
  //     center: ['50%', '60%'],
  //     data: pieData.sort(function(a, b) {
  //       return b.value - a.value;
  //     }),
  //     label: {
  //       formatter: function(params) {
  //         return (
  //             // "{b|"+params.name +" }\n{hr|}\n{c|" +params.percent.toFixed(1) +"%}"+" " +"{e|●}"
  //             // "{b|"+params.name +" }\n{hr|}\n{e|●}{c|" +params.percent.toFixed(1) +"%}"
  //
  //             // "{b|"+params.name +" }\n{hr|}\n{c|" +params.percent.toFixed(1) +"%}"
  //             "{b|"+params.name +" }\n{c|" +params.percent.toFixed(1) +"%}"
  //         );
  //       },
  //       verticalAlign: 'middle',
  //       padding: [10, -65],
  //       // height: 24 * chartScale,
  //       rich: {
  //         b: {
  //           lineHeight: 15,
  //           color: "#000",
  //           align: 'center',
  //           fontSize:10 * chartScale
  //         },
  //         c: {
  //           lineHeight: 10,
  //           color: "#000",
  //           align: 'center',
  //           fontSize:10 * chartScale
  //         },
  //         e: {
  //           // lineHeight: 10,
  //           height:15 * chartScale
  //         },
  //         hr: {
  //           borderColor: '#bb5566',
  //           width: '100%',
  //           borderWidth: 2 * chartScale,
  //           height: 0
  //         }
  //       }
  //     },
  //     labelLine: {
  //       normal: {
  //         show:false,
  //         length: 10,
  //         length2: 60
  //       }
  //     }
  //   }]
  // };

  // if (fenleiHuanOption && typeof fenleiHuanOption === 'object') {
  //   fenleiHuanChart.setOption(fenleiHuanOption);
  // }
  //
  // window.addEventListener('resize', fenleiHuanChart.resize);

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
      url: "queryMonthly",//请求路径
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
  alert(date);
  console.log(data)
  $('#ymt').html($('#yearMonth').val().replace("-", '年') + '月');
  compChart.setOption({series: [{data: [{value: Math.round(data.m11d == null ? 0 : data.m11d)}]}]});
  $('#m11xd').html('');
  $('#m11tc').html('');
  $('#m11td').html('0');
  $('#m11xd').html((data.m11xd != null) ? data.m11xd : 0);
  $('#m11tx').html((data.m11tx != null) ? data.m11tx : 0);
  $('#m11td').html((data.m11td != null) ? data.m11td : 0);

  // console.log(data);
  zjpmOption = {
    yAxis: {data: data.m12n},
    series: [{data: data.m12d}]
  };

  // console.log(zjpmOption);
  yxsfybChart.setOption(zjpmOption);
  prodInfoChart.setOption({xAxis: {data: data.m21n}, series: [{data: data.m21d}]});

  $('#mt').remove();
  $('#m01').html('');
  $('#m221').html('');
  $('#m222').html('');
  $('#m223').html('');
  $('#m224').html('');
  $('#m225').html('');
  $('#m01').html(data.m01d);
  $('#m221').html(data.m221d);
  $('#m222').html(data.m222d);
  $('#m223').html(data.m223d);
  $('#m224').html(data.m224d);
  $('#m225').html(data.m225d);
  $('#monthlyXl').append('<p id="mt" style="margin-top: -18px;">' + (data.m21t === undefined ? 0 : data.m21t) + '</p>');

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
  accountedChart.setOption({yAxis: {data: data.m31n}, series: [{data: data.m31d}]});
  zjpmChart.setOption({yAxis: {data: data.m32n}, series: [{data: data.m32d}]});
  // fenleiHuanChart.setOption({series: [{data: data.monthSales},{data: data.yearSales}]});
  fenleiHuanChart.setOption({series: [{data: [{ value: (data.monthSales == null ? 0 : data.monthSales), name:'月度' }]},{data: [{ value: (data.yearSales == null ? 0 : data.yearSales), name:'年度' }]}]});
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