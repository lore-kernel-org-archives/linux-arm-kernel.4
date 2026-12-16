Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B041F606A681
	for <linux-arm-kernel@archiver.kernel.org>; Wed, 16 Dec 2026 21:40:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=IxulZuz3;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qBWlWI7n
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=+U12Msx/THSJM08V2D7gGhImCQeXFdCjTn3dd8zppMI=; b=IxulZuz3LN4PhD
	mhYz7uH3qFLXVDxdl1hpmJ4OL4v07TDfThvvwNcQCf2vZxtn8UK4oTaaV/xrOuSI3X9qDBwjvrePj
	NgEU7kSD42yDhcN5jbtoKvqJCDfXZcOZDP+S4PojwoZsdJBZAxjzL7ct1NQ6CaB/L0j4EadKvv7Vn
	1lWoiOWGXgibheJ+Y72FHrRcFyqrW7oOdk2h36pYK92D9MkZRFFfNpRRXP+l1YAhPM1yo687eL4tP
	PNzVf7XwmHP/cg4mSEj1RsLVdlf+8j96AttOt3vJWQ82sHupyLhIPEEzLgluA1ZpGsJLZYK8tiLC4
	0xGMRThkkftnZ1zP9Icw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdwjb-0000000FFEY-1Ie0;
	Wed, 16 Dec 2026 21:40:27 +0000
Received: from mail-ej1-x631.google.com ([2a00:1450:4864:20::631])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdwjQ-0000000FFBl-314B
	for linux-arm-kernel@lists.infradead.org;
	Wed, 16 Dec 2026 21:40:18 +0000
Received: by mail-ej1-x631.google.com with SMTP id a640c23a62f3a-c516a192844so22113966b.1
        for <linux-arm-kernel@lists.infradead.org>; Wed, 16 Dec 2026 13:40:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797457215; x=1798062015; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=+U12Msx/THSJM08V2D7gGhImCQeXFdCjTn3dd8zppMI=;
        b=qBWlWI7nNv47iCQ2IGHaTK3UkqO22ksif8c2LCqyVVAYCuq8Tzz8/Eq8KWBI/OOXE/
         f/0ezPTN2sr+sz5rHFlnRB8RqMIIGrlMWas/gTUUPKMT9pC50EBYNmhFzIp04RCq9ml5
         JQGkt2GIEK6hWwljHvEiVCu0feYD5+7xmmrTxPKnp6Cp2GTwDENlOjxsH27lt6NJvAMl
         qku+ezhNTdopS8ArV7VG+o2rpzj14EPV/q3MEdkt3Xq4ZQt5BSoWUJlE+oJ5RO0qeE/o
         YIKvITdOjfc2k6FnkCStsR3phiuJ3f3QDrGIjdaCMMKeQ2vZZWnNJXTnJksZm8518ZIi
         K0ww==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797457215; x=1798062015;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=+U12Msx/THSJM08V2D7gGhImCQeXFdCjTn3dd8zppMI=;
        b=fBl1eErICGNbcxIdP34GtVMQ6FHfaEHkYwfNBDnzs/wZzg+K/CSGmUA0UtOdImf3N/
         AgmXUMDPperIlx3NSSjyUjWrzHv1LYFuCOG9vNuBCKBeaZOuAIKRQ0QelXhUgpY+tvkg
         MUWI83oU7HgOqRqQi9O0itmFblxVrX4gSDQRW8OUebVrZZDge9LKGKKSUbXkQhKhd9X/
         GGUohk4Qo3q5swsOnw3qlKlfCWwghRH5MV/XcNpbAhxr5aCAwEP0xONKuf1dGrA9mVSf
         m/UUVICRbW4DH2GGMZYDunvpA0vQs7CSz0j+rauGAzsaDGEe19vAuKZIk5GU/uLlM4Yc
         IAYQ==
X-Forwarded-Encrypted: i=1; AL+hErHzpVBjx99zKyFey1LsnM4e/qDZpiDBL/+N0F9tEZftyw39O+wK0Q5OgAkPVFSQu0AjrB7V11vKVVVmIVAkW5EH@lists.infradead.org
X-Gm-Message-State: AB4q+uFGzQniWJP8TXJdTEbqNWcCDeGSdfn5J+Cum2u5QgHNe67WwvvT
	2f8lFmZkWE7/pjxsk9K/CDy5nrAOv4ZDHtZAN/1OFpa76lPsfRYCnU20
X-Gm-Gg: AZFdTZfx3ZbwqbNI5bUgR8sGM+S/cajPDyWqkVU2OsTnLnN8n7lKH5RRtZOAeHZLwqF
	gNFI9B4R79HiZ+y+IFqdtFU4JQp/74wGVolAcalQAEDE6Uw5XgiDfjP5X226ZHAZPmBoZfmlcxy
	pJPOicXS0E2uvFQWpGA97DlQt+48cVcLYLrXRoDTej4cXXwafmgGOX0twZxD0ZXxsN5cO9aEUBX
	VTWsE8JEOdi3oxkVwofeWO+Z4JB9vtflxk09fCE2ojqjDFxxQKZKRY87t/jbSZ8UHrVUmMyWRtb
	izCTT9y7AZ2sA0fKZ/Ddmi7h/m5k3FXCj3N8+4e/Ia6vTnPwYSfM5rnhJmWs3Shq3ZCOEM56ith
	GOJaaZiP3Y0ObBkcVZMNdo1WhJlsfZQUU2NaDC4ka1rwTh42A1LjYe3AEctLy5sIKGJjcYcllA1
	G+R9b4WXtoslK/y5iprny2YLINwCFgD5Ts5PYuxrhsuGptfo2Dy3lpXZkXBi7hk+0TXTktfo0jT
	CNEXpSMT2nuhXpZnhlliZlO3hC8ohBEMiOzGr1u6dUXdQb3lNs8kl3CPPe4BWYa3bulHNSeEl2W
	atoLQ5OeBqyi7dy8qQLv95S0iDodd91JVYzyulSu78QQ4jez
X-Received: by 2002:a17:907:803:b0:c55:4202:adee with SMTP id a640c23a62f3a-c566e605afamr395999366b.21.1797457214532;
        Wed, 16 Dec 2026 13:40:14 -0800 (PST)
Received: from localhost ([2a02:8071:50c4:c600:c50d:f66:cf58:3d8d])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c567bbf9dbbsm81114966b.3.2026.12.16.13.40.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 13:40:14 -0800 (PST)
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
	Rajashekar Hudumula <rajashekar.hudumula@broadcom.com>,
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
Subject: [PATCH net-next v5 1/2] dt-bindings: net: Add Broadcom BCMBCA SYSTEMPORT
Date: Wed, 16 Dec 2026 22:40:11 +0100
Message-ID: <20261216214012.273316-2-wafgo01@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216214012.273316-1-wafgo01@gmail.com>
References: <20261216214012.273316-1-wafgo01@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261216_134016_787090_B9864021 
X-CRM114-Status: GOOD (  15.97  )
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


