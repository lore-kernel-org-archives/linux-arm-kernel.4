Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 81AFA606A339
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 17 Dec 2026 12:51:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=G7rnbEg6;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pOdZDE6+
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=hcDE4Rze8JXORs6mU1PUzZlQBwAt0ELwaywwH0qFLMo=; b=G7rnbEg60ZodYu
	MiW06ujeHTCPkt1EorzETYKJWMe2DDznyPKJg++0fcY60Izxk450/KKkXsfxgeBibeVfAMX3eFhLF
	bEKCN/gDPCxSuWVzWWoziIGy0IGcZ/5XcqeW5WdIiVJXYoBZzMCWwrBKz9ruOjO55rITddOx68bf9
	MG+j8lnLLU7K8t6akZmP9j5skBAJMeY3QC9Ti43jVyV3/gunttFzQjP0SW4iGyT1y32M9yi6pK/Qh
	ZUophI2sLqLVVFZEYupeEuZc+9XnIxHqLsrWI9O5kK7ltro8ICtDXOvfUiSQjOiQNrFOJPmqk7tjS
	j7xY7KLGCNkXvHXKG0Og==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeAws-0000000GlaM-08jZ;
	Thu, 17 Dec 2026 12:51:06 +0000
Received: from mail-wr1-x429.google.com ([2a00:1450:4864:20::429])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeAwo-0000000GlXU-215y
	for linux-arm-kernel@lists.infradead.org;
	Thu, 17 Dec 2026 12:51:04 +0000
Received: by mail-wr1-x429.google.com with SMTP id ffacd0b85a97d-4a42b34e930so569328f8f.2
        for <linux-arm-kernel@lists.infradead.org>; Thu, 17 Dec 2026 04:51:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797511860; x=1798116660; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=hcDE4Rze8JXORs6mU1PUzZlQBwAt0ELwaywwH0qFLMo=;
        b=pOdZDE6+J7TdnRrvWYy6InYIYpFJ6B2tCXljDXvm5QUyKGmvsPUlmqK9zfwwhZaFZw
         VnrBfhP588b3TB9idTnJzAkQjvVokWyYQHEmEsqoFRnnEvq6SvpOTtmJHnnvEYQZheDr
         G2eTKqhHoRpnUOEOmkx4d3dPoANv0v/X4Mi4Wkh4KKxcYlkWewFYygqvaMThVQmoP3ta
         Cl7FL6+gzub3Rzl/JVteOGyBh4jA4i/gbvW7fmBDardEJFShWAUkoYxSkCqpdAuSqjMo
         IgVy3bAiG1HvCI18+hM72WLrGNTTUN9XmjP07QSfaK9e5OyryDQqyCtToInxSZ4QpUBw
         CRjg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797511860; x=1798116660;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=hcDE4Rze8JXORs6mU1PUzZlQBwAt0ELwaywwH0qFLMo=;
        b=hvDY74NpX5EcGD3rIjOKg5cf6/da4dj8naB60B2cxk6cSb8BQxxf5uqaLu3Pl8gPnp
         +zI1/99N4pFKTVQe0fWPxVqm5Jq3eN/Q1n/s5/NqOF2T5acT0CTPA3+gv4L2vnKrqMVL
         zj75mhEOIfhjtEQ2NqzJwt+KClZ2YWatTpfI6hGWZOM+tBB3dXkJEEkc7moGhXmxNPK/
         f/P8RahkXH7TGEVsYftpg/9I0FcS6llWBMjZr7gO5weNutkuAwcZPtxR/oArfwY3gOjp
         yV204YNcY2OUxzMXLc+anD6PeNXkTi8os3DuwBr7JfQ/eXknaXB076gH7fViqVWOZbl1
         asiw==
X-Forwarded-Encrypted: i=1; AL+hErH+BomLJ9FfylTaeVjTDCcBCItyJ84XmQlpjH6fkp+1x46NqvHFCAalx9+A5XpoLjlAA8H71NlLE7HzD0OlNGuO@lists.infradead.org
X-Gm-Message-State: AB4q+uGmcTOLho2mjt4VejpLf310whcFTOe7sNtuUa6Qt+znoMJvF8Cz
	9z12LnCWAjewOgUYroBq5hO5M+XRoD9rML4E5/zBhPCxARoq4jFFCX7E
X-Gm-Gg: AZFdTZc5qPbv/3ptop2447K4Sox/3PcrUb+lEJPvP1kxwBerVc+znKs9zC4L/Gj5w2w
	F14CpkXcm0QudzxvSJWgGpG/LBhZkkdP81e2nh8n60FCsFin8+ZVoOvfQeH9RD0hN9vmXE0e9lq
	tGlh+Yg2de0CSfiG6PxvHbsTKVG6q95b6m4R8VPKVrw0rqdfafZulQCdogcKOpfpDgsU5zqY6cE
	CO9/m6vtRA1r6q2E+lqwlFAg9Pip+EGXdVcvSO5CiDOkVgssSC1f/twuQ+T9pph8tLg+jzPnPQ5
	12A9BGqSCUyifeP0W/ALWemUAqhJw7skbXguIYrsCslFjxMdyl1QeaCSWPz1M0hjpTh8wN6/Sfg
	O+PFCNK2/GygD4NrV/rrCQmRRYxwW6xYMsaUcwVegkg+MHmRJ1DzqOZKMM1VBkznnbE2TumL52C
	bc+cob24RBXoY/P5ZDOumVvpEyOJOxTc0K4Y7SiI3gOedminqv4zUE9+4Yl0XET2VlAESB+1+oX
	wBLV8/gbW0GxWlBvULYPbEGD7jjNSK/ie8Z9eRrYYehJy3QbPehTLTH7xxdUamvnuBai10Zk0Hj
	vKIvFsHEhUt5CTGb2kyjb4RjOfPj7i9rFjstsX6ynHn5wdcuDbFwTwzigVvuNfeQgunnfi/Vv6F
	D2Js+Nq2cJCCxO3mm6C5LYoGkEmYCKYZnciIMcQb3KM5mB/MDhh+zOmrAWVjBmw9I7y786XOKpo
	2hiz3TCAFR62fEgYSp8xolyONDSzBZWVB3XA==
X-Received: by 2002:a05:6000:29d8:b0:4e2:cf03:59a with SMTP id ffacd0b85a97d-4ec1e800a1dmr2146768f8f.47.1797511860364;
        Thu, 17 Dec 2026 04:51:00 -0800 (PST)
Received: from bojack.localdomain ([187.13.215.236])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5c3283e2sm12870195f8f.40.2026.12.17.04.50.58
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 04:50:59 -0800 (PST)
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
	Daniel Baluta <daniel.baluta@nxp.com>,
	Joseph Guo <qijian.guo@nxp.com>,
	Francesco Dolcini <francesco.dolcini@toradex.com>,
	Ernest Van Hoecke <ernest.vanhoecke@toradex.com>,
	Benjamin Hahn <B.Hahn@phytec.de>,
	Mehmet Fide <mehmet.fide@screeningeagle.com>,
	Markus Niebel <Markus.Niebel@ew.tq-group.com>,
	Leonardo Costa <leonardo.costa@toradex.com>,
	Antoine Gouby <antoine.gouby@toradex.com>,
	Hugo Villeneuve <hvilleneuve@dimonoff.com>,
	Marek Vasut <marex@nabladev.com>,
	Qiu Guochang <guochang.qiu@cn.bosch.com>,
	Shawn Guo <shawnguo@kernel.org>,
	Antonin Godard <antonin.godard@bootlin.com>
Subject: [PATCH v7 05/19] ARM: dts: imx6ull: Fix SNVS pin muxing on Variscite Concerto
Date: Thu, 17 Dec 2026 13:50:01 +0100
Message-ID: <577d77ba78e95df5f03880c7a3f9f730b41a21d3.1797508448.git.stefano.r@variscite.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <cover.1797508448.git.stefano.r@variscite.com>
References: <cover.1797508448.git.stefano.r@variscite.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261217_045102_571642_8B0E3621 
X-CRM114-Status: GOOD (  18.18  )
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

The Concerto carrier uses TAMPER5 for the ENET2 PHY reset and
TAMPER8 for the wakeup key. The shared pin groups use the i.MX6UL
pad offsets and the main IOMUX controller on both SoCs.

Move these groups into SoC-specific carrier files so i.MX6ULL
uses the SNVS controller and the corresponding pad offsets.

Fixes: 19435b532a13 ("ARM: dts: imx6ul-var-som-concerto: Factor out common parts for all CPU variants")
Signed-off-by: Stefano Radaelli <stefano.r@variscite.com>
---
v6->v7:
 - Fix the Concerto SNVS pins separately from the other carrier
   changes. Update the existing boards in the same patch.

v4->v5:
 - Move the Concerto SNVS pins into SoC-specific carrier files.

 .../imx/imx6ul-var-som-concerto-board.dtsi    | 24 +++++++++++++++++++
 .../imx/imx6ul-var-som-concerto-common.dtsi   |  7 +-----
 .../nxp/imx/imx6ul-var-som-concerto-full.dts  |  2 +-
 .../dts/nxp/imx/imx6ul-var-som-concerto.dts   |  2 +-
 .../dts/nxp/imx/imx6ul-var-som-enet2.dtsi     |  7 +-----
 .../imx/imx6ull-var-som-concerto-board.dtsi   | 24 +++++++++++++++++++
 .../nxp/imx/imx6ull-var-som-concerto-full.dts |  2 +-
 .../dts/nxp/imx/imx6ull-var-som-concerto.dts  |  2 +-
 8 files changed, 54 insertions(+), 16 deletions(-)
 create mode 100644 arch/arm/boot/dts/nxp/imx/imx6ul-var-som-concerto-board.dtsi
 create mode 100644 arch/arm/boot/dts/nxp/imx/imx6ull-var-som-concerto-board.dtsi

diff --git a/arch/arm/boot/dts/nxp/imx/imx6ul-var-som-concerto-board.dtsi b/arch/arm/boot/dts/nxp/imx/imx6ul-var-som-concerto-board.dtsi
new file mode 100644
index 000000000000..b9d9acaca247
--- /dev/null
+++ b/arch/arm/boot/dts/nxp/imx/imx6ul-var-som-concerto-board.dtsi
@@ -0,0 +1,24 @@
+// SPDX-License-Identifier: GPL-2.0+
+/*
+ * Variscite Concerto carrier board for VAR-SOM-6UL
+ *
+ * Link: https://variscite.com/carrier-boards/concerto-board/
+ *
+ * Copyright (C) 2026 Variscite Ltd. - https://www.variscite.com
+ */
+
+#include "imx6ul-var-som-concerto-common.dtsi"
+
+&iomuxc {
+	pinctrl_enet2_gpio: enet2-gpiogrp {
+		fsl,pins = <
+			MX6UL_PAD_SNVS_TAMPER5__GPIO5_IO05	0x1b0b0
+		>;
+	};
+
+	pinctrl_gpio_key_wakeup: gpio-keys-wakeupgrp {
+		fsl,pins = <
+			MX6UL_PAD_SNVS_TAMPER8__GPIO5_IO08	0x17059
+		>;
+	};
+};
diff --git a/arch/arm/boot/dts/nxp/imx/imx6ul-var-som-concerto-common.dtsi b/arch/arm/boot/dts/nxp/imx/imx6ul-var-som-concerto-common.dtsi
index e5637310ba63..8cc345ea1a4e 100644
--- a/arch/arm/boot/dts/nxp/imx/imx6ul-var-som-concerto-common.dtsi
+++ b/arch/arm/boot/dts/nxp/imx/imx6ul-var-som-concerto-common.dtsi
@@ -5,6 +5,7 @@
  *
  * Copyright 2019 Variscite Ltd.
  * Copyright 2025 Bootlin
+ * Copyright (C) 2026 Variscite Ltd.
  */
 
 #include <dt-bindings/leds/common.h>
@@ -109,12 +110,6 @@ MX6UL_PAD_NAND_CE1_B__GPIO4_IO14	0x17059
 		>;
 	};
 
-	pinctrl_gpio_key_wakeup: gpio-keys-wakeupgrp {
-		fsl,pins = <
-			MX6UL_PAD_SNVS_TAMPER8__GPIO5_IO08	0x17059
-		>;
-	};
-
 	pinctrl_gpio_leds: gpio-ledsgrp {
 		fsl,pins = <
 			MX6UL_PAD_UART3_RX_DATA__GPIO1_IO25	0x1b0b0	/* GPLED2 */
diff --git a/arch/arm/boot/dts/nxp/imx/imx6ul-var-som-concerto-full.dts b/arch/arm/boot/dts/nxp/imx/imx6ul-var-som-concerto-full.dts
index 725f34d6b7ee..7d0cdc863ab0 100644
--- a/arch/arm/boot/dts/nxp/imx/imx6ul-var-som-concerto-full.dts
+++ b/arch/arm/boot/dts/nxp/imx/imx6ul-var-som-concerto-full.dts
@@ -9,7 +9,7 @@
 /dts-v1/;
 
 #include "imx6ul-var-som.dtsi"
-#include "imx6ul-var-som-concerto-common.dtsi"
+#include "imx6ul-var-som-concerto-board.dtsi"
 #include "imx6ul-var-som-wifi.dtsi"
 #include "imx6ul-var-som-enet2.dtsi"
 #include "imx6ul-var-som-enet1.dtsi"
diff --git a/arch/arm/boot/dts/nxp/imx/imx6ul-var-som-concerto.dts b/arch/arm/boot/dts/nxp/imx/imx6ul-var-som-concerto.dts
index c249e15772b8..7b36035b0eda 100644
--- a/arch/arm/boot/dts/nxp/imx/imx6ul-var-som-concerto.dts
+++ b/arch/arm/boot/dts/nxp/imx/imx6ul-var-som-concerto.dts
@@ -10,7 +10,7 @@
 /dts-v1/;
 
 #include "imx6ul-var-som.dtsi"
-#include "imx6ul-var-som-concerto-common.dtsi"
+#include "imx6ul-var-som-concerto-board.dtsi"
 #include "imx6ul-var-som-sd.dtsi"
 #include "imx6ul-var-som-enet2.dtsi"
 #include "imx6ul-var-som-audio.dtsi"
diff --git a/arch/arm/boot/dts/nxp/imx/imx6ul-var-som-enet2.dtsi b/arch/arm/boot/dts/nxp/imx/imx6ul-var-som-enet2.dtsi
index b29fcdc079e3..f0ed71798617 100644
--- a/arch/arm/boot/dts/nxp/imx/imx6ul-var-som-enet2.dtsi
+++ b/arch/arm/boot/dts/nxp/imx/imx6ul-var-som-enet2.dtsi
@@ -4,6 +4,7 @@
  *
  * Copyright 2019-2024 Variscite Ltd.
  * Copyright 2026 Dimonoff
+ * Copyright (C) 2026 Variscite Ltd.
  */
 
 / {
@@ -64,12 +65,6 @@ MX6UL_PAD_ENET2_TX_CLK__ENET2_REF_CLK2	0x4001b031
 		>;
 	};
 
-	pinctrl_enet2_gpio: enet2-gpiogrp {
-		fsl,pins = <
-			MX6UL_PAD_SNVS_TAMPER5__GPIO5_IO05	0x1b0b0 /* fec2 reset */
-		>;
-	};
-
 	pinctrl_enet2_mdio: enet2-mdiogrp {
 		fsl,pins = <
 			MX6UL_PAD_GPIO1_IO06__ENET2_MDIO	0x1b0b0
diff --git a/arch/arm/boot/dts/nxp/imx/imx6ull-var-som-concerto-board.dtsi b/arch/arm/boot/dts/nxp/imx/imx6ull-var-som-concerto-board.dtsi
new file mode 100644
index 000000000000..609670c03a63
--- /dev/null
+++ b/arch/arm/boot/dts/nxp/imx/imx6ull-var-som-concerto-board.dtsi
@@ -0,0 +1,24 @@
+// SPDX-License-Identifier: GPL-2.0+
+/*
+ * Variscite Concerto carrier board for VAR-SOM-6ULL
+ *
+ * Link: https://variscite.com/carrier-boards/concerto-board/
+ *
+ * Copyright (C) 2026 Variscite Ltd. - https://www.variscite.com
+ */
+
+#include "imx6ul-var-som-concerto-common.dtsi"
+
+&iomuxc_snvs {
+	pinctrl_enet2_gpio: enet2-gpiogrp {
+		fsl,pins = <
+			MX6ULL_PAD_SNVS_TAMPER5__GPIO5_IO05	0x1b0b0
+		>;
+	};
+
+	pinctrl_gpio_key_wakeup: gpio-keys-wakeupgrp {
+		fsl,pins = <
+			MX6ULL_PAD_SNVS_TAMPER8__GPIO5_IO08	0x17059
+		>;
+	};
+};
diff --git a/arch/arm/boot/dts/nxp/imx/imx6ull-var-som-concerto-full.dts b/arch/arm/boot/dts/nxp/imx/imx6ull-var-som-concerto-full.dts
index 1b7c1a3383ee..9423868d1eab 100644
--- a/arch/arm/boot/dts/nxp/imx/imx6ull-var-som-concerto-full.dts
+++ b/arch/arm/boot/dts/nxp/imx/imx6ull-var-som-concerto-full.dts
@@ -9,7 +9,7 @@
 /dts-v1/;
 
 #include "imx6ull-var-som.dtsi"
-#include "imx6ul-var-som-concerto-common.dtsi"
+#include "imx6ull-var-som-concerto-board.dtsi"
 #include "imx6ul-var-som-wifi.dtsi"
 #include "imx6ul-var-som-enet2.dtsi"
 #include "imx6ul-var-som-enet1.dtsi"
diff --git a/arch/arm/boot/dts/nxp/imx/imx6ull-var-som-concerto.dts b/arch/arm/boot/dts/nxp/imx/imx6ull-var-som-concerto.dts
index 9c9d16eb1a11..fef072fbec94 100644
--- a/arch/arm/boot/dts/nxp/imx/imx6ull-var-som-concerto.dts
+++ b/arch/arm/boot/dts/nxp/imx/imx6ull-var-som-concerto.dts
@@ -9,7 +9,7 @@
 /dts-v1/;
 
 #include "imx6ull-var-som.dtsi"
-#include "imx6ul-var-som-concerto-common.dtsi"
+#include "imx6ull-var-som-concerto-board.dtsi"
 #include "imx6ul-var-som-sd.dtsi"
 #include "imx6ul-var-som-enet2.dtsi"
 #include "imx6ul-var-som-audio.dtsi"
-- 
2.47.3


