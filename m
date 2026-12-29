Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0D549606A68C
	for <linux-arm-kernel@archiver.kernel.org>; Tue, 29 Dec 2026 16:34:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=mFT7DhVM;
	dkim=pass (1024-bit key) header.d=amarulasolutions.com header.i=@amarulasolutions.com header.a=rsa-sha256 header.s=google header.b=Sm1JzzeY
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=LaWcEPGbCgW0Q48LQgcPWiOHXyZydxvcI3tffeKnM58=; b=mFT7DhVMpvKGzF
	pQ/hcfDnJ4n2K/eo3tsklK47tJFM33SLklpeTnOKxn5MZWvVEM0sHgUQKveMVdh+XsMZVRkHCH2PQ
	W7omRH3nqjZn/LShZ7mXhl+kV8b5qzUQjeAMIbX1vioMAQ6Y7YsDgdO71HjMY14KDuM1pFgU3mIzE
	0iokG9+MWEM73ii70pMRztAK5YD4Ax6nrrSif0DOFEo1G8fydC53XPPBMroJ9ndf/sxFAWhN3HB5q
	ntUizTa3BqUkjmx9ujZoR8txSScJNZYd+FHOHy9Hw1cbWh7NkF//utGUW/SxehZCva6DVKxLxVIPK
	teYd9r6tcye6IboTycLQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xia9v-00000004Gt9-3oQF;
	Tue, 29 Dec 2026 16:34:47 +0000
Received: from mail-wm1-x334.google.com ([2a00:1450:4864:20::334])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xia9p-00000004GqN-22jl
	for linux-arm-kernel@lists.infradead.org;
	Tue, 29 Dec 2026 16:34:42 +0000
Received: by mail-wm1-x334.google.com with SMTP id 5b1f17b1804b1-4bf379eea15so12853495e9.2
        for <linux-arm-kernel@lists.infradead.org>; Tue, 29 Dec 2026 08:34:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=amarulasolutions.com; s=google; t=1798562080; x=1799166880; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=LaWcEPGbCgW0Q48LQgcPWiOHXyZydxvcI3tffeKnM58=;
        b=Sm1JzzeYy41kqX5ENGR0dQpcQ2SsopnDtI6Xcue0sWhDr8SsRG/zBIA6KqvFeElVZd
         DwBARvCs+cDtajsSP9tXCrzaxME+kLl+r/g+74/hZBGDUH/zvuaRx4sIMqsoqGNYmWnd
         FzvDpZU0EVjwy+/QrELdk1/Oj0oe4Sc6RYUK4=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798562080; x=1799166880;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=LaWcEPGbCgW0Q48LQgcPWiOHXyZydxvcI3tffeKnM58=;
        b=agfVcPwfipFH5qTPDCIJ400OEUCFSQDdagslY55yR9tIS9ek2RrCjnmZQz/xE63LrM
         D68JOagRv1o67yKLtrnswXwB4FKTVYs6yOZ2fiK00kdleQvWmZ7kZqleB5yvKjpYxVcw
         EqJaukATYag72Rllv2ZhuKNDx6uh7W2leXw0J5J/mXClCIPxNEDDOqrPKmtbWNJB/wnc
         ZyG6y6tY50cw3Rw2HzXoggXgYNJH3B+AYdfzpwXq7EB6NQ3VzflJIVp8IIGf3ctn+o5s
         OALGOag9b798BTYx8D7Rm/jaYU3y7jEy/v547HO53FELv7sfHTGiu9e1I25/2+fOS9uW
         Ksvg==
X-Forwarded-Encrypted: i=1; AL+hErFPlkNIJpZWy/1sjF0Zd41/0xAcqNJcYWQ7cVANX82mq8tPpP6IEP1TDeoT6qa3jIpUkP+JAs6RM4luKDLn1A5+@lists.infradead.org
X-Gm-Message-State: AB4q+uECBjwvjpnzoOcbeHAiA7WR6V1lTF5jZbI2x61GOCfxFlrt76a3
	guZOrXHTiQNyzkqino1iA2VvtJpyP458pilPzWzmrehfvVNyZCTGmvfs1vmBtFRmnVg=
X-Gm-Gg: AZFdTZe2pfIQS964GsdaVdtn+2AX9U+V3crdbXxPuf9M3NwpgNjK9dxdf4LwCJr/B1v
	IeJhglrdvQYtaGtIzQgbBK7PQvoHW08gC2x4MTIGXwshmEIdEw/nnxwOFSHISoJmCzzfCeejo1B
	K7E235hq4M44ZxhHQDrwqWw+z3rnlOHjazg9QqMDBN1NlMcr0VwGIqIDM/rpH0RDdPoSqrJlY6y
	pRD8kVmOCd/MvBmit3rr82+xP/XuHh3/2kksLuFOs10zhpm3GLpnhJpj6M/mC1x5qYUcfgpmhe8
	BG2TeMux0OG+cCw5SPv2UqFCkN+oie2AHcuDA9K0yfmWf4dUh9MQziZcDi44UtE+i16YDyMejG/
	O/+zZtGvY1rk+jvgEkovLx48OE50AVdzeq5BwOdpPgbIiMIOCRpjUKLYy6irSY/QIgb+hO81iR0
	e2yMi6wtx4im5IVLlTxoLpic0aYk9V5odIPBbpQqCNfymvCRidBfJ/jQ1bOxeUrcQyPgS3f2JRM
	10jZpiYjAADmSRuYIAwkQsRYEXPM6+WwCB6AoDYNCU7Mt8UWnJcTo3ktaDSFsPTAB2GPGDWEELV
	PoQXJVN1nP1d46Ttgz+sU724Muk3ht9W98kgHqNOG1n8oyQmp2ktsZ0SSkRegtC6QeXENVZRhtX
	ce3+d+DgCti28Ia5bdV7aiQtkaDsEIABN7Bv2Kbe3ii9Qnbln/2++r2103QfZsHjAkPY6J6FPxw
	85PNNanbbvC2ykUGjePIJLF1l+7kx++bvj0pLd3mmtymdoPeYUZ2yUwF12O23fpHkKWw==
X-Received: by 2002:a05:600c:1989:b0:4bd:b2e4:98a1 with SMTP id 5b1f17b1804b1-4bdcf8aae73mr361382515e9.14.1798562079923;
        Tue, 29 Dec 2026 08:34:39 -0800 (PST)
Received: from dario-ThinkPad-P14s-Gen-5.homenet.telecomitalia.it (host-79-20-99-72.retail.telecomitalia.it. [79.20.99.72])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdae4f6307sm851597905e9.13.2026.12.29.08.34.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 08:34:39 -0800 (PST)
From: Dario Binacchi <dario.binacchi@amarulasolutions.com>
To: Maxime Ripard <mripard@kernel.org>
Cc: linux-amarula@amarulasolutions.com,
	michael@amarulasolutions.com,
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
Subject: [RFC PATCH 2/6] drm/lcdif: Stop the controller in hw_reset
Date: Tue, 29 Dec 2026 17:34:09 +0100
Message-ID: <20261229163429.400131-3-dario.binacchi@amarulasolutions.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261229163429.400131-1-dario.binacchi@amarulasolutions.com>
References: <20261229163429.400131-1-dario.binacchi@amarulasolutions.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261229_083441_569180_EFC7AB97 
X-CRM114-Status: GOOD (  15.14  )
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

When the hardware state can't be read out, a controller left running
by the bootloader is reprogrammed while running on the first enable.
Stop it in the hw_reset hook.

Signed-off-by: Dario Binacchi <dario.binacchi@amarulasolutions.com>
---

 drivers/gpu/drm/mxsfb/lcdif_drv.c |  2 ++
 drivers/gpu/drm/mxsfb/lcdif_kms.c | 15 +++++++++++++++
 2 files changed, 17 insertions(+)

diff --git a/drivers/gpu/drm/mxsfb/lcdif_drv.c b/drivers/gpu/drm/mxsfb/lcdif_drv.c
index 8e263e6589e6..4849326eea61 100644
--- a/drivers/gpu/drm/mxsfb/lcdif_drv.c
+++ b/drivers/gpu/drm/mxsfb/lcdif_drv.c
@@ -26,6 +26,7 @@
 #include <drm/drm_gem_framebuffer_helper.h>
 #include <drm/drm_managed.h>
 #include <drm/drm_mode_config.h>
+#include <drm/drm_modeset_helper.h>
 #include <drm/drm_module.h>
 #include <drm/drm_of.h>
 #include <drm/drm_probe_helper.h>
@@ -38,6 +39,7 @@ static const struct drm_mode_config_funcs lcdif_mode_config_funcs = {
 	.fb_create		= drm_gem_fb_create,
 	.atomic_check		= drm_atomic_helper_check,
 	.atomic_commit		= drm_atomic_helper_commit,
+	.hw_reset		= drm_mode_config_helper_hw_reset,
 };
 
 static const struct drm_mode_config_helper_funcs lcdif_mode_config_helpers = {
diff --git a/drivers/gpu/drm/mxsfb/lcdif_kms.c b/drivers/gpu/drm/mxsfb/lcdif_kms.c
index c67f58a408d0..f9f72b9cbd8a 100644
--- a/drivers/gpu/drm/mxsfb/lcdif_kms.c
+++ b/drivers/gpu/drm/mxsfb/lcdif_kms.c
@@ -589,6 +589,20 @@ static void lcdif_crtc_atomic_disable(struct drm_crtc *crtc,
 	pm_runtime_put_sync(drm->dev);
 }
 
+static void lcdif_crtc_hw_reset(struct drm_crtc *crtc)
+{
+	struct lcdif_drm_private *lcdif = to_lcdif_drm_private(crtc->dev);
+	struct drm_device *drm = lcdif->drm;
+
+	pm_runtime_get_sync(drm->dev);
+
+	/* The bootloader may have left the controller running */
+	if (readl(lcdif->base + LCDC_V8_DISP_PARA) & DISP_PARA_DISP_ON)
+		lcdif_disable_controller(lcdif);
+
+	pm_runtime_put_sync(drm->dev);
+}
+
 static void lcdif_crtc_atomic_destroy_state(struct drm_crtc *crtc,
 					    struct drm_crtc_state *state)
 {
@@ -655,6 +669,7 @@ static const struct drm_crtc_helper_funcs lcdif_crtc_helper_funcs = {
 	.atomic_flush = lcdif_crtc_atomic_flush,
 	.atomic_enable = lcdif_crtc_atomic_enable,
 	.atomic_disable = lcdif_crtc_atomic_disable,
+	.hw_reset = lcdif_crtc_hw_reset,
 };
 
 static const struct drm_crtc_funcs lcdif_crtc_funcs = {
-- 
2.43.0


