
  $(function () {

    console.log("加载create。js");
    $.ajax({
      type: 'POST',
      url: 'queryForCreateFinal',
      contentType: 'application/json;charset=UTF-8', //发送信息至服务器时内容编码类型
      traditional: true, //传统的方式来序列化数据
      // data:JSON.stringify($("#salesTask").serializeObject()),
      data:JSON.stringify({"contractId" : $("#contractId").val(), "qualityJd": $('#qualityJd').val(), "finalQuality": $('#finalQuality').val()}),
      success: function (jsonData) {
        console.log("返回值："+JSON.stringify(jsonData));
        var code = jsonData.code;
        jsonData = jsonData.data;
        if (code == -1) {
          $('#caokong').empty();
          $('#caokong').append("<div>暂无权限！</div>");
        }
        // 查看终检明细
        else if (code == 1) {
          $('#caokong').hide();
          var doms;
          var key;
          for (key in jsonData) {
            doms = '<tr><td><label style="font-size: 1em;font-weight: bold;">'+(Number(key)+1)+'、'+jsonData[key].title.replace(';', '<br>')+'</label></td></tr>'
              + '<tr><td>结果：'+jsonData[key].result;
            if ($.trim(jsonData[key].remark) != '') {
              doms += '<br>备注：'+jsonData[key].remark;
            }

            if (jsonData[key].khMoney != undefined) {
              doms += '<br>考核：'+formatMoney(jsonData[key].khMoney);
              var moneyList = jsonData[key].data;
              var index;
              doms += '<br>明细：';
              for (index in moneyList) {
                doms += '<br>'+moneyList[index].teamName + formatMoney(moneyList[index].teamMoney)+'；';
              }
            }

             doms += '</td></tr>';
            $('#myTable1').append(doms);
          }
          $('table tr:even').addClass('even');
        }
        else if (code != 2) {
          console.log(jsonData);
          console.log(jsonData.modelList);
          var modelList = jsonData.modelList;
          var doms;
          var key;
          console.log("kkkkkkkkkkkkkkkk"+modelList);
          for (key in modelList) {
            console.log('分组aaa:' + modelList[key].title);
            if (modelList.hasOwnProperty(key)) {
              var qid = modelList[key].id;
              var model = modelList[key].title;
              var models = model.split(";");
              var num = modelList[key].num;
              var result = modelList[key].result;
              var remarks = modelList[key].remarks;
              var khMoney = modelList[key].khMoney;
              khMoney = (khMoney == undefined ? "" : khMoney);
              // 1、终检项目
              doms = '<tr><td colspan="2"><label style="font-size: 1em;font-weight: bold;">' + (Number(key)+1)+'、'+ models[0] + '</label>';

              console.log("截取长度："+models.length);
              if (models.length > 1) {
                var modelsChild = models[1].split("~");
                for (var x = 0; x < modelsChild.length; x++) {
                  if (modelsChild[x] != '') {
                    doms += '<label><span style="color: red">*</span>'+modelsChild[x]+'<input type="text" id="' + num + x +'" name="' + num + 'write"></label>';
                  }
                }
              }

              doms += '</td></tr><tr>' +
                  '<td>' +
                  ' <div class="ui-grid-a" style="width: 100%;">' +
                  '   <div class="ui-block-a" style="width: 40%">' +
                  '     <div data-role="fieldcontain">' +
                  '      <select name="' + num + '" id="' + num + key+'" qid="'+qid+'" class="zjjg">' +
                  '        <option value="合格" ' + (result == "合格" ? "selected" : "") + '>合格</option>' +
                  '        <option value="不合格" ' + (result == "不合格" ? "selected" : "") + '>不合格</option>' +
                  '        <option value="无此项" ' + (result == "无此项" ? "selected" : "") + '>无此项</option>' +
                  '      </select> ' +
                  '     </div>  ' +
                  '   </div>' +
                  ' <div class="ui-block-b" style="width: 50%">' +
                  // '   <div style="float:right;width: 40%"><input type="text" id="' + num + 'kh" name="' + num + '" placeholder="考核金额" onclick="openTeam(this);" readonly value="'+khMoney+'"></div>' +
                  '   <div style="float:right;width: 40%"><input type="text" id="' + num + 'kh" name="khMoney" placeholder="考核金额" onclick="openTeam(this);" readonly value="'+khMoney+'"></div>' +
                  '</div>' +
                  '  </div>' +
                  '  <label>' +
                  '     <textarea id="' + num + 'Remark" placeholder="摘要">'
                  // + (remarks == '' ? '' : remarks[0]) + '</textarea></label>' +
                  + (remarks == '' ? '' : "") + '</textarea>' +
                  '      <p id="'+num+'khbz" style="color: red"></p>' +
                  '</label>' +
                  '</td>' +
                  '</tr>';
console.log("来吧："+doms);
              $('#myTable1').append(doms);
              // $("[name=" + modelList[key].num + "]").textinput();
              // $("input").textinput();

              // 要填写的数据
              $("[name="+num+"write]").textinput();
              // 结果选项
              $("#" + num + key).selectmenu();
              // 考核金额
              $("[name=khMoney]").textinput();
              // 备注
              $('textarea').textinput();
              doms = "";
            }
          }
          $('table tr:even').addClass('even');
        }

        // 加载班组
        var teamList = jsonData.teams;
        var index;
        var teamDiv = '';
        for (index in teamList) {
          console.log("班组："+teamList[index].name);
          teamDiv += '<div>\n' +
              '          <label>'+(Number(index)+1)+'、'+teamList[index].name+'：</label>\n' +
              '          <input type="number" name="teams" tname="'+teamList[index].name+'" id="'+teamList[index].id+'" placeholder="（元）">\n' +
              '        </div>';
          index++;
        }
        console.log("班组》》》》》》》》》》："+teamDiv);
        $('#teamList').append(teamDiv);
        $('[name=teams]').textinput();
      }
    });

    // 提交质检并验证
    $('[name="commit"]').click(function () {
      var id = $(this).attr("id");
      var jsonData = [];
      var flag = false;
      // alert('终检项目数量：'+$('.zjjg').length);

      $('.zjjg').each(function (i) {
        if ($(this).val() == '') {
          return;
        }

        // alert('执行：'+i);
        console.log(i+$(this).val()+'_'+$(this).attr('id'));
        var qData = {};
        var num = $(this).attr('name');

        qData['qualityId'] = $(this).attr('qid');
        qData['result'] = $(this).val();
        qData['status'] = (id == 'tj' ? '1' : '2');
        // 终检
        qData['qtype'] = 2;
        // 考核金额
        qData['khMoney'] = $.trim($('#'+num+ 'kh').val());
        // 考核明细
        qData['khmx'] = $.trim($('#'+num+ 'kh').attr("khmx"));

        var remark = $.trim($('#'+num+ 'Remark').val());

        if ($(this).val() == '不合格' && remark == '') {
          flag = true;
          alert("请填写质检摘要！");
          $(this).focus();
          $('#'+num+ 'Remark').css('background-color', '#9b59b6');
          return false;
        }
        else {
          $('#'+num+ 'Remark').css('background-color', '#fff');
        }

        if ($('[name="'+num+'write"]').length > 0) {
          remark = (remark == '') ? '无' : remark;
          // 统计有需要填写的内容
          $('[name="'+num+'write"]').each(function () {
            console.log('测量数据不能为空！'+($.trim($(this).val()) == '')+':'+$.trim($(this).val()));

            if (id == 'tj' && $.trim($(this).val()) == '') {
              $(this).css('background-color', '#9b59b6');
              $(this).focus();
              flag = true;
              alert("测量数据不能为空！");
              return false;
            }
            else {
              $(this).css('background-color', '#fff');
            }

            remark += "~" + $.trim($(this).val());
          });

          if (flag) { return false;}
        }
        qData['remark'] = remark;
        jsonData.push(qData);
      });

      console.log("记录："+JSON.stringify(jsonData));
      if (!flag) {
        var data = {};
        data['contractId'] = $('#contractId').val();
        data['data'] = jsonData;
        $('#qualityData').val(JSON.stringify(data));
        // alert($(this).val());
        // return;
        if (confirm("你确定要"+$(this).val()+"吗？")) {
          commit2("quality", "createFinalQuality");
        }
      }
    });

    // team关闭事件
    $("#close").click(function () {
      var total = 0;
      var khList = [];
      var khmxHtml = "";

      $('[name=teams]').each(function () {
        var kh = Number($(this).val());
        var khMap = {};
        if (kh > 0) {
          total += kh;
          khMap['teamId'] = $(this).attr('id');
          khMap['team'] = $(this).attr('tname');
          khMap['khMoney'] = kh;
          khList.push(khMap);

          khmxHtml += '<div>'+$(this).attr('tname')+'考核'+kh+'元；</div>';
          $(this).val('');
        }
      });
      $('#'+$('#khId').val()).val(total);
      console.log(JSON.stringify(khList));
      $('#'+$('#khId').val()).attr('khmx', JSON.stringify(khList));
      alert($('#'+$('#khId').val()).attr('khmx'));


      $('#'+$('#khId').val()+'bz').html(khmxHtml);



      $('#teamPanel').panel('close');
    });

    // 提交质检并验证
    /*$('[name="commit"]').click(function () {alert("开始提交！");
      var id = $(this).attr("id");
      var jsonData = [];
      var flag = false;

      $('.zjjg').each(function (i) {
        console.log(i+$(this).val()+'_'+$(this).attr('id'));
        var qData = {};
        var num = $(this).attr('name');

        qData['qualityId'] = $(this).attr('qid');
        qData['result'] = $(this).val();
        qData['status'] = (id == 'tj' ? '1' : '2');
        qData['qtype'] = 2;
        qData['khMoney'] = $.trim($('#'+num+ 'kh').val());

        var remark = $.trim($('#'+num+ 'Remark').val());

        if ($(this).val() == '不合格' && remark == '') {
          flag = true;
          alert("请填写质检摘要！");
          $(this).focus();
          $('#'+num+ 'Remark').css('background-color', '#9b59b6');
          return false;
        }
        else {
          $('#'+num+ 'Remark').css('background-color', '#fff');
        }

        if ($('[name="'+num+'write"]').length > 0) {
          // 统计有需要填写的内容
          $('[name="'+num+'write"]').each(function () {
            console.log('测量数据不能为空！'+($.trim($(this).val()) == '')+':'+$.trim($(this).val()));

            if (id == 'tj' && $.trim($(this).val()) == '') {
              $(this).css('background-color', '#9b59b6');
              $(this).focus();
              flag = true;
              alert("测量数据不能为空！");
              return false;
            }
            else {
              $(this).css('background-color', '#fff');
            }

            remark += "~" + $.trim($(this).val());
          });

          if (flag) { return false;}
        }
        qData['remark'] = remark;
        jsonData.push(qData);
        console.log("单个数据："+JSON.stringify(jsonData));
        alert(i);
      });

      console.log("记录："+JSON.stringify(jsonData));
      if (!flag) {
        var data = {};
        data['contractId'] = $('#contractId').val();
        data['data'] = jsonData;
        $('#qualityData').val(JSON.stringify(data));
        // alert($(this).val());
        return;
        if (confirm("您确定要"+$(this).val()+"吗？")) {
          alert('假装提交');
          // commit2("quality", "createQuality");
        }
      }
    });*/

  });

  // 强制正整数
  function zzs(obj) {
    // var pattern = /^[0-9]+(.[0-9]{1,2})?/;
    var pattern = /(^[1-9](\d+)?(\.\d{1,2})?$)|(^0$)|(^\d\.\d{1,2}$)/;
    console.log(pattern.test(obj.value));
        if (!pattern.test(obj.value)) {
          obj.value = '';
          alert("考核金额格式错误，请重新输入！");
        }

    // if(obj.value.length==1){this.value=obj.value.replace(/[^1-9]/g,'')}else{obj.value=obj.value.replace(/[1-9]\d*.\d*|0.\d*[1-9]\d*/g,'')}
  }

  // 打开班组信息
  function openTeam(obj) {
    console.log("Id:"+obj.id);
    $('#khId').val(obj.id);
    // alert($('#'+$('#khId').val()).val());
    $('#teamPanel').panel('open');
  }