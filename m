Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 474F8606A325
	for <linux-arm-kernel@archiver.kernel.org>; Sun, 29 Nov 2026 15:08:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=XlSt0GDS;
	dkim=pass (1024-bit key) header.d=amarulasolutions.com header.i=@amarulasolutions.com header.a=rsa-sha256 header.s=google header.b=L6Wf7q4A
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=gHYaIHWCcr3aHjV3ObKLJNiC8HeUBK4L+dNhQpZt30M=; b=XlSt0GDSwoVk/jF/3CZa3xPtit
	fY+TkAhZuwrnDUbbyLm7bA2/o33o67cqHcthC9KJkBsUvr6byIUwh4ObhUg/nOVXuCzf5d4gAWLQf
	cw1YK70RetTOdOoENHoXWroJK3KrNeolqfT2krnt/YdGbf1ry6szs7zBjsBlJW5fqZq/sHRAvm3fH
	VEGRjy4RM6ak0ToKmPiWVSKf/6+ZQbjIFMo+333wMySVo7H/KHJNtIgZArYo8IypEyz2DJl25FHJi
	0L3f/P32y/xvJ4/I8OPE//fTK3pQWjVoUsVFFLZ2Gi49g6PaHJkrKErMXas+TZf3dTVRLvBhYT3/6
	0WD+qo4A==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXgVV-00000002AM7-3p53;
	Sun, 29 Nov 2026 15:08:01 +0000
Received: from mail-wm1-x335.google.com ([2a00:1450:4864:20::335])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXgVS-00000002AKd-2P7g
	for linux-arm-kernel@lists.infradead.org;
	Sun, 29 Nov 2026 15:08:00 +0000
Received: by mail-wm1-x335.google.com with SMTP id 5b1f17b1804b1-4bb6886d30aso91800805e9.3
        for <linux-arm-kernel@lists.infradead.org>; Sun, 29 Nov 2026 07:07:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=amarulasolutions.com; s=google; t=1795964876; x=1796569676; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=gHYaIHWCcr3aHjV3ObKLJNiC8HeUBK4L+dNhQpZt30M=;
        b=L6Wf7q4AM9rds5GrLYjGBhjktj/bL10llJv+Vhaf/cK2xh01yyMOzUQYy/ugzeWONj
         z/M+AkASScnVpQNDCe9yMUzhp3ajhApjvudVFfzGuoFK3HPPkOtwkQVJQBRlB94ad59p
         Vo/OxvlSBj69t8byAihIYiOARg1Jx8CQ6ZKMI=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795964876; x=1796569676;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=gHYaIHWCcr3aHjV3ObKLJNiC8HeUBK4L+dNhQpZt30M=;
        b=jUCdyVjoRvUQKCWiIhM/FpoSDr+EprlgkxtvpJ/vicPlRXZHByu5QEAPaH4kkTcCw2
         hSOvd3Z1XuawIhxRD8M+YPhlqxrbWNUSSBEIA4+dz2dvCmH+DHYn9UwsqrV9zPbymv9Z
         /nRwdXRujm0+0ADKVO5AAnN41XdFukhV5F0Nwmvrvvr2Rm7Y2nRgUxdoNlZ0C8I3iOxD
         CtAa9X10EI32uAAe6tvbRzcIQAFrOrlWCsqeORFcdzwMrMxrDoU+8adY4akt7Hu2YWwT
         oLyl1xHqpmLt7adotXMK7VXfhteTAsld3kGpvNpHhh6dnMXHMmPGXCGHbVQNhszxuA9V
         GwXQ==
X-Forwarded-Encrypted: i=1; AL+hErFoWIJp1pxs3GNtD9kCtmGms/34bt99XNnK3WkgX8oV17mfBTgi+RM//HnDN3CrsWUuDIogXr9IKNB9wsdOEUiL@lists.infradead.org
X-Gm-Message-State: APuU4Z/tzRssHu/+iJxxbsIHsaBoKfaCqWDLMFsdgTJJdgWAQlF5B92r
	CfKL+GbHjH7ZuJONG+z/JKE61HqLQHBRVz2A9BtG7WkxpAjGm23bvwdaLwGFzukTyWM=
X-Gm-Gg: AZFdTZdqaihbhtvP1hXxQZ8/ow+WxZNDY9+CoJXiHngKq+r2SIKfH4uaAdWHsqJFaen
	rNMNtLVzOBmZ6H88tcnMeT2e5+hU8zvxBHG8WQw4Z4WafbQyKYbpVF+6ZlmR/bPT9MkjCxpK8rl
	vMD/cRILYtbhJUAAr/utx4aTsKoS7TGwKILkQItQASs6XarOICSQyNawSkqxjJO+owcPyxs7TN3
	80vIopG1K1oPO27VG4IkRsnrKRnJHBjcpcYzWBVJUcpsIWwYwDDcPb/XXDNdeMGj/qG3ZotM+Wr
	rimwekYrwn6RjiMdYIyXi4dHad6j2YoZpG7dZdKB/7KTyttXkWsgAuB1u9L8VtgigDUAxQxLtXP
	sPhqT8g1120Ascq19An3J4KI9YdgAutxlGpFTFSn1yX9mUT5I2azgqnWXpA+QmqcCEDKVCrcBVH
	e6RtsYR2wL9ua97kqISWWA7o+yO5srxUMd00hoE/wuwKVhuGz63YiD9Fa0iGpyxbtObqwoTRKck
	1ksMuD582HDUtN5wGW84oxwaJCIKMh8tTmNx2hOz4DUXJ1zVCNGC82M+uQ6grDtnVWLNFZHJdD3
	VLiC68gBGnpJXgcxOm2cGPeCMa/5vlRQiIsEDC5MPUM0SN5D49WSR69fdDSHp2YT1fV0O/tEEGg
	8NFZC0D4P0dmyBZDhb5ddDbaOK2XR+q3DoZ9qANQ9UtWrhZtpGFh3AnJ0VrthqvxWBWKjFXNQr5
	IpANmiBEQmu934Fg5rnyGwEfy7hQ==
X-Received: by 2002:a05:600c:4e02:b0:4a4:4d57:8462 with SMTP id 5b1f17b1804b1-4bb88812b1cmr604494975e9.24.1795964876150;
        Sun, 29 Nov 2026 07:07:56 -0800 (PST)
Received: from dario-ThinkPad-P14s-Gen-5.homenet.telecomitalia.it (host-79-14-29-58.business.telecomitalia.it. [79.14.29.58])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb8849247asm878325255e9.7.2026.11.29.07.07.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 07:07:54 -0800 (PST)
From: Dario Binacchi <dario.binacchi@amarulasolutions.com>
To: Frank Li <Frank.Li@nxp.com>
Cc: linux-amarula@amarulasolutions.com,
	michael@amarulasolutions.com,
	Dario Binacchi <dario.binacchi@amarulasolutions.com>,
	Conor Dooley <conor+dt@kernel.org>,
	Fabio Estevam <festevam@gmail.com>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Pengutronix Kernel Team <kernel@pengutronix.de>,
	Rob Herring <robh@kernel.org>,
	Sascha Hauer <s.hauer@pengutronix.de>,
	devicetree@vger.kernel.org,
	imx@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] arm64: dts: imx8mp-icore-mx8mp: add boot phase properties
Date: Sun, 29 Nov 2026 16:07:36 +0100
Message-ID: <20261129150750.2542578-1-dario.binacchi@amarulasolutions.com>
X-Mailer: git-send-email 2.43.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261129_070758_637863_F3500CE5 
X-CRM114-Status: GOOD (  10.44  )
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
X-Spam-Status: No, score=-18.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Add boot phase properties to the resources needed during the boot
process.

The i.Core MX8M Plus SoM and the C.TOUCH 2.0 carrier board need UART,
watchdog, PMIC, GPIO and boot device access.

Tested on i.Core MX8M Plus FE C.TOUCH 2.0 with U-Boot v2027.01-rc3.

Signed-off-by: Dario Binacchi <dario.binacchi@amarulasolutions.com>
---
Based on imx/dt64, which includes the board device tree files.

 .../dts/freescale/imx8mp-icore-mx8mp-ctouch2.dtsi     | 11 +++++++++++
 arch/arm64/boot/dts/freescale/imx8mp-icore-mx8mp.dtsi | 10 ++++++++++
 2 files changed, 21 insertions(+)

diff --git a/arch/arm64/boot/dts/freescale/imx8mp-icore-mx8mp-ctouch2.dtsi b/arch/arm64/boot/dts/freescale/imx8mp-icore-mx8mp-ctouch2.dtsi
index 5338aeb6ec92..5e96159cbd16 100644
--- a/arch/arm64/boot/dts/freescale/imx8mp-icore-mx8mp-ctouch2.dtsi
+++ b/arch/arm64/boot/dts/freescale/imx8mp-icore-mx8mp-ctouch2.dtsi
@@ -40,6 +40,7 @@ reg_usdhc2_vmmc: regulator-usdhc2 {
 		regulator-max-microvolt = <3300000>;
 		gpio = <&gpio2 19 GPIO_ACTIVE_HIGH>;
 		enable-active-high;
+		bootph-pre-ram;
 	};
 };
 
@@ -49,6 +50,10 @@ &flexcan2 {
 	status = "okay";
 };
 
+&gpio2 {
+	bootph-pre-ram;
+};
+
 &i2c2 {
 	clock-frequency = <100000>;
 	pinctrl-names = "default";
@@ -71,6 +76,7 @@ &pwm2 {
 &uart2 {
 	pinctrl-names = "default";
 	pinctrl-0 = <&pinctrl_uart2>;
+	bootph-pre-ram;
 	status = "okay";
 };
 
@@ -109,6 +115,7 @@ &usdhc2 {
 	cd-gpios = <&gpio2 12 GPIO_ACTIVE_LOW>;
 	bus-width = <4>;
 	vmmc-supply = <&reg_usdhc2_vmmc>;
+	bootph-pre-ram;
 	status = "okay";
 };
 
@@ -137,6 +144,7 @@ pinctrl_reg_usdhc2_vmmc: regusdhc2vmmcgrp {
 		fsl,pins = <
 			MX8MP_IOMUXC_SD2_RESET_B__GPIO2_IO19	0x40
 		>;
+		bootph-pre-ram;
 	};
 
 	pinctrl_uart2: uart2grp {
@@ -144,6 +152,7 @@ pinctrl_uart2: uart2grp {
 			MX8MP_IOMUXC_UART2_RXD__UART2_DCE_RX	0x40
 			MX8MP_IOMUXC_UART2_TXD__UART2_DCE_TX	0x40
 		>;
+		bootph-pre-ram;
 	};
 
 	pinctrl_usdhc2: usdhc2grp {
@@ -156,11 +165,13 @@ MX8MP_IOMUXC_SD2_DATA2__USDHC2_DATA2	0x1d0
 			MX8MP_IOMUXC_SD2_DATA3__USDHC2_DATA3	0x1d0
 			MX8MP_IOMUXC_GPIO1_IO04__USDHC2_VSELECT	0xc0
 		>;
+		bootph-pre-ram;
 	};
 
 	pinctrl_usdhc2_gpio: usdhc2gpiogrp {
 		fsl,pins = <
 			MX8MP_IOMUXC_SD2_CD_B__GPIO2_IO12	0x1c4
 		>;
+		bootph-pre-ram;
 	};
 };
diff --git a/arch/arm64/boot/dts/freescale/imx8mp-icore-mx8mp.dtsi b/arch/arm64/boot/dts/freescale/imx8mp-icore-mx8mp.dtsi
index 33066247cd2c..6cc02780a0c3 100644
--- a/arch/arm64/boot/dts/freescale/imx8mp-icore-mx8mp.dtsi
+++ b/arch/arm64/boot/dts/freescale/imx8mp-icore-mx8mp.dtsi
@@ -29,6 +29,7 @@ &i2c1 {
 	clock-frequency = <100000>;
 	pinctrl-names = "default";
 	pinctrl-0 = <&pinctrl_i2c1>;
+	bootph-pre-ram;
 	status = "okay";
 
 	pca9450: pmic@25 {
@@ -38,8 +39,11 @@ pca9450: pmic@25 {
 		pinctrl-names = "default";
 		pinctrl-0 = <&pinctrl_pmic>;
 		reg = <0x25>;
+		bootph-pre-ram;
 
 		regulators {
+			bootph-pre-ram;
+
 			buck1: BUCK1 {
 				regulator-always-on;
 				regulator-boot-on;
@@ -119,6 +123,7 @@ &usdhc3 {
 	pinctrl-0 = <&pinctrl_usdhc3>;
 	pinctrl-1 = <&pinctrl_usdhc3_100mhz>;
 	pinctrl-2 = <&pinctrl_usdhc3_200mhz>;
+	bootph-pre-ram;
 	status = "okay";
 };
 
@@ -126,6 +131,7 @@ &wdog1 {
 	pinctrl-names = "default";
 	pinctrl-0 = <&pinctrl_wdog>;
 	fsl,ext-reset-output;
+	bootph-pre-ram;
 	status = "okay";
 };
 
@@ -135,12 +141,14 @@ pinctrl_i2c1: i2c1grp {
 			MX8MP_IOMUXC_I2C1_SCL__I2C1_SCL		0x400001c3
 			MX8MP_IOMUXC_I2C1_SDA__I2C1_SDA		0x400001c3
 		>;
+		bootph-pre-ram;
 	};
 
 	pinctrl_pmic: pmicgrp {
 		fsl,pins = <
 			MX8MP_IOMUXC_NAND_CE0_B__GPIO3_IO01	0x1c0
 		>;
+		bootph-pre-ram;
 	};
 
 	pinctrl_usdhc3: usdhc3grp {
@@ -157,6 +165,7 @@ MX8MP_IOMUXC_NAND_CE3_B__USDHC3_DATA6	0x1d0
 			MX8MP_IOMUXC_NAND_CLE__USDHC3_DATA7	0x1d0
 			MX8MP_IOMUXC_NAND_CE1_B__USDHC3_STROBE	0x190
 		>;
+		bootph-pre-ram;
 	};
 
 	pinctrl_usdhc3_100mhz: usdhc3-100mhzgrp {
@@ -195,5 +204,6 @@ pinctrl_wdog: wdoggrp {
 		fsl,pins = <
 			MX8MP_IOMUXC_GPIO1_IO02__WDOG1_WDOG_B	0xc6
 		>;
+		bootph-pre-ram;
 	};
 };
---
base-commit: 8cfe8506008e75f27c7299715bf3ab75732ee18c
branch: engicam-imx8mp-icore-bootph

-- 
2.43.0


