Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B7A09606A32F
	for <linux-arm-kernel@archiver.kernel.org>; Sun,  6 Dec 2026 03:08:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=C0eP/mnR;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mVf40pGI
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Content-Transfer-Encoding:Cc:To:In-Reply-To:References:Message-Id:
	Content-Type:MIME-Version:Subject:Date:From:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=ALD2/CRNU1XBAoDxPkmGdebCEPp7H6ujvEcDEgHBV74=; b=C0eP/mnRG7AuX8CRScW7qi7XC6
	ZoXV9jgZ2mzvmXCXyyMhCN0YyC4AxgA/7HKNrZ4annzOedTqm5GHwlHFzbVJgbYIUCvds6/cIhzuO
	Lap+1Bdh3/CLem9bzSZREMo645My9xZpp3UF016QKWz0xL2eXSa1RckHb51MANPvqOa7vpnB8Bk/8
	VOhGN0GhR5S7XpkeyaAF1ubW/WATUrSap8INaH3jxpwXx1EPU3uRnNATounhtQxv1B5Da/ZvDYR26
	AxH0iX1ENg4WVyho7zEIL6PhGt/IaODGOO4zuDP3RjFgDDcf6a3AGCrPTw+EzE/DpFK0YlGxzPgxe
	QPzSOAJQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xa2cC-000000039r4-0Jux;
	Sun, 06 Dec 2026 03:08:40 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xa2cA-000000039oz-0XTj;
	Sun, 06 Dec 2026 03:08:38 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id F0B0A60DBB;
	Sun,  6 Dec 2026 03:08:36 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796526516;
	b=onG1nxUpmqBZ7MjUCVq6N+zlfeBYz/x3RDbJr3/OZFNYivWZ77GDKjYT9N+Yb85M0xM2
	 sa0q6e+MXZ0k8aS6D0/wQJH3EQ7IOOAlzVgIVpr4Usaqo/ejO81nFaFY99TWZ0wsAlGjP
	 5qVD3Vmmo+SE5hHlLVmKrFqeWXaMjMpsA4ScdEBGX8xZVkbyD7iSjfe/0mib/LBAq6OLA
	 A71IHjWAlAsejNjFhmrODLRdsIDCM3vyWAkvQ40IXdynYpYBddzzznGufbJS5tRiF/rrM
	 g8u+r6f+qi6GEWze6Pc2hl6uEdSORT/i/1nKEyddgVHmHaIOloQwFECtROAKmbUTpGw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796526516;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=ALD2/CRNU1XBAoDxPkmGdebCEPp7H6ujvEcDEgHBV74=;
	b=jys4Bm2sbXDuVypFwFVJAxw81d0f1K92V8xfDimTjtHDzTkdQ02929gsiDagtetH6exp
	 mcSAbJqJIBGRLdlSo/leW4b5rW44hMek3lCBDVXxNXmsCUTzYTqB0c/dxcCHr/qrv2J6u
	 U45mdnkHBa2ELk1T39T7zSlYotTgXvTKxr3fqCyewBvpUwtbkwd7N66dgMblj+PgGc/Yo
	 SENg6o7pPQMxI37ZiR3vWGlKNld7VxQqiGN12MgS5J+dKqAqh6t4J1EtghKz63J367Gxr
	 bC9KyMuXt7zJYjGlcLw8m48aFVvXLQeRbI9QeUho3iZhKPuQw/isNszuZ9tpWylD8TQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id DEF431F00A12;
	Sun,  6 Dec 2026 03:08:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796526516;
	bh=ALD2/CRNU1XBAoDxPkmGdebCEPp7H6ujvEcDEgHBV74=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=mVf40pGIciMniJBFnN1aSm7BSfpXdfH1UkBU5Di12TsH6mrbA1CCojFHodcYGm8o/
	 yhwEKEl+l99cDkR/EdyUTSbYDQ31qOtuc8mk+k6OzncGm52WnkhPS4mK8l8D0nsQnY
	 479XbEpILmlLFiV+cRjrEeivzVlZQddrJrc2/Qk9o0r82v/FL+T9X/dRVBJRyFqE/H
	 uTF/+YtqaXlLREsT7r6KCM1/d7PX0zAVC6xMgoj5JnK7fDbtFikjcFZflolP+3q9rN
	 W86ZDCX19Sk/9lqDWpJCb8iByPrXbPt4IbRllMr2G2rn2gxUWCXoXUAMDKLR6F7QMT
	 iP46rfnFIg0rQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 6A0D95058C;
	Sun,  6 Dec 2026 03:08:35 +0000 (UTC)
From: =?utf-8?q?Moln=C3=A1r_M=C3=A1t=C3=A9_via_B4_Relay?= <devnull+matemolnar88.gmail.com@kernel.org>
Date: Sun, 06 Dec 2026 04:08:34 +0100
Subject: [PATCH 3/5] drm/rockchip: vop: Use the RK3126 LVDS output bits for
 LVDS
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261206-rk3128-lvds-v1-3-09543f8e1e9f@gmail.com>
References: <20261206-rk3128-lvds-v1-0-09543f8e1e9f@gmail.com>
In-Reply-To: <20261206-rk3128-lvds-v1-0-09543f8e1e9f@gmail.com>
To: Sandy Huang <hjc@rock-chips.com>, 
 =?utf-8?q?Heiko_St=C3=BCbner?= <heiko@sntech.de>, 
 Andy Yan <andyshrk@163.com>, Chaoyi Chen <chaoyi.chen@rock-chips.com>, 
 Damon Ding <damon.ding@rock-chips.com>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>
Cc: dri-devel@lists.freedesktop.org, linux-rockchip@lists.infradead.org, 
 linux-arm-kernel@lists.infradead.org, devicetree@vger.kernel.org, 
 Albert Esteve <aesteve@redhat.com>, 
 Neil Armstrong <neil.armstrong@linaro.org>, linux-kernel@vger.kernel.org, 
 =?utf-8?q?Moln=C3=A1r_M=C3=A1t=C3=A9?= <matemolnar88@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796526513; l=2915;
 i=matemolnar88@gmail.com; s=20261206; h=from:subject:message-id;
 bh=nbgt69RcRS4WwzX+EgQc4aVAK57Ns4vpBHcL6equiYY=;
 b=gUjXQ6qQVq8QBlOuok7VpyVsuxp1lU8HFdmGvz6a+ZCCDlf1cubA5S7bmTH6bYYcl02UVkPs9
 WjQSyIKOSWnDuBpvxXRjFI/GYk8FdSme6cbWwNXaisd/5ZzOvo0CHhv
X-Developer-Key: i=matemolnar88@gmail.com; a=ed25519;
 pk=o0eaP3d+Tu4uOuWOIB+3z9PU2PVp44IJx39jgd4q4F4=
X-Endpoint-Received: by B4 Relay for matemolnar88@gmail.com/20261206 with
 auth_id=1759
X-Original-From: =?utf-8?q?Moln=C3=A1r_M=C3=A1t=C3=A9?= <matemolnar88@gmail.com>
Content-Transfer-Encoding: 8bit
X-BeenThere: linux-arm-kernel@lists.infradead.org
X-Mailman-Version: 2.1.34
Precedence: list
List-Id: <linux-arm-kernel.lists.infradead.org>
List-Archive: <http://lists.infradead.org/pipermail/linux-arm-kernel/>
List-Post: <mailto:linux-arm-kernel@lists.infradead.org>
List-Help: <mailto:linux-arm-kernel-request@lists.infradead.org?subject=help>
List-Subscribe: <http://lists.infradead.org/mailman/listinfo/linux-arm-kernel>,
 <mailto:linux-arm-kernel-request@lists.infradead.org?subject=subscribe>
Reply-To: matemolnar88@gmail.com
Sender: "linux-arm-kernel" <linux-arm-kernel-bounces@lists.infradead.org>
X-Spam-Status: No, score=-17.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	FREEMAIL_REPLYTO_END_DIGIT,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Molnár Máté <matemolnar88@gmail.com>

On RK3126/RK3128 the VOP has a separate output enable and dclk polarity
bit for LVDS in AXI_BUS_CTRL (bits 26 and 27), next to the RGB ones
(bits 24 and 25). The driver currently drives an LVDS connector through
the RGB bits, so the LVDS dclk is never inverted.

The panel then latches data on the wrong clock edge. On a Denver
TAQ-10162 tablet this shows up as stray dark pixels wherever a channel
crosses 0x7f/0x80, which looks like banding or a 16-bit picture. Setting
the LVDS bits, as the vendor U-Boot does (AXI_BUS_CTRL = 0x0c000000),
gives a clean image.

Describe the two bits for RK3126 and use them for LVDS outputs when the
VOP has them. Other VOPs keep using the RGB bits.

Signed-off-by: Molnár Máté <matemolnar88@gmail.com>
---
 drivers/gpu/drm/rockchip/rockchip_drm_vop.c | 6 ++++++
 drivers/gpu/drm/rockchip/rockchip_drm_vop.h | 2 ++
 drivers/gpu/drm/rockchip/rockchip_vop_reg.c | 2 ++
 3 files changed, 10 insertions(+)

diff --git a/drivers/gpu/drm/rockchip/rockchip_drm_vop.c b/drivers/gpu/drm/rockchip/rockchip_drm_vop.c
index 69e72727d..95dd7eb13 100644
--- a/drivers/gpu/drm/rockchip/rockchip_drm_vop.c
+++ b/drivers/gpu/drm/rockchip/rockchip_drm_vop.c
@@ -1407,6 +1407,12 @@ static void vop_crtc_atomic_enable(struct drm_crtc *crtc,
 
 	switch (s->output_type) {
 	case DRM_MODE_CONNECTOR_LVDS:
+		/* RK3126/RK3128 have separate LVDS output enable and dclk polarity bits */
+		if (VOP_HAS_REG(vop, output, lvds_en)) {
+			VOP_REG_SET(vop, output, lvds_dclk_pol, 1);
+			VOP_REG_SET(vop, output, lvds_en, 1);
+			break;
+		}
 		VOP_REG_SET(vop, output, rgb_dclk_pol, 1);
 		VOP_REG_SET(vop, output, rgb_pin_pol, pin_pol);
 		VOP_REG_SET(vop, output, rgb_en, 1);
diff --git a/drivers/gpu/drm/rockchip/rockchip_drm_vop.h b/drivers/gpu/drm/rockchip/rockchip_drm_vop.h
index f04c9731a..4c9172e73 100644
--- a/drivers/gpu/drm/rockchip/rockchip_drm_vop.h
+++ b/drivers/gpu/drm/rockchip/rockchip_drm_vop.h
@@ -106,6 +106,8 @@ struct vop_output {
 	struct vop_reg mipi_en;
 	struct vop_reg mipi_dual_channel_en;
 	struct vop_reg rgb_en;
+	struct vop_reg lvds_en;
+	struct vop_reg lvds_dclk_pol;
 };
 
 struct vop_common {
diff --git a/drivers/gpu/drm/rockchip/rockchip_vop_reg.c b/drivers/gpu/drm/rockchip/rockchip_vop_reg.c
index 72301e0a3..07f46ecec 100644
--- a/drivers/gpu/drm/rockchip/rockchip_vop_reg.c
+++ b/drivers/gpu/drm/rockchip/rockchip_vop_reg.c
@@ -233,6 +233,8 @@ static const struct vop_output rk3126_output = {
 	.hdmi_dclk_pol = VOP_REG(RK3036_AXI_BUS_CTRL, 0x1, 23),
 	.rgb_en = VOP_REG(RK3036_AXI_BUS_CTRL, 0x1, 24),
 	.rgb_dclk_pol = VOP_REG(RK3036_AXI_BUS_CTRL, 0x1, 25),
+	.lvds_en = VOP_REG(RK3036_AXI_BUS_CTRL, 0x1, 26),
+	.lvds_dclk_pol = VOP_REG(RK3036_AXI_BUS_CTRL, 0x1, 27),
 	.mipi_en = VOP_REG(RK3036_AXI_BUS_CTRL, 0x1, 28),
 	.mipi_dclk_pol = VOP_REG(RK3036_AXI_BUS_CTRL, 0x1, 29),
 };

-- 
2.43.0



