Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C4DB3606A331
	for <linux-arm-kernel@archiver.kernel.org>; Sat, 19 Dec 2026 07:35:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=M3VPIu2L;
	dkim=pass (1024-bit key) header.d=airkyi.com header.i=@airkyi.com header.a=rsa-sha256 header.s=altu2504 header.b=TTtAIJ11
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=PdkfIY1kMlqwsgLUslO0/HgNiMX14nCHDfnEmmHeoxU=; b=M3VPIu2LatvGEq
	WDh7EV3SLq+10FT5PeNo5m0CVHLVEZPRq1ocEOquE6PiXqdBoeoLIGdGwAxLbiiAOfoYevvJQBVP+
	m2T+Ow4xPpvTYU0ucLThR5u7QsQ9eVF8WyEJsXS1faslO7V/6SU+PHm8CfeBVwk3m/vxBLuEJlc3f
	LKuHdUpHVnsqjG5XTBKTwcbkv2/ZNYPtKuAUaAMIuNDf6f1b1YoAhUv0osEOMQ/DPISJp7u7CDKzR
	KaEL2gK0/EEsvR/EjteQzVAbtjOWS3sFzmJoEdDaf4QDjrSFxz7ueXFwXvY/FAXKNub9rzG2BGaNJ
	i4UVWGM0mbTAekxRtanw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeoxz-00000004Id5-3bek;
	Sat, 19 Dec 2026 07:34:56 +0000
Received: from smtpbguseast2.qq.com ([54.204.34.130])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeoxg-00000004IS2-10fT;
	Sat, 19 Dec 2026 07:34:38 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=airkyi.com;
	s=altu2504; t=1797665619;
	bh=PdkfIY1kMlqwsgLUslO0/HgNiMX14nCHDfnEmmHeoxU=;
	h=From:Date:Subject:MIME-Version:Message-Id:To;
	b=TTtAIJ11kh8fdO7dVZJdmQWf+X8gchI9URI4jMg0qviJN+Q+cF/EpTV3fEtFNHwrY
	 CyVIZsSt9OGYlwFE8iJezh5PQjTMGndiTd8dBqfesBb696BQiaiXymHkPUClLJss2w
	 90pS3FFzm4hTUN2gdyLKHEULpXqSgulfEvm6nA4M=
X-QQ-mid: esmtpgz14t1797665618t453c0d11
X-QQ-Originating-IP: GP+j4eBuccTMy91WAn4wUi/rZ0Ky5BEgJltpJdmM+FY=
Received: from [127.0.1.1] ( [61.154.14.86])
	by bizesmtp.qq.com (ESMTP) with 
	id ; Sat, 19 Dec 2026 15:33:35 +0800 (CST)
X-QQ-SSF: 0000000000000000000000000000000
X-QQ-GoodBg: 0
X-BIZMAIL-ID: 107725859893002837
From: Chaoyi Chen <kernel@airkyi.com>
Date: Sat, 19 Dec 2026 15:33:20 +0800
Subject: [PATCH v2 2/3] drm/rockchip: vop2: Extract HDMI PHY PLL parent
 selection helper
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261219-vop2-check-dclk-v2-2-9b60655e3cd6@rock-chips.com>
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
X-QQ-XMAILINFO: Mom5ezI3X1cDYwNGaWjUmIICh7SsWHLe0KWyHqJX5+maLEIXSkLU7sfE
	YH0ErbqB7l/jXb9rQmvr4h0aWCJTwMw7uqVOKX5kSVgXhgrYT7v3jJGX4E/kTqzEeAMPPF7
	hLkwdZC0qLr74zoyWqHjS3XF9Iq9SO2SKtP/yTX3WWyPnxHy2N9GX91o7EclfxZaryAR7ET
	ZR7fwEOATFXoUmJGX9DRYL5bEJrTHNEnhI1YGQlnKX7CN3m78LaFhKTe80uIbn42W7V8/Gw
	fCHSvXISiRPaAychqo7YxuNIwj2ARzfAxpdw206weEOSWpv7XqNSa29mAwzAer45mvqs7Ho
	LjtEFZFmjYt03A0k9EcEpUqNCaUUz175XQMff21HKywz3vMEdaJ3n9j3sJoA2oJlFt1D7cb
	m7XV34WGd8jjmrO0IzxoHxpACsxJDteXSgZKEhRSb6Ui9yXWzg9l7buThTrktJnyI0N5TbR
	Lq4rUi0MRt+L+4Y2aGmvt3Dn8z4onJVoLM2BUMSdA0TaQlBm7ZNjRomLb0jy0FO0ZkZszfT
	QckJzTMaAKZjQDXY20ahLepAYWE9jlnOhNvhydTMIoKWtqI45Py5UmIwTPq27xcHsy42SO9
	Xs7EayAhoJOBampjucx8/yN0SzzNTzC2H5/ZNc6RLwiud93aUxZGWYU3Q6ma5vBqiIZTwLt
	fBVU/7LHofnhXTj0Qpk0KoZEPHTC3kApnv42JhMqb/RGwqoEAXxZ5Lebga3Oi+aRa0tXhuX
	cpAObac+nmbCvf65VQMBc9w+YJ9atdrVy11t1eWwlfuwILvNcLper0AQ6WnIElGG1AzeSLS
	1Jj7dJNq1ClFqgqFCVlhgFc1jrefbH6GKXbdDAO0pAkkxCDUuoZP6CccKcaOVLPX/+jBSsb
	S6wxpSWs4ra27r+6veuULE8L2xpg/8i7QJ/L9LZu3QQGbK7TVM+/rr3FEcbEVLF2+u5mluf
	VPDMXHuM47J6m2NxO2P1izCJye9oWggM08NPpnChqwhvzP2kmtA9DWLmeHL7KvWhjCy0=
X-QQ-XMRINFO: NyFYKkN4Ny6FuXrnB5Ye7Aabb3ujjtK+gg==
X-QQ-RECHKSPAM: 0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261218_233436_805013_2B52FC02 
X-CRM114-Status: GOOD (  12.05  )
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

Move the HDMI PHY PLL parent selection out of vop2_crtc_atomic_enable()
into a helper for reuse.

Signed-off-by: Chaoyi Chen <chaoyi.chen@rock-chips.com>
---
 drivers/gpu/drm/rockchip/rockchip_drm_vop2.c | 44 ++++++++++++++++++----------
 1 file changed, 28 insertions(+), 16 deletions(-)

diff --git a/drivers/gpu/drm/rockchip/rockchip_drm_vop2.c b/drivers/gpu/drm/rockchip/rockchip_drm_vop2.c
index 76d151b8bc52..c7e68981707d 100644
--- a/drivers/gpu/drm/rockchip/rockchip_drm_vop2.c
+++ b/drivers/gpu/drm/rockchip/rockchip_drm_vop2.c
@@ -1816,6 +1816,33 @@ static bool vop2_hdmi_phy_pll_usable(struct drm_atomic_commit *state,
 	return rate && rate <= HDMI_2_0_TMDS_CHAR_RATE_MAX_HZ;
 }
 
+static inline struct clk *vop2_hdmi_phy_get_parent(struct vop2 *vop2,
+						   struct drm_crtc *crtc,
+						   struct drm_atomic_commit *state,
+						   struct drm_crtc_state *crtc_state)
+{
+	struct clk *pll_hdmiphy = NULL;
+	struct drm_encoder *encoder;
+
+	drm_for_each_encoder_mask(encoder, crtc->dev, crtc_state->encoder_mask) {
+		struct rockchip_encoder *rkencoder = to_rockchip_encoder(encoder);
+
+		if (rkencoder->crtc_endpoint_id == ROCKCHIP_VOP2_EP_HDMI0)
+			pll_hdmiphy = vop2->pll_hdmiphy0;
+		else if (rkencoder->crtc_endpoint_id == ROCKCHIP_VOP2_EP_HDMI1)
+			pll_hdmiphy = vop2->pll_hdmiphy1;
+		else
+			continue;
+
+		if (pll_hdmiphy && !vop2_hdmi_phy_pll_usable(state, encoder))
+			pll_hdmiphy = NULL;
+
+		break;
+	}
+
+	return pll_hdmiphy;
+}
+
 static void vop2_crtc_atomic_enable(struct drm_crtc *crtc,
 				    struct drm_atomic_commit *state)
 {
@@ -1972,22 +1999,7 @@ static void vop2_crtc_atomic_enable(struct drm_crtc *crtc,
 	if (vop2->pll_hdmiphy0 || vop2->pll_hdmiphy1) {
 		struct clk *pll_hdmiphy = NULL;
 
-		drm_for_each_encoder_mask(encoder, crtc->dev, crtc_state->encoder_mask) {
-			struct rockchip_encoder *rkencoder = to_rockchip_encoder(encoder);
-
-			if (rkencoder->crtc_endpoint_id == ROCKCHIP_VOP2_EP_HDMI0)
-				pll_hdmiphy = vop2->pll_hdmiphy0;
-			else if (rkencoder->crtc_endpoint_id == ROCKCHIP_VOP2_EP_HDMI1)
-				pll_hdmiphy = vop2->pll_hdmiphy1;
-			else
-				continue;
-
-			if (pll_hdmiphy && !vop2_hdmi_phy_pll_usable(state, encoder))
-				pll_hdmiphy = NULL;
-
-			break;
-		}
-
+		pll_hdmiphy = vop2_hdmi_phy_get_parent(vop2, crtc, state, crtc_state);
 		if (pll_hdmiphy) {
 			ret = clk_set_parent(vp->dclk, pll_hdmiphy);
 			if (ret < 0)

-- 
2.53.0


