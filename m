Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D9E9B606A33C
	for <linux-arm-kernel@archiver.kernel.org>; Fri, 11 Dec 2026 20:49:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=FSSP9Frc;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Ho8POdAh
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=7vikGlwmFFEH+xRs6S+V4adAHTrP/DV4XyGO94qFubM=; b=FSSP9Frc0hHAvs
	UkSY5bo+KpRJrE8CfPJi3mGKO6Z40SULC/5RcY/G0QpJXf1c587s2pXVN/E6tVZebYd2FUfFDzF9y
	73esgTKxl4r9Ctdj9tn1ZikcDMlsG8j37u07MWuSuEvb5t2eW9evX37lMdCENRPG9oZ8jFwz6is5R
	uHFEqic+OtPxbLK99tHjWdVAlFqmmtfNBnVJLZeETCZnC5cmak8AZL3YT0u0IXALXe1H3EsMkWZaV
	7L6l0EiJVKArcbBD1+zwgWODuFKB0BRH1+yC+WBTw4pQXUvbr4o/sfff3/6pqRZ10BQ8jxYi6ctKK
	phj4PSHc5tyX7Ttp7auw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xc7YJ-00000001xdq-3L4i;
	Fri, 11 Dec 2026 20:49:15 +0000
Received: from mail-wm1-x32a.google.com ([2a00:1450:4864:20::32a])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xc7YB-00000001xbX-2ioV
	for linux-arm-kernel@lists.infradead.org;
	Fri, 11 Dec 2026 20:49:09 +0000
Received: by mail-wm1-x32a.google.com with SMTP id 5b1f17b1804b1-4bba5e17cbeso11105375e9.1
        for <linux-arm-kernel@lists.infradead.org>; Fri, 11 Dec 2026 12:49:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797022146; x=1797626946; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=7vikGlwmFFEH+xRs6S+V4adAHTrP/DV4XyGO94qFubM=;
        b=Ho8POdAhtLWxyi1ISqM9Aae1JNdKZtr+yhviJb7uDCdCCVvOL36bgp49dekyLFIAST
         +h7UUqTltCl5y/wfvWI9+U2JjRJ3/ib7vYJaVq+WtzqNMw0vELbXcHKHyMDM6Z7axEdw
         QiD1rXC8V+F8u4BeEErPuSguwNyOAE13hpX0rJveVHBMY/xN03po9VeWISCOrflyBb3A
         ZHOCRVEiHEiVVwWCBJmbSqrJd2L/AKi4y26U6lfXzD6L7Uu7TeNkAG0CN8dj0qJOV4Gq
         55aKnkRDMouYoY+DiqwRWE8VD2Mx1sZG1oYVjAJJK0y1HL45Fz9qJjA6qWoMK24vimDX
         /XHA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797022146; x=1797626946;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=7vikGlwmFFEH+xRs6S+V4adAHTrP/DV4XyGO94qFubM=;
        b=aI2TgUBTPoDgVycIGkDuDKhKvKUvGzvZUHYIJoFG+ZL831qZIyn/oFw2qQuqE801WB
         jAcIdcGeKk3mgpsiNM+rFU013s9aQv0tRr67S6JaVOWoEHwzJVUVPhjWXsAot0IOMlit
         JdiWnlNNor7oBA7g7Z7SW9/zAUwIWTIa9p8qf9PJ/A+d4w7/RAwWULY8noGjMJcESfl5
         s2MWMg0zG+H/BXJUrT4oN9SAkX/pyWsospPwjydJGAIpa92m2Wa95Lwg/pzm9VBEST8p
         jgzOfVv8LfJktpXkdVe7bqhY+QR3p9AACqXw8VA5E6O1F1N8sRXxxtKUiT97VA3/b7SI
         k9Xw==
X-Forwarded-Encrypted: i=1; AL+hErHZrWEVpnGjMOTIh6HSttM+ZjYzG/4mFzem5ykSYPeynbxfVXc+uX9jziyFsvgobWHlCTnvN1pF3jwOzjSfCFdU@lists.infradead.org
X-Gm-Message-State: APuU4Z/HDODPIVVgRj31e9j4tyNiwJgkG4FTeiug3YtMbboNtnxuBIp7
	602ShrDGm/rXgOA2a8pPZ5LsuLrxM+3liApbz0LpBgwXowQFeZYVSWBupHkM4CGM30c=
X-Gm-Gg: AZFdTZdR+XKnGHyLLfRW20Z5soq6A9Vd3WfuVMrsk35twLh5OtMApnnIQF0Zra4qzXi
	z8Xj5JUw7DkyvfK7cqC8BG3yx6AzC375vEROMTSDs8Wey8eXHRSHWlg6qSMlLfelZbHgTt8Pj8U
	A6+MbqFd9jEdHPoF4TqWRtWwWYtpg3nJSjwz+nr2ZkNLWc3k45Sk2UBXghuNMriZ5iri2VXQL4r
	AIClhozW/idgjPN5u12l4FNKCVZ4CICY0UXP499y9MbiShotnEM1S+hg/O1M0R6spUjHiH+HgJU
	+VrciP4acB7e6PvIga9gxTlHVRA8Lbl04h8nK6GRG60umpLQ1BZtL55l3YJW0CiV84s6FjewQ4I
	DJilEL4NTbdiq2HFSu8J6lf65Q/xVOddfJc83oecjB4ltcdLtMoyikWIa8nqg7j5TodNaTOtCqm
	JMfvVVfW8UUF884hyJIfFaOdJ/5PWBWReu1H8xKae8MdLWdKmtTxghvIVhJ3rqiXpO+yv6n2Xno
	P093mirxWdSprt5HKoEtMcg0cS8//sOn+A+PtEvt28iJYsBqPWumSa2XPM5dsHXj3HSR9XEfQRi
	r8FUAtOW4QmCBYb3dY80JUMjpZylTEVGZXad28Ve8p6irP5x9AU=
X-Received: by 2002:a05:600c:34c8:b0:4bc:587:fd64 with SMTP id 5b1f17b1804b1-4bc27b89375mr85589495e9.24.1797022145754;
        Fri, 11 Dec 2026 12:49:05 -0800 (PST)
Received: from angelo-Precision-7550 ([2.58.136.216])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc2a460e3bsm71566955e9.0.2026.12.11.12.49.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 12:49:05 -0800 (PST)
From: Angelo Compagnucci <angelo.compagnucci@gmail.com>
To: Mark Brown <broonie@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>
Cc: Daniel Palmer <daniel@thingy.jp>,
	Romain Perier <romain.perier@gmail.com>,
	linux-spi@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH 1/2] dt-bindings: spi: Add SigmaStar SSD20xD QSPI
Date: Fri, 11 Dec 2026 21:49:01 +0100
Message-ID: <20261211204902.2497797-2-angelo.compagnucci@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261211204902.2497797-1-angelo.compagnucci@gmail.com>
References: <20261211204902.2497797-1-angelo.compagnucci@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261211_124907_718045_2F422548 
X-CRM114-Status: GOOD (  18.21  )
X-Spam-Score: -2.1 (--)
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
X-Spam-Status: No, score=-21.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Add the binding of the controller of the boot SPI flash of the
SigmaStar SSD201 and SSD202D.

The controller has one register range, with the FSP command engine and
the QSPI read settings, and a memory-mapped window for reads.

It has one interrupt, raised when an FSP command ends.

It has two clock inputs:
- The SPI clock, from the PM domain. It is the flash clock (SCK).
- The clock of the read window, from CLKGEN. With this clock off, FSP
  commands still work, but a read from the window hangs the bus.

Add the binding to the MStar/SigmaStar platform entry of MAINTAINERS.

Signed-off-by: Angelo Compagnucci <angelo.compagnucci@gmail.com>
---
 .../bindings/spi/sstar,ssd20xd-qspi.yaml      | 70 +++++++++++++++++++
 MAINTAINERS                                   |  1 +
 2 files changed, 71 insertions(+)
 create mode 100644 Documentation/devicetree/bindings/spi/sstar,ssd20xd-qspi.yaml

diff --git a/Documentation/devicetree/bindings/spi/sstar,ssd20xd-qspi.yaml b/Documentation/devicetree/bindings/spi/sstar,ssd20xd-qspi.yaml
new file mode 100644
index 0000000000000..fd33dee946023
--- /dev/null
+++ b/Documentation/devicetree/bindings/spi/sstar,ssd20xd-qspi.yaml
@@ -0,0 +1,70 @@
+# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
+%YAML 1.2
+---
+$id: http://devicetree.org/schemas/spi/sstar,ssd20xd-qspi.yaml#
+$schema: http://devicetree.org/meta-schemas/core.yaml#
+
+title: SigmaStar SSD20xD SPI flash controller
+
+maintainers:
+  - Angelo Compagnucci <angelo.compagnucci@gmail.com>
+
+description:
+  The controller of the boot SPI flash. Commands go through a small
+  command engine (FSP). Reads can also go through a memory-mapped window,
+  with data on 1, 2 or 4 lines.
+
+allOf:
+  - $ref: /schemas/spi/spi-controller.yaml#
+
+properties:
+  compatible:
+    const: sstar,ssd20xd-qspi
+
+  reg:
+    items:
+      - description: FSP and QSPI registers
+      - description: Memory-mapped flash window
+
+  interrupts:
+    maxItems: 1
+
+  clocks:
+    items:
+      - description: SPI clock, the clock of the flash (SCK)
+      - description: Clock of the memory-mapped read window
+
+  clock-names:
+    items:
+      - const: spi
+      - const: mmap
+
+required:
+  - compatible
+  - reg
+  - interrupts
+  - clocks
+  - clock-names
+
+unevaluatedProperties: false
+
+examples:
+  - |
+    #include <dt-bindings/interrupt-controller/arm-gic.h>
+
+    spi@1f002c00 {
+        compatible = "sstar,ssd20xd-qspi";
+        reg = <0x1f002c00 0x400>, <0x14000000 0x1000000>;
+        interrupts = <GIC_SPI 5 IRQ_TYPE_LEVEL_HIGH>;
+        clocks = <&pm_spi_clk>, <&spi_clk>;
+        clock-names = "spi", "mmap";
+        #address-cells = <1>;
+        #size-cells = <0>;
+
+        flash@0 {
+            compatible = "spi-nand";
+            reg = <0>;
+            spi-max-frequency = <54000000>;
+            spi-rx-bus-width = <4>;
+        };
+    };
diff --git a/MAINTAINERS b/MAINTAINERS
index ac2d63d9a085e..609b3f96bb69a 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -3326,6 +3326,7 @@ T:	git https://github.com/linux-chenxing/linux.git
 F:	Documentation/devicetree/bindings/arm/mstar/*
 F:	Documentation/devicetree/bindings/clock/mstar,msc313-mpll.yaml
 F:	Documentation/devicetree/bindings/gpio/mstar,msc313-gpio.yaml
+F:	Documentation/devicetree/bindings/spi/sstar,ssd20xd-qspi.yaml
 F:	arch/arm/boot/dts/sigmastar/
 F:	arch/arm/mach-mstar/
 F:	drivers/clk/mstar/
-- 
2.53.0


