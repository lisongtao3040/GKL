<%@ Page Language="VB" AutoEventWireup="false" CodeFile="Default.aspx.vb" Inherits="_Default" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head>
    <meta charset="UTF-8" />
    <meta http-equiv="X-UA-Compatible" content="IE=edge,chrome=1" />
    <meta name="viewport" content="width=device-width, initial-scale=1.0" />
    <title></title>

    <%--	<link rel="stylesheet" type="text/css" href="css/normalize.css" />--%>
    <%--	<link rel="stylesheet" type="text/css" href="css/demo.css" />--%>
    <link rel="stylesheet" type="text/css" href="css/linkstyles.css" />
    <link rel="stylesheet" type="text/css" href="css/default.css" />

    <!--CSS-->
    <link href="tmp.css" rel="stylesheet" type="text/css" />

    <script>
        //无参数调用  
        function alertNull() {
            alert("WebBrowser call!");
        }
        //有参数调用  
        function callWithPar(name, address) {
            alert("Name is " + name + "; address is " + address);
        }

        //返回字符串  
        function returnString() {
            return ("This is a test.");
        }

        //返回对象  
        function returnScriptObject() {
            return (new (MyObject));
        }

        function MyObject() {
            this.Data = "Data for my private object.";
        }
    </script>

    <script>
function openPicImport(lineCd) {
  var body = '{"system":"GKL1","app":"PictureImport","action":"open","payload":{"lineCd":"' + lineCd + '"}}';
  var x = window.XMLHttpRequest ? new XMLHttpRequest() : new ActiveXObject('Msxml2.XMLHTTP');
  x.open('POST', 'http://127.0.0.1:18765/api/invoke', true);
  x.setRequestHeader('Content-Type', 'application/json');
  x.onreadystatechange = function () {
    if (x.readyState !== 4) { return; }
    if (x.status === 200) {  }
    else { alert('调起失败：' + (x.status === 0 ? '连不上本机服务' : 'HTTP ' + x.status + ' ' + x.responseText)); }
  };
  x.send(body);
}
</script>

<script>
function printLar(chkNo, CD, index, kbn) {
  var body = '{"system":"GKL1","app":"PrintLar","action":"open","payload":{'
           + '"chk_no":"' + chkNo + '",'
           + '"CD":"' + (CD || '') + '",'
           + '"index":"' + (index || '1') + '",'
           + '"kbn":"' + (kbn || '1') + '"}}';
  var x = window.XMLHttpRequest ? new XMLHttpRequest() : new ActiveXObject('Msxml2.XMLHTTP');
  x.open('POST', 'http://127.0.0.1:18765/api/invoke', true);
  x.setRequestHeader('Content-Type', 'application/json');
  x.onreadystatechange = function () {
    if (x.readyState !== 4) { return; }
    if (x.status === 200) { return; }   // 打印动作由 PrintLarGkl.exe 自己完成，这里不弹窗打扰
    alert('调起打印失败：' + (x.status === 0
      ? '连不上本机服务（WebBridge.Service 没启动）'
      : 'HTTP ' + x.status + ' ' + x.responseText));
  };
  x.send(body);
}
</script>

    <script>
function openScanner() {
  var x = window.XMLHttpRequest ? new XMLHttpRequest() : new ActiveXObject('Msxml2.XMLHTTP');
  x.open('POST', 'http://127.0.0.1:18765/api/invoke', true);
  x.setRequestHeader('Content-Type', 'application/json');
  x.onreadystatechange = function () {
    if (x.readyState !== 4) { return; }
    if (x.status === 200) { return; }
    alert('调起扫描失败：' + (x.status === 0
      ? '连不上本机服务（WebBridge.Service 没启动）'
      : 'HTTP ' + x.status + ' ' + x.responseText));
  };
  x.send('{"system":"GKL1","app":"scanner","action":"open","payload":{}}');
}
</script>



</head>
<body style="background-color: #efefef;">
    <form id="form1" runat="server">
        <div class='title_div' style="width: 100%; height: 50px; line-height: 50px; vertical-align: middle; ">

            <div style="float: left; border-radius: 25px; margin: 5px 0px; width: 50px; height: 40px; background-color: #fff; text-align: center; color: #000; font-size: 42px;">
                🍄
            </div>
            <div style="float: left; padding-left: 4px;">
                <%Response.Write(Common.SetTitle("Login　in"))%>
            </div>


        </div>
        <br />

        <asp:Panel ID="Panel1" runat="server" CssClass="jyouken_panel" Style="background-color: #fff;">
            <br />
            <br />
            <br />
            <table style="width: 700px; margin: 0 auto 0 auto; font-size: 40px;">
                <tr>
                    <td colspan="2">
                        <asp:Label ID="lblMsg" runat="server" ForeColor="Red"></asp:Label>
                    </td>
                </tr>
                <tr>
                    <td style="width: 250px;">用户CD：</td>
                    <td>
                        <asp:TextBox ID="tbx_user_cd" runat="server" Font-Size="50px" Height="50px" Style="ime-mode: disabled;" Width="100%"></asp:TextBox></td>
                </tr>
                <tr>
                    <td>密码：</td>
                    <td>
                        <asp:TextBox ID="tbx_user_password" runat="server" TextMode="Password" Style="ime-mode: disabled;" Font-Size="50px" Height="50px" Width="100%"></asp:TextBox></td>

                </tr>
                <tr>
                    <td>&nbsp;</td>
                    <td style="text-align:right;">
                        <asp:Button ID="btnLoginIn" runat="server" Text="Login In" Font-Size="30px" Height="60px" Width="300px" /></td>
                </tr>
            </table>
            <br />
            <br />
            <br />
        </asp:Panel>

<%--        <a href="http://10.160.192.114/AppDownload/default.aspx" target="_blank">
            软件安装 测试用
        </a>--%>
        <br />
        <hr />
        <a>
            以下通过程序下载的方式（clickonce -》 download)
        </a><br />

        &nbsp;&nbsp;先行安装：<a href=" http://10.160.192.114/dwp30/NewKJApps/" target="_blank">打包下载地址</a>
        下载后解压，双击执行 【一键安装-无PowerShell.bat】
        <br /><br /><br />

        &nbsp;&nbsp;测试1：<input type="button"  onclick="openPicImport('9001')" value ="图片MS测试" style="width:200px;" /><br /><br />

         &nbsp;&nbsp;测试2：<a href="printLinesCodeRelationWap30.html">打印测试</a><br /><br />

        &nbsp;&nbsp;测试3：<input type="button"  onclick="openScanner()" value ="扫码测试" style="width:200px;" /><br /><br />



       
<%--        <input type="button"  onclick="printLar('<%= txtChkNo.Text %>', '', '1', '1')" value ="打印测试" />--%>
        
    </form>
</body>
</html>
