// $(function(){
//   getMonthAvgBar(data);
//   avgYear(yearCost);
//   avgMonthly(monthList, costList);
// });

// 月均单台成本（横柱状图）
function getMonthAvgBar(data) {
  // 每月单台成本
  var chartDom = document.getElementById('processMcostMonth');
  var myChart = echarts.init(chartDom);
  var option;

  option = {
    title: {
      text: '月均成本/台'
    },
    tooltip: {
      trigger: 'axis',
      axisPointer: {
        type: 'shadow'
      }
    },
    legend: {},
    grid: {
      left: '3%',
      right: '4%',
      bottom: '3%',
      containLabel: true
    },
    xAxis: {
      type: 'value',
      boundaryGap: [0, 0.01]
    },
    yAxis: {
      type: 'category',
      data: data.months
    },
    series: [
      {
        type: 'bar',
        data: data.monthlyMcost,
        // 显示数值
        itemStyle: {
          normal: {
            label: {
              show: true
            }
          }
        }
      }
    ]
  };

  option && myChart.setOption(option);
}

// 全年平均
function avgYear(yearCost) {
  var dom2 = document.getElementById('yearAvg');
  var myChart = echarts.init(dom2, null, {
    renderer: 'canvas',
    useDirtyRect: false
  });
  var app = {};

  var option;

  option = {
    title: {
      text: '年均成本/台'
    },
    grid: {
      left: -20,
      bottom: 0,
      containLabel:true
    },
    series: [
      {
        type: 'gauge',
        startAngle: 180,
        endAngle: 0,
        min: 0,
        max: 4,
        splitNumber: 8,
        itemStyle: {
          color: '#58D9F9',
          shadowColor: 'rgba(0,138,255,0.45)',
          shadowBlur: 10,
          shadowOffsetX: 2,
          shadowOffsetY: 2
        },
        progress: {
          show: true,
          roundCap: true,
          width: 10
        },
        pointer: {
          icon: 'path://M2090.36389,615.30999 L2090.36389,615.30999 C2091.48372,615.30999 2092.40383,616.194028 2092.44859,617.312956 L2096.90698,728.755929 C2097.05155,732.369577 2094.2393,735.416212 2090.62566,735.56078 C2090.53845,735.564269 2090.45117,735.566014 2090.36389,735.566014 L2090.36389,735.566014 C2086.74736,735.566014 2083.81557,732.63423 2083.81557,729.017692 C2083.81557,728.930412 2083.81732,728.84314 2083.82081,728.755929 L2088.2792,617.312956 C2088.32396,616.194028 2089.24407,615.30999 2090.36389,615.30999 Z',
          length: '55%',
          width: 8,
          offsetCenter: [0, '5%']
        },
        axisLine: {
          roundCap: true,
          lineStyle: {
            width: 18
          }
        },
        axisTick: {
          splitNumber: 2,
          lineStyle: {
            width: 2,
            color: '#999'
          }
        },
        splitLine: {
          length: 12,
          lineStyle: {
            width: 3,
            color: '#999'
          }
        },
        axisLabel: {
          distance: 30,
          color: '#999',
          fontSize: 20
        },
        title: {
          show: false
        },
        detail: {
          backgroundColor: '#fff',
          borderColor: '#999',
          borderWidth: 0,
          width: '140%',
          lineHeight: 50,
          height: 45,
          borderRadius: 8,
          offsetCenter: [0, '35%'],
          valueAnimation: true,
          formatter: function (value) {
            return '{value|' + value.toFixed(4) + '}{unit|万元}';
          },
          rich: {
            value: {
              fontSize: 50,
              fontWeight: 'bolder',
              color: '#777'
            },
            unit: {
              fontSize: 20,
              color: '#999',
              padding: [0, 0, -20, 10]
            }
          }
        },
        data: [
          {
            value: yearCost/10000
          }
        ]
      }
    ]
  };

  if (option && typeof option === 'object') {
    myChart.setOption(option);
  }
  window.addEventListener('resize', myChart.resize);
}

// 每月成本
function avgMonthly(monthList, costList) {
  // 每月单台成本
  var chartDom = document.getElementById('processMcostMonth');
  var myChart = echarts.init(chartDom);
  var option;

  option = {
    title: {
      text: '月均成本/台'
    },
    tooltip: {
      trigger: 'axis',
      axisPointer: {
        type: 'shadow'
      }
    },
    legend: {},
    grid: {
      left: '3%',
      right: '4%',
      bottom: '3%',
      containLabel: true
    },
    xAxis: {
      type: 'value',
      boundaryGap: [0, 0.01]
    },
    yAxis: {
      type: 'category',
      data: monthList
    },
    series: [
      {
        type: 'bar',
        data: costList,
        // 显示数值
        itemStyle: {
          normal: {
            label: {
              show: true
            }
          }
        }
      }
    ]
  };

  option && myChart.setOption(option);
}