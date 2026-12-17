Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D469C606A323
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 17 Dec 2026 14:24:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=BAkAXF/e;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=WgeQwCJr
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=KyGeoSJwH0ZqjuQnd/DRGx3UHg6T2TVH6/rvla5x1AE=; b=BAkAXF/e+foTiQ
	PzQc6tdsR9kow1LDFVZ2yTsA2EvGD1ejwBuOdr/FOw9c4bPtkAwR5EMA03dIrR39WzmNHgkQDiR1g
	UJfxyjjenhC8MGgqiChAzr5hRan8wjsrTLyYk55iTtkOH4fF2stPhcnwT7BLSadXsfueFpp0kZmo7
	6bLhCm4AT3szH7Vd7VcWoEr0PUR3fEEZoqNgnbC2R5B/YwxW6ueD2HD3LZkz7PFBwliCP9Eqz84Nr
	TPKB4CIAEpaRGPQDHdIPi6FqJV0M8LSCyM+7jxESZZtqmu+PMd5zZYSmOvJ3SEVX+u9r+bbnM+BCz
	pT9RUtarE/paSfhsdruQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeCPD-0000000H2sA-2tK6;
	Thu, 17 Dec 2026 14:24:27 +0000
Received: from smtpout-02.galae.net ([185.246.84.56])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeCOk-0000000H2Ya-0ijx
	for linux-arm-kernel@lists.infradead.org;
	Thu, 17 Dec 2026 14:24:04 +0000
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-02.galae.net (Postfix) with ESMTPS id 9CCAD1A1AFA;
	Thu, 17 Dec 2026 14:23:56 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 67FAF604ED;
	Thu, 17 Dec 2026 14:23:56 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 3E156103C110D;
	Thu, 17 Dec 2026 15:23:48 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1797517434; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=KyGeoSJwH0ZqjuQnd/DRGx3UHg6T2TVH6/rvla5x1AE=;
	b=WgeQwCJrwxq5YupitkGBWopjSY6TLZI46V12m4ymGGLpED52dds3V1xMTmCqZhMMuzORYV
	uUpmXqVtf04ArjPZ1/2TTDDfR+2yqjqgIsMCePIiWSfspwq6cbs65NO7eJIBsdQDxYnYIR
	O63XggBxzi0CR/q5eVN/lMWSXUdEnadPBqMKDguCg6YG+zWCcB1Dv+UAJcHgtHXYhI02pK
	/ZkM2iOksm7+NFduFE1f5fGgH/du8PPXBYiemQUcFz02iVivSer9LXbqstsxS4VoxdSkUM
	orUT+I0Z9KMzje4vPZaM1h9CKMbtJeemXRr9WyBY/qXbKglGTzOzNZ5dC5SwSA==
From: Luca Ceresoli <luca.ceresoli@bootlin.com>
Date: Thu, 17 Dec 2026 15:21:39 +0100
Subject: [PATCH 20/23] drm/bridge: tc358775: stop using
 devm_drm_of_get_bridge(), handle bridge refcounting
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261217-drm-panel_bridge-remove-devm_drm_of_get_bridge-1-v1-20-ef065e26b301@bootlin.com>
References: <20261217-drm-panel_bridge-remove-devm_drm_of_get_bridge-1-v1-0-ef065e26b301@bootlin.com>
In-Reply-To: <20261217-drm-panel_bridge-remove-devm_drm_of_get_bridge-1-v1-0-ef065e26b301@bootlin.com>
To: Andrzej Hajda <andrzej.hajda@intel.com>, 
 Neil Armstrong <neil.armstrong@linaro.org>, Robert Foss <rfoss@kernel.org>, 
 Laurent Pinchart <Laurent.pinchart@ideasonboard.com>, 
 Jonas Karlman <jonas@kwiboo.se>, Jernej Skrabec <jernej.skrabec@gmail.com>, 
 Luca Ceresoli <luca.ceresoli@bootlin.com>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 =?utf-8?q?N=C3=ADcolas_F=2E_R=2E_A=2E_Prado?= <nfraprado@collabora.com>, 
 Jagan Teki <jagan@amarulasolutions.com>, Liu Ying <victor.liu@nxp.com>, 
 Frank Li <Frank.Li@nxp.com>, Sascha Hauer <s.hauer@pengutronix.de>, 
 Pengutronix Kernel Team <kernel@pengutronix.de>, 
 Fabio Estevam <festevam@gmail.com>, 
 Manikandan Muralidharan <manikandan.m@microchip.com>, 
 Dharma Balasubiramani <dharma.b@microchip.com>, 
 Hari Prasath Gujulan Elango <hari.prasathge@microchip.com>, 
 Dmitry Baryshkov <lumag@kernel.org>, 
 Douglas Anderson <dianders@chromium.org>
Cc: Hui Pu <Hui.Pu@gehealthcare.com>, Ian Ray <ian.ray@gehealthcare.com>, 
 Thomas Petazzoni <thomas.petazzoni@bootlin.com>, 
 dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org, 
 imx@lists.linux.dev, linux-arm-kernel@lists.infradead.org
X-Mailer: b4 0.16.0
X-Last-TLS-Session-Version: TLSv1.3
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261217_062400_025754_2868C51B 
X-CRM114-Status: GOOD (  12.55  )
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
X-Spam-Status: No, score=-20.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

devm_drm_of_get_bridge() is deprecated and does not get a reference to the
returned bridge. Switch to of_drm_get_bridge_by_endpoint() and ensure the
returned bridge is put by using bridge.next_bridge.

This allows to remove the @panel_bridge field, whose name is obsolete
because the panel bridge abstraction is now gone.

Signed-off-by: Luca Ceresoli <luca.ceresoli@bootlin.com>
---
 drivers/gpu/drm/bridge/tc358775.c | 13 ++++++-------
 1 file changed, 6 insertions(+), 7 deletions(-)

diff --git a/drivers/gpu/drm/bridge/tc358775.c b/drivers/gpu/drm/bridge/tc358775.c
index 203dc738ecef..dd6cec604af0 100644
--- a/drivers/gpu/drm/bridge/tc358775.c
+++ b/drivers/gpu/drm/bridge/tc358775.c
@@ -265,7 +265,6 @@ struct tc_data {
 	struct device		*dev;
 
 	struct drm_bridge	bridge;
-	struct drm_bridge	*panel_bridge;
 
 	struct device_node *host_node;
 	struct mipi_dsi_device *dsi;
@@ -587,8 +586,8 @@ static int tc_bridge_attach(struct drm_bridge *bridge,
 {
 	struct tc_data *tc = bridge_to_tc(bridge);
 
-	/* Attach the panel-bridge to the dsi bridge */
-	return drm_bridge_attach(encoder, tc->panel_bridge,
+	/* Attach the next bridge to the dsi bridge */
+	return drm_bridge_attach(encoder, bridge->next_bridge,
 				 &tc->bridge, flags);
 }
 
@@ -668,10 +667,10 @@ static int tc_probe(struct i2c_client *client)
 	tc->i2c = client;
 	tc->type = (enum tc3587x5_type)(unsigned long)of_device_get_match_data(dev);
 
-	tc->panel_bridge = devm_drm_of_get_bridge(dev, dev->of_node,
-						  TC358775_LVDS_OUT0, 0);
-	if (IS_ERR(tc->panel_bridge))
-		return PTR_ERR(tc->panel_bridge);
+	tc->bridge.next_bridge = of_drm_get_bridge_by_endpoint(dev->of_node,
+							       TC358775_LVDS_OUT0, 0);
+	if (IS_ERR(tc->bridge.next_bridge))
+		return PTR_ERR(tc->bridge.next_bridge);
 
 	ret = tc358775_parse_dt(dev->of_node, tc);
 	if (ret)

-- 
2.56.1


