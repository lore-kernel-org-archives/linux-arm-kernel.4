Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A53E2606A335
	for <linux-arm-kernel@archiver.kernel.org>; Sat, 12 Dec 2026 18:26:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=r0yq6pr+;
	dkim=pass (2048-bit key) header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=mail header.b=lbYxQ6oO
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=V3C4WkgK60QjeHoHHtpKO95s1HTqh724t00FagGhTr4=; b=r0yq6pr+2ut2/2
	M/qolvoKEUTk8xC8DuVIphIfGnzjhJlnGf7yTvmF5uEQWyOvxC9CIIIhav9stKBVmsOtcRyl2k8HS
	UZLW/YApgf26v1TFAs9UMyRYl9tCTd1lFPV9OZJXou7c98qw18OIppeF732fEcvkWsdNQZoJDiNhq
	MifG16ALsmaWUfeDrpm2LUw1u2AITnVjETHCPJuvFxrJZqFw44shjNTWcR4JL/JoyXEPSx8pyeslX
	dtxuX+k0+s35A3vu0UFPJfhlOOUdJbdB/DiC1BAPQ7nB4H2pUlnnus2veYFo20ilijdlt9Gn9ISv7
	hGEtMmj5vo5vDwGs7kVA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcRnp-00000003QPi-07rK;
	Sat, 12 Dec 2026 18:26:37 +0000
Received: from bali.collaboradmins.com ([2a01:4f8:201:9162::2])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcRnW-00000003PlP-2Ssc;
	Sat, 12 Dec 2026 18:26:21 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=collabora.com;
	s=mail; t=1797099970;
	bh=oVn1W9WRQD51pGHllXV2MVUuDnj7oBG+I78b5gYxfgI=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:From;
	b=lbYxQ6oOvVf5LcJY/vUi6RP+UU+QPRF+km59X8Xya/pLdTAt6T/1/oX3hK39RH+PZ
	 yp3wVsGuvup+AdFfkKj2yTbJM8KRvAQHQwRaS97wyOHsOw9gLHySrjBNVbiSvkrq90
	 G7cEEwRVgfZSNk1le/7FTjMLKcVsNsRvqjLzJ7FdD/JWDEvdoD+tkfxTzVO9G+Ty+h
	 ogxsbrt8BylT/FDHdpwJ/aZ2eedH+nMuLyQ3gbsOQlGuhp85uS1BJXqe3kbdhZbz1W
	 X4X51tnAcqa0rqBiqeKVtBOcyBJ99wz4AuS3RSur6KQ9DXFAJkMnok6Blrg4gRbpO/
	 xTF4q86LYxJBA==
Received: from jupiter.universe (unknown [100.64.1.62])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519)
	(No client certificate requested)
	(Authenticated sender: sre)
	by bali.collaboradmins.com (Postfix) with ESMTPSA id CDDE617E3C9D;
	Sat, 12 Dec 2026 19:26:09 +0100 (CET)
Received: by jupiter.universe (Postfix, from userid 1000)
	id 29BD448004C; Sat, 12 Dec 2026 19:26:09 +0100 (CET)
From: Sebastian Reichel <sebastian.reichel@collabora.com>
Date: Sat, 12 Dec 2026 19:25:56 +0100
Subject: [PATCH v13 09/23] drm/bridge: synopsys: dw-dp: Support
 MEDIA_BUS_FMT_FIXED
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261212-synopsys-dw-dp-improvements-v13-9-0570a9844237@collabora.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=3951;
 i=sebastian.reichel@collabora.com; h=from:subject:message-id;
 bh=oVn1W9WRQD51pGHllXV2MVUuDnj7oBG+I78b5gYxfgI=;
 b=owJ4nAFtApL9kA0DAAoB2O7X88g7+poByyZiAGsdkcAY70oL/A47Oo604Y5BHGw6BvZSh6+mr
 pbDM5jNntNEVYkCMwQAAQoAHRYhBO9mDQdGP4tyanlUE9ju1/PIO/qaBQJrHZHAAAoJENju1/PI
 O/qaEkkP/0/lZf8bDwhqxZaZke9UpWAaLuy2qZpIuRhB9IT2yDS/OHSVFsfH/V2ByMf8WHCf6J6
 lg9w8SL+f+ZBjkF0GsH43bZGksacq8rynW/DqjosgpznxzXd1gRpz2h2c8711/oKUvEsPGKP5Wm
 5/HzV0AV06HgCQ3p3Tcr31owY2wY/VNaqd5vGGpnTbRrI/kmzYG3yujLE3lRoH3rGGu3BuX+IXq
 xQh1Pl6gfpg8sg2bL6IXq1U/GFVmEray/sP71diGfoovyRSDEiOkxGfqHPWMRRNDmLKG68EghLp
 wVXioDeJwtvEah1IRnCkRgeRyNI0hJpJqAk1t8kxbLilIZcd3zWPD8rIXPq8prTp2ltGo0pe2WD
 nlmmU/iEstuV7lRcnBdDHwup/QyyOCaAp4oHlbOhIQE1JHfcpRhrREFJyLFnZa2acfvOj/UmImo
 +aVeXrnqsKwX/gKjLx5r4isWs6noDGrWku/TmB8F7um40jp7pHkr7btkSblQf0DWmZByexklpi7
 cZUIetuC8oMpHIJqN/bOzEST3uZAyZSo4JeWiKxqyan7Vtzx2CKJIYW+riRaMDfWexu5VqLK1mi
 DUd8llf4lccC3nIp4S/ztsomV+cIee0fGfyKeiTyqyph+5EdvekTYPhZTar018ZTu01oRb2WIGV
 LWStU8vaj4N1AbIlv/RE0zw==
X-Developer-Key: i=sebastian.reichel@collabora.com; a=openpgp;
 fpr=EF660D07463F8B726A795413D8EED7F3C83BFA9A
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261212_102618_891684_D9D22F80 
X-CRM114-Status: GOOD (  15.77  )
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

Add support for MEDIA_BUS_FMT_FIXED, which is e.g. requested for USB-C
DP chains as the last bridge in the chain (aux-hpd-bridge) does not
implement atomic_get_output_bus_fmts(), which results in the generic
drm_atomic_bridge_chain_select_bus_fmts() code using MEDIA_BUS_FMT_FIXED
instead. For decent support of this, two areas are changed:

1. In atomic_check, resolving MEDIA_BUS_FMT_FIXED output format by
   using the negotiated input format.

2. Implementing a custom .atomic_get_input_bus_fmts hook that, on
   MEDIA_BUS_FMT_FIXED, advertises all bandwidth-validated formats
   from dw_dp_bridge_atomic_get_output_bus_fmts(). This lets the
   upstream encoder negotiate the best mutually supported format.

Tested-by: Igor Paunovic <royalnet026@gmail.com> # Orange Pi 5+
Tested-by: Ricardo Pardini <ricardo@pardini.net> # Mekotronics R58X-Pro (RK3588)
Signed-off-by: Sebastian Reichel <sebastian.reichel@collabora.com>
---
 drivers/gpu/drm/bridge/synopsys/dw-dp.c | 34 +++++++++++++++++++++++++++++++--
 1 file changed, 32 insertions(+), 2 deletions(-)

diff --git a/drivers/gpu/drm/bridge/synopsys/dw-dp.c b/drivers/gpu/drm/bridge/synopsys/dw-dp.c
index 59c472407d24..136032d44100 100644
--- a/drivers/gpu/drm/bridge/synopsys/dw-dp.c
+++ b/drivers/gpu/drm/bridge/synopsys/dw-dp.c
@@ -1534,6 +1534,7 @@ static int dw_dp_bridge_atomic_check(struct drm_bridge *bridge,
 				     struct drm_connector_state *conn_state)
 {
 	struct drm_display_mode *adjusted_mode = &crtc_state->adjusted_mode;
+	unsigned int out_bus_format = bridge_state->output_bus_cfg.format;
 	struct dw_dp *dp = bridge_to_dp(bridge);
 	struct dw_dp_bridge_state *state;
 	const struct dw_dp_output_format *fmt;
@@ -1544,7 +1545,10 @@ static int dw_dp_bridge_atomic_check(struct drm_bridge *bridge,
 	state = to_dw_dp_bridge_state(bridge_state);
 	mode = &state->mode;
 
-	fmt = dw_dp_get_output_format(bridge_state->output_bus_cfg.format);
+	if (out_bus_format == MEDIA_BUS_FMT_FIXED)
+		out_bus_format = bridge_state->input_bus_cfg.format;
+
+	fmt = dw_dp_get_output_format(out_bus_format);
 	if (!fmt)
 		return -EINVAL;
 
@@ -1829,6 +1833,32 @@ static u32 *dw_dp_bridge_atomic_get_output_bus_fmts(struct drm_bridge *bridge,
 	return output_fmts;
 }
 
+static u32 *
+dw_dp_bridge_atomic_get_input_bus_fmts(struct drm_bridge *bridge,
+				       struct drm_bridge_state *bridge_state,
+				       struct drm_crtc_state *crtc_state,
+				       struct drm_connector_state *conn_state,
+				       u32 output_fmt,
+				       unsigned int *num_input_fmts)
+{
+	/*
+	 * MEDIA_BUS_FMT_FIXED means the downstream bridge does not constrain
+	 * the bus format. In that case, advertise all formats supported by the
+	 * DP link so the upstream encoder can negotiate the best match.
+	 */
+	if (output_fmt == MEDIA_BUS_FMT_FIXED)
+		return dw_dp_bridge_atomic_get_output_bus_fmts(bridge,
+							       bridge_state,
+							       crtc_state,
+							       conn_state,
+							       num_input_fmts);
+
+	return drm_atomic_helper_bridge_propagate_bus_fmt(bridge, bridge_state,
+							 crtc_state, conn_state,
+							 output_fmt,
+							 num_input_fmts);
+}
+
 static struct drm_bridge_state *dw_dp_bridge_atomic_duplicate_state(struct drm_bridge *bridge)
 {
 	struct dw_dp_bridge_state *state;
@@ -1882,7 +1912,7 @@ static const struct drm_bridge_funcs dw_dp_bridge_funcs = {
 	.atomic_duplicate_state = dw_dp_bridge_atomic_duplicate_state,
 	.atomic_destroy_state = drm_atomic_helper_bridge_destroy_state,
 	.atomic_create_state = drm_atomic_helper_bridge_create_state,
-	.atomic_get_input_bus_fmts = drm_atomic_helper_bridge_propagate_bus_fmt,
+	.atomic_get_input_bus_fmts = dw_dp_bridge_atomic_get_input_bus_fmts,
 	.atomic_get_output_bus_fmts = dw_dp_bridge_atomic_get_output_bus_fmts,
 	.atomic_check = dw_dp_bridge_atomic_check,
 	.mode_valid = dw_dp_bridge_mode_valid,

-- 
2.53.0


