Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DF675606A33F
	for <linux-arm-kernel@archiver.kernel.org>; Wed,  9 Dec 2026 15:37:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=dMhMwpeZ;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wyN04Da1
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=37UbDeemHnmM9KYO8yo3kkIRlinugilUGjkD8lbd7cE=; b=dMhMwpeZP4qKzZ
	vN7iVwPABuLYg7G6UNRWxEtVgEAoMRAWrDCk+X2c0QajSJ59OexHQkVDQwIsTU9WYjRq1K6y3PFDg
	0QF3c71tidjBDYD4wxChKqSxnTRSYYRDxzGaTBXdi34wNluaZ+FNjFmrRi91PaiVgpGd4IGNYTSYL
	agfcYRMqhwJUh1M+W77CuEP1goyTZLpK6jSWgCzu+TBYDHBrr/IaPbsy8rxLBTAKBqjZZz0yYOtiV
	Tu/ZjV6cUDonlDYcz9L9LiVNwh8f5ohibNsvGwEdOJ5zr11Jjte5cf2exvllPyZHY19UWgnqUTbGx
	rybf+vqdCTcA6dmwc7Aw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbJiy-0000000CTG9-3kCc;
	Wed, 09 Dec 2026 15:36:56 +0000
Received: from mail-wm1-x32b.google.com ([2a00:1450:4864:20::32b])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbJiu-0000000CTCV-2XKe
	for linux-arm-kernel@lists.infradead.org;
	Wed, 09 Dec 2026 15:36:54 +0000
Received: by mail-wm1-x32b.google.com with SMTP id 5b1f17b1804b1-4bb64ef5a00so6392305e9.3
        for <linux-arm-kernel@lists.infradead.org>; Wed, 09 Dec 2026 07:36:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796830610; x=1797435410; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=37UbDeemHnmM9KYO8yo3kkIRlinugilUGjkD8lbd7cE=;
        b=wyN04Da1rfvKhRG7pyPFFBYWYsOzKkoqqyuR+iUbROy57PtHwrCnKtWzZSnUC2t6+W
         pTenbv+5YpTC92nT7jNUnykYn6nsrxIaF2rf7ndisUuu5KM3HZ3itOzoiZlkJHCjbmJu
         WSvnMROdrREpy7e+s+KvtX4hXqkpjoOYtkq+t7X1Bu6L2e3WfEnKX/LVwFIQqgZWd2SP
         7g5hHQH7vH0qNm6r42thCCeR88nYbYwl7IB6cWvm5bz7Dj+iCzO79M70z/UllUaqNibg
         vntQx0YGOYmCPLp6lKUVWr+WzEx8zVpOL044ipqWrYqjpa+WqGDmvtGiPhZSBxXe3Xmg
         S/jA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796830610; x=1797435410;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=37UbDeemHnmM9KYO8yo3kkIRlinugilUGjkD8lbd7cE=;
        b=e6KwzJBqOexYERqoul3iplf3wVqvZnD0g7uvmPl3EIutCfI8A7DowVhJZSQ4z2+tSu
         cT8iPYezjPtZOxQTqSVjLVbgInPR4Ka3XBUWDanpxi/ssS/wtmn1inGScvzhOyneLTS1
         +SyHp5K/+jYHS4sNO6lDx3pODZfi/H8MTQDnkOVJbxYzeFG+U3GQ+gO6nNDhBg9TYgNW
         jz/VxfijAZLBiA8cI3rCA4FucX0M/2S/ZoSf/LQ5aFRjo7i92ZMFdNarr8YhH+lzKcTt
         OOKDaZN3+WFXWi0eKvR7Y2R/DeUGrX75/xWNWS1bC5l17PRrC/VrceCTxWSMsuNM1wPX
         it0g==
X-Forwarded-Encrypted: i=1; AL+hErF88S4uUIjforZATn1dC+9pj7diLV6cVuq7NzK1X9kgL3gxPeJxHAM6OYB0Ej1iZidChDFy6FIoDCNtyVyboI/f@lists.infradead.org
X-Gm-Message-State: APuU4Z9dZTjaLMpcuEqnskXbrPPAe+l8qFqL/oYdXHySdNNFlK+glbpy
	IdOvHvTP7FLb+8SiBRrqVtgRj+fXg93SI/1RK8LaTs0GWGTLKt3sfatv
X-Gm-Gg: AZFdTZe8Y5KBjm283qNV26pOx+CVFMHZ6lWSF6UDWCLG5HvyW2TayTaIGmqI4he6XxP
	aIrEMZNZtBdDtBVPhqLyk/+d2l4nzgLUhXShNvR6R7p58Kacn68CnZ38QatvTX8CehQdxxappwR
	fqtLeWuBPbTv3tpg/qvdRg/XqFiBNK/EDWDEhl6XrLj2/iDIkk4lwm4PGIzeJi8c0EDsU+Nby66
	+3NklHFLhMcWokjUiqqzntojyVuHJpWq8BHWlG4bnHv3fQXdS0hPMkgU0JaYKqFUiSPjgCMh98G
	BQrmzyo6KVU7BhWI7823UoV+SHkCNFOpnhKoVlEpp/sj8qucAdkTELcj67TPe3vK87SEskYs20Y
	Mc0JtwSb5an4HT+cbMD+M1ZjYC/1obfZL/Ae7o0Yg1nv0qvM6FQSa2qHY0lgaZJp0hFWVStGUXH
	BYhYD4PpjwTTG3AsreoIkziw1hAaOfnWukqXmmRQnacYztN5zgcpNOEpCkkXjEdBNH7ob6bx7vH
	G+OfHv+rn9gJMshqyOxoB/W4hrpwixrmrIa3ZXnGDzg+Crpdm4s3mHIfJxD8fIW2gSMk9aYHcUf
	lgP3KMEBLMDAEKpD8WNrNbhGz1dpZi9qCdHIju+QZMXXZ3VItWpkxN/u4qikAi/n98uCV9AXvxV
	0uLlgzpiBgL3pWghhsun8CtHiBYIgX6GN/4Xb/YVN3iNE1a7s1qGN7r4mAseRJfF6V3PUee/8Q1
	IgZJE5AC4nMEOM
X-Received: by 2002:a05:600c:870c:b0:4ba:7e6:53d6 with SMTP id 5b1f17b1804b1-4bc0ed3e11cmr59400175e9.33.1796830610446;
        Wed, 09 Dec 2026 07:36:50 -0800 (PST)
Received: from cypher.home.roving-it.com ([2001:8b0:fb11:0:3889:86e0:d449:e2e1])
        by smtp.googlemail.com with ESMTPSA id 5b1f17b1804b1-4bc0f2468cfsm55783625e9.5.2026.12.09.07.36.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 07:36:49 -0800 (PST)
From: Peter Robinson <pbrobinson@gmail.com>
To: Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Florian Fainelli <florian.fainelli@broadcom.com>,
	Broadcom internal kernel review list <bcm-kernel-feedback-list@broadcom.com>,
	Andrea della Porta <andrea.porta@suse.com>,
	Stefan Wahren <wahrenst@gmx.net>,
	Gregor Herburger <gregor.herburger@linutronix.de>,
	=?UTF-8?q?Ma=C3=ADra=20Canal?= <mcanal@igalia.com>,
	devicetree@vger.kernel.org,
	linux-rpi-kernel@lists.infradead.org,
	linux-arm-kernel@lists.infradead.org,
	Dave Stevenson <dave.stevenson@raspberrypi.com>,
	Phil Elwell <phil@raspberrypi.com>
Cc: Peter Robinson <pbrobinson@gmail.com>
Subject: [PATCH 2/7] arm64: dts: broadcom: Move RP1 instantiation to common dtsi
Date: Wed,  9 Dec 2026 15:36:22 +0000
Message-ID: <20261209153639.727669-3-pbrobinson@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261209153639.727669-1-pbrobinson@gmail.com>
References: <20261209153639.727669-1-pbrobinson@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261209_073652_715347_350D8A25 
X-CRM114-Status: GOOD (  14.29  )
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

The RP1 southbridge is attached to the third PCIe controller on every
BCM2712 based Raspberry Pi so move it to the common while the core
Ethernet MAC clock rates are a property of RP1 so move them there to
reduce duplication across the various 5-Series devices.

Signed-off-by: Peter Robinson <pbrobinson@gmail.com>
---
 .../dts/broadcom/bcm2712-rpi-5-b-base.dtsi    |  4 --
 .../boot/dts/broadcom/bcm2712-rpi-5-b.dts     | 42 -------------------
 arch/arm64/boot/dts/broadcom/bcm2712-rpi.dtsi | 42 +++++++++++++++++++
 arch/arm64/boot/dts/broadcom/rp1-common.dtsi  |  4 ++
 4 files changed, 46 insertions(+), 46 deletions(-)

diff --git a/arch/arm64/boot/dts/broadcom/bcm2712-rpi-5-b-base.dtsi b/arch/arm64/boot/dts/broadcom/bcm2712-rpi-5-b-base.dtsi
index 5664aae9993ad..b6d1d1ecbec2b 100644
--- a/arch/arm64/boot/dts/broadcom/bcm2712-rpi-5-b-base.dtsi
+++ b/arch/arm64/boot/dts/broadcom/bcm2712-rpi-5-b-base.dtsi
@@ -182,7 +182,3 @@ &usb {
 &pcie1 {
 	status = "okay";
 };
-
-&pcie2 {
-	status = "okay";
-};
diff --git a/arch/arm64/boot/dts/broadcom/bcm2712-rpi-5-b.dts b/arch/arm64/boot/dts/broadcom/bcm2712-rpi-5-b.dts
index 75b262e292cdd..9bfa333199823 100644
--- a/arch/arm64/boot/dts/broadcom/bcm2712-rpi-5-b.dts
+++ b/arch/arm64/boot/dts/broadcom/bcm2712-rpi-5-b.dts
@@ -18,34 +18,7 @@ aliases {
 	};
 };
 
-&pcie2 {
-	pci@0,0 {
-		reg = <0x0 0x0 0x0 0x0 0x0>;
-		ranges;
-		bus-range = <0 1>;
-		device_type = "pci";
-		#address-cells = <3>;
-		#size-cells = <2>;
-
-		dev@0,0 {
-			compatible = "pci1de4,1";
-			reg = <0x10000 0x0 0x0 0x0 0x0>;
-			ranges = <0x1 0x0 0x0 0x82010000 0x0 0x0 0x0 0x400000>;
-			interrupt-controller;
-			#interrupt-cells = <2>;
-			#address-cells = <3>;
-			#size-cells = <2>;
-
-			#include "rp1-common.dtsi"
-		};
-	};
-};
-
 &rp1_eth {
-	assigned-clocks = <&rp1_clocks RP1_CLK_ETH_TSU>,
-			  <&rp1_clocks RP1_CLK_ETH>;
-	assigned-clock-rates = <50000000>,
-			       <125000000>;
 	status = "okay";
 	phy-mode = "rgmii-id";
 	phy-handle = <&phy1>;
@@ -70,11 +43,6 @@ fan_pwm_default_state: fan-pwm-default-state {
 		bias-pull-down;
 	};
 
-	usb_vbus_default_state: usb-vbus-default-state {
-		function = "vbus1";
-		groups = "vbus1";
-	};
-
 	rp1_spi0_default_state: rp1-spi0-default-state {
 		function = "spi0";
 		groups = "spi0";
@@ -127,13 +95,3 @@ &rp1_pwm1 {
 	pinctrl-names = "default";
 	status = "okay";
 };
-
-&rp1_usb0 {
-	pinctrl-0 = <&usb_vbus_default_state>;
-	pinctrl-names = "default";
-	status = "okay";
-};
-
-&rp1_usb1 {
-	status = "okay";
-};
diff --git a/arch/arm64/boot/dts/broadcom/bcm2712-rpi.dtsi b/arch/arm64/boot/dts/broadcom/bcm2712-rpi.dtsi
index c8eda8ebd3280..016c357eb1514 100644
--- a/arch/arm64/boot/dts/broadcom/bcm2712-rpi.dtsi
+++ b/arch/arm64/boot/dts/broadcom/bcm2712-rpi.dtsi
@@ -93,6 +93,31 @@ &moplet {
 	status = "okay";
 };
 
+&pcie2 {
+	status = "okay";
+
+	pci@0,0 {
+		reg = <0x0 0x0 0x0 0x0 0x0>;
+		ranges;
+		bus-range = <0 1>;
+		device_type = "pci";
+		#address-cells = <3>;
+		#size-cells = <2>;
+
+		dev@0,0 {
+			compatible = "pci1de4,1";
+			reg = <0x10000 0x0 0x0 0x0 0x0>;
+			ranges = <0x1 0x0 0x0 0x82010000 0x0 0x0 0x0 0x400000>;
+			interrupt-controller;
+			#interrupt-cells = <2>;
+			#address-cells = <3>;
+			#size-cells = <2>;
+
+			#include "rp1-common.dtsi"
+		};
+	};
+};
+
 &pixelvalve0 {
 	status = "okay";
 };
@@ -101,6 +126,23 @@ &pixelvalve1 {
 	status = "okay";
 };
 
+&rp1_gpio {
+	usb_vbus_default_state: usb-vbus-default-state {
+		function = "vbus1";
+		groups = "vbus1";
+	};
+};
+
+&rp1_usb0 {
+	pinctrl-0 = <&usb_vbus_default_state>;
+	pinctrl-names = "default";
+	status = "okay";
+};
+
+&rp1_usb1 {
+	status = "okay";
+};
+
 /*
  * The debug UART, i.e. the interface with the system console. On the
  * Raspberry Pi 5 it is on the 3-pin JST-SH 1.0mm connector labelled "UART".
diff --git a/arch/arm64/boot/dts/broadcom/rp1-common.dtsi b/arch/arm64/boot/dts/broadcom/rp1-common.dtsi
index 980a5f3b231e5..a581b520370ea 100644
--- a/arch/arm64/boot/dts/broadcom/rp1-common.dtsi
+++ b/arch/arm64/boot/dts/broadcom/rp1-common.dtsi
@@ -254,6 +254,10 @@ rp1_eth: ethernet@40100000 {
 			 <&rp1_clocks RP1_CLK_ETH>,
 			 <&rp1_clocks RP1_CLK_ETH_TSU>;
 		clock-names = "pclk", "hclk", "tx_clk", "tsu_clk";
+		assigned-clocks = <&rp1_clocks RP1_CLK_ETH_TSU>,
+				  <&rp1_clocks RP1_CLK_ETH>;
+		assigned-clock-rates = <50000000>,
+				       <125000000>;
 		local-mac-address = [00 00 00 00 00 00];
 		status = "disabled";
 
-- 
2.56.1


