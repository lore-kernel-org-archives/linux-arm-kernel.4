Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8B6B9606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Fri, 11 Dec 2026 15:55:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=akFxUUwk;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VM3S+1SL
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=/ueeJRnh70W+In8vG2zIpj6jQRui2YOxHK1vDfyVRr0=; b=akFxUUwks4tH+A1QrQFKC3wHYu
	piBdWvqzEv6PEQGPkoIV96eb2rBWRC5Z676R8L4q1yZdfpSpCEQBiXs78pHbHWyZRKd+xWxKukpeu
	Ep8fl2PGj8UkNApuMt+M6g0Sj5E9AUi5Wf9uHEZqh3JUXi0qL+dguQG8iA80XB8Cl41cXZV8qQayB
	K4MbIOr0wKOcn6SlA5G9meOxg3ymRKGT+ZYTg3LEV7+/gegf6VqdbLL4g2917Hbvydre23Vs+6+Xk
	LLTk/3Y1WukWLfbSPY2QVn90PjbsWiTct3yONW0ksohGRpR8tRQ4tKqx/9ImVCpCOMFNcXYgLrArq
	AXzMqDBw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xc2yL-00000001EQc-1NT5;
	Fri, 11 Dec 2026 15:55:49 +0000
Received: from mail-dl1-x122f.google.com ([2607:f8b0:4864:20::122f])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xc2yI-00000001EPM-2R6x
	for linux-arm-kernel@lists.infradead.org;
	Fri, 11 Dec 2026 15:55:48 +0000
Received: by mail-dl1-x122f.google.com with SMTP id a92af1059eb24-170135e43c7so2509034c88.0
        for <linux-arm-kernel@lists.infradead.org>; Fri, 11 Dec 2026 07:55:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797004546; x=1797609346; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=/ueeJRnh70W+In8vG2zIpj6jQRui2YOxHK1vDfyVRr0=;
        b=VM3S+1SLvfeqYsDDE2epOuTxPRCWFHvaSQeOmXGsvdtqyzcXJ5T5n+JF++Aw9mYrD0
         9rZkk3+65pz1kgnKvEm+ZsEc1ym6gwSx5j20MNpBWI2nWhF85HweoTS9rvrrPrE7w1Um
         kLpXntJBSs5Hcfj/ygRHxoYWTG09BcTdTg7fjybwiiCumCLuYY5UcF8hZGPg6+tLQjmW
         QFMDXXjc/INmCZqwcNnCgc81x/qsClcmYSPZ/2mOXHUmxMt9aRi6996Qu6acr7tyhp+u
         bPqpwFDrvypoHdPiSs/KkPxlivINBBEzl0Zk/BR1mavx0dU1QTZzOsw/0ADzrCmsTvJi
         MxCw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797004546; x=1797609346;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=/ueeJRnh70W+In8vG2zIpj6jQRui2YOxHK1vDfyVRr0=;
        b=lBtBa/irWa/uE1kZ9dgFH4n13rKgUuoJWqH6qoe2uxqYhJ4X5G/eGezZBWVuY7w4rD
         J/hbYj7kGM2NhYKQcQpqoK5SzVgIsrmxVACQ3aplskL3ZopnE7aZ75+lbmsCEmIZODlx
         Lqtu8lSDexx/wVq/ZXaUWc6yABGLgLGMQtoebRx+0kFVsLY1TibXrS3hXu/xZAmNvAbw
         6R2QJRiWnz6eUFmjwbr+6jnJa6r5zpkSnlQrtSfQTYpcDrKgymmOEbWiDIggylbI6ul1
         vSiWxCm4mx7bLIb7V/Cym6DVlIsj/9nDqQ+uccaWzdAkCpeCqT564PwqHDmm1OkDMMLR
         i/YA==
X-Forwarded-Encrypted: i=1; AL+hErGMzgxGAREl6tD5vTIEC/yRkBGKafC2x+eAFor1wD2LG32nfm5WMZlgoasmlRrbD5xPrr6t82sOuIsCP9Ngxti7@lists.infradead.org
X-Gm-Message-State: AB4q+uEYpmwKqlnsI8i34tvNscE52KbeU/RDiX89yZYtTYuh96qZt2vP
	ThzXxBx7KQ84tgHyiJwzGEhzb58ebX2vZml81hHTSJ91UXxx+ocC5JgX
X-Gm-Gg: AZFdTZcNNK2IOl24h51kdBhJq9POv9loQ8mp7d5jmzLEMXhocXe0Icx+1npPGf/tV3K
	bKe9WmokdB32a0zWNEjDZD8BqzdWtoLbjVl/7HNbV6aSPSPg6V5FVQYKI8pI3bL/B5UdPeRhdoW
	J6t8ORxnsBd1lAaCsBRlcRpraXmAzrOyWDaTBFBV522CDcsR27YOKbZ+rCkCqB27LrkEAljRtgc
	Y3oFdXxkc9th5hH0jHa6/ENPMjddSrLF3cnCjn1emxxjAyKnyeWrjH3CLmOId27qy6yyu3f6Y+M
	hxdauIVLaCquW9dEuSFiXgDb1qIT4JvI9y4nHEGKz0+0j46OgtXPa5i2TomKWgwzwt0lsXRUqcM
	b3thOvRGaMemi5EivG6B47NLh1oRbT587xSyygpZt0KeaX4aaUOOKPmE2r2+Ww54aEbGK6BtS/N
	TL6euI2W3UMXVlUGzv6cEDyZ1LsbqFXkqv9pEZCa4wiy6njihFikaMUpN8jO2jqWZ7TfaFBE1NI
	4NOkLUk6RRiN5XQkACRda0N0FZInF+QgRXDwjwvG3jeU8w6NAC87fbRMUS7FC2kEgCIYJTIYRDs
	c1ceebhatmoz8EmYIJ36arV97zzRHkjjt6AMuJZL5m+DDWYvUuDRhTeFo6gzNkdp0GwIpYMtCWR
	hsurwPHKyz/Qi/PBb82X6qxI=
X-Received: by 2002:a05:7300:2148:b0:381:9593:9984 with SMTP id 5a478bee46e88-389e3660ef3mr3245730eec.37.1797004545513;
        Fri, 11 Dec 2026 07:55:45 -0800 (PST)
Received: from fabio-X870-EAGLE-WIFI7.tail2bb604.ts.net ([2804:1b3:a800:cdd0:dd60:6cdf:dbc4:2f17])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389e773d7c5sm8985608eec.8.2026.12.11.07.55.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 07:55:44 -0800 (PST)
From: Fabio Estevam <festevam@gmail.com>
To: Frank.Li@nxp.com
Cc: gary.bisson@boundarydevices.com,
	robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org,
	devicetree@vger.kernel.org,
	imx@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org,
	Fabio Estevam <festevam@gmail.com>
Subject: [PATCH 1/2] ARM: dts: imx6qdl: Describe Boundary Devices PHY addresses
Date: Fri, 11 Dec 2026 12:55:35 -0300
Message-ID: <20261211155536.916824-1-festevam@gmail.com>
X-Mailer: git-send-email 2.43.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261211_075546_635318_21A2E391 
X-CRM114-Status: GOOD (  17.21  )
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
X-Spam-Status: No, score=-21.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The Nitrogen6 Lite, Nitrogen6X and SABRE Lite describe an MDIO PHY
without a unit address or reg property, which causes dt-schema
warnings:

mdio: Unevaluated properties are not allowed ('ethernet-phy' was unexpected)
ethernet-phy (ethernet-phy-ieee802.3-c22): 'reg' is a required property

The PHY samples its address straps at reset, and the jack LED wiring
can affect the address. The mainline U-Boot v2026.10 nitrogen6x board
code has a probe mask for addresses 4 through 7:

https://github.com/u-boot/u-boot/blob/v2026.10/board/boundary/nitrogen6x/nitrogen6x.c#L287-L294

Describe the candidate addresses in a shared include and retain the
RGMII skew settings at each address. Omit phy-handle so FEC can attach
to the PHY found on the bus.

Signed-off-by: Fabio Estevam <festevam@gmail.com>
---
 .../dts/nxp/imx/imx6qdl-boundary-fec.dtsi     | 87 +++++++++++++++++++
 .../boot/dts/nxp/imx/imx6qdl-nit6xlite.dtsi   | 23 +----
 .../dts/nxp/imx/imx6qdl-nitrogen6_max.dtsi    | 23 +----
 .../boot/dts/nxp/imx/imx6qdl-nitrogen6x.dtsi  | 23 +----
 .../boot/dts/nxp/imx/imx6qdl-sabrelite.dtsi   | 23 +----
 5 files changed, 91 insertions(+), 88 deletions(-)
 create mode 100644 arch/arm/boot/dts/nxp/imx/imx6qdl-boundary-fec.dtsi

diff --git a/arch/arm/boot/dts/nxp/imx/imx6qdl-boundary-fec.dtsi b/arch/arm/boot/dts/nxp/imx/imx6qdl-boundary-fec.dtsi
new file mode 100644
index 000000000000..a3e1394b9cc9
--- /dev/null
+++ b/arch/arm/boot/dts/nxp/imx/imx6qdl-boundary-fec.dtsi
@@ -0,0 +1,87 @@
+// SPDX-License-Identifier: GPL-2.0 OR X11
+/*
+ * Copyright 2013, 2015 Boundary Devices, Inc.
+ * Copyright 2011 Freescale Semiconductor, Inc.
+ * Copyright 2011 Linaro Ltd.
+ */
+
+&fec {
+	mdio {
+		#address-cells = <1>;
+		#size-cells = <0>;
+
+		/*
+		 * The PHY samples address straps at reset. The Ethernet jack
+		 * LED wiring can change the resulting address. Exactly one of
+		 * these addresses is populated, so FEC selects the PHY found
+		 * on the bus without a phy-handle.
+		 */
+		ethernet-phy@4 {
+			compatible = "ethernet-phy-ieee802.3-c22";
+			reg = <4>;
+			txen-skew-ps = <0>;
+			txc-skew-ps = <3000>;
+			rxdv-skew-ps = <0>;
+			rxc-skew-ps = <3000>;
+			rxd0-skew-ps = <0>;
+			rxd1-skew-ps = <0>;
+			rxd2-skew-ps = <0>;
+			rxd3-skew-ps = <0>;
+			txd0-skew-ps = <0>;
+			txd1-skew-ps = <0>;
+			txd2-skew-ps = <0>;
+			txd3-skew-ps = <0>;
+		};
+
+		ethernet-phy@5 {
+			compatible = "ethernet-phy-ieee802.3-c22";
+			reg = <5>;
+			txen-skew-ps = <0>;
+			txc-skew-ps = <3000>;
+			rxdv-skew-ps = <0>;
+			rxc-skew-ps = <3000>;
+			rxd0-skew-ps = <0>;
+			rxd1-skew-ps = <0>;
+			rxd2-skew-ps = <0>;
+			rxd3-skew-ps = <0>;
+			txd0-skew-ps = <0>;
+			txd1-skew-ps = <0>;
+			txd2-skew-ps = <0>;
+			txd3-skew-ps = <0>;
+		};
+
+		ethernet-phy@6 {
+			compatible = "ethernet-phy-ieee802.3-c22";
+			reg = <6>;
+			txen-skew-ps = <0>;
+			txc-skew-ps = <3000>;
+			rxdv-skew-ps = <0>;
+			rxc-skew-ps = <3000>;
+			rxd0-skew-ps = <0>;
+			rxd1-skew-ps = <0>;
+			rxd2-skew-ps = <0>;
+			rxd3-skew-ps = <0>;
+			txd0-skew-ps = <0>;
+			txd1-skew-ps = <0>;
+			txd2-skew-ps = <0>;
+			txd3-skew-ps = <0>;
+		};
+
+		ethernet-phy@7 {
+			compatible = "ethernet-phy-ieee802.3-c22";
+			reg = <7>;
+			txen-skew-ps = <0>;
+			txc-skew-ps = <3000>;
+			rxdv-skew-ps = <0>;
+			rxc-skew-ps = <3000>;
+			rxd0-skew-ps = <0>;
+			rxd1-skew-ps = <0>;
+			rxd2-skew-ps = <0>;
+			rxd3-skew-ps = <0>;
+			txd0-skew-ps = <0>;
+			txd1-skew-ps = <0>;
+			txd2-skew-ps = <0>;
+			txd3-skew-ps = <0>;
+		};
+	};
+};
diff --git a/arch/arm/boot/dts/nxp/imx/imx6qdl-nit6xlite.dtsi b/arch/arm/boot/dts/nxp/imx/imx6qdl-nit6xlite.dtsi
index cebfd622df68..409fc889fbcd 100644
--- a/arch/arm/boot/dts/nxp/imx/imx6qdl-nit6xlite.dtsi
+++ b/arch/arm/boot/dts/nxp/imx/imx6qdl-nit6xlite.dtsi
@@ -4,6 +4,7 @@
  */
 #include <dt-bindings/gpio/gpio.h>
 #include <dt-bindings/input/input.h>
+#include "imx6qdl-boundary-fec.dtsi"
 
 / {
 	chosen {
@@ -181,34 +182,12 @@ &fec {
 	pinctrl-names = "default";
 	pinctrl-0 = <&pinctrl_enet>;
 	phy-mode = "rgmii";
-	phy-handle = <&ethphy>;
 	phy-reset-gpios = <&gpio1 27 GPIO_ACTIVE_LOW>;
 	/delete-property/ interrupts;
 	interrupts-extended = <&gpio1 6 IRQ_TYPE_LEVEL_HIGH>,
 			      <&intc 0 119 IRQ_TYPE_LEVEL_HIGH>;
 	fsl,err006687-workaround-present;
 	status = "okay";
-
-	mdio {
-		#address-cells = <1>;
-		#size-cells = <0>;
-
-		ethphy: ethernet-phy {
-			compatible = "ethernet-phy-ieee802.3-c22";
-			txen-skew-ps = <0>;
-			txc-skew-ps = <3000>;
-			rxdv-skew-ps = <0>;
-			rxc-skew-ps = <3000>;
-			rxd0-skew-ps = <0>;
-			rxd1-skew-ps = <0>;
-			rxd2-skew-ps = <0>;
-			rxd3-skew-ps = <0>;
-			txd0-skew-ps = <0>;
-			txd1-skew-ps = <0>;
-			txd2-skew-ps = <0>;
-			txd3-skew-ps = <0>;
-		};
-	};
 };
 
 &hdmi {
diff --git a/arch/arm/boot/dts/nxp/imx/imx6qdl-nitrogen6_max.dtsi b/arch/arm/boot/dts/nxp/imx/imx6qdl-nitrogen6_max.dtsi
index f8a7218b13ef..5cdca81b8773 100644
--- a/arch/arm/boot/dts/nxp/imx/imx6qdl-nitrogen6_max.dtsi
+++ b/arch/arm/boot/dts/nxp/imx/imx6qdl-nitrogen6_max.dtsi
@@ -4,6 +4,7 @@
  */
 #include <dt-bindings/gpio/gpio.h>
 #include <dt-bindings/input/input.h>
+#include "imx6qdl-boundary-fec.dtsi"
 
 / {
 	chosen {
@@ -322,34 +323,12 @@ &fec {
 	pinctrl-names = "default";
 	pinctrl-0 = <&pinctrl_enet>;
 	phy-mode = "rgmii";
-	phy-handle = <&ethphy>;
 	phy-reset-gpios = <&gpio1 27 GPIO_ACTIVE_LOW>;
 	/delete-property/ interrupts;
 	interrupts-extended = <&gpio1 6 IRQ_TYPE_LEVEL_HIGH>,
 			      <&intc 0 119 IRQ_TYPE_LEVEL_HIGH>;
 	fsl,err006687-workaround-present;
 	status = "okay";
-
-	mdio {
-		#address-cells = <1>;
-		#size-cells = <0>;
-
-		ethphy: ethernet-phy {
-			compatible = "ethernet-phy-ieee802.3-c22";
-			txen-skew-ps = <0>;
-			txc-skew-ps = <3000>;
-			rxdv-skew-ps = <0>;
-			rxc-skew-ps = <3000>;
-			rxd0-skew-ps = <0>;
-			rxd1-skew-ps = <0>;
-			rxd2-skew-ps = <0>;
-			rxd3-skew-ps = <0>;
-			txd0-skew-ps = <0>;
-			txd1-skew-ps = <0>;
-			txd2-skew-ps = <0>;
-			txd3-skew-ps = <0>;
-		};
-	};
 };
 
 &hdmi {
diff --git a/arch/arm/boot/dts/nxp/imx/imx6qdl-nitrogen6x.dtsi b/arch/arm/boot/dts/nxp/imx/imx6qdl-nitrogen6x.dtsi
index 9fe52e0ca7aa..9de171a2cede 100644
--- a/arch/arm/boot/dts/nxp/imx/imx6qdl-nitrogen6x.dtsi
+++ b/arch/arm/boot/dts/nxp/imx/imx6qdl-nitrogen6x.dtsi
@@ -6,6 +6,7 @@
  */
 #include <dt-bindings/gpio/gpio.h>
 #include <dt-bindings/input/input.h>
+#include "imx6qdl-boundary-fec.dtsi"
 
 / {
 	chosen {
@@ -255,34 +256,12 @@ &fec {
 	pinctrl-names = "default";
 	pinctrl-0 = <&pinctrl_enet>;
 	phy-mode = "rgmii";
-	phy-handle = <&ethphy>;
 	phy-reset-gpios = <&gpio1 27 GPIO_ACTIVE_LOW>;
 	/delete-property/ interrupts;
 	interrupts-extended = <&gpio1 6 IRQ_TYPE_LEVEL_HIGH>,
 			      <&intc 0 119 IRQ_TYPE_LEVEL_HIGH>;
 	fsl,err006687-workaround-present;
 	status = "okay";
-
-	mdio {
-		#address-cells = <1>;
-		#size-cells = <0>;
-
-		ethphy: ethernet-phy {
-			compatible = "ethernet-phy-ieee802.3-c22";
-			txen-skew-ps = <0>;
-			txc-skew-ps = <3000>;
-			rxdv-skew-ps = <0>;
-			rxc-skew-ps = <3000>;
-			rxd0-skew-ps = <0>;
-			rxd1-skew-ps = <0>;
-			rxd2-skew-ps = <0>;
-			rxd3-skew-ps = <0>;
-			txd0-skew-ps = <0>;
-			txd1-skew-ps = <0>;
-			txd2-skew-ps = <0>;
-			txd3-skew-ps = <0>;
-		};
-	};
 };
 
 &hdmi {
diff --git a/arch/arm/boot/dts/nxp/imx/imx6qdl-sabrelite.dtsi b/arch/arm/boot/dts/nxp/imx/imx6qdl-sabrelite.dtsi
index 308db8af7371..d7c2785ba9b1 100644
--- a/arch/arm/boot/dts/nxp/imx/imx6qdl-sabrelite.dtsi
+++ b/arch/arm/boot/dts/nxp/imx/imx6qdl-sabrelite.dtsi
@@ -9,6 +9,7 @@
 #include <dt-bindings/gpio/gpio.h>
 #include <dt-bindings/input/input.h>
 #include <dt-bindings/media/video-interfaces.h>
+#include "imx6qdl-boundary-fec.dtsi"
 
 / {
 	chosen {
@@ -283,30 +284,8 @@ &fec {
 	pinctrl-names = "default";
 	pinctrl-0 = <&pinctrl_enet>;
 	phy-mode = "rgmii";
-	phy-handle = <&ethphy>;
 	phy-reset-gpios = <&gpio3 23 GPIO_ACTIVE_LOW>;
 	status = "okay";
-
-	mdio {
-		#address-cells = <1>;
-		#size-cells = <0>;
-
-		ethphy: ethernet-phy {
-			compatible = "ethernet-phy-ieee802.3-c22";
-			txen-skew-ps = <0>;
-			txc-skew-ps = <3000>;
-			rxdv-skew-ps = <0>;
-			rxc-skew-ps = <3000>;
-			rxd0-skew-ps = <0>;
-			rxd1-skew-ps = <0>;
-			rxd2-skew-ps = <0>;
-			rxd3-skew-ps = <0>;
-			txd0-skew-ps = <0>;
-			txd1-skew-ps = <0>;
-			txd2-skew-ps = <0>;
-			txd3-skew-ps = <0>;
-		};
-	};
 };
 
 &hdmi {
-- 
2.43.0


