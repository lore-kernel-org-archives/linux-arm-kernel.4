Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BA067606A31F
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 28 Dec 2026 22:26:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=YzARhT+P;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=O1QY9qjw
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Content-Transfer-Encoding:Cc:To:In-Reply-To:References:Message-Id:
	Content-Type:MIME-Version:Subject:Date:From:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=u5guApRwWZjn2KDswNC+vaeQbGgHUFV5bshvzemyqaI=; b=YzARhT+PqFHRP7YK/FgOFQNSLC
	AclfebwxkZ6JF6N2uN4wEpvn74RQgys3F3PstlKKB3v8TdOJyAY3hTdIkgIsBg9DD0u/xmYcG/lfO
	yn4Vl0SEhCnrpeQXFDbnhuNN2EwPZphzZ6ZNwdK66bWEqSso5Uk4EVzDaEOUd+95TR2QgnFlqTk3e
	gcF00ZbAzZYCwi/nmNxUtQIV4G1mugYgqrUARQSWqKcj/JBXRyptiKYEIBFj/vBTtWHBRTEEnxfNe
	nqOtELadzPyuW0WUOh7H6UqCypkTXYImGFzDVKjlmpTJv3k32enAgmmF8oUF35DkG1MRWQg6PIYHx
	hBvpQVyQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiJAi-000000033qn-0z1W;
	Mon, 28 Dec 2026 22:26:28 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiJA8-000000033kk-0pSe;
	Mon, 28 Dec 2026 22:25:52 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 8A751611DD;
	Mon, 28 Dec 2026 22:25:51 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798496751;
	b=YK7r4u22nqM1khh/Ft9UUQ4e+2IBhyZqCfVXEYn3MU6CpU6aHLYfNmIZAh0rj/EKG1M5
	 UkPDv5iKpw1OPguhQeFIiqlCm3U0NYjYrPhOJIRkRq1oZDrTpXUNcJX6MYjZJEQNkfjkm
	 8paDChLiCi/GPVpzs4Hbfc1pnILV6fqxCDHkT4/d2j/asiK6BrNbv0ucsP/17hJPlEFXh
	 m854wWZDNi2c0uxsWuTFmyT1HxCOPtIRF+emp97+HVje5JTh/k4x5tQcaKGby03LyztGk
	 Rmd106t4m7G6UCXSADFdR2lXUSKOl9SfScr7nBXPR4loDJoH3yS1wue9ViluUa/rIEg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798496751;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=u5guApRwWZjn2KDswNC+vaeQbGgHUFV5bshvzemyqaI=;
	b=bhNnq1zgnGLf3FRWn77AcI5aRe5xlRc/btQgnGZgr/RS7p3NfYzl/lIlHPwIo7oS+7OV
	 ULzhqBzW7b4B+YBEQ+ASa5977sjL4wIzxEM3Qt0s9IuPm6dR+mt40EFIqY+ZJqt2LnAqb
	 lyNvFylZd7fGz8L2QP7oNHlaHNBP091BW8TqGcnj+nyakJQGD48tUCD3yNJTvm9fBJ6vt
	 xL3XCAYMIAYO2p0tmSbNorRH1PXX7X5SigPzU1K6lFXlV1JTHSGWts1DrAt7p5Z4ObV8u
	 3VPwMRz+KSHJrcw4PjQdEmsDyiGt9FOqKbh0Epv9wva92Lw8msl8D172RE+Lhms7/Ig==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id B8FA61F000DA;
	Mon, 28 Dec 2026 22:25:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798496751;
	bh=u5guApRwWZjn2KDswNC+vaeQbGgHUFV5bshvzemyqaI=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=O1QY9qjwpsE3kzEa9rYbP6SdEFGxejvPHBejf1L2mB2TK/viy6r/GLYlWJuIO/Mkp
	 DrQEdpYeNp2q3pCnDXfuy/eXQ7/LMZ4uqvPz/fEnV69NSsiyBeBAlkHnAdplc6o9z5
	 Nfjwfn2gGL5D9SoNFhAW9h//Ka0KXPDba+YfAy+N8xJCHeVnG/udd9b+wGYwWahtmc
	 K9S50dbPlBeK7xn16jNbX6HbIOwCSPW3ilrJVpMi2Fd3gQ2m1AQNASV6HWgiaue31x
	 pB8ULSWmRiOoZuPTaaZ1w7JS3R7Hp2aoqqo1HU9LLKO8+Fq34CUdu3w8Ptf6bkC+b0
	 NXNeguMHJ2TaA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 40F005849D;
	Mon, 28 Dec 2026 22:25:50 +0000 (UTC)
From: Brad Fitzpatrick via B4 Relay <devnull+brad.danga.com@kernel.org>
Date: Mon, 28 Dec 2026 22:25:48 +0000
Subject: [PATCH v3 1/3] dt-bindings: display: vop2: require the output
 interface id in port endpoints
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261228-bradfitz-vop2-endpoint-interface-id-v3-1-71187a4b0368@danga.com>
References: <20261228-bradfitz-vop2-endpoint-interface-id-v3-0-71187a4b0368@danga.com>
In-Reply-To: <20261228-bradfitz-vop2-endpoint-interface-id-v3-0-71187a4b0368@danga.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798496748; l=1928;
 i=brad@danga.com; s=20261011; h=from:subject:message-id;
 bh=qRTmAKIP+cqlE8vIez6ZjLjAp8wxrD/3LVyfgAQmnec=;
 b=GDSEKc7QgYKsn22tmslK71HH0iY52ZFUKLCGzRcHMhWLJDw4Ld2LuSER1VHB1dm2zBGeGB9Sc
 fhxN7BzeRjOCpKICuK5JvgOEQw2xs/9nqH4tWZBC3PxpZkwYzssUtHY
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
X-Spam-Status: No, score=-14.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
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



