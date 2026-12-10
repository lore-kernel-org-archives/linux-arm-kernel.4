Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E5754606A68D
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 10 Dec 2026 11:05:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=I6bRraTs;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BQxthftF
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Content-Transfer-Encoding:Cc:To:In-Reply-To:References:Message-Id:
	Content-Type:MIME-Version:Subject:Date:From:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=Vtuo7BW8dkNh92h6LsJEwuvpvzCGmw0aIyDpiiqN1rs=; b=I6bRraTsjSR5p4SFN2t5HCjeD5
	PCyt8tCXcRVuP4t8dvPgMS9at8d6BFqugzkGr4Hq6QZ28/Qa+JGoogFVvCWnqLG8kFCdALnnrzGwe
	dx5L8q49H6IuUsxycaVGDv+9jsAU+NSIUQIUhQeBn5vtAbuKzDmKrktTAv+b+HLIqcCI/66DcPuVT
	26SmiqZ80wbsSCyJsRqVN2J21oMFGUGMq4n3Icd0fuGoO/TSEyE4klHZjH3rFEOul/XlgWY5r2DlL
	sPR0mjqXnrlGhF9BI0mUKTdBXti9zbERsMjjxCZ/Bifi3AURev+eLxg5cNBNbbquAeMGe+WU64v0b
	0aYmukaQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbby4-0000000Ee7d-3hrT;
	Thu, 10 Dec 2026 11:05:44 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbby2-0000000Ee6h-3SYT
	for linux-arm-kernel@lists.infradead.org;
	Thu, 10 Dec 2026 11:05:42 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id E5742626D5;
	Thu, 10 Dec 2026 11:05:41 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796900741;
	b=DeXy27z34IGZQMjbhBan7JczpgUXhwU9i51Ny8pjkmVJ0JYbPwFlbriX9lZbeqBXP+qe
	 L6BnUjYeFzzePYdS7ro6ceU+FV8H0npTgPKemQMKqtmgSSLC0rgftKyqzLjbUnmNHrS4H
	 nllBd4g4r0Kf+U9BBsKz0IfBaJtAy8cVsMZnLmtsIhqbGAAO1MOm95kaujvSbJnUy6akT
	 bDH2xVAO2jPz+tpEQy3IUwDauRAj7SY4Ya0QRMLbxxGscHXI4DTo9X6uzH3Ta3IMt0cp4
	 bxJ5iOL1KcaQtVvON+KzUK6o67Qm3bE9kkhu75WKLRfVVfolLmRS7KEcF/ogW4IKppw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796900741;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=Vtuo7BW8dkNh92h6LsJEwuvpvzCGmw0aIyDpiiqN1rs=;
	b=uHEaR3tHjAZh5Ix8bYwy8iAM+T+hg5i7rM8aYPA4iQAz+1y08/5GTUhb/kxq6WdTVK50
	 89nZjwYzl/oLUMqdRbaiid/sjRGHlFHqSr4Qe1gkLFdPMnYnQLhlQXoUti5ySWptHXU56
	 xsMEdWaXgjNuVMHrMKpYWJYrypOCpNZfjBG6BJ7god2bZoGhCzQANnuy43eMW7dRBllAd
	 hsGMNKOytc/0ZR2y9apcRWxssAUJelrPe4ayn1Y+61qakQorf3vSTcsIoAiCt23U0xrT4
	 cLz+EwvSkGE5NJgPKyzMDKhSAeVAd03f2D54bop/l7nKQZaaNpEJdIIGASTem3Efr/Q==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id EE2931F0092B;
	Thu, 10 Dec 2026 11:05:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796900741;
	bh=Vtuo7BW8dkNh92h6LsJEwuvpvzCGmw0aIyDpiiqN1rs=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=BQxthftFhbbEqO1Z60bhpwWnlLW8bylZmsksHvaseLY264wewlZl87hmJx/9fPkqe
	 DMwTVwQzz6KF6gfTu0Adu8om+PAz3G3MfzkRpmG4oW3MoGW/ZYieU9TnAr15r7l2+Y
	 YwGwgt3x/OHCNL3naVqYG/aoiVazIvsiY+6Mu8007Yge5+Frai9MU0JjBcD5eDZ7I4
	 7iRDI9CVnsN3sqH8fTOz+qxLVmpB9WwaEYCZ7LTF18QUaCUEOpLVyuB33PsAxwa83a
	 PzXTeBDxvJiBUfkHivPXhyWXWoy8lTTcZ+bmXP8Pv4t4fkLKDbh11Ion3XKHGWsPu6
	 ErdpRGQpmhZdQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 7748351F27;
	Thu, 10 Dec 2026 11:05:40 +0000 (UTC)
From: Fil Dunsky via B4 Relay <devnull+filipp.dunsky.gmail.com@kernel.org>
Date: Thu, 10 Dec 2026 14:05:39 +0300
Subject: [PATCH net-next v13 1/3] dt-bindings: net: Add Cortina CS7542
 network engine
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261210-b4-cs7542-ethernet-v13-1-025bff965171@gmail.com>
References: <20261210-b4-cs7542-ethernet-v13-0-025bff965171@gmail.com>
In-Reply-To: <20261210-b4-cs7542-ethernet-v13-0-025bff965171@gmail.com>
To: Andrew Lunn <andrew+netdev@lunn.ch>, 
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Linus Walleij <linusw@kernel.org>
Cc: Philipp Zabel <p.zabel@pengutronix.de>, 
 Hans Ulli Kroll <ulli.kroll@googlemail.com>, 
 Russell King <linux@armlinux.org.uk>, devicetree@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, Willem de Bruijn <willemb@google.com>, 
 netdev@vger.kernel.org, linux-kernel@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796900738; l=5626;
 i=filipp.dunsky@gmail.com; s=20260930; h=from:subject:message-id;
 bh=XXxwSSdgghvuDjQ7tqwfw+VFItLipnh8Wyz97JAYuZg=;
 b=QloA+kpTYrpdISo6bxOlg6zk8FpAh8HbMa1SA8ww/jj7e38u/CT59OLBMRECndIdKy/eet11w
 aj9swENwnI8CbuRBcugcT1o3zCuAoVFoLXrweUbzHSZb4+JZHVBC4C9
X-Developer-Key: i=filipp.dunsky@gmail.com; a=ed25519;
 pk=JAYP8e2rJ54DHOmhNtXud8rl1igAaAXoOHxtJmVXI1g=
X-Endpoint-Received: by B4 Relay for filipp.dunsky@gmail.com/20260930 with
 auth_id=1085
X-Original-From: Fil Dunsky <filipp.dunsky@gmail.com>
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
Reply-To: filipp.dunsky@gmail.com
Sender: "linux-arm-kernel" <linux-arm-kernel-bounces@lists.infradead.org>
X-Spam-Status: No, score=-19.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Fil Dunsky <filipp.dunsky@gmail.com>

Describe the register windows, interrupts, resets, GMACs and reserved
queue-manager memory. LSO and SSP share the DMA register window and
reset line. The reset IDs in the example are defined by the Cortina
CS7542 global-controls series v7.

Link: https://patch.msgid.link/179689732708.3148.2299114981460369238@kernel.org
Link: https://patch.msgid.link/20261208-cs7542-syscon-v7-0-94bc3b586968@gmail.com
Signed-off-by: Fil Dunsky <filipp.dunsky@gmail.com>
---
 .../bindings/net/cortina,cs7542-ethernet.yaml      | 157 +++++++++++++++++++++
 1 file changed, 157 insertions(+)

diff --git a/Documentation/devicetree/bindings/net/cortina,cs7542-ethernet.yaml b/Documentation/devicetree/bindings/net/cortina,cs7542-ethernet.yaml
new file mode 100644
index 000000000000..0626e7266cb7
--- /dev/null
+++ b/Documentation/devicetree/bindings/net/cortina,cs7542-ethernet.yaml
@@ -0,0 +1,157 @@
+# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
+%YAML 1.2
+---
+$id: http://devicetree.org/schemas/net/cortina,cs7542-ethernet.yaml#
+$schema: http://devicetree.org/meta-schemas/core.yaml#
+
+title: Cortina Systems CS7542 network engine
+
+maintainers:
+  - Fil Dunsky <filipp.dunsky@gmail.com>
+
+description: |
+  The CS7542 network engine contains three GMACs, the network interface (NI),
+  forwarding engine (FE), queue manager (QM), traffic manager (TM), scheduler,
+  CPU XRAM interface and packet DMA. The DMA-LSO and DMA-SSP functions
+  share a register block and reset line.
+  The three GMAC station addresses share their first five bytes in NI
+  registers; only the last byte is independent for each port.
+
+properties:
+  compatible:
+    const: cortina,cs7542-ethernet
+
+  reg:
+    items:
+      - description: NI registers
+      - description: Complete DMA-LSO and DMA-SSP registers
+      - description: FE registers and indirect table interfaces
+      - description: QM registers
+      - description: TM registers
+      - description: Scheduler registers
+      - description: CPU XRAM
+
+  reg-names:
+    items:
+      - const: ni
+      - const: dma
+      - const: fe
+      - const: qm
+      - const: tm
+      - const: sch
+      - const: xram
+
+  interrupts:
+    items:
+      - description: GMAC0 CPU receive queue interrupt
+      - description: GMAC1 CPU receive queue interrupt
+      - description: GMAC2 CPU receive queue interrupt
+
+  interrupt-names:
+    items:
+      - const: eth0
+      - const: eth1
+      - const: eth2
+
+  cortina,global-syscon:
+    $ref: /schemas/types.yaml#/definitions/phandle
+    description: Global control syscon for network drive strength and status.
+
+  resets:
+    items:
+      - description: Network interface reset.
+      - description: Forwarding engine reset.
+      - description: Traffic manager reset.
+      - description: Scheduler reset.
+      - description: Queue manager reset.
+      - description: Shared DMA-LSO/SSP reset, exclusively owned by this consumer.
+      - description: Network interface XRAM reset.
+
+  reset-names:
+    items:
+      - const: ni
+      - const: fe
+      - const: tm
+      - const: sch
+      - const: qm
+      - const: dma
+      - const: xram
+
+  memory-region:
+    maxItems: 1
+    description: Reserved no-map DDR region used by the packet queue manager.
+
+  "#address-cells":
+    const: 1
+
+  "#size-cells":
+    const: 0
+
+patternProperties:
+  "^ethernet-port@[0-2]$":
+    type: object
+    $ref: ethernet-controller.yaml#
+    unevaluatedProperties: false
+    properties:
+      reg:
+        maxItems: 1
+      phy-mode:
+        enum: [rgmii, rgmii-id, rgmii-rxid, rgmii-txid]
+    required:
+      - reg
+      - phy-mode
+
+required:
+  - compatible
+  - reg
+  - reg-names
+  - interrupts
+  - interrupt-names
+  - cortina,global-syscon
+  - resets
+  - reset-names
+  - memory-region
+  - "#address-cells"
+  - "#size-cells"
+
+additionalProperties: false
+
+examples:
+  - |
+    #include <dt-bindings/interrupt-controller/arm-gic.h>
+    #include <dt-bindings/reset/cortina,cs7542-reset.h>
+
+    ethernet@f0010000 {
+        compatible = "cortina,cs7542-ethernet";
+        reg = <0xf0010000 0x500>, <0xf0090000 0x800>,
+              <0xf0020000 0x4000>, <0xf0030000 0x400>,
+              <0xf0040000 0x800>, <0xf0060000 0x100>,
+              <0xf0400000 0x100000>;
+        reg-names = "ni", "dma", "fe", "qm", "tm", "sch", "xram";
+        interrupts = <GIC_SPI 37 IRQ_TYPE_LEVEL_HIGH>,
+                     <GIC_SPI 38 IRQ_TYPE_LEVEL_HIGH>,
+                     <GIC_SPI 39 IRQ_TYPE_LEVEL_HIGH>;
+        interrupt-names = "eth0", "eth1", "eth2";
+        cortina,global-syscon = <&global>;
+        resets = <&global CS7542_RESET_NI>,
+                 <&global CS7542_RESET_FE>,
+                 <&global CS7542_RESET_TM>,
+                 <&global CS7542_RESET_SCH>,
+                 <&global CS7542_RESET_QM>,
+                 <&global CS7542_RESET_DMA>,
+                 <&global CS7542_RESET_NI_XRAM>;
+        reset-names = "ni", "fe", "tm", "sch", "qm", "dma", "xram";
+        memory-region = <&qm_reserved>;
+        #address-cells = <1>;
+        #size-cells = <0>;
+
+        ethernet-port@1 {
+            reg = <1>;
+            /* Fixed MAC-to-switch link; peer inserts RX/TX clock delays. */
+            phy-mode = "rgmii-id";
+            fixed-link {
+                speed = <1000>;
+                full-duplex;
+            };
+        };
+    };

-- 
2.53.0



