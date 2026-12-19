Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 63B4A606A32F
	for <linux-arm-kernel@archiver.kernel.org>; Sat, 19 Dec 2026 07:34:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=HoQUpF3R;
	dkim=pass (1024-bit key) header.d=airkyi.com header.i=@airkyi.com header.a=rsa-sha256 header.s=altu2504 header.b=pkZ2uSKR
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=+kBPSpnbw2Ve2cLbMTaJV78grfnABneGKpCee2UPmlo=; b=HoQUpF3RbK3s45
	zaxaAfW4+pvUapdishEC+LszURUTtwSuAi3eF64LmRy3qIJNFKfVnLKBSkVY4kpRDI6WsnU+49L/5
	INs6tZ4fZLwBkEJqd1N1xLXXQ+uIiU8GN7rCOI4Ada5rofD2ckk4g/+UEUs0KqbkII84A3URDdYtW
	DSYe+X31TKW0nCDae2Iyq9BZNNJakG8PiKFBR7sttqqh4wWCde9yVedizVhwVCU0pQjNm3/B6Vhye
	xP/4664QFV81j6ykRwX0FtP49EAxlRhNK0jOx9EBzY7c4FyjmLIezn+CodVH42yrLbvVpefdWSAed
	ThdYhGSZyYClIt2g6srA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeoxp-00000004IXl-125g;
	Sat, 19 Dec 2026 07:34:45 +0000
Received: from smtpbgau1.qq.com ([54.206.16.166])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeoxd-00000004IRg-0HDQ;
	Sat, 19 Dec 2026 07:34:37 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=airkyi.com;
	s=altu2504; t=1797665615;
	bh=+kBPSpnbw2Ve2cLbMTaJV78grfnABneGKpCee2UPmlo=;
	h=From:Date:Subject:MIME-Version:Message-Id:To;
	b=pkZ2uSKRaCOEN/GM+fH28sVQ02DlcwXer4dGXp3lZ1qEGjvW7QUkqB23DaUsiXQ+J
	 DUOHh7t7YyoW9GoQ+bBjuEw5eiPKq417lPCLpSkXfck8xb8nldAcitS3ZNnpUR/IQJ
	 BrCCCMHRpZ+H/eezpjYyKC0mdH6NFWkkwkJbxDeM=
X-QQ-mid: esmtpgz14t1797665613t85104d22
X-QQ-Originating-IP: WT+0qSWUrINjyRcNnGaGO/IMNVA5yoghTojiW7z1IMQ=
Received: from [127.0.1.1] ( [61.154.14.86])
	by bizesmtp.qq.com (ESMTP) with 
	id ; Sat, 19 Dec 2026 15:33:30 +0800 (CST)
X-QQ-SSF: 0000000000000000000000000000000
X-QQ-GoodBg: 0
X-BIZMAIL-ID: 9703988708329390815
From: Chaoyi Chen <kernel@airkyi.com>
Date: Sat, 19 Dec 2026 15:33:19 +0800
Subject: [PATCH v2 1/3] drm/rockchip: vop2: Add get_dclk_rate callback
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261219-vop2-check-dclk-v2-1-9b60655e3cd6@rock-chips.com>
References: <20261219-vop2-check-dclk-v2-0-9b60655e3cd6@rock-chips.com>
In-Reply-To: <20261219-vop2-check-dclk-v2-0-9b60655e3cd6@rock-chips.com>
To: Sandy Huang <hjc@rock-chips.com>, 
 =?utf-8?q?Heiko_St=C3=BCbner?= <heiko@sntech.de>, 
 Andy Yan <andyshrk@163.com>, Damon Ding <damon.ding@rock-chips.com>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>
Cc: Alexey Charkov <alchark@flipper.net>, dri-devel@lists.freedesktop.org, 
 linux-rockchip@lists.infradead.org, linux-arm-kernel@lists.infradead.org, 
 linux-kernel@vger.kernel.org, Chaoyi Chen <chaoyi.chen@rock-chips.com>
X-Mailer: b4 0.16.0
X-QQ-SENDSIZE: 520
Feedback-ID: esmtpgz:airkyi.com:qybglogicsvrgz:qybglogicsvrgz6b-0
X-QQ-XMAILINFO: MYha8DeKTomktQn8RS/SIZw1MguehKStxF0SMuBYx8yYN1bKqN7SHoOp
	sqsCs7Hy6yNgm2OgBWTJm4nu4MQZfyswhop7MHTEgadV8rYEGNHR3oP0sCeUht+h+Jv4Aru
	+AoLH/lXumQCN2gEB7k5JZmsukWbBWHxygRl4QyWZ0dznev/XkQHfZVlZ0tj8R7cKfLpmIE
	GU09hu8tWdR6DDYbPih2oqIyjCYLVlYeUcBQYsqpdBQHTEgyj56wDJXJb3iLRY+JFCNs5i8
	GwVy9XtSmwNr/bggcKIcEV+ZQ9u9ldzatMZ+ix4ZRIH4zP3HC3ziiiJed0KO6JCCHh1hZ5S
	Do6c/i5ZMcp81lNxor4Qq2wc33SB/LGHlXOuFIr76Y2ydEkWeHUfH6qnGWKFpYGFIolIGOo
	K0x3lgXBavdaoG1I2CZiTzRS3R303eHM5C78t2BndpqjdNnRtlo52NLDaT6T7FaY6/6VKyP
	JUwx2AgHW/MwEf4fo7mMVqefkJbX3gELH84maRlrWTBupNksvm08Du6YHgCp3JuDoJPNTlV
	64fhqeT6EmkqMDTT/Brg1hWa3Bli6EFdicnOxMYbBvaYgqloOH6izrM8sMKcy8coAbz91BK
	v+/55A0SpneFdc9YgXMVPsHl0T/6qLt/IXpMvfjiofvNVYeFPXhxpb7vSZXVIhA6F7asKTH
	vZHCnHXalS87OEtW/PTxjsgQqTNfkcAHNdJjxFowhbsnuucYL321AH21IKC/b8x0m2K916L
	rmUyDV9EnbF80Rje17DErZUQm/xlnetisoSe+PxCw0Ou9gmJj2Nv3MZTBzOtMm9sAllHLjB
	M9XDD7j3ttbmJJOOBpJ/aovkfPbjru3Vnt5iPHM3YJJDM089XhuY3yG+r1B+6pKgC+TxrsA
	28aO+xf6sA0wjtq/CcQk2D4VWKcrrZu5FZwLDatvBPkTUV0GYibMyS54eyZZaFVgmn5Hd0Q
	d23Qt9Y0AGda8xHwPbzLqqdvzQBNjArNphT4=
X-QQ-XMRINFO: NS+P29fieYNwqS3WCnRCOn9D1NpZuCnCRA==
X-QQ-RECHKSPAM: 0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261218_233433_576626_C440079E 
X-CRM114-Status: GOOD (  13.52  )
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
X-Spam-Status: No, score=-20.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Chaoyi Chen <chaoyi.chen@rock-chips.com>

Add a get_dclk_rate() operation so each VOP2 variant can calculate
its dclk rate separately from setup_intf_mux().

Signed-off-by: Chaoyi Chen <chaoyi.chen@rock-chips.com>
---
 drivers/gpu/drm/rockchip/rockchip_drm_vop2.h |  2 ++
 drivers/gpu/drm/rockchip/rockchip_vop2_reg.c | 44 ++++++++++++++++++++++++----
 2 files changed, 41 insertions(+), 5 deletions(-)

diff --git a/drivers/gpu/drm/rockchip/rockchip_drm_vop2.h b/drivers/gpu/drm/rockchip/rockchip_drm_vop2.h
index 1c2d7d97a6c2..a2909896ab28 100644
--- a/drivers/gpu/drm/rockchip/rockchip_drm_vop2.h
+++ b/drivers/gpu/drm/rockchip/rockchip_drm_vop2.h
@@ -270,6 +270,8 @@ struct vop2_video_port {
  * implement the proper behaviour of different variants.
  */
 struct vop2_ops {
+	unsigned long (*get_dclk_rate)(struct vop2_video_port *vp, int ep_id,
+				       struct drm_crtc_state *crtc_state);
 	unsigned long (*setup_intf_mux)(struct vop2_video_port *vp, int ep_id, u32 polflags);
 	void (*setup_bg_dly)(struct vop2_video_port *vp);
 	void (*setup_overlay)(struct vop2_video_port *vp);
diff --git a/drivers/gpu/drm/rockchip/rockchip_vop2_reg.c b/drivers/gpu/drm/rockchip/rockchip_vop2_reg.c
index c44648e1bc0d..d17bfa54b516 100644
--- a/drivers/gpu/drm/rockchip/rockchip_vop2_reg.c
+++ b/drivers/gpu/drm/rockchip/rockchip_vop2_reg.c
@@ -1564,13 +1564,13 @@ static unsigned long rk3588_calc_dclk(unsigned long child_clk, unsigned long max
  * DSI: mipi_pixclk <= dclk_out <= dclk_core
  */
 static unsigned long rk3588_calc_cru_cfg(struct vop2_video_port *vp, int id,
+					 struct drm_crtc_state *crtc_state,
 					 int *dclk_core_div, int *dclk_out_div,
 					 int *if_pixclk_div, int *if_dclk_div)
 {
 	struct vop2 *vop2 = vp->vop2;
-	struct drm_crtc *crtc = &vp->crtc;
-	struct drm_display_mode *adjusted_mode = &crtc->state->adjusted_mode;
-	struct rockchip_crtc_state *vcstate = to_rockchip_crtc_state(crtc->state);
+	struct drm_display_mode *adjusted_mode = &crtc_state->adjusted_mode;
+	struct rockchip_crtc_state *vcstate = to_rockchip_crtc_state(crtc_state);
 	int output_mode = vcstate->output_mode;
 	unsigned long v_pixclk = adjusted_mode->crtc_clock * 1000LL; /* video timing pixclk */
 	unsigned long dclk_core_rate = v_pixclk >> 2;
@@ -1692,8 +1692,8 @@ static unsigned long rk3588_set_intf_mux(struct vop2_video_port *vp, int id, u32
 	unsigned long clock;
 	u32 die, dip, div, vp_clk_div, val;
 
-	clock = rk3588_calc_cru_cfg(vp, id, &dclk_core_div, &dclk_out_div,
-				    &if_pixclk_div, &if_dclk_div);
+	clock = rk3588_calc_cru_cfg(vp, id, vp->crtc.state, &dclk_core_div,
+				    &dclk_out_div, &if_pixclk_div, &if_dclk_div);
 	if (!clock)
 		return 0;
 
@@ -2483,19 +2483,53 @@ static void rk3576_vop2_setup_bg_dly(struct vop2_video_port *vp)
 	vop2_vp_write(vp, RK3568_VP_PRE_SCAN_HTIMING, pre_scan_dly);
 }
 
+static unsigned long rk3568_get_dclk_rate(struct vop2_video_port *vp, int ep_id,
+					  struct drm_crtc_state *crtc_state)
+{
+	return crtc_state->adjusted_mode.crtc_clock * 1000LL;
+}
+
+static unsigned long rk3576_get_dclk_rate(struct vop2_video_port *vp, int ep_id,
+					  struct drm_crtc_state *crtc_state)
+{
+	struct drm_display_mode *adjusted_mode = &crtc_state->adjusted_mode;
+	struct rockchip_crtc_state *vcstate = to_rockchip_crtc_state(crtc_state);
+	int dclk_div;
+
+	if (vcstate->output_mode == ROCKCHIP_OUT_MODE_YUV420 ||
+	    adjusted_mode->crtc_clock > 600000)
+		dclk_div = 2;
+	else
+		dclk_div = 1;
+
+	return adjusted_mode->crtc_clock / dclk_div * 1000LL;
+}
+
+static unsigned long rk3588_get_dclk_rate(struct vop2_video_port *vp, int ep_id,
+					  struct drm_crtc_state *crtc_state)
+{
+	int dclk_core_div, dclk_out_div, if_pixclk_div, if_dclk_div;
+
+	return rk3588_calc_cru_cfg(vp, ep_id, crtc_state, &dclk_core_div,
+				   &dclk_out_div, &if_pixclk_div, &if_dclk_div);
+}
+
 static const struct vop2_ops rk3568_vop_ops = {
+	.get_dclk_rate = rk3568_get_dclk_rate,
 	.setup_intf_mux = rk3568_set_intf_mux,
 	.setup_bg_dly = rk3568_vop2_setup_bg_dly,
 	.setup_overlay = rk3568_vop2_setup_overlay,
 };
 
 static const struct vop2_ops rk3576_vop_ops = {
+	.get_dclk_rate = rk3576_get_dclk_rate,
 	.setup_intf_mux = rk3576_set_intf_mux,
 	.setup_bg_dly = rk3576_vop2_setup_bg_dly,
 	.setup_overlay = rk3576_vop2_setup_overlay,
 };
 
 static const struct vop2_ops rk3588_vop_ops = {
+	.get_dclk_rate = rk3588_get_dclk_rate,
 	.setup_intf_mux = rk3588_set_intf_mux,
 	.setup_bg_dly = rk3568_vop2_setup_bg_dly,
 	.setup_overlay = rk3568_vop2_setup_overlay,

-- 
2.53.0


