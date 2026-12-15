Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 02AC460A2622
	for <linux-arm-kernel@archiver.kernel.org>; Tue, 15 Dec 2026 13:28:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=yO7izhiF;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=RZS79kpj
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=SVODeTDjnhHNtYQ7o6VhtjpOMf+6MkqWvU/Uolx8RcQ=; b=yO7izhiFO2ofae
	nfRypg4ps1IgoYeYjKqNHnQHqgPC7dMd+gRanIlQm9N15cfQnDAUjFrqmAI/SvefQBxIjNterQoWy
	q8r9/L76TxlaN9GTBeHOON1pdg3ttWT1NkemJxwzY+joTRBigpxp4KvydoPE19iM4x3pA5SwdboXb
	mvF08SEw1lvYphpwnUzx1BeZDScmkxUMTk2tjFAcqnpFBD417ytq9ZdTB8okvPQHAGIqxXWCDj3Rh
	4FtfUwdtME2j32c91EojAJztHeVQtOilIGpUyr7jyL6J9L0PqnttxqFeonMtw5Moo3Fv2oquOMflU
	7L568Uia+KDgPanrX5Ng==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdSZM-0000000AdXe-2HTv;
	Tue, 15 Dec 2026 13:27:52 +0000
Received: from foss.arm.com ([217.140.110.172])
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdSZE-0000000AdRt-0bVX
	for linux-arm-kernel@lists.infradead.org;
	Tue, 15 Dec 2026 13:27:46 +0000
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 79D3D497;
	Tue, 15 Dec 2026 05:27:40 -0800 (PST)
Received: from e126453.arm.com (e126453.arm.com [10.33.8.63])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id C45103F632;
	Tue, 15 Dec 2026 05:27:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1797341263; bh=s4YiJn5fgBX97KH57ezbScu46o2azmyH8Xjpms6S8tg=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:From;
	b=RZS79kpj6KadDvq6ftUweIYOJNzA95hMY04iNIvfVTyXphHZhn2oFlrJvw2HYWYC1
	 4fGKyKntDNZ99dOcvZyI92QZhdnoXREbXHLfXRSrWl6Du3IFU1L4sYgCckT36jqQOq
	 FJeBlzbBWLmrDK6rpLQFxeNLa7h4HUPXu6IX5Osg=
From: Anthony McGivern <anthony.mcgivern@arm.com>
Date: Tue, 15 Dec 2026 13:26:10 +0000
Subject: [PATCH v2 02/23] media: dt-bindings: Add Arm Mali-C720 ISP
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261215-b4-initial-upstream-candidate-v2-2-b8bde344bd84@arm.com>
References: <20261215-b4-initial-upstream-candidate-v2-0-b8bde344bd84@arm.com>
In-Reply-To: <20261215-b4-initial-upstream-candidate-v2-0-b8bde344bd84@arm.com>
To: linux-media@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org
Cc: Anthony McGivern <anthony.mcgivern@arm.com>, 
 Vincenzo Frascino <vincenzo.frascino@arm.com>, 
 Nayden Kanchev <nayden.kanchev@arm.com>, 
 Konstantin Babin <konstantin.babin@arm.com>, 
 Linus Walleij <linusw@kernel.org>, jacopo.mondi@ideasonboard.com, 
 kieran.bingham@ideasonboard.com, laurent.pinchart@ideasonboard.com, 
 dan.scally@ideasonboard.com, Sakari Ailus <sakari.ailus@linux.intel.com>, 
 Rob Herring <robh@kernel.org>, Mauro Carvalho Chehab <mchehab@kernel.org>, 
 Hans Verkuil <hverkuil@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Anthony McGivern <Anthony.McGivern@arm.com>
X-Mailer: b4 0.14.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797341254; l=3978;
 i=Anthony.McGivern@arm.com; s=20261124; h=from:subject:message-id;
 bh=JoNKJ0VN94AStNzzG/pV4J2mQUop+TlxGWsmzE2h3Ao=;
 b=IPKR8VaHcCfig4sCVZljBwdOvIZlwcFovsIqWEGwbs2D6UHy2wozP0fMXI5NALQSEPR3Wmqqz
 EWCuA11rPvfBJRwJjM3H4WNw7AFxvaEItOgDmsvs1R8hWyRH8Lhyv1g
X-Developer-Key: i=Anthony.McGivern@arm.com; a=ed25519;
 pk=cvw1HHVRuWpdkn55JpnRyCO2oGBkBWaBXcc2S3CmHTU=
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261215_052744_648613_9A858BC9 
X-CRM114-Status: GOOD (  13.18  )
X-Spam-Score: -4.4 (----)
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
X-Spam-Status: No, score=-20.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Anthony McGivern <Anthony.McGivern@arm.com>

Add the device tree binding for the Arm Mali-C720 Image Signal
Processor.

Signed-off-by: Anthony McGivern <Anthony.McGivern@arm.com>
---
 .../devicetree/bindings/media/arm,mali-c720.yaml   | 137 +++++++++++++++++++++
 1 file changed, 137 insertions(+)

diff --git a/Documentation/devicetree/bindings/media/arm,mali-c720.yaml b/Documentation/devicetree/bindings/media/arm,mali-c720.yaml
new file mode 100644
index 0000000000000000000000000000000000000000..8cfc728f534a9aa7c2d01efa1e9119c1845bfdd9
--- /dev/null
+++ b/Documentation/devicetree/bindings/media/arm,mali-c720.yaml
@@ -0,0 +1,137 @@
+# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
+%YAML 1.2
+---
+$id: http://devicetree.org/schemas/media/arm,mali-c720.yaml#
+$schema: http://devicetree.org/meta-schemas/core.yaml#
+
+title: ARM Mali-C720 Image Signal Processor
+
+maintainers:
+  - Anthony McGivern <anthony.mcgivern@arm.com>
+
+properties:
+  compatible:
+    const: arm,mali-c720
+
+  reg:
+    maxItems: 1
+
+  interrupts:
+    description: |
+      ISP main and fault interrupts. The fault interrupt is used for safety
+      applications and may be omitted if it is not connected by the integration.
+    minItems: 1
+    items:
+      - description: ISP main interrupt
+      - description: ISP fault interrupt
+
+  interrupt-names:
+    minItems: 1
+    items:
+      - const: isp
+      - const: fault
+
+  iommus:
+    items:
+      - description: Input front-end stream
+      - description: Output back-end stream
+      - description: Configuration DMA stream
+
+  clocks:
+    items:
+      - description: ISP main processing clock
+      - description: Timestamp reference clock
+
+  clock-names:
+    items:
+      - const: vclk
+      - const: refclk
+
+  resets:
+    items:
+      - description: ISP main processing clock domain reset
+
+  memory-region:
+    maxItems: 1
+
+  power-domains:
+    maxItems: 1
+
+  ports:
+    $ref: /schemas/graph.yaml#/properties/ports
+    description: Parallel video input and output ports.
+
+    properties:
+      port@0:
+        $ref: /schemas/graph.yaml#/properties/port
+        description: Input port 0
+
+      port@1:
+        $ref: /schemas/graph.yaml#/properties/port
+        description: Input port 1
+
+      port@2:
+        $ref: /schemas/graph.yaml#/properties/port
+        description: Input port 2
+
+      port@3:
+        $ref: /schemas/graph.yaml#/properties/port
+        description: Input port 3
+
+      port@4:
+        $ref: /schemas/graph.yaml#/properties/port
+        description: Full-resolution pipeline output 0
+
+      port@5:
+        $ref: /schemas/graph.yaml#/properties/port
+        description: Full-resolution pipeline output 1
+
+      port@6:
+        $ref: /schemas/graph.yaml#/properties/port
+        description: Full-resolution pipeline output 2
+
+      port@7:
+        $ref: /schemas/graph.yaml#/properties/port
+        description: Full-resolution pipeline output 3
+
+      port@8:
+        $ref: /schemas/graph.yaml#/properties/port
+        description: Raw pipeline output
+
+required:
+  - compatible
+  - reg
+  - interrupts
+  - interrupt-names
+  - clocks
+  - clock-names
+  - resets
+
+additionalProperties: false
+
+examples:
+  - |
+    isp@400000 {
+      compatible = "arm,mali-c720";
+      reg = <0x400000 0x200000>;
+      clocks = <&clk 0>, <&clk 1>;
+      clock-names = "vclk", "refclk";
+      resets = <&resets 0>;
+      memory-region = <&isp_reserved>;
+      interrupts = <0>, <1>;
+      interrupt-names = "isp", "fault";
+      power-domains = <&power 0>;
+
+      ports {
+        #address-cells = <1>;
+        #size-cells = <0>;
+
+        port@0 {
+          reg = <0>;
+          isp_in: endpoint {
+            remote-endpoint = <&csi2_rx_out>;
+          };
+        };
+      };
+    };
+...

-- 
2.55.0


