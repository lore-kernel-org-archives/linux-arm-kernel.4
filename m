Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D7EDE606A685
	for <linux-arm-kernel@archiver.kernel.org>; Wed, 30 Dec 2026 03:22:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=nva6EZE/;
	dkim=pass (1024-bit key) header.d=rock-chips.com header.i=@rock-chips.com header.a=rsa-sha256 header.s=default header.b=fiO0th3l
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-Id:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=wq866nTgCRh10/ESq+unN+O/BwJpv/DCX2uUmwjo+uM=; b=nva6EZE/fbu8O843F9VCb9oi8M
	Mxbpx/E4k8dW5SQcssxlBA8reROH6cUzCVqg0tCM3hNh9UxnG8Iqh2aCt8hkSaNV6GT/KLnvBbzIt
	MPSsE0dCLMyDCSjhqDFk4+oO0E0Vjbp7Qm9bUwmWZCssXwnJBVuKBt9zp/RKrBH8mJvVUGBoblgl8
	f28oSzh1KbVegWg46xt7xFFC3/FNacob2oEO7+FYAjzTTkR0XrwqLSVFb9/ASPH+68uBbEzQ1LHk5
	CnoAaZVZIAVpTxTznpNR79ShqF34Rsugb4hoCVRolv89E8+YDGCCy+2vDnysfbVAAQ1CQ434GKroX
	lpdQe1AA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xikGL-00000004zEm-16s4;
	Wed, 30 Dec 2026 03:22:05 +0000
Received: from mail-m825.xmail.ntesmail.com ([156.224.82.5])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xikGG-00000004zE8-3z4j;
	Wed, 30 Dec 2026 03:22:04 +0000
Received: from zyb-HP-ProDesk-680-G2-MT.. (unknown [61.154.14.86])
	by smtp.qiye.163.com (Hmail) with ESMTP id 72ae41ffa;
	Wed, 30 Dec 2026 11:21:54 +0800 (GMT+08:00)
From: Damon Ding <damon.ding@rock-chips.com>
To: Vinod Koul <vkoul@kernel.org>,
	Heiko Stuebner <heiko@sntech.de>
Cc: Neil Armstrong <neil.armstrong@linaro.org>,
	Manivannan Sadhasivam <mani@kernel.org>,
	Alexey Charkov <alchark@flipper.net>,
	Cristian Ciocaltea <cristian.ciocaltea@collabora.com>,
	Chaoyi Chen <chaoyi.chen@rock-chips.com>,
	Sandy Huang <hjc@rock-chips.com>,
	Algea Cao <algea.cao@rock-chips.com>,
	linux-phy@lists.infradead.org,
	linux-arm-kernel@lists.infradead.org,
	linux-rockchip@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Damon Ding <damon.ding@rock-chips.com>
Subject: [PATCH v1] phy: rockchip: samsung-hdptx: Support PLL as VOP clock source
Date: Wed, 30 Dec 2026 11:21:50 +0800
Message-Id: <20261230032150.316565-1-damon.ding@rock-chips.com>
X-Mailer: git-send-email 2.34.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-HM-Tid: 0aa2c4f7f6ff03a8kunm02bef72d51b58
X-HM-MType: 1
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVlCTh4eVkkdThlNHUMaGRlPTVYVFA
	kWGhdVEwETFhoSFyQUDg9ZV1kYEgtZQVlNSlVKTk9VSk9VQ01ZV1kWGg8SFR0UWUFZT0tIVUpLSE
	pKQk1VSktLVUpCWQY+
DKIM-Signature: a=rsa-sha256;
	b=fiO0th3lbxVijToiJ+dtfQ5nAx7XA2IFxyINxq1A94PFs8/rJ4+omxY9rmwych35iQiraEIbL48BIM1sU+rbXUOxNTmVSIxV4nHvvMKeKA6bVtOj5BqVJ7xAlEHhKOrhZP6hrqHO0Qg1lUUnqgfU8/We7Z4vYKl3KXfrQfYdkc4=; c=relaxed/relaxed; s=default; d=rock-chips.com; v=1;
	bh=wq866nTgCRh10/ESq+unN+O/BwJpv/DCX2uUmwjo+uM=;
	h=date:mime-version:subject:message-id:from;
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261229_192201_632144_813B0FC1 
X-CRM114-Status: GOOD (  13.88  )
X-Spam-Score: -2.1 (--)
X-BeenThere: linux-arm-kernel@lists.infradead.org
X-Mailman-Version: 2.1.34
Precedence: list
List-Id: <linux-arm-kernel.lists.infradead.org>
List-Archive: <http://lists.infradead.org/pipermail/linux-arm-kernel/>
List-Post: <mailto:linux-arm-kernel@lists.infradead.org>
List-Help: <mailto:linux-arm-kernel-request@lists.infradead.org?subject=help>
List-Subscribe: <http://lists.infradead.org/mailman/listinfo/linux-arm-kernel>,
 <mailto:linux-arm-kernel-request@lists.infradead.org?subject=subscribe>
Sender: "linux-arm-kernel" <linux-arm-kernel-bounces@lists.infradead.org>
X-Spam-Status: No, score=-20.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The HDPTX PHY PLL can be used as a clock source for RK3576/RK3588 VOP
even when the HDMI/eDP controller is disabled and only the HDPTX PHY is
enabled.

Extend the clock provider to accept the requested pixel clock in this
case and ensure the PHY is runtime-resumed while its clock is prepared.

Signed-off-by: Damon Ding <damon.ding@rock-chips.com>
---
 .../phy/rockchip/phy-rockchip-samsung-hdptx.c | 29 ++++++++++++++++++-
 1 file changed, 28 insertions(+), 1 deletion(-)

diff --git a/drivers/phy/rockchip/phy-rockchip-samsung-hdptx.c b/drivers/phy/rockchip/phy-rockchip-samsung-hdptx.c
index 515646f9cb64..4fb4b5c34e72 100644
--- a/drivers/phy/rockchip/phy-rockchip-samsung-hdptx.c
+++ b/drivers/phy/rockchip/phy-rockchip-samsung-hdptx.c
@@ -422,6 +422,7 @@ struct rk_hdptx_phy {
 	/* clk provider */
 	struct clk_hw hw;
 	bool pll_config_dirty;
+	bool clk_only;
 
 	atomic_t usage_count;
 
@@ -2138,6 +2139,8 @@ static int rk_hdptx_phy_configure(struct phy *phy, union phy_configure_opts *opt
 		if (ret) {
 			dev_err(hdptx->dev, "invalid hdmi params for phy configure\n");
 		} else {
+			hdptx->clk_only = false;
+
 			if (hdptx->hdmi_cfg.mode == PHY_HDMI_MODE_FRL &&
 			    opts->hdmi.frl.set_ffe_level) {
 				dev_dbg(hdptx->dev, "%s ffe_level=%u\n", __func__,
@@ -2217,8 +2220,17 @@ static struct rk_hdptx_phy *to_rk_hdptx_phy(struct clk_hw *hw)
 static int rk_hdptx_phy_clk_prepare(struct clk_hw *hw)
 {
 	struct rk_hdptx_phy *hdptx = to_rk_hdptx_phy(hw);
+	int ret;
+
+	ret = pm_runtime_resume_and_get(hdptx->dev);
+	if (ret)
+		return ret;
+
+	ret = rk_hdptx_phy_consumer_get(hdptx);
+	if (ret)
+		pm_runtime_put_sync(hdptx->dev);
 
-	return rk_hdptx_phy_consumer_get(hdptx);
+	return ret;
 }
 
 static void rk_hdptx_phy_clk_unprepare(struct clk_hw *hw)
@@ -2226,6 +2238,7 @@ static void rk_hdptx_phy_clk_unprepare(struct clk_hw *hw)
 	struct rk_hdptx_phy *hdptx = to_rk_hdptx_phy(hw);
 
 	rk_hdptx_phy_consumer_put(hdptx, true);
+	pm_runtime_put_sync(hdptx->dev);
 }
 
 #define PLL_REF_CLK 24000000ULL
@@ -2405,6 +2418,14 @@ static int rk_hdptx_phy_clk_determine_rate(struct clk_hw *hw,
 {
 	struct rk_hdptx_phy *hdptx = to_rk_hdptx_phy(hw);
 
+	if (hdptx->clk_only || !hdptx->hdmi_cfg.rate) {
+		if (req->rate > HDMI20_MAX_RATE)
+			return -EINVAL;
+
+		hdptx->clk_only = true;
+		return 0;
+	}
+
 	/*
 	 * For uncommitted PLL configuration, invalidate the current clock rate
 	 * to ensure rk_hdptx_phy_clk_set_rate() will be always invoked.
@@ -2428,6 +2449,12 @@ static int rk_hdptx_phy_clk_set_rate(struct clk_hw *hw, unsigned long rate,
 {
 	struct rk_hdptx_phy *hdptx = to_rk_hdptx_phy(hw);
 
+	if (hdptx->clk_only) {
+		hdptx->hdmi_cfg.mode = PHY_HDMI_MODE_TMDS;
+		hdptx->hdmi_cfg.rate = rate;
+		hdptx->hdmi_cfg.bpc = 8;
+	}
+
 	/*
 	 * The link rate would be normally programmed in HW during
 	 * phy_ops.power_on() or clk_ops.prepare() callbacks, but it might
-- 
2.34.1


