Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 95E83606A33B
	for <linux-arm-kernel@archiver.kernel.org>; Wed,  2 Dec 2026 10:39:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=n5x9A846;
	dkim=pass (1024-bit key) header.d=amarulasolutions.com header.i=@amarulasolutions.com header.a=rsa-sha256 header.s=google header.b=JZ8i5T2+
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=n3k3gXe2MjZ7lBJioUW+TT8D90YEriCy/cag/z1oe9s=; b=n5x9A846aH4ToZ
	pAJyrGTBirtxFLurStcUJS5c5hPoR2hmurosLo4OLutyZ/eyscTQLcOmn6GDqjvLT+pmv4CFTOyqW
	By0u8XMzJLIj+FX10YK75m2PWT1aK06xqPVN2HZ4RnRLLYHTc0XfruhQM/UB5w7twQGkTS+Z0Dkk0
	XOzHtIvmRzx4XaaVWPIOIXGGVrd+AI8u911R0hOL2rvnd7klJVBCmL6r9y8qqqV492ceybDMjLBZ4
	BKK8wBrsFwe2TzCTe9xgpWzSpuu4g+zg88JdoAQwUbmvRhgTMM+TuQze7+oM1sSfledQzBtIQkmcx
	PRHTMIg8UoElJ5M1d+gg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYhk3-0000000BBrn-3BMz;
	Wed, 02 Dec 2026 10:39:15 +0000
Received: from mail-wr1-x434.google.com ([2a00:1450:4864:20::434])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYhk1-0000000BBpa-1IhN
	for linux-arm-kernel@lists.infradead.org;
	Wed, 02 Dec 2026 10:39:14 +0000
Received: by mail-wr1-x434.google.com with SMTP id ffacd0b85a97d-4a3e706b5dfso8281410f8f.2
        for <linux-arm-kernel@lists.infradead.org>; Wed, 02 Dec 2026 02:39:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=amarulasolutions.com; s=google; t=1796207952; x=1796812752; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=n3k3gXe2MjZ7lBJioUW+TT8D90YEriCy/cag/z1oe9s=;
        b=JZ8i5T2+rJX/eOHfKLcR93D4cZ+X54pB4L7QOgLfjSWPwSadPQ0ijw+mtl3EJhchMn
         zekbTBIEVXDdkLWK+jim8Y+V8TaUgi10/suk38S+POAoZA7l+4vc0rWDzqqtbnH5zuua
         ADBz3fN+Yz1Q2HpkRDFCU24KbPrFNX9WG+Z8w=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796207952; x=1796812752;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=n3k3gXe2MjZ7lBJioUW+TT8D90YEriCy/cag/z1oe9s=;
        b=cDnApk7XSYLwV+4PKEOP0pQLMTB32ClpVtu2MF27SxMz8MvWVn+dTwZNGpqrpHeqaG
         CZFZ/1OuzhMZrrUE1LDoHa/wamNSTfDMjyRtLCAZBJeW1vof2YnhxPgDgM0ssB8k6iUF
         C8jIpZVtq+7f2C5QIlikh/6FqVP8p2wyCqxu52RMPyzXwDuAhvv3FSuLldkPjLocNzHD
         DtKuT0HeTcGu3vomETfRtgOjb6dN7GbP2Qp89GmhZGYBmhqOlwm1l9+x2m48lJbnO9Ks
         BAlVNKUUCyvNFTSO8jfDX83wvFyrimgEZHsG4jPoopPhFjqkGFOOZDlbmw1BBje8lbaK
         bWzg==
X-Forwarded-Encrypted: i=1; AL+hErHQUcfFrUszIGt+XyA02VbUkQliZGS32zz5eI3rBJXZkeEd4nehhO7qbWM5a2fe2lpH1Gx3Nn66xObfx7HrpHbo@lists.infradead.org
X-Gm-Message-State: APuU4Z+f7vFfVQyQBeM9FUPTh5rLeQ8VfVtX3WVNzNWmXwIjgz4KEep4
	wpaeA2cfvwFzd7g9sWcvQwWiBCyDWf+Rc4qKXFi3ekDYNmpU8bx/C1a0gwGtxa5eXvc=
X-Gm-Gg: AZFdTZcOjFUt4VvsE1M+cVXcw3BzKR4KGWToIn2PGO2E9CkIox19ZzMU/t5MOJ39ebW
	Zs6RKQHc857oe2TybPPHR+XcdMZT7OJquOuJPw+Dr3T6k9R2s1shjzzvEljsesDPN4X2sYWiYuf
	79ijluXi23tPHOZewyAiAp3R/+II9uTnpRzO+Tx38bcaS+nL7IR9ReVAw2iBcj57uOVKcPR3iK/
	3iWjcCfyM1Zm/UCuFI5WeZoOJ25dFzEJe+OiWOsZi/UChMEGSprY76pzLzjN4N6OBCD5BfphUJw
	kgftrqLSf2tcBG+NanD4kACSlctvZr02INEcmQgq+cL6spdbCY+xIgv0d2FF2RxHPdXGKZO+xc2
	eaaLpcMSrCuhnJMNmoxWqTSIEB3VRgDJ25MpMVX6r4900kaostn5qZN2oF60EK75yutqHDUV6d3
	up29Y6bp2Zla0uIqywV8R+Kj9C7m04TyyTDclu16nW6WANgJNIQCjLE4JvX96EqnFD6C7fXhe9U
	Lq0nnuH0wDOv6Z3PID4cB8zyB/MwdddCgbX0yao0btbpqokQdEYGBW86Jz1Y/oYFK8Uxf+H3FJR
	w4nS8nwgmL48Q8diKXy/15RxDTYu5txcNK6BltWMdyVdo3hz7QhWOdoG+IzxmdY1LBvawXrwVQZ
	qs2eVDiUmKfBXHafXrE/z
X-Received: by 2002:a05:6000:18ab:b0:488:7787:469d with SMTP id ffacd0b85a97d-4abb47b24dcmr76182671f8f.25.1796207951573;
        Wed, 02 Dec 2026 02:39:11 -0800 (PST)
Received: from localhost.localdomain ([2001:b07:6474:ebbf:6962:3ebc:7df:e6bf])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab69bf61e8sm79130701f8f.11.2026.12.02.02.39.09
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 02:39:10 -0800 (PST)
From: Dario Binacchi <dario.binacchi@amarulasolutions.com>
To: Maxime Ripard <mripard@kernel.org>
Cc: Valeriy.Yatsenko@bshg.com,
	simon.holesch@bshg.com,
	michael@amarulasolutions.com,
	linux-amarula@amarulasolutions.com,
	Leonhard Hesse <leonhard.hesse@bshg.com>,
	=?UTF-8?q?M=C3=A0xim=20Pedraza=20Padilla?= <maximpedraza@gmail.com>,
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
Subject: [RFC PATCH v2 3/6] drm/mxsfb: Stop the controller in hw_reset
Date: Wed,  2 Dec 2026 11:38:51 +0100
Message-ID: <20261202103901.577431-4-dario.binacchi@amarulasolutions.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261202103901.577431-1-dario.binacchi@amarulasolutions.com>
References: <20261202103901.577431-1-dario.binacchi@amarulasolutions.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261202_023913_377995_1A02405C 
X-CRM114-Status: GOOD (  17.80  )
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
X-Spam-Status: No, score=-18.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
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

(no changes since v1)

 drivers/gpu/drm/mxsfb/mxsfb_drv.c |  2 ++
 drivers/gpu/drm/mxsfb/mxsfb_kms.c | 33 ++++++++++++++++++++++++++++++-
 2 files changed, 34 insertions(+), 1 deletion(-)

diff --git a/drivers/gpu/drm/mxsfb/mxsfb_drv.c b/drivers/gpu/drm/mxsfb/mxsfb_drv.c
index 43d5590b1829..f0d4739f860f 100644
--- a/drivers/gpu/drm/mxsfb/mxsfb_drv.c
+++ b/drivers/gpu/drm/mxsfb/mxsfb_drv.c
@@ -31,6 +31,7 @@
 #include <drm/drm_gem_dma_helper.h>
 #include <drm/drm_gem_framebuffer_helper.h>
 #include <drm/drm_mode_config.h>
+#include <drm/drm_modeset_helper.h>
 #include <drm/drm_module.h>
 #include <drm/drm_of.h>
 #include <drm/drm_panel.h>
@@ -110,6 +111,7 @@ static const struct drm_mode_config_funcs mxsfb_mode_config_funcs = {
 	.fb_create		= mxsfb_fb_create,
 	.atomic_check		= drm_atomic_helper_check,
 	.atomic_commit		= drm_atomic_helper_commit,
+	.hw_reset		= drm_mode_config_helper_hw_reset,
 };
 
 static const struct drm_mode_config_helper_funcs mxsfb_mode_config_helpers = {
diff --git a/drivers/gpu/drm/mxsfb/mxsfb_kms.c b/drivers/gpu/drm/mxsfb/mxsfb_kms.c
index bbc2a2df9f16..96cd80c6e76c 100644
--- a/drivers/gpu/drm/mxsfb/mxsfb_kms.c
+++ b/drivers/gpu/drm/mxsfb/mxsfb_kms.c
@@ -35,6 +35,18 @@
 /* 1 second delay should be plenty of time for block reset */
 #define RESET_TIMEOUT		1000000
 
+static void mxsfb_hw_get(struct mxsfb_drm_private *mxsfb)
+{
+	pm_runtime_get_sync(mxsfb->drm->dev);
+	mxsfb_enable_axi_clk(mxsfb);
+}
+
+static void mxsfb_hw_put(struct mxsfb_drm_private *mxsfb)
+{
+	mxsfb_disable_axi_clk(mxsfb);
+	pm_runtime_put_sync(mxsfb->drm->dev);
+}
+
 /* -----------------------------------------------------------------------------
  * CRTC
  */
@@ -205,7 +217,7 @@ static void mxsfb_enable_controller(struct mxsfb_drm_private *mxsfb)
 	writel(CTRL_RUN, mxsfb->base + LCDC_CTRL + REG_SET);
 }
 
-static void mxsfb_disable_controller(struct mxsfb_drm_private *mxsfb)
+static void mxsfb_stop_controller(struct mxsfb_drm_private *mxsfb)
 {
 	u32 reg;
 
@@ -221,6 +233,11 @@ static void mxsfb_disable_controller(struct mxsfb_drm_private *mxsfb)
 	reg = readl(mxsfb->base + LCDC_VDCTRL4);
 	reg &= ~VDCTRL4_SYNC_SIGNALS_ON;
 	writel(reg, mxsfb->base + LCDC_VDCTRL4);
+}
+
+static void mxsfb_disable_controller(struct mxsfb_drm_private *mxsfb)
+{
+	mxsfb_stop_controller(mxsfb);
 
 	clk_disable_unprepare(mxsfb->clk);
 	if (mxsfb->clk_disp_axi)
@@ -433,6 +450,19 @@ static void mxsfb_crtc_atomic_disable(struct drm_crtc *crtc,
 	pm_runtime_put_sync(drm->dev);
 }
 
+static void mxsfb_crtc_hw_reset(struct drm_crtc *crtc)
+{
+	struct mxsfb_drm_private *mxsfb = to_mxsfb_drm_private(crtc->dev);
+
+	mxsfb_hw_get(mxsfb);
+
+	/* The bootloader may have left the controller running */
+	if (readl(mxsfb->base + LCDC_CTRL) & CTRL_RUN)
+		mxsfb_stop_controller(mxsfb);
+
+	mxsfb_hw_put(mxsfb);
+}
+
 static int mxsfb_crtc_enable_vblank(struct drm_crtc *crtc)
 {
 	struct mxsfb_drm_private *mxsfb = to_mxsfb_drm_private(crtc->dev);
@@ -493,6 +523,7 @@ static const struct drm_crtc_helper_funcs mxsfb_crtc_helper_funcs = {
 	.atomic_flush = mxsfb_crtc_atomic_flush,
 	.atomic_enable = mxsfb_crtc_atomic_enable,
 	.atomic_disable = mxsfb_crtc_atomic_disable,
+	.hw_reset = mxsfb_crtc_hw_reset,
 };
 
 static const struct drm_crtc_funcs mxsfb_crtc_funcs = {
-- 
2.43.0


