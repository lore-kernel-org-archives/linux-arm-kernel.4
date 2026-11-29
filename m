Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 261E0606A31C
	for <linux-arm-kernel@archiver.kernel.org>; Sun, 29 Nov 2026 19:30:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=va/8sbaC;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UJY9Em6O
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:MIME-Version:
	Content-Transfer-Encoding:Content-Type:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender
	:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=+0Kmg8TaQ8aA/3jgyhSjPwBjMgNEGbZ4N4qDrkKLScg=; b=va/8sbaC426mA+jlrVK+2mRy23
	J3Kb/aplkeA0GWif48i7x8RRuGgSv7IB3wo5g/KTUO9gA8lf5+QafSlhoGGKwLh+JLdxpZyLRcAUB
	DsGzryfFA6rsACliR5QRCpd26uh5GXD0ixoOsH74TJaCHoTaaGAGxwO+UMxd0od2q378pO3CZu9/P
	HRn+GTBXn6zHwi4Lb0V+hCBPV/k6yqD57jgHDrSsrp2kNfSRqmBfmtuH0bBJ1BzpUqPnPTLEhrKDy
	AAVYfHBKY8Z17EoDo46IOpkgCOOOAeBv/6GqlfXHDVnEZQfA1likfALX9LjJwkzAY42GS0NswGtKI
	A2m0GCeA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXkbJ-00000002ODx-2vW3;
	Sun, 29 Nov 2026 19:30:17 +0000
Received: from mail-lf1-x135.google.com ([2a00:1450:4864:20::135])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXkbB-00000002OBs-3cry
	for linux-arm-kernel@lists.infradead.org;
	Sun, 29 Nov 2026 19:30:16 +0000
Received: by mail-lf1-x135.google.com with SMTP id 2adb3069b0e04-5c14f3dab66so9088583e87.0
        for <linux-arm-kernel@lists.infradead.org>; Sun, 29 Nov 2026 11:30:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795980608; x=1796585408; darn=lists.infradead.org;
        h=mime-version:content-transfer-encoding:content-type:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=+0Kmg8TaQ8aA/3jgyhSjPwBjMgNEGbZ4N4qDrkKLScg=;
        b=UJY9Em6OCngPGTVGqzVIdzFTdnv+9lIyj+ijLnlcNbXMYo7DJz+paK4jqRWNg/Cg+P
         t6uLEBpcxp496pNBVefYjtOjIdU0v+MJYDUW8hYtxSiodIv3vuV/AR882gNvZoJzeS8i
         oAKh5gE0sZeYwAMeQ9A4hsQLwrlRjaww8RQpraaPy8vRivixhS9NsfVk1n/CKPIgPoX7
         WwTW4Q306Pu0Foi3u4sdmIefS8EXyrHNr6WKuIV7Lon5BGsqB117uoQ6XWAMo8XhodUm
         Q2OiAl6YhC99Puop227NhoP+ELH1mk1LjkAS0hX8NaCacCaTJl6V+ZCkgEvGudhv+WQ5
         zPAw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795980608; x=1796585408;
        h=mime-version:content-transfer-encoding:content-type:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=+0Kmg8TaQ8aA/3jgyhSjPwBjMgNEGbZ4N4qDrkKLScg=;
        b=fwCX6SHxeAd6T7/argk7QDhkzPwHO+3XG811gDSl/8PD/dzhWQeohf252m83QohLAR
         SppqRWpfXbQ1Lsm9taBpe/oOg5Xo36S+hzibmTOUJa15JxAr/xn6ouejp6o8l3USt6gX
         yKQ7AtDSPs2hO3fKFBuB3kiRQtuiATb7lM1Lr2BonYFRRuRFCiTI1JuN2N9299EYkZYz
         aME2hlzeXylxyhhcUn37BZ3WQC67OsPAxTgYnMsBGMWHXg+rA9gaDZtTKGTb2tdGirUG
         wT3/wEDbjSzLtbgVnene3gfYVcpwTwZqZwpm3ZRdoFR7NChRoPR3omy72ALoK+cBPiXT
         KdOQ==
X-Forwarded-Encrypted: i=1; AL+hErHZn+MsZ/wj9JeWxraoPeDncT0DZA/ud4MwQc9DkZBg4qOc0wfRP+RKu/AKCSggWIk1kJASC+eIJb1JCd0xgHIx@lists.infradead.org
X-Gm-Message-State: APuU4Z+t5mWDHL7qdDjN70zyHI5+UnuAi2ZqicGkSZbmtuihGE0yBYOy
	GukCIzp87rc4gHKfQk6m/1E3muRbyKphqxsvkhPWY2/HuW8z0jqyQfxP
X-Gm-Gg: AZFdTZeUmdZ4STwrwZw+p2jLvQ8Yl5W+wUt7lZW6yzYvtFyfcCHUia7sGflYqulESpx
	EywKDg5rzbFc50+kYcijsswcWM7iOggXsezH9kzsASgyMXpKgZ1UIKvwWnAhWxveVgiedJfJDmT
	JdhlIQmVneKGEONzw+J9IuDrucETwaHoDZHZI3xcEOSTAYl8AvPCh8y6JMh0UEk8pw+oOmkO5JZ
	QDaSnCNOqXn54SQCXLFvekCKerAQpbuyq3O3+Xm9tbVcOYpzF7h1/leqR1VZyuSicsF9r0seC4U
	c+kUhmDsZ7907EtXZmiM1HHb6InejfO0ov22QQJshRaXLaQbvAYW09swkvihQi2QUzgDC4Wod8M
	kwq0PBtw9etEEJ/lSAh3pp0UQO4/P58ohWuVIjTXBNEdUXq2TlQxh83flwVrml4/ixmdVW6fehI
	YlG63QJmWi3ebOvbH4iS7ljIkQp1H3hzcVB4wlfEhrDITRmvvY1K0tZIa2a/yNDT1ODTw3u1cPq
	oTbNRAIM9Ec63egUk+jIRAsVqiQ1LWx0oCmgP1vfFCYa9fzRUwmDbvXGeQHf4zPjTmTMe5H3y1p
	7dK3g4/XHtxwka72p6Kq9TJmrQp7cQ==
X-Received: by 2002:a05:6512:10c7:b0:5bf:ec95:41c7 with SMTP id 2adb3069b0e04-5c1bc6f6aa8mr7707361e87.1.1795980607851;
        Sun, 29 Nov 2026 11:30:07 -0800 (PST)
Received: from [127.0.1.1] ([5.195.0.150])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c1bd043420sm7561895e87.57.2026.11.29.11.30.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 11:30:06 -0800 (PST)
From: Jiawen Liu <liu1298662399@gmail.com>
To: Marek Vasut <marex@denx.de>, Stefan Agner <stefan@agner.ch>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 Frank Li <Frank.Li@nxp.com>, Sascha Hauer <s.hauer@pengutronix.de>
Cc: Pengutronix Kernel Team <kernel@pengutronix.de>,
 Fabio Estevam <festevam@gmail.com>, dri-devel@lists.freedesktop.org,
 imx@lists.linux.dev, linux-arm-kernel@lists.infradead.org
Subject: [PATCH] drm/lcdif: Skip register access after a failed runtime resume
Date: Sun, 29 Nov 2026 19:25:33 +0000
Message-ID: <179598033666.2.3849271342627054474.pattern-ext-068.7@gmail.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261129_113015_065309_68B62E65 
X-CRM114-Status: GOOD (  17.13  )
X-Spam-Score: -1.9 (-)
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
X-Spam-Status: No, score=-12.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On i.MX93, a MediaMix power-on timeout can fail the LCDIF runtime
resume before the power domain ungates the clocks and releases reset.
lcdif_crtc_atomic_enable() ignores the error and writes LCDIF registers
while the device is still suspended. DRM has already installed the active
CRTC state, so plane update and flush can also reach the registers.

Use pm_runtime_resume_and_get() and return on failure before programming
the controller. Track successful enablement to guard plane and flush
register access and to pair hardware teardown and the runtime PM put
with a successful enable. Send pending events immediately when scanout
is unavailable so the commit can complete.

Source review traced the PM, DRM
commit, and teardown paths. Both LCDIF objects compiled on ARM64 with
PM enabled and disabled. git diff --check and checkpatch.pl passed.
Runtime and hardware reproduction was not performed.

Fixes: 9db35bb349a0 ("drm: lcdif: Add support for i.MX8MP LCDIF variant")
Signed-off-by: Jiawen Liu <liu1298662399@gmail.com>
---
 drivers/gpu/drm/mxsfb/lcdif_drv.h |  1 +
 drivers/gpu/drm/mxsfb/lcdif_kms.c | 33 ++++++++++++++++++++++---------
 2 files changed, 25 insertions(+), 9 deletions(-)

diff --git a/drivers/gpu/drm/mxsfb/lcdif_drv.h b/drivers/gpu/drm/mxsfb/lcdif_drv.h
index 61483a4e058dd..35dcbb5f56728 100644
--- a/drivers/gpu/drm/mxsfb/lcdif_drv.h
+++ b/drivers/gpu/drm/mxsfb/lcdif_drv.h
@@ -29,6 +29,7 @@ struct lcdif_drm_private {
 		/* i.MXRT does support overlay planes, add them here. */
 	} planes;
 	struct drm_crtc			crtc;
+	bool				enabled;	/* controller on, RPM reference held */
 };
 
 static inline struct lcdif_drm_private *
diff --git a/drivers/gpu/drm/mxsfb/lcdif_kms.c b/drivers/gpu/drm/mxsfb/lcdif_kms.c
index c67f58a408d0d..9e957e87035cd 100644
--- a/drivers/gpu/drm/mxsfb/lcdif_kms.c
+++ b/drivers/gpu/drm/mxsfb/lcdif_kms.c
@@ -519,9 +519,11 @@ static void lcdif_crtc_atomic_flush(struct drm_crtc *crtc,
 	struct drm_pending_vblank_event *event;
 	u32 reg;
 
-	reg = readl(lcdif->base + LCDC_V8_CTRLDESCL0_5);
-	reg |= CTRLDESCL0_5_SHADOW_LOAD_EN;
-	writel(reg, lcdif->base + LCDC_V8_CTRLDESCL0_5);
+	if (lcdif->enabled) {
+		reg = readl(lcdif->base + LCDC_V8_CTRLDESCL0_5);
+		reg |= CTRLDESCL0_5_SHADOW_LOAD_EN;
+		writel(reg, lcdif->base + LCDC_V8_CTRLDESCL0_5);
+	}
 
 	event = crtc->state->event;
 	crtc->state->event = NULL;
@@ -530,7 +532,7 @@ static void lcdif_crtc_atomic_flush(struct drm_crtc *crtc,
 		return;
 
 	spin_lock_irq(&crtc->dev->event_lock);
-	if (drm_crtc_vblank_get(crtc) == 0)
+	if (lcdif->enabled && drm_crtc_vblank_get(crtc) == 0)
 		drm_crtc_arm_vblank_event(crtc, event);
 	else
 		drm_crtc_send_vblank_event(crtc, event);
@@ -547,10 +549,15 @@ static void lcdif_crtc_atomic_enable(struct drm_crtc *crtc,
 	struct drm_display_mode *m = &lcdif->crtc.state->adjusted_mode;
 	struct drm_device *drm = lcdif->drm;
 	dma_addr_t paddr;
+	int ret;
 
 	clk_set_rate(lcdif->clk, m->clock * 1000);
 
-	pm_runtime_get_sync(drm->dev);
+	ret = pm_runtime_resume_and_get(drm->dev);
+	if (ret < 0) {
+		drm_err(drm, "Failed to resume LCDIF: %d\n", ret);
+		return;
+	}
 
 	lcdif_crtc_mode_set_nofb(new_cstate, new_pstate);
 
@@ -565,6 +572,7 @@ static void lcdif_crtc_atomic_enable(struct drm_crtc *crtc,
 	lcdif_enable_controller(lcdif);
 
 	drm_crtc_vblank_on(crtc);
+	lcdif->enabled = true;
 }
 
 static void lcdif_crtc_atomic_disable(struct drm_crtc *crtc,
@@ -574,9 +582,10 @@ static void lcdif_crtc_atomic_disable(struct drm_crtc *crtc,
 	struct drm_device *drm = lcdif->drm;
 	struct drm_pending_vblank_event *event;
 
-	drm_crtc_vblank_off(crtc);
-
-	lcdif_disable_controller(lcdif);
+	if (lcdif->enabled) {
+		drm_crtc_vblank_off(crtc);
+		lcdif_disable_controller(lcdif);
+	}
 
 	spin_lock_irq(&drm->event_lock);
 	event = crtc->state->event;
@@ -586,7 +595,10 @@ static void lcdif_crtc_atomic_disable(struct drm_crtc *crtc,
 	}
 	spin_unlock_irq(&drm->event_lock);
 
-	pm_runtime_put_sync(drm->dev);
+	if (lcdif->enabled) {
+		lcdif->enabled = false;
+		pm_runtime_put_sync(drm->dev);
+	}
 }
 
 static void lcdif_crtc_atomic_destroy_state(struct drm_crtc *crtc,
@@ -697,6 +709,9 @@ static void lcdif_plane_primary_atomic_update(struct drm_plane *plane,
 									    plane);
 	dma_addr_t paddr;
 
+	if (!lcdif->enabled)
+		return;
+
 	paddr = drm_fb_dma_get_gem_addr(new_pstate->fb, new_pstate, 0);
 	if (paddr) {
 		writel(lower_32_bits(paddr),
-- 
2.34.1

