Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C1CF7606A336
	for <linux-arm-kernel@archiver.kernel.org>; Wed, 23 Dec 2026 12:39:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=vCxNYGCB;
	dkim=pass (2048-bit key) header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=mail header.b=VZCp+3XW
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=mGZFcfkXhHRHjhort/M8RrjtTeyg/mNgdg/gQo1w+l4=; b=vCxNYGCBeGhg5k
	TfyhGnyUS5vKMnooP5w3py9f9mzATYi4lPkC8mq0HGx3JzyfmYldylYlvZ5hGqJX2Hz7F1YtLLMjG
	A037LDCrnFm3KAI2EQgHvcgK3xRrG1VVWzAdKHrEhfjEHMNgJYOvNxZxwRSQoJ8ASFhq0uPYGD49d
	5QpX5kBksmPv01iSaWN2+yhHbITrbfj/j5tbW7Wq7Uy4hpd7xq7y6satDifef5diZSz8pNxiVLHrw
	qybxuS6qG5aXB8TdfKZuIRUlZfgE6UNOCyg/PkPr+T4ibfehGMgrl0SRsxsKHVWYLTQ2sCColfWR6
	BQmk3fTQ2WP2X0JhHJoA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgLdB-0000000DJAO-3syW;
	Wed, 23 Dec 2026 12:39:45 +0000
Received: from bali.collaboradmins.com ([2a01:4f8:201:9162::2])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgLcM-0000000DIMV-2oOT;
	Wed, 23 Dec 2026 12:38:57 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=collabora.com;
	s=mail; t=1798029532;
	bh=uvyCSE8bt1c2dJRM1B5JP+n20edqtV5Wy1qg6cxHbxU=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:From;
	b=VZCp+3XWAglY/21C2KFkAea7af0j7HgcNbZOdaoGIPs9jEFTjDwF6r6Zna+8yXReb
	 aDHj3UsviTRNIZqdMKZHOvp3j1To+SGkOG88GWQXEZjH6jTyf1xZomBo4ExtMpcPSt
	 BFPXzMnkzaqDx/pFh32OqozbaaMNn9TKekX37wa52ZeRoNotLgkzDuu2b8GsL5okKW
	 SiycUB8msvC5e4Wy6dz/b7oq12Dg14ooyaKZ8kexLFUMKEJA625Qw5SmkAIw3s+8sZ
	 phIUgNTmoBn6zc+XwPxZEI64ycJzEasL2wg92j19UM7Vqbq20GOrw0BfNYbdxkghpN
	 OPxnhtMCCxRhw==
Received: from localhost (unknown [100.64.0.241])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange secp256r1 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	(Authenticated sender: cristicc)
	by bali.collaboradmins.com (Postfix) with ESMTPSA id 79A8517E3CB4;
	Wed, 23 Dec 2026 13:38:52 +0100 (CET)
From: Cristian Ciocaltea <cristian.ciocaltea@collabora.com>
Date: Wed, 23 Dec 2026 14:38:42 +0200
Subject: [PATCH 14/27] drm/rockchip: vop2: Scale ACLK rate up for RK3588
 FRL display modes
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261223-hdmi21-frl-v1-14-ec4c74878c2e@collabora.com>
References: <20261223-hdmi21-frl-v1-0-ec4c74878c2e@collabora.com>
In-Reply-To: <20261223-hdmi21-frl-v1-0-ec4c74878c2e@collabora.com>
To: Helge Deller <deller@gmx.de>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 Andrzej Hajda <andrzej.hajda@intel.com>, 
 Neil Armstrong <neil.armstrong@linaro.org>, Robert Foss <rfoss@kernel.org>, 
 Laurent Pinchart <Laurent.pinchart@ideasonboard.com>, 
 Jonas Karlman <jonas@kwiboo.se>, Jernej Skrabec <jernej.skrabec@gmail.com>, 
 Luca Ceresoli <luca.ceresoli@bootlin.com>, Sandy Huang <hjc@rock-chips.com>, 
 =?utf-8?q?Heiko_St=C3=BCbner?= <heiko@sntech.de>, 
 Andy Yan <andyshrk@163.com>
Cc: kernel@collabora.com, linux-fbdev@vger.kernel.org, 
 dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org, 
 linux-rockchip@lists.infradead.org, linux-arm-kernel@lists.infradead.org
X-Mailer: b4 0.15.2
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261223_043854_891037_F62828D2 
X-CRM114-Status: GOOD (  16.33  )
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
X-Spam-Status: No, score=-20.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

At the default 500 MHz ACLK_VOP rate, the VOP2 AXI bus on RK3588 cannot
sustain the memory bandwidth required by high-resolution FRL modes (e.g.
4K@120Hz), leading to rendering artifacts and POST_BUF_EMPTY interrupt
errors.

Increase the ACLK_VOP rate to 750 MHz when any video port enters HDMI
2.1 FRL mode, and restore the default rate when the last FRL video port
is disabled.

In order for the FRL link state to be propagated from the HDMI encoder
into rockchip_crtc_state, introduce a new frl_enabled flag, to be set by
the encoder in a subsequent patch, and use a reference counter
(frl_vp_count) in struct vop2 to track how many video ports are driving
FRL outputs, so the rate boost is applied for the first FRL VP and
removed only after the last one goes idle.

Signed-off-by: Cristian Ciocaltea <cristian.ciocaltea@collabora.com>
---
 drivers/gpu/drm/rockchip/rockchip_drm_drv.h  |  1 +
 drivers/gpu/drm/rockchip/rockchip_drm_vop2.c | 47 ++++++++++++++++++++++++++++
 drivers/gpu/drm/rockchip/rockchip_drm_vop2.h |  3 ++
 3 files changed, 51 insertions(+)

diff --git a/drivers/gpu/drm/rockchip/rockchip_drm_drv.h b/drivers/gpu/drm/rockchip/rockchip_drm_drv.h
index 4705dc6b8bd7..49fb5064cd5c 100644
--- a/drivers/gpu/drm/rockchip/rockchip_drm_drv.h
+++ b/drivers/gpu/drm/rockchip/rockchip_drm_drv.h
@@ -57,6 +57,7 @@ struct rockchip_crtc_state {
 	u32 bus_format;
 	u32 bus_flags;
 	int color_space;
+	bool frl_enabled;
 };
 #define to_rockchip_crtc_state(s) \
 		container_of(s, struct rockchip_crtc_state, base)
diff --git a/drivers/gpu/drm/rockchip/rockchip_drm_vop2.c b/drivers/gpu/drm/rockchip/rockchip_drm_vop2.c
index 76d151b8bc52..d9dd3a1885ed 100644
--- a/drivers/gpu/drm/rockchip/rockchip_drm_vop2.c
+++ b/drivers/gpu/drm/rockchip/rockchip_drm_vop2.c
@@ -104,6 +104,8 @@ enum vop2_afbc_format {
 	VOP2_AFBC_FMT_INVALID = -1,
 };
 
+#define VOP2_ACLK_RATE_FRL		750000000UL
+
 /*
  * bus-format types.
  */
@@ -1045,6 +1047,43 @@ static bool vop2_gamma_lut_in_use(struct vop2 *vop2, struct vop2_video_port *vp)
 	return gamma_en_vp_id != nr_vps && gamma_en_vp_id != vp->id;
 }
 
+/*
+ * On RK3588, the default ACLK rate cannot sustain the memory bandwidth
+ * required by the high-resolution FRL modes, hence scale it up while any
+ * video port drives an FRL output.  Must be called with vop2_lock held.
+ */
+static void vop2_frl_aclk_get(struct vop2 *vop2,
+			      const struct rockchip_crtc_state *vcstate)
+{
+	int ret;
+
+	if (vop2->version != VOP_VERSION_RK3588 || !vcstate->frl_enabled)
+		return;
+
+	if (vop2->frl_vp_count++)
+		return;
+
+	ret = clk_set_rate(vop2->aclk, VOP2_ACLK_RATE_FRL);
+	if (ret)
+		drm_warn(vop2->drm, "failed to set aclk rate for FRL: %d\n", ret);
+}
+
+static void vop2_frl_aclk_put(struct vop2 *vop2,
+			      const struct rockchip_crtc_state *vcstate)
+{
+	int ret;
+
+	if (vop2->version != VOP_VERSION_RK3588 || !vcstate->frl_enabled)
+		return;
+
+	if (--vop2->frl_vp_count)
+		return;
+
+	ret = clk_set_rate(vop2->aclk, vop2->aclk_rate);
+	if (ret)
+		drm_warn(vop2->drm, "failed to restore aclk rate: %d\n", ret);
+}
+
 static void vop2_crtc_atomic_disable(struct drm_crtc *crtc,
 				     struct drm_atomic_commit *state)
 {
@@ -1088,6 +1127,8 @@ static void vop2_crtc_atomic_disable(struct drm_crtc *crtc,
 
 	clk_disable_unprepare(vp->dclk);
 
+	vop2_frl_aclk_put(vop2, to_rockchip_crtc_state(old_crtc_state));
+
 	vp->enabled = false;
 
 	vop2->enable_count--;
@@ -1867,6 +1908,8 @@ static void vop2_crtc_atomic_enable(struct drm_crtc *crtc,
 
 	vop2->enable_count++;
 
+	vop2_frl_aclk_get(vop2, vcstate);
+
 	vcstate->yuv_overlay = is_yuv_output(vcstate->bus_format);
 
 	vop2_crtc_enable_irq(vp, VP_INT_POST_BUF_EMPTY);
@@ -2018,6 +2061,8 @@ static void vop2_crtc_atomic_enable(struct drm_crtc *crtc,
 	return;
 
 err_put_enable_count:
+	vop2_frl_aclk_put(vop2, vcstate);
+
 	if (!--vop2->enable_count)
 		vop2_disable(vop2);
 
@@ -2965,6 +3010,8 @@ static int vop2_bind(struct device *dev, struct device *master, void *data)
 		return dev_err_probe(drm->dev, PTR_ERR(vop2->aclk),
 				     "failed to get aclk source\n");
 
+	vop2->aclk_rate = clk_get_rate(vop2->aclk);
+
 	vop2->pclk = devm_clk_get_optional(vop2->dev, "pclk_vop");
 	if (IS_ERR(vop2->pclk))
 		return dev_err_probe(drm->dev, PTR_ERR(vop2->pclk),
diff --git a/drivers/gpu/drm/rockchip/rockchip_drm_vop2.h b/drivers/gpu/drm/rockchip/rockchip_drm_vop2.h
index 1c2d7d97a6c2..d10eb5104676 100644
--- a/drivers/gpu/drm/rockchip/rockchip_drm_vop2.h
+++ b/drivers/gpu/drm/rockchip/rockchip_drm_vop2.h
@@ -333,8 +333,11 @@ struct vop2 {
 	 * we need a ref counter here.
 	 */
 	unsigned int enable_count;
+	unsigned int frl_vp_count;
 	struct clk *hclk;
 	struct clk *aclk;
+	/* Default ACLK rate, restored when no video port drives FRL */
+	unsigned long aclk_rate;
 	struct clk *pclk;
 	struct clk *pll_hdmiphy0;
 	struct clk *pll_hdmiphy1;

-- 
2.56.0


