
  $(function () {

    console.log("加载create。js");
    $.ajax({
      type: 'POST',
      url: 'queryForCreateQuality',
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
        else if (code != 2) {
          console.log(jsonData);
          var doms;
          for (var key in jsonData) {
            console.log('分组:' + key);
            if (jsonData.hasOwnProperty(key)) {
              // 1、工序标题
              doms = '<tr><td colspan="2"><label style="font-size: 1.5em;font-weight: bold;text-align: center">' + key + '</label></td></tr>';
              $('#myTable1').append(doms);
              doms = "";

              // 2、工序下的检验明细
              var assemblyList = jsonData[key];
              var domsChild;
              var ser = 1;
              for (var item in assemblyList) {
                console.log('明细： ' + assemblyList[item].num + ':' + assemblyList[item].title + ':' + assemblyList[item].qid);

                var dataChildren = assemblyList[item].title;
                var num = assemblyList[item].num;
                var qid = assemblyList[item].qid;
                var khMoney = (assemblyList[item].khMoney === undefined ? '' : assemblyList[item].khMoney);
                var dataChildrenChild = dataChildren.split('~');

                var result = '';
                if (result != undefined) {
                  result = assemblyList[item].result;
                }

                var remarks = assemblyList[item].remark;
                if (remarks != undefined) {
                  remarks = remarks.split('~');
                }
                else {
                  remarks = '';
                }

                if (dataChildrenChild.length > 1) {

                  domsChild = '<tr><td colspan="2">' + ser + '、';
                  for (var k = 0; k < dataChildrenChild.length; k++) {
                    var val = '';
                    if (remarks.length > 0) {
                      val = remarks[k + 1];
                    }
                    domsChild += '<span style="color: red">*</span>' + dataChildrenChild[k] + '<input type="text" name="' + num + 'write" placeholder="必填" value="' + val + '">';

                  }
                  domsChild += "</td></tr>";
                }
                else {
                  domsChild += '<tr>' +
                      '<td colspan="2"><label>' + ser + "、" + dataChildrenChild + '</label></td>' +
                      '</tr>';
                }

                domsChild += '<tr>' +
                    '<td>' +
                    ' <div class="ui-grid-a" style="width: 100%;">' +
                    '   <div class="ui-block-a" style="width: 40%">' +
                    '     <div data-role="fieldcontain">' +
                    '      <select name="' + num + '" id="' + num + 'Jg" class="zjjg" qid="' + qid + '"  data-role="slider">' +
                    '        <option value="不合格" ' + (result == "不合格" ? "selected" : "") + '>不合格</option>' +
                    '        <option value="合格" ' + (result == "合格" ? "selected" : "") + '>合格</option>' +
                    '      </select> ' +
                    '     </div>  ' +
                    '   </div>' +
                    ' <div class="ui-block-b" style="width: 50%">' +
                    '   <div style="float:right;width: 40%"><input type="text" id="' + num + 'kh" placeholder="考核金额" onchange="zzs(this)" value="'+khMoney+'"></div>' +
                    '</div>' +
                    '  </div>' +
                    '  <label>' +
                    '     <textarea id="' + num + 'Remark" placeholder="摘要">'
                    + (remarks == '' ? '' : remarks[0]) + '</textarea></label>' +
                    '</td>' +
                    '</tr>';

                $('#myTable1').append(domsChild);
                $('input[type="text"]').textinput();
                $('textarea').textinput();

                var myswitch = $("#" + num + 'Jg');
                myswitch[0].selectedIndex = (result == "不合格" ? 0 : 1);
                myswitch.slider();
                domsChild = "";

                ser++;
              }
            }
          }
          $('table tr:even').addClass('even');
        }
        else {

          var doms;
          for (var key in jsonData) {
            console.log('分组:' + key);
            if (jsonData.hasOwnProperty(key)) {
              // 1、工序标题
              doms = '<tr><td colspan="2"><label style="font-size: 1.5em;font-weight: bold;text-align: center">' + key + '</label></td></tr>';
              $('#myTable1').append(doms);
              doms = "";

              // 2、工序下的检验明细
              var assemblyList = jsonData[key];
              var domsChild;
              var ser = 1;
              for (var item in assemblyList) {
                // console.log('明细： ' + assemblyList[item].num + ':' + assemblyList[item].title + ':' + assemblyList[item].qid);
                var dataChildren = assemblyList[item].title;
                var num = assemblyList[item].num;
                var qid = assemblyList[item].qid;
                var dataChildrenChild = dataChildren.split('~');

                var result = '';
                if (result != undefined) {
                  result = assemblyList[item].result;
                }

                var remarks = assemblyList[item].remark;
                if (remarks != undefined) {
                  remarks = remarks.split('~');
                }
                else {
                  remarks = '';
                }

                if (dataChildrenChild.length > 1) {

                  domsChild = '<tr><td colspan="2">' + ser + '、';
                  for (var k = 0; k < dataChildrenChild.length; k++) {
                    var val = '';
                    if (remarks.length > 0) {
                      val = remarks[k + 1];
                    }
                    domsChild += dataChildrenChild[k] + '<span>' + val + 'mm；</span>';
                  }
                  domsChild += "</td></tr>";
                }
                else {
                  domsChild += '<tr>' +
                      '<td colspan="2"><label>' + ser + "、" + dataChildrenChild + '</label></td>' +
                      '</tr>';
                }

                domsChild += '<tr>' +
                    '<td>' +
                    '<div><span style="color: blue">结果：</span>'+result+'</div>';
                    if (khMoney > 0) {
                      domsChild += '<div><span style="color: #e8571c">考核：</span><span>'+khMoney+'</span><div>';
                    }
                    if (remarks != '') {
                      domsChild += '<div><span style="color: blue">摘要：</span><span>'+remarks[0]+'</span><div>';
                    }
                domsChild += '</td></tr>';

                $('#myTable1').append(domsChild);
                domsChild = "";

                ser++;
              }
            }
          }
          $('table tr:even').addClass('even');
          $('#caokong').hide();
        }
      }
    });


    // 提交质检并验证
    $('[name="commit"]').click(function () {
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
        qData['qtype'] = 1;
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
      });

      console.log("记录："+JSON.stringify(jsonData));
      if (!flag) {
        var data = {};
        data['contractId'] = $('#contractId').val();
        data['data'] = jsonData;
        $('#qualityData').val(JSON.stringify(data));
        // alert($(this).val());
        // return;
        if (confirm("您确定要"+$(this).val()+"吗？")) {
          commit2("quality", "createQuality");
        }
      }
    });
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