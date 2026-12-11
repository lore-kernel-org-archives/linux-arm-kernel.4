Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2ADC1606A699
	for <linux-arm-kernel@archiver.kernel.org>; Fri, 11 Dec 2026 14:35:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=QqlPaU6a;
	dkim=pass (1024-bit key) header.d=amarulasolutions.com header.i=@amarulasolutions.com header.a=rsa-sha256 header.s=google header.b=bjOKAtBf
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=n3k3gXe2MjZ7lBJioUW+TT8D90YEriCy/cag/z1oe9s=; b=QqlPaU6aV8dXDu
	VC/23ziUdKfpAgYGT6MXZTrqN3+g5ycxZt2AK6aPJzOfufb5TI1xKRZuluiiUF2RmNUkOeegB8q5N
	TCPx4X0t3zppBRz9JsPHMljdbAGCC+WUHQH/cQ66zAnxnRLtiIxLo+ATpDJV1rey/HEVhIKk4rOki
	SZKowlE1crWTEiJ2gs9S7bmV+fo84CypTqq3Z+nxiVt85SxHJwQ/OXMQWyhTxrDRRg5zj45epZ579
	b8H0l4Tq47SagiHd/on+fPByMYOhCDL5wLoyCLMrhs96pWjledKxWmd7OK8a2tJSKYSgrFE4lg43c
	S0z3iR7q4728YupbTfQA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xc1iv-00000000z8I-0APM;
	Fri, 11 Dec 2026 14:35:49 +0000
Received: from mail-wr1-x42e.google.com ([2a00:1450:4864:20::42e])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xc1ir-00000000z4u-0Xzf
	for linux-arm-kernel@lists.infradead.org;
	Fri, 11 Dec 2026 14:35:46 +0000
Received: by mail-wr1-x42e.google.com with SMTP id ffacd0b85a97d-4c8fef0a906so575365f8f.1
        for <linux-arm-kernel@lists.infradead.org>; Fri, 11 Dec 2026 06:35:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=amarulasolutions.com; s=google; t=1796999743; x=1797604543; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=n3k3gXe2MjZ7lBJioUW+TT8D90YEriCy/cag/z1oe9s=;
        b=bjOKAtBfzdUbXK3aAsqU1ouWOMmpRmv1X2RfL8iotzuSio3QSIRB9349GJP2tFydZe
         lMy0TaOHCVFjoJ4fpG86NKUplMbUEBIxgV67iAYRfCIkAtBBHGH5qveDO9CzHYvMfUWF
         bnyfE7OnGt7HFAeV2RtqI6NRyxIZA2SvCxcYA=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796999743; x=1797604543;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=n3k3gXe2MjZ7lBJioUW+TT8D90YEriCy/cag/z1oe9s=;
        b=eNH0gHmnj2k+/UcLH2Ap9ArmCjcEWrISzaFH9g8rkCL+FbVc8gEXGxHD6GJmMrp30T
         qH/fN6+wThMd94rQyEwm95JeWWsG/uFRqwg4OTsPxhasmIL+vK1QlJU3kHfGloQ381Ei
         HQBklpqoqJvqI3v6gMUyoSsBEF5Q4CFZTge9YqsIvpUGK657RB9gmEu3lPjMauUkKCHv
         BB5/RfrCnYNl1piv1J2ReEuXjx0eoNqAieQnU8A+0/xVyhEA/gK/vlDNBmx1AhSQPRlB
         UPlUpKjNWZcJPpz8kyB1S6Cn8klHOXcHhiEjsOQoUvAjd57JsvjWrS8RP+so64yHHoRg
         vHOw==
X-Forwarded-Encrypted: i=1; AL+hErEyGlwHz0CmelQ0+Misem9LDcjeru95660nG/bwcvjmeVykbAc8AcgkgRhePINxs9VQAczKPMDq6/4qLEC6G1aC@lists.infradead.org
X-Gm-Message-State: AB4q+uHInfz/xoF0xVgR4kkD0aKZQOdbSa9mBM9jOCup/ahC4U3jrFFk
	gGG7w5fZMhDPrZf0fdFkXVz45o0gBtHtXbSH5fPRtMgJFqBJtP90dDAHXI9KtUZm/DE=
X-Gm-Gg: AZFdTZfz5bCVTf9UI34KiOlI9OJS2W//HduELXVRM0mjNeUOK4aEF44HbUFgXPCkKDX
	GFOacUJwBMWd+FTHDxPi+z0Iqc7136Mw5p1ETPQC/myCnSAbHiPUTCkqI2cBlTXnDiRG8SwYyKx
	lyU0oJMvaABDf3lEKY83YTvaE0Ki0BaAi/xV7cV7aUYpL4qeFvxANXyiryJtF11VkwsqOlNOiMx
	73Pu+/2QLoFE5mFvc0IdyOhXeqMM4gwBM88BYUIqD37kmIfpyLqq4o5f4upH1UFngRbQohz/Ata
	vBEUeGMC8P3v3AdiYBFbULrvQOhBysGVDXXBIWRkkMKPAWCrxGMb2OXCIMPZPYT8xYOwgp7q6Yb
	URTARTYGes1HTfOfdcN5otVJGyFMK+7/eY2nSR3EvMFyre5LuoYctrg62nfBVI1VaCx20ATaDln
	PJG6XoDk08ZQP/9CC3/aFEvVXa58V+HUNEhVFpDgKeePEJVVZQGVtej342ByJGm3TzUnTf71a5O
	LAmocvuLFd32uHoRtP0PALKmPQJmA5pvmKE6mzJ7et7/LtmTT6k0Vs8W6VBQezCuQq5vENEHeVP
	VgMkr5Z6C+mhsqLsauQCJuVuSiTCqEq333Ji3xXhjK2sN+VLko8nIn8XBEyeM9vfiCysxFpfS6P
	7pS1rXFTVtWUg+HOWzbSO3+88C7Y3PBrGZTiZGLRdJ85+x2snvik7HcmkD+8qtNukmikmA0xXng
	ON7GmRUQtKBnMrwCG9XsUQir/IQgpg
X-Received: by 2002:a05:6000:61e:b0:4ad:2699:74ec with SMTP id ffacd0b85a97d-4e340285476mr5338277f8f.39.1796999743252;
        Fri, 11 Dec 2026 06:35:43 -0800 (PST)
Received: from dario-ThinkPad-P14s-Gen-5.homenet.telecomitalia.it (host-82-88-50-146.business.telecomitalia.it. [82.88.50.146])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e341e7ab52sm6229904f8f.28.2026.12.11.06.35.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 06:35:42 -0800 (PST)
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
Subject: [RFC PATCH v3 3/6] drm/mxsfb: Stop the controller in hw_reset
Date: Fri, 11 Dec 2026 15:35:08 +0100
Message-ID: <20261211143522.1625424-4-dario.binacchi@amarulasolutions.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261211143522.1625424-1-dario.binacchi@amarulasolutions.com>
References: <20261211143522.1625424-1-dario.binacchi@amarulasolutions.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261211_063545_197507_6731ACE4 
X-CRM114-Status: GOOD (  16.54  )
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


