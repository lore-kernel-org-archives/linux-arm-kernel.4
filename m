Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 561C0606A322
	for <linux-arm-kernel@archiver.kernel.org>; Fri,  4 Dec 2026 14:37:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=hO7mE3v1;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XRadIT0G
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=Ud3SmUL8kWVBA3sKUKwSbhfVDtWZuy4HFDu7eFD0yfg=; b=hO7mE3v1/8diif
	3MCtgyrpbC0JbSZtJSQsSMoJGG8HCuD0W6lq+VMX3OGaRE6QJMJwuSmh7gx27ZWKaD5Xu6TnYyxhJ
	1NFoGxw4Nne7mUSoKlVMwzFCVlKn9PuOsFZOVK7TQVeF9HjKP29uvDaU8INuWVEEw+xVvY10qAmdp
	GbZ0Y4wZvtqiSRAXve0I8P/WSt5HAChHzdfH0SO+OoI/u1HHhZfwKVjnifkpmUtULrDQ1cqeocABW
	VwM7fUOqAUAd8UPS6mcXYsz0zkCZ9COHNiXShkwn8XMB7Xd107qX8vLwGAmBw87MrjZLtTANsnd0I
	HW/8fWsG35oQNK7rGe5A==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZUPZ-00000000dcI-0TH4;
	Fri, 04 Dec 2026 14:37:21 +0000
Received: from mail-ed1-x530.google.com ([2a00:1450:4864:20::530])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZUPJ-00000000dY3-0cjl
	for linux-arm-kernel@lists.infradead.org;
	Fri, 04 Dec 2026 14:37:17 +0000
Received: by mail-ed1-x530.google.com with SMTP id 4fb4d7f45d1cf-6b87a240de3so1144917a12.1
        for <linux-arm-kernel@lists.infradead.org>; Fri, 04 Dec 2026 06:37:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796395023; x=1796999823; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Ud3SmUL8kWVBA3sKUKwSbhfVDtWZuy4HFDu7eFD0yfg=;
        b=XRadIT0GnHwFpeMZIAlJJYoLcVk28dZBtIDJ0hm56M+7uQxajLB61WdyEGmRE61d1p
         dYqi1qCK2RmNHxe4S5sEJM4uPMQX5iDjl8tNwTaTx1yFnI55/nlQpEKNuAaif59GbkQV
         yPDWpsWoxS4ybjDshbBcfvFYvjwyRiRrhwiVBvu8sOobva5RcknRIAmcgeFj7Z3+BbUK
         491T+Uh1Nj+m72p5lGYMji729Nlr78g9PWlHY6MAPh5zAS9qEIV/KcEIQij5JlsN4igj
         cN6VChmQ8ypSogkMwA1TqEZbd3s9f5V6w8UsW8uQQ+24MCsR9/jyCR0VIXW3SeYVR2N4
         M6TQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796395023; x=1796999823;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Ud3SmUL8kWVBA3sKUKwSbhfVDtWZuy4HFDu7eFD0yfg=;
        b=OL1oVgGQQFIhXkeHzMH4XJHSJKd7HgM7/cyJG23jrqtqqtoxlM813b1Va0TGWjKV8U
         Rf9eWYdVLrFTD3RXeMDYYNnfjRNb9V5YIzW0Kc6i7hliQV0I7Po/VDKsB6jYTsyUqM74
         9WRKIshQJ6rlQ764wGY+tlkFk3bAo88JhYltqiKJHhPi/HEuYqAqEQnLZknY22UlzIgB
         +t/elz87ic71ZVzslwfgkBxdMtMFRHKPtNXpYbEdzVIKoh2/kMOIWExTYMk051mjwd/9
         tumEbhIQu5GafVqA54rb63i6NNgHrA41wvLv8IH92WxdtPFpuiSDH4f2j3LLijrgdCw8
         Vs2g==
X-Forwarded-Encrypted: i=1; AL+hErFas3t7j+xV34R+DKSqEgfdyXNkmcVdFTcY2K+i3OcqwKTE8xEB8EcQJe8G+WLiQYMcKfYM/a9AzQvfcx7+EUwJ@lists.infradead.org
X-Gm-Message-State: APuU4Z/7VkcfQ+BIIs56Daf4Bg0G3xZcE753uCAJeg/yDJ0Nj9XuFC0j
	Oy4eQNxPvkrToOgW7wtxTcwi7iquf0VEjUYeENWSdrAEbLQcphEvvtgH
X-Gm-Gg: AZFdTZd4B7RPXavpkVVo6BfeD7LI7Uc1k5fxC4xLqfdwolmPfCS9JXtlSICq34Ct/YQ
	9nY2L2KPu3ar8kM71WoZA6/49AEJsEArivtVWsQ7LhL1cVI/lRp+atv/DwLBSux/qJVQetgHydK
	ENKFlVqPMyUPWm84sTr1zTqZgcp0TA7oMTv3ougTsQ4TAR8WqBn+yCd1NPtwMrO6AwVzyHjOCe3
	x9BELqVnE0Eg0wYI1WdHT6OBmAMpyEihgqkqf/ppZmADRD38XYIhgJrzNF3MPwk96mO0GKK6gyV
	hH0/XxtRVqaQuNVQeejkWn/GkoUsYnOp1xyFNjZa7Ma7wdb8AtPzPzkSeu9BTmefAaSDFWceyUS
	u3Ix8x4OgdGtmuamWw1kiQs/jUxNb/8ORFJ3yIbRiCz0Ng82wGNKxOaQcpiCQLTDdlucnB/5zzn
	zbNdHdkP1IZO5kjtGmkZWwOAkMkxk7HoFF6m6JjuuHMcGJAFzFIYebFDk+xXkJhRxAxFiwQ67CV
	jF4xDhnyM8vuE2hOWZEaaHJp82vJVxXoWKuh4cvXjQ2bfhmhQ5daq7gvBxsqW/0yCkxawN6OBKB
	cC8Y4uYWdP9TJlyBjsnb9qbFpWI=
X-Received: by 2002:a05:6402:1f09:b0:6bc:60a3:3e6b with SMTP id 4fb4d7f45d1cf-6bcc1d0a67amr1311088a12.15.1796395022956;
        Fri, 04 Dec 2026 06:37:02 -0800 (PST)
Received: from localhost ([2a02:8071:50c4:a7a0:f785:7f17:f988:40ad])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6bcbbfa2ad7sm930077a12.10.2026.12.04.06.37.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 06:37:02 -0800 (PST)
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
Subject: [RFC PATCH net-next 1/2] dt-bindings: net: Add Broadcom BCMBCA SYSTEMPORT
Date: Fri,  4 Dec 2026 15:36:51 +0100
Message-ID: <20261204143652.386911-2-wafgo01@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261204143652.386911-1-wafgo01@gmail.com>
References: <20261204143652.386911-1-wafgo01@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261204_063715_805791_0D57D5BE 
X-CRM114-Status: GOOD (  15.11  )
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

Add binding for the SYSTEMPORT Ethernet controller in BCM47622 family
SoCs. It uses the same UniMAC as brcm,systemport but the DMA engine is
different, so it is not compatible.

Signed-off-by: Wadim Mueller <wafgo01@gmail.com>
---
 .../net/brcm,bcm47622-systemport.yaml         | 57 +++++++++++++++++++
 1 file changed, 57 insertions(+)
 create mode 100644 Documentation/devicetree/bindings/net/brcm,bcm47622-systemport.yaml

diff --git a/Documentation/devicetree/bindings/net/brcm,bcm47622-systemport.yaml b/Documentation/devicetree/bindings/net/brcm,bcm47622-systemport.yaml
new file mode 100644
index 000000000..0fcb6d086
--- /dev/null
+++ b/Documentation/devicetree/bindings/net/brcm,bcm47622-systemport.yaml
@@ -0,0 +1,57 @@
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
+    items:
+      - description: RX
+      - description: TX completion
+
+  interrupt-names:
+    items:
+      - const: rx
+      - const: tx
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
+                     <GIC_SPI 97 IRQ_TYPE_LEVEL_HIGH>;
+        interrupt-names = "rx", "tx";
+        phy-handle = <&phy8>;
+        phy-mode = "internal";
+    };
-- 
2.56.1


