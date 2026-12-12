Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1A81E606A32F
	for <linux-arm-kernel@archiver.kernel.org>; Sat, 12 Dec 2026 10:31:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=WYlXPzC+
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=/QzhzPYlLlNssTXUz0cBrA+X0gklny6r2NflbWHvlx4=; b=WYlXPzC+Ynqait
	xBVCfnOsoPJFaXtADEHbOICVugKfXertrl+CKAqPUz4maq2nMpC6gSmKBTjEAA9b14Ak9V3cUuMfD
	7Ew/OeK5uz3AQTK+CYvv/1+y8s47YyxckyPV5FJtCAqdCMHUp10+gaSd0Tx7Tf2x2j4h6KrSLKDo1
	0O6TahjoUhcNsRJsAKYsn1T0WdCkdrGdY2tvf5bRD5pieh2+HD3w3h8v+c+bmVXyH5lSj6eGTvqyK
	HVgwJUdats1OnjlmnB4y1lqD5furevaWaXljXCWn7P5JGHf98VcMmcOg2JCLqmGUYUuaUw7M882aO
	b96NRnBJRHoXYGE0BVWQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcKNy-00000002qXI-3ZGM;
	Sat, 12 Dec 2026 10:31:26 +0000
Received: from mail-wm1-f45.google.com ([209.85.128.45])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcKNd-00000002q8s-3B82
	for linux-arm-kernel@lists.infradead.org;
	Sat, 12 Dec 2026 10:31:09 +0000
Received: by mail-wm1-f45.google.com with SMTP id 5b1f17b1804b1-49d05d51553so12368935e9.2
        for <linux-arm-kernel@lists.infradead.org>; Sat, 12 Dec 2026 02:31:05 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797071464; x=1797676264;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=/QzhzPYlLlNssTXUz0cBrA+X0gklny6r2NflbWHvlx4=;
        b=2IMpd0bR3fuYrdC2+5SbDVAc+RSkCC8O2PWPztNpMO6L8UT9rCYHxplHQF5WOBmJE/
         JZ6RUrJmAHlGNOhyVZudTNePapeg6nwDIS0K7PfqFiNcmwwJ4dZke0WKheN+Ycqyu/gv
         jvsytRqwiN3StROf9WYbQ4zATECF3TPTHO0bVdobrs4uB8F9xIOiZ99yLSWh0Xk8IHpt
         1gL55HX08/Pn+BgXtPhvYOq3NFXVA5LXy7Efe14NS5fKkXUiKBWBwGdNfbFmJQ4hVPRj
         SzI8lWKtuX9vaOrCjFe3TetdtfoiVLSEtzMBBI0muaALkstT/FpbhymLAaSPf9o+d0wj
         NTxQ==
X-Forwarded-Encrypted: i=1; AL+hErHLMXJRSnXTrrrBwI83NBJg4xflqoR3ORRHpaV8/miwgi/Xit26S9jy06goB5BcIl23FHmZ6t1jXDJlrOkwO1LU@lists.infradead.org
X-Gm-Message-State: APuU4Z/tUVOxmu8o2IpSQ9dtcTfGej2VU2iOaT/uxRWZca0Hrg0o0T2y
	yommO3lIGQooV4Pd0wR3hNGj+XBZfutnLtOfvl6+PeqDH1KsKqYGC5vF
X-Gm-Gg: AZFdTZfA7GY1z2GP8NPwvQksxlUXeE2HpC3YpTfpK3adXklDccwV0niAZK/LSUiXTbx
	CHXwfkhFDydR1m8xK/AsvBB6IAa/TLmlDZ5c5Ey5ONNTVkKmgY2FUhuzBDPU2T6fCMn5kBZxQV4
	JoMV9UgCwK9VRe2T0RlfBjM5M1WOzCQkcVpNABjNk2vQRh/NiQ2qeUdZo+i6CuglaLTWnxxCQAx
	HZWASK8ej4vSVqdYw6DwKlGmrrQ9mcSfRWZiEq6W8gYm94MsXY0iqu5dFcpyhmEoVp05r+oapMB
	zLUZKJMRox4CN4hhJUtsb91gviLKmRFmACtbCxaNe9fM1SeR+1UJ+fYgotsNjiaLEi8KqdR8uBp
	PyO7iIkx0r8Zcs662XcTjfLgPRzaOzpKYssNucQYDe1OFrwDAlmr23eyGRM2FnhIwkwcOvt+b/2
	XEETZeuRtjgx7IiMkigV460soXqAoPuF15LJCfWK0LEoemptsfDMqwT61jrWJTU4C0H9jHmkBXO
	1neFPsfOO1/4hRZh1o+WQBIr5kxOMEdGUVJ+qxBF1ckZUhvF9loy+ItXoBgutmqHpRzzS0Z0mnp
	d4TM/qz4yl5dSebpVRHs+1Pymw1wjU48pZAb7rzD/NFtxVNqZ5TctcUTlqXOhRy3nOVkqlsMPsd
	2y+YP981cHYym81+iZs1/WzyR
X-Received: by 2002:a05:600c:4e56:b0:4bc:3188:e24f with SMTP id 5b1f17b1804b1-4bc3688fc0fmr12167515e9.7.1797071464025;
        Sat, 12 Dec 2026 02:31:04 -0800 (PST)
Received: from threads.localdomain ([84.68.176.78])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc30be4985sm26842455e9.4.2026.12.12.02.31.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 02:31:03 -0800 (PST)
From: Lucas Tanure <tanure@linux.com>
To: Neil Armstrong <neil.armstrong@linaro.org>,
	Kevin Hilman <khilman@baylibre.com>,
	Vinod Koul <vkoul@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Mathias Nyman <mathias.nyman@intel.com>
Cc: Jerome Brunet <jbrunet@baylibre.com>,
	Martin Blumenstingl <martin.blumenstingl@googlemail.com>,
	Manivannan Sadhasivam <mani@kernel.org>,
	linux-arm-kernel@lists.infradead.org,
	linux-amlogic@lists.infradead.org,
	linux-phy@lists.infradead.org,
	devicetree@vger.kernel.org,
	linux-usb@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v2 5/9] arm64: dts: amlogic: t7: add the USB controllers
Date: Sat, 12 Dec 2026 10:30:51 +0000
Message-ID: <20261212103055.170862-6-tanure@linux.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261212103055.170862-1-tanure@linux.com>
References: <20261212103055.170862-1-tanure@linux.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261212_023107_058490_1259B00B 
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

Signed-off-by: Lucas Tanure <tanure@linux.com>
---
 arch/arm64/boot/dts/amlogic/amlogic-t7.dtsi | 48 +++++++++++++++++++++
 1 file changed, 48 insertions(+)

diff --git a/arch/arm64/boot/dts/amlogic/amlogic-t7.dtsi b/arch/arm64/boot/dts/amlogic/amlogic-t7.dtsi
index aacdd0db1ca2..28c98ce13526 100644
--- a/arch/arm64/boot/dts/amlogic/amlogic-t7.dtsi
+++ b/arch/arm64/boot/dts/amlogic/amlogic-t7.dtsi
@@ -247,6 +247,32 @@ soc {
 		#size-cells = <2>;
 		ranges;
 
+		usb1: usb@fdd00000 {
+			compatible = "amlogic,t7-usb";
+			reg = <0x0 0xfdd00000 0x0 0x8000>;
+			clocks = <&clkc_periphs CLKID_SYS_USB>;
+			interrupts = <GIC_SPI 131 IRQ_TYPE_EDGE_RISING>;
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
+			interrupts = <GIC_SPI 130 IRQ_TYPE_EDGE_RISING>;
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


