Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B0524606A32E
	for <linux-arm-kernel@archiver.kernel.org>; Sat, 12 Dec 2026 18:29:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=AlC/jkMO;
	dkim=pass (2048-bit key) header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=mail header.b=k8GmkKpM
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=3qpe6swvxevs86uS93H5Rn9LquppRi1Kg5iTG3JrkT4=; b=AlC/jkMOfgV7/7
	eLwazB2VRjIGptxnTV7oWquUnNeGE60+NyUlZe08/iJ+bSc/inn90xcE2Xky6IPGyE1HFJ8OHjelO
	OQz7ep6akFcWgmb6A1nN0Y6IxU0opJdaP5mW2d2HHbBnd/RxmDanlhaaZZqE+KYCHSviRup3hO592
	42a4GjlCP3CoJ4LSZMOKUr5VcUaCJTT5PnsZG8fqHTuJQ/53x3LXEZPogbCuCIwUPFwKe9MxRgap1
	+U3SB/k98ohbtsZoWx5DTYsIs4RhQB1i7gCjRo0NyLXZg48bLp0jy7QlCOIF/7yBXsUm0U/c3iytL
	99ULHrjwEtmCJnHUR/pA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcRqj-00000003SSt-2O8C;
	Sat, 12 Dec 2026 18:29:37 +0000
Received: from bali.collaboradmins.com ([148.251.105.195])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcRqf-00000003SPQ-3Ogn;
	Sat, 12 Dec 2026 18:29:35 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=collabora.com;
	s=mail; t=1797100171;
	bh=eLMjULf/uqh9unQd90UJCBuZr7Nhjzwilsso0cd/NHM=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:From;
	b=k8GmkKpMxuW5h3vqetJdUwYMvY5sfiqUBm4PNvlG783cl3na81IJy9UzIsE6Ckaif
	 8CL1aCOYToW3br3eVF5eK47oDje8JMcWttEuSRB6zYPCaC3buO1xunRIrLx+AR4Rnh
	 zCCCpnEzKL8eawkCm9AmXm5pHguSKaHZfgmGXWq9ZfLYjyWEG6NDP2MwHwBJOBOGDO
	 c9m0veqkMeNsBj6wkxVlfdoPh+XKuHFqDBnQQz/TOLrpmdu3AxDQC9s9QTbA+Yz04K
	 OtkmoN2OiVco8UrbcIVNpw8s+M+KJz5jFa27peQB924GPNLNaGWjE4JRLVzlL5H8Ol
	 x7QMBkY+glE8g==
Received: from jupiter.universe (unknown [100.64.1.62])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519)
	(No client certificate requested)
	(Authenticated sender: sre)
	by bali.collaboradmins.com (Postfix) with ESMTPSA id 9686417E3CB9;
	Sat, 12 Dec 2026 19:29:31 +0100 (CET)
Received: by jupiter.universe (Postfix, from userid 1000)
	id 385E2480067; Sat, 12 Dec 2026 19:26:09 +0100 (CET)
From: Sebastian Reichel <sebastian.reichel@collabora.com>
Date: Sat, 12 Dec 2026 19:26:05 +0100
Subject: [PATCH v13 18/23] drm/bridge: synopsys: dw-dp: Drop useless
 reservation of first slot
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261212-synopsys-dw-dp-improvements-v13-18-0570a9844237@collabora.com>
References: <20261212-synopsys-dw-dp-improvements-v13-0-0570a9844237@collabora.com>
In-Reply-To: <20261212-synopsys-dw-dp-improvements-v13-0-0570a9844237@collabora.com>
To: Sandy Huang <hjc@rock-chips.com>, 
 =?utf-8?q?Heiko_St=C3=BCbner?= <heiko@sntech.de>, 
 Andy Yan <andyshrk@163.com>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 Andrzej Hajda <andrzej.hajda@intel.com>, 
 Neil Armstrong <neil.armstrong@linaro.org>, Robert Foss <rfoss@kernel.org>, 
 Laurent Pinchart <Laurent.pinchart@ideasonboard.com>, 
 Jonas Karlman <jonas@kwiboo.se>, Jernej Skrabec <jernej.skrabec@gmail.com>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, David Airlie <airlied@gmail.com>, 
 Simona Vetter <simona@ffwll.ch>, 
 Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>, 
 Luca Ceresoli <luca.ceresoli@bootlin.com>, 
 Philipp Zabel <p.zabel@pengutronix.de>
Cc: Cristian Ciocaltea <cristian.ciocaltea@collabora.com>, 
 Damon Ding <damon.ding@rock-chips.com>, Dmitry Baryshkov <lumag@kernel.org>, 
 Alexey Charkov <alchark@flipper.net>, dri-devel@lists.freedesktop.org, 
 linux-rockchip@lists.infradead.org, linux-kernel@vger.kernel.org, 
 devicetree@vger.kernel.org, kernel@collabora.com, 
 linux-arm-kernel@lists.infradead.org, 
 Sebastian Reichel <sebastian.reichel@collabora.com>, 
 Igor Paunovic <royalnet026@gmail.com>, 
 Ricardo Pardini <ricardo@pardini.net>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=1447;
 i=sebastian.reichel@collabora.com; h=from:subject:message-id;
 bh=eLMjULf/uqh9unQd90UJCBuZr7Nhjzwilsso0cd/NHM=;
 b=owJ4nAFtApL9kA0DAAoB2O7X88g7+poByyZiAGsdkcC0mlt0is6TmuHdyvPUVPp0p1hnf0ceQ
 9FEfZLsBgJdEokCMwQAAQoAHRYhBO9mDQdGP4tyanlUE9ju1/PIO/qaBQJrHZHAAAoJENju1/PI
 O/qaqMAP/2RPtr+UYUCMKBoWGU8SFJUAqFXVBiXxYJR9X1KSx946PvHtVAT/cN1JQZbWZPff/Gq
 K3DKvKKcCehtSStonbZ6p2oaVO8uq6r4WgB51StqOHina9B4BKbl/VERxgb6fc/VLHj0Ob8ibJZ
 7MiSg5DpUza04Fc4y/yj98VpLzmN9j9vLRthWh4y8LGpv7wTvWs/fhZz63W2buoyP2aJe8bizw8
 MD/TB8snKIdO4T2usyEV71XbhTLt2ErmqVE6oVXtIvZK4neOlYwFmQxBZMKmdFdDFVrN6iePJdC
 a14/8WoRfvvGFpT+R4zfZNbfca7N3Ev9/S26nOlqa2c6gW1UuecXIi59wbnHc9QyzG57qDurBd6
 W0zlN0vMEmtSaFF/muTPrCuRbUnhD68MJV5jIBU+IF7NmgZiO89Y7L1+pvvsdb2NAxathOq6a/w
 3A16HdQOa+p8BnbVG1yZH5aqKIdLAAL+cPI0FgOv4sO7/Rpnxvvq5X1H0VP6XNf5H17r7C5dIl/
 95I8Y+shV0Os5XZRleh5v6Wa1GyLzV65FzMbWvu35Dd/bhgDlNPb0lS4Bqm4mAJ6PwqD9LhVfeu
 IfAtnlLMdRy2TPGZw0nS/WeGZ1MxirVKDW2TvT+sRDwwv7HxatFSLg4xQxvXydahICGHSBwH5U1
 vUS5DToWk/MRYvgkixSM0+w==
X-Developer-Key: i=sebastian.reichel@collabora.com; a=openpgp;
 fpr=EF660D07463F8B726A795413D8EED7F3C83BFA9A
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261212_102934_022376_C685D7DC 
X-CRM114-Status: GOOD (  13.64  )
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

The origin of this reservation is unclear, but it is a problem in the
atomic_enable code since it potentially races with the audio SDP
reservation once that feature is added. I suppose it was either meant to
be bitmap_zero(), but that is obviously not needed (and would also be a
problem for audio support) or some left-over development code before the
VSC SDP slot was allocated automatically.

From my tests SDP slot 0 works fine and can be used. If SDP slot 0
really needs to be reserved for some reason, the bit should be set in
the probe function to ensure there are no race conditions.

Tested-by: Igor Paunovic <royalnet026@gmail.com> # Orange Pi 5+
Tested-by: Ricardo Pardini <ricardo@pardini.net> # Mekotronics R58X-Pro (RK3588)
Signed-off-by: Sebastian Reichel <sebastian.reichel@collabora.com>
---
 drivers/gpu/drm/bridge/synopsys/dw-dp.c | 3 ---
 1 file changed, 3 deletions(-)

diff --git a/drivers/gpu/drm/bridge/synopsys/dw-dp.c b/drivers/gpu/drm/bridge/synopsys/dw-dp.c
index 0d1c0b616323..31fc8d000e93 100644
--- a/drivers/gpu/drm/bridge/synopsys/dw-dp.c
+++ b/drivers/gpu/drm/bridge/synopsys/dw-dp.c
@@ -1710,9 +1710,6 @@ static void dw_dp_bridge_atomic_enable(struct drm_bridge *bridge,
 		return;
 	}
 
-	scoped_guard(mutex, &dp->sdp_lock)
-		set_bit(0, dp->sdp_reg_bank);
-
 	ret = dw_dp_link_enable(dp);
 	if (ret < 0) {
 		dev_err(dp->dev, "failed to enable link: %d\n", ret);

-- 
2.53.0


