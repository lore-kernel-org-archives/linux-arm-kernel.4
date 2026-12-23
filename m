Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 95A01606A338
	for <linux-arm-kernel@archiver.kernel.org>; Wed, 23 Dec 2026 12:39:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=WfgQ8OPS;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=casper.20170209 header.b=pBvI+qc0;
	dkim=pass (2048-bit key) header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=mail header.b=gq8+KRui
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=9//aJn0W2ZnVGvKWWIBLKTrNzcqtr8tUefzTJ6blU2g=; b=WfgQ8OPSobn9vf
	6fNv5gKyRqE2y6puW4yTgCScKGVtM3+/vvkqwkXzYvLI1lt4139+pfJ8/ahL51SZarsiP5bHu8gH3
	Yl+yMTXiUVxZhRqVaLtH9q0w0804hWzA/5Z7GT2xibBp8fbgqYplF5X6h/9RSMCO2F/KE+GLRB6L4
	84CMdhNY+JJC/zdFNB1L2krB1c19kJHNtRqXySBtIfGkVgxpJ6z3qhqEhcwy+bnlh3aEHysjC17ND
	1mVyNvGe18hJfY/gfCqfXPVpUqp4Yo4rPcHv4oA75vlzOMXUcURA/RxPo9eERzRLcEiByNMR4+N+Z
	6QmVmSD5l8u7YB0tG9ow==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgLdC-0000000DJCY-3kHO;
	Wed, 23 Dec 2026 12:39:46 +0000
Received: from casper.infradead.org ([2001:8b0:10b:1236::1])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgLcP-0000000DIPg-3sOI;
	Wed, 23 Dec 2026 12:38:57 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=casper.20170209; h=Cc:To:In-Reply-To:References:Message-Id
	:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:From:Sender
	:Reply-To:Content-ID:Content-Description;
	bh=9//aJn0W2ZnVGvKWWIBLKTrNzcqtr8tUefzTJ6blU2g=; b=pBvI+qc07il6Cqf85xr5FewH5F
	Z9b/qdChYci3yXx8MvMwzmg8SgZ/Yb+vTxIN+96RquuOzJNsumFJYr+Z5CP8YYGdOhqj14JWfa2p/
	AEe4MLAJjKi5Ib5moyvajmg5gFLSawGc9UNXJrTyVgvDf8k4YFoYVzqZ1oCzOnGj/osJ1X1ahGWoU
	Lev5UCxK9xTJPW7mM27WpojXQlutTxIJxZJz1n9LPvmCXIO2GSV1n/e51doJ95idspy/e+0bT3moQ
	zOdQLzOlJWQI0cF33eNVHJ+WuUQPA04MsgMzCYzbKQR7dgg4TnbACZIpcfNOJvy3bC+j8vKP4XUzl
	lHV9A35g==;
Received: from bali.collaboradmins.com ([2a01:4f8:201:9162::2])
	by casper.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgLcM-00000008Fqv-2M3k;
	Wed, 23 Dec 2026 12:38:56 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=collabora.com;
	s=mail; t=1798029533;
	bh=VQBOxPkvUjNCKzqTy8zIxiqpRq/asMaZTFzPnDNk3p0=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:From;
	b=gq8+KRuiNvS1fIUTGt2rL/ZDzt8Wlv7YNFltswtRYOnhKsUaVD3wZykL+52mlFES5
	 GegTATHXDpgxKibTbKR0sKvQ/syWniqbzUFGBcXhCBIdW3bmRzax91fxeBG70UWCyM
	 tob7G+kkB5hsTtnexYfXxU29PijHaLwflMAFmT/A95VjMOrYYaPGyxvjFQ4a+p8DQ4
	 7PF6dQuEcDD/RopjsGK6cC+jlRNPnNxTdGHOl6tYY0KhzSfpFJhPMBBF739uGl55DC
	 f+29mR60NEtd+XuzRstHcmS5Y9JdJHkC0a/fDesfjwwhqVT1f7L5mks61bYLhDeE7W
	 fPP/C1OIkuZ/g==
Received: from localhost (unknown [100.64.0.241])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange secp256r1 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	(Authenticated sender: cristicc)
	by bali.collaboradmins.com (Postfix) with ESMTPSA id 39B3317E3CB8;
	Wed, 23 Dec 2026 13:38:53 +0100 (CET)
From: Cristian Ciocaltea <cristian.ciocaltea@collabora.com>
Date: Wed, 23 Dec 2026 14:38:43 +0200
Subject: [PATCH 15/27] drm/rockchip: dw_hdmi_qp: Switch to .atomic_enable()
 encoder hook
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261223-hdmi21-frl-v1-15-ec4c74878c2e@collabora.com>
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
X-CRM114-CacheID: sfid-20261223_123854_928527_151C67C5 
X-CRM114-Status: GOOD (  12.11  )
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

In preparation for introducing support for HDMI 2.1 FRL, which requires
access to the connector state, switch to the atomic variant of the
encoder's enable hook.

While at it, get the CRTC state from the atomic commit instead of
relying on crtc->state.

Signed-off-by: Cristian Ciocaltea <cristian.ciocaltea@collabora.com>
---
 drivers/gpu/drm/rockchip/dw_hdmi_qp-rockchip.c | 16 ++++++++++++----
 1 file changed, 12 insertions(+), 4 deletions(-)

diff --git a/drivers/gpu/drm/rockchip/dw_hdmi_qp-rockchip.c b/drivers/gpu/drm/rockchip/dw_hdmi_qp-rockchip.c
index 8ce991a5275c..166cb1b2f845 100644
--- a/drivers/gpu/drm/rockchip/dw_hdmi_qp-rockchip.c
+++ b/drivers/gpu/drm/rockchip/dw_hdmi_qp-rockchip.c
@@ -21,6 +21,7 @@
 
 #include <drm/bridge/dw_hdmi_qp.h>
 #include <drm/display/drm_hdmi_helper.h>
+#include <drm/drm_atomic.h>
 #include <drm/drm_bridge_connector.h>
 #include <drm/drm_managed.h>
 #include <drm/drm_of.h>
@@ -145,19 +146,26 @@ static int __pure dw_hdmi_qp_rockchip_bus_fmt_to_reg(u32 bus_fmt)
 	return -EINVAL;
 }
 
-static void dw_hdmi_qp_rockchip_encoder_enable(struct drm_encoder *encoder)
+static void
+dw_hdmi_qp_rockchip_encoder_atomic_enable(struct drm_encoder *encoder,
+					  struct drm_atomic_commit *state)
 {
 	struct rockchip_hdmi_qp *hdmi = to_rockchip_hdmi_qp(encoder);
 	struct drm_crtc *crtc = encoder->crtc;
+	struct drm_crtc_state *crtc_state;
 
 	/* Unconditionally switch to TMDS as FRL is not yet supported */
 	gpiod_set_value_cansleep(hdmi->frl_enable_gpio, 0);
 
-	if (!crtc || !crtc->state)
+	if (!crtc)
+		return;
+
+	crtc_state = drm_atomic_get_new_crtc_state(state, crtc);
+	if (!crtc_state)
 		return;
 
 	if (hdmi->ctrl_ops->enc_init)
-		hdmi->ctrl_ops->enc_init(hdmi, to_rockchip_crtc_state(crtc->state));
+		hdmi->ctrl_ops->enc_init(hdmi, to_rockchip_crtc_state(crtc_state));
 }
 
 /**
@@ -266,7 +274,7 @@ dw_hdmi_qp_rockchip_encoder_atomic_check(struct drm_encoder *encoder,
 
 static const struct
 drm_encoder_helper_funcs dw_hdmi_qp_rockchip_encoder_helper_funcs = {
-	.enable		= dw_hdmi_qp_rockchip_encoder_enable,
+	.atomic_enable	= dw_hdmi_qp_rockchip_encoder_atomic_enable,
 	.atomic_check	= dw_hdmi_qp_rockchip_encoder_atomic_check,
 };
 

-- 
2.56.0


