Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C8CA4606A320
	for <linux-arm-kernel@archiver.kernel.org>; Tue,  1 Dec 2026 10:25:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=uUpOuVTd;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=P5g0c05J
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Content-Transfer-Encoding:Cc:To:In-Reply-To:References:Message-Id:
	Content-Type:MIME-Version:Subject:Date:From:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=q6/GOlHX/rHWCXwjgQKfv6icGhiILOZa+YGNntlphsc=; b=uUpOuVTd0zcJd5ZxSf1F5QX1HJ
	PbFslTFgdiI4RgEnSClQwEPjh5NM9igabD0RiZEiSEUHW3kidRk7PlNjRBMxMjEyb5RFEHhrQ1VyT
	hjMUbNWnh3vK/YCEsVVQS6LhSqco8Wu3o1ZXPom/TYYgNE9MyZpsJkUafSRlegC67l/2y01kpBodh
	v4OwghT3LVVFvpxTQQS02XjKKug9LnX1Mv8u805uXBlmbElzXqf6sYd073+HHtRsNXkPOGh87OYbU
	fPkXFmvv6Y7E8yJnf0TU6aDFAFhw4yfUmkfmDheRbREjXmm7rmeuYPdXWmf+xt3TjYuR8ZYD4Hygx
	XWOe10SA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYL32-00000007MwQ-3CgC;
	Tue, 01 Dec 2026 10:25:20 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYL31-00000007MuV-3XK3;
	Tue, 01 Dec 2026 10:25:19 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 4D77E403B5;
	Tue,  1 Dec 2026 10:25:19 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796120718;
	b=y7AKVrdm35MPiJU/uuyh+vwXVX3Ivcb1k26LXr6LCPbUu2I4B7qRERlR/tLXnG5as1SZ
	 MAgWTzSWlfjQ4oD54VonCu/5XU9AHpCXym7HzIryBQnZcMWHuo0+nQ/OvyOw9A8S80ceo
	 fk0x4vDqDnwUBBU2yR/E1l3fOGr/Mq23gWOyShIkcVVlhOlDbJzg2MKSpA3FH7Zf6kwob
	 xj44f5ylJ1PRBrtQu56QsmJo8kS4eLllN4d2vvzbS9LyzWkcPfvXzPpp9vXlvgXmcnMVw
	 P/gSarv96cu+xUhlAI53F7gpwIvWEy8r3/Ae6AWLj4He0B3ZMsdNS6w8BNIVkn3VGcw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796120718;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=q6/GOlHX/rHWCXwjgQKfv6icGhiILOZa+YGNntlphsc=;
	b=KJoZI/gSgfnJMxZoSMCZhjguzyCyHY2Y7t18q/R53Z63yLcksS8nZnzJ58mBckaeiSxw
	 OXZTVArnlJp9rv7p56mcItScl75zBJTbzBs5n2rhpp6wP9OLd2ZLAD9A+NzFpW8hBtE6H
	 pHj1XY1h4z7NOHHDm71lhf+kLfcTBhaAgRZxGMzZrLVLn+S+Kgdugt+sE8eOuvwDv046u
	 Me+1KKk8QCAW8jrowou+EJ6sYs8kL9SMOqT7hZZaXktH+B82kL6JLkxGvksiQM7TzuzFW
	 LQnOWdKpNS4ITWE88Ycrld0eSssKuw1Dt7anEjvXctqwwd/PNWSvQJpwHuTU0awDgKQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id CEF191F0089A;
	Tue,  1 Dec 2026 10:25:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796120718;
	bh=q6/GOlHX/rHWCXwjgQKfv6icGhiILOZa+YGNntlphsc=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=P5g0c05JKfc5a0dOQnOQctLF/ZeNHcINiaETygXk3bz/ixI7WHz6+bO3WWb0wB2hW
	 hsoO/WqDD6Rvf+k13mj9+sxy/LGxSa8NqNgJ1Am34757TEEcI1oR2pxQhekWmnPWbL
	 hsXQ1h3m+8hvADcIruAFVGPjBEk8qS3MbOgz2mO5a5gtwDfmXLCECnzChCzRgZjF6e
	 hPUrCA6h0EWg70q90pBswIN8BVGQGKTQql/eqE+6wuff9Hy1SqVroclNa8NQPMAi3u
	 NyT2+O6sCU9MojLyWspcU+oeNabTTBKoFhwoTbOhWTsilzQ8YI3LUIFlI1Glq+cqKz
	 it3kYw6b2yN4w==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 5A25E4ED0A;
	Tue,  1 Dec 2026 10:25:09 +0000 (UTC)
From: Arun Iyengar via B4 Relay <devnull+aiyengar1990.gmail.com@kernel.org>
Date: Tue, 01 Dec 2026 10:25:10 +0000
Subject: [PATCH RESEND 2/2] drm/bridge: synopsys: dw-hdmi-qp: Allow
 interlaced modes
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261201-rk3588-interlace-v1-2-53b9a9153499@gmail.com>
References: <20261201-rk3588-interlace-v1-0-53b9a9153499@gmail.com>
In-Reply-To: <20261201-rk3588-interlace-v1-0-53b9a9153499@gmail.com>
To: Sandy Huang <hjc@rock-chips.com>, 
 =?utf-8?q?Heiko_St=C3=BCbner?= <heiko@sntech.de>, 
 Andy Yan <andyshrk@163.com>, Andrzej Hajda <andrzej.hajda@intel.com>, 
 Neil Armstrong <neil.armstrong@linaro.org>, Robert Foss <rfoss@kernel.org>, 
 Laurent Pinchart <Laurent.pinchart@ideasonboard.com>, 
 Jonas Karlman <jonas@kwiboo.se>, Jernej Skrabec <jernej.skrabec@gmail.com>, 
 Luca Ceresoli <luca.ceresoli@bootlin.com>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 Sascha Hauer <s.hauer@pengutronix.de>, Dmitry Baryshkov <lumag@kernel.org>, 
 Chaoyi Chen <chaoyi.chen@rock-chips.com>, 
 Damon Ding <damon.ding@rock-chips.com>
Cc: dri-devel@lists.freedesktop.org, linux-rockchip@lists.infradead.org, 
 linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 Cristian Ciocaltea <cristian.ciocaltea@collabora.com>, 
 Arun Iyengar <aiyengar1990@gmail.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796120708; l=903;
 i=aiyengar1990@gmail.com; s=20261110; h=from:subject:message-id;
 bh=JdB991WB7QVchwubHLTwNcdcVa5HjMmWEsErXD/u8W4=;
 b=MEHIAFSe+F/2O8kq6NW+O7uwtRSC5tY1RqJ4xTiLoe510+qmlnU0kDo609QvAIMexCtG9W7Js
 dzmVDA6aSLEBMwu6LUtYoACqP+Ux6PcoxZPHaOa5cS84ZNaJvsJSHDk
X-Developer-Key: i=aiyengar1990@gmail.com; a=ed25519;
 pk=zXpRgUTrhaFe6jLyPqbBy3ccfkj04w0g2690Wv3mg+0=
X-Endpoint-Received: by B4 Relay for aiyengar1990@gmail.com/20261110 with
 auth_id=1480
X-Original-From: Arun Iyengar <aiyengar1990@gmail.com>
Content-Transfer-Encoding: 7bit
X-BeenThere: linux-arm-kernel@lists.infradead.org
X-Mailman-Version: 2.1.34
Precedence: list
List-Id: <linux-arm-kernel.lists.infradead.org>
List-Archive: <http://lists.infradead.org/pipermail/linux-arm-kernel/>
List-Post: <mailto:linux-arm-kernel@lists.infradead.org>
List-Help: <mailto:linux-arm-kernel-request@lists.infradead.org?subject=help>
List-Subscribe: <http://lists.infradead.org/mailman/listinfo/linux-arm-kernel>,
 <mailto:linux-arm-kernel-request@lists.infradead.org?subject=subscribe>
Reply-To: aiyengar1990@gmail.com
Sender: "linux-arm-kernel" <linux-arm-kernel-bounces@lists.infradead.org>
X-Spam-Status: No, score=-16.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	FREEMAIL_REPLYTO_END_DIGIT,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Arun Iyengar <aiyengar1990@gmail.com>

drm_bridge_connector drops interlaced modes unless every bridge sets
interlace_allowed. The controller only forwards the CRTC timing, so set it.

Signed-off-by: Arun Iyengar <aiyengar1990@gmail.com>
---
 drivers/gpu/drm/bridge/synopsys/dw-hdmi-qp.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/gpu/drm/bridge/synopsys/dw-hdmi-qp.c b/drivers/gpu/drm/bridge/synopsys/dw-hdmi-qp.c
index 984220928836..75b5adbe8178 100644
--- a/drivers/gpu/drm/bridge/synopsys/dw-hdmi-qp.c
+++ b/drivers/gpu/drm/bridge/synopsys/dw-hdmi-qp.c
@@ -1169,6 +1169,7 @@ struct dw_hdmi_qp *dw_hdmi_qp_bind(struct platform_device *pdev,
 	hdmi->bridge.type = DRM_MODE_CONNECTOR_HDMIA;
 	hdmi->bridge.vendor = "Synopsys";
 	hdmi->bridge.product = "DW HDMI QP TX";
+	hdmi->bridge.interlace_allowed = true;
 
 	if (hdmi->no_hpd) {
 		hdmi->bridge.supported_hdmi_ver = HDMI_VERSION_1_4;

-- 
2.55.0



