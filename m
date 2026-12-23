Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ECA3C606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Wed, 23 Dec 2026 07:34:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=NK07DxQz;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cBv/27Zr
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-Id:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=pLOVKR2N2eSMhBt8tKuyHFEx28MDBwxnludwwPaJPTM=; b=NK07DxQz2iL9lO
	AIKjF3hUUb8PlCx8JyTEF03w8eJkwKbKu3hXptQAE+MDnkZAfMvEsX5fV813q/XvUGQUVTjDJ5pEL
	BvocrO+ZUzpvin+qLQkaDfb4H2vDAfvgQy7ZNkZ7ORWF3Yi9+QJEWHQTO+P6DiyJnIZ79Mery5bBO
	63GCqdAoJqS6a8K/U6cKzmzyPEQXoo2CiOdowYQXwVGJPy5GPMisEKFllzeJj7/rhwbaP+U8URjic
	UrDKC+IDtqpgyn7NdtUDj+W/jQUINIz/Glr//Apsgf1+4RXln0bgxVVCCM/jQ9VB70gTIFPLABNPI
	sLgd6t/ssAgTraOmP2Fg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgGs2-0000000ChoE-1tAU;
	Wed, 23 Dec 2026 07:34:46 +0000
Received: from mail-pf1-x434.google.com ([2607:f8b0:4864:20::434])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgGrt-0000000Chmf-1ovn
	for linux-arm-kernel@lists.infradead.org;
	Wed, 23 Dec 2026 07:34:38 +0000
Received: by mail-pf1-x434.google.com with SMTP id d2e1a72fcca58-8f242854902so1091476b3a.1
        for <linux-arm-kernel@lists.infradead.org>; Tue, 22 Dec 2026 23:34:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798011276; x=1798616076; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=pLOVKR2N2eSMhBt8tKuyHFEx28MDBwxnludwwPaJPTM=;
        b=cBv/27ZrDz8mC9jvQTXXkHTz6kItMltP0EXPbyfRVD6Wkq5mxitRrcu9tJR4CwQM2t
         GKI0VwvRSo+sSF7ZgKKwDKiSrz97Uvo0wJlzcJmgYFiFfFFYKgS2qu/QDd9nW7sFxsfE
         VE4kQpA0gYbjCUhi/lIJnH37Zu1DmHHAn+kxCMT699dGcraqN0IYzNNDzirGDFrNo9Ao
         ytkmL2W8WwlhhaG3W/KP76yqpYOIhieIn9Qt4bU9It/p7wk8HWU1VQANJ2ZVEIohcosQ
         5rBl53CQEvHGZoFauW+/a5b4PDSS1a0N8PnoQh/TWVg1/j58/gBTCTujmvRIFZC6gEMe
         ho8g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798011276; x=1798616076;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=pLOVKR2N2eSMhBt8tKuyHFEx28MDBwxnludwwPaJPTM=;
        b=kPN0AYokPFwnxwrYV04Gi5xtS4J15Kiu/6WBICT/y6T9Rmo6kTb3zYi5i4ZCMhJxHE
         2d5iMMJATVcoCSjN2B/nrpwu7+wzlVLeCgNQqer//1gJlF3osRa6fELHa+TAggIrnskU
         Dz/CTJ+2h2zl0rZOWnusltIR672EPRFNs7axynn1gPvLZxEooVo5jH54kH1WeT33a/Mk
         NBOqNAl2d0J8I+w18d7qF8EQiHFbHbPP6R/jxsNAhIOwXYhjXYClPATQDVonPlfWEouJ
         67GMfJgExzBvFSBQNZzXeGwHzpqEh5K1GKF+NONrlUgg7tzT1XaopV2SPmZYDdtZdpwH
         QWgg==
X-Forwarded-Encrypted: i=1; AL+hErE0CosIzTiW01HhEIbn/cRDa3gn/2Fcv0LhoOvMbsPhWlqLQ0LIXvNysO9pfFmH+4ihNMLWMQT3tLINXaxI97yj@lists.infradead.org
X-Gm-Message-State: AB4q+uF1UndTmHtYFFAtiYljs28oUCgvO1quaesyg10uWvAuY5Ojj+Wo
	2Id6O9Jw90YV79vGx6CpSED0Cgb7bJh9TRlWmFgmreyk3SGCbQDKBc8t
X-Gm-Gg: AZFdTZfjAEvMlAI3RiuQPdWfNy981Dt55rLkPgPN8ZakFekM2254871Vcqy2438Hz6X
	fX23dvvZTjOP3FiaezGq3AFL+Vqldwzd3fFrL/S0BFnJfzLWwFa/5suFy0qpGYx7sg4mHhiB5Yd
	+0X3qMGH90x+KF+Gaaa1kPTCEbqoKU0yHjhrO+OC8QJVoa3DPPteNJUMaiu32tc87WR4S1kZIoQ
	F/27lpo2FR1fhfc2RRp8phdA1OGaw9KRel74IW4MJEpBMHQ5a+pQlgqsh3AJqs8TvZJNXiKRzyX
	+RKAkKmoCEAVrTpDJhxQooZXewpeM3Ok8AkWw4itq+/YKlUQpx1pfJTn5NK028R//B2EGV/Kfnh
	UmmEZsdZlkkI0XtHVX/fXFAjHDeCQ43xKxwdxSFDcyWbYI1Do+hXy0FgBs75q0WmNxy9mN4X52h
	+ew+RmFPQmnxm4hTmgbZicjVBK14kMnezU15reg4gFPsOGIgzX5URYRVwv2ZBpYRbg+sv0rHzTR
	8W3P0Sz/hT4oAJmhIliyXy7B+od5hr/R2HuJ6gxfIBg5uTNRRYsyJPpOzjKCL11TwPTBwq534Zf
	bNZVB8AFRgqVj2UVwdwyB0+fE8lnv/Bfj7rJRYSyhNxL7lGJbCy/5O1CINVHlq/YVfmvv+1k92m
	Fj0z/LZdKpycSxsO/Vh+CZ/YpYwLQ2IIdXP2rYOgRDLSdugwjs0tDDJByxA==
X-Received: by 2002:a05:6a00:1882:b0:8f2:3854:ccd7 with SMTP id d2e1a72fcca58-8f274dc0437mr4223632b3a.54.1798011276336;
        Tue, 22 Dec 2026 23:34:36 -0800 (PST)
Received: from localhost.localdomain (60-250-196-139.hinet-ip.hinet.net. [60.250.196.139])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f24623a8b5sm10174763b3a.9.2026.12.22.23.34.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 23:34:35 -0800 (PST)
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
Subject: [PATCH v7 1/2] dt-bindings: dma: nuvoton,ma35d1-pdma: Document MA35D1 PDMA controller
Date: Wed, 23 Dec 2026 15:34:26 +0800
Message-Id: <20261223073427.4053504-2-shanchun1218@gmail.com>
X-Mailer: git-send-email 2.25.1
In-Reply-To: <20261223073427.4053504-1-shanchun1218@gmail.com>
References: <20261223073427.4053504-1-shanchun1218@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261222_233437_475652_A0CEF7C4 
X-CRM114-Status: GOOD (  12.60  )
X-Spam-Score: -1.9 (-)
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


