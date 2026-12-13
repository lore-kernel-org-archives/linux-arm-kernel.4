Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 88162606A329
	for <linux-arm-kernel@archiver.kernel.org>; Sun, 13 Dec 2026 11:25:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=aYNy2Eag
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=aeiWt67KCHaUurb6f+ON85q/VdcBMSjUOfZKu4u0K6Y=; b=aYNy2Eag0wNnk2
	59dleqq19e4ciWe+UIha3wOIl9sulYF74H7inB1hs4aZDS4H/RpF+rQPq80p6B9uaXR7tDMNnB24f
	J46MiNplcx2T6CU+vs99FVtupMcRpD9zN8F+T0LxbyUL4Hg8DOF6W0ShU5SuRx4R2ES4h1g28mc8Z
	I0dk0thgjWLSYR4XD+qtZjDHTAH4/nmSy+TKaZS8PsDjAMsiEaJUMKqxM6yTorC98kf7iCZkTbk6z
	8JaBmYf2QYWBWj5qY8vAXcZ7rwxRK9qWXxjh9+pVelR3YvpyqlvJjic+crZN1fQMhw71m7kYvBow4
	2EXCG+pGbY3FLYj+PEng==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xchhs-00000004gw8-14Di;
	Sun, 13 Dec 2026 11:25:32 +0000
Received: from mail-wr1-f48.google.com ([209.85.221.48])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xchhd-00000004gV1-1Xd6
	for linux-arm-kernel@lists.infradead.org;
	Sun, 13 Dec 2026 11:25:19 +0000
Received: by mail-wr1-f48.google.com with SMTP id ffacd0b85a97d-4acb44dcd7bso1826832f8f.0
        for <linux-arm-kernel@lists.infradead.org>; Sun, 13 Dec 2026 03:25:16 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797161115; x=1797765915;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=aeiWt67KCHaUurb6f+ON85q/VdcBMSjUOfZKu4u0K6Y=;
        b=mHgkTUN2j4a64eNVw/gbGlTIZgu86gfYDAC7xhJAg7cgnfpwOGlL6Sjfwc/Ezy1UCh
         D8mcP7nnTdMmyWtM6CS1oYauW8OLTqWmWp/9b7AdpOgCTqwoDlo1CL6jl+T2q/ceQnJ9
         1aoF8PP8YspwK0Bo+NjTRS9Ev4BJunpKHGPMxgifizQhzEqaUlCiu1PUIwSxVOsURreP
         s8TgiK0cvKL1fmMsIGdVMdisDIGxx/dsP84qo9OoSVZ21Ms1citO3c//O8vkQ3zSuJo3
         9XoWLRPBJvrsWcLaWti09faYj3zTJrgGJctAyEK8LtwPOQbDhrDQ1bFEkwGYGWEJeMVf
         dFeg==
X-Forwarded-Encrypted: i=1; AL+hErFGXnYNLrHnpAJ+K4DWEKrWoQB+daS9YPGGXDA791HZqNskgo686nQSmtRloyOgDbMpKN+J+H1/NUBIrYsG6jhJ@lists.infradead.org
X-Gm-Message-State: AB4q+uEYSfVEOX0UFRcQbJsfzD0R+TGBf+lYfx6TqF9G8/jO0wEamCRA
	4IA7hNTREBi1/eZbtvogmy4S9vZkEIiz+Vv2l0UwLJBhg8a4JSzTU1uZ
X-Gm-Gg: AZFdTZc8L3d+UuIrFYLbSFwruuvv3UZaQpq1zMHGZGslzFriEg/nXuQ0RN3eJ8joU5U
	QBYBwaM/gtplsI4RnRg/5Mghp4sPhA6Skm+dbmBavZKKFBhUrnJ/uoq/UPD91n1/hMCGMcCYvKt
	1sORaa9OstnBLsJdK0ATCL5aIIe8cX6dqc6mSYQo1i50gliuIJSKw/qId25hBptxwVKR1vlyVdE
	pTgDqPehnwcE1nH9UL0vunOYxvr3dEWiBOyfzFRgYRyOHSbU10FrTe/e9o5iQirT0gJr1UbBKxA
	roQZh2IXrJGxyEVc0Jl8xiZCWBfJpePlcijcgQHycqzhKPf552/86ZJCOkUlVqCvaz6NUcdUJSZ
	eibysPbmMVN0FfxKktalRYZgxh9MNmw3GJv44ML34KA062/LCHaeP5/PrZIDBNhDWL58Gz8qXaT
	1j/9c5O/AF+wmNdt9atYhCaPhLRHGnYnRkFha5az8wvKhif9wIFaVVpO0vcEpuoMpCCN0g92psV
	Y0LIR5BRZr9CYP4ERFY+Vw6Q37H7Y01AFHs0wIZ2ykasWJWqU3abohOMFTNqOrULM0HlyX/TJ4o
	dBV0GVwOXyFPSCMorcbMSxij/xFafW+9K90tB2ZhUmk8fxz2ZBz7uB0n4NwH4cytwmiaLmXDt/R
	4KH2NQNUlVnmMib16wbmXrsnu
X-Received: by 2002:a05:6000:288c:b0:48e:2bdc:5e5e with SMTP id ffacd0b85a97d-4e5587fe349mr5543175f8f.29.1797161115413;
        Sun, 13 Dec 2026 03:25:15 -0800 (PST)
Received: from threads.localdomain ([84.68.176.78])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e64c2093d2sm3651464f8f.14.2026.12.13.03.25.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 03:25:15 -0800 (PST)
From: Lucas Tanure <tanure@linux.com>
To: Neil Armstrong <neil.armstrong@linaro.org>,
	Kevin Hilman <khilman@baylibre.com>,
	Vinod Koul <vkoul@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Mathias Nyman <mathias.nyman@intel.com>,
	Stephen Boyd <sboyd@kernel.org>
Cc: Jerome Brunet <jbrunet@baylibre.com>,
	Martin Blumenstingl <martin.blumenstingl@googlemail.com>,
	Manivannan Sadhasivam <mani@kernel.org>,
	Brian Masney <bmasney+clk@redhat.com>,
	linux-arm-kernel@lists.infradead.org,
	linux-amlogic@lists.infradead.org,
	linux-phy@lists.infradead.org,
	devicetree@vger.kernel.org,
	linux-usb@vger.kernel.org,
	linux-clk@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v3 05/10] arm64: dts: amlogic: t7: add the USB controllers
Date: Sun, 13 Dec 2026 11:25:04 +0000
Message-ID: <20261213112510.961141-6-tanure@linux.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261213112510.961141-1-tanure@linux.com>
References: <20261213112510.961141-1-tanure@linux.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261213_032517_476970_52B7C0BB 
X-CRM114-Status: GOOD (  11.69  )
X-Spam-Score: -1.0 (-)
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
X-Spam-Status: No, score=-17.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The two USB controllers of the Amlogic T7 and the USB 2 PHYs of their
ports are not described, so no T7 board can use USB.

The USB 3 PHY of usb0 is not described yet, so it runs at USB 2.0
speed; usb1 has no USB 3 port. USB 2 link power management stays off,
as in the vendor kernel. The nodes stay disabled because the board
decides which ports are wired and how they are powered.

Reviewed-by: Neil Armstrong <neil.armstrong@linaro.org>
Signed-off-by: Lucas Tanure <tanure@linux.com>
---
 arch/arm64/boot/dts/amlogic/amlogic-t7.dtsi | 48 +++++++++++++++++++++
 1 file changed, 48 insertions(+)

diff --git a/arch/arm64/boot/dts/amlogic/amlogic-t7.dtsi b/arch/arm64/boot/dts/amlogic/amlogic-t7.dtsi
index aacdd0db1ca2..5e82e736db5c 100644
--- a/arch/arm64/boot/dts/amlogic/amlogic-t7.dtsi
+++ b/arch/arm64/boot/dts/amlogic/amlogic-t7.dtsi
@@ -247,6 +247,32 @@ soc {
 		#size-cells = <2>;
 		ranges;
 
+		usb1: usb@fdd00000 {
+			compatible = "amlogic,t7-usb";
+			reg = <0x0 0xfdd00000 0x0 0x8000>;
+			clocks = <&clkc_periphs CLKID_SYS_USB>;
+			interrupts = <GIC_SPI 131 IRQ_TYPE_LEVEL_HIGH>;
+			power-domains = <&pwrc PWRC_T7_USB_COMB_ID>;
+			resets = <&reset RESET_USB>, <&reset RESET_U2DRD>;
+			phys = <&usb2_phy1>;
+			phy-names = "usb2-phy";
+			usb2-lpm-disable;
+			status = "disabled";
+		};
+
+		usb0: usb@fde00000 {
+			compatible = "amlogic,t7-usb";
+			reg = <0x0 0xfde00000 0x0 0x8000>;
+			clocks = <&clkc_periphs CLKID_SYS_USB>;
+			interrupts = <GIC_SPI 130 IRQ_TYPE_LEVEL_HIGH>;
+			power-domains = <&pwrc PWRC_T7_USB_COMB_ID>;
+			resets = <&reset RESET_USB>, <&reset RESET_U3DRD>;
+			phys = <&usb2_phy0>;
+			phy-names = "usb2-phy";
+			usb2-lpm-disable;
+			status = "disabled";
+		};
+
 		gic: interrupt-controller@fff01000 {
 			compatible = "arm,gic-400";
 			#interrupt-cells = <3>;
@@ -624,6 +650,28 @@ gpio_intc: interrupt-controller@4080 {
 					<10 11 12 13 14 15 16 17 18 19 20 21>;
 			};
 
+			usb2_phy0: phy@3c000 {
+				compatible = "amlogic,t7-usb2-phy";
+				reg = <0x0 0x3c000 0x0 0x2000>,
+				      <0x0 0x3a000 0x0 0x20>;
+				clocks = <&xtal>;
+				clock-names = "xtal";
+				resets = <&reset RESET_U2PHY20>;
+				reset-names = "phy";
+				#phy-cells = <0>;
+			};
+
+			usb2_phy1: phy@3e000 {
+				compatible = "amlogic,t7-usb2-phy";
+				reg = <0x0 0x3e000 0x0 0x2000>,
+				      <0x0 0x3a020 0x0 0x20>;
+				clocks = <&xtal>;
+				clock-names = "xtal";
+				resets = <&reset RESET_U2PHY21>;
+				reset-names = "phy";
+				#phy-cells = <0>;
+			};
+
 			uart_a: serial@78000 {
 				compatible = "amlogic,t7-uart", "amlogic,meson-s4-uart";
 				reg = <0x0 0x78000 0x0 0x18>;
-- 
2.56.1


