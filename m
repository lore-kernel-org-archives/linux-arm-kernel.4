Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A689A606A31F
	for <linux-arm-kernel@archiver.kernel.org>; Wed, 23 Dec 2026 12:40:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=mDUcTIm9;
	dkim=pass (2048-bit key) header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=mail header.b=ibI2Iw4X
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=xofaNQsS0ikc87JCkzETNa10r8toYw0r+L/er0Av1qM=; b=mDUcTIm9xCwzcl
	EiT/izyId/9CXtMTqP5UXwcGgQc5kFLVFSIygForpMSixUDRPXHCAIvNQb3IMmjNK5Kig8RmOY3mA
	hNwFLq+l2GUM8UuxYgAKLgQgfXiT/k2eB7diNpT1EeNmrXzO3geqsWIlMVOMClY69kqNF9bKGUK1j
	C6Gg4GEC/AKUwrQINmnaFSuK8Y1U1H9+q+N38O9uOyBiTaZrSjCo9P1N0Z4sQthBlvJbNJGcLki9n
	0iVi+ZiZ+aUHdchiSK/Rgs3feiHfDm6xpKZcne7d489ixBS3i/CI4TgMq6IaebC//Kdo+vfkveiuJ
	1GklYW4ATtt4lYZfkUIQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgLdM-0000000DJYK-13OM;
	Wed, 23 Dec 2026 12:39:56 +0000
Received: from bali.collaboradmins.com ([2a01:4f8:201:9162::2])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgLcR-0000000DIPp-09zc;
	Wed, 23 Dec 2026 12:39:00 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=collabora.com;
	s=mail; t=1798029537;
	bh=nYDH09JGpbD8XC7DaVaOB+wqQzPo6vOu3KErYTv/abY=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:From;
	b=ibI2Iw4X5WRFu6+QHkHXrBWzX5IN+49MKLpQG25NtzDlidpqJ4+3oGfX1aQqMuu+x
	 2yTfMbFZG1JOvNMUw84jjYHf8fC3QhR0ljjiz0WvcYRQ0cYKd6Y2fazMEh7Hnzc/4Z
	 u+KRTNkO31iVaobYh+B5UvbzjcN1EkAwFNIBsoP8Ot8TQD//+sKGTB6xJzqnsifhnD
	 iGCi7zy8MrxDg+kFqtqjdlsT/qYLcJITPMMsYeoRd0SNJNIuj2WIP2p3HchMYFr/Gm
	 u/lvHz7L5vEiyWsXjjINy8hXm8S/v5dKoHR/odNlshk/MKzGS6qHC9VDx6FI+RdHb/
	 seANdts/myzIw==
Received: from localhost (unknown [100.64.0.241])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange secp256r1 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	(Authenticated sender: cristicc)
	by bali.collaboradmins.com (Postfix) with ESMTPSA id E3BA317E3CC3;
	Wed, 23 Dec 2026 13:38:56 +0100 (CET)
From: Cristian Ciocaltea <cristian.ciocaltea@collabora.com>
Date: Wed, 23 Dec 2026 14:38:48 +0200
Subject: [PATCH 20/27] drm/display: hdmi: Add TxFFE level control to FRL
 helper
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261223-hdmi21-frl-v1-20-ec4c74878c2e@collabora.com>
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
X-CRM114-CacheID: sfid-20261223_043859_263845_BFB5400C 
X-CRM114-Status: GOOD (  15.55  )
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

Extend the FRL link training state machine to handle sink requested
Transmitter Feed-Forward Equalization (TxFFE) level increases.

During LTS:3, a sink can signal that it needs a higher TxFFE level on
the source to improve signal integrity at a given FRL rate, instead of
immediately requesting a rate downgrade.  Incrementally raise the level,
applied to all lanes, via the new .frl_set_ffe_level() connector
callback, rather than dropping straight to LTS:L.

In LTS:2 and LTS:4, advertise the maximum level supported by the source
(supported_ffe_level) to the sink via drm_scdc_set_frl(), while also
resetting the active TxFFE level to 0 on the source, as required by the
HDMI 2.1 specification.

Signed-off-by: Cristian Ciocaltea <cristian.ciocaltea@collabora.com>
---
 drivers/gpu/drm/display/drm_hdmi_helper.c | 59 ++++++++++++++++++++++++++-----
 include/drm/drm_connector.h               |  6 ++++
 2 files changed, 57 insertions(+), 8 deletions(-)

diff --git a/drivers/gpu/drm/display/drm_hdmi_helper.c b/drivers/gpu/drm/display/drm_hdmi_helper.c
index 2b8230fabe4c..f796dea8841d 100644
--- a/drivers/gpu/drm/display/drm_hdmi_helper.c
+++ b/drivers/gpu/drm/display/drm_hdmi_helper.c
@@ -940,7 +940,7 @@ drm_connector_hdmi_frl_lts1(struct drm_connector *connector)
 }
 
 /*
- * Check if sink is ready to training. Set FRL rate.
+ * Check if sink is ready to training. Set FRL rate & max FFE level.
  */
 static enum drm_hdmi_frl_lts
 drm_connector_hdmi_frl_lts2(struct drm_connector *connector)
@@ -972,6 +972,7 @@ drm_connector_hdmi_frl_lts2(struct drm_connector *connector)
 		if (val & SCDC_FLT_READY) {
 			u8 rate_per_lane = connector->hdmi.scdc_work_data.frl_rate_per_lane;
 			u8 lanes = connector->hdmi.scdc_work_data.frl_lanes;
+			u8 max_ffe = connector->hdmi.funcs->supported_ffe_level;
 
 			ret = connector->hdmi.funcs->frl_configure(connector,
 								   rate_per_lane, lanes);
@@ -981,14 +982,25 @@ drm_connector_hdmi_frl_lts2(struct drm_connector *connector)
 				return DRM_HDMI_FRL_LTSL;
 			}
 
-			drm_dbg_kms(connector->dev, "FRL LTS:2 set rate=%ux%u\n",
-				    rate_per_lane, lanes);
+			drm_dbg_kms(connector->dev, "FRL LTS:2 set rate=%ux%u max_ffe=%u\n",
+				    rate_per_lane, lanes, max_ffe);
+
+			if (max_ffe) {
+				ret = connector->hdmi.funcs->frl_set_ffe_level(connector, 0);
+				if (ret) {
+					drm_err(connector->dev,
+						"FRL LTS:2 set_ffe_level failed: %d\n", ret);
+					return DRM_HDMI_FRL_LTSL;
+				}
+			}
+
+			connector->hdmi.scdc_work_data.ffe_level = 0;
 
 			/*
 			 * Disable Read Requests and allow the sink to request
 			 * re-training.
 			 */
-			if (drm_scdc_set_frl(connector, rate_per_lane, lanes, 0))
+			if (drm_scdc_set_frl(connector, rate_per_lane, lanes, max_ffe))
 				ret = drm_scdc_writeb(connector->ddc, SCDC_CONFIG_0, 0);
 			else
 				ret = -EIO;
@@ -1123,8 +1135,27 @@ drm_connector_hdmi_frl_lts3(struct drm_connector *connector)
 			}
 
 			if (drm_hdmi_frl_ltp_any(ltp, lanes, 0xe)) {
-				drm_err(dev, "FRL LTS:3 FFE level update not expected\n");
-				return DRM_HDMI_FRL_LTSL;
+				u8 ffe_level = hdmi->scdc_work_data.ffe_level + 1;
+
+				if (!hdmi->funcs->supported_ffe_level) {
+					drm_err(dev, "FRL LTS:3 FFE level update not expected\n");
+					return DRM_HDMI_FRL_LTSL;
+				}
+
+				if (ffe_level > hdmi->funcs->supported_ffe_level) {
+					drm_err(dev, "FRL LTS:3 FFE level limit (%u) reached\n",
+						hdmi->funcs->supported_ffe_level);
+					return DRM_HDMI_FRL_LTSL;
+				}
+
+				ret = hdmi->funcs->frl_set_ffe_level(connector, ffe_level);
+				if (ret) {
+					drm_err(dev, "FRL LTS:3 set_ffe_level failed: %d\n", ret);
+					return DRM_HDMI_FRL_LTSL;
+				}
+
+				hdmi->scdc_work_data.ffe_level = ffe_level;
+				drm_dbg_kms(dev, "FRL LTS:3 FFE level up to %u\n", ffe_level);
 			} else if (drm_hdmi_frl_ltp_any(ltp, lanes, 0x3) &&
 				   !hdmi->scdc_work_data.flt_no_timeout) {
 				drm_dbg_kms(dev, "FRL LTS:3 ignore Nyquist clock pattern\n");
@@ -1162,7 +1193,7 @@ drm_connector_hdmi_frl_lts3(struct drm_connector *connector)
 static enum drm_hdmi_frl_lts
 drm_connector_hdmi_frl_lts4(struct drm_connector *connector)
 {
-	u8 try_rate_per_lane, try_lanes;
+	u8 try_rate_per_lane, try_lanes, max_ffe;
 	int ret;
 
 	if (!drm_scdc_calc_lower_frl(connector->hdmi.scdc_work_data.frl_rate_per_lane,
@@ -1182,10 +1213,22 @@ drm_connector_hdmi_frl_lts4(struct drm_connector *connector)
 		return DRM_HDMI_FRL_LTSL;
 	}
 
+	max_ffe = connector->hdmi.funcs->supported_ffe_level;
+	if (max_ffe) {
+		ret = connector->hdmi.funcs->frl_set_ffe_level(connector, 0);
+		if (ret) {
+			drm_err(connector->dev,
+				"FRL LTS:4 set_ffe_level failed: %d\n", ret);
+			return DRM_HDMI_FRL_LTSL;
+		}
+	}
+
+	connector->hdmi.scdc_work_data.ffe_level = 0;
+
 	connector->hdmi.scdc_work_data.frl_rate_per_lane = try_rate_per_lane;
 	connector->hdmi.scdc_work_data.frl_lanes = try_lanes;
 
-	if (drm_scdc_set_frl(connector, try_rate_per_lane, try_lanes, 0))
+	if (drm_scdc_set_frl(connector, try_rate_per_lane, try_lanes, max_ffe))
 		ret = drm_scdc_writeb(connector->ddc, SCDC_UPDATE_0, SCDC_FLT_UPDATE);
 	else
 		ret = -EIO;
diff --git a/include/drm/drm_connector.h b/include/drm/drm_connector.h
index 1b0df6b3a8b0..f25ef654ce18 100644
--- a/include/drm/drm_connector.h
+++ b/include/drm/drm_connector.h
@@ -2457,6 +2457,12 @@ struct drm_connector_hdmi {
 		 * @scdc_work only monitors the link for re-train requests.
 		 */
 		bool flt_passed;
+
+		/**
+		 * @ffe_level: Current TxFFE level, reset to 0 when training
+		 * starts at a given FRL rate.
+		 */
+		u8 ffe_level;
 	} scdc_work_data;
 
 	/**

-- 
2.56.0


