Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7A89F606A32D
	for <linux-arm-kernel@archiver.kernel.org>; Mon,  7 Dec 2026 18:26:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=bIdzcMbm;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=J5bPc9jm
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=kycbcCgvCfW6mJnaHnZ7eVE2wKz+sbhj16aofjN3Z2c=; b=bIdzcMbm2bCxz2
	AjNjyx6ayN9whGWRgPwAMAb2FMl8sn56OcFHmtpKkXAtpMTG6/ahMrJWXd5pmTCP/pvqEsvdgmg8V
	u5t95FvH/y1vu19eVd5h0EQlZxDrxBhuBQJThB9HVXyfMJ17w4jbU+sql9a7RcjWnnBAYJMZqG+pt
	VKiIixRzJl/cxbTp0ofhP0aaTD6PkyRntNvIurAmWAQZY2UW+llg/JHpYyR62NZkSrThW7fXJ1Xs+
	dWTREHkXimR+vkHiMpPONG71Dhpmik6PNVpCnYfedIEsWGxM+pYwN4OlyGlDwwafm6g3EG3kXhG7c
	5S4/TAPazPcOiG/gU1dQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xadPx-00000006t8G-3GOX;
	Mon, 07 Dec 2026 18:26:29 +0000
Received: from mail-wr1-x42a.google.com ([2a00:1450:4864:20::42a])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xadPn-00000006suy-1i6a
	for linux-arm-kernel@lists.infradead.org;
	Mon, 07 Dec 2026 18:26:21 +0000
Received: by mail-wr1-x42a.google.com with SMTP id ffacd0b85a97d-48dfc0421d9so3095831f8f.1
        for <linux-arm-kernel@lists.infradead.org>; Mon, 07 Dec 2026 10:26:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796667977; x=1797272777; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=kycbcCgvCfW6mJnaHnZ7eVE2wKz+sbhj16aofjN3Z2c=;
        b=J5bPc9jml3n1Xv7J7qfwl6QwfERCZ2smiRATMPPcr/JCVkD+F7/sM5wcbG8LaKGbYg
         75bLieLxFOUN8mAmq7svzFZ/mzT7BkgLzlJGyFcr4yYI2mDfwg1gp+o6lH8M3l8swi9w
         ZmRSV414CviNoBdmW+CWZlCBcggqhy3yVQiWholidqO99alYNV+3N7aXyNOZ/UhH3Bwg
         pdq45neOGcVSP5NZIm5x7cCXO5dABkyxGOvrH4tKOPyOVxuNTTsBH0Jb+P3qP+1kLIAx
         x5jRK3pRX+BzSi4MNct1SStwn3doEUIekJ3tD6eydxCepG+zKTz18ayL2fYzYHH9I84o
         gjsQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796667977; x=1797272777;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=kycbcCgvCfW6mJnaHnZ7eVE2wKz+sbhj16aofjN3Z2c=;
        b=Pq+jw5ur4c+UbjkKyzWo9AKW0UUiTgUuxyx5HyQux/GWBLmvV+pR3/v0Y/TdM5xmgh
         +n7PIzBFjggzsWAQzRYD9PF5BS8T+xwOGcYOY3eWGM7kizWW02hMeGj04Jd0CINl7qUS
         adafN/1epCsy2dRFZeeAM1KwwaspekuNqLysRglzT9SNmSiYjrh7wQQJsitVFIj4vAOg
         wuxtdtqtDdRqEjNVjg9QQGB4tXRH/YW7sw2cjTeGWPDQbsMzta0tPssm0b7c8GXFC7bA
         FF60CfM4Q52DSliiueTyLS77a5052XwV/1dYJCwwzJa9xDt3TwE4ZZaH/6iOK5f0yhLk
         9WSw==
X-Forwarded-Encrypted: i=1; AL+hErHp1FF+NYI0dxi6tQvCBvCD1xmePKadEFmuBDcNHs4yws2041qO274WqtadBb0LA/sP58jGe/ps/d/KnN8pCYh0@lists.infradead.org
X-Gm-Message-State: AB4q+uEaBUGh504xTMJF5IfZmHtZPqUIKXwffX+uoe8Lp4xatXf4q+aI
	BmphKXlOmT8xAPeqQODDymq301I1feLzrTb14RERA3/nJ+6n7oSCfli7
X-Gm-Gg: AZFdTZeIRAa+FAi7TKSWg54lgfTjblvH8c6SZRyfLLCLLSHTTnxFXezeLbJYZeTank4
	Js/mGPL7XxHeMmeS6x2weARc5YxGOh8+IEffSzjTJt44KSG9bjrbFoGZBqoAhSpmAn3hdgLeS0M
	M9SpX1cdxOHIwYn2lOCZVdjJSCGKOTNaqqZHhaBw2jwGHxmSF8U2EQXk8/ufs9UhWl9PcOYyCoC
	HQ3ELvLK3cCNQBe7LnRrqGV6Q/ZxXtQ1uQf3+EWTGgsySNH80Pom0ClS6Q1pJ5g0oeARbtghb4V
	kNGCOhJ51mWV4Ti0IMaFZwJuO3fhC8ufcN67fmUPZ/ODEMQUK6pTDM3w5gcM5LMBehoFWlklXTd
	RYoRSqWn0AM4BVP9d0Oll2idvgEx2WbwgCVXo+i8XowA2UrdWFXi5hggKjjyljibkW6yl8aRzPT
	wEWBmybxNlyJw4jBNJquim3Fcy3lw0cOXgxUadDrMsSY12F5FdOPOA5pphcv102v1vs07je8OGB
	c6sd76p4JFLA6kfglhJibPuI1YCVPd/DSmSnrEVJkZwx/t1NBhjmlQpHxOwdMIuKHo9K2SSocLJ
	SXCwcNvMDKNtIkZwM0YHt7Nea5FAR3wLcYSjM/QJfK81GFajAi9nVQjg+k0J1fP0KM70ivRSDXf
	RTcp/WpHoqm4AdQXrJg1lTGo/ZhrO+IovboIeILduyzpkBj35r63c1Lg=
X-Received: by 2002:a5d:6f13:0:b0:490:a3e7:8af3 with SMTP id ffacd0b85a97d-4d1ea1d5fc3mr21099675f8f.35.1796667976534;
        Mon, 07 Dec 2026 10:26:16 -0800 (PST)
Received: from Lord-Beerus.station ([93.146.104.162])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d173e9514csm26068527f8f.43.2026.12.07.10.26.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 10:26:16 -0800 (PST)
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
Subject: [PATCH v6 10/13] ARM: dts: imx6ul: Share Variscite PHY clock and update PHY options
Date: Mon,  7 Dec 2026 19:25:53 +0100
Message-ID: <2ccb130e2c5d02760b46afbccd643508276ae401.1796660600.git.stefano.r@variscite.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <cover.1796660600.git.stefano.r@variscite.com>
References: <cover.1796660600.git.stefano.r@variscite.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261207_102620_129019_9501FCB3 
X-CRM114-Status: GOOD (  16.26  )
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

Move rmii_ref_clk from the ENET2 file to the VAR-SOM-6UL common
file. Symphony needs the same clock but must not include the
Concerto FEC2/MDIO configuration to obtain it.

Encode the Micrel RMII clock selection as <1> to match the updated
binding.

The existing Concerto descriptions hold PHY reset for 100 ms but
do not specify a delay after releasing it. Use the reset timing
validated by Variscite: assert reset for 10 ms and wait 100 ms
after deassertion before accessing the PHY. Apply this timing
through the shared Ethernet files to both the existing Concerto
boards and the new variants.

Signed-off-by: Stefano Radaelli <stefano.r@variscite.com>
---
v5->v6:
 - 

v4->v5:
 - Replace the broad Concerto conversion patch with a focused Ethernet
   update. Move the audio, storage and carrier consumer updates into
   patches 7-9 alongside the corresponding shared-file changes.
 - Retain the existing ENET1 and ENET2 option files and move the PHY
   reference clock into the module common file for Symphony to reuse.
 - Encode the Micrel clock-selection property as <1> and apply the
   validated 10 ms assert / 100 ms post-deassert timing through the
   shared Ethernet files, including the existing Concerto boards.

v2->v3:
 - Use the shared storage and wireless option DTSI files.

v1->v2:
 - Use the shared WM8904 codec DTSI in the existing Concerto boards.

 .../dts/nxp/imx/imx6ul-var-som-common.dtsi    |  8 ++++++++
 .../dts/nxp/imx/imx6ul-var-som-enet1.dtsi     |  6 ++++--
 .../dts/nxp/imx/imx6ul-var-som-enet2.dtsi     | 19 ++++++-------------
 3 files changed, 18 insertions(+), 15 deletions(-)

diff --git a/arch/arm/boot/dts/nxp/imx/imx6ul-var-som-common.dtsi b/arch/arm/boot/dts/nxp/imx/imx6ul-var-som-common.dtsi
index d2a9877344ce..ef838ae07297 100644
--- a/arch/arm/boot/dts/nxp/imx/imx6ul-var-som-common.dtsi
+++ b/arch/arm/boot/dts/nxp/imx/imx6ul-var-som-common.dtsi
@@ -20,6 +20,14 @@ memory@80000000 {
 		reg = <0x80000000 0x20000000>;
 	};
 
+	/* ref_clk for micrel ethernet phy */
+	rmii_ref_clk: rmii-ref-clk {
+		compatible = "fixed-clock";
+		#clock-cells = <0>;
+		clock-frequency = <25000000>;
+		clock-output-names = "rmii-ref";
+	};
+
 	reg_3p3v: regulator-3p3v {
 		compatible = "regulator-fixed";
 		regulator-name = "3P3V";
diff --git a/arch/arm/boot/dts/nxp/imx/imx6ul-var-som-enet1.dtsi b/arch/arm/boot/dts/nxp/imx/imx6ul-var-som-enet1.dtsi
index 6b1e34347bec..ace6d9f35b87 100644
--- a/arch/arm/boot/dts/nxp/imx/imx6ul-var-som-enet1.dtsi
+++ b/arch/arm/boot/dts/nxp/imx/imx6ul-var-som-enet1.dtsi
@@ -5,6 +5,7 @@
  *
  * Copyright 2019-2024 Variscite Ltd.
  * Copyright 2026 Dimonoff
+ * Copyright (C) 2026 Variscite Ltd.
  */
 
 &fec1 {
@@ -37,8 +38,9 @@ ethphy0: ethernet-phy@1 {
 		clocks = <&rmii_ref_clk>;
 		clock-names = "rmii-ref";
 		reset-gpios = <&gpio5 0 GPIO_ACTIVE_LOW>;
-		reset-assert-us = <100000>;
+		reset-assert-us = <10000>;
+		reset-deassert-us = <100000>;
 		micrel,led-mode = <1>;
-		micrel,rmii-reference-clock-select-25-mhz;
+		micrel,rmii-reference-clock-select-25-mhz = <1>;
 	};
 };
diff --git a/arch/arm/boot/dts/nxp/imx/imx6ul-var-som-enet2.dtsi b/arch/arm/boot/dts/nxp/imx/imx6ul-var-som-enet2.dtsi
index f0ed71798617..a207a720bd30 100644
--- a/arch/arm/boot/dts/nxp/imx/imx6ul-var-som-enet2.dtsi
+++ b/arch/arm/boot/dts/nxp/imx/imx6ul-var-som-enet2.dtsi
@@ -7,15 +7,6 @@
  * Copyright (C) 2026 Variscite Ltd.
  */
 
-/ {
-	rmii_ref_clk: rmii-ref-clk {
-		compatible = "fixed-clock";
-		#clock-cells = <0>;
-		clock-frequency = <25000000>;
-		clock-output-names = "rmii-ref";
-	};
-};
-
 &fec2 {
 	pinctrl-names = "default";
 	pinctrl-0 = <&pinctrl_enet2>, <&pinctrl_enet2_gpio>, <&pinctrl_enet2_mdio>;
@@ -33,9 +24,10 @@ ethphy0: ethernet-phy@1 {
 			clocks = <&rmii_ref_clk>;
 			clock-names = "rmii-ref";
 			reset-gpios = <&gpio5 0 GPIO_ACTIVE_LOW>;
-			reset-assert-us = <100000>;
+			reset-assert-us = <10000>;
+			reset-deassert-us = <100000>;
 			micrel,led-mode = <1>;
-			micrel,rmii-reference-clock-select-25-mhz;
+			micrel,rmii-reference-clock-select-25-mhz = <1>;
 		};
 
 		ethphy1: ethernet-phy@3 {
@@ -44,9 +36,10 @@ ethphy1: ethernet-phy@3 {
 			clocks = <&rmii_ref_clk>;
 			clock-names = "rmii-ref";
 			reset-gpios = <&gpio5 5 GPIO_ACTIVE_LOW>;
-			reset-assert-us = <100000>;
+			reset-assert-us = <10000>;
+			reset-deassert-us = <100000>;
 			micrel,led-mode = <0>;
-			micrel,rmii-reference-clock-select-25-mhz;
+			micrel,rmii-reference-clock-select-25-mhz = <1>;
 		};
 	};
 };
-- 
2.47.3


