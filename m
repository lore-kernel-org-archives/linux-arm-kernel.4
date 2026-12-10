Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3AACF606C286
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 10 Dec 2026 14:06:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=nvfGhFKF;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rBBW1Uqm
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=AUobdPy4XrgbS/8EeuPapNJF9JTU66DupXXAYhG/N24=; b=nvfGhFKF6q0oeS
	zUQsQpD0rx2ntIcc7cHw+c+Dbk9qCdqwOt5r1gut8FgLUmtIiaGVqtr/B/Vi+r4XTdREi9pB1c2GG
	5VOQUwunJxXx4gR1R78zSzUDW09MdFJ7U1rT6lCkqhK6vOurslA4bMVxXMli3RyIRyos6+A1lM9T8
	L/Xc8KPQ1drKXFcvCiUhZDNd4J9YSoSmjgqVpnmvKvhLOXApV9YkBdfUJ7RsWOYWtzoP7UqynfNQT
	SqlWzGnJykwPX/Y5XhXw4ybb06SiTMFr8YQIPWgP2dUkIdxtfZv5Gb6K1N5gq+NjmriMbpOoSisJS
	3iS9hRaicwK8EUiJrVYA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbemG-0000000FPAd-2s6g;
	Thu, 10 Dec 2026 14:05:44 +0000
Received: from mail-wm1-x32c.google.com ([2a00:1450:4864:20::32c])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbeld-0000000FOL8-3eer
	for linux-arm-kernel@lists.infradead.org;
	Thu, 10 Dec 2026 14:05:15 +0000
Received: by mail-wm1-x32c.google.com with SMTP id 5b1f17b1804b1-4bbcb9bccf6so6670375e9.1
        for <linux-arm-kernel@lists.infradead.org>; Thu, 10 Dec 2026 06:05:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796911504; x=1797516304; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=AUobdPy4XrgbS/8EeuPapNJF9JTU66DupXXAYhG/N24=;
        b=rBBW1UqmzGMT/O3gEhwROgcahJAdjjvPY3svSfTAScnw4SFIRddW9M5ncNe1GVSBuL
         vSK1N09vLs0i3VWZG2tWET/Bg1dlkj2VsmRDzXZiw0Z8ZZTAqSCtO9WUHzIJ9nIcpAJO
         aM9QnMeLV2kFmh/X9FSljRvBmlOP53/ZzkvHX6cWBS4MtAzJieGHrHRtz+EhVeeYz6qz
         y9Pnl6PoWH0kdy/cS8ayXExjetUPqi6qfEZXBFmJNd7i48ndV85TEgFzc2zvYyHKrxdT
         dFTXLmaZq7a/DfbXEWJ83/LpI5hKxybuu0XKlAL5yhwoRcdawxp5qrpJumSRHUheBBN3
         n9bw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796911504; x=1797516304;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=AUobdPy4XrgbS/8EeuPapNJF9JTU66DupXXAYhG/N24=;
        b=GHlEwFf5TgeNIKuNQG/BAuaLdw8CTbGG3avSLigR//YDfOZ8d0MskNfIDI/bF8o4MI
         HE+NnAG7FUubr0dIZkYFOIR35dgJ2n3IMVyBr/Ux72mIlRSC5t9UGv7iJux8OvN48eYp
         D3veaa8K0W2jFayk12t7xtff5B4qM+SB2LYL2AdMrg99wlkUKd4BmdLDq0zao+sbE8pk
         Na+1bv8jv9oqBNXRyOVsCKryheuyoDPYG5JUy7tRMNWvPp89tPGvGDgLZFaHCgEtjpqu
         aw2rkIiZDIGVSpjaxMz3zWEMiQcLqTBLTDClP6H6t2g8li7DyGCiirb7Jl49eUJ0U7F7
         Mkog==
X-Forwarded-Encrypted: i=1; AL+hErG1k3cFPsU288JbtyVTTB2K/U6xrGvVaegmZ4114Xp8dvAecrqjYaTnqvCK64872uNahpVUiJbzJLKQ/OImplxK@lists.infradead.org
X-Gm-Message-State: APuU4Z8dN8J3O31xMmWHXFJtuadiaAD6TNUG8Ivcku4J4oy2otJfCeCQ
	YPdBK9X5BYeDkfk6Bt618UUrwUCu6DDsYiISBTwcZZsRJJ28/vUqmyCx
X-Gm-Gg: AZFdTZezUaNCCCpYLa3Ra76focUkXrUu2kGElT65UDvsQk9wUYPaFsfhKuLk4UaDh6c
	6AQc5WDXaUBbomuvgaYrAaH/z+/+oE8Nq5ZQG2QLifYu/YxKZaVUGnnbS7RHfhAjbw+DyZCK6nu
	C4Fw7wx2zlD15gO4n7vwNKZOtEKzqwMzMCboXRTr89lDrQiUod/8Ev1iHw0KK0w+HX8VBPelAUA
	Dqj369xqZrx4cH57Uhmo1DjvY69OzuyyWve8B81kmYGpsG6BH7VjQMWcoLRnHJbBXmSgCk1/sfC
	zpkLxhxwrdMkJqFMD8lzkP+ofA6RiigVuZYctMGO7ayk45zUazeQjRJjmtYeBQE7rMi6vRZ5h6c
	7FxbuX+1Z7wMSIb9RvnGfAS9aM5y6Nhm6YfUr2H5qWQaKBjGfS/2LfD0ULB9MEYuEzyVNAmz0qz
	MXer5PhCIpjRNVLGT4TG100Yg9ouHr79e6egrHHC9QFxeQv+nih+q7Ip541cmENsrWdKzXLE4a3
	xMjJZ5VLrk0s1+gbRTE3NwN2zq3Eg06c2LI8/8hzRhse28Mr0Jx7kS+iJKEqb1WDowPEmdnnDM1
	WKEr4h2XAWDGrcfa0vsSnbn1iaC8pLcEYXZMzfgUGTxbeJ6n1kynE9cp40aMUXzLl833CoSWlAq
	kly7yZsro3oTJSisO3Uu1ya/tVyLChmBSDKw=
X-Received: by 2002:a05:600c:c0d6:b0:4bc:78e:3a81 with SMTP id 5b1f17b1804b1-4bc19d5a37emr45779695e9.3.1796911503173;
        Thu, 10 Dec 2026 06:05:03 -0800 (PST)
Received: from Ansuel-XPS24.localdomain (93-34-92-103.ip49.fastwebnet.it. [93.34.92.103])
        by smtp.googlemail.com with ESMTPSA id 5b1f17b1804b1-4bc1b4a9c75sm54045965e9.3.2026.12.10.06.05.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 06:05:02 -0800 (PST)
From: Christian Marangi <ansuelsmth@gmail.com>
Date: Thu, 10 Dec 2026 15:04:30 +0100
Subject: [PATCH net-next v26 13/15] dt-bindings: net: pcs: Document support
 for Airoha Ethernet PCS
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261210-phylink-generic-pcs-v26-13-5d6de3c16e33@gmail.com>
References: <20261210-phylink-generic-pcs-v26-0-5d6de3c16e33@gmail.com>
In-Reply-To: <20261210-phylink-generic-pcs-v26-0-5d6de3c16e33@gmail.com>
To: Russell King <linux@armlinux.org.uk>, Andrew Lunn <andrew@lunn.ch>, 
 Heiner Kallweit <hkallweit1@gmail.com>, 
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
 "Russell King (Oracle)" <rmk+kernel@armlinux.org.uk>, 
 Maxime Chevallier <maxime.chevallier@bootlin.com>, 
 Willem de Bruijn <willemb@google.com>, Simon Horman <horms@kernel.org>, 
 Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>, 
 Randy Dunlap <rdunlap@infradead.org>, Andrew Lunn <andrew+netdev@lunn.ch>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Philipp Zabel <p.zabel@pengutronix.de>, 
 Lorenzo Bianconi <lorenzo@kernel.org>
Cc: netdev@vger.kernel.org, linux-kernel@vger.kernel.org, 
 linux-doc@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, linux-mediatek@lists.infradead.org, 
 Christian Marangi <ansuelsmth@gmail.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=8261; i=ansuelsmth@gmail.com;
 h=from:subject:message-id; bh=RgLIOfdpSDEhD1be2bqm+AqxWiU4zww5geBM9xgIDRM=;
 b=owEBbQGS/pANAwAKAawAHQmtv+rXAcsmYgBrGrFx8pfSbPy7BJVV8c5BdbI9RlzgJHFp+AP50
 cpU46o2yq2JATMEAAEKAB0WIQRFut3qnX9bUYK8uLmsAB0Jrb/q1wUCaxqxcQAKCRCsAB0Jrb/q
 15syB/0Yhj/ueJpkTVx4ElAnlKUweUQwMmcemxkciwSf6iHRD6JOwIypq21XG4TrKYWQof3L1f6
 mtZGRWz3HdfexVoU/jNuZcma1zgMJ724+cHtqCJyjKlvwpZ1FkHRdGZMv1Qhp9OnKlb/Q24/0fn
 b3PefS5K5dJa3ZEd6BcYYpz9jtBikgnfMlsZ/wjBG+Boz3zy0O7C1vcOjzApZLjDizwgL+1dapY
 kGj0B33tYHrDF8foKtdMqEj6NVVFBRmu5mBjY22/ZgQYAHYLZVapqMJtBuAXYYvn2+KcgD3Xcqw
 Z7ntvml9VLE30VHGpS7X70DOPowFA7xA/5vZBLpqsLx2ejud
X-Developer-Key: i=ansuelsmth@gmail.com; a=openpgp;
 fpr=45BADDEA9D7F5B5182BCB8B9AC001D09ADBFEAD7
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261210_060506_000947_895B6389 
X-CRM114-Status: GOOD (  14.12  )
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
X-Spam-Status: No, score=-16.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Document support for Airoha Ethernet PCS for AN7581 SoC.

Airoha AN7581 SoC expose multiple Physical Coding Sublayer (PCS) for
the various Serdes port supporting different Media Independent Interface
(10BASE-R, USXGMII, 2500BASE-X, 1000BASE-X, SGMII).

This follow the new PCS provider with the use of #pcs-cells property.

Signed-off-by: Christian Marangi <ansuelsmth@gmail.com>
Reviewed-by: Rob Herring (Arm) <robh@kernel.org>
---
 .../devicetree/bindings/net/pcs/airoha,pcs.yaml    | 261 +++++++++++++++++++++
 1 file changed, 261 insertions(+)

diff --git a/Documentation/devicetree/bindings/net/pcs/airoha,pcs.yaml b/Documentation/devicetree/bindings/net/pcs/airoha,pcs.yaml
new file mode 100644
index 000000000000..9c1d116c1b01
--- /dev/null
+++ b/Documentation/devicetree/bindings/net/pcs/airoha,pcs.yaml
@@ -0,0 +1,261 @@
+# SPDX-License-Identifier: GPL-2.0-only OR BSD-2-Clause
+%YAML 1.2
+---
+$id: http://devicetree.org/schemas/net/pcs/airoha,pcs.yaml#
+$schema: http://devicetree.org/meta-schemas/core.yaml#
+
+title: Airoha Ethernet PCS and Serdes
+
+maintainers:
+  - Christian Marangi <ansuelsmth@gmail.com>
+
+description:
+  Airoha AN7581 SoC expose multiple Physical Coding Sublayer (PCS) for
+  the various Serdes port supporting different Media Independent Interface
+  (10BASE-R, USXGMII, 2500BASE-X, 1000BASE-X, SGMII).
+
+properties:
+  compatible:
+    enum:
+      - airoha,an7581-pcs-eth
+      - airoha,an7581-pcs-pon
+      - airoha,an7581-pcs-pcie
+      - airoha,an7581-pcs-usb
+
+  reg:
+    minItems: 6
+    maxItems: 15
+
+  reg-names:
+    minItems: 6
+    maxItems: 15
+
+  airoha,scu:
+    $ref: /schemas/types.yaml#/definitions/phandle
+    description: phandle to the SCU node required to configure
+      the serdes line to the correct interface mode.
+
+  phys:
+    maxItems: 1
+
+  "#pcs-cells": true
+
+required:
+  - compatible
+  - reg
+  - reg-names
+  - "#pcs-cells"
+
+allOf:
+  - if:
+      properties:
+        compatible:
+          contains:
+            enum:
+              - airoha,an7581-pcs-eth
+              - airoha,an7581-pcs-pon
+
+    then:
+      properties:
+        reg:
+          items:
+            - description: PCS MAC reg
+            - description: HSGMII AN reg
+            - description: HSGMII PCS reg
+            - description: MULTI SGMII reg
+            - description: USXGMII reg
+            - description: HSGMII rate adaption reg
+            - description: PCS Analog register
+            - description: PCS PMA (Physical Medium Attachment) register
+
+        reg-names:
+          items:
+            - const: pcs_mac
+            - const: hsgmii_an
+            - const: hsgmii_pcs
+            - const: multi_sgmii
+            - const: usxgmii
+            - const: hsgmii_rate_adp
+            - const: pcs_ana
+            - const: pcs_pma
+
+        phys: false
+
+        "#pcs-cells":
+          const: 0
+
+      required:
+        - airoha,scu
+
+  - if:
+      properties:
+        compatible:
+          contains:
+            const: airoha,an7581-pcs-pcie
+
+    then:
+      properties:
+        reg:
+          items:
+            - description: PCS MAC 0 reg
+            - description: HSGMII AN 0 reg
+            - description: HSGMII PCS 0 reg
+            - description: MULTI SGMII 0 reg
+            - description: USXGMII 0 reg
+            - description: HSGMII rate adaption 0 reg
+            - description: PCS MAC 1 reg
+            - description: HSGMII AN 1 reg
+            - description: HSGMII PCS 1 reg
+            - description: MULTI SGMII 1 reg
+            - description: USXGMII 1 reg
+            - description: HSGMII rate adaption 1 reg
+            - description: PCS Analog register
+            - description: PCS PMA (Physical Medium Attachment) 0 register
+            - description: PCS PMA (Physical Medium Attachment) 1 register
+
+        reg-names:
+          items:
+            - const: pcs_mac0
+            - const: hsgmii_an0
+            - const: hsgmii_pcs0
+            - const: multi_sgmii0
+            - const: usxgmii0
+            - const: hsgmii_rate_adp0
+            - const: pcs_mac1
+            - const: hsgmii_an1
+            - const: hsgmii_pcs1
+            - const: multi_sgmii1
+            - const: usxgmii1
+            - const: hsgmii_rate_adp1
+            - const: pcs_ana
+            - const: pcs_pma0
+            - const: pcs_pma1
+
+        phys: false
+
+        "#pcs-cells":
+          const: 1
+
+      required:
+        - airoha,scu
+
+  - if:
+      properties:
+        compatible:
+          contains:
+            const: airoha,an7581-pcs-usb
+
+    then:
+      properties:
+        reg:
+          items:
+            - description: PCS MAC reg
+            - description: HSGMII AN reg
+            - description: HSGMII PCS reg
+            - description: MULTI SGMII reg
+            - description: HSGMII rate adaption reg
+            - description: PCS Analog register
+
+        reg-names:
+          items:
+            - const: pcs_mac
+            - const: hsgmii_an
+            - const: hsgmii_pcs
+            - const: multi_sgmii
+            - const: hsgmii_rate_adp
+            - const: pcs_ana
+
+        airoha,scu: false
+
+        "#pcs-cells":
+          const: 0
+
+      required:
+        - phys
+
+additionalProperties: false
+
+examples:
+  - |
+    #include <dt-bindings/phy/phy.h>
+
+    pcs@1fa08000 {
+      compatible = "airoha,an7581-pcs-pon";
+      reg = <0x1fa08000 0x1000>,
+            <0x1fa80000 0x60>,
+            <0x1fa80a00 0x164>,
+            <0x1fa84000 0x450>,
+            <0x1fa85900 0x338>,
+            <0x1fa86000 0x300>,
+            <0x1fa8a000 0x1000>,
+            <0x1fa8b000 0x1000>;
+      reg-names = "pcs_mac", "hsgmii_an", "hsgmii_pcs",
+                  "multi_sgmii", "usxgmii",
+                  "hsgmii_rate_adp", "pcs_ana", "pcs_pma";
+
+      airoha,scu = <&scuclk>;
+      #pcs-cells = <0>;
+    };
+
+    pcs@1fa09000 {
+      compatible = "airoha,an7581-pcs-eth";
+      reg = <0x1fa09000 0x1000>,
+            <0x1fa70000 0x60>,
+            <0x1fa70a00 0x164>,
+            <0x1fa74000 0x450>,
+            <0x1fa75900 0x338>,
+            <0x1fa76000 0x300>,
+            <0x1fa7a000 0x1000>,
+            <0x1fa7b000 0x1000>;
+      reg-names = "pcs_mac", "hsgmii_an", "hsgmii_pcs",
+                  "multi_sgmii", "usxgmii",
+                  "hsgmii_rate_adp", "pcs_ana", "pcs_pma";
+
+      airoha,scu = <&scuclk>;
+      #pcs-cells = <0>;
+    };
+
+    pcs@1fa04000 {
+      compatible = "airoha,an7581-pcs-pcie";
+      reg = <0x1fa04000 0x1000>,
+            <0x1fa50000 0x60>,
+            <0x1fa50a00 0x164>,
+            <0x1fa54000 0x450>,
+            <0x1fa55900 0x338>,
+            <0x1fa56000 0x300>,
+            <0x1fa05000 0x1000>,
+            <0x1fa60000 0x60>,
+            <0x1fa60a00 0x164>,
+            <0x1fa64000 0x450>,
+            <0x1fa65900 0x338>,
+            <0x1fa66000 0x300>,
+            <0x1fa5a000 0x1000>,
+            <0x1fa5b000 0x1000>,
+            <0x1fa5c000 0x1000>;
+      reg-names = "pcs_mac0", "hsgmii_an0", "hsgmii_pcs0",
+                  "multi_sgmii0", "usxgmii0",
+                  "hsgmii_rate_adp0",
+                  "pcs_mac1", "hsgmii_an1", "hsgmii_pcs1",
+                  "multi_sgmii1", "usxgmii1",
+                  "hsgmii_rate_adp1",
+                  "pcs_ana", "pcs_pma0", "pcs_pma1";
+
+      airoha,scu = <&scuclk>;
+      #pcs-cells = <1>;
+    };
+
+    pcs@1fa07000 {
+      compatible = "airoha,an7581-pcs-usb";
+      reg = <0x1fa07000 0x1000>,
+            <0x1fa90000 0x60>,
+            <0x1fa90a00 0x164>,
+            <0x1fa94000 0x450>,
+            <0x1fa96000 0x300>,
+            <0x1fa9a000 0x600>;
+      reg-names = "pcs_mac", "hsgmii_an", "hsgmii_pcs",
+                  "multi_sgmii", "hsgmii_rate_adp","pcs_ana";
+
+      phys = <&usb0_phy PHY_TYPE_USB3>;
+
+      #pcs-cells = <0>;
+    };

-- 
2.55.0


