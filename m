Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 37519606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Wed, 16 Dec 2026 06:51:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=VjlG7UB+;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JASaLOFx
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-Id:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=pLOVKR2N2eSMhBt8tKuyHFEx28MDBwxnludwwPaJPTM=; b=VjlG7UB+8hDo5U
	UFCuCOCh2oJV7zOg2eS8xCZz+/x9kiSHkChCXfRe1rI0a9HgrlpotD6Md+91bhHG1luZGpJDWgUiU
	TgI1AkWT40gR9F31doopzsUxiI1xJXwCzzRFLDLmOmvVWNpzp2EjtQ56X1Ukl/Oaj+I+C4ftWqOZ6
	hIMpeMRTG1UTYQwNn4GSzb/Tg2fXtPZuyLGif+qNYUVM+o4IkAzFGfTk1BMIvUbE/3oA3wBPIPOwI
	6Z1bwEQLxi6RyKR78jHmaD03aKY923TGxfP9fMvZ4Do0xB7lw2xS+IrlnFARU1gxEjVnHL+ITjp7W
	u0ChWJjOUctLdGs5FryQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdir2-0000000CkcV-06u2;
	Wed, 16 Dec 2026 06:51:12 +0000
Received: from mail-pj1-x1031.google.com ([2607:f8b0:4864:20::1031])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdiqv-0000000CkaW-2ZvB
	for linux-arm-kernel@lists.infradead.org;
	Wed, 16 Dec 2026 06:51:06 +0000
Received: by mail-pj1-x1031.google.com with SMTP id 98e67ed59e1d1-3b41e5a1719so707307a91.3
        for <linux-arm-kernel@lists.infradead.org>; Tue, 15 Dec 2026 22:51:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797403865; x=1798008665; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=pLOVKR2N2eSMhBt8tKuyHFEx28MDBwxnludwwPaJPTM=;
        b=JASaLOFxv5I5FMYn2Aawfk1l1CaTWhDcSOrVOhGDJiqkBKjQVG3kShdDl3mG1bG7Ri
         kO/AZ2WzTe5gAIdUwnfgn5mnDiCDKwzfsarRZkLphE5afbFRrKZPyQxkhyckxyJYCV3a
         AClYTR2HA9P+H0ODkezNBl5GBu3tMAbQW1d/SuzhJIKYvYvuSQsfnZtNFu5Y2v3PeNIp
         2EFsqov59LoDqm6XffC1+wnPayLF1PP5LpzoiJhCRBFa5A9eKU3VO1feFh2U78FpbQfc
         oKjbrFLGHSnJdqZ4xAYhJTNl60XcqaBcbIZ1o3p1kqcxzk9wI8b1+NPJlHIpBur7roCD
         mbmQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797403865; x=1798008665;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=pLOVKR2N2eSMhBt8tKuyHFEx28MDBwxnludwwPaJPTM=;
        b=grfMrIe/IL/qxz2oWBaVymqrBGA91SMQhDiomZYt2SLf/ySbLFTwVPjCHGiAY464RU
         TYrufvuP8RlXUlAlf9rLGAiSkJLDMisjcQ3DtApNO6yyEVghkgLe4ronCGQuazTevxzm
         sXSLfskVHyZnV8yYqtHsKH4voaNRJHqzfxFniVLC06k/mMpSRGG6HcMcoNwcJ8RIpFad
         sNA29E3U9oYzk5UV9AFKYPTSTuqVT99/p7ihYljTAdmgr9ibrK8nt181mPP1IRMYfLDh
         Wrp5vE0nZ4ifaLWZS+PZVcjF6X02vnp5dtsF7K3pjhRWGOjsYCbZb4/M07jRE5yWFW1X
         HGZg==
X-Forwarded-Encrypted: i=1; AL+hErFC6Uo3++A5QZC0jV+OGCZxyDDVIFnLFYDFYwQg4ipPEx/Dn1zKjrgIsKCodD46G9nHm27Qx91xE6+e47Vooy8U@lists.infradead.org
X-Gm-Message-State: AB4q+uFg5yH4QKEFit8WWoi6adgcy/zLGicBfwj6//bUYKwP9mGPyCbW
	HaoVRI9BEhQh41Bkesq4Ghd78TZ0xdI+jDaBs2XpyNvFmNycCtEwtXiG
X-Gm-Gg: AZFdTZcsHppjArO4h8YNoS9lA2IfDpyhKCwKcf+tcZEGRpuJRrVK4kBx8YSJh+60B8h
	jD9tpvd+SEl0hbrtaECJVZ+aZxXJ9JC/ZiSHuFjzYdqIBPr7r50zp9wPSDx9/cDzsTcvetMzMn9
	UtdjtMfFQ3d45sBXlK0lhfHzWm95U02y80LVr2LEkImYLxMvMccvuDJpR0IQiONyvrZ1Q+Lk7WX
	VbZdyJEnlmQpClqXx2ewMKbH/TK7ucuWGW+yU5j+lqk8xrkYL88O1OyFntWwlJ9W1ppPhy9xuyO
	4m0jxuwUsbSILRLEu9j6fK5EkHTJoWrhied45cYxKcFuJQEvWmVal2n8sih2MMAIuMY/EZe5KDm
	55PeZdRRzMoV6ZW5zkpcrc4qzr7lgCTm8BqLOoWfXPtBPVpCIPymzKNzfFfvo0M/twF7buNSfcl
	TDv4frzITQ/ogxZgP8njQ7t8eVop552mXI9i79BT1P6yy1wrT+5ZqMp9cLg9WnUAyBPS5aarkJ7
	GlKMOKU6cLdnZhvAhf7cQqwJ822noZcC0CQyCYF6J4XQG/QA3WSoWA4d5XtmygxmOxHh7MZVLRr
	EonTH8NTnACkQSoJP9FLR35qM3j9RTTz65i92gLroRlX0IRowetTZiAD4rLwW36XaAntySBqBnw
	VW3ceuNWCwnE/pTHfF2+GZnaF9mRUACsMUIGN
X-Received: by 2002:a17:90a:d342:b0:3b0:ae41:2711 with SMTP id 98e67ed59e1d1-3b946078850mr1161764a91.24.1797403863506;
        Tue, 15 Dec 2026 22:51:03 -0800 (PST)
Received: from localhost.localdomain (60-250-196-139.hinet-ip.hinet.net. [60.250.196.139])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f511ee0c82sm33339885ad.45.2026.12.15.22.51.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 22:51:03 -0800 (PST)
From: Shan-Chun Hung <shanchun1218@gmail.com>
To: ychuang3@nuvoton.com,
	schung@nuvoton.com,
	vkoul@kernel.org,
	Frank.Li@kernel.org,
	robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org,
	kees@kernel.org,
	gustavoars@kernel.org,
	linux-arm-kernel@lists.infradead.org,
	dmaengine@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-hardening@vger.kernel.org,
	Markus.Elfring@web.de
Cc: Shan-Chun Hung <shanchun1218@gmail.com>,
	Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>,
	Frank Li <Frank.Li@nxp.com>
Subject: [PATCH v6 1/2] dt-bindings: dma: nuvoton,ma35d1-pdma: Document MA35D1 PDMA controller
Date: Wed, 16 Dec 2026 14:50:48 +0800
Message-Id: <20261216065049.2006988-2-shanchun1218@gmail.com>
X-Mailer: git-send-email 2.25.1
In-Reply-To: <20261216065049.2006988-1-shanchun1218@gmail.com>
References: <20261216065049.2006988-1-shanchun1218@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261215_225105_656271_23BC53A8 
X-CRM114-Status: GOOD (  12.71  )
X-Spam-Score: -1.8 (-)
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
X-Spam-Status: No, score=-16.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Add binding for Nuvoton MA35D1 PDMA controller.

Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Reviewed-by: Frank Li <Frank.Li@nxp.com>
Signed-off-by: Shan-Chun Hung <shanchun1218@gmail.com>
---
 .../bindings/dma/nuvoton,ma35d1-pdma.yaml     | 71 +++++++++++++++++++
 1 file changed, 71 insertions(+)
 create mode 100644 Documentation/devicetree/bindings/dma/nuvoton,ma35d1-pdma.yaml

diff --git a/Documentation/devicetree/bindings/dma/nuvoton,ma35d1-pdma.yaml b/Documentation/devicetree/bindings/dma/nuvoton,ma35d1-pdma.yaml
new file mode 100644
index 000000000000..eff843a0dea4
--- /dev/null
+++ b/Documentation/devicetree/bindings/dma/nuvoton,ma35d1-pdma.yaml
@@ -0,0 +1,71 @@
+# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
+%YAML 1.2
+---
+$id: http://devicetree.org/schemas/dma/nuvoton,ma35d1-pdma.yaml#
+$schema: http://devicetree.org/meta-schemas/core.yaml#
+
+title: Nuvoton MA35D1 PDMA controller
+
+description:
+  The MA35D1 SoC has four Peripheral DMA (PDMA) controllers. Each controller
+  has 10 channels and performs memory-to-memory, memory-to-peripheral and
+  peripheral-to-memory transfers.
+
+maintainers:
+  - Shan-Chun Hung <shanchun1218@gmail.com>
+
+allOf:
+  - $ref: dma-controller.yaml#
+
+properties:
+  compatible:
+    const: nuvoton,ma35d1-pdma
+
+  reg:
+    maxItems: 1
+
+  clocks:
+    maxItems: 1
+
+  interrupts:
+    maxItems: 1
+
+  resets:
+    maxItems: 1
+
+  "#dma-cells":
+    const: 2
+    description:
+      The first cell is the PDMA channel number. The second cell is the
+      peripheral request source number, as listed in the reference manual.
+
+required:
+  - compatible
+  - reg
+  - clocks
+  - interrupts
+  - "#dma-cells"
+
+unevaluatedProperties: false
+
+examples:
+  - |
+    #include <dt-bindings/interrupt-controller/arm-gic.h>
+    #include <dt-bindings/clock/nuvoton,ma35d1-clk.h>
+    #include <dt-bindings/reset/nuvoton,ma35d1-reset.h>
+
+    soc {
+        #address-cells = <2>;
+        #size-cells = <2>;
+
+        dma-controller@40080000 {
+            compatible = "nuvoton,ma35d1-pdma";
+            reg = <0x0 0x40080000 0x0 0x2000>;
+            clocks = <&clk PDMA0_GATE>;
+            interrupts = <GIC_SPI 18 IRQ_TYPE_LEVEL_HIGH>;
+            resets = <&sys MA35D1_RESET_PDMA0>;
+            #dma-cells = <2>;
+        };
+    };
+
+...
-- 
2.25.1


