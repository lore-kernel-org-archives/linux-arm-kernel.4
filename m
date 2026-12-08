Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BE3EC606A32F
	for <linux-arm-kernel@archiver.kernel.org>; Tue,  8 Dec 2026 17:00:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=rmq4P+o2;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=AVEOvkUn
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=CBlXNYrX4I94SMmWJ1cUTijbGZMbJ/6AQaNvkaDY0wg=; b=rmq4P+o2XU0+ms
	e7ZAEqB5v8GD6xSlKDmsOejHfoPafyPyvkqgdScs+juiaak87jcHQRgbJS9wguD7rwwGItV46GrSz
	CWj7tJVwCwwopoXQgOEd/1xrSfnS6Fg9gRLDy5qHMThz8PnBAJsDIS5t2Sf6qVh+0TzNdRRFVYkUU
	k2Ptpg7iJhTzvSq75sNX4SocvpRlAjhZ1HpfJQWe2eZmL1H4jR8AO5izmMVKAg06AO+xa/oJuKJjv
	QlXeli4EqceAdwoRkLGm22jR2hLqDbBi6eRhAQ3mU5STYKtr1ztaEAP9faVkF10TtvS1HrFYU7HKP
	J0Y7hv8nX787YLeAR2+Q==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xayY5-00000009kRc-29io;
	Tue, 08 Dec 2026 17:00:17 +0000
Received: from mail-dy1-x132b.google.com ([2607:f8b0:4864:20::132b])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xayXm-00000009k7g-0sT8
	for linux-arm-kernel@lists.infradead.org;
	Tue, 08 Dec 2026 16:59:59 +0000
Received: by mail-dy1-x132b.google.com with SMTP id 5a478bee46e88-3874cf7625cso6074364eec.0
        for <linux-arm-kernel@lists.infradead.org>; Tue, 08 Dec 2026 08:59:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796749197; x=1797353997; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=CBlXNYrX4I94SMmWJ1cUTijbGZMbJ/6AQaNvkaDY0wg=;
        b=AVEOvkUnUmp/jF88LV7QdBH5PSfKcvp52ECOrpEFn8HqlDZQmh4VOhszhIfRvuk2bM
         bNYiYhj5BBZdpd6zqFcPHLY+6y4yUcC1KBSPwg3mcHpEV+VReA4PslPlQNJiCHCzvCcO
         mh2XH2UvLN0ROEVLtr//TVEkvaMbxnVkyn5Ht+og7Q46wAqewmExM1jtsXhQYrZ95HZ4
         05ap74xTpePKqljc5pHSP90QjGL7UTMAbbYGSbDPc1EA3Rzuw98mawrPbXjoE097Nd1i
         SJaIy4EtI5J8gyGp8920cPc28XnpiaJybWFNJU1VeIZSNt9Q/QDvngJ5/nchVKJ7AabV
         YQwg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796749197; x=1797353997;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=CBlXNYrX4I94SMmWJ1cUTijbGZMbJ/6AQaNvkaDY0wg=;
        b=Kt4VCiMpiXpa4zHbniZpgPTJhPUUqlYBDwp3QSxtl7Ahz/ZjCnjWWNMHGm6moIyWY4
         BLFxlaWzFF9GmHowQM9nL8jdePiiu9LwlRibszyJBrLwndyFh7p7M482EeL3W0A4RjjW
         RNSG2ycymoOEa8zPpIvxAR67vIGNyu5qwYKQxDmutPWLG21sWdvC3vfI2hF2oi8T+PV0
         +Cyq4WS0yVM232/sAHde7IQI3uAJ+3LpOsyBFZMYKwLfvWO9v660POMsPDyRFfY/X0Et
         jkxxM4I03a1UOgEKbLzm2tSZmsYePU+lRtvpgdAKi1TAPVHc5hC53aYsU/23xXq4nI4+
         UFtA==
X-Forwarded-Encrypted: i=1; AL+hErGaRTz+u4Ho8XN8tavoHCVtQsX78tiWxh1Gb7QUrtLG+W1P9XM3eGhbL6qozzDCHv3hGWdAWe56y7D5VEGkbYFm@lists.infradead.org
X-Gm-Message-State: AB4q+uHRTZgMw8Dq1pnaeros5GCXiocY8YUhzY6qyfbPY75TZlviJ7tm
	nCf6Gu45eadnaDn4zsNwU+gV4o8WWoxp5XeGnxsUQHVI4BnwmyetRtuC
X-Gm-Gg: AZFdTZeidAlr1+78z9psYSTR4xC8oGcBJVwdr9JXaX9aqOCH8JfjWq1SZF8bviDae7k
	yzTSimCaEzmNEDbT2vOZyBxzxUYIfrUgDllTYqr4sYYVAC4QGNDF0XBi4Dykc7oIEI/OM8aHAIa
	sQ7P9lKETdB6NTYvrlr9PUAmRo6WQiwP8yUuIeoQ1IZ5Isj2QQZyiSKTc6txKEqPLqvjRIcHM1J
	Dg0sqVvEWiGKvNhiviWOkfednPtCso7A4jo1U8I0E2LqfrDXv9QaDNsUHaxwBCYWmWseqKpOGIr
	8RbqB8nCY2OqiXOrbM9sF7PsB6tarcQ282qlrh036PLrLc5cAzmyYBpJ4h+nJrDbFhpq940s1Gl
	7nJdGc5JUjlkA/s+9pz/FBEWlK61rah3fhVRlslS2nUGJh98Qc9XiineJzzE9J1gX2TieNXM+No
	eihqrBtV9xOARna76ghYBh2Z+snTZraOI5Ex/OUoHdcwyxsvW4DPMFEshpETNTwgxpwaR1gyMl+
	xO0Q9/BhF16+Lp6AQHrjCcaXCsMOJ4ksLATrwreDmceyGYD4EhKUNrVwI4T2SB7iSjR2yWd9O0k
	dsjVYXzjwZQ9jObi7rcW6Y52OhdZ12m/ZrY8MhjkqWS0nX/k2Z1e31LnHj6KGXIYroS1rB7QQdw
	Mv7FDMaEiwFfn8l7Ki0rl
X-Received: by 2002:a05:693c:20ce:10b0:36e:b05e:9a74 with SMTP id 5a478bee46e88-389bc5c857amr69323eec.30.1796749196953;
        Tue, 08 Dec 2026 08:59:56 -0800 (PST)
Received: from localhost.localdomain ([96.44.128.241])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-3875218bc9fsm51987381eec.6.2026.12.08.08.59.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 08:59:56 -0800 (PST)
From: Weihong Guan <weihong.guan@gmail.com>
To: Heiko Stuebner <heiko@sntech.de>
Cc: Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Simon Glass <sjg@chromium.org>,
	Jonas Karlman <jonas@kwiboo.se>,
	Vladislav Leonov <vlad@zlab.su>,
	Angelo Compagnucci <angelo.compagnucci@gmail.com>,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-rockchip@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v4 4/4] ARM: dts: rockchip: Add Luckfox Pico Mini B
Date: Tue,  8 Dec 2026 16:59:48 +0000
Message-ID: <20261208165948.1280063-5-weihong.guan@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261208165948.1280063-1-weihong.guan@gmail.com>
References: <20261208165948.1280063-1-weihong.guan@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261208_085958_309313_C724B96E 
X-CRM114-Status: GOOD (  16.97  )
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
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Simon Glass <sjg@chromium.org>

Add the devicetree for the Luckfox Pico Mini B, a small board using
the Rockchip RV1103 with 64MB of in-package DDR2, a 128MB Winbond SPI
NAND and a microSD slot. The console is on UART2.

Signed-off-by: Simon Glass <sjg@chromium.org>
Assisted-by: Claude:claude-opus-5.5
Signed-off-by: Weihong Guan <weihong.guan@gmail.com>
---
Changes in v4:
- Drop the SD card and SFC pinctrl, now the dtsi's defaults

 arch/arm/boot/dts/rockchip/Makefile           |  1 +
 .../rockchip/rv1103-luckfox-pico-mini-b.dts   | 89 +++++++++++++++++++
 2 files changed, 90 insertions(+)
 create mode 100644 arch/arm/boot/dts/rockchip/rv1103-luckfox-pico-mini-b.dts

diff --git a/arch/arm/boot/dts/rockchip/Makefile b/arch/arm/boot/dts/rockchip/Makefile
index e9f9e0ac3..f1cd927e6 100644
--- a/arch/arm/boot/dts/rockchip/Makefile
+++ b/arch/arm/boot/dts/rockchip/Makefile
@@ -1,5 +1,6 @@
 # SPDX-License-Identifier: GPL-2.0
 dtb-$(CONFIG_ARCH_ROCKCHIP) += \
+	rv1103-luckfox-pico-mini-b.dtb \
 	rv1103b-omega4-evb.dtb \
 	rv1108-elgin-r1.dtb \
 	rv1108-evb.dtb \
diff --git a/arch/arm/boot/dts/rockchip/rv1103-luckfox-pico-mini-b.dts b/arch/arm/boot/dts/rockchip/rv1103-luckfox-pico-mini-b.dts
new file mode 100644
index 000000000..9f377d865
--- /dev/null
+++ b/arch/arm/boot/dts/rockchip/rv1103-luckfox-pico-mini-b.dts
@@ -0,0 +1,89 @@
+// SPDX-License-Identifier: (GPL-2.0+ OR MIT)
+/*
+ * Copyright (c) 2023 Luckfox Electronics Co., Ltd
+ */
+
+/dts-v1/;
+
+#include "rv1103.dtsi"
+
+/ {
+	model = "Luckfox Pico Mini B";
+	compatible = "luckfox,pico-mini-b", "rockchip,rv1103";
+
+	aliases {
+		mmc0 = &sdmmc;
+		serial2 = &uart2;
+	};
+
+	chosen {
+		stdout-path = "serial2:115200n8";
+	};
+
+	memory@0 {
+		device_type = "memory";
+		reg = <0x00000000 0x04000000>;
+	};
+};
+
+&sdmmc {
+	bus-width = <4>;
+	cap-sd-highspeed;
+	disable-wp;
+	status = "okay";
+};
+
+&sfc {
+	status = "okay";
+
+	spi_nand: flash@0 {
+		compatible = "spi-nand";
+		reg = <0>;
+		spi-max-frequency = <75000000>;
+		spi-rx-bus-width = <4>;
+		spi-tx-bus-width = <1>;
+
+		partitions {
+			compatible = "fixed-partitions";
+			#address-cells = <1>;
+			#size-cells = <1>;
+
+			partition@0 {
+				label = "env";
+				reg = <0x00000000 0x00040000>;
+			};
+
+			partition@40000 {
+				label = "idblock";
+				reg = <0x00040000 0x00100000>;
+				read-only;
+			};
+
+			partition@140000 {
+				label = "uboot";
+				reg = <0x00140000 0x00100000>;
+				read-only;
+			};
+
+			partition@240000 {
+				label = "boot";
+				reg = <0x00240000 0x00800000>;
+			};
+
+			partition@a40000 {
+				label = "ubi";
+				reg = <0x00a40000 0x075c0000>;
+			};
+		};
+	};
+};
+
+&uart2 {
+	pinctrl-names = "default";
+	pinctrl-0 = <&uart2m1_xfer>;
+	status = "okay";
+};
+
+&wdt {
+	status = "okay";
+};
-- 
2.56.1


