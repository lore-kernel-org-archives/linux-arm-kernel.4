Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6AE96606A327
	for <linux-arm-kernel@archiver.kernel.org>; Sun, 13 Dec 2026 11:25:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=b6Hn0O9X
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=ZZnnnLHHD02LznzKIvdUVs1ZvZL/F720OBXjWysMqRA=; b=b6Hn0O9XzsXjVg
	Mh4ABRY1sg+wsPqfuysrRVr6BfkM2lDaPauTY/rN3kvMU/fTqjbsx73KIRtvXbXQVqoN6XZnGyryN
	M2qhiIE8p87uS9+fHdkS4YrLOHSdpszALZhbRRsPayKhnxhtJNQIhwRvW+yDueEGoQnu5WjIPgepv
	zi+eKmfvOa6f2CvivGXgo/udEH3a97PwJ7W2YhHzJwlXSDkgoWrIiLCVn8LjGyOopWTzgRYJhrYmz
	Mg8RumUDuqDytMnlt6FUkuV5CMJ4J8qn+5Cqp9PDwfPWRe1jb2K2RVecbypAzZUQa/8dNW8t7QL7a
	JHHzST6JWjPyYiM5p+Tw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xchhl-00000004glW-3Y6C;
	Sun, 13 Dec 2026 11:25:25 +0000
Received: from mail-wm1-f53.google.com ([209.85.128.53])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xchhb-00000004gT6-3bQr
	for linux-arm-kernel@lists.infradead.org;
	Sun, 13 Dec 2026 11:25:17 +0000
Received: by mail-wm1-f53.google.com with SMTP id 5b1f17b1804b1-4a35a60499eso19099665e9.0
        for <linux-arm-kernel@lists.infradead.org>; Sun, 13 Dec 2026 03:25:15 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797161114; x=1797765914;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ZZnnnLHHD02LznzKIvdUVs1ZvZL/F720OBXjWysMqRA=;
        b=GS8gd/9sxnfdE4WgCmUbPptoGIYcKBt2DS9O0UvV0T93sIKI3XLGzQXFwdpL021pMI
         r04XvBSw6nxyyQSsCnNFTFgyUs0R0DYDKjIYvQm3H5LbFguV8O/jk5lXDjx0U2JxvvlT
         V2PdV7AnIHSMAejbO6yAnlYfw2wTfCRANL3Kt50rRzkSs7Ek+ChgD8N7+hT6AdU3iL//
         Phh23B0Gr444gTiKMwGBloRiSKE+5fv6IFUfovoZhjfz8AC6COdLQfENyFjQDr1JaPXa
         uPi0TFCOVkwzxNKdc0jchTgs7BxJCamq3xPX71r647RI1l0Ik1Vv1Ui914IWN2Ua1QAM
         Wslw==
X-Forwarded-Encrypted: i=1; AL+hErHcjCs6g29sp4qx+Z69/VzQdnjUdzOv9Ohhb3I0BAVp0FNmmJWg41n1a10Nju5/Lnc9vN9szM4Qop5x7t0yT1nq@lists.infradead.org
X-Gm-Message-State: APuU4Z/yBzxN+GUP7+N5cCZM1ux3h1nwSHlgIe/x8RwdtVlg4LHKwsjG
	hx598kjeAFs5eDkE9fz1HSsimlIQvoyvh/58BPASfFJozAj9OSvLkPIz
X-Gm-Gg: AZFdTZcbHgJtjJz8HJY5tr2NWsehpG/v/BeMpjPi7uaM5Mj8i7YN7zpQZaC06iVYDLx
	ck5ttkh4t09d4/hTpEDypxHQHUrnsLQpMJBXkyZXJuHF1uQghvAx2bcwMYm/BeosKcjpAOWB+12
	OOOG0/TdXehcS3T2Scx3WG6+I90sq4wwcrlqb3sRr0rJFSMrEGpE0CS3cZBffUfSMSDb3XGzsiG
	PFp/OylV/WdJsSa+xoht04w4g+I7CfpIBV+XHNJHtWsvsrtc0LVfrfZvupt7814+suBKBudwoXs
	yxZlbjiOWimL1KHmKRnb2gZR8OGu5LgyE8n+ETnXaFXt7RGup/SCpUgj24f4Vd+7wFN88/xaaLt
	527lqY7iuMcBsUNNrTJpm/W2aZQ1z7wMvrsNbA8AnZwwE6bR9CWshc60U0UWE0iyNV87woHgyX9
	Wot5VWd321lc7JYZpP3K/2EBny32IncUlh1s9i7k3xhOpUWYYb5UYF4haBbbKb8zIa/S17UAgwz
	4P8mmjHNaI6hmz3WkTs2qqNrnWhq8H7dzBCWy3tHt9SwZswq1OcPRU9RGzYSxWdzOiOWIiO/U+S
	Ff+WX2Q9eMsoTpVIy6L5qVtcT0a0O06+w1xCrsZ4v+19vWELRxwpwsaxuXaJCMf2eI4GyCxiciO
	Mw+EMU3JLkCgUh/nH16pJIW9EUQ==
X-Received: by 2002:a05:600c:b90:b0:4bc:23ab:9b84 with SMTP id 5b1f17b1804b1-4bc368a5b6emr54526445e9.16.1797161113804;
        Sun, 13 Dec 2026 03:25:13 -0800 (PST)
Received: from threads.localdomain ([84.68.176.78])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e64c2093d2sm3651464f8f.14.2026.12.13.03.25.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 03:25:13 -0800 (PST)
From: Lucas Tanure <tanure@linux.com>
To: Neil Armstrong <neil.armstrong@linaro.org>,
	Kevin Hilman <khilman@baylibre.com>,
	Vinod Koul <vkoul@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Mathias Nyman <mathias.nyman@intel.com>,
	Stephen Boyd <sboyd@kernel.org>
Cc: Jerome Brunet <jbrunet@baylibre.com>,
	Martin Blumenstingl <martin.blumenstingl@googlemail.com>,
	Manivannan Sadhasivam <mani@kernel.org>,
	Brian Masney <bmasney+clk@redhat.com>,
	linux-arm-kernel@lists.infradead.org,
	linux-amlogic@lists.infradead.org,
	linux-phy@lists.infradead.org,
	devicetree@vger.kernel.org,
	linux-usb@vger.kernel.org,
	linux-clk@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v3 03/10] dt-bindings: usb: add the Amlogic T7 USB controller
Date: Sun, 13 Dec 2026 11:25:02 +0000
Message-ID: <20261213112510.961141-4-tanure@linux.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261213112510.961141-1-tanure@linux.com>
References: <20261213112510.961141-1-tanure@linux.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261213_032515_990501_F15F5413 
X-CRM114-Status: GOOD (  13.29  )
X-Spam-Score: -1.0 (-)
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
X-Spam-Status: No, score=-17.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The Amlogic T7 has two USB controllers that are not described. Each one
can be a USB host or a USB device. In the host role it is an xHCI that
cannot use addresses above 4GB, although it reports that it can. The
driver must know this, so the controller needs its own compatible.

The binding allows both roles, so that device mode can be added later
without changing existing device trees.

Reviewed-by: Rob Herring (Arm) <robh@kernel.org>
Signed-off-by: Lucas Tanure <tanure@linux.com>
---
 .../bindings/usb/amlogic,t7-usb.yaml          | 78 +++++++++++++++++++
 1 file changed, 78 insertions(+)
 create mode 100644 Documentation/devicetree/bindings/usb/amlogic,t7-usb.yaml

diff --git a/Documentation/devicetree/bindings/usb/amlogic,t7-usb.yaml b/Documentation/devicetree/bindings/usb/amlogic,t7-usb.yaml
new file mode 100644
index 000000000000..7fa0e5e784f0
--- /dev/null
+++ b/Documentation/devicetree/bindings/usb/amlogic,t7-usb.yaml
@@ -0,0 +1,78 @@
+# SPDX-License-Identifier: GPL-2.0-only OR BSD-2-Clause
+%YAML 1.2
+---
+$id: http://devicetree.org/schemas/usb/amlogic,t7-usb.yaml#
+$schema: http://devicetree.org/meta-schemas/core.yaml#
+
+title: Amlogic T7 USB controller
+
+maintainers:
+  - Neil Armstrong <neil.armstrong@linaro.org>
+
+description:
+  Dual-role USB controller. In the host role it is an xHCI.
+
+allOf:
+  - $ref: usb-drd.yaml#
+  - $ref: usb-xhci.yaml#
+
+properties:
+  compatible:
+    const: amlogic,t7-usb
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
+  power-domains:
+    maxItems: 1
+
+  resets:
+    items:
+      - description: USB block reset, shared by both controllers
+      - description: controller reset
+
+  phys:
+    minItems: 1
+    maxItems: 2
+
+  phy-names:
+    minItems: 1
+    items:
+      - const: usb2-phy
+      - const: usb3-phy
+
+required:
+  - compatible
+  - reg
+  - clocks
+  - interrupts
+  - power-domains
+  - resets
+  - phys
+  - phy-names
+
+unevaluatedProperties: false
+
+examples:
+  - |
+    #include <dt-bindings/clock/amlogic,t7-peripherals-clkc.h>
+    #include <dt-bindings/interrupt-controller/arm-gic.h>
+    #include <dt-bindings/power/amlogic,t7-pwrc.h>
+
+    usb@fde00000 {
+        compatible = "amlogic,t7-usb";
+        reg = <0xfde00000 0x8000>;
+        clocks = <&clkc_periphs CLKID_SYS_USB>;
+        interrupts = <GIC_SPI 130 IRQ_TYPE_LEVEL_HIGH>;
+        power-domains = <&pwrc PWRC_T7_USB_COMB_ID>;
+        resets = <&reset 4>, <&reset 6>;
+        phys = <&usb2_phy0>;
+        phy-names = "usb2-phy";
+        dr_mode = "host";
+    };
-- 
2.56.1


