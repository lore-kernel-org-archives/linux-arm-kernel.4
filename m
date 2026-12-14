Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 796E2606A32E
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 14 Dec 2026 16:53:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=obRusQQ1;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=W0c3hcca
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=0Xk9lCfIMptZJCLuIBa2DeSLo7Y5sawgla35219DhZw=; b=obRusQQ106g0FQ
	+4/ga0+Mb/95aXyqG2hXKOb2uSHTRJf72ZHo0X6Ah2c+IWNDiMNjm3SJY6JJ/YEtgZfCH2meqB8kU
	ei/zvpP486Khi12bnHwchtHlWTGQdPPNk4QtNZQJ1UPBL0JfCo9uKjVb2vVXrARPiL2Lme5BeMgsa
	0Iw0nQEU+skaQ9hHv9ezx24As1ESQW+fBgK4Hy8Nm12jeE1JpuBDB/bdhGiU5zffpQodfysJCcnWr
	tSl9+0NfmnPJuDOmXLpzE6YN70b+HtIODe0oyIJY4NRRP2zFXQafBkuNV2+HeljKz48rW4eDHj/LR
	PFa2bNgm2kVkcJm3eQOg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd9J3-00000008HRa-1lRV;
	Mon, 14 Dec 2026 16:53:45 +0000
Received: from out-109.mta0.migadu.com ([2001:41d0:1004:224b::6d] helo=mta0.migadu.com)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd9J0-00000008HPA-0tKe
	for linux-arm-kernel@lists.infradead.org;
	Mon, 14 Dec 2026 16:53:43 +0000
X-Envelope-To: linux-arm-kernel@lists.infradead.org
DKIM-Signature: a=rsa-sha256; bh=Ew3/tWSWpkc3yHms+c0BfZQY9qYQFyphRRtdqP6oKMY=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797267219; v=1; x=1797872019;
 b=W0c3hccaMfyn4WdL994Fk4IfrRPML8JURD073r5ev6aSmgK2dAPEp0Ck2qjAuuMr7Qv2S54I
 1fkF6XcL8n2Of/gAcvC6fWkWVf9TOnGiCvXdlfqTD8N4Q2/RygZ157gm1LNWRhfvQc5r/II9hcR
 9BK9Yov529eBIeINtgqHfS68=
X-Envelope-To: linux-arm-kernel@lists.infradead.org
Received: by smtp.migadu.com with ESMTPS id 7bedf4b33ce20777;
	Mon, 14 Dec 2026 16:53:39 +0000
X-Mizu-Trace-ID: 7bedf4b33ce20777
X-Migadu-Flow: FLOW_OUT
From: Cheng-Yang Chou <cheng-yang.chou@linux.dev>
To: Guenter Roeck <linux@roeck-us.net>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Florian Fainelli <florian.fainelli@broadcom.com>,
	Stanimir Varbanov <svarbanov@suse.de>,
	Andrea della Porta <andrea.porta@suse.com>
Cc: Stefan Wahren <wahrenst@gmx.net>,
	Phil Elwell <phil@raspberrypi.com>,
	Broadcom internal kernel review list <bcm-kernel-feedback-list@broadcom.com>,
	linux-hwmon@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-rpi-kernel@lists.infradead.org,
	linux-arm-kernel@lists.infradead.org,
	Ching-Chun Huang <jserv@ccns.ncku.edu.tw>,
	Chia-Ping Tsai <chia7712@gmail.com>,
	yphbchou0911@gmail.com,
	Cheng-Yang Chou <cheng-yang.chou@linux.dev>
Subject: [PATCH v3 1/4] dt-bindings: hwmon: Add Raspberry Pi RP1 ADC
Date: Tue, 15 Dec 2026 00:52:52 +0800
Message-ID: <20261214165301.24998-2-cheng-yang.chou@linux.dev>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261214165301.24998-1-cheng-yang.chou@linux.dev>
References: <20261214165301.24998-1-cheng-yang.chou@linux.dev>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261214_085342_433046_9D52CE41 
X-CRM114-Status: GOOD (  15.39  )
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
X-Spam-Status: No, score=-20.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Stanimir Varbanov <svarbanov@suse.de>

Add a binding for the ADC in the Raspberry Pi RP1 I/O controller, a
12-bit SAR ADC with four external inputs and an internal temperature
sensor. The binding also describes the ADC interrupt and DMA request,
which a polling driver does not need.

What the external inputs connect to depends on the board, so the
binding includes #io-channel-cells, which lets a board describe devices
that consume them. The hwmon driver added next does not provide these
channels to other drivers, but an IIO driver could, without a change to
the binding.

Signed-off-by: Stanimir Varbanov <svarbanov@suse.de>
Signed-off-by: Cheng-Yang Chou <cheng-yang.chou@linux.dev>
---
 .../bindings/hwmon/raspberrypi,rp1-adc.yaml   | 66 +++++++++++++++++++
 MAINTAINERS                                   |  7 ++
 2 files changed, 73 insertions(+)
 create mode 100644 Documentation/devicetree/bindings/hwmon/raspberrypi,rp1-adc.yaml

diff --git a/Documentation/devicetree/bindings/hwmon/raspberrypi,rp1-adc.yaml b/Documentation/devicetree/bindings/hwmon/raspberrypi,rp1-adc.yaml
new file mode 100644
index 000000000000..5058af2cd214
--- /dev/null
+++ b/Documentation/devicetree/bindings/hwmon/raspberrypi,rp1-adc.yaml
@@ -0,0 +1,66 @@
+# SPDX-License-Identifier: (GPL-2.0 OR BSD-2-Clause)
+%YAML 1.2
+---
+$id: http://devicetree.org/schemas/hwmon/raspberrypi,rp1-adc.yaml#
+$schema: http://devicetree.org/meta-schemas/core.yaml#
+
+title: Raspberry Pi RP1 ADC
+
+maintainers:
+  - Stanimir Varbanov <svarbanov@suse.de>
+  - Cheng-Yang Chou <cheng-yang.chou@linux.dev>
+
+description: |
+  The RP1 ADC is a five input successive-approximation ADC with 12-bit
+  resolution (ENOB 9.5-bit) at 500kSPS. It has four external inputs
+  and one internal temperature sensor.
+
+properties:
+  compatible:
+    const: raspberrypi,rp1-adc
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
+  dmas:
+    maxItems: 1
+
+  dma-names:
+    items:
+      - const: rx
+
+  vref-supply:
+    description:
+      Reference voltage regulator 3.3V.
+
+  "#io-channel-cells":
+    const: 1
+
+required:
+  - compatible
+  - reg
+  - interrupts
+  - clocks
+  - vref-supply
+
+additionalProperties: false
+
+examples:
+  - |
+    #include <dt-bindings/clock/raspberrypi,rp1-clocks.h>
+    #include <dt-bindings/interrupt-controller/irq.h>
+
+    adc@400c8000 {
+      compatible = "raspberrypi,rp1-adc";
+      reg = <0x400c8000 0x4000>;
+      interrupts = <52 IRQ_TYPE_LEVEL_HIGH>;
+      clocks = <&rp1_clocks RP1_CLK_ADC>;
+      vref-supply = <&vref_3v3>;
+      #io-channel-cells = <1>;
+    };
diff --git a/MAINTAINERS b/MAINTAINERS
index 72156e5c1f1b..9b69ba3a6dde 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -23457,6 +23457,13 @@ S:	Maintained
 F:	Documentation/devicetree/bindings/media/raspberrypi,rp1-cfe.yaml
 F:	drivers/media/platform/raspberrypi/rp1-cfe/
 
+RASPBERRY PI RP1 ADC DRIVER
+M:	Stanimir Varbanov <svarbanov@suse.de>
+M:	Cheng-Yang Chou <cheng-yang.chou@linux.dev>
+L:	linux-hwmon@vger.kernel.org
+S:	Maintained
+F:	Documentation/devicetree/bindings/hwmon/raspberrypi,rp1-adc.yaml
+
 RASPBERRY PI RP1 PCI DRIVER
 M:	Andrea della Porta <andrea.porta@suse.com>
 S:	Maintained
-- 
2.56.0


