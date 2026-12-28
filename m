Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D37BD606A31F
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 28 Dec 2026 11:12:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=i1ABvLcv;
	dkim=pass (2048-bit key) header.d=kemnade.info header.i=@kemnade.info header.a=rsa-sha256 header.s=20220719 header.b=Qh6tk4aH
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=gUxNWtyO8GVKQEmYGOhmpAENs/7gnKrFh7PZSj/Z9UY=; b=i1ABvLcvztvzCX
	RpyjdQV6kKd2FMlKaFaLz195JNcAGGlsjdRNlsMNKN01RkjkIqY6g6fpDBXi9Ksk5l5d0rlfwGAWb
	3PiTR0+MNwpESAys8M01WFJH/UckePhRYc4TM0ojxQKeYonDK1tR7RHpF3aQF43IabvccEkENsVq7
	8HtCeupdq6b8/u5fMkc9iI9qNsJDpakC1BmBbYPMz6fPTe8SvRolxX+kfbJg/1ZgfvqqPu9mXxNDF
	QEU67xR6elvabz6jdhm0rvL1JJkKTfisBKmP6vVA1IBH4qH5T1C9Qvf2QCc10fTiarV2OV2OeZhmR
	f+/C47h+f3G7NwxdbR3w==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xi8dv-000000024Tz-1jgB;
	Mon, 28 Dec 2026 11:11:55 +0000
Received: from mail.andi.de1.cc ([2a02:c205:3004:2154::1])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xi8dr-000000024Qu-3RVP
	for linux-arm-kernel@lists.infradead.org;
	Mon, 28 Dec 2026 11:11:53 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=kemnade.info; s=20220719; h=Cc:To:In-Reply-To:References:Subject:From:
	Reply-To:Content-ID:Content-Description;
	bh=gUxNWtyO8GVKQEmYGOhmpAENs/7gnKrFh7PZSj/Z9UY=; t=1798456311; x=1799665911; 
	b=Qh6tk4aHLTqdYUaLK4XcxUSp9OEQeNb6h/TC9ShCKHQzZBjMc4CMCMRHIqv344uau1zSsmblwwO
	nSReJuCUQSt1UAQg+sweS6o7sNrSlj6K57O9WO2hCq4TpWr3cd388e83ZZSvrR23llWm5zRmbAtyu
	g+l9fViQkt854fzVHACloGpLVwNYfzCu9KOAg/mhO/tCgBtOV2ERNHi+HNqyAnj6bf5UH4ODDDucd
	Tj0lCgftVts9b2Vb2veVE6fNxTzfIg3PmQnYpDgbjZTQer6nvYLBZIBNsKoMEAa0Tyzqow0JIHdeb
	KOusse530+vNBr3W20hLMzdus70Qk17xY35Q==;
From: Andreas Kemnade <andreas@kemnade.info>
Date: Mon, 28 Dec 2026 12:09:57 +0100
Subject: [PATCH v2 04/11] drm/bridge: tc358762: Move initialisation to
 pre_enable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261228-b2-panel-via-bridge-v2-4-d33db8c0c0b5@kemnade.info>
References: <20261228-b2-panel-via-bridge-v2-0-d33db8c0c0b5@kemnade.info>
In-Reply-To: <20261228-b2-panel-via-bridge-v2-0-d33db8c0c0b5@kemnade.info>
To: Neil Armstrong <neil.armstrong@linaro.org>, 
 Jessica Zhang <jesszhan0024@gmail.com>, David Airlie <airlied@gmail.com>, 
 Simona Vetter <simona@ffwll.ch>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Andrzej Hajda <andrzej.hajda@intel.com>, 
 Robert Foss <rfoss@kernel.org>, 
 Laurent Pinchart <Laurent.pinchart@ideasonboard.com>, 
 Jonas Karlman <jonas@kwiboo.se>, Jernej Skrabec <jernej.skrabec@gmail.com>, 
 Luca Ceresoli <luca.ceresoli@bootlin.com>, Marek Vasut <marex@denx.de>, 
 Aaro Koskinen <aaro.koskinen@iki.fi>, Kevin Hilman <khilman@baylibre.com>, 
 Roger Quadros <rogerq@kernel.org>, Tony Lindgren <tony@atomide.com>, 
 hns@goldelico.com
Cc: dri-devel@lists.freedesktop.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, linux-omap@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, 
 Andreas Kemnade <andreas@kemnade.info>
X-Mailer: b4 0.17-dev-1b309
X-Developer-Signature: v=1; a=openpgp-sha256; l=3609; i=andreas@kemnade.info;
 h=from:subject:message-id; bh=QtNzF5W5m4bKuFBfxx0ZgvqsyL2m74pgB+KL5hgQ54E=;
 b=owEBbQKS/ZANAwAKAYRhRfpAKNzxAcsmYgBrMkOc5J53AirnfLNfG2bCWEI5LSC7lGcX+nVrv
 m7xIfBEN7WJAjMEAAEKAB0WIQTY6xCZL0TEE1XHfFiEYUX6QCjc8QUCazJDnAAKCRCEYUX6QCjc
 8fNxD/95HQpS6fTSWchAq28cWFPSJRWnSFi6rqWD8B5gF8h/92RQlC+hbeumOARsJmZbpoNr/zX
 ofhJRaiYMPk6eaQyKa0J4SqPLLoV5GXA7eoExZA4uWswQrJUZQYOl4HRbmlUIf+FyQxA3jube2R
 oQa6n32j1gAYMhsrm53cmPXzCCaOk+YiK4d+wXfujWvsnJCtKEZpt5NSiqwBceFdUFkB9cR7jm8
 V9c9JzTsRtQCbKA4Rr0J9OVDBQj3npXvgxYNx/dUnp/rnHmrBHemSdibBcmqE5A05iKSSrT0e03
 SyRT2Xt3ONL8S8xTQHY8q6yjKua+pcyWdY/+4MjuAmE4BZm1Yg0MxCbPB13Yfyzn1HsqIkJOJNX
 m46yWMtNmU/tK64Z75vo26ct6au43wh61DK9JsPwIerlxPp9EUxgFoZvINIkkL9l+pligj/1t9S
 8X/zS2uyaF2ZkZF+YgEPUKXuJMPKSDPPI8YwVZ7qGulsItHlgJchHw9JdQ7dI5uEl+1X+sVKgon
 JwIX7FbShYYpWkqJYUFENsOcEOjbW9ayRDj78NpuE0avbeVaJsHAZd94ZTZ6A5lD4npjjzKL3WO
 P7LB8Qbmxs4v3+9jf+3Wd/uNmqvXILlzjb41JPcFHFGh/bL/qLbGndnEIXkCC4waaNuy5Af+gNZ
 7Q8nOwo0BG/NHbQ==
X-Developer-Key: i=andreas@kemnade.info; a=openpgp;
 fpr=EEC0DB858E66C0DA70620AC07DBD6AC74DE29324
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261228_031151_914587_806970AF 
X-CRM114-Status: GOOD (  12.56  )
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
X-Spam-Status: No, score=-19.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

To allow panels to use SPI already in the prepare function, have things
already setup here, but do not enable output by setting LCDCTRL there yet.

Signed-off-by: Andreas Kemnade <andreas@kemnade.info>
---
 drivers/gpu/drm/bridge/tc358762.c | 51 +++++++++++++++++++++------------------
 1 file changed, 27 insertions(+), 24 deletions(-)

diff --git a/drivers/gpu/drm/bridge/tc358762.c b/drivers/gpu/drm/bridge/tc358762.c
index 4e9da4bf41d2c..58f798b2bc024 100644
--- a/drivers/gpu/drm/bridge/tc358762.c
+++ b/drivers/gpu/drm/bridge/tc358762.c
@@ -100,6 +100,7 @@ struct tc358762 {
 	struct gpio_desc *reset_gpio;
 	bool pre_enabled;
 	int error;
+	u32 lcdctrl;
 	bool use_vtg;
 };
 
@@ -171,6 +172,11 @@ static void tc358762_pre_enable(struct drm_bridge *bridge,
 				struct drm_atomic_commit *state)
 {
 	struct tc358762 *ctx = bridge_to_tc358762(bridge);
+	struct drm_connector_state *conn_state;
+	struct drm_bridge_state *bridge_state;
+	struct drm_crtc_state *crtc_state;
+	struct drm_connector *connector;
+	struct drm_display_mode *mode;
 	int ret;
 
 	ret = regulator_enable(ctx->regulator);
@@ -182,21 +188,6 @@ static void tc358762_pre_enable(struct drm_bridge *bridge,
 		usleep_range(5000, 10000);
 	}
 
-	ctx->pre_enabled = true;
-}
-
-static void tc358762_enable(struct drm_bridge *bridge,
-			    struct drm_atomic_commit *state)
-{
-	struct tc358762 *ctx = bridge_to_tc358762(bridge);
-	struct drm_connector_state *conn_state;
-	struct drm_bridge_state *bridge_state;
-	struct drm_crtc_state *crtc_state;
-	struct drm_connector *connector;
-	struct drm_display_mode *mode;
-	u32 lcdctrl;
-	int ret;
-
 	bridge_state = drm_atomic_get_new_bridge_state(state, bridge);
 
 	connector = drm_atomic_get_new_connector_for_encoder(state, bridge->encoder);
@@ -244,26 +235,23 @@ static void tc358762_enable(struct drm_bridge *bridge,
 		tc358762_write(ctx, LCDC_VFUEN, BIT(0));
 	}
 
-	lcdctrl = FIELD_PREP(LCDCTRL_PXLFORM, LCDCTRL_PXLFORM_RGB888) |
-		  LCDCTRL_DPI_EN;
+	ctx->lcdctrl = FIELD_PREP(LCDCTRL_PXLFORM, LCDCTRL_PXLFORM_RGB888) | LCDCTRL_DPI_EN;
 
 	if (ctx->use_vtg)
-		lcdctrl |= LCDCTRL_VTGEN;
+		ctx->lcdctrl |= LCDCTRL_VTGEN;
 
 	/* Note: DCLK_POL affects pixdata, de and syncs */
 	if (bridge_state->output_bus_cfg.flags & DRM_BUS_FLAG_PIXDATA_DRIVE_POSEDGE)
-		lcdctrl |= LCDCTRL_DCLK_POL;
+		ctx->lcdctrl |= LCDCTRL_DCLK_POL;
 
 	if (mode->flags & DRM_MODE_FLAG_PHSYNC)
-		lcdctrl |= LCDCTRL_HSYNC_POL;
+		ctx->lcdctrl |= LCDCTRL_HSYNC_POL;
 
 	if (mode->flags & DRM_MODE_FLAG_PVSYNC)
-		lcdctrl |= LCDCTRL_VSYNC_POL;
+		ctx->lcdctrl |= LCDCTRL_VSYNC_POL;
 
 	if (bridge_state->output_bus_cfg.flags & DRM_BUS_FLAG_DE_LOW)
-		lcdctrl |= LCDCTRL_DE_POL;
-
-	tc358762_write(ctx, LCDCTRL, lcdctrl);
+		ctx->lcdctrl |= LCDCTRL_DE_POL;
 
 	tc358762_write(ctx, PPI_STARTPPI, PPI_STARTPPI_STARTPPI);
 	tc358762_write(ctx, DSI_STARTDSI, DSI_STARTDSI_STARTDSI);
@@ -273,6 +261,21 @@ static void tc358762_enable(struct drm_bridge *bridge,
 	ret = tc358762_clear_error(ctx);
 	if (ret < 0)
 		dev_err(ctx->dev, "error initializing bridge (%d)\n", ret);
+
+	ctx->pre_enabled = true;
+}
+
+static void tc358762_enable(struct drm_bridge *bridge,
+			    struct drm_atomic_commit *state)
+{
+	struct tc358762 *ctx = bridge_to_tc358762(bridge);
+	int ret;
+
+	tc358762_write(ctx, LCDCTRL, ctx->lcdctrl);
+
+	ret = tc358762_clear_error(ctx);
+	if (ret < 0)
+		dev_err(ctx->dev, "error enabling bridge (%d)\n", ret);
 }
 
 static int tc358762_attach(struct drm_bridge *bridge,

-- 
2.47.3


