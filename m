Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B9BD3606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Wed,  2 Dec 2026 11:24:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=xBA6UYMR;
	dkim=pass (1024-bit key, unprotected) header.d=amarulasolutions.com header.i=@amarulasolutions.com header.a=rsa-sha256 header.s=google header.b=qVkKkj3o
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=yuTpockUI/iHTdyYQPyv8PCpeDlBjFrRbQyb0eM4hu0=; b=xBA6UYMRUwr+ky
	Ovuizh51C4anDynMARwsRgYER4E3zsUxtGBLej63oKAyHmsnwnYRIP0KPoV+PGC4XEF5pXE6yW20r
	REPwHDuKxQHCscO3uV2XFBqtoydiUEVy517s8v1M2PVGQ6WsMFusX5hrGA0xjDqpP3LYZZSXhtkas
	08kWlBOcBv5+fo/YssM4TfRiFbfGpTwVW8isxw+XWE4E/S+1eYmeMUsfuWcBGOXHCihne57zXR29u
	Ya9FX0Piz/TXSsHbnv4iSS5QTMkxGANvZutF0bHesoj8WF/WfGFSqEMQhCQfZRmx4N79r/kg/4zAK
	jnnHzm9Qh73uvHk0B0Gg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYhk1-0000000BBqE-2mis;
	Wed, 02 Dec 2026 10:39:13 +0000
Received: from mail-wr1-x431.google.com ([2a00:1450:4864:20::431])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYhjy-0000000BBnz-3q4K
	for linux-arm-kernel@lists.infradead.org;
	Wed, 02 Dec 2026 10:39:12 +0000
Received: by mail-wr1-x431.google.com with SMTP id ffacd0b85a97d-48e20ed3b9dso11486494f8f.2
        for <linux-arm-kernel@lists.infradead.org>; Wed, 02 Dec 2026 02:39:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=amarulasolutions.com; s=google; t=1796207949; x=1796812749; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=yuTpockUI/iHTdyYQPyv8PCpeDlBjFrRbQyb0eM4hu0=;
        b=qVkKkj3oyFcqv1Z9jUNP3kANWUNyuB0s1GGB903g6+4bJP3jcGtwPVenl1YOcFxUTa
         hhVCEFQ4CoR6e4SQnnew9QWan7oJ7HxkbBBFNy2Yvg84Ax2mWmSu55UAdgPfoCVSGoIi
         YSmGLsHQILoUMdJjX5sFBKMg2bpeetGaxucSw=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796207949; x=1796812749;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=yuTpockUI/iHTdyYQPyv8PCpeDlBjFrRbQyb0eM4hu0=;
        b=XAmZau3Q9CdjPJ4cKZCs68eQWow2ThquqqCg1mLv+7oO9a+z7rNz7kW6iqkgxoP3Qr
         6qijz3kbVLPK/qrKZbC3RQaG/OwE8S41Cex2kmXgu/wixZDjeOK2v190LvAyQEd6oZOT
         4ua1ehBTZD11QjnBRy/gizNNLAknW/mWucy5HdWRRdrjafjyGUS3pr+1VKoOE/pZhcg7
         MddZXpU05xzfInB9EL02BDlCAXsLAknxL7KFwt8lkPMiy6HNGZmxKEnBubjUdQOOv5DT
         lbNwsgEyZZRnkGrpd0uknRhHi+W/jtFpd43MJy0+5fX6LtwEJWLz7vy8fUcR7/wYJj17
         CuLg==
X-Forwarded-Encrypted: i=1; AL+hErG9btTnXs1aCVihr/AcK4sVg/qT4b5JRSZG1hCBNSCpU6h0hSy5UEk2OM1rjIKHXBZvaoUgXuQ75aYWUQZjyTeu@lists.infradead.org
X-Gm-Message-State: APuU4Z9vK11+EtuSWcyHyh1Bsj62bky9UYl8acwgAgihVI4e83aF/tfi
	9frnith1cpV6fwQB9NKK+VgQljCWHqDCcb4TsDxfPdv5RzfPJmS+t9liMnbBt3aaH3ET6Anui+f
	QccnK
X-Gm-Gg: AZFdTZc/QaBIQHWKtTtDhUcozz/7E1phyn7jnpNF3/ja13BTMGsAlUWYw1M0Nd/04PB
	CxOAeWhSDZrMftKBa1DjV1cHDSyI3upa9rvkLpj81HtUm3cooDDiCUZ48tWpVRg719g35sSvdWL
	kZOvnmIPCoziqEfO9+P3wyjUbpPca65XMUDwasdVGQs5Hh4dazbOmqN7LrURqCbpAEA+NgTlkUC
	I9LXQFBM1xgjrVKPdJp3P1itsGhxAHnHtebKtIXBtx/yxAnSGVsBmrTdOnb0V2PALu+sp4w0rRG
	H9jg6CMlAPu15nZhdNIL4brtYIdrJAMdS2x2kW38UAX3Tl1OcItNuze5DeYs5nmtS5wS4hIIdWY
	8TVugAweIk0yzsmCqxz7ntUnEP8Pe2AjsV4QCSMAjEwXLGk4eBUZmEH7pBU5mZl5B+ezFosB8HK
	YIASf790v5QvVauUoTO2ik1UkbWk7Exk9uYec4A7b9fpYaKuIQNjgGz8igJiIVpj0T7PFbqz8ba
	wo2cjXgzbyQPeirR6OZfb4D3o2qK3ltrcr52oiJAi+Y35C566uIvtqxjqJbvd2i3zRmyUeRxL7B
	+MsJy7+26u87fVK/zF1jzAhsbdBsQdak0mJB3c5Erx8fzXVZHCyaWJbJxQ6ckCcoygczqnaIGEJ
	5vhpCQfHPStEZSfoC6fy/
X-Received: by 2002:a05:6000:26ca:b0:4a6:4687:2ce9 with SMTP id ffacd0b85a97d-4abad5ac73dmr77139276f8f.4.1796207949129;
        Wed, 02 Dec 2026 02:39:09 -0800 (PST)
Received: from localhost.localdomain ([2001:b07:6474:ebbf:6962:3ebc:7df:e6bf])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab69bf61e8sm79130701f8f.11.2026.12.02.02.39.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 02:39:08 -0800 (PST)
From: Dario Binacchi <dario.binacchi@amarulasolutions.com>
To: Maxime Ripard <mripard@kernel.org>
Cc: Valeriy.Yatsenko@bshg.com,
	simon.holesch@bshg.com,
	michael@amarulasolutions.com,
	linux-amarula@amarulasolutions.com,
	Leonhard Hesse <leonhard.hesse@bshg.com>,
	=?UTF-8?q?M=C3=A0xim=20Pedraza=20Padilla?= <maximpedraza@gmail.com>,
	Dario Binacchi <dario.binacchi@amarulasolutions.com>,
	David Airlie <airlied@gmail.com>,
	Fabio Estevam <festevam@gmail.com>,
	Frank Li <Frank.Li@nxp.com>,
	Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
	Marek Vasut <marex@denx.de>,
	Pengutronix Kernel Team <kernel@pengutronix.de>,
	Sascha Hauer <s.hauer@pengutronix.de>,
	Simona Vetter <simona@ffwll.ch>,
	Stefan Agner <stefan@agner.ch>,
	Thomas Zimmermann <tzimmermann@suse.de>,
	dri-devel@lists.freedesktop.org,
	imx@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: [RFC PATCH v2 2/6] drm/mxsfb: Use the bridge connector
Date: Wed,  2 Dec 2026 11:38:50 +0100
Message-ID: <20261202103901.577431-3-dario.binacchi@amarulasolutions.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261202103901.577431-1-dario.binacchi@amarulasolutions.com>
References: <20261202103901.577431-1-dario.binacchi@amarulasolutions.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261202_023911_263707_A1D4DFB1 
X-CRM114-Status: GOOD (  18.81  )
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
X-Spam-Status: No, score=-18.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The state readout of a connector is implemented by the bridge
connector helper. Use it, as the LCDIF driver already does, in place
of the connector each bridge creates on its own.

Signed-off-by: Dario Binacchi <dario.binacchi@amarulasolutions.com>

---
The bridges used with this driver have not been checked one by one
for DRM_BRIDGE_ATTACH_NO_CONNECTOR support.

(no changes since v1)

 drivers/gpu/drm/mxsfb/Kconfig     |  2 ++
 drivers/gpu/drm/mxsfb/mxsfb_drv.c | 20 ++++++++++----------
 2 files changed, 12 insertions(+), 10 deletions(-)

diff --git a/drivers/gpu/drm/mxsfb/Kconfig b/drivers/gpu/drm/mxsfb/Kconfig
index 31db7a824a93..78e983b71ec0 100644
--- a/drivers/gpu/drm/mxsfb/Kconfig
+++ b/drivers/gpu/drm/mxsfb/Kconfig
@@ -15,6 +15,8 @@ config DRM_MXSFB
 	select DRM_GEM_DMA_HELPER
 	select DRM_PANEL
 	select DRM_PANEL_BRIDGE
+	select DRM_DISPLAY_HELPER
+	select DRM_BRIDGE_CONNECTOR
 	help
 	  Choose this option if you have an LCDIF or eLCDIF LCD controller.
 	  Those devices are found in various i.MX SoC (including i.MX23,
diff --git a/drivers/gpu/drm/mxsfb/mxsfb_drv.c b/drivers/gpu/drm/mxsfb/mxsfb_drv.c
index 30eefcc5cfdd..43d5590b1829 100644
--- a/drivers/gpu/drm/mxsfb/mxsfb_drv.c
+++ b/drivers/gpu/drm/mxsfb/mxsfb_drv.c
@@ -23,6 +23,7 @@
 #include <drm/clients/drm_client_setup.h>
 #include <drm/drm_atomic_helper.h>
 #include <drm/drm_bridge.h>
+#include <drm/drm_bridge_connector.h>
 #include <drm/drm_connector.h>
 #include <drm/drm_drv.h>
 #include <drm/drm_fbdev_dma.h>
@@ -118,7 +119,7 @@ static const struct drm_mode_config_helper_funcs mxsfb_mode_config_helpers = {
 static int mxsfb_attach_bridge(struct mxsfb_drm_private *mxsfb)
 {
 	struct drm_device *drm = mxsfb->drm;
-	struct drm_connector_list_iter iter;
+	struct drm_connector *connector;
 	struct drm_panel *panel;
 	struct drm_bridge *bridge;
 	int ret;
@@ -138,19 +139,18 @@ static int mxsfb_attach_bridge(struct mxsfb_drm_private *mxsfb)
 	if (!bridge)
 		return -ENODEV;
 
-	ret = drm_bridge_attach(&mxsfb->encoder, bridge, NULL, 0);
+	ret = drm_bridge_attach(&mxsfb->encoder, bridge, NULL,
+				DRM_BRIDGE_ATTACH_NO_CONNECTOR);
 	if (ret)
 		return dev_err_probe(drm->dev, ret, "Failed to attach bridge\n");
 
-	mxsfb->bridge = bridge;
+	connector = drm_bridge_connector_init(drm, &mxsfb->encoder);
+	if (IS_ERR(connector))
+		return dev_err_probe(drm->dev, PTR_ERR(connector),
+				     "Failed to init bridge connector\n");
 
-	/*
-	 * Get hold of the connector. This is a bit of a hack, until the bridge
-	 * API gives us bus flags and formats.
-	 */
-	drm_connector_list_iter_begin(drm, &iter);
-	mxsfb->connector = drm_connector_list_iter_next(&iter);
-	drm_connector_list_iter_end(&iter);
+	mxsfb->bridge = bridge;
+	mxsfb->connector = connector;
 
 	return 0;
 }
-- 
2.43.0


