Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DD960606A322
	for <linux-arm-kernel@archiver.kernel.org>; Tue,  1 Dec 2026 16:35:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=L9xaRdtR;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WoF0yWVp
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Content-Transfer-Encoding:Cc:To:In-Reply-To:References:Message-Id:
	Content-Type:MIME-Version:Subject:Date:From:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=uo5mgoFVh/nz99bhI1J3gEN2tUrTZRRCqBIMb5w0TWY=; b=L9xaRdtRCug9lNLTn0fXQdpD1t
	Umz/6LqCrBZVmjPYCze/ekFtuBFQIlyMXPRSHPIGWJ79Uz9q9iQ/gtj/vDx2XvA8whYsAwi/c8LM6
	74m5yYPHrxIDBAn8zU6WCgBYdjE+4//HLJahC9FN8VCSdCM2AMyjjLDyREqM5arLzWfnr+TVXLOnO
	pP35Wr55HGT724ifr3cnH/EdSnYVVbt+s7zt/iOG5Q+Us4Ktnwp80QgCoZ98+qAktqqybCoVQlK9I
	BnRF3ox6XK1brfTSPFBpMwuElvxApX+9NsiPyGoiRAZlkM0rpBgjbHqwjzqKY9ZTRrmNFRYQO0NDn
	FKUBArTg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYQp1-00000008k4U-0aMR;
	Tue, 01 Dec 2026 16:35:15 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYQoz-00000008k3h-3YlE;
	Tue, 01 Dec 2026 16:35:13 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 803136142F;
	Tue,  1 Dec 2026 16:35:12 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796142911;
	b=IwyxAyd9pV7MPq2960Fpmf5OYdw1PlnSk/9DVxw+xJjRLpf6cgdw70Mh4A4zKHTGphVu
	 GjSFE/CMzqz3ghuJg3eFB45S6s6skRd7hqzktIIpEpXS5QF5DbT10WO/fxKiJv5MWsmki
	 juCz6r75SbK+/76KtZB7E93dnf4av3cu2LN82R/+eYHDn3WauY3DLNsYvIEm7lRng0hf0
	 KDPN0P1MVvZkUIZF2gioDdAzHw/bJbnqIY3B8r4w48gqeVZZ6nQxyr/r7BBrp3llBUW/v
	 sVc1hlwYa+z+vWVPVLcVkel2x7Fzu6Cbcbqbeczfcs/72hwao+OvtwG2HB7uW4G+biw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796142911;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=uo5mgoFVh/nz99bhI1J3gEN2tUrTZRRCqBIMb5w0TWY=;
	b=vvzoYHLfsJkVaNsqvV8y2+se8im8EQse8Tt4jMCGvnmawVE8zzOIYVLWdiqmS0Eya144
	 dC/7lKwF1oPwl0Xq5riDQG+zXHfaVmW4OVAduARmlVm3arzLRwruSZaTEqT34IHIrB45f
	 o51VDu7B58EgH8pt4G+M7RtXi11OG3fefvjwPRkxlf5q4NX2mpXPXiVIeOLY++ITqS+y5
	 6p3vwr7cy1gOXI8OabJrwM9jIlprDplXi1ftAp6euy/M4etWVh6yz0y+RJfSmPVZKRGh/
	 L2Bsbgc351T5OV82c3pFEq1+o1uVlWDsloZAkhWe/X6ORZzuAxPPmGEzGvrV3yQwpgQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 261D81F00897;
	Tue,  1 Dec 2026 16:35:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796142911;
	bh=uo5mgoFVh/nz99bhI1J3gEN2tUrTZRRCqBIMb5w0TWY=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=WoF0yWVp3KLf2wpDG3FVcPEpeY7OTDK29dr1BrKBIm0wSmui8e6oiGNuPpMrEPVzG
	 85lVzRMNwaNcW2GOrRrCtjbkn6HGxVCilHTM/4ILWvEQQlS0jNiuuwEYe/yY9kda7l
	 4BOZikxLcHgb+4oxcVNsLJgI9X4TNAbXbaaWfIIGLoaJp5dJIpRB8gPy4qn0m6BQZj
	 zMgF6Mo/b2s2kxUIcOnGJM8KIwZ4fzDcOpDoAGXAptCAeBeHNA7PIG1rzr9FUGiyCD
	 BZVKfwgiIncZE1poATHpGuSuWL77IqbUeBx+h8bXDpY4q3u7By7lcB9RrYCO8UM6l6
	 cQZuJDg27WGDQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id A1C9E4EEB9;
	Tue,  1 Dec 2026 16:35:05 +0000 (UTC)
From: Joachim Eastwood via B4 Relay <devnull+joachim.eastwood.gmail.com@kernel.org>
Date: Tue, 01 Dec 2026 17:34:41 +0100
Subject: [PATCH v2 1/4] drm/bridge: synopsys: dw-hdmi-qp: Propagate the bus
 format to the bridge input
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261201-dw-hdmi-qp-bridge_attach-v2-1-a00c3e230898@gmail.com>
References: <20261201-dw-hdmi-qp-bridge_attach-v2-0-a00c3e230898@gmail.com>
In-Reply-To: <20261201-dw-hdmi-qp-bridge_attach-v2-0-a00c3e230898@gmail.com>
To: Sandy Huang <hjc@rock-chips.com>, 
 =?utf-8?q?Heiko_St=C3=BCbner?= <heiko@sntech.de>, 
 Andy Yan <andyshrk@163.com>, Neil Armstrong <neil.armstrong@linaro.org>, 
 Robert Foss <rfoss@kernel.org>, 
 Laurent Pinchart <Laurent.pinchart@ideasonboard.com>, 
 Jernej Skrabec <jernej.skrabec@gmail.com>, 
 Luca Ceresoli <luca.ceresoli@bootlin.com>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Alexey Charkov <alchark@gmail.com>, 
 Cristian Ciocaltea <cristian.ciocaltea@collabora.com>, 
 Nicolas Frattaroli <nicolas.frattaroli@collabora.com>, 
 Dmitry Baryshkov <lumag@kernel.org>
Cc: dri-devel@lists.freedesktop.org, linux-rockchip@lists.infradead.org, 
 devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 Joachim Eastwood <joachim.eastwood@gmail.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796142904; l=1192;
 i=joachim.eastwood@gmail.com; s=20260701; h=from:subject:message-id;
 bh=iOPalVusP5eWDJmeOsrzzn588gcrHF3LGawDdsbirJI=;
 b=hWyfeNmJZcBX12lL2v6HtWhCC3iKq5ZtMJiOQvYG+vKM+9rldAdpZXckUcA90ozOP0GU38f2K
 b7ZMvFWo9mgAIpHe+yhaI8iQAlKOfCftGVJe2UyVkBXWZAhINTFM/sQ
X-Developer-Key: i=joachim.eastwood@gmail.com; a=ed25519;
 pk=ZN/8xWtdYaSd5oEfloYSZ1a+/ri0n0VZqjlEeHlbXFU=
X-Endpoint-Received: by B4 Relay for joachim.eastwood@gmail.com/20260701
 with auth_id=846
X-Original-From: Joachim Eastwood <joachim.eastwood@gmail.com>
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
Reply-To: joachim.eastwood@gmail.com
Sender: "linux-arm-kernel" <linux-arm-kernel-bounces@lists.infradead.org>
X-Spam-Status: No, score=-18.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Joachim Eastwood <joachim.eastwood@gmail.com>

Propagate the output format to the input, so the negotiated format is
available no matter what follows the bridge. There is no functional
change when dw-hdmi-qp is the last bridge, as the glue already uses the
output format in that case.

Signed-off-by: Joachim Eastwood <joachim.eastwood@gmail.com>
---
 drivers/gpu/drm/bridge/synopsys/dw-hdmi-qp.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/gpu/drm/bridge/synopsys/dw-hdmi-qp.c b/drivers/gpu/drm/bridge/synopsys/dw-hdmi-qp.c
index 9842209288369..eed249aca1e23 100644
--- a/drivers/gpu/drm/bridge/synopsys/dw-hdmi-qp.c
+++ b/drivers/gpu/drm/bridge/synopsys/dw-hdmi-qp.c
@@ -1026,6 +1026,7 @@ static void dw_hdmi_qp_bridge_hpd_disable(struct drm_bridge *bridge)
 
 static const struct drm_bridge_funcs dw_hdmi_qp_bridge_funcs = {
 	.atomic_get_output_bus_fmts = drm_atomic_helper_bridge_get_hdmi_output_bus_fmts,
+	.atomic_get_input_bus_fmts = drm_atomic_helper_bridge_propagate_bus_fmt,
 	.atomic_duplicate_state = drm_atomic_helper_bridge_duplicate_state,
 	.atomic_destroy_state = drm_atomic_helper_bridge_destroy_state,
 	.atomic_create_state = drm_atomic_helper_bridge_create_state,

-- 
2.56.1



