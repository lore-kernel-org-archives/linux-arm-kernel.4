Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 359DB606A31C
	for <linux-arm-kernel@archiver.kernel.org>; Sun, 29 Nov 2026 09:29:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=k/mzoeTm
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=54x/lpLAezvPi+SG+SqQKgrnjqyP4wST3E/buVQaPOw=; b=k/mzoeTmOb0XMX
	hGM+M2Tcrdkn0nzvHCBla/nVy2Qy649rHKmHgGThQ5YVSG+geBNJrb7dRJvt50KtI85cjl5fWDSfo
	UvFC98VHVsZWFRlsWnhyQfohcKLqbhq3+32+EJ8P9jWz8ueEYbBMgNQKopia5wjC8Av4Y6ScL0/Wa
	rrpkt3SNtImNPaDqxhDsutfZF6b7dLg190OjOBHVhRK7tgFSRnd1x59OGEk1TPwn5hrSkbMGhR88M
	OhP8EdwqghM3J0QisuyPZNjqAu1AsToi+nLaj367gE/maaV9evbxOXUlxaUXjnVe9kj8fcFBRzhTI
	uew8fE3lzsTesnB0pAzQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXbDu-00000001kaT-0Kw8;
	Sun, 29 Nov 2026 09:29:30 +0000
Received: from mail-wm1-f49.google.com ([209.85.128.49])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXbCh-00000001jcj-3Fgg
	for linux-arm-kernel@lists.infradead.org;
	Sun, 29 Nov 2026 09:28:18 +0000
Received: by mail-wm1-f49.google.com with SMTP id 5b1f17b1804b1-4a35a60499eso72425505e9.0
        for <linux-arm-kernel@lists.infradead.org>; Sun, 29 Nov 2026 01:28:15 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795944494; x=1796549294;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=54x/lpLAezvPi+SG+SqQKgrnjqyP4wST3E/buVQaPOw=;
        b=gYpCuT/kTzSrgBZDDIWc6/86Pk4IezmOjgn7Tx2sv7/TCVpOskCFCZwTel0oYk6NjG
         +JuIFbvi9KVHpUR33XpNyg4SR4b5M5V1Wj0T+nasZ8xOWZFWwTxg3sbKQGYiJT9wdJD/
         a6dfW7jOjzurEsEkrB92VZsdx1aKHphrcClHf546WXpafFrsTN+X2m1kUw/YJ8MND3Lf
         gc/TCVVmq8FfT28jCoHJGR4MRH11HjHoqmjk5DAZ66c36x4W2Gk19DcUDZt5SXTFZoMM
         ES386LH3N66xiYNm/C9U/I3lYLNyjsfCs7R9zyX6zGQeq2uBZYIK1y3e+wi9rwidpi0h
         O9VQ==
X-Forwarded-Encrypted: i=1; AL+hErEXCZWzDSzNibul1Og4QBPAk3tPZSbFFQqV++EOJ3w0G9DewKCq09oplvVGtWRUJnG+I8oy/19eYLuLWicI2ZG0@lists.infradead.org
X-Gm-Message-State: APuU4Z8RyXCoA8fu+A/Au5rFaS8ZyYrK4vcaJs221CDaX83eQ1DAPGxN
	KojH67G/ztJGcAzyuWDEAOIXaqoxgz67PBHmnxD+kXQo34xM2A7Ba2Dz
X-Gm-Gg: AZFdTZe5ysMjUDzCqvPig4vcdshtM8fMlSr2kRlQuVCh2B8dYnq469e3cThyDqBW607
	BgoOpNSMcjTTHVMXvKy1tAO1Y/1EHIpKz6fa4Zj/y8naE3cpnLtrG/5qUZYCpN++v/Qm1ngQril
	6Zp5BZQIuehzd6JNxgXDlqeWMyj+pa53CkNy+4B8n7QlHQsaSXOdyvTs/G5zjZRLcp6E9KNHpsp
	/kOwMhxoglbxp8xFELjuJXpAzQirZXmef1VdiuMFWK4J9ruCQHU2lDj8tZi8i0ZeNp8ou//uUce
	vTjYbDj/lFySNUWBTom7u3SlOWHsrkeTBilLpzzXeyIxTAmQsC+b3EUFPj3quzuQyAp5XSMBfIh
	tMxAkWL/W96tAcSX1mXIkzv23afFVizdJDVWU6hU37MGZtdONqf63fUBSKccLF2Cs648HWYdr/k
	+0XoSTAnmFWHh8/yCxOti+0+d+zwHwY6SpqujjC+21KsVq5vqTay3GjJxhfwLC8J5ezvv2AqpAm
	4vPUxF20L5g/ayzIKh4UtgB7nPY2m2xHOH5v7VFV7ToAg33YeUenpvYnv4zG2m9mwN2SBkbc+/X
	MQLcrlmoyoSbF/bns0/zQ0z4DHHO13VRVefcVjzE8obSuqBtFOv1bA4HGyR1PlGIqsdNKCSiwIp
	xpTMLrYjc42E5I5fpWpdGKlro
X-Received: by 2002:a05:600c:3547:b0:4a2:a6e:80f5 with SMTP id 5b1f17b1804b1-4bb888098bfmr610434085e9.11.1795944493835;
        Sun, 29 Nov 2026 01:28:13 -0800 (PST)
Received: from threads.localdomain ([84.68.176.78])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab69bf61e8sm60210765f8f.11.2026.11.29.01.28.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 01:28:13 -0800 (PST)
From: Lucas Tanure <tanure@linux.com>
To: Neil Armstrong <neil.armstrong@linaro.org>,
	Kevin Hilman <khilman@baylibre.com>,
	Vinod Koul <vkoul@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Mathias Nyman <mathias.nyman@intel.com>
Cc: Jerome Brunet <jbrunet@baylibre.com>,
	Martin Blumenstingl <martin.blumenstingl@googlemail.com>,
	Manivannan Sadhasivam <mani@kernel.org>,
	linux-arm-kernel@lists.infradead.org,
	linux-amlogic@lists.infradead.org,
	linux-phy@lists.infradead.org,
	devicetree@vger.kernel.org,
	linux-usb@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH 3/9] dt-bindings: usb: add the Amlogic T7 USB controller
Date: Sun, 29 Nov 2026 09:28:04 +0000
Message-ID: <20261129092810.146043-4-tanure@linux.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261129092810.146043-1-tanure@linux.com>
References: <20261129092810.146043-1-tanure@linux.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261129_012815_824848_85CC71DF 
X-CRM114-Status: GOOD (  13.45  )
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
X-Spam-Status: No, score=-16.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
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

Signed-off-by: Lucas Tanure <tanure@linux.com>
---
 .../bindings/usb/amlogic,t7-usb.yaml          | 78 +++++++++++++++++++
 1 file changed, 78 insertions(+)
 create mode 100644 Documentation/devicetree/bindings/usb/amlogic,t7-usb.yaml

diff --git a/Documentation/devicetree/bindings/usb/amlogic,t7-usb.yaml b/Documentation/devicetree/bindings/usb/amlogic,t7-usb.yaml
new file mode 100644
index 000000000000..3eb56fb5fa6c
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
+  interrupts:
+    maxItems: 1
+
+  clocks:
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
+  power-domains:
+    maxItems: 1
+
+required:
+  - compatible
+  - reg
+  - interrupts
+  - clocks
+  - resets
+  - power-domains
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
+        interrupts = <GIC_SPI 130 IRQ_TYPE_EDGE_RISING>;
+        clocks = <&clkc_periphs CLKID_SYS_USB>;
+        resets = <&reset 4>, <&reset 6>;
+        power-domains = <&pwrc PWRC_T7_USB_COMB_ID>;
+        phys = <&usb2_phy0>;
+        phy-names = "usb2-phy";
+        dr_mode = "host";
+    };
-- 
2.56.1


