Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7958E606A31F
	for <linux-arm-kernel@archiver.kernel.org>; Tue, 29 Dec 2026 16:18:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=ojMJ+4I5;
	dkim=pass (1024-bit key) header.d=amarulasolutions.com header.i=@amarulasolutions.com header.a=rsa-sha256 header.s=google header.b=bZsEl0Qk
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=0/1mCv4Cw1pzUwqmpHyjtJw195I3gHjyz1BimZGjrBM=; b=ojMJ+4I51YiLVa
	8DIjH+4u6jQf3jbLezLWFaNiKpWdmxsP/inXFAVxcYwUt1qYJoCgsKovMUq5qHfYU0JyT2tIvOCOF
	ut9xHlu8GIG5ol5vt7uVEjGzh4x0s+YPj5Omti8hBYG4WW3c/b2NtwuVWSSw6c4VHa5GBLYQDiv5W
	osHRt0D5nWCqbcfbUdFWPN5nR6sSElgapNp9bTEzlA+N+YN/x0JJLN3YID32z1Z0qS4mhXbkoE5Kf
	OYOnyxeEbh+BOIB+LT2Odm+OIEyYPXjdndm9b1TU/K8ZVv2ou/++rF5NeguA9ufVIVUBERmyaEoGY
	cRrS+9XL5jn4hNhU2fcA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiZu5-00000004F5B-1nBb;
	Tue, 29 Dec 2026 16:18:25 +0000
Received: from mail-wr1-x42f.google.com ([2a00:1450:4864:20::42f])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiZty-00000004F2I-13Rd
	for linux-arm-kernel@lists.infradead.org;
	Tue, 29 Dec 2026 16:18:19 +0000
Received: by mail-wr1-x42f.google.com with SMTP id ffacd0b85a97d-4ef523ef9aeso5832835f8f.1
        for <linux-arm-kernel@lists.infradead.org>; Tue, 29 Dec 2026 08:18:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=amarulasolutions.com; s=google; t=1798561096; x=1799165896; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=0/1mCv4Cw1pzUwqmpHyjtJw195I3gHjyz1BimZGjrBM=;
        b=bZsEl0QknCrsx2KHCBVciK08ztTHOjj85dcNH5ZQbBBxN/SFO8z3aTlLIXLpPlwQ5u
         z1FnxrgBHI9ffzGbwpULyxlIs4BeTD26fP27UL+6F2jcQnI2FjfjN7yJkCwTeNF0Rrx0
         vJzIvAeTBi0AxhgabqvenvOyEmhF3XwXiF30A=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798561096; x=1799165896;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=0/1mCv4Cw1pzUwqmpHyjtJw195I3gHjyz1BimZGjrBM=;
        b=ed+odLX6Gdmy2yITj2HcwOMLwlodugidiv8xUECVN885pJz592yOfrN/15bN3CsaLk
         blsQKRFcgsZzKUXe6fey1F69bb8QJnUbAs4bOh7i39+mtMTDX3AlinmJABIw/HwArKJ4
         WWjaIWIdtL0ip1D1CDri/5N4ZM+qCwnL2GAGZ5fdmu9cCdQlLdVxbXhKKtS1wnIC71OI
         5Q0QdQIg6QOYbtgFqTuu0KkGqWFpeaDyTulChW8kDaF4UznEieErgZp3zuzLMXwQjtP8
         xeHRWYlVFUvNO77+BGdGpImKnaT77JRn+okBgeVqaWOZ9Azkqxr5THyjQZbMsf8rhwut
         a0pQ==
X-Forwarded-Encrypted: i=1; AL+hErEK3kWvEODKpqAOZm9mFZF+cY1X84oyGaaRnZiR9IMoSfpo0maZr6crbnFrL1OC4P3rNbicSlNLRMkar4u0gNcc@lists.infradead.org
X-Gm-Message-State: AB4q+uG/zhZ+23M7K4Gz7eG9vx1iZUwz0+2oO5+N3AG56eGMJCFFYbfP
	R4rBeDvgY5WNOKZPJ8Sp1LKW4TRBaO9rqsrGqHtsejdMIxKRbanP2X3J76r0DW/Ksag=
X-Gm-Gg: AZFdTZdLSRp1BQmvnETZ5W1ggpYGOFqKJFwb2ovHjFz4YYRdfwhDiPiNtjYXfPUhxPn
	fEz11TWlRVjXXfBus5QQT9yg/apfJN+jjHuhdAppt2k+ktjYXGhg76gafFyXsF5S0KaN5jocrfR
	VDz0O/3TDCCZQp4EesAMITYWqqQthV/VfwfyjERppL9fWF6DtkuNaQWGoBARJ9utwhD1+a7pf6Z
	Mirkx8XAiY8SIm1JGCUxVkBnCjHNgKjaDoXO7Y8UOMzQiANegUlHGEEwhcVsaJy3IeYaBQB99BI
	qcxxGdEIixwWU5SWN4O2rhM14nb1fSukegfCu78WK0RayYphnD8wIXMekhgq4xyXyrl0iARtzRt
	YgkA8noMAbVMOTQ9SNHmnhUjBl76xolx8AHdI6MO9PCw1ErzFetGrltsEkffRluR9AzPtTe9ly7
	ce7gKJLC085TiYwaZ+vPhEjWw/aLZ9J3YBjykeFXnjy1IaueCQbUB5rgZTOaATfR0B/n6tyNOZZ
	zoF4wKbdrX9WlpVCX460Qu1o2D2PsB2nNbQ0htwjoJJlSP7s5NNLQOcUzt+QWcllLQ5vFmceeqy
	4DNkAVPp5CDUhT2LxU4klMEddfA/ESUx8CraOWTq1/yYWgcV5/1nZDFMd6/QO3PMv4fxv6MsQ4T
	N3U5HKyHpwXCpmsyIQVN5js9lgZ9Hdrf1SyzDBWfHZWyjVf8ZWW3IglIrkiyN+3aOy89VCnAm6G
	px6zaOeAPn/wRPw0pe6Jd8grqTLEcOreTXzxW3u1wYiwqkBw==
X-Received: by 2002:a05:600c:1d01:b0:4bc:39de:955 with SMTP id 5b1f17b1804b1-4bdcf8d6685mr391971865e9.23.1798561096410;
        Tue, 29 Dec 2026 08:18:16 -0800 (PST)
Received: from dario-ThinkPad-P14s-Gen-5.homenet.telecomitalia.it (host-79-20-99-72.retail.telecomitalia.it. [79.20.99.72])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdcc57fe06sm651180005e9.1.2026.12.29.08.18.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 08:18:16 -0800 (PST)
From: Dario Binacchi <dario.binacchi@amarulasolutions.com>
To: Maxime Ripard <mripard@kernel.org>
Cc: michael@amarulasolutions.com,
	linux-amarula@amarulasolutions.com,
	=?UTF-8?q?M=C3=A0xim=20Pedraza=20Padilla?= <maximpedraza@gmail.com>,
	simon.holesch@bshg.com,
	Dario Binacchi <dario.binacchi@amarulasolutions.com>,
	David Airlie <airlied@gmail.com>,
	Fabio Estevam <festevam@gmail.com>,
	Frank Li <Frank.Li@nxp.com>,
	Luca Ceresoli <luca.ceresoli@bootlin.com>,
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
Subject: [RFC PATCH v4 2/6] drm/mxsfb: Use the bridge connector
Date: Tue, 29 Dec 2026 17:17:58 +0100
Message-ID: <20261229161806.384921-3-dario.binacchi@amarulasolutions.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261229161806.384921-1-dario.binacchi@amarulasolutions.com>
References: <20261229161806.384921-1-dario.binacchi@amarulasolutions.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261229_081818_337194_9E02E4CF 
X-CRM114-Status: GOOD (  19.25  )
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
X-Spam-Status: No, score=-20.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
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
From reading the code, all the bridges connected to this driver in the
in-tree DTs handle DRM_BRIDGE_ATTACH_NO_CONNECTOR. Only samsung-dsim
with a panel was tested.

Changes in v4:
- Update the note on the bridges used with this driver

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


