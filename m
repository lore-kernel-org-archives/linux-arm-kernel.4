Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 97749606A31F
	for <linux-arm-kernel@archiver.kernel.org>; Wed, 23 Dec 2026 12:40:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=eODhnQEX;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=desiato.20200630 header.b=ZRigVi+i;
	dkim=pass (2048-bit key) header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=mail header.b=jCZ6grFI
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=b8i6CHF6fBWsLCoWkPh8MJ09BbZdvLQe/x+tVDJOphc=; b=eODhnQEXXyNE4d
	keOZP2WQRBw6qywvE7CZNEH6c3lRV/CjM17x8dNXLe6AeWcGNjqcQ8Hp7CC7WWCgAn9oU6eWzyaLU
	doQFbR+Jc3AJhiqMb/zeiv0kEbryVKjbkznhlghB4HecIg/k0r4R+1B5p5ikTrq9CCe+S9/KeDL69
	no6x8QSr5abf3lh/mI8fpD995kFvmEwEgvnH4rQhcJc0bfLKmEw0tYSRCiRYbrh/7+d/G0IBmQ9kw
	yQ+7GgbAlTtz70WpBheeBKbXhXNr/rQwe62ky8d9ULgpIwDAYpRHLU+0ZvGmYwS+1i1AQ7A/w0Ifl
	DjLQqMJ5pHVMjz6xWoag==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgLdv-0000000DKdr-1zPO;
	Wed, 23 Dec 2026 12:40:31 +0000
Received: from desiato.infradead.org ([2001:8b0:10b:1:d65d:64ff:fe57:4e05])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgLcY-0000000DIXV-2TR7;
	Wed, 23 Dec 2026 12:39:06 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=desiato.20200630; h=Cc:To:In-Reply-To:References:
	Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Sender:Reply-To:Content-ID:Content-Description;
	bh=b8i6CHF6fBWsLCoWkPh8MJ09BbZdvLQe/x+tVDJOphc=; b=ZRigVi+iuKwJ0EqQ7Z9a4WCMQ7
	bpiAazK61IMswlX6J4iOLiXK231iHnMC2n4ix2adMMX5+iUfTGV1cy2Tv6jnFRFjuobhOPfK8LoU/
	XkGhoxwRipsYgG+dcRZHPJPyT2U06Lh0QwD5TWct3w1UvwlLnVVMRize9ClhEQLeomcF7/JNy+SK0
	hGmf1cRlt3SufhHyB8pd7+KL4WZ+TB+GzbuK4OsUof6V1UoWhDM8P1fdEt2R5Xc4FCt7//3Dvp8Ae
	CtLHkGGav4joMvtSnXD2482FieFxvSotU5AIeD5GQzeSc9WWDWqO38/RPPRsHXcHjeqOCN8f/8cn4
	/sylCn5g==;
Received: from bali.collaboradmins.com ([2a01:4f8:201:9162::2])
	by desiato.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgLcP-0000000CDbz-3ZWI;
	Wed, 23 Dec 2026 12:39:04 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=collabora.com;
	s=mail; t=1798029530;
	bh=2ZiQ+Q1CIHzYI5tUb8xVUqQ693fJ4a/FbO8Omc7AmGM=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:From;
	b=jCZ6grFIwIAcAWycHZDqMdiX3DD2uzjebHTlqXLz+3ZQNBt9/MGKaxbGrSBzjpfMN
	 09VofDz2D1Ih0zsfrkc2LwkF458PnHzbpFdLS2aTU4+Ud1HsRm3O9TAkyfpjt7o/uf
	 ZlMON/AFtHO5cCool5ccps6bKcdJF1vuA6MPCJGDB1qO/KZqnAIKlSAhQsuJiHI0AN
	 Td5HB6e9t74O4fVaUfM//+2YEOBc8MB7xnPjlttFWxwt1ByR7Xi2A24qQMZ2fyEZfp
	 09l+bqGQfNt2TlxXh003w/CMfHrZScFLKJ/jGOK/A/sFMWDqHE4PmhKxQlZ4a7WQ7P
	 sVDTSrrr9bVNw==
Received: from localhost (unknown [100.64.0.241])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange secp256r1 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	(Authenticated sender: cristicc)
	by bali.collaboradmins.com (Postfix) with ESMTPSA id 4008517E3C8F;
	Wed, 23 Dec 2026 13:38:50 +0100 (CET)
From: Cristian Ciocaltea <cristian.ciocaltea@collabora.com>
Date: Wed, 23 Dec 2026 14:38:39 +0200
Subject: [PATCH 11/27] drm/display: bridge-connector: Wire up HDMI 2.1 FRL
 bridge ops
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261223-hdmi21-frl-v1-11-ec4c74878c2e@collabora.com>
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
X-CRM114-CacheID: sfid-20261223_123902_936196_B0062086 
X-CRM114-Status: GOOD (  14.16  )
X-Spam-Score: -0.2 (/)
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

For bridges advertising HDMI 2.1, wire up the bridge connector's
.frl_{configure,set_ltp,tx_start,tx_stop,fallback_tmds}() callbacks to
the corresponding .hdmi_frl_*() bridge ops, and make sure the latter are
all provided.

Additionally, propagate the bridge's max FRL rate per lane and lane
count to the connector, so that the FRL helpers take the bridge limits
into account.

Signed-off-by: Cristian Ciocaltea <cristian.ciocaltea@collabora.com>
---
 drivers/gpu/drm/display/drm_bridge_connector.c | 98 +++++++++++++++++++++++++-
 1 file changed, 97 insertions(+), 1 deletion(-)

diff --git a/drivers/gpu/drm/display/drm_bridge_connector.c b/drivers/gpu/drm/display/drm_bridge_connector.c
index 2202e6044444..1caa6d16845c 100644
--- a/drivers/gpu/drm/display/drm_bridge_connector.c
+++ b/drivers/gpu/drm/display/drm_bridge_connector.c
@@ -611,6 +611,73 @@ static int drm_bridge_connector_scrambler_disable(struct drm_connector *connecto
 	return bridge->funcs->hdmi_scrambler_disable(bridge);
 }
 
+static int drm_bridge_connector_frl_configure(struct drm_connector *connector,
+					      u8 rate_per_lane, u8 lanes)
+{
+	struct drm_bridge_connector *bridge_connector =
+		to_drm_bridge_connector(connector);
+	struct drm_bridge *bridge;
+
+	bridge = bridge_connector->bridge_hdmi;
+	if (!bridge)
+		return -EINVAL;
+
+	return bridge->funcs->hdmi_frl_configure(bridge, rate_per_lane, lanes);
+}
+
+static int drm_bridge_connector_frl_set_ltp(struct drm_connector *connector,
+					    u8 ln0, u8 ln1, u8 ln2, u8 ln3)
+{
+	struct drm_bridge_connector *bridge_connector =
+		to_drm_bridge_connector(connector);
+	struct drm_bridge *bridge;
+
+	bridge = bridge_connector->bridge_hdmi;
+	if (!bridge)
+		return -EINVAL;
+
+	return bridge->funcs->hdmi_frl_set_ltp(bridge, ln0, ln1, ln2, ln3);
+}
+
+static int drm_bridge_connector_frl_tx_start(struct drm_connector *connector)
+{
+	struct drm_bridge_connector *bridge_connector =
+		to_drm_bridge_connector(connector);
+	struct drm_bridge *bridge;
+
+	bridge = bridge_connector->bridge_hdmi;
+	if (!bridge)
+		return -EINVAL;
+
+	return bridge->funcs->hdmi_frl_tx_start(bridge);
+}
+
+static int drm_bridge_connector_frl_tx_stop(struct drm_connector *connector)
+{
+	struct drm_bridge_connector *bridge_connector =
+		to_drm_bridge_connector(connector);
+	struct drm_bridge *bridge;
+
+	bridge = bridge_connector->bridge_hdmi;
+	if (!bridge)
+		return -EINVAL;
+
+	return bridge->funcs->hdmi_frl_tx_stop(bridge);
+}
+
+static int drm_bridge_connector_frl_fallback_tmds(struct drm_connector *connector)
+{
+	struct drm_bridge_connector *bridge_connector =
+		to_drm_bridge_connector(connector);
+	struct drm_bridge *bridge;
+
+	bridge = bridge_connector->bridge_hdmi;
+	if (!bridge)
+		return -EINVAL;
+
+	return bridge->funcs->hdmi_frl_fallback_tmds(bridge);
+}
+
 static const struct drm_edid *
 drm_bridge_connector_read_edid(struct drm_connector *connector)
 {
@@ -638,7 +705,7 @@ static const struct drm_connector_hdmi_funcs drm_bridge_connector_hdmi_funcs = {
 		.clear_infoframe = drm_bridge_connector_clear_hdmi_infoframe,
 		.write_infoframe = drm_bridge_connector_write_hdmi_infoframe,
 	},
-	/* scrambler, audio, hdr_drm and spd are set dynamically during init */
+	/* frl, scrambler, audio, hdr_drm and spd are set dynamically during init */
 };
 
 static const struct drm_connector_infoframe_funcs drm_bridge_connector_hdmi_audio_infoframe = {
@@ -947,6 +1014,14 @@ struct drm_connector *drm_bridge_connector_init(struct drm_device *drm,
 			     !bridge->funcs->hdmi_scrambler_disable))
 				return ERR_PTR(-EINVAL);
 
+			if (bridge->supported_hdmi_ver >= HDMI_VERSION_2_1 &&
+			    (!bridge->funcs->hdmi_frl_configure ||
+			     !bridge->funcs->hdmi_frl_set_ltp ||
+			     !bridge->funcs->hdmi_frl_tx_start ||
+			     !bridge->funcs->hdmi_frl_tx_stop ||
+			     !bridge->funcs->hdmi_frl_fallback_tmds))
+				return ERR_PTR(-EINVAL);
+
 			bridge_connector->bridge_hdmi = drm_bridge_get(bridge);
 		}
 
@@ -1050,6 +1125,14 @@ struct drm_connector *drm_bridge_connector_init(struct drm_device *drm,
 			bridge_connector->hdmi_funcs.supported_tmds_char_rate =
 				bridge_connector->bridge_hdmi->max_tmds_char_rate;
 
+		if (bridge_connector->bridge_hdmi->max_frl_rate_per_lane)
+			bridge_connector->hdmi_funcs.supported_frl_rate_per_lane =
+				bridge_connector->bridge_hdmi->max_frl_rate_per_lane;
+
+		if (bridge_connector->bridge_hdmi->max_frl_lanes)
+			bridge_connector->hdmi_funcs.supported_frl_lanes =
+				bridge_connector->bridge_hdmi->max_frl_lanes;
+
 		if (bridge_connector->bridge_hdmi->max_bpc)
 			bridge_connector->hdmi_funcs.max_bpc =
 				bridge_connector->bridge_hdmi->max_bpc;
@@ -1073,6 +1156,19 @@ struct drm_connector *drm_bridge_connector_init(struct drm_device *drm,
 				drm_bridge_connector_scrambler_disable;
 		}
 
+		if (bridge_connector->bridge_hdmi->supported_hdmi_ver >= HDMI_VERSION_2_1) {
+			bridge_connector->hdmi_funcs.frl_configure =
+				drm_bridge_connector_frl_configure;
+			bridge_connector->hdmi_funcs.frl_set_ltp =
+				drm_bridge_connector_frl_set_ltp;
+			bridge_connector->hdmi_funcs.frl_tx_start =
+				drm_bridge_connector_frl_tx_start;
+			bridge_connector->hdmi_funcs.frl_tx_stop =
+				drm_bridge_connector_frl_tx_stop;
+			bridge_connector->hdmi_funcs.frl_fallback_tmds =
+				drm_bridge_connector_frl_fallback_tmds;
+		}
+
 		ret = drmm_connector_hdmi_init(drm, connector,
 					       &drm_bridge_connector_funcs,
 					       &bridge_connector->hdmi_funcs,

-- 
2.56.0


