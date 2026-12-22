Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2B1B5606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Tue, 22 Dec 2026 09:08:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=RtjOfKvr;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nSE+bHpt
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Content-Transfer-Encoding:Cc:To:In-Reply-To:References:Message-Id:
	Content-Type:MIME-Version:Subject:Date:From:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=r4PSK1xM6JHQRDUtTC6d+93c3vjMK8xxZ1FFYCfZmC0=; b=RtjOfKvrcTKoUUoveSvVEIL2Jt
	x94riwGFJ6LxUq86dDHK8KVGgtEx8NcxdnQF0dINyePZUHNhUgNEqtSjw0K86ogx7MxWGlxFbVTDx
	rahOz2Asmk3ry3Upm6o3f9GEV5i3bLEasn24w+DbKw5LA2mOESG5lfCPHRBLuzY6+ldbCncds8Ug8
	NKUbxB7CxsXfa+e5NYSVIl2S6RGi4K9IXCyGnr5uzFSeRAyaklT60wDVM35Azmn7gQoxHAuVj+nOC
	0IVR59JjrNMzd5aSEZF1g1tsjrY53qHbTh/D1CTfmw+6RwI4sEVaVHtwKdlRPQkASu1RE+vjs4TZd
	HYizRHww==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfvrM-0000000ACUy-39mZ;
	Tue, 22 Dec 2026 09:08:41 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfvqd-0000000ABth-2smD;
	Tue, 22 Dec 2026 09:08:00 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 723D445187;
	Tue, 22 Dec 2026 09:07:55 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797930475;
	b=e18D4is4fwe7EhHoyfWQZZR5XSWx1/CgUXkBig7xt2nS2nXLFmYkY+7rNj6G/2uu7M8M
	 nIp5S4UTuZmdrCKHqoCT1KdDicukNvPS1+vhgGOgwkaT9TgUNj1mcy3t6vWMzxQ8pm+ZY
	 JmcZBSU3cOB024y3qGj/bvwwTBrw5JgxPk+B5NpFZOeNhaVh5ANkVjM8SBjyK5MY6bIcF
	 EtyH7F66U+/mvl1UWjF/GOPKRPrWu4h80JTWcyeJeoOmzBytfF7Iy9Hi5jOO6jlZPt0B0
	 mB7zXFPwgRX19cD4TgEAVAk3h8/MMFGB0UgPB3qIDAoTrqZdQ2r4wj2jrFT2TR5rPNg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797930475;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=r4PSK1xM6JHQRDUtTC6d+93c3vjMK8xxZ1FFYCfZmC0=;
	b=MsbwGKk65qF+PgDF+gYGIa/lNy2kEluTdpxqNm24+/++Q/ap6GfjqbdjxziYEp2NXBAz
	 ttplFnXQW/FejyqOBHrpPctogtWuG2taRvISCswxlQH9QFQTzLAKRXiIdR39x8KhN3WLt
	 9ZwJ68vQgOQ+1Lh9lW6kEy7PAlGlDzQ33m4woUpqT+Y/w1Cs3U8Ob4vJ4e5du4rrVz+gp
	 p/zhFYDpDi+DGzgkPjVB/itt2y8OGgdDTsyvPK/+B10nggPttZeIZbDN6fFIzXnHdr4NG
	 x9tJzDMOoggDyWyOI+XyDjbQPGCS3ojrJALzFNei9gcQOwLS6wagLZ7eGI/D1fgSY7w==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id BFC9A1F000DD;
	Tue, 22 Dec 2026 09:07:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797930475;
	bh=r4PSK1xM6JHQRDUtTC6d+93c3vjMK8xxZ1FFYCfZmC0=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=nSE+bHptlanwYomuC8em7DO9iJzwNfp6vwPGdDznam6uTF657s+xKXbG6g5Q4nfiJ
	 h3mIw9KnxPZ9nZTzweOzSNALN9JOyh94lpIOkGL5PzoKKpZiRqzaVB5VNGWYckupHF
	 GYp+bubS6XSARjTrPr6qohN5cRL8CRwBplS64iLr1o0+ohb+rtaFjRV33ktwxxLeXt
	 E3SCiSOWLzSlKa0rQ8z0sof+fd0ah98S3MA+QwD98/gYwlN8mMKn8FrDQsdpZ4RHQ6
	 TZ6j9VQUdgorrrUeHtIC4RuO9stdX5xB+nqJTMB6o5nY9VGKf5iBxW2yCfvoz1abg5
	 gTob7QftzR4fQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 4D79D566E1;
	Tue, 22 Dec 2026 09:07:54 +0000 (UTC)
From: Mayank Raut via B4 Relay <devnull+msingh2127.gmail.com@kernel.org>
Date: Tue, 22 Dec 2026 09:07:53 +0000
Subject: [PATCH v2 1/4] dt-bindings: clock: amlogic: Add SC2 PLL and
 peripheral controllers
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261222-sc2-clk-v2-1-028b71d9e1a6@gmail.com>
References: <20261222-sc2-clk-v2-0-028b71d9e1a6@gmail.com>
In-Reply-To: <20261222-sc2-clk-v2-0-028b71d9e1a6@gmail.com>
To: Neil Armstrong <neil.armstrong@linaro.org>, 
 Jerome Brunet <jbrunet@baylibre.com>, Stephen Boyd <sboyd@kernel.org>, 
 Brian Masney <bmasney+clk@redhat.com>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>
Cc: Kevin Hilman <khilman@baylibre.com>, 
 Martin Blumenstingl <martin.blumenstingl@googlemail.com>, 
 Yu Tu <yu.tu@amlogic.com>, linux-amlogic@lists.infradead.org, 
 linux-clk@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org, 
 Jian Hu <jian.hu@amlogic.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797930473; l=2142;
 i=msingh2127@gmail.com; s=20261216; h=from:subject:message-id;
 bh=oMVQ14n/YKVKNiLRjovk4hUT1ARRXhxyu0Oy/m7iwkQ=;
 b=Ao44Lem70Ecu/T/gJ6tgidMqBJd7GRWM7QkwXAG5x/61To2E6yHOqbN+q281q4uFRmdp1k04h
 RDJsqkELYsQCp56/oQEdTWHQrJCqcuqQsvnOnAWJ5m3CYeBZIvlVUyc
X-Developer-Key: i=msingh2127@gmail.com; a=ed25519;
 pk=ovdfAebwOSneWpC4XMCc7d3WfD6+yQ/WxX4HXjHzoWc=
X-Endpoint-Received: by B4 Relay for msingh2127@gmail.com/20261216 with
 auth_id=1898
X-Original-From: Mayank Raut <msingh2127@gmail.com>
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
Reply-To: msingh2127@gmail.com
Sender: "linux-arm-kernel" <linux-arm-kernel-bounces@lists.infradead.org>
X-Spam-Status: No, score=-18.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	FREEMAIL_REPLYTO_END_DIGIT,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Mayank Raut <msingh2127@gmail.com>

SC2 shares the S4 clock indices for common clocks, but uses a different
HiFi PLL fractional base and lacks the demodulator clocks. Give each
controller its own compatible without an S4 fallback.

Signed-off-by: Mayank Raut <msingh2127@gmail.com>
---
 .../devicetree/bindings/clock/amlogic,s4-peripherals-clkc.yaml      | 6 ++++--
 Documentation/devicetree/bindings/clock/amlogic,s4-pll-clkc.yaml    | 6 ++++--
 2 files changed, 8 insertions(+), 4 deletions(-)

diff --git a/Documentation/devicetree/bindings/clock/amlogic,s4-peripherals-clkc.yaml b/Documentation/devicetree/bindings/clock/amlogic,s4-peripherals-clkc.yaml
index c229e4f0c1d9..6f8cc01ff2ed 100644
--- a/Documentation/devicetree/bindings/clock/amlogic,s4-peripherals-clkc.yaml
+++ b/Documentation/devicetree/bindings/clock/amlogic,s4-peripherals-clkc.yaml
@@ -5,14 +5,16 @@
 $id: http://devicetree.org/schemas/clock/amlogic,s4-peripherals-clkc.yaml#
 $schema: http://devicetree.org/meta-schemas/core.yaml#
 
-title: Amlogic S4 Peripherals Clock Controller
+title: Amlogic S4 and SC2 Peripherals Clock Controller
 
 maintainers:
   - Yu Tu <yu.tu@amlogic.com>
 
 properties:
   compatible:
-    const: amlogic,s4-peripherals-clkc
+    enum:
+      - amlogic,s4-peripherals-clkc
+      - amlogic,sc2-peripherals-clkc
 
   reg:
     maxItems: 1
diff --git a/Documentation/devicetree/bindings/clock/amlogic,s4-pll-clkc.yaml b/Documentation/devicetree/bindings/clock/amlogic,s4-pll-clkc.yaml
index d8932ec26ca8..72507384538a 100644
--- a/Documentation/devicetree/bindings/clock/amlogic,s4-pll-clkc.yaml
+++ b/Documentation/devicetree/bindings/clock/amlogic,s4-pll-clkc.yaml
@@ -5,14 +5,16 @@
 $id: http://devicetree.org/schemas/clock/amlogic,s4-pll-clkc.yaml#
 $schema: http://devicetree.org/meta-schemas/core.yaml#
 
-title: Amlogic S4 PLL Clock Controller
+title: Amlogic S4 and SC2 PLL Clock Controller
 
 maintainers:
   - Yu Tu <yu.tu@amlogic.com>
 
 properties:
   compatible:
-    const: amlogic,s4-pll-clkc
+    enum:
+      - amlogic,s4-pll-clkc
+      - amlogic,sc2-pll-clkc
 
   reg:
     maxItems: 1

-- 
2.43.0



