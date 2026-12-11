Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 934E6606A339
	for <linux-arm-kernel@archiver.kernel.org>; Fri, 11 Dec 2026 14:35:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=wRNTCs0s;
	dkim=pass (1024-bit key) header.d=amarulasolutions.com header.i=@amarulasolutions.com header.a=rsa-sha256 header.s=google header.b=pA7C+IcL
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=yuTpockUI/iHTdyYQPyv8PCpeDlBjFrRbQyb0eM4hu0=; b=wRNTCs0sjVHS/l
	ImUaLYU9a8vZeQ47QcZrHOuFud6liwlp9dsmJ/Hy423z6OKejv4KmrQ770YdHQ77zxYTDxxcqiptw
	qqk/snIV/75mlZGI+HKSUVnErXIUjOb09tw3jFE/1VZzyzQnqCdkeAxIBr+QUCGGrNyo8H2mWNmIm
	+pDtC7nopzUiWdjD4VYJ42A04/ZgigvJsHu/nEoI78MGLN2ZbB7NbQ8l11JvkY0ZrTGJ5zWpPyWVb
	PT8G6UWSjlx/D2/b4/IsIzbRdT0UjKaH2peghb1EqaeoodxppQs5v+uL7ueJZEWwvxZQiDGmxHRHx
	myGxkyWnFB+nyRgtNm0w==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xc1iu-00000000z7z-3l16;
	Fri, 11 Dec 2026 14:35:48 +0000
Received: from mail-wm1-x329.google.com ([2a00:1450:4864:20::329])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xc1io-00000000z3i-49fu
	for linux-arm-kernel@lists.infradead.org;
	Fri, 11 Dec 2026 14:35:44 +0000
Received: by mail-wm1-x329.google.com with SMTP id 5b1f17b1804b1-4bb64ef5a14so9985565e9.1
        for <linux-arm-kernel@lists.infradead.org>; Fri, 11 Dec 2026 06:35:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=amarulasolutions.com; s=google; t=1796999741; x=1797604541; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=yuTpockUI/iHTdyYQPyv8PCpeDlBjFrRbQyb0eM4hu0=;
        b=pA7C+IcLkZgZLrpQQClx2RQaZ3TkeHK8fJmx0g0I1gDqRW3VC+/7fYIQbQsBZXKVnV
         Z6RZQryRYfLO8AVIXl4Uu14Ce1VEVQf1Ksp0JbF+ThG7bdWuJ8fB8fZY97tmC32uB9cB
         mlhrWM38uWxCJiN3RCY49rnFVUiWP0qWBL2VM=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796999741; x=1797604541;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=yuTpockUI/iHTdyYQPyv8PCpeDlBjFrRbQyb0eM4hu0=;
        b=lPzWytaFx3F8KEFaKNkrn7hUaNJKXBWMvgG2qX2uWTJ2iZ2s9HxCwNwhctuFyiCCs1
         bM8lUlMCtYxrDm/gagIuJ7VEmG6P4r+mhp8Q9xJoQAQrqZ6h5c/khQ6W8PIHdkRl5IMn
         4JVJ+pP3LSO5j0Z8fbdmnB9plczlB4MnbdqOm2XQFFMZk3+MnDTfWZ+ODc2Qw/QLMghV
         agL/XSnCEvPhUjXuobXs58Qna3MW9C1srK1QylpmoCbiTMsIhABjxSZVuE2mG+H2faNO
         6RdAQ2XRilGkoHyFPqlx0e95o0jt82Hv1RC/xz8+rl0bS6Jbw5WBWRRARra6Yg6d3vT6
         dD3g==
X-Forwarded-Encrypted: i=1; AL+hErEJrRUSsLKHzfolwCaILjCcTgO6Rv6M0rPapSEbfNRt1o23qP1UjFz2yZOfJfj37Gpre2h9bBQnSYrgHc+nQHba@lists.infradead.org
X-Gm-Message-State: APuU4Z+PGfWoTz/UwW1B0ZyeLXFIzAJlDaUt+/AoCCBy+O+7BrshkIWN
	cHYL1eTPDN1iMpoQvrFlLfPSvdNmfD190BZPNPOWSqi4AfZNXDqGUwv/ORJJ9BG7we0=
X-Gm-Gg: AZFdTZcAPublwdoy94AGZhNY7esSYdUX1YLuCF8Ec5JX10X3ML9E8+pISmjYoYCkb35
	Bv4WAgblZl4kNjWGsPhBPHMtdqsSZVkmO/19Lv/FJp8KpR/zUuVs+jwKgTLS2VDJlDN5RrhlIsl
	Ew9iai2AI8JRUxOmyzBJOuF0J+vOLFRQlMOMSO3HFIPrZGMUaKJGD9jbBrv126w00JNVb1kbJFz
	25V2ctgoa4RvBb76opM0daejdtcuvpmQ/wtZAMPNraqhUNnFmZp1ivCIFBQ6w//C86uhsqNOZFX
	XXauMPhdrm+wR4OUCZLtX3UGt4w1hfdroXasC6/CCpqA7TbEr405G7juMgkqKkIstu716t7BES3
	IST3wmvJ1yE2hIh6lGzkQEyOB7MK3pP83uRymtz5u3ZeGYMt1vmH1SFjn4DuJIdIjzC+Tq4GpYC
	Ik/AGkM0/0s9zjoeMFGlMlDL4dPW405LkbvnJQ9ULpPskAUmLbXN3se1QqgRu6MCT0oe1w2cMib
	tJgUH08VIRrA3/4Ek/TqTOxjRSU17N/XQWL3y/uD2f5m5gzIYvznQC7ahWBc3yHPPAm9kVq+tqK
	+h1szdk8M1KY3NiyWXTzWrUDIYjrXGUeZi78qhqGl6UvrR82hmnAfuVfC8J4eeyg6zIi5U4Ix9T
	P2Nx9Kk0AA1M+D0VQkZwEqsiYl06syNqXmcD40eq86uWz7bKPHZEZraqavkdE2NULz8x5Xd17fL
	GY9I3Tdu1kmmAs7gO1FAcffTnHu521
X-Received: by 2002:a05:600c:8715:b0:4bb:6a5a:7839 with SMTP id 5b1f17b1804b1-4bc27b5273amr60302885e9.34.1796999741164;
        Fri, 11 Dec 2026 06:35:41 -0800 (PST)
Received: from dario-ThinkPad-P14s-Gen-5.homenet.telecomitalia.it (host-82-88-50-146.business.telecomitalia.it. [82.88.50.146])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e341e7ab52sm6229904f8f.28.2026.12.11.06.35.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 06:35:40 -0800 (PST)
From: Dario Binacchi <dario.binacchi@amarulasolutions.com>
To: Maxime Ripard <mripard@kernel.org>
Cc: linux-amarula@amarulasolutions.com,
	michael@amarulasolutions.com,
	=?UTF-8?q?M=C3=A0xim=20Pedraza=20Padilla?= <maximpedraza@gmail.com>,
	simon.holesch@bshg.com,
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
Subject: [RFC PATCH v3 2/6] drm/mxsfb: Use the bridge connector
Date: Fri, 11 Dec 2026 15:35:07 +0100
Message-ID: <20261211143522.1625424-3-dario.binacchi@amarulasolutions.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261211143522.1625424-1-dario.binacchi@amarulasolutions.com>
References: <20261211143522.1625424-1-dario.binacchi@amarulasolutions.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261211_063543_050032_9DDA2002 
X-CRM114-Status: GOOD (  17.49  )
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
X-Spam-Status: No, score=-19.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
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


