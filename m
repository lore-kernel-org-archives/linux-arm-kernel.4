Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9767E606A330
	for <linux-arm-kernel@archiver.kernel.org>; Sat,  5 Dec 2026 23:45:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=JT8DLYzQ;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jCsBs+4Q
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Content-Transfer-Encoding:Cc:To:In-Reply-To:References:Message-Id:
	Content-Type:MIME-Version:Subject:Date:From:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=nVapfII4LGSXpFNGhc0hi1Z90Z+JkHHGxOOAw3d5Tbg=; b=JT8DLYzQ6M2rPxnl/OYZtjRcJL
	JHDLYm+bCAcWMN6pPyodVQMhLEwMvo+Gr+BSVJTuAmIxYniY4Y1zdBsv1IVIrqspm+QC1cOgmtAFY
	jqXT7lS0hZObfoWpuF6gQDXSWLFijRUpRiiUv6aD9l3rRn6BsVDiiD/L+hel35omJIHAkVPnNFWhC
	ZB1ML2u4O8F0BsRVVq8D+h5AkWm0gCMH6gkfkzBEiGwSATw8c6biRGCtrnLx8MOmpwY57uwqEnQnH
	Y6xhtNghAcqPnEWQgDdquAMfDMlkaF+xdW9Hx7Ym69x31zxwYFpdB2tLXR5Vb5DO9/qSuJN8B8HUx
	1/XdS/vw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZzR1-000000030Zz-2HhX;
	Sat, 05 Dec 2026 23:44:55 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZzQv-000000030YM-2tiN
	for linux-arm-kernel@lists.infradead.org;
	Sat, 05 Dec 2026 23:44:49 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id BAB59611D4;
	Sat,  5 Dec 2026 23:44:48 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796514288;
	b=rneVFYDz+ToqjID6IMl+LWI0k87T7boir/svkHQurU5P4Yvpf83ShhpEuuE2B9MqLKK8
	 Gxwt5KP73EY9afcC1O8h/WOl8ADq3Bx/72ZNhue7rR3GQPRUS0yKhnvl4hKh4CiyvRDrM
	 EpDcxN/xceJ2IhRspR3IsYI9MrSw2QZ3dhUTAQg59Kv0g1txjjUooqQpPRqleHJB1JKAl
	 1EAvYF511PGurFnhW05+dHfPRLMm/97d+cHrUXMX3pT/FXUpz3Tu6mDpw3eXm+x4PWI9H
	 sV2U7N2pHVV8Um9t/oy6qanTjkYYOWjxkTudvCtv/UZtrscsOJCeJo68HqfQYg8fB1g==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796514288;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=nVapfII4LGSXpFNGhc0hi1Z90Z+JkHHGxOOAw3d5Tbg=;
	b=VXNS7JnCzVzoV5NUXaKgXBLUGarSteAUgrG1f9FLGiznB5XeYpjm1DYU+p970vw3Zhyq
	 kcyShx7Ue8HArI3lT/jE9YBe4Q0hefpdvbU66Y5C4+DJ5inyzVUYfoGbJv53UWABikEgE
	 9vBBqSZN7dRF2dZojyUOhM2bsh79yFFPt390rvTg0dWDorlyEvGiaak6ZO34deuJxtpRR
	 TAqq2z/9hBbgjcgzyFOip9kYBlnIfJtjfcVFSZEkI4saAf8ZabaAKoIYIW9mNVHn6BrE0
	 dqYggdliipq0BMbVVregc9OoBzHiwo6TyyrUXx8r2HWybSIqlYgmBfEJy75VNAwYX4Q==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 5C62D1F00A10;
	Sat,  5 Dec 2026 23:44:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796514288;
	bh=nVapfII4LGSXpFNGhc0hi1Z90Z+JkHHGxOOAw3d5Tbg=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=jCsBs+4QsJz8BPzVVf611m0/p5sgpbXwokgc0CRmOkt6BUb5aXYkOiYWkv1zeftjl
	 uoVyruj6AbLZG+lzeyMiSNQ2sYdrbzhAmRWhclYw9acL4dk6w5B32M577BBE4zdBbX
	 yt5xUYjfz2i6fP9u9J0Ww7Zr6tSMP7YNcxtrHZLMPvmpSZE1fknpDs2/N4U5+QNf9I
	 79IIcFqhtcLd5vggp+b5eopGnI3eDhhKRKfEDASIcH1CAYf0xv3tjqSFaYPdCeCw5K
	 O9MpMp34RvzUYhSRAGXEvheqDVEBDfxcaZyGj+ZVeF7rJy4AhBCJ/JycvfMm1Fyw5F
	 19etk2nGOm6fA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id D91CF50509;
	Sat,  5 Dec 2026 23:44:46 +0000 (UTC)
From: Alexandre Marquet via B4 Relay <devnull+tb.a-marquet.fr@kernel.org>
Date: Sun, 06 Dec 2026 00:44:26 +0100
Subject: [PATCH v2 2/4] drm/exynos: exynos_dp: change poweron/off to
 encoder enable/disable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261206-drm-misc-next-manta-auxbus-v2-2-390b739ce0db@a-marquet.fr>
References: <20261206-drm-misc-next-manta-auxbus-v2-0-390b739ce0db@a-marquet.fr>
In-Reply-To: <20261206-drm-misc-next-manta-auxbus-v2-0-390b739ce0db@a-marquet.fr>
To: Andrzej Hajda <andrzej.hajda@intel.com>, 
 Neil Armstrong <neil.armstrong@linaro.org>, Robert Foss <rfoss@kernel.org>, 
 Laurent Pinchart <Laurent.pinchart@ideasonboard.com>, 
 Jonas Karlman <jonas@kwiboo.se>, Jernej Skrabec <jernej.skrabec@gmail.com>, 
 Luca Ceresoli <luca.ceresoli@bootlin.com>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 Jingoo Han <jingoohan1@gmail.com>, Inki Dae <inki.dae@samsung.com>, 
 Inki Dae <daeinki@gmail.com>, Seung-Woo Kim <sw0312.kim@samsung.com>, 
 Kyungmin Park <kyungmin.park@samsung.com>, 
 Krzysztof Kozlowski <krzk@kernel.org>, 
 Peter Griffin <peter.griffin@linaro.org>, 
 Alim Akhtar <alim.akhtar@samsung.com>, 
 Douglas Anderson <dianders@chromium.org>, 
 Jessica Zhang <jesszhan0024@gmail.com>
Cc: dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, linux-samsung-soc@vger.kernel.org, 
 Lukas Timmermann <linux@timmermann.space>, 
 Henrik Grimler <henrik@grimler.se>, Hendrik Noack <hendrik-noack@gmx.de>, 
 Nikita Zhandarovich <n.zhandarovich@fintech.ru>, 
 Alexandre Marquet <tb@a-marquet.fr>, 
 Marek Szyprowski <m.szyprowski@samsung.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796514285; l=3404;
 i=tb@a-marquet.fr; s=20261023; h=from:subject:message-id;
 bh=0Z+R+nkOPc/CAhriP1wyNpnQD4IUHKLcZnhLfampdNk=;
 b=GfCxS2xwXlDOzs/Uc0SUl9f6rGlGn1yF2gMoTOT5G6dUU65og2STBhwFf/frj9J9xILuxwNYW
 T1cQBFBhqi/C9MQG900LEG0eQb6hKetNkrew/4248mmSdaoNWUIG9sn
X-Developer-Key: i=tb@a-marquet.fr; a=ed25519;
 pk=zVRSO6FDK46rqmeA2GuzAhM24eFlUq1QpmXi9/KCFyk=
X-Endpoint-Received: by B4 Relay for tb@a-marquet.fr/20261023 with
 auth_id=1334
X-Original-From: Alexandre Marquet <tb@a-marquet.fr>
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
Reply-To: tb@a-marquet.fr
Sender: "linux-arm-kernel" <linux-arm-kernel-bounces@lists.infradead.org>
X-Spam-Status: No, score=-19.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Alexandre Marquet <tb@a-marquet.fr>

Current functions exynos_dp_poweron()/exynos_dp_poweroff(), that
supposedly powers on/off the device, actually only enable the encoder
clock. This causes issues where poweron() calls fail silently in
analogix_dp_probe(), leading in some cases to a state where the encoder
is never enabled but the rest of the driver assumes that it is.

This commit fixes the issue by moving the code enabling/disabling
encoder clocks from the analogix DP bridge platform data, to the DRM
encoder funcs struct (exynos_dp_encoder_helper_funcs).

Signed-off-by: Alexandre Marquet <tb@a-marquet.fr>
Tested-by: Marek Szyprowski <m.szyprowski@samsung.com>
---
 drivers/gpu/drm/exynos/exynos_dp.c | 40 +++++++++++++-------------------------
 1 file changed, 13 insertions(+), 27 deletions(-)

diff --git a/drivers/gpu/drm/exynos/exynos_dp.c b/drivers/gpu/drm/exynos/exynos_dp.c
index 4db7400c8a232..e6c43bd0018ea 100644
--- a/drivers/gpu/drm/exynos/exynos_dp.c
+++ b/drivers/gpu/drm/exynos/exynos_dp.c
@@ -43,39 +43,27 @@ struct exynos_dp_device {
 	struct analogix_dp_plat_data plat_data;
 };
 
-static int exynos_dp_crtc_clock_enable(struct analogix_dp_plat_data *plat_data,
-				bool enable)
-{
-	struct exynos_dp_device *dp = to_dp(plat_data);
-	struct drm_encoder *encoder = &dp->encoder;
-
-	if (!encoder->crtc)
-		return -EPERM;
-
-	exynos_drm_pipe_clk_enable(to_exynos_crtc(encoder->crtc), enable);
-
-	return 0;
-}
-
-static int exynos_dp_poweron(struct analogix_dp_plat_data *plat_data)
+static void exynos_dp_mode_set(struct drm_encoder *encoder,
+			       struct drm_display_mode *mode,
+			       struct drm_display_mode *adjusted_mode)
 {
-	return exynos_dp_crtc_clock_enable(plat_data, true);
 }
 
-static int exynos_dp_poweroff(struct analogix_dp_plat_data *plat_data)
+static void exynos_dp_crtc_clock_enable(struct drm_encoder *encoder,
+					bool enable)
 {
-	return exynos_dp_crtc_clock_enable(plat_data, false);
+	if (encoder->crtc)
+		exynos_drm_pipe_clk_enable(to_exynos_crtc(encoder->crtc), enable);
 }
 
-static void exynos_dp_mode_set(struct drm_encoder *encoder,
-			       struct drm_display_mode *mode,
-			       struct drm_display_mode *adjusted_mode)
+static void exynos_dp_enable(struct drm_encoder *encoder)
 {
+	exynos_dp_crtc_clock_enable(encoder, true);
 }
 
-static void exynos_dp_nop(struct drm_encoder *encoder)
+static void exynos_dp_disable(struct drm_encoder *encoder)
 {
-	/* do nothing */
+	exynos_dp_crtc_clock_enable(encoder, false);
 }
 
 static const struct drm_encoder_funcs exynos_dp_encoder_funcs = {
@@ -84,8 +72,8 @@ static const struct drm_encoder_funcs exynos_dp_encoder_funcs = {
 
 static const struct drm_encoder_helper_funcs exynos_dp_encoder_helper_funcs = {
 	.mode_set = exynos_dp_mode_set,
-	.enable = exynos_dp_nop,
-	.disable = exynos_dp_nop,
+	.enable = exynos_dp_enable,
+	.disable = exynos_dp_disable,
 };
 
 static int exynos_dp_bind(struct device *dev, struct device *master, void *data)
@@ -170,8 +158,6 @@ static int exynos_dp_probe(struct platform_device *pdev)
 
 	/* The remote port can be either a panel or a bridge */
 	dp->plat_data.dev_type = EXYNOS_DP;
-	dp->plat_data.power_on = exynos_dp_poweron;
-	dp->plat_data.power_off = exynos_dp_poweroff;
 	dp->plat_data.ops = &exynos_dp_ops;
 
 	dp->adp = analogix_dp_probe(dev, &dp->plat_data);

-- 
2.43.0



