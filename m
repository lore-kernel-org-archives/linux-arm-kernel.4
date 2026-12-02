Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 45A33606A323
	for <linux-arm-kernel@archiver.kernel.org>; Wed,  2 Dec 2026 01:40:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=figRdFvY;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=O0j92Spt
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=6eziHv6nFT2Y8A9RB7URtNVcGqPMXwbfDuumLIaIQmY=; b=figRdFvYHsBT0y
	FOrWaN7GP5R9UL6mbvLIg4YnboyIUfsVxiqEz94AWjIXeluNNRfHdJbzg3n4mQyVqrakFsw0HuSj/
	UENCpgCLX3My71qZsUkWPc2wXB19C8RV+7FoPmR4NH21t14W6ApbBWHVo/qZiDPXdkGS0tbnsrPyY
	8sLP194RyB5I1yfsA613/bSk/D/FjWEoHCO9+BAh5s/JCSxvSkrGcijJ7x6Xvm8XzeZBszac+/g6I
	SZdJ482ZfXXuybVob8awausgBzTxuNGtGAi8s63InHs5DVYjgOuGmSttzjMkGmyaVr6rI2jlEhmvR
	fibCP54Xnk4wAUkFvg2A==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYZKm-00000009tYH-2WUL;
	Wed, 02 Dec 2026 01:40:36 +0000
Received: from mail-pj1-x1035.google.com ([2607:f8b0:4864:20::1035])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYZKb-00000009tRs-27of
	for linux-arm-kernel@lists.infradead.org;
	Wed, 02 Dec 2026 01:40:28 +0000
Received: by mail-pj1-x1035.google.com with SMTP id 98e67ed59e1d1-3b51a9606e8so4075553a91.3
        for <linux-arm-kernel@lists.infradead.org>; Tue, 01 Dec 2026 17:40:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796175624; x=1796780424; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=6eziHv6nFT2Y8A9RB7URtNVcGqPMXwbfDuumLIaIQmY=;
        b=O0j92SptXpvVYiVWwB9W9GQFKOPQaUfQmd70/Wh7+Y+GFAOrIAOEwzsEI4kJfsufe2
         ECAsei8zBsaa7gaCEhsOJ0DSJgWLCweWA3TbKkARynCNRPZKMwi9IvNIuGTtKObGCz/7
         mPz1tftRDsHKd2CfeKQjKk0it4uPsx9fjq3H17rjaIMYQxnGfqqXTzgKYmgCHyCiOobe
         W6i5r9mN3nFI7qceK7zDkZB1GLtWHLMiWGAL1cpPsrwcFhi56VvaZsryVKiQzQA/EQxy
         nYYPRBSLyjbFnWkK/2xWbc5cPTd8Sf6exuGojoqnkuVSpz4LVM2b/OeEFT0hD7UmGGvc
         YkAg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796175624; x=1796780424;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=6eziHv6nFT2Y8A9RB7URtNVcGqPMXwbfDuumLIaIQmY=;
        b=GkTZfSEx0b5eC8whiRASauPYU0nwKQ+C6J30WR8EAyZWyWHZB09w/WWLS8jhi/TWiE
         i3CRAGkoUZipCPvcMSG9rdaFEaPvJfF2GFCDam85NOmivrPnTTIggXT9ys1JV04HFnfy
         mSAhEBemqR9clbLvGLNJBwRZCtDKvy3nd8Rx/Vp7LRWO1CAQuBLqJPnuoYXSxesgOrNA
         IVLJq4lHlZKdmuJma4iJJfYCx7zUG6ujaj0nmOFdrRJaSMiNrZGPjcAwA7jjnTJVGO0G
         0wxGhNlHG+UNzjQcZV28RKoRYNcl4Uxf3ool1jPiOv2I8djfjH04rYErKvoSPStvrpop
         sXiw==
X-Forwarded-Encrypted: i=1; AL+hErH9lAqy/MMdMLuTQOW7tOcl8kCzoJl4V2kJvyugVIr5BVut1KGtU5La2akTdrScJzMIsgL1D4uVz9KNKW7RbdTf@lists.infradead.org
X-Gm-Message-State: APuU4Z9nLh2cSSFsTfJhf3yDaiPGd95eVGnDJcUC23b7Uo8CBTsVmQX1
	fTP0Fxwh3StGMbt+kq+ogurrGgDl/zPKWysAS1hexYAFQymrpPWdFv7Y
X-Gm-Gg: AZFdTZeG9LAtS4WyMdZn7MBUMmbXWYbnDr10cGoKZXpglprdh3PyGU8gKX6n4M0YOw8
	w0ivuW8TVmRfgXlH9zZx1en2icRqqdu+n+yhzneEDo4MlrPsDyalluXsOA0f9mJZvsSp670sgJk
	D0BK8JvhSwwoGHVWR7CB+7YkDhLviGqzUV88VJf79PkGQxBXAxu27K/thnjvINy0FUXyegl4DPE
	OsnEk0e88v2JdqMDUREtXJb4KaxC1MpgsK8o9iZxDsIzeaYAFZgx4tttLVNnWSeJWpCTfPU1weU
	+d9V5mNdBD8pLN9pCaKhQriUTOa8iYb0W6brD+vc8ywtICH8Ybe35s+J7TiYXcGkubUysIGWqI6
	BpTsTybF5113TNO3NCujnuSh8AeeFG5DWljH9JGZSJrzJynheVqmDa3v+z5yWNh7sAOLJZqgam7
	V0OqLd3GKkWLLy4oy55sJqPYnifxBhO9Jfnbnn//X83za5OxCGIBZTiafpC/E0PRX85nluA1/yL
	kFF94unTYp5jFFvlzR+FP55POFpSXy6Xy4p5q/oBmVYj7ZkTo9CSHZIxMt5c/owvLEvzmfHmR5V
	A6RyynZad93G1lGPBEzdzSjrY84QRAVJVn9HIvWWQgYrm09uHiXqXbGZqcVx+jLox6Mb/lgkpbZ
	LPX4sbMyk3ej0iV1SyFLchABEAecgqDFbqdvF9I4=
X-Received: by 2002:a17:90a:ec88:b0:3b4:127a:2bb9 with SMTP id 98e67ed59e1d1-3b41c8d9275mr38906088a91.13.1796175624511;
        Tue, 01 Dec 2026 17:40:24 -0800 (PST)
Received: from localhost.localdomain (60-250-196-139.hinet-ip.hinet.net. [60.250.196.139])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b4b0f482bdsm44652325a91.14.2026.12.01.17.40.21
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 17:40:24 -0800 (PST)
From: Joey Lu <a0987203069@gmail.com>
To: Vinod Koul <vkoul@kernel.org>,
	Neil Armstrong <neil.armstrong@linaro.org>,
	Manivannan Sadhasivam <mani@kernel.org>
Cc: Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Arnd Bergmann <arnd@arndb.de>,
	Catalin Marinas <catalin.marinas@arm.com>,
	Jacky Huang <ychuang3@nuvoton.com>,
	Shan-Chun Hung <schung@nuvoton.com>,
	Hui-Ping Chen <hpchen0nvt@gmail.com>,
	Joey Lu <yclu4@nuvoton.com>,
	linux-phy@lists.infradead.org,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Joey Lu <a0987203069@gmail.com>
Subject: [PATCH v10 2/4] arm64: dts: nuvoton: ma35d1: add USB controllers and dual-port PHY node
Date: Wed,  2 Dec 2026 09:39:59 +0800
Message-ID: <20261202014001.424366-3-a0987203069@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261202014001.424366-1-a0987203069@gmail.com>
References: <20261202014001.424366-1-a0987203069@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261201_174026_782012_17D83BF7 
X-CRM114-Status: GOOD (  11.71  )
X-Spam-Score: -1.8 (-)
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
X-Spam-Status: No, score=-15.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,FROM_LOCAL_HEX,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Add the USB subsystem nodes for the MA35D1 SoC and boards:

  - usb_phy: standalone PHY node with #phy-cells = <1>, covering both
    the OTG port (PHY0, index 0) and the host-only port (PHY1, index 1).
    Uses nuvoton,sys phandle and HUSBH0_GATE clock per the binding.

  - usb (DWC2 gadget, USB0): phys = <&usb_phy 0>, dr_mode = peripheral.
  - ehci0/ohci0 (USB0 host): phys = <&usb_phy 0>, companion pairing.
  - ehci1/ohci1 (USB1 host): phys = <&usb_phy 1>.

Board files (ma35d1-som-256m.dts, ma35d1-iot-512m.dts) add pinctrl for
VBUSVLD, PWREN and OVC signals and enable all USB nodes.

Signed-off-by: Joey Lu <a0987203069@gmail.com>
Reviewed-by: Jacky Huang <ychuang3@nuvoton.com>
---
 .../boot/dts/nuvoton/ma35d1-iot-512m.dts      | 36 ++++++++++
 .../boot/dts/nuvoton/ma35d1-som-256m.dts      | 36 ++++++++++
 arch/arm64/boot/dts/nuvoton/ma35d1.dtsi       | 65 +++++++++++++++++++
 3 files changed, 137 insertions(+)

diff --git a/arch/arm64/boot/dts/nuvoton/ma35d1-iot-512m.dts b/arch/arm64/boot/dts/nuvoton/ma35d1-iot-512m.dts
index 78534d613486a..b2f25de2ae445 100644
--- a/arch/arm64/boot/dts/nuvoton/ma35d1-iot-512m.dts
+++ b/arch/arm64/boot/dts/nuvoton/ma35d1-iot-512m.dts
@@ -97,6 +97,16 @@ pinctrl_uart14: uart14-pins {
 			power-source = <1>;
 		};
 	};
+
+	hsusb-grp {
+		pinctrl_hsusb: hsusb-pins {
+			nuvoton,pins = <5 15 1>, /* VBUSVLD */
+				       <11 12 9>, /* PWREN */
+				       <11 13 9>; /* OVC */
+			bias-disable;
+			power-source = <1>;
+		};
+	};
 };
 
 &uart0 {
@@ -151,3 +161,29 @@ eth_phy1: ethernet-phy@1 {
 		reg = <1>;
 	};
 };
+
+&usb_phy {
+	pinctrl-names = "default";
+	pinctrl-0 = <&pinctrl_hsusb>;
+	status = "okay";
+};
+
+&usb {
+	status = "okay";
+};
+
+&ehci0 {
+	status = "okay";
+};
+
+&ehci1 {
+	status = "okay";
+};
+
+&ohci0 {
+	status = "okay";
+};
+
+&ohci1 {
+	status = "okay";
+};
diff --git a/arch/arm64/boot/dts/nuvoton/ma35d1-som-256m.dts b/arch/arm64/boot/dts/nuvoton/ma35d1-som-256m.dts
index a029b660e8dc3..58349470bc641 100644
--- a/arch/arm64/boot/dts/nuvoton/ma35d1-som-256m.dts
+++ b/arch/arm64/boot/dts/nuvoton/ma35d1-som-256m.dts
@@ -100,6 +100,16 @@ pinctrl_uart16: uart16-pins {
 			power-source = <1>;
 		};
 	};
+
+	hsusb-grp {
+		pinctrl_hsusb: hsusb-pins {
+			nuvoton,pins = <5 15 1>, /* VBUSVLD */
+				       <11 12 9>, /* PWREN */
+				       <11 13 9>; /* OVC */
+			bias-disable;
+			power-source = <1>;
+		};
+	};
 };
 
 &uart0 {
@@ -153,3 +163,29 @@ eth_phy1: ethernet-phy@1 {
 		reg = <1>;
 	};
 };
+
+&usb_phy {
+	pinctrl-names = "default";
+	pinctrl-0 = <&pinctrl_hsusb>;
+	status = "okay";
+};
+
+&usb {
+	status = "okay";
+};
+
+&ehci0 {
+	status = "okay";
+};
+
+&ehci1 {
+	status = "okay";
+};
+
+&ohci0 {
+	status = "okay";
+};
+
+&ohci1 {
+	status = "okay";
+};
diff --git a/arch/arm64/boot/dts/nuvoton/ma35d1.dtsi b/arch/arm64/boot/dts/nuvoton/ma35d1.dtsi
index 7228ad4735b5c..ede0d42d2d78e 100644
--- a/arch/arm64/boot/dts/nuvoton/ma35d1.dtsi
+++ b/arch/arm64/boot/dts/nuvoton/ma35d1.dtsi
@@ -76,6 +76,14 @@ IRQ_TYPE_LEVEL_LOW)>, /* Virtual */
 		interrupt-parent = <&gic>;
 	};
 
+	usb_phy: usb-phy {
+		compatible = "nuvoton,ma35d1-usb2-phy";
+		clocks = <&clk HUSBH0_GATE>;
+		nuvoton,sys = <&sys>;
+		#phy-cells = <1>;
+		status = "disabled";
+	};
+
 	soc {
 		compatible = "simple-bus";
 		#address-cells = <2>;
@@ -431,5 +439,62 @@ mdio1: mdio {
 				#size-cells = <0>;
 			};
 		};
+
+		usb: usb@40200000 {
+			compatible = "snps,dwc2";
+			reg = <0x0 0x40200000 0x0 0x40000>;
+			interrupts = <GIC_SPI 32 IRQ_TYPE_LEVEL_HIGH>;
+			clocks = <&clk USBD_GATE>;
+			clock-names = "otg";
+			phys = <&usb_phy 0>;
+			phy-names = "usb2-phy";
+			dr_mode = "peripheral";
+			g-np-tx-fifo-size = <16>;
+			g-rx-fifo-size = <0x100>;
+			g-tx-fifo-size = <256 256 64 64 64 32 32 32>;
+			status = "disabled";
+		};
+
+		ehci0: usb@40140000 {
+			compatible = "generic-ehci";
+			reg = <0x0 0x40140000 0x0 0x1000>;
+			interrupts = <GIC_SPI 33 IRQ_TYPE_LEVEL_HIGH>;
+			clocks = <&clk HUSBH0_GATE>;
+			phys = <&usb_phy 0>;
+			phy-names = "usb";
+			companion = <&ohci0>;
+			status = "disabled";
+		};
+
+		ehci1: usb@401c0000 {
+			compatible = "generic-ehci";
+			reg = <0x0 0x401c0000 0x0 0x1000>;
+			interrupts = <GIC_SPI 34 IRQ_TYPE_LEVEL_HIGH>;
+			clocks = <&clk HUSBH1_GATE>;
+			phys = <&usb_phy 1>;
+			phy-names = "usb";
+			companion = <&ohci1>;
+			status = "disabled";
+		};
+
+		ohci0: usb@40150000 {
+			compatible = "generic-ohci";
+			reg = <0x0 0x40150000 0x0 0x1000>;
+			interrupts = <GIC_SPI 35 IRQ_TYPE_LEVEL_HIGH>;
+			clocks = <&clk HUSBH0_GATE>;
+			phys = <&usb_phy 0>;
+			phy-names = "usb";
+			status = "disabled";
+		};
+
+		ohci1: usb@401d0000 {
+			compatible = "generic-ohci";
+			reg = <0x0 0x401d0000 0x0 0x1000>;
+			interrupts = <GIC_SPI 36 IRQ_TYPE_LEVEL_HIGH>;
+			clocks = <&clk HUSBH1_GATE>;
+			phys = <&usb_phy 1>;
+			phy-names = "usb";
+			status = "disabled";
+		};
 	};
 };
-- 
2.43.0


