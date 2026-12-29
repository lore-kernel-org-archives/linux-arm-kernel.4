Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D3E0E606A683
	for <linux-arm-kernel@archiver.kernel.org>; Tue, 29 Dec 2026 17:46:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=nkQLjNo6;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MUZ5Xb/c
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Content-Transfer-Encoding:Cc:To:In-Reply-To:References:Message-Id:
	Content-Type:MIME-Version:Subject:Date:From:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=QiP5x530SC02rxvUunQ14+quAMMdXSqiuTSzj149N4A=; b=nkQLjNo6scZUcUjGOvkJs5iCDn
	vnO/EYPjKqvLo8wDM8VoS+hVDuV+lNaVMJfYiK1B6xAKzPiDIfrfrl1ys7BtevzaMkGWxUmIF+9rH
	vE1nxUTWEsGa71yTkew7eLKJ6zJvinCfzQ6pFh+SZbIW8xmjn4XRw5lkf8aTU56WWlINIC/u5mEFE
	B7HHzNe1OqRK5AMQFvFTn3sZpYMlIwpIx46jbmB3SFaAskaVkjIawVV74ofgN0h+GENhi3Jn8UUuM
	tg/UeX6MuAfI2WyyzgsZ/ND/tJijrxMn7ivyQ+CmjSk6V2/HkXePhfHNiz2p8ErciqtghIs7Fbghu
	jGRHTWyg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xibHe-00000004NTO-17xe;
	Tue, 29 Dec 2026 17:46:50 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xibHc-00000004NSZ-3ox2;
	Tue, 29 Dec 2026 17:46:48 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 4A4F4415F6;
	Tue, 29 Dec 2026 17:46:48 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798566408;
	b=2sAX+qfblvJAGCLpsysEljGv/ZXdOmVABSzqRf3WOsebR7I4CNMqq1gA6DQi+MKnlX2A
	 cQfJ3XLPUc/2pOcJ34MKNTGlyE8PqYjTpmW4fd5AGJ7ENv89knoWcQzTYnSD9n2G18tsU
	 BDz43UJW4xDZj/G4K3ZIi4Fc5q5Zx0vlSHZCtGx+uvAhMsUDH5dgBx2V33xN/P1OqMnv3
	 Ygj1ZNQ7nL396R6xD1NxVPZ2uJnJQFNyUTH9I2ZT6qwMHj54WLdiehZ9II3jKW74mA4rp
	 KzXl7gA7iAygOApkQ+I15506swSLPcsFdGzhea06qa1H05KwpFzSUSN6ynNtDIEUNNA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798566408;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=QiP5x530SC02rxvUunQ14+quAMMdXSqiuTSzj149N4A=;
	b=G+M+l8eBdFecsejScPuQsnfgADZ+AdzcuZ4exnkrN84OfTdfBD8RsayZcm74YaFUfrf8
	 8t0EZTBj7J8PJrYBKqRSnrZYSkX0Li4wmsWAsK2gVvj/0RBcNh7/gajxDUGnC+N/fTZaA
	 6AV+HMUZZcK5gj5++4AXN5K6RFNy8XI3BPA7gHnqpwE2d7PibHu2QyTKzcS5sJL+WtoJ6
	 fbehL9p+Nj7K4DLB4O2CjQ+Z575HbJ45S/X21MuoIDInjio8ZqOZ3CN7zCUotsLzqIWca
	 F7kG3kkjTWjhUdwzDc3qd1pmY+Y/+L43SNvn6Sb3E/WTOxIncximoaxI7hx2R2xHftg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 962E11F000DA;
	Tue, 29 Dec 2026 17:46:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798566408;
	bh=QiP5x530SC02rxvUunQ14+quAMMdXSqiuTSzj149N4A=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=MUZ5Xb/c/+d7Y/xvO95lAcwd5KH4QHIxNQBZk60hmVdnHaJqG3dMD/PtL5V44KXSS
	 2krJ7SrMLOA6HGCtUQzThgaavwMeUgJAlEZLAWFDRPKr9Ze8y4CEsDgrIpPQHDjX9D
	 kd6yErc2KL4bMzzqGEQiVmPzY78GzqSIcjmrAWxiPZS9abgyDjlUByrag/L0/uaj2j
	 b7qThNPLYcK3vlXSA9oL4HKZyNAJRr5fz06W28U5lyOBUmdVLRWX4GZI8hnWafLTLf
	 pS+tY1+PEPAlgkuhK4ta3enXCRRyPJ+sF7LjLSdZwLmEbLkJ1Num5OdGgtevg7cI45
	 WBu2o5vDJJuWA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 25BDF5880F;
	Tue, 29 Dec 2026 17:46:47 +0000 (UTC)
From: Brad Fitzpatrick via B4 Relay <devnull+brad.danga.com@kernel.org>
Date: Tue, 29 Dec 2026 17:46:47 +0000
Subject: [PATCH v4 1/3] dt-bindings: display: vop2: require the output
 interface id in port endpoints
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261229-bradfitz-vop2-endpoint-interface-id-v4-1-6810e8ddb453@danga.com>
References: <20261229-bradfitz-vop2-endpoint-interface-id-v4-0-6810e8ddb453@danga.com>
In-Reply-To: <20261229-bradfitz-vop2-endpoint-interface-id-v4-0-6810e8ddb453@danga.com>
To: devicetree@vger.kernel.org, Sandy Huang <hjc@rock-chips.com>, 
 =?utf-8?q?Heiko_St=C3=BCbner?= <heiko@sntech.de>, 
 Andy Yan <andyshrk@163.com>, Chaoyi Chen <chaoyi.chen@rock-chips.com>, 
 Damon Ding <damon.ding@rock-chips.com>, David Airlie <airlied@gmail.com>, 
 Simona Vetter <simona@ffwll.ch>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>
Cc: Shawn Lin <shawn.lin@rock-chips.com>, dri-devel@lists.freedesktop.org, 
 linux-rockchip@lists.infradead.org, linux-arm-kernel@lists.infradead.org, 
 Brad Fitzpatrick <brad@danga.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798566406; l=1980;
 i=brad@danga.com; s=20261011; h=from:subject:message-id;
 bh=QkYixFbpR11Kf1Mehl80pG/PjtxRdIeotgQccrdPUGY=;
 b=ki7jjxnO4GzuiUf38hiis4lR5VwanmdFfzaLamYbDunwN/8fimQX+IH5x7sPvofw0T27ZX9YM
 VwugDOhxBMtC6LgVm97BweQWwCV9uojZK7OsYdFDfDOPnd692dDEIGF
X-Developer-Key: i=brad@danga.com; a=ed25519;
 pk=RL25YdOUenVJzQaiZDrw/Aqu9ZEwUQBon30yMHGsIKY=
X-Endpoint-Received: by B4 Relay for brad@danga.com/20261011 with
 auth_id=2018
X-Original-From: Brad Fitzpatrick <brad@danga.com>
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
Reply-To: brad@danga.com
Sender: "linux-arm-kernel" <linux-arm-kernel-bounces@lists.infradead.org>
X-Spam-Status: No, score=-20.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Brad Fitzpatrick <brad@danga.com>

The reg of an endpoint under a VOP2 video port is the output interface
id (ROCKCHIP_VOP2_EP_* from include/dt-bindings/soc/rockchip,vop2.h),
not an endpoint index. rockchip_drm_encoder_set_crtc_endpoint_id()
parses it to decide which interface mux to program, and id 0 is not a
valid interface.

The NanoPi R3S (RK3566) dts ships its HDMI port disabled with no
endpoints, so I wired it up myself and got the vp0 endpoint wrong:
reg = <0> instead of the interface id. It had passed dtbs_check, but at
runtime the interface mux was never programmed and instead I was left
debugging a mysterious port mux done timeouts and flip_done warnings
that look like a VOP2 timing bug.

I verified dtbs_check still passes on the 130 in-tree arm64 dtbs with
a vop2.

Signed-off-by: Brad Fitzpatrick <brad@danga.com>
---
 .../devicetree/bindings/display/rockchip/rockchip-vop2.yaml | 13 +++++++++++++
 1 file changed, 13 insertions(+)

diff --git a/Documentation/devicetree/bindings/display/rockchip/rockchip-vop2.yaml b/Documentation/devicetree/bindings/display/rockchip/rockchip-vop2.yaml
index 93da1fb9adc47..21a2b1248232a 100644
--- a/Documentation/devicetree/bindings/display/rockchip/rockchip-vop2.yaml
+++ b/Documentation/devicetree/bindings/display/rockchip/rockchip-vop2.yaml
@@ -112,6 +112,19 @@ properties:
         $ref: /schemas/graph.yaml#/properties/port
         description: Output endpoint of VP0/1/2/3.
 
+        patternProperties:
+          "^endpoint(@[0-9a-f]+)?$":
+            $ref: /schemas/graph.yaml#/properties/endpoint
+            description: |
+              Connection to one of the VOP2 output interfaces. The reg
+              value is the interface id, one of the ROCKCHIP_VOP2_EP_*
+              defines from dt-bindings/soc/rockchip,vop2.h.
+            properties:
+              reg:
+                minimum: 1
+            required:
+              - reg
+
     required:
       - port@0
 

-- 
2.43.0



