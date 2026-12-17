Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D815A606A32D
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 17 Dec 2026 14:22:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=FdjDQfrF;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=xaR3OAIY
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=TkPuHdXMBQA71+sVtfqT8syH1d24rxrTLOL7aARxZ+Q=; b=FdjDQfrFPePkwD
	VJMEYKPrWhNFQDrf229k4Tr01czpcpNc6ONyXQfV0HA/7D6mDQo+hbpy2vHxF+H1+d6IxE8dHk0KC
	DHZuDesaVaAhVYc0qkhThNcn97Mj7iT59ExgaixA73DcEuZsMRlf1ViZcv0hd4CEggFhPs0KUP7sm
	ulpAW9dj66Gbg5XOfDK4x23fJt24AGoNETzd6Kb+oPYPTei0oNV4nWN4SidZmgnRBIUzphHYbIZBv
	oALuBhdbz3mNxRb9sUJA2ggMQc4LKKUkqS2gTYPTJTlG0w+1NsDo+f103j3R7YZXGRqqIXckpwOGQ
	foXLUZoAAreUdeVrhyKw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeCNN-0000000H1Ob-23F8;
	Thu, 17 Dec 2026 14:22:33 +0000
Received: from smtpout-02.galae.net ([185.246.84.56])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeCNI-0000000H1K7-009R
	for linux-arm-kernel@lists.infradead.org;
	Thu, 17 Dec 2026 14:22:32 +0000
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-02.galae.net (Postfix) with ESMTPS id 6B1421A1AFA;
	Thu, 17 Dec 2026 14:22:26 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 37FD6604ED;
	Thu, 17 Dec 2026 14:22:26 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 3D64F103C1249;
	Thu, 17 Dec 2026 15:22:20 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1797517344; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=TkPuHdXMBQA71+sVtfqT8syH1d24rxrTLOL7aARxZ+Q=;
	b=xaR3OAIYfve48EFhJ6rUwKG0+iUQnGY8oEl1PJx+b1VrtaDXkR6/iN8zekcWuu1zHgeZWc
	Rvy/eMKDlBH2eaqIjzCnUm4+sH2D98kc6li4qVxUIh5xK9/l6FmGAmIHUODfzaUSCxnA6T
	buy30pyejorrX/NHiisIr6n9vdCOAjNzO+8tAbBEPBBa/9kM1vSL0jtop8seE3Dseixd1k
	Ui7iP753yiVAaWqfkG8zavlRqh0cpWxcKJH1G3dzN9hHN0Jge/R2/dNnMlOodu/r7HRX7e
	64/Q5oThFVpbG0OY9IBVyKSUy7rONLQhknSyq4PfGBfLXU9YgwQl77ztCdQ17w==
From: Luca Ceresoli <luca.ceresoli@bootlin.com>
Date: Thu, 17 Dec 2026 15:21:25 +0100
Subject: [PATCH 06/23] drm/bridge: imx8*-ldb: stop using
 devm_drm_of_get_bridge(), handle bridge refcounting
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261217-drm-panel_bridge-remove-devm_drm_of_get_bridge-1-v1-6-ef065e26b301@bootlin.com>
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
X-CRM114-CacheID: sfid-20261217_062228_232298_D9A3C24D 
X-CRM114-Status: GOOD (  13.15  )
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
 drivers/gpu/drm/bridge/imx/imx-ldb-helper.c | 13 ++++++++-----
 drivers/gpu/drm/bridge/imx/imx-ldb-helper.h |  1 -
 2 files changed, 8 insertions(+), 6 deletions(-)

diff --git a/drivers/gpu/drm/bridge/imx/imx-ldb-helper.c b/drivers/gpu/drm/bridge/imx/imx-ldb-helper.c
index 6149ba141a38..2002179382fb 100644
--- a/drivers/gpu/drm/bridge/imx/imx-ldb-helper.c
+++ b/drivers/gpu/drm/bridge/imx/imx-ldb-helper.c
@@ -116,7 +116,7 @@ int ldb_bridge_attach_helper(struct drm_bridge *bridge, struct drm_encoder *enco
 		return -EINVAL;
 	}
 
-	return drm_bridge_attach(encoder, ldb_ch->next_bridge, bridge,
+	return drm_bridge_attach(encoder, bridge->next_bridge, bridge,
 				 DRM_BRIDGE_ATTACH_NO_CONNECTOR);
 }
 EXPORT_SYMBOL_GPL(ldb_bridge_attach_helper);
@@ -169,21 +169,24 @@ int ldb_find_next_bridge_helper(struct ldb *ldb)
 	int ret, i;
 
 	for (i = 0; i < MAX_LDB_CHAN_NUM; i++) {
+		struct drm_bridge *next_bridge;
+
 		ldb_ch = ldb->channel[i];
 
 		if (!ldb_ch->is_available)
 			continue;
 
-		ldb_ch->next_bridge = devm_drm_of_get_bridge(dev, ldb_ch->np,
-							     1, 0);
-		if (IS_ERR(ldb_ch->next_bridge)) {
-			ret = PTR_ERR(ldb_ch->next_bridge);
+		next_bridge = of_drm_get_bridge_by_endpoint(ldb_ch->np, 1, 0);
+		if (IS_ERR(next_bridge)) {
+			ret = PTR_ERR(next_bridge);
 			if (ret != -EPROBE_DEFER)
 				DRM_DEV_ERROR(dev,
 					      "failed to get next bridge: %d\n",
 					      ret);
 			return ret;
 		}
+
+		ldb_ch->bridge.next_bridge = next_bridge;
 	}
 
 	return 0;
diff --git a/drivers/gpu/drm/bridge/imx/imx-ldb-helper.h b/drivers/gpu/drm/bridge/imx/imx-ldb-helper.h
index de187e326999..a93bff6558ea 100644
--- a/drivers/gpu/drm/bridge/imx/imx-ldb-helper.h
+++ b/drivers/gpu/drm/bridge/imx/imx-ldb-helper.h
@@ -45,7 +45,6 @@ struct ldb;
 struct ldb_channel {
 	struct ldb *ldb;
 	struct drm_bridge bridge;
-	struct drm_bridge *next_bridge;
 	struct device_node *np;
 	u32 chno;
 	bool is_available;

-- 
2.56.1


