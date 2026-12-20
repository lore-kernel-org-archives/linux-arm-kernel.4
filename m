Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D783B606A68A
	for <linux-arm-kernel@archiver.kernel.org>; Sun, 20 Dec 2026 22:33:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=dWxH/TcM;
	dkim=pass (2048-bit key) header.d=d-silva.org header.i=@d-silva.org header.a=rsa-sha256 header.s=2025a header.b=HiChozF/
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=subaop9WiltVox0vFKERce5arFJ2ugGTD+XAQZ0NjYE=; b=dWxH/TcMf5MJhE
	Q5agAWy3eOXXwVkyYmTzr4AjE5f1NRP/7tvvXIeED11Bn/hRMi2xgJseZ7XkAtRdx0XWvXiWl4MB6
	/+V2cUmxnuPKx1e/FOuA3YQS2bMB2jpNVYAx0tZ9nUNKhOOlLHAoepjP7Y+SI0xysJRED42cJDLTO
	LUfermlUFzufD4eLrMX5EFTzG6aAZNZv19zf2+QPHtOS55gtyTfyBhEKOyyVoeOjdBNIfsjSyuzoG
	YSXZID+EbDdTEKWCjTriNtWFelrOMeJPH5GfT8ehRjRALLGyR1+BjEfKLaiy+PwGhPBs8XQn7Yxhh
	DfRqjrq5GVGY662Z6S+w==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfPTK-00000006qTK-2Zxv;
	Sun, 20 Dec 2026 22:33:42 +0000
Received: from watt.d-silva.org ([119.15.109.137] helo=www.nmnhosting.com)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfPTA-00000006qON-2r4T
	for linux-arm-kernel@lists.infradead.org;
	Sun, 20 Dec 2026 22:33:35 +0000
Received: from Hawking.lan (hawking.lan [10.0.1.4])
	by www.nmnhosting.com (Postfix) with ESMTP id 5891D4467B;
	Mon, 21 Dec 2026 09:33:23 +1100 (AEDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=d-silva.org; s=2025a;
	t=1797806003;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=subaop9WiltVox0vFKERce5arFJ2ugGTD+XAQZ0NjYE=;
	b=HiChozF/OIgg4w2tovC0HN7qVm3XmsmNrewxHkGjOvU0h0qALDVIdgmlXWPVUkLqCMvvWo
	lBnbZ/ZR3Hu3+UWbJ1HhDOMM4kesXy2pG12RhizgP1Qku67gfkuJPOpzi1ZuIHpSgXbM8u
	c1AWvRun48pA8BAhTjSCntFQDO0I32Y1E8D+6I2fNuCULYdYYefnvPLaqIJ9SyddDtEK3C
	J/oZ++lqT1J3ULr1pRmjYPlq6A9kHZtKG+hDtFrUEkGiBy7uMcSoKM2jK8r2kEc3ezpFve
	Y0ghvpX8WxQEgkIsLW46CCsnAgx0+kcYHnDmd38qL8zVHJJvF3fJ08wNioUcKw==
X-GPT-Reason: Legitimate technical/personal email: this is a Linux
	kernel mailing list patch ("[PATCH v4 4/8] arm64: dts: allwinner: sun60i-a733: Add USB 2.0 host nodes")
	authored and signed off by Alastair D'Silva <alastair@d-silva.org>,
	who is a listed personal mailbox on this server, so sender and
	mailbox domain match exactly. There are no URLs at all ("no urls found"),
	so no link-domain mismatch or shortener is possible. No credential,
	payment, or MFA request, no urgency/fear or countdown language, and
	no marketing or "miracle cure" boilerplate — the body is pure
	device-tree technical description (usbphy, ehci0/1, ohci0/1 nodes,
	MSI-Lite2 power domain for MBUS DMA). Authentication results are
	not shown in the provided headers, but nothing in the content suggests
	phishing or unsolicited marketing.
From: Alastair D'Silva <alastair@d-silva.org>
To: Chen-Yu Tsai <wens@kernel.org>,
	Jernej Skrabec <jernej.skrabec@gmail.com>,
	Samuel Holland <samuel@sholland.org>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Alan Stern <stern@rowland.harvard.edu>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>
Cc: Vinicius Eduardo Pedrosa <vinicius.eduardo.pedrosa@gmail.com>,
	=?UTF-8?q?Paulo=20Jos=C3=A9=20Rolim=20Braga=20Filho?= <paulojjj@gmail.com>,
	Arnd Bergmann <arnd@arndb.de>,
	linux-sunxi@lists.linux.dev,
	linux-usb@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Alastair D'Silva <alastair@d-silva.org>
Subject: [PATCH v4 4/8] arm64: dts: allwinner: sun60i-a733: Add USB 2.0 host nodes
Date: Mon, 21 Dec 2026 09:32:50 +1100
Message-ID: <20261220223254.3478569-5-alastair@d-silva.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261220223254.3478569-1-alastair@d-silva.org>
References: <20261220223254.3478569-1-alastair@d-silva.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261220_143334_158657_F9C245F3 
X-CRM114-Status: UNSURE (   9.67  )
X-CRM114-Notice: Please train this message.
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
X-Spam-Status: No, score=-20.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Add the usbphy, ehci0, ohci0, ehci1, and ohci1 nodes for the Allwinner
A733 SoC, referencing the MSI-Lite2 power domain for MBUS DMA.

Signed-off-by: Alastair D'Silva <alastair@d-silva.org>
---
 .../arm64/boot/dts/allwinner/sun60i-a733.dtsi | 78 +++++++++++++++++++
 1 file changed, 78 insertions(+)

diff --git a/arch/arm64/boot/dts/allwinner/sun60i-a733.dtsi b/arch/arm64/boot/dts/allwinner/sun60i-a733.dtsi
index 075ceb98aab0..4e060226ae67 100644
--- a/arch/arm64/boot/dts/allwinner/sun60i-a733.dtsi
+++ b/arch/arm64/boot/dts/allwinner/sun60i-a733.dtsi
@@ -558,6 +558,84 @@ msi_lite1: power-controller@4026000 {
 			#power-domain-cells = <0>;
 		};
 
+		usbphy: phy@4100400 {
+			compatible = "allwinner,sun60i-a733-usb-phy";
+			reg = <0x04100400 0x100>,
+			      <0x04101800 0x100>,
+			      <0x04200800 0x100>;
+			reg-names = "phy_ctrl",
+				    "pmu0",
+				    "pmu1";
+			clocks = <&ccu CLK_USB01_REF>,
+				 <&ccu CLK_USB01_REF>,
+				 <&ccu CLK_BUS_OTG>;
+			clock-names = "usb0_phy",
+				      "usb1_phy",
+				      "bus";
+			resets = <&ccu RST_USB_PHY0>,
+				 <&ccu RST_USB_PHY1>;
+			reset-names = "usb0_reset",
+				      "usb1_reset";
+			#phy-cells = <1>;
+			status = "disabled";
+		};
+
+		ehci0: usb@4101000 {
+			compatible = "allwinner,sun60i-a733-ehci";
+			reg = <0x04101000 0x100>;
+			clocks = <&ccu CLK_BUS_OHCI0>,
+				 <&ccu CLK_BUS_EHCI0>,
+				 <&ccu CLK_USB_OHCI0>;
+			resets = <&ccu RST_BUS_OHCI0>,
+				 <&ccu RST_BUS_EHCI0>;
+			interrupts = <GIC_SPI 157 IRQ_TYPE_LEVEL_HIGH 0>;
+			phys = <&usbphy 0>;
+			phy-names = "usb";
+			power-domains = <&msi_lite2>;
+			status = "disabled";
+		};
+
+		ohci0: usb@4101400 {
+			compatible = "allwinner,sun60i-a733-ohci";
+			reg = <0x04101400 0x100>;
+			clocks = <&ccu CLK_BUS_OHCI0>,
+				 <&ccu CLK_USB_OHCI0>;
+			resets = <&ccu RST_BUS_OHCI0>;
+			interrupts = <GIC_SPI 158 IRQ_TYPE_LEVEL_HIGH 0>;
+			phys = <&usbphy 0>;
+			phy-names = "usb";
+			power-domains = <&msi_lite2>;
+			status = "disabled";
+		};
+
+		ehci1: usb@4200000 {
+			compatible = "allwinner,sun60i-a733-ehci";
+			reg = <0x04200000 0x100>;
+			clocks = <&ccu CLK_BUS_OHCI1>,
+				 <&ccu CLK_BUS_EHCI1>,
+				 <&ccu CLK_USB_OHCI1>;
+			resets = <&ccu RST_BUS_OHCI1>,
+				 <&ccu RST_BUS_EHCI1>;
+			interrupts = <GIC_SPI 159 IRQ_TYPE_LEVEL_HIGH 0>;
+			phys = <&usbphy 1>;
+			phy-names = "usb";
+			power-domains = <&msi_lite2>;
+			status = "disabled";
+		};
+
+		ohci1: usb@4200400 {
+			compatible = "allwinner,sun60i-a733-ohci";
+			reg = <0x04200400 0x100>;
+			clocks = <&ccu CLK_BUS_OHCI1>,
+				 <&ccu CLK_USB_OHCI1>;
+			resets = <&ccu RST_BUS_OHCI1>;
+			interrupts = <GIC_SPI 160 IRQ_TYPE_LEVEL_HIGH 0>;
+			phys = <&usbphy 1>;
+			phy-names = "usb";
+			power-domains = <&msi_lite2>;
+			status = "disabled";
+		};
+
 		msi_lite2: power-controller@4400000 {
 			compatible = "allwinner,sun60i-a733-msi-lite";
 			reg = <0x04400000 0x1000>;
-- 
2.53.0


