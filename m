Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B40DD606A329
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 17 Dec 2026 14:22:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=xuEg3rKN;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=QflPnEuU
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=UIKfFxYPi3KaAowVV5r5NVTQmSbXEfCCBX1SObNjw9Y=; b=xuEg3rKN0DaL7E
	bT2RmQtrdBk8erMf+Li2suTI6Q+Ml05qOg4bjPOCtZo4+rReuHURogDmgtqDLauWa36a16HMqhc01
	HvO7HG9yfLf+GN84AcYQYhDLSaBDJxC+b9PPBXon5D/mw22kbX/pPO4H9zqaLXyAImFz7zUxhRMu8
	UiDwuaodW5ctJZ15xtMQm0p6H+AOL+JKvrkDz4iYkaOl4xrt028YkY5pNEOoXeJ7S0j4VfDIV4sBt
	nuE7Wp3E4MNSJxx9r6WjDruqZYDlsAixsF2TnA5mHy3BRHOu0j5Pdehj1PqU3GGO+Th6nZNVeR3QL
	ZCFu3kqgtyULdEFpxOJg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeCNc-0000000H1aU-0bXu;
	Thu, 17 Dec 2026 14:22:48 +0000
Received: from smtpout-02.galae.net ([185.246.84.56])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeCNW-0000000H1V4-2rxD
	for linux-arm-kernel@lists.infradead.org;
	Thu, 17 Dec 2026 14:22:45 +0000
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-02.galae.net (Postfix) with ESMTPS id 1988B1A1AFA;
	Thu, 17 Dec 2026 14:22:41 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id DE4C6604ED;
	Thu, 17 Dec 2026 14:22:40 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 3A127103C1EEC;
	Thu, 17 Dec 2026 15:22:33 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1797517358; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=UIKfFxYPi3KaAowVV5r5NVTQmSbXEfCCBX1SObNjw9Y=;
	b=QflPnEuUm51ZdLsGV29L+Ajl8gz8P3UitHmPHIaDTjQAR2lwd2hDz4N/B3o8TCx95fhkmH
	Sipv4ETR6ZHc63ijDjDf+FHxL5i5rsUTwYC06DCv3Rp10Cxw9T0TgzE1sfwb69fQy/1x6c
	+a2vzCHgbWi9kzuhPTzkKV37YCIyBTiycroGsPB4aVpsgeS7ePYOWbi1X7iAIlWCYKQj3U
	3CTgyXwhcda6gsmA+i6qwIr08QzTU/1f2e4Fzrae63NJHH8+BQGV5w45w9GcsWhpWo5yUE
	MUKyomWjInDBhLaSYMEd3QeEYlQJdB73dOOhWbBtfXbFLLMuqM3moJ9bjTevWA==
From: Luca Ceresoli <luca.ceresoli@bootlin.com>
Date: Thu, 17 Dec 2026 15:21:28 +0100
Subject: [PATCH 09/23] drm/bridge: ite-it6263: stop using
 devm_drm_of_get_bridge(), handle bridge refcounting
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261217-drm-panel_bridge-remove-devm_drm_of_get_bridge-1-v1-9-ef065e26b301@bootlin.com>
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
X-CRM114-CacheID: sfid-20261217_062242_867983_98039267 
X-CRM114-Status: GOOD (  12.39  )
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

Signed-off-by: Luca Ceresoli <luca.ceresoli@bootlin.com>
---
 drivers/gpu/drm/bridge/ite-it6263.c | 12 +++++++-----
 1 file changed, 7 insertions(+), 5 deletions(-)

diff --git a/drivers/gpu/drm/bridge/ite-it6263.c b/drivers/gpu/drm/bridge/ite-it6263.c
index e8e0197171e1..ac6004ba3714 100644
--- a/drivers/gpu/drm/bridge/ite-it6263.c
+++ b/drivers/gpu/drm/bridge/ite-it6263.c
@@ -198,7 +198,6 @@ struct it6263 {
 	struct regmap *hdmi_regmap;
 	struct regmap *lvds_regmap;
 	struct drm_bridge bridge;
-	struct drm_bridge *next_bridge;
 	struct gpio_desc *reset_gpio;
 	int lvds_data_mapping;
 	bool lvds_dual_link;
@@ -353,6 +352,7 @@ static int it6263_parse_dt(struct it6263 *it)
 {
 	struct device *dev = it->dev;
 	struct device_node *port0, *port1;
+	struct drm_bridge *next_bridge;
 	int ret = 0;
 
 	it->lvds_data_mapping = drm_of_lvds_get_data_mapping(dev->of_node);
@@ -362,11 +362,13 @@ static int it6263_parse_dt(struct it6263 *it)
 		return it->lvds_data_mapping;
 	}
 
-	it->next_bridge = devm_drm_of_get_bridge(dev, dev->of_node, 2, 0);
-	if (IS_ERR(it->next_bridge))
-		return dev_err_probe(dev, PTR_ERR(it->next_bridge),
+	next_bridge = of_drm_get_bridge_by_endpoint(dev->of_node, 2, 0);
+	if (IS_ERR(next_bridge))
+		return dev_err_probe(dev, PTR_ERR(next_bridge),
 				     "failed to get next bridge\n");
 
+	it->bridge.next_bridge = next_bridge;
+
 	port0 = of_graph_get_port_by_id(dev->of_node, 0);
 	port1 = of_graph_get_port_by_id(dev->of_node, 1);
 	if (port0 && port1) {
@@ -676,7 +678,7 @@ static int it6263_bridge_attach(struct drm_bridge *bridge,
 	struct drm_connector *connector;
 	int ret;
 
-	ret = drm_bridge_attach(encoder, it->next_bridge, bridge,
+	ret = drm_bridge_attach(encoder, bridge->next_bridge, bridge,
 				flags | DRM_BRIDGE_ATTACH_NO_CONNECTOR);
 	if (ret < 0)
 		return ret;

-- 
2.56.1


