Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AB56B606A699
	for <linux-arm-kernel@archiver.kernel.org>; Sun, 13 Dec 2026 10:06:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=LX0jIZoD
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=iOrsUCLrzK6n7CKxnfC/KURkPEKU5Jn9fLe/ESPNXgo=; b=LX0jIZoDzJuDI5
	5rIZlefs6dCH4fD8EmiH58L0Q6IH2MpXxJFo3pU87Aa4aCDsEMcKt6kJo8UkBPb68HyxXHCGE0NwO
	uF8rI907lEk1SELJBUTmzJVN4vB1dVWq4EXxMp4yRMprZn86t8l3/gkr+BdM/odwwZ4g5rvx7lRXX
	KEAHQZPp6SS0qgKeIjiqsTIlByNKSrH6gEjMVDZiOMSUqQ5iD6DUW2RLIzUlqzUnTO7rriu4RSSsO
	88gH9bh5l3+aDoI3SwsplLsWy9uMJEjA7TUKMyRN5+7D2tXnC5mnX/k12lCS5xElo/hEgr7/dodkv
	2aJfqcYruOpAH31G61yQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcgSM-00000004Wd3-23wk;
	Sun, 13 Dec 2026 10:05:26 +0000
Received: from mail-wm1-f53.google.com ([209.85.128.53])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcgRf-00000004VWY-30dG
	for linux-arm-kernel@lists.infradead.org;
	Sun, 13 Dec 2026 10:04:49 +0000
Received: by mail-wm1-f53.google.com with SMTP id 5b1f17b1804b1-4bc3442ac14so6732935e9.0
        for <linux-arm-kernel@lists.infradead.org>; Sun, 13 Dec 2026 02:04:43 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797156282; x=1797761082;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=iOrsUCLrzK6n7CKxnfC/KURkPEKU5Jn9fLe/ESPNXgo=;
        b=CP0fcVrFu1pXPVOQF1sNblA7l8ZULr/vdddc5KIR7HL/z/KD8ovgJiCQfxF1iQHaIs
         czx6KMr5EvH+zFZGTeYgu3Zb5m3StGOml8z4F1GwUneS2zryh+yZ2wCpZGE7bflwRSXs
         bZ9G5GE6YkCRjIUCpJfZOKrRGtf2ypPN9CXL1uIhJjOSoAgdjPrAsR8ztW3kLMRVl+uA
         ibIWOiPpQPIVm5IWeubf9VKRJB2thCYMcj0Ev77h3khrlEQcS9lqg35J+oFFoOTiwWOC
         Qhn/Ndlrrskd2YOYA1g9ahWssXfjXaL7d2ihUvm68N+u+lJQvECiYsypquUsKwWdgEIg
         R2UQ==
X-Forwarded-Encrypted: i=1; AL+hErExhr+/Y5MI30EyZWFwZn/7k4eOVast3azk0qj/Bvvm4VKdaWO0XJzH5rcbvcpmzECZoV0Llxn1bcSbPbT/P0nU@lists.infradead.org
X-Gm-Message-State: APuU4Z9YF8SEKpM0BeCLVssx9WJa80cV0OcFZLrmmWIqWrnn/x3lEITT
	CqsyU8j47qPL0fx3C/g/6+QcxcDv24mYW5E4mVjvXyt7LcOjJ+ztUy+2
X-Gm-Gg: AZFdTZdH0gFtAmb5r4HE0hxgAq18CG63kP2+S75jjTc4Ggxm89IAASCBL5U12BoHryG
	K8hTpDkgE4sMA37PHNrc6VArKXQ5Zpq4IIvDR04TzxGBTEWoIS3z/tyxiZOCSB7nHDZqZJQNTfX
	Uq2djTLsNYPeh9eBFk9SNhATSCraVUBGhjCqLVWL/r8u06s2b5Avv4cPc41/OgiplsjPRqfZoTU
	ieS0zU5+xCfdxzyLEKV5hKmuM0SW1hG9bvrvGsbpFJ0SoH1VHmApL5JOvGFdVxxCwaugKT+kzU3
	/j4YboHgZfZnj5qP3Q4sFUZ5eg+l5TWQsMzNF5WYLVp6/Byx6NYw5D2XR1u9ORKCIRqOZmjIdYJ
	jfnhQhiGVR+WZJVg42tKq5VoXp2gCOPDB0gcYnzuO5GwQS9ue3EYDjDPpO3PoViOhp+oEUw2SBi
	XfgYrDJn8r+eDj9lDCWMkZrAUvfDMHLDbuNr7pf3uQaqeVBZADhcVMGnY6pPeJYfLdYTpYHOYvz
	ZeFQywxUxgR0VxB9YDUO7nWLnk6jHCNXxNs8Uhb9xirjC57QMIcUYe/Ced7iXw11OmZ/SA7lsXk
	8pUz+VKJMdnRWKKqo2Q0/48WTxASF+g+9wDMPeaP3gC2lW2SXtHpOj4wtk5hI9cndCM7El+1hHm
	wh8dlFvK6kVNk7LCR6wMYEZSk
X-Received: by 2002:a05:600c:a217:b0:4bc:3877:c85e with SMTP id 5b1f17b1804b1-4bc3877cacemr31716605e9.4.1797156281978;
        Sun, 13 Dec 2026 02:04:41 -0800 (PST)
Received: from threads.localdomain ([84.68.176.78])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc2a7ba3e4sm195143905e9.15.2026.12.13.02.04.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 02:04:41 -0800 (PST)
From: Lucas Tanure <tanure@linux.com>
To: Neil Armstrong <neil.armstrong@linaro.org>,
	Jerome Brunet <jbrunet@baylibre.com>,
	Stephen Boyd <sboyd@kernel.org>,
	Brian Masney <bmasney+clk@redhat.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
	Maxime Ripard <mripard@kernel.org>,
	Thomas Zimmermann <tzimmermann@suse.de>,
	David Airlie <airlied@gmail.com>,
	Simona Vetter <simona@ffwll.ch>,
	Lee Jones <lee@kernel.org>,
	Kevin Hilman <khilman@baylibre.com>,
	Vinod Koul <vkoul@kernel.org>,
	Ulf Hansson <ulfh@kernel.org>
Cc: Martin Blumenstingl <martin.blumenstingl@googlemail.com>,
	Manivannan Sadhasivam <mani@kernel.org>,
	Xianwei Zhao <xianwei.zhao@amlogic.com>,
	Jian Hu <jian.hu@amlogic.com>,
	Jianxin Pan <jianxin.pan@amlogic.com>,
	linux-amlogic@lists.infradead.org,
	linux-clk@vger.kernel.org,
	devicetree@vger.kernel.org,
	dri-devel@lists.freedesktop.org,
	mfd@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org,
	linux-phy@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	linux-pm@vger.kernel.org
Subject: [RFC PATCH 15/22] drm/meson: t7: add a cursor plane
Date: Sun, 13 Dec 2026 10:04:14 +0000
Message-ID: <20261213100421.907799-16-tanure@linux.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261213100421.907799-1-tanure@linux.com>
References: <20261213100421.907799-1-tanure@linux.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261213_020444_545544_82A38DEC 
X-CRM114-Status: GOOD (  21.00  )
X-Spam-Score: -1.0 (-)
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
X-Spam-Status: No, score=-17.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Without a cursor plane, compositors draw the mouse pointer into the
primary plane, so every pointer move redraws and flips a full frame.

Use OSD2 as a 256x256 cursor plane, on blend input 1. Blend input 3
was tried first and made the whole screen black; the reason is not
known. The bootloader leaves OSD2 dimmed to black, and the OSD2
colour matrix must reorder RGB like the OSD1 one, otherwise the
cursor shows wrong colours.

A legacy cursor update does not wait for the previous flip, so a new
flip event can replace one that is still pending; complete the older
one then.

Signed-off-by: Lucas Tanure <tanure@linux.com>
---
 drivers/gpu/drm/meson/meson_t7.h     | 18 +++++++-
 drivers/gpu/drm/meson/meson_t7_drv.c | 61 ++++++++++++++++++++++++----
 2 files changed, 71 insertions(+), 8 deletions(-)

diff --git a/drivers/gpu/drm/meson/meson_t7.h b/drivers/gpu/drm/meson/meson_t7.h
index 9a6aec48a381..89b005bc1367 100644
--- a/drivers/gpu/drm/meson/meson_t7.h
+++ b/drivers/gpu/drm/meson/meson_t7.h
@@ -35,6 +35,17 @@ struct regmap;
 #define VIU_OSD1_FIFO_CTRL_STAT		0x1a2b
 #define VIU_OSD1_MALI_UNPACK_CTRL	0x1a2f
 #define VIU_OSD2_CTRL_STAT		0x1a30
+#define VIU_OSD2_BLK0_CFG_W0		0x1a3b
+#define VIU_OSD2_BLK0_CFG_W1		0x1a3c
+#define VIU_OSD2_BLK0_CFG_W2		0x1a3d
+#define VIU_OSD2_BLK0_CFG_W3		0x1a3e
+#define VIU_OSD2_FIFO_CTRL_STAT		0x1a4b
+#define VIU_OSD2_CTRL_STAT2		0x1a4d
+#define VIU_OSD2_BLK0_CFG_W4		0x1a64
+#define VIU_OSD2_BLK1_CFG_W4		0x1a65
+#define VIU_OSD2_BLK2_CFG_W4		0x1a66
+#define VIU_OSD2_MALI_UNPACK_CTRL	0x1abd
+#define VIU_OSD2_DIMM_CTRL		0x1acf
 #define VIU_OSD1_DIMM_CTRL		0x1adf
 #define VIU_OSD3_CTRL_STAT		0x3d80
 #define VIU_OSD4_CTRL_STAT		0x3dc0
@@ -43,6 +54,7 @@ struct regmap;
 #define MALI_AFBCD1_TOP_CTRL		0x1a55
 #define MALI_AFBCD2_TOP_CTRL		0x1a56
 #define VPP_OSD1_SCALE_CTRL		0x1a73
+#define VPP_OSD2_SCALE_CTRL		0x1a74
 #define VPP_VD1_DSC_CTRL		0x1a83
 #define VPP_VD2_DSC_CTRL		0x1a84
 #define VPP_VD3_DSC_CTRL		0x1a85
@@ -50,6 +62,8 @@ struct regmap;
 #define VIU_OSD_BLEND_CTRL		0x39b0
 #define VIU_OSD_BLEND_DIN0_SCOPE_H	0x39b1
 #define VIU_OSD_BLEND_DIN0_SCOPE_V	0x39b2
+#define VIU_OSD_BLEND_DIN1_SCOPE_H	0x39b3
+#define VIU_OSD_BLEND_DIN1_SCOPE_V	0x39b4
 #define VIU_OSD_BLEND_DUMMY_DATA0	0x39b9
 #define VIU_OSD_BLEND_DUMMY_ALPHA	0x39ba
 #define VIU_OSD_BLEND_BLEND0_SIZE	0x39bb
@@ -59,6 +73,7 @@ struct regmap;
 #define OSD1_HDR2_MATRIXO_EN_CTRL	0x38dc
 
 #define T7_VPP_OSD_SC_CTRL0		0x5a08
+#define T7_OSD2_SC_CTRL0		0x5a48
 
 /* VPP */
 #define VPP_PREBLEND_H_SIZE		0x1d20
@@ -75,6 +90,7 @@ struct regmap;
 #define OSD1_BLEND_SRC_CTRL		0x1dfd
 
 #define VPP_WRAP_OSD1_MATRIX		0x3d60
+#define VPP_WRAP_OSD2_MATRIX		0x3d70
 #define WRAP_MATRIX_COEF00_01		0x0
 #define WRAP_MATRIX_COEF02_10		0x1
 #define WRAP_MATRIX_COEF11_12		0x2
@@ -216,7 +232,7 @@ struct t7_osd_state {
 	u32 scope_v;
 };
 
-#define T7_NUM_OSD	1
+#define T7_NUM_OSD	2
 
 #define T7_NUM_VID_CLKS	5
 
diff --git a/drivers/gpu/drm/meson/meson_t7_drv.c b/drivers/gpu/drm/meson/meson_t7_drv.c
index c55f32c646d4..6d418046b0c1 100644
--- a/drivers/gpu/drm/meson/meson_t7_drv.c
+++ b/drivers/gpu/drm/meson/meson_t7_drv.c
@@ -58,6 +58,8 @@
 #define OSD_BLEND_HOLD_LINES(n)		((u32)(n) << 29)
 #define OSD_BLEND_SCOPE_NONE		0xffffffff
 
+#define T7_CURSOR_SIZE			256
+
 #define VENC_INTCTRL_ENCP_VSYNC_EN	BIT(9)
 
 #define OSD1_HDR2_TOP_EN		BIT(13)
@@ -107,7 +109,27 @@ static const struct t7_osd t7_osd1 = {
 	.id = 0,
 };
 
-static const struct t7_osd *const t7_osds[T7_NUM_OSD] = { &t7_osd1 };
+static const struct t7_osd t7_osd2 = {
+	.ctrl_stat = VIU_OSD2_CTRL_STAT,
+	.ctrl_stat2 = VIU_OSD2_CTRL_STAT2,
+	.blk0_cfg_w0 = VIU_OSD2_BLK0_CFG_W0,
+	.blk0_cfg_w1 = VIU_OSD2_BLK0_CFG_W1,
+	.blk0_cfg_w2 = VIU_OSD2_BLK0_CFG_W2,
+	.blk0_cfg_w3 = VIU_OSD2_BLK0_CFG_W3,
+	.blk0_cfg_w4 = VIU_OSD2_BLK0_CFG_W4,
+	.blk1_cfg_w4 = VIU_OSD2_BLK1_CFG_W4,
+	.blk2_cfg_w4 = VIU_OSD2_BLK2_CFG_W4,
+	.fifo_ctrl_stat = VIU_OSD2_FIFO_CTRL_STAT,
+	.mali_unpack_ctrl = VIU_OSD2_MALI_UNPACK_CTRL,
+	.dimm_ctrl = VIU_OSD2_DIMM_CTRL,
+	.wrap = VPP_WRAP_OSD2_MATRIX,
+	.scope_h = VIU_OSD_BLEND_DIN1_SCOPE_H,
+	.scope_v = VIU_OSD_BLEND_DIN1_SCOPE_V,
+	.din = 1,
+	.id = 1,
+};
+
+static const struct t7_osd *const t7_osds[T7_NUM_OSD] = { &t7_osd1, &t7_osd2 };
 
 static void t7_osd_disable(struct meson_t7_drm *t7, const struct t7_osd *osd)
 {
@@ -265,7 +287,9 @@ static void t7_vpp_init(struct meson_t7_drm *t7)
 	t7_vpu_bits(t7, MALI_AFBCD2_TOP_CTRL, 0, 20, 1);
 
 	t7_vpu_bits(t7, VPP_OSD1_SCALE_CTRL, 2, 0, 3);
+	t7_vpu_bits(t7, VPP_OSD2_SCALE_CTRL, 3, 0, 3);
 	t7_vpu_write(t7, T7_VPP_OSD_SC_CTRL0, 0);
+	t7_vpu_write(t7, T7_OSD2_SC_CTRL0, 0);
 
 	t7_osd1_hdr2_bypass(t7);
 	t7_osd_matrix_set(t7, false);
@@ -280,10 +304,11 @@ static void t7_vpp_init(struct meson_t7_drm *t7)
 	t7_vpu_write(t7, VIU_OSD_BLEND_CTRL,
 		     OSD_BLEND_HOLD_LINES(4) | OSD_BLEND2_PREMULT |
 		     OSD_BLEND_DIN_MUX(0, 1) |
-		     OSD_BLEND_DIN_MUX(1, OSD_BLEND_DIN_NONE) |
+		     OSD_BLEND_DIN_MUX(1, 2) |
 		     OSD_BLEND_DIN_MUX(2, OSD_BLEND_DIN_NONE) |
 		     OSD_BLEND_DIN_MUX(3, OSD_BLEND_DIN_NONE));
 	t7_osd_disable(t7, &t7_osd1);
+	t7_osd_disable(t7, &t7_osd2);
 	t7_vpu_write(t7, VIU_OSD_BLEND_DUMMY_DATA0, 0);
 	t7_vpu_write(t7, VIU_OSD_BLEND_DUMMY_ALPHA, 0);
 
@@ -327,6 +352,7 @@ static int t7_plane_atomic_check(struct drm_plane *plane,
 				 struct drm_atomic_commit *state)
 {
 	struct drm_plane_state *ps = drm_atomic_get_new_plane_state(state, plane);
+	bool cursor = plane->type == DRM_PLANE_TYPE_CURSOR;
 	struct drm_crtc_state *cs = NULL;
 	int ret;
 
@@ -334,8 +360,7 @@ static int t7_plane_atomic_check(struct drm_plane *plane,
 		cs = drm_atomic_get_new_crtc_state(state, ps->crtc);
 
 	ret = drm_atomic_helper_check_plane_state(ps, cs, DRM_PLANE_NO_SCALING,
-						  DRM_PLANE_NO_SCALING, false,
-						  true);
+						  DRM_PLANE_NO_SCALING, cursor, true);
 	if (ret || !ps->visible)
 		return ret;
 
@@ -343,6 +368,10 @@ static int t7_plane_atomic_check(struct drm_plane *plane,
 	if (ps->fb->offsets[0] & 0xf || ps->fb->pitches[0] & 0xf)
 		return -EINVAL;
 
+	if (cursor && (drm_rect_width(&ps->src) >> 16 > T7_CURSOR_SIZE ||
+		       drm_rect_height(&ps->src) >> 16 > T7_CURSOR_SIZE))
+		return -EINVAL;
+
 	return 0;
 }
 
@@ -544,6 +573,7 @@ static void t7_crtc_atomic_disable(struct drm_crtc *crtc,
 
 	drm_crtc_vblank_off(crtc);
 
+	t7_osd_disable(t7, &t7_osd2);
 	t7_osd_disable(t7, &t7_osd1);
 	t7_vpu_write(t7, VPU_HDMI_SETTING, 0);
 	t7_vpu_write(t7, ENCP_VIDEO_EN, 0);
@@ -588,8 +618,16 @@ static void t7_crtc_atomic_flush(struct drm_crtc *crtc,
 		drm_crtc_vblank_put(crtc);
 	t7->vbl_held = true;
 
-	if (event)
+	/*
+	 * A legacy cursor update does not wait for the previous flip, so an
+	 * older event can still be pending here. Its frame is replaced by
+	 * this one, so complete it now.
+	 */
+	if (event) {
+		if (t7->event)
+			drm_crtc_send_vblank_event(crtc, t7->event);
 		t7->event = event;
+	}
 	spin_unlock_irq(&crtc->dev->event_lock);
 }
 
@@ -893,7 +931,7 @@ static struct drm_plane *t7_plane_create(struct meson_t7_drm *t7,
 static int t7_kms_init(struct meson_t7_drm *t7)
 {
 	struct drm_device *drm = &t7->drm;
-	struct drm_plane *primary;
+	struct drm_plane *primary, *cursor;
 	int ret;
 
 	ret = drmm_mode_config_init(drm);
@@ -904,6 +942,8 @@ static int t7_kms_init(struct meson_t7_drm *t7)
 	drm->mode_config.min_height = 64;
 	drm->mode_config.max_width = 4096;
 	drm->mode_config.max_height = 4096;
+	drm->mode_config.cursor_width = T7_CURSOR_SIZE;
+	drm->mode_config.cursor_height = T7_CURSOR_SIZE;
 	drm->mode_config.funcs = &t7_mode_config_funcs;
 	drm->mode_config.helper_private = &t7_mode_config_helpers;
 
@@ -913,7 +953,14 @@ static int t7_kms_init(struct meson_t7_drm *t7)
 	if (IS_ERR(primary))
 		return PTR_ERR(primary);
 
-	ret = drmm_crtc_init_with_planes(drm, &t7->crtc, primary, NULL,
+	cursor = t7_plane_create(t7, &t7_osd2, DRM_PLANE_TYPE_CURSOR,
+				 BIT(DRM_MODE_BLEND_PIXEL_NONE) |
+				 BIT(DRM_MODE_BLEND_PREMULTI) |
+				 BIT(DRM_MODE_BLEND_COVERAGE));
+	if (IS_ERR(cursor))
+		return PTR_ERR(cursor);
+
+	ret = drmm_crtc_init_with_planes(drm, &t7->crtc, primary, cursor,
 					 &t7_crtc_funcs, "venc0");
 	if (ret)
 		return ret;
-- 
2.56.1


