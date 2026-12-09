Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 329A6606A334
	for <linux-arm-kernel@archiver.kernel.org>; Wed,  9 Dec 2026 08:08:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=NKoiBm7p;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BkT/7COC
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=/o4mvspB8gjLFE5fdkGoyF6GbFS6EgeBtGanDKoQjWI=; b=NKoiBm7pHAzny6
	JtodDWz6NTDmS/M9l2LQ7VUYXUKHlivsXJkD3KyjO1nKHVc8gQJWTK7WIJJbtnBm6PMGTU6I+opSF
	Hk/28KuWK7v/CMXbdwdlIeb6Tk3Ah+WHRmSezeOYiLxb9osg1aQ+mO/erj4riLvJg766kjfMCpvL+
	PmmyTBj+2lyWQfvX2D7Fen6iOxS7O/2wY6wOZ8SHq6wl2+C3PVJvoCPWe9utq1brCjBbvRENCGLsI
	wEPSxbDBNSTXnz+nFlcG28WI3x2YIj7NRL7dyS329Bn8P7/dlDSaljume+as3SYp9UVypswGZuhYC
	FXDSDCe6nZO0qKqcO4nQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbCiQ-0000000BAnm-0HJg;
	Wed, 09 Dec 2026 08:07:54 +0000
Received: from mail-ed1-x529.google.com ([2a00:1450:4864:20::529])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbChM-0000000BAdJ-3XjW
	for linux-arm-kernel@lists.infradead.org;
	Wed, 09 Dec 2026 08:06:50 +0000
Received: by mail-ed1-x529.google.com with SMTP id 4fb4d7f45d1cf-6b8627e0eb2so781772a12.2
        for <linux-arm-kernel@lists.infradead.org>; Wed, 09 Dec 2026 00:06:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796803607; x=1797408407; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=/o4mvspB8gjLFE5fdkGoyF6GbFS6EgeBtGanDKoQjWI=;
        b=BkT/7COCL2OjFc48Tc4NpBEez59vLfsQ1VhD3jd/hKjVw61O/4TNY1JkDR2pNOoPJY
         O6X+SWS1omhyDrGqr+CtEdSumN/LUU++Imu5i7Xx89yvb1/TI3hpYHfc1E/K3qsp6g+P
         YH4jbx7pKSuai78wpumAxQ1knuxftelmJbAeTdknSH6WjXM7HD3zszoNqOnNSFdAzq47
         p1cQU0SLan/JwwzOn95TIfu2//PAp2fJimkm3HVultKKqXDYpqLBLPL1g2+Iyo8iUbX+
         cRmVoisE58k6T5GLrY0B0AXlwN8WWMeVUAWy6Hlpf+B09ibjK+xH94Zx1yxnC5iIQP9l
         U4iw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796803607; x=1797408407;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=/o4mvspB8gjLFE5fdkGoyF6GbFS6EgeBtGanDKoQjWI=;
        b=LwvD6Q7PfDtUcFpkERcjRJcgl+uVSsCkbsY7W5cnqKCVKPTveRTgigLxoISpFuIqFu
         Jef7XNNnUroNC0E5mKvO5WejDi/g8whSTeGp3RhCbioUZlUgdI+teLcGo0TDai/dTTn5
         SB3pgQBpeSZJoIrohXVQ3jMHxCfnf47/CBSRvqY20Mb7PFqeKKc7v6jCfePkljkRRiw7
         z9t3J+2tgTN3FEZUZam8IHmPMf+qwlHoRtcUeI23q9z/epnDdM6GQs+Ckm1ygmVpqhIK
         i+xmUusNsxs6HSwJTSWSFAO9L5wCu94GZf6dqrRqdTXV4J2I4IUtScKJZgs9GSGe1FDl
         fbDA==
X-Forwarded-Encrypted: i=1; AL+hErGhae6e9ZW2hAKysCPpAQ7i3tLb0nYABLFGHveahyDEmGVq/+3lWT69KT1ZzqPIqmb/BAh6Gr8aJ2rkRIK75CKk@lists.infradead.org
X-Gm-Message-State: AB4q+uHaZ/i5wjErSxnMS1830gYK2vAfRAFgkd4vmau3JwRK1EVKwAGa
	btUJ+ll7PLtXYQntZ9GOIrvMhgPc+iE+O6oti6+/FHYG85hprh5KNuOP
X-Gm-Gg: AZFdTZdlh/QRqU1dG/lysmHi22H0NmUuEV2KmPaT0rIr5ScaDX7VFjSxnTe4zsrdTOA
	pzQBjsS8AykII3h3olgkF27hHNoU/0p7phzmq5Lg70FNn+ROSxnMEZnzKWmeQkDVazR0Mo+T7cH
	h9z7U8wJZCqglv/RC+K7TeVZSF9Xcg7aAk4KVY8lGK/VrpBee7SEzZwSKXvlanFWSXW05hPEtBW
	8UVywQbCqpJVSPF5CBkLchAeNInPBel9Gz475dDX1dm8l6kIgjkCck4LmVUcmTSKkgEAgg9a3w2
	c2+2CSLhBGhDGNI3X0toC/et2OmF8J3DcthupugE+BNqsNLn8fwZoEP3oJ3yJtJds6krPaji24a
	VmRbe7jKqtq2nT1EbeeZ5DNy7a5gUTG0QXYMhP5k0dSxiomMyaNaYXHQiklsjd+NPVvO0b+gt85
	BDxEJ8rOfamZoFoLZ7w+3hlC2gSfnZSycQENLMBTknn2MCAnePHt2KrCiiZK6yJoJ5WVtaEzSwS
	iTNKfnZ7kA9LIvO6vOOw8oQ4xcS5zrImpkV/pC2wmISPKiuShnuiYn4joVZUGxFSoN2/qJjSlkK
	fwkk/gtJG/FajrYupS6G1MQxTOuWHqCXi+McjzAxzVMO5aWs
X-Received: by 2002:aa7:d353:0:b0:6bb:82a:ec5 with SMTP id 4fb4d7f45d1cf-6be65fbf95amr626633a12.40.1796803606840;
        Wed, 09 Dec 2026 00:06:46 -0800 (PST)
Received: from localhost ([2a02:8071:50c4:c600:bfe9:2afd:b7e0:2df])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6be65e250cdsm483842a12.4.2026.12.09.00.06.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 00:06:46 -0800 (PST)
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
Subject: [PATCH net-next v3 1/2] dt-bindings: net: Add Broadcom BCMBCA SYSTEMPORT
Date: Wed,  9 Dec 2026 09:06:41 +0100
Message-ID: <20261209080642.24787-2-wafgo01@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261209080642.24787-1-wafgo01@gmail.com>
References: <20261209080642.24787-1-wafgo01@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261209_000648_919110_7B6A052A 
X-CRM114-Status: GOOD (  15.93  )
X-Spam-Score: -0.8 (/)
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
X-Spam-Status: No, score=-15.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FORGED_GMAIL_RCVD,
	FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Add binding for the SYSTEMPORT Ethernet controller in the BCM47622 SoC
(also used in BCM6755). It uses the same UniMAC as brcm,systemport but
the DMA engine is different, so it is not compatible.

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


