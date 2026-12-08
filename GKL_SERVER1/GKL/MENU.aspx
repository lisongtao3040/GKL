<%@ Page Language="VB" AutoEventWireup="false" CodeFile="MENU.aspx.vb" Inherits="MENU" %>

<%@ Register Src="UserCtrl/Links.ascx" TagName="Links" TagPrefix="uc1" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <meta http-equiv="Content-Type" content="text/html; charset=utf-8" />
    <title>MENU</title>
    <link rel="stylesheet" type="text/css" href="css/default.css" />

    <!--CSS-->
    <link href="tmp.css" rel="stylesheet" type="text/css" />
    <%--    <script type="text/javascript" src="./jquery/jquery-3.6.0.min.js"></script>
    <script type="text/javascript" src="./jquery-ui-1.12.1/jquery-ui.min.js"></script>
    <script type="text/javascript" src="./jquery/jquery.cookie.js"></script>--%>

    <script type="text/javascript" src="/js/jquery-1.4.1.min.js"></script>

    <link rel="stylesheet" href="./jquery-ui-1.12.1/jquery-ui.css" />

    <script language="javascript">

        function ChkIptAdmin() {
            var pass = prompt("请输入管理密码！！");
            if (pass == "admin") {
                return true;
            } else {
                alert("管理密码不正确");
                return false;
            }
        }
/*
        function getQueryParam(param) {
            const params = window.location.search.substring(1).split('&');
            for (let i = 0; i < params.length; i++) {
                const pair = params[i].split('=');
                // 这里使用 decodeURIComponent 解码参数
                if (pair[0] === param) {
                    return decodeURIComponent(pair[1]);
                }
            }
            return null;
        }

        // 设置 cookie
        function setCookie(name, value, days) {
            var expires = "";
            if (days) {
                var date = new Date();
                date.setTime(date.getTime() + (days * 24 * 60 * 60 * 1000));
                expires = "; expires=" + date.toUTCString();
            }
            document.cookie = name + "=" + (value || "") + expires + "; path=/";
        }
*/
        //alert(getQueryParam('login_user_cd'));

        //setCookie('login_user_cd','" & ViewState("menu_user_cd") & "');



    </script>
    <script type="text/javascript" src="./Menu.js?randomId=1.00"></script>
    <%--Dwp3.0--%>
    <script type="text/javascript" src="./Dwp3.0.js?randomId=1.00"></script>



    <link rel="stylesheet" href="./Menu.css" />
</head>

<body>
    <form id="form1" runat="server">
        <div>

            <uc1:Links ID="Links" runat="server" Visible="false" />
            <div class='title_div' style="width: 100%; height: 50px; line-height: 50px; vertical-align: middle;">

                <div style="float: left; border-radius: 25px; margin: 5px 0px; width: 50px; height: 40px; background-color: #fff; text-align: center; color: #000; font-size: 42px;">
                    🍄
                </div>
                <div style="float: left; padding-left: 4px;">
                    <%Response.Write(Common.SetTitle("MENU"))%>
                                    &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp;
                
                    <asp:Label ID="lblLineId" runat="server" Text="Label"></asp:Label> -
                    <asp:Label ID="lblUserCd" runat="server" Text="Label"></asp:Label> -
                    <asp:Label ID="lblUserName" runat="server" Text="Label"></asp:Label>

                </div>
            </div>
            <div class="" style="">

                <table style="width: 100%;">
                    <tr>
                        <td>
                            <div class="menu_title">Master</div>
                            <div class="menu_contant">

                                <asp:Button ID="lbLogout" runat="server" Text="Logout" CssClass="menu_btn" /><br />
                                <asp:Button ID="lbUser" runat="server" Text="用户 MS" CssClass="menu_btn" /><br />
                                <asp:Button ID="lbProject" runat="server" Text="工程 MS" CssClass="menu_btn" /><br />
                                <asp:Button ID="lbTools" runat="server" Text="治具 MS" CssClass="menu_btn" /><br />
                                <input type="button" value="商品颜色设定" class="menu_btn" onclick="login('m_code_color')" /><br />
                                <input type="button" value="图片 MS" class="menu_btn" onclick="window.open('APP/PictureImport/PictureImport.application')" /><br />
                                <input type="button" value="生产线-印章" class="menu_btn" onclick="openGklLineCanvas($('#lblLineId').text())" /><br />

                            </div>
                        </td>
                        <td>
                            <div class="menu_title">生产计划作成</div>
                            <div class="menu_contant">
                                <%--            <asp:LinkButton ID="lbTemp" runat="server">模板 MS</asp:LinkButton><br />--%>

                                <asp:Button ID="lbTemp" runat="server" Text="模板 MS" CssClass="menu_btn" /><br />

                                <%--    <asp:LinkButton ID="lbRelation" runat="server">关联商品与模板</asp:LinkButton><br />--%>
                                <asp:Button ID="lbRelation" runat="server" Text="关联商品与模板" CssClass="menu_btn" /><br />
                                <%--           <iframe id="ifm" runat="server" width="360px" height="300px"
                                           src="http://10.160.192.114/DWP20/GKL_CHK_MENU2.aspx?user_cd=<%%>"></iframe>--%>

                                <asp:Button ID="lbPlan" runat="server" Text="检查计划" CssClass="menu_btn" /><br />

                                <asp:Button ID="lbCheckMethod" runat="server" Text="检查方法MS" CssClass="menu_btn" /><br />
                                <%--          <asp:LinkButton ID="lbPlan" runat="server">检查计划</asp:LinkButton><br />
                                <asp:LinkButton ID="lbCheckMethod" runat="server">检查方法MS</asp:LinkButton><br />--%>
                            </div>
                        </td>
                        <td>
                            <div class="menu_title">检查</div>
                            <div class="menu_contant">

                                <asp:Button ID="LinkButton1" runat="server" Text="检查一览" CssClass="menu_btn" /><br />
                                <asp:Button ID="lbtnColorChkList" runat="server" Text="色检查一览" CssClass="menu_btn" /><br />
                                <asp:Button ID="lbtnBaogong" runat="server" Text="报工" CssClass="menu_btn" /><br />


                                <%--
                                <asp:LinkButton ID="LinkButton1" runat="server" Font-Size="40px">检查一览</asp:LinkButton>
                                <br />
                                <asp:LinkButton ID="lbtnColorChkList" runat="server" Font-Size="40px">色检查一览</asp:LinkButton>
                                <br />
                                <asp:LinkButton ID="lbtnBaogong" runat="server" Font-Size="40px">报工</asp:LinkButton>
                                <br />
                                <img alt="" src="IMG/check.jpg" width="120" />--%>
                            </div>
                        </td>
                        <td>
                            <div class="menu_title">帐票</div>
                            <div class="menu_contant">
                                <%-- <asp:LinkButton ID="LinkButton2" runat="server">帐票出力</asp:LinkButton>--%>
                                <%--<a href="APP/Tyouhyou.xlsm">帐票出力</a><br /></td>--%>
                                <%--             <a href="APP/tyouhyou/Tyouhyou.application">帐票出力</a>--%>
                                <%--  <iframe id="ifm2" runat="server" frameborder="0" width="280px" height="300px"></iframe>
                                <br />
                                <a href="#" style="text-decoration: line-through; color: #ccc;" onclick="window.open('APP/tyouhyou/Tyouhyou.application')">帐票出力 预定废弃</a><br />--%>

                                <input type="button" value="帐票出力" class="menu_btn" onclick="openGklTyouhyouCanvas($('#lblLineId').text())" /><br />
                            </div>
                        </td>
                        <td>
                            <div class="menu_title">其他</div>
                            <div class="menu_contant">
                                <input type="button" value="安装说明" class="menu_btn" onclick="window.open('APP/FirstInstall.zip')" /><br />
                                <input type="button" value="操作手顺" class="menu_btn" onclick="window.open('APP/操作手顺.xlsx')" /><br />
                                <input type="button" value="操作例" class="menu_btn" onclick="window.open('HELP.html')" /><br />
                                <input type="button" value="机能详细" class="menu_btn" onclick="window.open('APP/机能详细.xlsx')" /><br />

<%--                                <p class="menu_btn"><a href="APP/FirstInstall.zip" class="menu_btn">安装说明</a></p>
                                <br />
                                <a href="APP/操作手顺.xlsx" class="link link--kukuri">操作手顺</a>
                                <br />
                                <a href="#" onclick="window.open('HELP.html')" class="link link--kukuri">操作例</a>
                                <br />
                                <a href="APP/机能详细.xlsx" class="link link--kukuri">机能详细</a>
                                <br />--%>
                                <asp:Button ID="btnBaogongSysIsOpen" runat="server" Text="Button" Font-Size="25px" Width="240" Height="60" OnClientClick="return ChkIptAdmin();" />
                            </div>
                        </td>
                    </tr>
                </table>




            </div>

        </div>
    </form>
</body>
</html>
