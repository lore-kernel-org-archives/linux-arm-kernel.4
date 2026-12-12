Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 75AC2606A32D
	for <linux-arm-kernel@archiver.kernel.org>; Sat, 12 Dec 2026 08:20:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=LEu8nNkI;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lt+kNU86
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Content-Transfer-Encoding:Cc:To:In-Reply-To:References:Message-Id:
	Content-Type:MIME-Version:Subject:Date:From:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=wEKVDdtj1LClrY15sej6dIZfubuhOVT0QJMaA7EP3/I=; b=LEu8nNkInp4HgYbnvkLH/peV0v
	akrRKAHgwLtyJMCU3Lsa5FqMRjVNb9Q3+YXBd2WGwsItEnWcPC18GIYLQZqBktot5YiYglcCW+Ovb
	Ez03gASghVcRUEjAY3Cs2RyVNVnxNFTIrAHf2/vtMf2q6MMPzVxUy5vRxJlt8lTBGGDxUscKcksGr
	ghAylUh6Lzv4/h22o0JZxyCAfsxAkZBFEe63H0AVryGoesaPEWS/4LH+PQ7WCmF7Vsx63OrGyb3HY
	c+t74IgWg2kiXRg1TRCehZRVZvltU8oO8p+opqYWO0oujifCTQNzo259rwvTmfnmFla1FQw6+1GWx
	CueOljkQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcIKn-00000002fsG-1RQF;
	Sat, 12 Dec 2026 08:20:01 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcIKf-00000002fnw-3Ov2;
	Sat, 12 Dec 2026 08:19:54 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 8C98341346;
	Sat, 12 Dec 2026 08:19:53 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797063593;
	b=2yr9kp91Lv7J9qQAZ7RZ4LTLqQozhzaX+Ub1U+vwFxaGv/IHiqZbSdFzUS6yezCbiRUg
	 NtkbgfMYsiGnX6LAH40O6Vrw3Fm50gAtRW5WzIXQ4ueeLjD1Ie79zsfhoH136QKi6JI38
	 OLuvx8qR18U9uREKTbAZf5JNWZhfj2eVZd28eULlxQpRfHN/U2GN1C7AfoiG51UNERkwX
	 Ldbs4FHXJVn77UpVsDAonlt6IIRfD65/VSrtOYVQEkirFqiDhVKbiBWTiUFdbKQE/CNfn
	 JPbhcJjXngHLN7s0j3vod4tSzVxo6zogzwK285F3cPRJ6/o4GvUb9y1HygelesW0DEA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797063593;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=wEKVDdtj1LClrY15sej6dIZfubuhOVT0QJMaA7EP3/I=;
	b=L8uiMmtvurHP8uSd4iWDw9yJ6Hw+SoJ50F5kwG0BWjSITX5NDYG35jz7CA8xPl2szwDF
	 whA3dYps7eaZR0ryLHIuaBbLWrogJ9XxGY7hqo07wx1OLW1iCfVHGRMEq6N15MaJvkLbd
	 lm9wSjGP/VhJU7t8xtNt5pmGVqI6dt31JjBg9I5841aqr9EZ5vYmlKGeEithBDycmU5WL
	 opJFDsOMFPRPt/latk3qJcbil8IrIlIBOyGc4oiCl3EsSqAu+f5uEfPzRnWlPfwv1+yV6
	 EFEc/pNI5mbeUsecdSnuVNr9x++4PugZNmJS5sh6+E94rh0Ewf8g3dAapeTqcbfWLVw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 099D41F01565;
	Sat, 12 Dec 2026 08:19:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797063593;
	bh=wEKVDdtj1LClrY15sej6dIZfubuhOVT0QJMaA7EP3/I=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=lt+kNU8648xmxWHjv9f+Qng3Lklii7MsBFmX0kZdnUKQncl70+jYUOb0S2vsO/qd0
	 /PF5SYvTBBHzmzymBIVPJhUQze1Wq75zLJheS594CPSDKKyLDSUnSgQ6/6yF7Seq61
	 ZrwloFKWqHr1xPtSWUdAo7UGFHAYMPS7jdz9C9fgDqURSVOQXdOASOcU++0XPMILj+
	 tgQwjFONeKRIoDLCUTquZ5YE7I4/5viDGRRWZcfutgUchmisrTqcwxvb8R7CfMPSR7
	 o+XUrv5QNL5Vvb6JAfg+sRnpTBnrV8k2H7kERJrcD6p/KL7HtnzuIRfiQgZI4m9YAy
	 N8qFfW9/SM60w==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 8667752D43;
	Sat, 12 Dec 2026 08:19:51 +0000 (UTC)
From: Fil Dunsky via B4 Relay <devnull+filipp.dunsky.gmail.com@kernel.org>
Date: Sat, 12 Dec 2026 11:19:51 +0300
Subject: [PATCH v5 3/7] dt-bindings: phy: Describe CS7542 Snow Bush SerDes
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261212-b4-cs7542-pcie-v5-3-896fa694d6f6@gmail.com>
References: <20261212-b4-cs7542-pcie-v5-0-896fa694d6f6@gmail.com>
In-Reply-To: <20261212-b4-cs7542-pcie-v5-0-896fa694d6f6@gmail.com>
To: Manivannan Sadhasivam <mani@kernel.org>, Vinod Koul <vkoul@kernel.org>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>
Cc: Jingoo Han <jingoohan1@gmail.com>, 
 Lorenzo Pieralisi <lpieralisi@kernel.org>, 
 Krzysztof Wilczynski <kwilczynski@kernel.org>, 
 Bjorn Helgaas <bhelgaas@google.com>, 
 Neil Armstrong <neil.armstrong@linaro.org>, Stephen Boyd <sboyd@kernel.org>, 
 Philipp Zabel <p.zabel@pengutronix.de>, linux-pci@vger.kernel.org, 
 linux-phy@lists.infradead.org, devicetree@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797063589; l=2439;
 i=filipp.dunsky@gmail.com; s=20260930; h=from:subject:message-id;
 bh=XyvoRMv9jrNAirimtsrVz4HGlvaTuSSQbPK+rnU+Rg4=;
 b=A0+Q0P/+/JOceo9ZPq2dZLZVQy4rSf3Z2E9m/BZnfz77dRKaD1Yb7RcCkerIswhHglzd4ax7q
 Crw0H/Y0M8UDjHZjbAPN5kPiQAyzMvlvtQX+OBWuxpH1mCfG8TM1d3u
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

Describe three Snow Bush lanes, their shared status bank, global reset
controls and reference clock. The lane block is shared by PCIe and
SATA.

Signed-off-by: Fil Dunsky <filipp.dunsky@gmail.com>
---
 .../bindings/phy/cortina,cs7542-serdes.yaml        | 67 ++++++++++++++++++++++
 1 file changed, 67 insertions(+)

diff --git a/Documentation/devicetree/bindings/phy/cortina,cs7542-serdes.yaml b/Documentation/devicetree/bindings/phy/cortina,cs7542-serdes.yaml
new file mode 100644
index 000000000000..9f7a828ebae3
--- /dev/null
+++ b/Documentation/devicetree/bindings/phy/cortina,cs7542-serdes.yaml
@@ -0,0 +1,67 @@
+# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
+%YAML 1.2
+---
+$id: http://devicetree.org/schemas/phy/cortina,cs7542-serdes.yaml#
+$schema: http://devicetree.org/meta-schemas/core.yaml#
+
+title: Cortina Systems CS7542 Snow Bush SerDes
+
+maintainers:
+  - Fil Dunsky <filipp.dunsky@gmail.com>
+
+description: |
+  Three Snow Bush SerDes lanes shared by the PCIe and SATA controllers.
+  The PHY specifier is the lane number, 0 through 2. The status resource
+  contains the shared PHY status registers, with a stride of 0x80 bytes
+  per lane.
+
+properties:
+  compatible:
+    const: cortina,cs7542-serdes
+
+  reg:
+    items:
+      - description: Lane 0 programming registers
+      - description: Lane 1 programming registers
+      - description: Lane 2 programming registers
+      - description: Shared PHY status registers
+
+  reg-names:
+    items:
+      - const: phy0
+      - const: phy1
+      - const: phy2
+      - const: status
+
+  clocks:
+    maxItems: 1
+    description: SerDes reference clock
+
+  cortina,global-syscon:
+    $ref: /schemas/types.yaml#/definitions/phandle
+    description: Global control syscon providing lane reset and mode selection
+
+  "#phy-cells":
+    const: 1
+
+required:
+  - compatible
+  - reg
+  - reg-names
+  - clocks
+  - cortina,global-syscon
+  - "#phy-cells"
+
+additionalProperties: false
+
+examples:
+  - |
+    phy@f00a1000 {
+        compatible = "cortina,cs7542-serdes";
+        reg = <0xf00a1000 0x400>, <0xf00a5000 0x400>,
+              <0xf00a9000 0x400>, <0xf00a0e00 0x180>;
+        reg-names = "phy0", "phy1", "phy2", "status";
+        clocks = <&ref24>;
+        cortina,global-syscon = <&global>;
+        #phy-cells = <1>;
+    };

-- 
2.53.0



