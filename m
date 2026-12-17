Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 530FD606A337
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 17 Dec 2026 12:51:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=aV5wQFIy;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=K0kUz9GE
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=RDosEpXbz/RzHeDk4uOWX5v/U0NJ0mAq7cBLkK7iAKo=; b=aV5wQFIyU0FYU8
	ID1G0Ti0qTXtYMic19qWroDeQWhCkuyWEkj3oefVRiMZpZA4lfbqQrmZJ5gJ5gwuP+Cn2SyIEZ9XZ
	VNl+6eTPC/CpAXG5phXUhAB7mvf+ofI4h0OZQFwONSUQMaMfQZFgonKHumM8VY/chVe2PXjxJRzjf
	k+ZUl2p0QQjpCyyDzlHy3dGcS/d4HPRgCID4axsys3eF+xY0oYZf3V/RkhYxGADDuZySs63p4fq5/
	OXND1/BY0BNQaP00fQ/2hPc4dqOE/SkWV0th2iJpU0hjBMm/IHJwkCKQaje4iOIvbqIp/wSZDmqai
	XjCNn6RJrhnHLN4JjISg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeAxV-0000000Gm4j-3CNI;
	Thu, 17 Dec 2026 12:51:45 +0000
Received: from mail-wr1-x432.google.com ([2a00:1450:4864:20::432])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeAwy-0000000Glgp-2BIx
	for linux-arm-kernel@lists.infradead.org;
	Thu, 17 Dec 2026 12:51:13 +0000
Received: by mail-wr1-x432.google.com with SMTP id ffacd0b85a97d-4ecce8cff9aso81879f8f.1
        for <linux-arm-kernel@lists.infradead.org>; Thu, 17 Dec 2026 04:51:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797511870; x=1798116670; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=RDosEpXbz/RzHeDk4uOWX5v/U0NJ0mAq7cBLkK7iAKo=;
        b=K0kUz9GE6zixPCSSDfuMLcBWXlRwfqs7K7rlZa5cahkp+2X+ABhzUZTNa4nf8Fqj4Q
         Pt4nTkiZokEYu7uiAi1freg/z8OG2yJ8baN2zbiMFAQByg2oTWdyJQZ/zBh7Uo6krfwM
         KwP7PdIxa4Xzyim2EPx0vSwhP44iZR9N89i4lJZLYLKlGrMTet3777g0SflpYRl/fAiN
         +OQmRcGOro1JozuO2el6RUGEhXm42KwbVjY6Etf4Vvv3+NNMhFcUg7N6N05UsxkSdqSl
         4cEgg8iX7XXO/ETxTu5nUKqc3WljY213C0iH9U+/rbRq4Bn3D+TOmm0BfvwE2laNsSx9
         zz8w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797511870; x=1798116670;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=RDosEpXbz/RzHeDk4uOWX5v/U0NJ0mAq7cBLkK7iAKo=;
        b=qcBFFmbkPxNxRL8aAUnNPVZXJALxbf9r7tVTJy+xjhKW5HCPktKW9KGSSvpXNx5Uva
         8WJjc3MGQly4EEyiNpzqQjfTsB2Li0/1N1drbUyA1oYor7MUuEFbCoNEMcjDSH1qI/x6
         XFVw8+reK/YwqUvFg0eoVrWoRzYUt1x1EsSRY7MWGqpiHzWIwklzuONP3GR6N0N0VQH3
         Fv9RKsYkaQWvPzth7+02hsc73TyTVUpfIwQkT2QCd0EKEEbRRNhV8WAqVIdxsfz7xd0c
         BCbn5GourusOJ6S7tR+E0nkdhhN/ZnpirZm83cANsZd9KdCPdQ2bWw7K02dfkQReU7F/
         /IHA==
X-Forwarded-Encrypted: i=1; AL+hErFqx2JM5nzlV49F+cECk9iLM3UcoSsCIB+NxIMuLdy8T/gT68yofEWoxL0ukVBHgqFoMkWpHqvoODrJusDbLJVk@lists.infradead.org
X-Gm-Message-State: AB4q+uHfp4ltHVUxslf146Cdd2n0JIlrE4CXVF2Tfi/lZgmkn8sXPMtn
	TDu5M3oQgltFCIO0fAOEmkNagut3cZ+XesFEqQ5aUVT2Hylbap9t4Gky
X-Gm-Gg: AZFdTZfOqaMyrj2hfqFPJxhxRaDjAv+U3T1yJyRF58ncfFb6n00tPeEMqYYFZwcyGJi
	IgcnRH7mSo9dEDW8h9UxqAIlPFntJFZin2t90y9XLSe689yUbU+19pzQumEhmCXf72T7gCw0xzs
	NMG3phwpDd5mf46t6SPbYp42yJJ7urA+ZH1paUxlt+KEG4YkyYfivUbEJ//5SI7HEz5oYg9G1HK
	U4xIm7CYu2yntuu56c/fo4KB7ILGOXTajE9BYKroj6i1uv20js/vjworaFsDn4zqw3WfHNssc46
	vLpHoz5EpU76YK+tZwEvLmbx3KDAaFq6UAlbGYIhY3NDP1QgjoHvEnPEbAJ0BmP1dg3r+/ULZfP
	c5Vooi+uz07/ZAYBQVcIdAuxplWnX6vkV4euDIFYnRI1iTTrhxQwuofbCOa3QdyMyAMGF2oLMb2
	oWbOof59dMo/MWkFB+BZojWjJBCJY+uFy7nBQouQzPj/u7aUdtoPvT1+rbGgKwph/ivEFJdyrox
	RoPXjoL2H/qCDj7z/gESO6RuAKdhVMNy8RnUBoiVrKa4uWWauCg83VP2Hn0YxRJXrYDhQSYGXS6
	kqYYJdAmcfy0O8MSyFowpWVXUrmie4IiVbEJWTUREsfRbvFyl3BOdk83wtOkDwTDqmBghVn26Jn
	8yZ3dH+Rhs/SPFTzmasbgRGneflVFOaDOovrjpVomSpsa6jsyK3GKO4Uwf0Uilmg58LwgGpTydA
	3d5Wp/7W/82JU=
X-Received: by 2002:a5d:5958:0:b0:4b7:adf9:409f with SMTP id ffacd0b85a97d-4ec1da7ebdbmr2512719f8f.49.1797511870422;
        Thu, 17 Dec 2026 04:51:10 -0800 (PST)
Received: from bojack.localdomain ([187.13.215.236])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5c3283e2sm12870195f8f.40.2026.12.17.04.51.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 04:51:10 -0800 (PST)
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
Subject: [PATCH v7 11/19] ARM: dts: imx6ul: Add LVDS support to VAR-6ULCustomBoard
Date: Thu, 17 Dec 2026 13:50:07 +0100
Message-ID: <90c7d94f8a1f4e476caf3ae1d571c66ce004bd08.1797508448.git.stefano.r@variscite.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <cover.1797508448.git.stefano.r@variscite.com>
References: <cover.1797508448.git.stefano.r@variscite.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261217_045112_595124_E43E9AE7 
X-CRM114-Status: GOOD (  17.85  )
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

From: Stefano Radaelli <stefano.r@variscite.com>

Move the panel and its timings out of the Concerto carrier file
so both carriers can share the LVDS description. Use PWM1 for the
backlight on VAR-6ULCustomBoard and keep PWM4 on Concerto.

Signed-off-by: Stefano Radaelli <stefano.r@variscite.com>
---
v6->v7:
 - Split LVDS support out of the initial DART-6UL patches. Add the
   panel include to the i.MX6UL and i.MX6ULL boards here.

v4->v5:
 - Share the panel timings with Concerto and use PWM1 for the DART
   backlight. Omit the display on i.MX6ULZ.

 ...l-var-dart-emmc-sd-card-6ulcustomboard.dts |  1 +
 .../nxp/imx/imx6ul-var-dart-lvds-panel.dtsi   | 30 +++++++++++++++++++
 .../imx/imx6ul-var-som-concerto-common.dtsi   | 23 --------------
 .../nxp/imx/imx6ul-var-som-lvds-panel.dtsi    | 24 +++++++++++++++
 ...l-var-dart-emmc-sd-card-6ulcustomboard.dts |  1 +
 5 files changed, 56 insertions(+), 23 deletions(-)
 create mode 100644 arch/arm/boot/dts/nxp/imx/imx6ul-var-dart-lvds-panel.dtsi

diff --git a/arch/arm/boot/dts/nxp/imx/imx6ul-var-dart-emmc-sd-card-6ulcustomboard.dts b/arch/arm/boot/dts/nxp/imx/imx6ul-var-dart-emmc-sd-card-6ulcustomboard.dts
index caf401ece8f7..6c87e3ad8c94 100644
--- a/arch/arm/boot/dts/nxp/imx/imx6ul-var-dart-emmc-sd-card-6ulcustomboard.dts
+++ b/arch/arm/boot/dts/nxp/imx/imx6ul-var-dart-emmc-sd-card-6ulcustomboard.dts
@@ -9,6 +9,7 @@
 #include "imx6ul-var-dart.dtsi"
 #include "imx6ul-imx6ull-var-emmc.dtsi"
 #include "imx6ul-var-dart-6ulcustomboard.dtsi"
+#include "imx6ul-var-dart-lvds-panel.dtsi"
 #include "imx6ul-imx6ull-var-dart-6ulcustomboard-sd-card.dtsi"
 
 / {
diff --git a/arch/arm/boot/dts/nxp/imx/imx6ul-var-dart-lvds-panel.dtsi b/arch/arm/boot/dts/nxp/imx/imx6ul-var-dart-lvds-panel.dtsi
new file mode 100644
index 000000000000..75af399a35ab
--- /dev/null
+++ b/arch/arm/boot/dts/nxp/imx/imx6ul-var-dart-lvds-panel.dtsi
@@ -0,0 +1,30 @@
+// SPDX-License-Identifier: GPL-2.0+
+/*
+ * LVDS panel backlight wiring for DART-6UL on VAR-6ULCustomBoard.
+ *
+ * Copyright (C) 2026 Variscite Ltd. - https://www.variscite.com
+ */
+
+#include "imx6ul-var-som-lvds-panel.dtsi"
+
+&lcd_backlight {
+	pwms = <&pwm1 0 20000 0>;
+};
+
+&pwm1 {
+	pinctrl-names = "default";
+	pinctrl-0 = <&pinctrl_pwm1>;
+	status = "okay";
+};
+
+&pwm4 {
+	status = "disabled";
+};
+
+&iomuxc {
+	pinctrl_pwm1: pwm1-grp {
+		fsl,pins = <
+			MX6UL_PAD_LCD_DATA00__PWM1_OUT		0x110b0
+		>;
+	};
+};
diff --git a/arch/arm/boot/dts/nxp/imx/imx6ul-var-som-concerto-common.dtsi b/arch/arm/boot/dts/nxp/imx/imx6ul-var-som-concerto-common.dtsi
index 8cc345ea1a4e..5abb620801ee 100644
--- a/arch/arm/boot/dts/nxp/imx/imx6ul-var-som-concerto-common.dtsi
+++ b/arch/arm/boot/dts/nxp/imx/imx6ul-var-som-concerto-common.dtsi
@@ -45,29 +45,6 @@ led-0 {
 			linux,default-trigger = "heartbeat";
 		};
 	};
-
-	lvds_panel: lvds-panel {
-		compatible = "sgd,gktw70sdae4se", "panel-lvds";
-		data-mapping = "jeida-18";
-		width-mm = <153>;
-		height-mm = <86>;
-
-		panel-timing {
-			clock-frequency = <35000000>;
-			hactive = <800>;
-			vactive = <480>;
-			hback-porch = <40>;
-			hfront-porch = <40>;
-			vback-porch = <29>;
-			vfront-porch = <13>;
-			hsync-len = <48>;
-			vsync-len = <3>;
-			hsync-active = <0>;
-			vsync-active = <0>;
-			de-active = <1>;
-			pixelclk-active = <0>;
-		};
-	};
 };
 
 &can1 {
diff --git a/arch/arm/boot/dts/nxp/imx/imx6ul-var-som-lvds-panel.dtsi b/arch/arm/boot/dts/nxp/imx/imx6ul-var-som-lvds-panel.dtsi
index 996b37d35d6e..f2ce219d9f3f 100644
--- a/arch/arm/boot/dts/nxp/imx/imx6ul-var-som-lvds-panel.dtsi
+++ b/arch/arm/boot/dts/nxp/imx/imx6ul-var-som-lvds-panel.dtsi
@@ -4,6 +4,7 @@
  *
  * Copyright 2019-2024 Variscite Ltd.
  * Copyright 2026 Dimonoff
+ * Copyright (C) 2026 Variscite Ltd.
  */
 
 / {
@@ -41,6 +42,29 @@ lvds_enc_out: endpoint {
 			};
 		};
 	};
+
+	lvds_panel: lvds-panel {
+		compatible = "sgd,gktw70sdae4se", "panel-lvds";
+		data-mapping = "jeida-18";
+		width-mm = <153>;
+		height-mm = <86>;
+
+		panel-timing {
+			clock-frequency = <35000000>;
+			hactive = <800>;
+			vactive = <480>;
+			hback-porch = <40>;
+			hfront-porch = <40>;
+			vback-porch = <29>;
+			vfront-porch = <13>;
+			hsync-len = <48>;
+			vsync-len = <3>;
+			hsync-active = <0>;
+			vsync-active = <0>;
+			de-active = <1>;
+			pixelclk-active = <0>;
+		};
+	};
 };
 
 &iomuxc {
diff --git a/arch/arm/boot/dts/nxp/imx/imx6ull-var-dart-emmc-sd-card-6ulcustomboard.dts b/arch/arm/boot/dts/nxp/imx/imx6ull-var-dart-emmc-sd-card-6ulcustomboard.dts
index 58019e185887..aa0a7eade4da 100644
--- a/arch/arm/boot/dts/nxp/imx/imx6ull-var-dart-emmc-sd-card-6ulcustomboard.dts
+++ b/arch/arm/boot/dts/nxp/imx/imx6ull-var-dart-emmc-sd-card-6ulcustomboard.dts
@@ -9,6 +9,7 @@
 #include "imx6ull-var-dart.dtsi"
 #include "imx6ul-imx6ull-var-emmc.dtsi"
 #include "imx6ull-var-dart-6ulcustomboard.dtsi"
+#include "imx6ul-var-dart-lvds-panel.dtsi"
 #include "imx6ul-imx6ull-var-dart-6ulcustomboard-sd-card.dtsi"
 
 / {
-- 
2.47.3


