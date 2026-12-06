Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 75349606A326
	for <linux-arm-kernel@archiver.kernel.org>; Sun,  6 Dec 2026 19:35:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Nf8ipb0T;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Kuvz219p
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=7Qgfqn0VnSUJ3d9Bom2pJYxMiGPy3dMOuxI4nLfvPwU=; b=Nf8ipb0TkGGdiJ
	tYCPgIPAxwadpvFAN6CT+ZhPH3qcaY2JUFshrZXeRIMyV07g2FRS9nGY2WS22ak66PGAv5Li4vzMa
	1LBV+z7oOVtzqXk2YT2WVRrB75wCKc+FS7g1JiaErNENaZieu7TbVRXR8CGsKyYFjCMjInBIwLckG
	DCbScGL0wZrLgZZ5KxEhihymugHV1j+CIvkVSYK4gdGky+EEi+MpzYvZW287uggr+FHxOY3hhXUZ9
	vbQD2v/Oo6boSKjq32cxPaxXpxOudFkbSEqVANOj3oWqiaVS70WGZpHijhdJ/H9HJt3tCHcLH5ypJ
	gL1Dk10YioXVVczMg3hA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaI1A-000000040Bt-25ul;
	Sun, 06 Dec 2026 19:35:28 +0000
Received: from mail-wr1-x435.google.com ([2a00:1450:4864:20::435])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaI16-000000040AM-2kbN
	for linux-arm-kernel@lists.infradead.org;
	Sun, 06 Dec 2026 19:35:26 +0000
Received: by mail-wr1-x435.google.com with SMTP id ffacd0b85a97d-498f5fa4f70so2150810f8f.0
        for <linux-arm-kernel@lists.infradead.org>; Sun, 06 Dec 2026 11:35:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796585723; x=1797190523; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=7Qgfqn0VnSUJ3d9Bom2pJYxMiGPy3dMOuxI4nLfvPwU=;
        b=Kuvz219pqvM3k1LjaD7+YMFB81QSz16sYTSAf++d53QQLrbu6VsFUdSSa8O4prrAi8
         mbOZia/1y9PPtQ8z/SWi4WY0Fa/quQz+sAcjb7SkY67+uX6NjMOq+eHnNq5eqB1I/AZo
         F4sWXWN+lsjjyCUrTaoZvXXvH0pBkQLrgrArjIBCsLVvRA4mkR3cG43SU10ysaysBh5d
         UFehO8JkaLrUzMJEVI6gZFLSAyyrhcOVdyMuhxVfVlhWBKLq2nLRSZKVb+lmzx78ORsE
         WaErHNwU1xJc2lIOJxJqFt/KC0TVDEl4VA5IhpTDXw2XHsk9k7rjXakRLZ5nexybFdst
         rW1w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796585723; x=1797190523;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=7Qgfqn0VnSUJ3d9Bom2pJYxMiGPy3dMOuxI4nLfvPwU=;
        b=e+SMPYnymp3zxXhssVzCqMMyh3mqmdjDo3ZrXhwfstpz6ltMXnMy+21e/+IC/yD4pz
         vkPKTHDjZzf3rDXdN+cizd4KnHS97ThyPiIXlEWd82jnclk/RxZVVPgvR6PtCBKPeDnO
         gwvcBNZdBa8O3dUnXcRC58eVUmgZ+AxFwCaeu3P4OIaQNVFGqxP50Ck84U10c6xeqnfv
         5T9nqHqtY+3agKfEM5baFiPiePEdDoP/DHJI1GJ8J/n44T2WJEJAT38RjwBXWMPvGBtn
         3jJVGbUjlIHSBLuSU2kYbJXMvBFZr0eBmAERs2VJWM2RHoKhR7qeeF9/mduuUg1bjdMS
         wFng==
X-Forwarded-Encrypted: i=1; AL+hErEkYUN+3THm3o4C4ZBOcal6Rbct4RyP3GPKIkuy1EGyFQBurIx87Cfq5KnSfq00dsa/5CEC0C8YxLsReEcJkGeD@lists.infradead.org
X-Gm-Message-State: APuU4Z8WMvfANudwYOFhBAy9i1qjTvvCAmIApFW5IC7vuXPVEHv9vizj
	GGguksOMWNtV8UiIFNC03pgqGS2gjBscyE8M6pJQZzPx4rpVgR/QcLIQ
X-Gm-Gg: AZFdTZdAUD8gbpQSzk/CYkxztOLEoFj3cTCuwSfddLtSebPNiPvWmnWNxDF7S1hKP9l
	o0jjISg5aE6m3yvej2ri3MtmnfVcrvOvnaMoYGk2J3QVYBNYR8rRsnZCgWNOTp05P9+L9VIvwop
	P3VKtwg/uPyKxckOdQ36j0t5cwrfknJ4guf3JlzO/AB4OmpmRH1xgK3WxIVufiBx0AOxGogS32J
	Qz6l52y+i3wK7cWthqVAcuDjhwfiYwCviIWD5mItHp2AfTvFZvPdOHVp0N51yDR4QUyZwkkRuDB
	fTLmwv0nGn0gIg9Dx+hH0X3Zcuz5Dr9ht9XYybjHCymFbT+PAbTjfy994XR69nhTc24To0cVUfn
	8fNyU1+Smaj37U7VIdrBJ92pg88fPvt0fsU4VPkz90jus9GA9FkzLt6LajymOPZy5J43UM3uIoq
	kHSxxgv/lTVBKp/W+qs8PF9g9JHDyWn6vOpm4KsxPp+x/riG7+B3kfxCvJUBkP3UXhD5roVlAgM
	suxD+8el2NmtbjudKvxPwel+6v3dgNoUp28/yNd9QF25OYiwOn87VDFXN4tW3wJtreuNOt/48Kl
	FqPUhDwr/w9FmSW/Gf8rCK6+Qd8=
X-Received: by 2002:a05:600c:4514:b0:4bb:7571:5743 with SMTP id 5b1f17b1804b1-4bbeb8bf3a0mr174586715e9.27.1796585722463;
        Sun, 06 Dec 2026 11:35:22 -0800 (PST)
Received: from localhost ([2a02:8071:50c4:a7a0:969:aa02:c198:7d11])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbe00dafdfsm316894295e9.12.2026.12.06.11.35.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 11:35:22 -0800 (PST)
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
Subject: [PATCH net-next v2 1/2] dt-bindings: net: Add Broadcom BCMBCA SYSTEMPORT
Date: Sun,  6 Dec 2026 20:35:15 +0100
Message-ID: <20261206193516.136771-2-wafgo01@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261206193516.136771-1-wafgo01@gmail.com>
References: <20261206193516.136771-1-wafgo01@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261206_113524_739809_1944A781 
X-CRM114-Status: GOOD (  14.34  )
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

Add binding for the SYSTEMPORT Ethernet controller in BCM47622 family
SoCs. It uses the same UniMAC as brcm,systemport but the DMA engine is
different, so it is not compatible.

Signed-off-by: Wadim Mueller <wafgo01@gmail.com>
---
 .../net/brcm,bcm47622-systemport.yaml         | 81 +++++++++++++++++++
 1 file changed, 81 insertions(+)
 create mode 100644 Documentation/devicetree/bindings/net/brcm,bcm47622-systemport.yaml

diff --git a/Documentation/devicetree/bindings/net/brcm,bcm47622-systemport.yaml b/Documentation/devicetree/bindings/net/brcm,bcm47622-systemport.yaml
new file mode 100644
index 000000000000..ab489ec1a6ef
--- /dev/null
+++ b/Documentation/devicetree/bindings/net/brcm,bcm47622-systemport.yaml
@@ -0,0 +1,81 @@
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
+  SYSTEMPORT Ethernet controller in BCM47622 family SoCs (e.g. BCM6755).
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
+    minItems: 2
+    items:
+      - description: INTRL2_0 interrupt controller output
+      - description: INTRL2_1 interrupt controller output
+      - description: INTRL2_2 interrupt controller output
+      - description: INTRL2_3 interrupt controller output
+      - description: INTRL2_4 interrupt controller output
+      - description: Wake-on-LAN (MPD) interrupt
+
+  interrupt-names:
+    minItems: 2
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
+
+    mdio {
+        #address-cells = <1>;
+        #size-cells = <0>;
+
+        phy8: ethernet-phy@8 {
+            reg = <8>;
+        };
+    };
-- 
2.56.1


