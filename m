Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 97947606A31F
	for <linux-arm-kernel@archiver.kernel.org>; Sun, 27 Dec 2026 16:14:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=kvcFS1CV;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SZImnetn
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Content-Transfer-Encoding:Cc:To:In-Reply-To:References:Message-Id:
	Content-Type:MIME-Version:Subject:Date:From:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=vrvLaL2PfT1ifFA3Frao0jNKqXjUjtSDr6ny4qvi7ls=; b=kvcFS1CVQWs7D4XXqFsDQp+EEs
	wbESEoaB019SqjMJPeZcPvBWshuHJq5nWVSr8RqQGDxik2CfNEyVY2oVHlx3CP5IA2h31+lp1parA
	fih4DbpUuTvoCOVumGcHn2DMghg7os6puOnTBd5EW331QiFNHdgC/KgaCsO3uNQlUQ6zxxkNxYeJ0
	Dwlv2lz7JZYe+w4k73vxTs3EIpKCBMvJw9hZaiZeq6P2zNErIW5KGO3TthWhSKYreRRhnCiod8FW5
	BfomcOdVQ/OIp3XU89cCRKPekHSI6LyKlb4MYHKdrRoZhjkynQ3UyW9ynTIupJHkuysM7Vld+RL+n
	u/ilzzyA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xhqsw-000000011JH-14n3;
	Sun, 27 Dec 2026 16:14:14 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xhqsu-000000011IS-0s5t;
	Sun, 27 Dec 2026 16:14:12 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 455F360142;
	Sun, 27 Dec 2026 16:14:11 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798388051;
	b=xv5WgyaR0LCVM9sRpTWNK0zrLvUJGrSnREyVa6AVp+HnCOIECHsncqpiyuefG81VZuGI
	 /ZubP3FZYmfEOpW8dbyzwbawfo1cxAHZ3wvm7aiFUv8TVWRKo8IhZMJZUKZloDedV92GT
	 tYpZgtFLxlctktMi+ywiMpDP5Ybmzrtcq5AJy6Ra9W/ImNrjlzAKROBnnIJ5IbMmGvKde
	 2Sq0ROlRLBlSs385GBnHeMDFKTt09YyNwN1PDK/2BLKUYm8L+7XfgjAkEt9Nv7F68B9BJ
	 YphVpWT67W0OU1b/IZvM/GrQ5BR09f7T8SINoSo2ConUiKy83DDAOu1VdvOZ/9pWgmQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798388051;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=vrvLaL2PfT1ifFA3Frao0jNKqXjUjtSDr6ny4qvi7ls=;
	b=liC3ftuSjuCjHl9N3QJFlYpH593+ifnSij+7QiNJSCrsF+p5b1zdh3rJGUAhQg2A/YCQ
	 yRGvUNJnaRZhYheEBb2Ur6BS6M/cD0JHaHjWF+/IEtxXtwe+NdrXBFRZm8h7Ig+2B+MuF
	 VBEcDbgnRVkGQorD94f1Jrmg/fFrvf815daV9Q4l0WOO4i8VeroBSEzQSAoQQNnh1pCq1
	 t1XNIe+F4v3N7AA02z7YOP6p3QTTipgmPGjqoBFmzwq/mSCT6DC3Y2xujpTEwSD2QV1GW
	 X7veZMfYD6QTb+Yq4Cka3p8266GgYjNltXjF818h4CcI0Hw1ky7c4vYI0djE/S1/QIA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 720591F000DB;
	Sun, 27 Dec 2026 16:14:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798388050;
	bh=vrvLaL2PfT1ifFA3Frao0jNKqXjUjtSDr6ny4qvi7ls=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=SZImnetnA+HDAa0yAE0LBUvS1DX0GjuEQWXVoUgJ6xiLTQegQYSPUqK8KemuGfV8f
	 oC7cQO01MqzdEGQArXTl4DHrX5+uObqBXLzi1mF49XlYLyX8VsuoPMAZyl/vy6lUrN
	 vFC2gVdQJbZT8CUawFEzTdbLliOO/0JHuO8WCq2DzyKY+bFSRoZCwGppc/ZzlGbIh7
	 Q8XgLQyhk1c+e1hu5mqOjiqGTJ8r+6F+sFj+31nIYRfv8fTxLZbg0xgcCzdyzM2YmV
	 TsRdBoGvoVgfQeQyuy8OD9S/pIXZriyLHGjo1cWVSpH/SVIyycQSo+zSbIa21Alb1Z
	 hylKMN7mltI1w==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 01E7858143;
	Sun, 27 Dec 2026 16:14:10 +0000 (UTC)
From: Brad Fitzpatrick via B4 Relay <devnull+brad.danga.com@kernel.org>
Date: Sun, 27 Dec 2026 16:14:10 +0000
Subject: [PATCH v2 1/3] dt-bindings: display: vop2: require the output
 interface id in port endpoints
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261227-bradfitz-vop2-endpoint-interface-id-v2-1-5b0e8bfa7c11@danga.com>
References: <20261227-bradfitz-vop2-endpoint-interface-id-v2-0-5b0e8bfa7c11@danga.com>
In-Reply-To: <20261227-bradfitz-vop2-endpoint-interface-id-v2-0-5b0e8bfa7c11@danga.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798388049; l=2326;
 i=brad@danga.com; s=20261011; h=from:subject:message-id;
 bh=I6wK3HW/U28Dntnvz98xV4NmUjtA6+Qp+3wT6d9JCNc=;
 b=KbmYdbxXpVo17uBtJQ6R/PP1a+DtAPqgpYUcufK0Y1DBd2V+SuFIuGXrXlngDvmBlKsPQuG07
 ZgnsBYm4XFRDL4hLhZsX2ZpKVyJj9wveoSj2orkyaJKLr8wIbXPKIX9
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
reg = <0> instead of the interface id. It passes dtbs_check, but at
runtime the interface mux is never programmed and the real cause hides
behind "Invalid interface id 0 on vp0" followed by port mux done
timeouts and flip_done warnings that look like a VOP2 timing bug.

I verified dtbs_check still passes on the 130 in-tree arm64 dtbs with
a vop2.

Signed-off-by: Brad Fitzpatrick <brad@danga.com>
---
 .../bindings/display/rockchip/rockchip-vop2.yaml       | 18 ++++++++++++++++++
 1 file changed, 18 insertions(+)

diff --git a/Documentation/devicetree/bindings/display/rockchip/rockchip-vop2.yaml b/Documentation/devicetree/bindings/display/rockchip/rockchip-vop2.yaml
index 93da1fb9adc47..4805b4a49e7f7 100644
--- a/Documentation/devicetree/bindings/display/rockchip/rockchip-vop2.yaml
+++ b/Documentation/devicetree/bindings/display/rockchip/rockchip-vop2.yaml
@@ -112,6 +112,24 @@ properties:
         $ref: /schemas/graph.yaml#/properties/port
         description: Output endpoint of VP0/1/2/3.
 
+        patternProperties:
+          "^endpoint(@[0-9a-f]+)?$":
+            $ref: /schemas/graph.yaml#/properties/endpoint
+            description: |
+              Connection to one of the VOP2 output interfaces. The reg
+              value is the interface id, one of the ROCKCHIP_VOP2_EP_*
+              defines from dt-bindings/soc/rockchip,vop2.h, and not an
+              endpoint index: the rockchip DRM code parses it to decide
+              which interface mux to program. Interface id 0 is not
+              valid, and a missing reg parses as 0, so both leave the
+              interface never enabled behind a misleading port mux
+              timeout.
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



