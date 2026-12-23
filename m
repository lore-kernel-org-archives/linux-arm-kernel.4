Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 626ED606A336
	for <linux-arm-kernel@archiver.kernel.org>; Wed, 23 Dec 2026 12:40:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=lRumJN+G;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=casper.20170209 header.b=KAxGycrW;
	dkim=pass (2048-bit key) header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=mail header.b=GWTqKEXb
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=5mM/FipiJTqR5UsuRiX1j1JWbpGI3tfjysSlwPgdRew=; b=lRumJN+GUbI8Rm
	Y4c2J23lcy/XOaqVm3QaQ2Ll8rHj+NldZ6hEcG8H9qa4KsyZfLz/AlxbPIzhRgAon4OK+reY1ObFs
	Y41XPq7iE1sSk/F0M6LD6MNCd4ik1I2SSUNvZLiw28oq/0/FseBd4HbEHNROwOrZ5WLzHgMuocfic
	fr0082KLqXUlksis7vH6YynSliVnPx+v/wfCDxYrbzXMS8agpzi28D6nQgPgUiUwyJIx8/4ZcX+43
	FCdlAtAsjYb7jEEc/5gd9VsUU6g6cKSrJX61Um5bfL59mN7Jg2kRze/XR3WPjuPFmd1qLU7GCEc7l
	uH6Xb8vj96dDQBtGVSIg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgLdQ-0000000DJkt-2mTO;
	Wed, 23 Dec 2026 12:40:00 +0000
Received: from casper.infradead.org ([2001:8b0:10b:1236::1])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgLcV-0000000DITo-01hY;
	Wed, 23 Dec 2026 12:39:03 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=casper.20170209; h=Cc:To:In-Reply-To:References:Message-Id
	:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:From:Sender
	:Reply-To:Content-ID:Content-Description;
	bh=5mM/FipiJTqR5UsuRiX1j1JWbpGI3tfjysSlwPgdRew=; b=KAxGycrW8woEwq7G5m2ZUzrp08
	7vVLhHWthMeEdeyJo5xEvsAma1kwhEoZuYcuHZOTRJu0Pk3oppZnV+N7tdpH++vot/uU/kJ9fe5sD
	fccFVVSHpeDNmCLC8sGErH99k63AAHnlPC95CthrNev+YNK+Hlx6Owr1a/oGAJXven1LYdRag4uUL
	rYo5JCPJGLkR3J/mQYM5XX5hzICsYaI6BROfpbmQnK7W5qB4IuV2d+hEqDOKM2m1A+bi/txacnEUE
	X3Z/Ykw9CV+ht6BP8DraKMbBm8iftphX+NUuf3X45CJCPmVOpMS/Mex2tvuTBK0IOxPZasKS4MmbU
	Ea3zg0tw==;
Received: from bali.collaboradmins.com ([2a01:4f8:201:9162::2])
	by casper.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgLcR-00000008Fsa-3CO3;
	Wed, 23 Dec 2026 12:39:01 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=collabora.com;
	s=mail; t=1798029538;
	bh=2OFSmtcGp9O9tvZwoPfxclf+ZqVHgtHJCrVGQ73ZF6o=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:From;
	b=GWTqKEXbhvpOHCuokvwo0xXZJCibvUaoat0kSCxSoEH5cTxEOek3/EIDNkPnr2N4w
	 PKiObHCdraTSNkKeC5P6t/znfcW10Y8U8t+A0/v4d9S/8BBPYW3YHS02qshvLqsnEM
	 JtlpJ4vbTtkgmSXoRJeSlrxlNxGnV5SuFDd613esOY/YVda60dyK4Ep9M8V2ZsKNke
	 mx3wqm1yyKskCqX1Odd5dsw9voTeVe3Nnpe7QKVxKryeHSFSsF7/hP7/TxfNQLyTVQ
	 LD8wOrWsuy3xKjI/ymvDIvxrJ/A4usKUi0h54cl+0Sdeg70/4f7uSZ2xd6oJQtICcS
	 m7ExQhZ6zGqdw==
Received: from localhost (unknown [100.64.0.241])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange secp256r1 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	(Authenticated sender: cristicc)
	by bali.collaboradmins.com (Postfix) with ESMTPSA id 65A8217E3CC7;
	Wed, 23 Dec 2026 13:38:58 +0100 (CET)
From: Cristian Ciocaltea <cristian.ciocaltea@collabora.com>
Date: Wed, 23 Dec 2026 14:38:50 +0200
Subject: [PATCH 22/27] drm/rockchip: dw_hdmi_qp: Wire up TxFFE level
 control
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261223-hdmi21-frl-v1-22-ec4c74878c2e@collabora.com>
References: <20261223-hdmi21-frl-v1-0-ec4c74878c2e@collabora.com>
In-Reply-To: <20261223-hdmi21-frl-v1-0-ec4c74878c2e@collabora.com>
To: Helge Deller <deller@gmx.de>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 Andrzej Hajda <andrzej.hajda@intel.com>, 
 Neil Armstrong <neil.armstrong@linaro.org>, Robert Foss <rfoss@kernel.org>, 
 Laurent Pinchart <Laurent.pinchart@ideasonboard.com>, 
 Jonas Karlman <jonas@kwiboo.se>, Jernej Skrabec <jernej.skrabec@gmail.com>, 
 Luca Ceresoli <luca.ceresoli@bootlin.com>, Sandy Huang <hjc@rock-chips.com>, 
 =?utf-8?q?Heiko_St=C3=BCbner?= <heiko@sntech.de>, 
 Andy Yan <andyshrk@163.com>
Cc: kernel@collabora.com, linux-fbdev@vger.kernel.org, 
 dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org, 
 linux-rockchip@lists.infradead.org, linux-arm-kernel@lists.infradead.org
X-Mailer: b4 0.15.2
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261223_123859_849124_9D0E7718 
X-CRM114-Status: GOOD (  10.70  )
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
X-Spam-Status: No, score=-20.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Implement the .set_ffe_level() PHY callback, enabling the FLT state
machine to request FFE level adjustments from the PHY during FRL link
training.

The callback delegates to phy_configure() with the requested FFE level,
using a dedicated flag to distinguish it from a regular rate
reconfiguration.  This also requires setting the platform's
max_ffe_level, so the bridge knows the upper bound to advertise to the
sink.

Signed-off-by: Cristian Ciocaltea <cristian.ciocaltea@collabora.com>
---
 drivers/gpu/drm/rockchip/dw_hdmi_qp-rockchip.c | 16 ++++++++++++++++
 1 file changed, 16 insertions(+)

diff --git a/drivers/gpu/drm/rockchip/dw_hdmi_qp-rockchip.c b/drivers/gpu/drm/rockchip/dw_hdmi_qp-rockchip.c
index bee257d89a7a..2817b05e865a 100644
--- a/drivers/gpu/drm/rockchip/dw_hdmi_qp-rockchip.c
+++ b/drivers/gpu/drm/rockchip/dw_hdmi_qp-rockchip.c
@@ -9,6 +9,7 @@
 
 #include <linux/clk.h>
 #include <linux/gpio/consumer.h>
+#include <linux/hdmi.h>
 #include <linux/hw_bitfield.h>
 #include <linux/mfd/syscon.h>
 #include <linux/media-bus-format.h>
@@ -412,6 +413,18 @@ static int dw_hdmi_qp_rk3588_set_frl_rate(struct dw_hdmi_qp *dw_hdmi, void *data
 	return phy_configure(hdmi->phy, &phy_cfg);
 }
 
+static int dw_hdmi_qp_rk3588_set_ffe_level(struct dw_hdmi_qp *dw_hdmi, void *data,
+					   u8 ffe_level)
+{
+	struct rockchip_hdmi_qp *hdmi = (struct rockchip_hdmi_qp *)data;
+	union phy_configure_opts phy_cfg = {};
+
+	phy_cfg.hdmi.frl.ffe_level = ffe_level;
+	phy_cfg.hdmi.frl.set_ffe_level = true;
+
+	return phy_configure(hdmi->phy, &phy_cfg);
+}
+
 static const struct dw_hdmi_qp_phy_ops rk3588_hdmi_phy_ops = {
 	.init		= dw_hdmi_qp_rk3588_phy_init,
 	.disable	= dw_hdmi_qp_rk3588_phy_disable,
@@ -419,6 +432,7 @@ static const struct dw_hdmi_qp_phy_ops rk3588_hdmi_phy_ops = {
 	.enable_hpd	= dw_hdmi_qp_rk3588_enable_hpd,
 	.disable_hpd	= dw_hdmi_qp_rk3588_disable_hpd,
 	.set_frl_rate	= dw_hdmi_qp_rk3588_set_frl_rate,
+	.set_ffe_level	= dw_hdmi_qp_rk3588_set_ffe_level,
 };
 
 static enum drm_connector_status
@@ -477,6 +491,7 @@ static const struct dw_hdmi_qp_phy_ops rk3576_hdmi_phy_ops = {
 	.enable_hpd	= dw_hdmi_qp_rk3576_enable_hpd,
 	.disable_hpd	= dw_hdmi_qp_rk3576_disable_hpd,
 	.set_frl_rate	= dw_hdmi_qp_rk3588_set_frl_rate,
+	.set_ffe_level	= dw_hdmi_qp_rk3588_set_ffe_level,
 };
 
 static void dw_hdmi_qp_rk3588_hpd_work(struct work_struct *work)
@@ -736,6 +751,7 @@ static int dw_hdmi_qp_rockchip_bind(struct device *dev, struct device *master,
 	plat_data.max_bpc = 10;
 	plat_data.max_frl_rate_per_lane = cfg->max_frl_rate_per_lane;
 	plat_data.max_frl_lanes = cfg->max_frl_lanes;
+	plat_data.max_ffe_level = HDMI_2_1_FRL_FFE_LEVEL_MAX;
 
 	plat_data.supported_formats = BIT(DRM_OUTPUT_COLOR_FORMAT_RGB444) |
 				      BIT(DRM_OUTPUT_COLOR_FORMAT_YCBCR444) |

-- 
2.56.0


