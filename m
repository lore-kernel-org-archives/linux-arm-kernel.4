Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 255E4606A331
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 17 Dec 2026 14:24:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=ycm3noYT;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=Zz+Y/HHH
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=5wk3brpZYgZ4Trshrpo4W+wNi/o/MBel81xJGKde1Tw=; b=ycm3noYTzofGEu
	UVwVR8TjRgAiApJIgV4aeWVwOta+bmEGyaFlRwiwN2fqR+PNvC8HgUx5hTayhyQS5/70llmLB8O51
	N34vuFL5yqgRZn0Sevqi5Cpx6nhtX/mgSmS5xatHbPxUbw37G0dBuaiWk3Dd/yMx/mT3uHG4fqEjQ
	aQEQ5v23cxGkQcobJB+pidUoc4i4lx4DD28KmaNAZbyIV9bLZmKJP5Xna+eMpwRLzbtBUBdzbQSJr
	Ha30tq+kN/3vkYhooHyRz/17Y2Kpt8rz4Xoon5Zj4G06iW8nqLjBYgTTU6XYcL/u+ycwpV67TGxfK
	SYprH+rULmax1pqEPcjQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeCPD-0000000H2sP-3Vpm;
	Thu, 17 Dec 2026 14:24:27 +0000
Received: from smtpout-03.galae.net ([185.246.85.4])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeCOq-0000000H2ej-0iDM
	for linux-arm-kernel@lists.infradead.org;
	Thu, 17 Dec 2026 14:24:15 +0000
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-03.galae.net (Postfix) with ESMTPS id 85C794E419FE;
	Thu, 17 Dec 2026 14:24:02 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 536A1604ED;
	Thu, 17 Dec 2026 14:24:02 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id A94A5103C1C62;
	Thu, 17 Dec 2026 15:23:54 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1797517439; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=5wk3brpZYgZ4Trshrpo4W+wNi/o/MBel81xJGKde1Tw=;
	b=Zz+Y/HHHKqIxHU81jlbZx8whMAh13ZDorF34OWN6ffp8ZQyj1wRY1raNzKiF7Jp8AoJNnJ
	J2OTYcLOxF5SwJCjDZ/RUr+Qny1PX5K4ZF9Hm5P2pXXpGOSBzARrreRXeMaqfwWEP6iMib
	4z1CXPgEcOnYACNv7hZ6GEUBjYYA2P2B3WRQPoQaYhuSkS+JapQk8RDSnoX4FfZkqr2Tv8
	d7M4iQjI7BkM8N8OrC3Z20Fs+8avNTnUV/u/Ygq/hnmlMRanVXqNd0nqjh7L00BGZsMQHL
	G+F5R1kP11e6YrBRIXMKAH9I5yJ5lAnWlSvxmKCqNdtsUxCq+CvKL/Vn1AZy1w==
From: Luca Ceresoli <luca.ceresoli@bootlin.com>
Date: Thu, 17 Dec 2026 15:21:40 +0100
Subject: [PATCH 21/23] drm/bridge: ti-dlpc3433: stop using
 devm_drm_of_get_bridge(), handle bridge refcounting
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261217-drm-panel_bridge-remove-devm_drm_of_get_bridge-1-v1-21-ef065e26b301@bootlin.com>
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
X-CRM114-CacheID: sfid-20261217_062404_370341_F671E8ED 
X-CRM114-Status: GOOD (  11.10  )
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
 drivers/gpu/drm/bridge/ti-dlpc3433.c | 11 ++++-------
 1 file changed, 4 insertions(+), 7 deletions(-)

diff --git a/drivers/gpu/drm/bridge/ti-dlpc3433.c b/drivers/gpu/drm/bridge/ti-dlpc3433.c
index a0d376b0d646..57fd9b2fc633 100644
--- a/drivers/gpu/drm/bridge/ti-dlpc3433.c
+++ b/drivers/gpu/drm/bridge/ti-dlpc3433.c
@@ -55,7 +55,6 @@ enum input_source {
 struct dlpc {
 	struct device		*dev;
 	struct drm_bridge	bridge;
-	struct drm_bridge	*next_bridge;
 	struct device_node	*host_node;
 	struct mipi_dsi_device	*dsi;
 	struct drm_display_mode	mode;
@@ -244,9 +243,7 @@ static void dlpc_mode_set(struct drm_bridge *bridge,
 static int dlpc_attach(struct drm_bridge *bridge, struct drm_encoder *encoder,
 		       enum drm_bridge_attach_flags flags)
 {
-	struct dlpc *dlpc = bridge_to_dlpc(bridge);
-
-	return drm_bridge_attach(encoder, dlpc->next_bridge, bridge, flags);
+	return drm_bridge_attach(encoder, bridge->next_bridge, bridge, flags);
 }
 
 static const struct drm_bridge_funcs dlpc_bridge_funcs = {
@@ -281,9 +278,9 @@ static int dlpc3433_parse_dt(struct dlpc *dlpc)
 		return dev_err_probe(dev, PTR_ERR(dlpc->vcc_flsh),
 				     "failed to get VCC_FLSH supply\n");
 
-	dlpc->next_bridge = devm_drm_of_get_bridge(dev, dev->of_node, 1, 0);
-	if (IS_ERR(dlpc->next_bridge))
-		return PTR_ERR(dlpc->next_bridge);
+	dlpc->bridge.next_bridge = of_drm_get_bridge_by_endpoint(dev->of_node, 1, 0);
+	if (IS_ERR(dlpc->bridge.next_bridge))
+		return PTR_ERR(dlpc->bridge.next_bridge);
 
 	endpoint = of_graph_get_endpoint_by_regs(dev->of_node, 0, 0);
 	dlpc->dsi_lanes = of_property_count_u32_elems(endpoint, "data-lanes");

-- 
2.56.1


