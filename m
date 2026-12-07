Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 81559606A333
	for <linux-arm-kernel@archiver.kernel.org>; Mon,  7 Dec 2026 18:26:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=QfgnZmxz;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WkBNQZyu
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=2okjMEcXCHuOUMq5LX4I64mS1uBdEIrelzxOPCTFDVk=; b=QfgnZmxzXKvc33
	Qi2eYprcnW5DjflLsqOgYy8rKqPr6BcDWL/5tOiopCtQeYb809OZ/8aj2yz5HkKT9bHO7qFlpV+gb
	6omPgfKmy50YoqLKFKhoIW00epXJpqv6iTTEqstuZIExSjk+Pf5mgg+mfETW6EzjI/5IpaFJrvKuf
	X4W7Zm8ws2k67W1Owyx74vRTQBOZOK1IHL5P9ak1HTACvnlnzx/pL0M/i3gjGpqOADJve14lNk1M5
	u/fOzdtencSn34MC1uQwoUTkACW5ZzaSIwdfWspS7o6TpYuA6czf6dsL7PJVkKT6MKdDFyHxndcxz
	xtYEcWvJ2rkJc40Pyh9A==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xadPx-00000006t6w-15Nt;
	Mon, 07 Dec 2026 18:26:29 +0000
Received: from mail-wr1-x432.google.com ([2a00:1450:4864:20::432])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xadPj-00000006ss0-140l
	for linux-arm-kernel@lists.infradead.org;
	Mon, 07 Dec 2026 18:26:20 +0000
Received: by mail-wr1-x432.google.com with SMTP id ffacd0b85a97d-4c3f0acc1easo93019f8f.0
        for <linux-arm-kernel@lists.infradead.org>; Mon, 07 Dec 2026 10:26:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796667974; x=1797272774; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=2okjMEcXCHuOUMq5LX4I64mS1uBdEIrelzxOPCTFDVk=;
        b=WkBNQZyuWKf0qxFaSchfKrpX0q9d6ZDoA/PlGMQDoCnaP/2e8lw+4n79/aFOwuie9c
         CysVkhWkJQMtYhhi+w8nrax0nrLGfAf2W47FnovYlYk+8gQLJSLcgnWcEdpvG3tku6Ty
         yptjNNfO304tiWhoRSOXSZLaoiX87mF0bjjwx6Me0SJNGynIhb8HZ73Cxws8etmI4hZ5
         X6u3Dd16BHdilsjqd9IM2raphCOBchjzLCa0wn1az7rldSr9fVHs+YOTTBjR9AhNbT30
         edJzBg12BQlGCre7KZLXXND/RiBbi++ImmFiEUCqtgK2vQ+adfnGp7lsEYmk1PZe4oZA
         VRJw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796667974; x=1797272774;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=2okjMEcXCHuOUMq5LX4I64mS1uBdEIrelzxOPCTFDVk=;
        b=n6bAw7XdQiX+7Mi2RTcTMaM2jKaadEDYNIlnyuISxpRCR2FagSgTn9ggJZ99JklbSG
         ltYuvEhtJV84fqBQ0Gs44WBOXHUpVGyGIDnlpxY1Pk8uZ3mk3nZ/Qa1w0+bRDBHP2cFO
         ZtY1En0W39AIxshoyHLeoV/cUIvuZemZvav5J+4hIJdA3vCsNh6/Kg77NjtQfEag3S+m
         GNdHpUmHBPq27P+kDVgPVOJ3o6OuhFScL9eAcL1xvOCg85qpXR2crAuPKwRi6sXZcpYS
         V8AfzVOkAHN083L33mrkaVzuytxF7QtxObBUMSSKkE8riPUyt9UuLXSCL0tFB7DV9+Hx
         FEBQ==
X-Forwarded-Encrypted: i=1; AL+hErFoGhh1gkbjHWJNrT9El151ZBTYMSxQZYH7AAFwrUot2yJoRLux0/1VpiN18TPh8GbftgvjlzHxs5RnMzkQGWVc@lists.infradead.org
X-Gm-Message-State: AB4q+uGyp/xd/Roii9cYOYysawro5tV3k8l7/ZHy1yBFowYu4o9bV6+r
	cccjZvj7i2pJRnUfn2n9KNZzRr06piN4FAt6Ukq7fxyCpGNOHYmTDUD/
X-Gm-Gg: AZFdTZcKEHZJX8l4jZGqcp/GPuGWScUReD5HkjQRxqZYfAB1KjoTc4N1+j0LOvkt0L3
	Cm5GKMAM9+0/V3pirIqat0+nPxRYW1wlyFcnwpJ1/H1HJloV4HHjTrpo+eAlkmGZ307aX9KZej7
	wfzYTEv9NSbsj52qh32UjtMvmB/g6FO+kiWetkjC7Xo0wX4RLhPVbWZRiIlYI5SAxcVcFOoDfLm
	eakfDVKFirk7mXt+tXgeRslHkmuWSolzUvafB/03+VDHfs2R2m3czZJ+cVqH/VfiL2/auhp030V
	GQckVfW+Kf/gpl7oqMxWg8UFXOINNwVJdlZGX7zvfzSrUDJ1NJoO1t7jGA8MeF9HRwH4T0gnylZ
	45lWwTTUJ0roGW9RUDPMF7zd1u+9DFHIXiQSe5N6njWIjHVUBOpDaLnCS4JnWhqsYnnkOY85RGq
	DW/Sll18UB/ElFqfvUgDSmxhsDklFw7YpwGixT7ta63130J73tMYfbH7JBXUHtXRJQVEbn4wiGs
	eyPdo3fpI/xnvuvgXOmUFiOMNV2Olc7EHvZlKh3IdHn7YXh3Lv1sbF4sSBrWuDAPn6KJ/9irB72
	DU75E+LRZnP2pEur0qHNhhzcy2sDVZaBZnkFtbaZe6Suj722JhHj6K0SRaBT7FV5K+vz3vDanTN
	eGTjRcbKbVQwOvhQB9HsCQ+deTEzTcba+A9T+66CyWqEt39ByzauoJ7gPBSy208qQ0M46EJ9fzD
	YL
X-Received: by 2002:a05:6000:2613:b0:4ba:a47a:f21c with SMTP id ffacd0b85a97d-4dd80ec0d52mr794594f8f.5.1796667973550;
        Mon, 07 Dec 2026 10:26:13 -0800 (PST)
Received: from Lord-Beerus.station ([93.146.104.162])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d173e9514csm26068527f8f.43.2026.12.07.10.26.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 10:26:13 -0800 (PST)
From: Stefano Radaelli <stefano.radaelli21@gmail.com>
X-Google-Original-From: Stefano Radaelli <stefano.r@variscite.com>
To: Frank Li <Frank.Li@nxp.com>,
	linux-kernel@vger.kernel.org,
	devicetree@vger.kernel.org,
	imx@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org
Cc: pierluigi.p@variscite.com,
	Stefano Radaelli <stefano.r@variscite.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Sascha Hauer <s.hauer@pengutronix.de>,
	Pengutronix Kernel Team <kernel@pengutronix.de>,
	Fabio Estevam <festevam@gmail.com>,
	Shawn Guo <shawnguo@kernel.org>,
	Joseph Guo <qijian.guo@nxp.com>,
	Francesco Dolcini <francesco.dolcini@toradex.com>,
	Josua Mayer <josua@solid-run.com>,
	Ernest Van Hoecke <ernest.vanhoecke@toradex.com>,
	Mehmet Fide <mehmet.fide@screeningeagle.com>,
	Markus Niebel <Markus.Niebel@ew.tq-group.com>,
	Hugo Villeneuve <hvilleneuve@dimonoff.com>,
	Leonardo Costa <leonardo.costa@toradex.com>,
	Antoine Gouby <antoine.gouby@toradex.com>,
	Marek Vasut <marex@nabladev.com>,
	Qiu Guochang <guochang.qiu@cn.bosch.com>
Subject: [PATCH v6 08/13] ARM: dts: imx6ulz: Extend Variscite support and add a DART-6UL board
Date: Mon,  7 Dec 2026 19:25:51 +0100
Message-ID: <8833bf65dd46e926e3da5ba138dc1b2443c6b0d1.1796660600.git.stefano.r@variscite.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <cover.1796660600.git.stefano.r@variscite.com>
References: <cover.1796660600.git.stefano.r@variscite.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261207_102615_461890_F1D9F0BB 
X-CRM114-Status: GOOD (  17.54  )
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

From: Stefano Radaelli <stefano.r@variscite.com>

Describe the DART and VAR-SOM i.MX6ULZ modules and their carrier
pads. Disable the unavailable peripherals and omit the display option.

Register the eMMC VAR-6ULCustomBoard with microSD and WM8904 as
the first board using the DART module on this SoC.

Signed-off-by: Stefano Radaelli <stefano.r@variscite.com>
---
v5->v6:
 - Split out the i.MX6ULZ module and carrier changes. Include the
   DART board with eMMC, microSD and WM8904 and its Makefile entry
   here so the ULZ wrappers have a user in the same patch.

 arch/arm/boot/dts/nxp/imx/Makefile            |  3 +-
 .../imx/imx6ulz-var-dart-6ulcustomboard.dtsi  | 18 +++++++
 ...z-var-dart-emmc-sd-card-6ulcustomboard.dts | 21 ++++++++
 .../boot/dts/nxp/imx/imx6ulz-var-dart.dtsi    | 51 +++++++++++++++++++
 .../imx/imx6ulz-var-som-concerto-board.dtsi   | 38 ++++++++++++++
 .../arm/boot/dts/nxp/imx/imx6ulz-var-som.dtsi | 51 +++++++++++++++++++
 6 files changed, 181 insertions(+), 1 deletion(-)
 create mode 100644 arch/arm/boot/dts/nxp/imx/imx6ulz-var-dart-6ulcustomboard.dtsi
 create mode 100644 arch/arm/boot/dts/nxp/imx/imx6ulz-var-dart-emmc-sd-card-6ulcustomboard.dts
 create mode 100644 arch/arm/boot/dts/nxp/imx/imx6ulz-var-dart.dtsi
 create mode 100644 arch/arm/boot/dts/nxp/imx/imx6ulz-var-som-concerto-board.dtsi
 create mode 100644 arch/arm/boot/dts/nxp/imx/imx6ulz-var-som.dtsi

diff --git a/arch/arm/boot/dts/nxp/imx/Makefile b/arch/arm/boot/dts/nxp/imx/Makefile
index 784b69026af2..43194d511a30 100644
--- a/arch/arm/boot/dts/nxp/imx/Makefile
+++ b/arch/arm/boot/dts/nxp/imx/Makefile
@@ -641,7 +641,8 @@ dtb-$(CONFIG_SOC_IMX6UL) += \
 	imx6ull-var-som-concerto-full.dtb \
 	imx6ulz-14x14-evk.dtb \
 	imx6ulz-bsh-smm-m2.dtb \
-	imx6ulz-bsh-smm-m2b.dtb
+	imx6ulz-bsh-smm-m2b.dtb \
+	imx6ulz-var-dart-emmc-sd-card-6ulcustomboard.dtb
 
 imx7d-colibri-emmc-aster-tdx-panel-cap-touch-7inch-parallel-dtbs := \
 	imx7d-colibri-emmc-aster.dtb \
diff --git a/arch/arm/boot/dts/nxp/imx/imx6ulz-var-dart-6ulcustomboard.dtsi b/arch/arm/boot/dts/nxp/imx/imx6ulz-var-dart-6ulcustomboard.dtsi
new file mode 100644
index 000000000000..c2b27175e32a
--- /dev/null
+++ b/arch/arm/boot/dts/nxp/imx/imx6ulz-var-dart-6ulcustomboard.dtsi
@@ -0,0 +1,18 @@
+// SPDX-License-Identifier: GPL-2.0+
+/*
+ * Copyright (C) 2026 Variscite Ltd. - https://www.variscite.com
+ */
+
+#include "imx6ull-var-dart-6ulcustomboard.dtsi"
+
+&can1 {
+	status = "disabled";
+};
+
+&fec2 {
+	status = "disabled";
+};
+
+&lcdif {
+	status = "disabled";
+};
diff --git a/arch/arm/boot/dts/nxp/imx/imx6ulz-var-dart-emmc-sd-card-6ulcustomboard.dts b/arch/arm/boot/dts/nxp/imx/imx6ulz-var-dart-emmc-sd-card-6ulcustomboard.dts
new file mode 100644
index 000000000000..58deb9e27364
--- /dev/null
+++ b/arch/arm/boot/dts/nxp/imx/imx6ulz-var-dart-emmc-sd-card-6ulcustomboard.dts
@@ -0,0 +1,21 @@
+// SPDX-License-Identifier: GPL-2.0+
+/*
+ * Copyright (C) 2026 Variscite Ltd. - https://www.variscite.com
+ */
+
+/dts-v1/;
+
+#include "imx6ulz.dtsi"
+#include "imx6ulz-var-dart.dtsi"
+#include "imx6ul-imx6ull-var-emmc.dtsi"
+#include "imx6ul-imx6ull-var-dart-wm8904.dtsi"
+#include "imx6ulz-var-dart-6ulcustomboard.dtsi"
+#include "imx6ul-imx6ull-var-dart-6ulcustomboard-sd-card.dtsi"
+
+/ {
+	model = "Variscite DART-6UL with i.MX6ULZ, eMMC, SD card & WM8904 support on VAR-6ULCustomBoard";
+	compatible = "variscite,dart-6ul-imx6ulz-emmc-sd-card-6ulcustomboard",
+		     "variscite,dart-6ul-imx6ulz",
+		     "fsl,imx6ulz",
+		     "fsl,imx6ull";
+};
diff --git a/arch/arm/boot/dts/nxp/imx/imx6ulz-var-dart.dtsi b/arch/arm/boot/dts/nxp/imx/imx6ulz-var-dart.dtsi
new file mode 100644
index 000000000000..b6a3518a3769
--- /dev/null
+++ b/arch/arm/boot/dts/nxp/imx/imx6ulz-var-dart.dtsi
@@ -0,0 +1,51 @@
+// SPDX-License-Identifier: (GPL-2.0+ OR MIT)
+/*
+ * Common dtsi for Variscite DART-6ULZ
+ *
+ * Link: https://variscite.com/system-on-module-som/i-mx-6/i-mx-6ul/dart-6ul/
+ *
+ * Copyright (C) 2026 Variscite Ltd. - https://www.variscite.com/
+ *
+ */
+
+#include "imx6ul-imx6ull-var-dart.dtsi"
+
+&fec1 {
+	status = "disabled";
+};
+
+&pxp {
+	status = "disabled";
+};
+
+&tsc {
+	status = "disabled";
+};
+
+&iomuxc_snvs {
+	pinctrl_brcm_bt: brcm-bt-grp {
+		fsl,pins = <
+			MX6ULL_PAD_SNVS_TAMPER4__GPIO5_IO04	0x1b0b0 /* BT_REG_ON */
+		>;
+	};
+
+	pinctrl_brcm_wifi: brcm-wifi-grp {
+		fsl,pins = <
+			MX6ULL_PAD_SNVS_TAMPER2__GPIO5_IO02	0x1b0b0 /* WL_PWR */
+			MX6ULL_PAD_SNVS_TAMPER6__GPIO5_IO06	0x1b0b0 /* WL_REG_ON */
+		>;
+	};
+
+	pinctrl_enet1_gpio: enet1-gpio-grp {
+		fsl,pins = <
+			MX6ULL_PAD_SNVS_TAMPER0__GPIO5_IO00	0x1b0b0
+		>;
+	};
+
+	pinctrl_wifi: wifi-grp {
+		fsl,pins = <
+			MX6ULL_PAD_SNVS_TAMPER2__GPIO5_IO02	0x1b0b0
+			MX6ULL_PAD_SNVS_TAMPER6__GPIO5_IO06	0x03029
+		>;
+	};
+};
diff --git a/arch/arm/boot/dts/nxp/imx/imx6ulz-var-som-concerto-board.dtsi b/arch/arm/boot/dts/nxp/imx/imx6ulz-var-som-concerto-board.dtsi
new file mode 100644
index 000000000000..5a11e43027a4
--- /dev/null
+++ b/arch/arm/boot/dts/nxp/imx/imx6ulz-var-som-concerto-board.dtsi
@@ -0,0 +1,38 @@
+// SPDX-License-Identifier: GPL-2.0+
+/*
+ * Copyright (C) 2026 Variscite Ltd. - https://www.variscite.com
+ */
+
+#include "imx6ul-var-som-concerto-common.dtsi"
+
+&can1 {
+	status = "disabled";
+};
+
+&fec2 {
+	status = "disabled";
+};
+
+&lcdif {
+	status = "disabled";
+};
+
+&iomuxc_snvs {
+	pinctrl_enet2_gpio: enet2-gpiogrp {
+		fsl,pins = <
+			MX6ULL_PAD_SNVS_TAMPER5__GPIO5_IO05	0x1b0b0
+		>;
+	};
+
+	pinctrl_ft5x06_ts_gpio: ft5x06-ts-gpio-grp {
+		fsl,pins = <
+			MX6ULL_PAD_SNVS_TAMPER9__GPIO5_IO09	0x80000000
+		>;
+	};
+
+	pinctrl_gpio_key_wakeup: gpio-keys-wakeupgrp {
+		fsl,pins = <
+			MX6ULL_PAD_SNVS_TAMPER8__GPIO5_IO08	0x17059
+		>;
+	};
+};
diff --git a/arch/arm/boot/dts/nxp/imx/imx6ulz-var-som.dtsi b/arch/arm/boot/dts/nxp/imx/imx6ulz-var-som.dtsi
new file mode 100644
index 000000000000..01087cfd504a
--- /dev/null
+++ b/arch/arm/boot/dts/nxp/imx/imx6ulz-var-som.dtsi
@@ -0,0 +1,51 @@
+// SPDX-License-Identifier: (GPL-2.0+ OR MIT)
+/*
+ * Common dtsi for Variscite VAR-SOM-6ULZ
+ *
+ * Link: https://variscite.com/system-on-module-som/i-mx-6/i-mx-6ul/var-som-6ul/
+ *
+ * Copyright (C) 2026 Variscite Ltd. - https://www.variscite.com/
+ *
+ */
+
+#include "imx6ul-var-som-common.dtsi"
+
+&fec1 {
+	status = "disabled";
+};
+
+&pxp {
+	status = "disabled";
+};
+
+&tsc {
+	status = "disabled";
+};
+
+&iomuxc_snvs {
+	pinctrl_brcm_bt: brcm-bt-grp {
+		fsl,pins = <
+			MX6ULL_PAD_SNVS_TAMPER4__GPIO5_IO04	0x1b0b0 /* BT_REG_ON */
+		>;
+	};
+
+	pinctrl_brcm_wifi: brcm-wifi-grp {
+		fsl,pins = <
+			MX6ULL_PAD_SNVS_TAMPER2__GPIO5_IO02	0x1b0b0 /* WL_PWR */
+			MX6ULL_PAD_SNVS_TAMPER6__GPIO5_IO06	0x1b0b0 /* WL_REG_ON */
+		>;
+	};
+
+	pinctrl_enet1_gpio: enet1-gpio-grp {
+		fsl,pins = <
+			MX6ULL_PAD_SNVS_TAMPER0__GPIO5_IO00	0x1b0b0
+		>;
+	};
+
+	pinctrl_wifi: wifi-grp {
+		fsl,pins = <
+			MX6ULL_PAD_SNVS_TAMPER2__GPIO5_IO02	0x1b0b0
+			MX6ULL_PAD_SNVS_TAMPER6__GPIO5_IO06	0x03029
+		>;
+	};
+};
-- 
2.47.3


