Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 48871606A32E
	for <linux-arm-kernel@archiver.kernel.org>; Sun, 13 Dec 2026 10:45:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=hz4OzQD2;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hNHfz78f
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=+U12Msx/THSJM08V2D7gGhImCQeXFdCjTn3dd8zppMI=; b=hz4OzQD2xuYECI
	Sus1qnLyg8tL519pQfGkFIucBJBfL+00WhCYdmHnS+h0620aXlDpiiwJ3E8uRebE6rdsh0dX7InsY
	1mBu25W0gS2z9WpCbUIeeZELhdxqvGY647qM4T6UZJWpUfcoLKX0tQlL7JV3aiYnlOZhZVfiQIppy
	gdgQJ8XBY3WVAFCuorez6wnDTM6CF8jIDxs34g1HVK2/nx2AVetZuBus2kAMO8wEN69JmQmIkUVON
	dEkH1AarPehCJGKJ4+38eHtEQtXufgNu0bfs9AeM9fGlj1HXvanYwDG51fgWpITnPdFMSxrdzasi7
	iQ8bR0M2JZnUkjWG0Umw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xch5B-00000004cyd-12D6;
	Sun, 13 Dec 2026 10:45:33 +0000
Received: from mail-ed1-x532.google.com ([2a00:1450:4864:20::532])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xch57-00000004cw9-15vq
	for linux-arm-kernel@lists.infradead.org;
	Sun, 13 Dec 2026 10:45:31 +0000
Received: by mail-ed1-x532.google.com with SMTP id 4fb4d7f45d1cf-6c3755fe71bso1594875a12.0
        for <linux-arm-kernel@lists.infradead.org>; Sun, 13 Dec 2026 02:45:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797158727; x=1797763527; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=+U12Msx/THSJM08V2D7gGhImCQeXFdCjTn3dd8zppMI=;
        b=hNHfz78f5o4l1xeeegLqV/A1P8Q95UJGNY0vQ6rPQ/3LDttFC3wJU1RplLe3IPi6ig
         8j/qxAaPqrhIN+yhe4n1PMfkBc9lhwEUQvoijI4wDy4Jfuo2PCyQnsfKBRQp6zuiX6AL
         LzDa8foglJvSkC3Jj0yDI5YxvpkPFwGE9nel1iKeuI6LI7i0w6APGMdxlD2qywvfwQW/
         8mEfDP1FNWK/BdhntAcP9Ib0kg/v4b7e5DQnxefgxh0YWTXT8fiBDy/QPej2FtTb2vlV
         bNvq6FPlShkbSc71MRSD4aII7snsIzDjItW8EgKxjuH/KyNH23YYS53IIRxFBUOWfvJ3
         j4Tw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797158727; x=1797763527;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=+U12Msx/THSJM08V2D7gGhImCQeXFdCjTn3dd8zppMI=;
        b=Pz1tzCuj4pa6qLcWOnsnC46yqVjLesosTozO4qZEyOF/gRQbJSKjBKUJDVjF05PlB8
         j8jTLE0gFYQb5uN4hjseUzdMCO4ntrWoM1w3JCOr36HjySk5ZMQYenIKvyyDZ9ie1U+h
         rHSNTJv4AZqC5x+ZF8G426fAZ7b59TAVfztxcdsNJFtDCzGFIelyeJzDbiQVzZIZqSrT
         mW/6f20tLpAQBgrh9azQzTn9L9WGN0adgXJ5SfoSSoLWZobaWMGuc1gl5wcUPXF9nJvs
         YIUn1MRUuWSrc5YbZ5CskuKJOmFR4KbvTahW0BbibsaxvxsRJth22Ur7xvLUbpFX+6fe
         tcYQ==
X-Forwarded-Encrypted: i=1; AL+hErGcje040INDCxUANFMJAxja7oG/SUiwzn8Jhuss83JaRMvPuRBw2yG/PGJ7osiypl81Fm0elDcmuTZQbvRspHsP@lists.infradead.org
X-Gm-Message-State: AB4q+uE+OgRSrMzB46xRb+LyKX/21vDHS5B437fdeRN37N8PiIw2Hon/
	JI/t4CSicUoV3pQ0oioOFX1GsHJduLWGdnOVnm7JfIqFL+lB8GprB3Ei
X-Gm-Gg: AZFdTZcC1BBENsLtW1OtoXGsLe+nMLMbdWVxI/AwO4I4JgnETlTXa1HzoTu9ytzz454
	bL1gRhZyyOVKIOWuuR8ggkQTgNS9mU5iC6lS2wyGZ+GEfAQAOFaO3M55+f4dfH/OS7l6AQ4oub5
	WqFZ0pBZQyGMHughpysKZkYRPbjzhmNBGN2Bj7IoThwSHAPnbK6hukiDLxdvafMwG2BrWmLJ8OJ
	C4zvHTNn3n/WBZ4kWOoRQyGhDh6DknCKQ6nyZDr0nyNfY/7D71IHjnLGMbXvOWSud6cr5i95LOf
	m5sLP+kxLNdu0nQinF/wLaAQ/DjcM9f+bK+0yoaO8IuM5YleiLrVhrLy9o/PZlDDsi25Jk+L8zY
	x/UBBSXaSmQEpmA0NvlA3/oZPUSlyC03xVdhpTwoBnJD7iOqOqcO+UaaKvDHlwMGDo8oD9gwMZB
	TByyRaiupVi5yG9rPSmrCDNWT6tBwJe9hHxPD3v5Ikj+B5/AqNLlUCSiPmRo7iPF5qn+vnKkvZL
	bZWCEuf3h553eUUBLbJalcRNFHmzCuiHXvnTWDqaMM+/559u4zMwzc7WpVhkE2fP/1PbyDm4Bo0
	Zo8rlLVEX0RxzbuKI01XS5oaKMOW4kQ+0TYjOD0DUyVwu7gV
X-Received: by 2002:a05:6402:1f0a:b0:6b7:a357:3761 with SMTP id 4fb4d7f45d1cf-6c3c6c5c329mr1490649a12.31.1797158727018;
        Sun, 13 Dec 2026 02:45:27 -0800 (PST)
Received: from localhost ([2a02:8071:50c4:c600:c50d:f66:cf58:3d8d])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6c40dffc16csm966956a12.26.2026.12.13.02.45.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 02:45:26 -0800 (PST)
From: Wadim Mueller <wafgo01@gmail.com>
To: netdev@vger.kernel.org,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Florian Fainelli <florian.fainelli@broadcom.com>
Cc: Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Jie Feng <hjf3108@gmail.com>,
	William Zhang <william.zhang@broadcom.com>,
	Anand Gore <anand.gore@broadcom.com>,
	Kursad Oney <kursad.oney@broadcom.com>,
	=?UTF-8?q?Rafa=C5=82=20Mi=C5=82ecki?= <rafal@milecki.pl>,
	Russell King <linux@armlinux.org.uk>,
	bcm-kernel-feedback-list@broadcom.com,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Wadim Mueller <wafgo01@gmail.com>
Subject: [PATCH net-next v4 1/2] dt-bindings: net: Add Broadcom BCMBCA SYSTEMPORT
Date: Sun, 13 Dec 2026 11:45:14 +0100
Message-ID: <20261213104515.2030408-2-wafgo01@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261213104515.2030408-1-wafgo01@gmail.com>
References: <20261213104515.2030408-1-wafgo01@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261213_024529_448424_C7E779EF 
X-CRM114-Status: GOOD (  15.72  )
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

Add binding for the SYSTEMPORT Ethernet controller in the BCM47622 SoC
(also used in BCM6755). It uses the same UniMAC as brcm,systemport but
the DMA engine is different, so it is not compatible.

Acked-by: Conor Dooley <conor.dooley@microchip.com>
Signed-off-by: Wadim Mueller <wafgo01@gmail.com>
---
 .../net/brcm,bcm47622-systemport.yaml         | 75 +++++++++++++++++++
 1 file changed, 75 insertions(+)
 create mode 100644 Documentation/devicetree/bindings/net/brcm,bcm47622-systemport.yaml

diff --git a/Documentation/devicetree/bindings/net/brcm,bcm47622-systemport.yaml b/Documentation/devicetree/bindings/net/brcm,bcm47622-systemport.yaml
new file mode 100644
index 000000000000..e42f32445450
--- /dev/null
+++ b/Documentation/devicetree/bindings/net/brcm,bcm47622-systemport.yaml
@@ -0,0 +1,75 @@
+# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
+%YAML 1.2
+---
+$id: http://devicetree.org/schemas/net/brcm,bcm47622-systemport.yaml#
+$schema: http://devicetree.org/meta-schemas/core.yaml#
+
+title: Broadcom BCMBCA SYSTEMPORT Ethernet controller
+
+maintainers:
+  - Wadim Mueller <wafgo01@gmail.com>
+
+description:
+  SYSTEMPORT Ethernet controller in the BCM47622 SoC. BCM6755 is a
+  variant of BCM47622 with the same block and uses the same compatible.
+  Not compatible with brcm,systemport, the DMA engine is different.
+
+allOf:
+  - $ref: ethernet-controller.yaml#
+
+properties:
+  compatible:
+    const: brcm,bcm47622-systemport
+
+  reg:
+    maxItems: 1
+
+  interrupts:
+    description:
+      The block has an internal interrupt router. Software selects which
+      RDMA/TDMA events go to which of the five INTRL2 outputs, so these
+      lines have no fixed function. Only the Wake-on-LAN line is fixed.
+    items:
+      - description: interrupt router output 0
+      - description: interrupt router output 1
+      - description: interrupt router output 2
+      - description: interrupt router output 3
+      - description: interrupt router output 4
+      - description: Wake-on-LAN (magic packet) interrupt
+
+  interrupt-names:
+    items:
+      - const: intrl2-0
+      - const: intrl2-1
+      - const: intrl2-2
+      - const: intrl2-3
+      - const: intrl2-4
+      - const: wol
+
+required:
+  - compatible
+  - reg
+  - interrupts
+  - interrupt-names
+  - phy-mode
+
+unevaluatedProperties: false
+
+examples:
+  - |
+    #include <dt-bindings/interrupt-controller/arm-gic.h>
+
+    ethernet@80400000 {
+        compatible = "brcm,bcm47622-systemport";
+        reg = <0x80400000 0x10000>;
+        interrupts = <GIC_SPI 96 IRQ_TYPE_LEVEL_HIGH>,
+                     <GIC_SPI 97 IRQ_TYPE_LEVEL_HIGH>,
+                     <GIC_SPI 98 IRQ_TYPE_LEVEL_HIGH>,
+                     <GIC_SPI 99 IRQ_TYPE_LEVEL_HIGH>,
+                     <GIC_SPI 100 IRQ_TYPE_LEVEL_HIGH>,
+                     <GIC_SPI 101 IRQ_TYPE_LEVEL_HIGH>;
+        interrupt-names = "intrl2-0", "intrl2-1", "intrl2-2", "intrl2-3",
+                          "intrl2-4", "wol";
+        phy-handle = <&phy8>;
+        phy-mode = "internal";
+    };
-- 
2.56.1


