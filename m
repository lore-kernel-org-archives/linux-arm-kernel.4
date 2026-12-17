Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F03B6606A329
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 17 Dec 2026 12:51:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=ya3tv1On;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hPWZeOYd
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=bBsIRRDay6DmoBVDBu+H2vKXOkIpnQ3CKaOwoKYZXSU=; b=ya3tv1On6uTks3
	wDIdBGWBBNXyFmeaujupXJVNqYiDzZyQlp5XC3I2l1Gf4yKZNz6+2yXmjijwLdKbhsmZkdy0VMWb1
	hS5Wgm/Kun6gBnY/kUsLIvssj4Cb2t7TcwbJpJAu0LIG1ZEhsfe95lqe/p1NbeAsHSOdVKE/aHeq5
	qW1601E/knjRBywKNltqPXnW/qOVjM0BTmk2tSBGFxKiP9Mlen6FehrTBcHxXLtKQxKeMk9XrOMsw
	99YgBGtBobPjKvrrvF9k31JuYLwxrTfxOwPqaAbUJEsQ/U/784hVb295J2Ztacd7pxM8FydzxzzcL
	Du5FBN9KLAfBF0msVbhA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeAxS-0000000Gm1X-3g8Z;
	Thu, 17 Dec 2026 12:51:42 +0000
Received: from mail-wr1-x429.google.com ([2a00:1450:4864:20::429])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeAwu-0000000GlcK-3yXI
	for linux-arm-kernel@lists.infradead.org;
	Thu, 17 Dec 2026 12:51:11 +0000
Received: by mail-wr1-x429.google.com with SMTP id ffacd0b85a97d-4acb44dcd7bso531540f8f.0
        for <linux-arm-kernel@lists.infradead.org>; Thu, 17 Dec 2026 04:51:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797511867; x=1798116667; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=bBsIRRDay6DmoBVDBu+H2vKXOkIpnQ3CKaOwoKYZXSU=;
        b=hPWZeOYdiykZmEDaBY4fhKjUIJGYuVq9Z8AYQu5lZHu7uIMJ7fSAIIzr30FYYuFo6s
         +rF8P+l7HAEnZWspv7k/ou1eB3l+wWk0B5C/IIFRbPTdqRGPdofvqafXdMk/RXKUQfwn
         PhLUqq+hFs/oB7ZpMBuV6E5+QR1oZdG33rJw0XFFWZh7NnpTuZ268YMNnTNSlutH+pOr
         uasopZHfxlfrZMqn0hYKFbpnSGS/mdXmfKD/xA4BI0+9NTXA8GHnTpMTUEtHF0L5SzDq
         ag5vzOHhKOKjvunNmE5BZf2FFa3e9HjB+k/q0MjCOayNXT96DyfqMDP1+1W8ERvGI37L
         kUKw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797511867; x=1798116667;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=bBsIRRDay6DmoBVDBu+H2vKXOkIpnQ3CKaOwoKYZXSU=;
        b=Cj5mhf9QCOthUeRA2pcINfWJ20uN18UuFX+XXOe39p5eKWKHINvvRIWh+EkdG7owlS
         egxcz04ErXK9svBEOlrZ4Iu8xYl/XyACVVhtVoDxZuzhzQtSTDUJkCo9WHElH2bTcga/
         +/rDfNPLGoWjNc9IY25yuJILeGgovq81x32ZB9ijkBk5jQDaBZXwdLh6e0RmRlo5eRmm
         R0fhuhe8A6/eHs6JoADCFKDT2tlvwZ9KaNFKKjYaTIyQpf4gTYWT6zxhW1jOvoImoaIs
         pmL/AB6nKH+xSUkfgLa+HW+zlqTt19D3/CzCDXAyeC1w2DkCoY7BE9tb6qxeMZT4EGl7
         Zq1g==
X-Forwarded-Encrypted: i=1; AL+hErEqQps38EYjSLFInN5M8pRvYwnl6TC12OMufJJa0J7VB1NgQFK6qOL8kGf8kMp4XaOfa7TGJMYxNCf2ZBKfJOQl@lists.infradead.org
X-Gm-Message-State: AB4q+uEXy9x5TcS1FhOq5i0EWAQ59VsEg2amp9p87oYNWzkE0adh+HXC
	xZvICoLxNdRgeDaixxrR65kHaRkGCXNXKv1vfqsA7NuH25GPJ1Cx4bNlpDY/kAz8
X-Gm-Gg: AZFdTZe8DjCJX0oioQh6GvPKtGV5hLyuOsvIRnssZ9KfDYEcAebZ/0TLyeN3jB2VGzQ
	p5mfntYu2YNR3SlcxcMcUemffn0dgZs0GPN+jPXEcYnibExKZ/7rTrzwkYxPiI8DfA7Te3PZExQ
	d0CYhiAcxTSw1Pm51OZZDyFbXF5piCAccJYqfdfQqavGrwg4QBmR7jW7wViUEhoNyjhq5/6ns6G
	uSh5aNPX8oMhAWDoJ5X/xKv8l+cgtHX7pwnnheYxnFxvJviMHv9aPj7H7gDY6jD+MseetCASp+X
	+Vtadx96ZoE2jTP3+UTR06ljKuL4ijtg8LWTz8lELoX36i/9Boy3qtobL3ZQtIjCQrxX/C6whv6
	bHcvAFeUvfW8CFbf85OonXE1Zn2NChtFGz6gYSm2v8YjRc66VBPxjF6KieFcTeXcvF5q/4NFWHz
	pq1vMdVcND2r1eeZ6dRpKSmwmBCc3+x/iPFq5rxCuwUMG31daalBTnig/zlLnTAVfBv93bpstx+
	VpqwmXPJ6U30jVemLM3A5Z+Q42pTJdwartuOQXfEWNRDYvn3Zv0MAWunUpZtC/d2q7otcKZWh3N
	Dl7m7MSgDY8WOlEG+eQe9dJ8O4X/zoxIpUHXcZ+wuMLxOvVBtVxx/OWcdFT8ZDpuz6J58qkpc/O
	seludTD6iSDEnvBLLnK7shvL0ezDpesRkWO/tQnDKJt/WA5YN64G9RMg8ghIjrGjOicjZOF2l/d
	ceTsz8oyV8OmI=
X-Received: by 2002:a05:6000:240e:b0:48e:60ed:b012 with SMTP id ffacd0b85a97d-4ec1fb49425mr3358004f8f.57.1797511867223;
        Thu, 17 Dec 2026 04:51:07 -0800 (PST)
Received: from bojack.localdomain ([187.13.215.236])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5c3283e2sm12870195f8f.40.2026.12.17.04.51.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 04:51:06 -0800 (PST)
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
Subject: [PATCH v7 09/19] ARM: dts: imx6ull: Add DART-6UL on VAR-6ULCustomBoard
Date: Thu, 17 Dec 2026 13:50:05 +0100
Message-ID: <54269fe4e4daee1cae1de6471e2b727bd4d92570.1797508448.git.stefano.r@variscite.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <cover.1797508448.git.stefano.r@variscite.com>
References: <cover.1797508448.git.stefano.r@variscite.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261217_045109_752452_E59E2F5C 
X-CRM114-Status: GOOD (  16.87  )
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

Use the i.MX6ULL SNVS controller for the Ethernet PHY reset and
RTC interrupt on the DART-6UL with eMMC and microSD.

Signed-off-by: Stefano Radaelli <stefano.r@variscite.com>
---
v6->v7:
 - Limit this patch to the basic i.MX6ULL DART-6UL board. Handle the
   VAR-SOM-6UL pin muxing fix separately.

v5->v6:
 - Split out the i.MX6ULL module and carrier changes. Include the DART
   board with eMMC, microSD and WM8904 and its Makefile entry here so
   the ULL wrappers have a user in the same patch.

 arch/arm/boot/dts/nxp/imx/Makefile            |  1 +
 .../imx/imx6ull-var-dart-6ulcustomboard.dtsi  | 18 ++++++++++++++++++
 ...l-var-dart-emmc-sd-card-6ulcustomboard.dts | 19 +++++++++++++++++++
 .../boot/dts/nxp/imx/imx6ull-var-dart.dtsi    | 19 +++++++++++++++++++
 4 files changed, 57 insertions(+)
 create mode 100644 arch/arm/boot/dts/nxp/imx/imx6ull-var-dart-6ulcustomboard.dtsi
 create mode 100644 arch/arm/boot/dts/nxp/imx/imx6ull-var-dart-emmc-sd-card-6ulcustomboard.dts
 create mode 100644 arch/arm/boot/dts/nxp/imx/imx6ull-var-dart.dtsi

diff --git a/arch/arm/boot/dts/nxp/imx/Makefile b/arch/arm/boot/dts/nxp/imx/Makefile
index ca8a9383ce9c..784b69026af2 100644
--- a/arch/arm/boot/dts/nxp/imx/Makefile
+++ b/arch/arm/boot/dts/nxp/imx/Makefile
@@ -636,6 +636,7 @@ dtb-$(CONFIG_SOC_IMX6UL) += \
 	imx6ull-tqma6ull2-mba6ulx.dtb \
 	imx6ull-tqma6ull2l-mba6ulx.dtb \
 	imx6ull-uti260b.dtb \
+	imx6ull-var-dart-emmc-sd-card-6ulcustomboard.dtb \
 	imx6ull-var-som-concerto.dtb \
 	imx6ull-var-som-concerto-full.dtb \
 	imx6ulz-14x14-evk.dtb \
diff --git a/arch/arm/boot/dts/nxp/imx/imx6ull-var-dart-6ulcustomboard.dtsi b/arch/arm/boot/dts/nxp/imx/imx6ull-var-dart-6ulcustomboard.dtsi
new file mode 100644
index 000000000000..bc975ffaf372
--- /dev/null
+++ b/arch/arm/boot/dts/nxp/imx/imx6ull-var-dart-6ulcustomboard.dtsi
@@ -0,0 +1,18 @@
+// SPDX-License-Identifier: GPL-2.0+
+/*
+ * Variscite VAR-6ULCustomBoard for DART-6ULL
+ *
+ * Link: https://variscite.com/carrier-boards/var-6ulcustomboard/
+ *
+ * Copyright (C) 2026 Variscite Ltd. - https://www.variscite.com
+ */
+
+#include "imx6ul-imx6ull-var-dart-6ulcustomboard.dtsi"
+
+&iomuxc_snvs {
+	pinctrl_rtc: rtc-grp {
+		fsl,pins = <
+			MX6ULL_PAD_SNVS_TAMPER7__GPIO5_IO07	0x1b0b0
+		>;
+	};
+};
diff --git a/arch/arm/boot/dts/nxp/imx/imx6ull-var-dart-emmc-sd-card-6ulcustomboard.dts b/arch/arm/boot/dts/nxp/imx/imx6ull-var-dart-emmc-sd-card-6ulcustomboard.dts
new file mode 100644
index 000000000000..58019e185887
--- /dev/null
+++ b/arch/arm/boot/dts/nxp/imx/imx6ull-var-dart-emmc-sd-card-6ulcustomboard.dts
@@ -0,0 +1,19 @@
+// SPDX-License-Identifier: GPL-2.0+
+/*
+ * Copyright (C) 2026 Variscite Ltd. - https://www.variscite.com
+ */
+
+/dts-v1/;
+
+#include "imx6ull.dtsi"
+#include "imx6ull-var-dart.dtsi"
+#include "imx6ul-imx6ull-var-emmc.dtsi"
+#include "imx6ull-var-dart-6ulcustomboard.dtsi"
+#include "imx6ul-imx6ull-var-dart-6ulcustomboard-sd-card.dtsi"
+
+/ {
+	model = "Variscite DART-6UL with i.MX6ULL, eMMC, SD card on VAR-6ULCustomBoard";
+	compatible = "variscite,dart-6ul-imx6ull-emmc-sd-card-6ulcustomboard",
+		     "variscite,dart-6ul-imx6ull",
+		     "fsl,imx6ull";
+};
diff --git a/arch/arm/boot/dts/nxp/imx/imx6ull-var-dart.dtsi b/arch/arm/boot/dts/nxp/imx/imx6ull-var-dart.dtsi
new file mode 100644
index 000000000000..369d5d452913
--- /dev/null
+++ b/arch/arm/boot/dts/nxp/imx/imx6ull-var-dart.dtsi
@@ -0,0 +1,19 @@
+// SPDX-License-Identifier: (GPL-2.0+ OR MIT)
+/*
+ * Common dtsi for Variscite DART-6ULL
+ *
+ * Link: https://variscite.com/system-on-module-som/i-mx-6/i-mx-6ul/dart-6ul/
+ *
+ * Copyright (C) 2026 Variscite Ltd. - https://www.variscite.com/
+ *
+ */
+
+#include "imx6ul-imx6ull-var-dart.dtsi"
+
+&iomuxc_snvs {
+	pinctrl_enet1_gpio: enet1-gpio-grp {
+		fsl,pins = <
+			MX6ULL_PAD_SNVS_TAMPER0__GPIO5_IO00	0x1b0b0
+		>;
+	};
+};
-- 
2.47.3


