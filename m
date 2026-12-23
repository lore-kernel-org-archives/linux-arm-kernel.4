Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C5D85606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Wed, 23 Dec 2026 12:39:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=CD++pXo5;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=casper.20170209 header.b=lLGENUVt;
	dkim=pass (2048-bit key) header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=mail header.b=JWEkcYiK
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=bDQcOB2DNvGm+WR2hR5YbvKt+uasfbDkOxvMG2rq9lw=; b=CD++pXo5cweRpt
	YN9+8n0Nw61j8pdhD1MtBKNLI1pfxJzlD29EyStmhsWIIA/os7yRNkGJILCJnPPMzYBgPo7jGfRrY
	XXtIVnhClkX2OwV4Rehz1TMfLae4suiqcZ9uyc0TlJ8KMHwtyIo16/ZK3whrTqZMP0hSgcYHmC0qD
	dt9eo8IK3gg/iwxwvi8cgkp5JKqTdpzkk3/sg6uKtt1TjmIxlYEJaH/kHYEJNrVFgVwlOZItwXHr3
	VVaX1YXGtAbW2TnL/6FwF9ul2yf5yTYGAxI83m+PnSQk0uxLNhSvVMK0aPxHiwUesFj6nq1zJuzDp
	eMuyheJpW4sdq9h76W4Q==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgLdH-0000000DJNX-1G3n;
	Wed, 23 Dec 2026 12:39:51 +0000
Received: from casper.infradead.org ([2001:8b0:10b:1236::1])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgLcR-0000000DIRS-3ow6;
	Wed, 23 Dec 2026 12:38:59 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=casper.20170209; h=Cc:To:In-Reply-To:References:Message-Id
	:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:From:Sender
	:Reply-To:Content-ID:Content-Description;
	bh=bDQcOB2DNvGm+WR2hR5YbvKt+uasfbDkOxvMG2rq9lw=; b=lLGENUVtjzT/i2uq5j9LZYBx/A
	j4wEPOXC9kfxW/GCtIhuU0GoXyGNgluByXtH8ZmfT8jfLay+VyzUW5pjno6kZdYrvetFSMenkneCM
	aalH1sOSqIwb7F8dyMAeKmo2fAhCxO18UKReToJrhRSLqWS7zS4KL2X+vQeWk+t0bSTdNThURqS/X
	7P7Tzjgg6ejufbGw2lgq4qnrvTNt9SDwL4zEIMnxb8b9LdXeYQ4aZZMKsgG6i81OjbENNAqMSNvmm
	QPPxHyguL5wDQyOsrKjp7+YbNHzBx7GwYPqr0NbYpU2zNo0odxy5R+v9f7lMa6BnJ8fQCyu54yk1w
	7YyCuZwQ==;
Received: from bali.collaboradmins.com ([2a01:4f8:201:9162::2])
	by casper.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgLcO-00000008Frd-0Itd;
	Wed, 23 Dec 2026 12:38:58 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=collabora.com;
	s=mail; t=1798029534;
	bh=LCvZNPtKeq5apVDJ4YOHVboEAsJh6C8m9z3/Wr6wdDY=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:From;
	b=JWEkcYiKwnrh+4mbzUCuud4plm3UT1cxH5VYe9K8Rkms2weX+thvvCURZq6ZqVVXK
	 D/BejPJouPskjY5cmh4KpX1EOWPg57aX41nZymIgjIT15z1rONY0hh+nJhYxoLMO+C
	 qQjhDmpFjfEvE6Z1/l7y0oQDQ1QLHagq5rr5HcHZ3gPzadOHHW6OWk+mG+IDI9CpwQ
	 LZ5NcGVVdRDHaAQy65dMA0Nkoro1nC7CU/e5vV313bFojXUTWX47EteXyX/TTqHKdZ
	 e95AlmD97RGMxGHwE6h7urRu+lqUaijmZNmNJLiXekYhGoc3z6SzeHhpGboCoekOFd
	 wiYQNv3dDk+PA==
Received: from localhost (unknown [100.64.0.241])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange secp256r1 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	(Authenticated sender: cristicc)
	by bali.collaboradmins.com (Postfix) with ESMTPSA id AC70317E3CBD;
	Wed, 23 Dec 2026 13:38:54 +0100 (CET)
From: Cristian Ciocaltea <cristian.ciocaltea@collabora.com>
Date: Wed, 23 Dec 2026 14:38:45 +0200
Subject: [PATCH 17/27] drm/bridge: dw-hdmi-qp: Advertise HDMI 2.1 support
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261223-hdmi21-frl-v1-17-ec4c74878c2e@collabora.com>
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
X-CRM114-CacheID: sfid-20261223_123856_142916_C379AF47 
X-CRM114-Status: UNSURE (   9.12  )
X-CRM114-Notice: Please train this message.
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

Now that FRL support has been wired up in the Rockchip platform driver,
advertise HDMI 2.1 and propagate the FRL limits provided by the
platform, so that FRL can be used for modes exceeding the TMDS limits.

Only do so when the PHY supports FRL rate configuration, i.e. provides
.set_frl_rate(), and keep advertising HDMI 2.0 otherwise.

Signed-off-by: Cristian Ciocaltea <cristian.ciocaltea@collabora.com>
---
 drivers/gpu/drm/bridge/synopsys/dw-hdmi-qp.c | 9 ++++++++-
 1 file changed, 8 insertions(+), 1 deletion(-)

diff --git a/drivers/gpu/drm/bridge/synopsys/dw-hdmi-qp.c b/drivers/gpu/drm/bridge/synopsys/dw-hdmi-qp.c
index b5fadb2b3679..a45f8f067ab6 100644
--- a/drivers/gpu/drm/bridge/synopsys/dw-hdmi-qp.c
+++ b/drivers/gpu/drm/bridge/synopsys/dw-hdmi-qp.c
@@ -1347,8 +1347,15 @@ struct dw_hdmi_qp *dw_hdmi_qp_bind(struct platform_device *pdev,
 	if (hdmi->no_hpd) {
 		hdmi->bridge.supported_hdmi_ver = HDMI_VERSION_1_4;
 	} else {
-		hdmi->bridge.supported_hdmi_ver = HDMI_VERSION_2_0;
 		hdmi->bridge.ops |= DRM_BRIDGE_OP_HPD;
+
+		if (!plat_data->phy_ops->set_frl_rate) {
+			hdmi->bridge.supported_hdmi_ver = HDMI_VERSION_2_0;
+		} else {
+			hdmi->bridge.supported_hdmi_ver = HDMI_VERSION_2_1;
+			hdmi->bridge.max_frl_rate_per_lane = plat_data->max_frl_rate_per_lane;
+			hdmi->bridge.max_frl_lanes = plat_data->max_frl_lanes;
+		}
 	}
 
 	if (plat_data->supported_formats)

-- 
2.56.0


