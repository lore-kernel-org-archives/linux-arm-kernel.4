Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 913FE606A32F
	for <linux-arm-kernel@archiver.kernel.org>; Sat, 19 Dec 2026 07:35:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=D/6lA2Dq;
	dkim=pass (1024-bit key) header.d=airkyi.com header.i=@airkyi.com header.a=rsa-sha256 header.s=altu2504 header.b=kCorMffT
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=uI3wKwqQkTtpgDKPqsK8Wj8gIJsnq7k/OV/KKZHFQRw=; b=D/6lA2Dq+vhK9g
	3FUPfhGjE3p+WA0Fs1bwHlRVLqy8R3xHVLWJB+/lI9kVnpd2zVPBHqum65Ixm9eYuNj+PhPEBbPbu
	oLBKGVG5Lk6XfmAy46hHdMGvISPiAXkvDDPhmbPiNq2VsDP+ab5i6IfMk6UCTVc1uGZG6hwFJph09
	BxOkcxhAOOBDM3wScMDUVvXw4JwVVzqP23OSd9Sq5tzPBlSGzOZzWeyNma5kQP+0YjuOBnkM2e607
	/JLLUbhw5d2iXsc3JxQY5TD3zNwr1Yt4Q9dM7CpWNWPE/J2c+4oLJ8vIX9NspMzMgWBeS2fKejf9A
	nbS9oSVS0hXUJeOO2lkA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeoyA-00000004IjK-1gVe;
	Sat, 19 Dec 2026 07:35:06 +0000
Received: from smtpbguseast1.qq.com ([54.204.34.129])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeoxy-00000004IWU-17tC;
	Sat, 19 Dec 2026 07:34:56 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=airkyi.com;
	s=altu2504; t=1797665624;
	bh=uI3wKwqQkTtpgDKPqsK8Wj8gIJsnq7k/OV/KKZHFQRw=;
	h=From:Date:Subject:MIME-Version:Message-Id:To;
	b=kCorMffTs7degp+1FwLEFm6tbT4efM1aPXapSvWlury3axEpzrjaCd+MyRKMWXGLe
	 7TdJT/Ye8Vbt26m8d0qI2y7kW9lHfcVO+VoX9OhsbFCTpUq5Kte7YCnn+5Fj5ka3LK
	 5KwSAGbmmb6DKIPOOhO/uQh4q6BHQ9oiQXzAZ92A=
X-QQ-mid: esmtpgz14t1797665622td214f0a8
X-QQ-Originating-IP: kyXoeUgfJBrOSjmpWZuw1BR0TVBGEAOgWkDCRC02Aqs=
Received: from [127.0.1.1] ( [61.154.14.86])
	by bizesmtp.qq.com (ESMTP) with 
	id ; Sat, 19 Dec 2026 15:33:39 +0800 (CST)
X-QQ-SSF: 0000000000000000000000000000000
X-QQ-GoodBg: 0
X-BIZMAIL-ID: 3758991930617527627
From: Chaoyi Chen <kernel@airkyi.com>
Date: Sat, 19 Dec 2026 15:33:21 +0800
Subject: [PATCH v2 3/3] drm/rockchip: vop2: Check dclk rate in
 vop2_crtc_atomic_check()
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261219-vop2-check-dclk-v2-3-9b60655e3cd6@rock-chips.com>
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
X-QQ-XMAILINFO: MKBlamCdrQXMywTJ0HbWMeg1KP8iH8bWQBmsmhY5g2XLzq/WSo+hg9r8
	uXwoUkvMoKk83EGVPGONP9o2yeCFvG0nQvJ5DdpEFzfCjoi4xj/KdlT/rwCN7p+HjtbGhXR
	nS/l6do+DYhPCdV8f1J9MVh1gImoNZnW1mCzgFfgH4bECX5ZWLYp3Mb1xXKG6GV5EAJiu/m
	i9s/6X1tpFqEIiXMgmwWlJvzrPo6HTHrPHZaFFVAn5QSQ6FLPailhipY8xG+8pdLRCB26xo
	QFtqMyLiLiT8CoHdKBvVKw3TH35/wwmFweb1Js9lPZkXTEMdrk4TX+pNNAqOqqgTmQEF5un
	nOiiEKwEBb0lTIpRpbzORAfHlQF3fC4/wt6EVBQgtOhBipgSzNNu3+PoZLBYsZyPEQ75W2Q
	bmx9x1Y6xt3kNEibCn7HPmHfEJzqSwESkpQd9KfJAjsNeBK2auLWVPLhgvpt1Wb9OMSgngQ
	ooH7bIyy9zzsWl4aGZ7NipW21QHpVtmewnJclhwmme1tZZEhgqUXXoE5jLyjicGzY+Yrt4j
	Jo5cC0yPB70Fxdu1S8XPAFOVyDNERY8+++DrMMdLodY0IQSk2a2VqqCPrdFzZUaVnM2rZjw
	uOH9JFUcfDUqVUqkKmI+xY04Z1z934ewj+DdCI/tZ6wVWt8xyXpSXsLsTsFv2KKFA3UNely
	sbKiIkot2Pct19kp1GPyeBkwoieC1P3TFyWWGlnorjnQV5/uXpSoE2cgHHMmwuYgGS1c8tX
	0IDNsdvHiuIznuPSR4SAy3rgPtnmHIqcWMN/aTmxdiPJYHvDDe8mk19FbQcDdpeO2kJvlaP
	A5EWz92DzOJVRtl65Bu8Kb2T5xsy3noBnvBu/0sAN24sGbvreGGyiZ3Z9JrMvtkLzygZeAR
	5FLiZYndei7ef8kJRcorJ6AGxtk8ePl/enft4BRKdGYN4RdCLVAJgEyoIv/Pht1LSdG3iIo
	yJJO33LhpLy7uYAMkRLMd0rOA/XbAKU6mY4HD72FY38dlgKDkjS6AIifQfNwsOHMAg+IXK5
	b9I0mrMcNtKsJw2dY+oPNtxGRkHPY=
X-QQ-XMRINFO: NyFYKkN4Ny6FuXrnB5Ye7Aabb3ujjtK+gg==
X-QQ-RECHKSPAM: 0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261218_233454_806017_CBB127F9 
X-CRM114-Status: GOOD (  13.72  )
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

HDMI and DP generally require an accurate pixel clock, otherwise it
may cause display glitches.

Let's check it in vop2_crtc_atomic_check().

Signed-off-by: Chaoyi Chen <chaoyi.chen@rock-chips.com>
---
Changes in v2:
- Relax the frequency tolerance to 0.5%(Alexey).
- Try to get real frequency of dclk(sashiko).
- Use drm_dbg() instead of drm_warn()(sashiko).
---
 drivers/gpu/drm/rockchip/rockchip_drm_vop2.c | 59 ++++++++++++++++++++++++++++
 1 file changed, 59 insertions(+)

diff --git a/drivers/gpu/drm/rockchip/rockchip_drm_vop2.c b/drivers/gpu/drm/rockchip/rockchip_drm_vop2.c
index c7e68981707d..75389b190af5 100644
--- a/drivers/gpu/drm/rockchip/rockchip_drm_vop2.c
+++ b/drivers/gpu/drm/rockchip/rockchip_drm_vop2.c
@@ -2065,6 +2065,61 @@ static int vop2_crtc_atomic_check_gamma(struct vop2_video_port *vp,
 	return 0;
 }
 
+static int vop2_crtc_atomic_check_dclk(struct vop2_video_port *vp,
+				       struct drm_crtc *crtc,
+				       struct drm_atomic_commit *state,
+				       struct drm_crtc_state *crtc_state)
+{
+	struct vop2 *vop2 = vp->vop2;
+	struct rockchip_crtc_state *vcstate = to_rockchip_crtc_state(crtc_state);
+	struct drm_encoder *encoder;
+	long request_rate = 0, round_rate;
+
+	if (!crtc_state->enable || !drm_atomic_crtc_needs_modeset(crtc_state))
+		return 0;
+
+	if (vcstate->output_type != DRM_MODE_CONNECTOR_HDMIA &&
+	    vcstate->output_type != DRM_MODE_CONNECTOR_DisplayPort)
+		return 0;
+
+	/*
+	 * When the HDMI PLL is available, we assumed that any frequencies can be obtained.
+	 * Otherwise, use the system CRU and check if the frequency is available.
+	 */
+	if (vop2->pll_hdmiphy0 || vop2->pll_hdmiphy1) {
+		struct clk *pll_hdmiphy;
+
+		pll_hdmiphy = vop2_hdmi_phy_get_parent(vop2, crtc, state, crtc_state);
+		if (pll_hdmiphy)
+			return 0;
+	}
+
+	drm_for_each_encoder_mask(encoder, crtc->dev, crtc_state->encoder_mask) {
+		struct rockchip_encoder *rkencoder = to_rockchip_encoder(encoder);
+
+		request_rate = vop2->ops->get_dclk_rate(vp, rkencoder->crtc_endpoint_id,
+							crtc_state);
+	}
+
+	if (crtc_state->adjusted_mode.flags & DRM_MODE_FLAG_DBLCLK)
+		request_rate *= 2;
+
+	if (!request_rate)
+		return -EINVAL;
+
+	round_rate = clk_round_rate(vp->dclk, request_rate);
+	if (round_rate < 0)
+		return -EINVAL;
+	if (abs(round_rate - request_rate) > request_rate / 200) {
+		drm_dbg(vp->vop2->drm,
+			"round rate %ld differs from request rate %ld by more than 0.5%%\n",
+			round_rate, request_rate);
+		return -EINVAL;
+	}
+
+	return 0;
+}
+
 static int vop2_crtc_atomic_check(struct drm_crtc *crtc,
 				  struct drm_atomic_commit *state)
 {
@@ -2074,6 +2129,10 @@ static int vop2_crtc_atomic_check(struct drm_crtc *crtc,
 	struct drm_crtc_state *crtc_state = drm_atomic_get_new_crtc_state(state, crtc);
 	int ret;
 
+	ret = vop2_crtc_atomic_check_dclk(vp, crtc, state, crtc_state);
+	if (ret)
+		return ret;
+
 	ret = vop2_crtc_atomic_check_gamma(vp, crtc, state, crtc_state);
 	if (ret)
 		return ret;

-- 
2.53.0


