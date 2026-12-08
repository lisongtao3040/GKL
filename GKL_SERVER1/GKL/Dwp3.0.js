var GKL_DB_KEY     = 'GKL_CHK_114';        // 改成你的连接键，例：'GKL_CHK_114'
function gklTrim(s) { return String(s == null ? '' : s).replace(/^\s+|\s+$/g, ''); }

/* 占位符还没改？（★ 还在就拦住，免得开出白屏） */
function gklPlaceholder(v) { return !gklTrim(v) || gklTrim(v).indexOf('★') >= 0; }

/* 拼参数：值为空就跳过；一律 encodeURIComponent；末尾 _t 防缓存（子页不解析，无害） */
function gklUrl(base, params) {
    var qs = [], k, v;
    for (k in params) {
        if (!params.hasOwnProperty(k)) continue;
        v = gklTrim(params[k]);
        if (v === '') continue;
        qs.push(encodeURIComponent(k) + '=' + encodeURIComponent(v));
    }
    qs.push('_t=' + (new Date()).getTime());
    return base + (base.indexOf('?') >= 0 ? '&' : '?') + qs.join('&');
}

/**
 * 打开「生产线主数据」GKL_LINE_Canvas.html
 * @param {string} [lineCd] 生产线CD。给了 → 只查这一条（精确匹配）；不给 → 空画面，可手工输入后【登録】
 * @param {object} [opts]   { dbKey, userId, asmx, imgMode, winName }
 */
function openGklLineCanvas(opts) {
	var GKL_CANVAS_URL = 'http://10.160.192.114/dwp30/GKL/GKL_LINE_Canvas.html'; // ★绝对地址★
    opts = opts || {};
    var dbKey  = gklTrim(opts.dbKey  || GKL_DB_KEY);
    var userId = $('#lblUserCd').text();
	var lineCd = $('#lblLineId').text();

    if (!GKL_CANVAS_URL) { alert('请先填 GKL_CANVAS_URL'); return null; }
    if (gklPlaceholder(dbKey) || gklPlaceholder(userId)) {
        alert('请先把 GKL_DB_KEY / GKL_USER_ID 换成真值（现在还是 ★…★）');
        return null;
    }

    var url = gklUrl(GKL_CANVAS_URL, {
        DbKey: dbKey, G_user_id: userId, line_cd: lineCd,
        asmx: opts.asmx, imgMode: opts.imgMode
    });

    /* 必须写在点击事件的同步流程里，否则被当弹窗拦截 */
    return window.open(url, opts.winName || '_blank');
}

/**
 * 打开「生产线主数据」GKL_LINE_Canvas.html
 * @param {string} [lineCd] 生产线CD。给了 → 只查这一条（精确匹配）；不给 → 空画面，可手工输入后【登録】
 * @param {object} [opts]   { dbKey, userId, asmx, imgMode, winName }
 */
function openGklTyouhyouCanvas(opts) {
	var GKL_CANVAS_URL = 'http://10.160.192.114/dwp30/GKL/GKL_CHK_TYOUHYOU.aspx'; // ★绝对地址★
    opts = opts || {};
    var dbKey  = gklTrim(opts.dbKey  || GKL_DB_KEY);
    var userId = $('#lblUserCd').text();
	var lineCd = $('#lblLineId').text();

    if (!GKL_CANVAS_URL) { alert('请先填 GKL_CANVAS_URL'); return null; }
    if (gklPlaceholder(dbKey) || gklPlaceholder(userId)) {
        alert('请先把 GKL_DB_KEY / GKL_USER_ID 换成真值（现在还是 ★…★）');
        return null;
    }

    var url = gklUrl(GKL_CANVAS_URL, {
        DbKey: dbKey, G_user_id: userId, line_cd: lineCd,
        asmx: opts.asmx, imgMode: opts.imgMode
    });

    /* 必须写在点击事件的同步流程里，否则被当弹窗拦截 */
    return window.open(url, opts.winName || '_blank');
}



