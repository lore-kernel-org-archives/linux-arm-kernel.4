Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 64022606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Sun, 13 Dec 2026 11:26:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Ernja5rX
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=aHbE1qEEDOEl0UDcDlz095XZ5fVnAN95pJMqZ28fl+U=; b=Ernja5rXgF0hDx
	r4kkEcz4n6iR18He/NtIxeJel1Wk1J+tbqTkcB2JsoUag0I/Xl6CQhulI6wHbjQD509TIQxdEtSl0
	hkFwL8XMoGnZTVcbxvaH/7U3bYsR+EfzrZmju1JTb8BBN+ek5xZxc6x6RnVkOwvbKVyII7rBOd/2T
	5yeqoQflCWPFegqDbGtGB6ADWxyCjKA5iUbsEoSXT5vYWHjLPHVhZSoPn7sjL22ZDTdfbZaGexhdj
	s0wABFfR87LDmRklUbfb2uRorhJ9BvTe9wcvRKAxa9NByvHDkiT/ZOpxFpdx9Ad/86ryEd5IzFypP
	zFsHdJaGdyTdyq/z8B4Q==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xchiX-00000004hfs-1R0U;
	Sun, 13 Dec 2026 11:26:13 +0000
Received: from mail-wm1-f42.google.com ([209.85.128.42])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xchhi-00000004gf8-1ong
	for linux-arm-kernel@lists.infradead.org;
	Sun, 13 Dec 2026 11:25:24 +0000
Received: by mail-wm1-f42.google.com with SMTP id 5b1f17b1804b1-4a9a8d6cea8so20517085e9.1
        for <linux-arm-kernel@lists.infradead.org>; Sun, 13 Dec 2026 03:25:21 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797161120; x=1797765920;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=aHbE1qEEDOEl0UDcDlz095XZ5fVnAN95pJMqZ28fl+U=;
        b=2kHYFuWj45n70Hs3ehFD5Xo8cjB7HNBrSokR0bx6XrqYMEujihoM7qyzXuZZ84zFLr
         cVekotHX+BSMpbY+WQ6jtgSPzy2QMSS5P+WNVlRUULK+IhjRqGBPiIYQ/mURVhKMJLqL
         3MF6VRvf8KUvgBWEWjzoOhpRXKPRjjf4RAjTyka2OiBlbhD5OtRqR11pEFL6Ykq3py7r
         e26i1Ay3IJmO4hZiGX29WOwwbKuXz7NPedDk+ql1KZmOFiwKBrIuVtT8ZDbRlpoH7NtS
         U1XRipe0rh4x2V4jRXsBfzW92JNCKUBWUMPWghQ0vQO3DOcD++mUtSgtpi8xVCLxq8Nx
         P6KA==
X-Forwarded-Encrypted: i=1; AL+hErGI2hTv5KjMSSt+/BjclM9mB2forq5IN1eR1AsbHrAnNiDU5zEzG9kkiXs4WA2mXKOi5T54qsr0V1eWJdHOxBgQ@lists.infradead.org
X-Gm-Message-State: APuU4Z+OMNpMpHmTz/zEHAflmvqGJXIJQdxzvrlPm1zVsJ95lOo8tgms
	pOWHH4DZS+bydLAT7r24tn0IxD28Gtp8y8HcrI0FMdMG27zqCdls6WCW
X-Gm-Gg: AZFdTZcxaL59hoOLaMo7zD6MEMze5FbcZ6h/r/cEEKd2pBqVFpUS6itsw6L/lpBRupc
	RmwIJvB1QZy7gxVvyqw1wQDk5nWKNwCwWE1kdA4NhHpz8QIYKU/8gjyu4wkMGHXhf8mEwDiuMwX
	y65gQccBjc5zfEZlT4AKLMvvz9j/BDx1lIWf6TCNxrc9tT+kKp9ZWqr1p2MZ5VMF9uv82pVgu8p
	2OeVmVDc7TK3xL/ZVWbCUciKNMVqUI1lc82T91ZamNh9rXNl8iorQU6mrXIa8qnR1C1Bm1uYJqv
	RJ6suUJyqP45hqGxhCTJSvyibvp0lJmc/6tXNEYqkTjL3g1frgKlCH/RKdQ9QyB9A9gaRHbMd8X
	wZqDqhcDOgYgkqe3N13rC373YedZelyVhcdFMJgb1tianEixBFDZvHLJ6pkD/FIv9HoaRd5Tp77
	+osIB/SuPmsckS99Vzbhx3JYYkA/yxytrxkdmzuDvoX1j/CEMVA6Qun0L/Oj/Z753WCxcoQE9eX
	cdYW/vjn6SYUiXYHNgDQv8YZJpEMWkI/faCq0zAcU+Lw5gj2P07CYsd7vdtO47cW8Pj24KjDUbU
	W5CUhHwmY0G8kRC/eeBNSSg3KxfpBiDX5hsuU+FrHZQF6mZNMXswUsf+EVF8/MPTNubJ6dJ4hXS
	U2hnrr9QLmqY5swMC4ruf6bLC
X-Received: by 2002:a05:600c:294c:b0:4bc:283b:f4ab with SMTP id 5b1f17b1804b1-4bc3199afc5mr66405825e9.18.1797161120394;
        Sun, 13 Dec 2026 03:25:20 -0800 (PST)
Received: from threads.localdomain ([84.68.176.78])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e64c2093d2sm3651464f8f.14.2026.12.13.03.25.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 03:25:20 -0800 (PST)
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
Subject: [PATCH v3 10/10] arm64: dts: amlogic: t7: add the USB3 PHY
Date: Sun, 13 Dec 2026 11:25:09 +0000
Message-ID: <20261213112510.961141-11-tanure@linux.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261213112510.961141-1-tanure@linux.com>
References: <20261213112510.961141-1-tanure@linux.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261213_032522_509631_201F6D5A 
X-CRM114-Status: GOOD (  11.87  )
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

The first USB controller of the Amlogic T7 has a USB 3 port, but its
PHY is not described. USB 3 devices on that port connect only at high
speed, and the SuperSpeed root hub stays empty.

The PHY is the USB3 + PCIe combo PHY, used here in USB 3 mode. It runs
from the 100MHz PCIe reference clock.

Reviewed-by: Neil Armstrong <neil.armstrong@linaro.org>
Signed-off-by: Lucas Tanure <tanure@linux.com>
---
 arch/arm64/boot/dts/amlogic/amlogic-t7.dtsi | 19 +++++++++++++++++--
 1 file changed, 17 insertions(+), 2 deletions(-)

diff --git a/arch/arm64/boot/dts/amlogic/amlogic-t7.dtsi b/arch/arm64/boot/dts/amlogic/amlogic-t7.dtsi
index 5e82e736db5c..32e41c14b3ae 100644
--- a/arch/arm64/boot/dts/amlogic/amlogic-t7.dtsi
+++ b/arch/arm64/boot/dts/amlogic/amlogic-t7.dtsi
@@ -4,6 +4,7 @@
  */
 
 #include <dt-bindings/interrupt-controller/arm-gic.h>
+#include <dt-bindings/phy/phy.h>
 #include <dt-bindings/power/amlogic,t7-pwrc.h>
 #include "amlogic-t7-reset.h"
 #include <dt-bindings/clock/amlogic,t7-scmi.h>
@@ -267,8 +268,8 @@ usb0: usb@fde00000 {
 			interrupts = <GIC_SPI 130 IRQ_TYPE_LEVEL_HIGH>;
 			power-domains = <&pwrc PWRC_T7_USB_COMB_ID>;
 			resets = <&reset RESET_USB>, <&reset RESET_U3DRD>;
-			phys = <&usb2_phy0>;
-			phy-names = "usb2-phy";
+			phys = <&usb2_phy0>, <&usb3_pcie_phy PHY_TYPE_USB3>;
+			phy-names = "usb2-phy", "usb3-phy";
 			usb2-lpm-disable;
 			status = "disabled";
 		};
@@ -672,6 +673,20 @@ usb2_phy1: phy@3e000 {
 				#phy-cells = <0>;
 			};
 
+			usb3_pcie_phy: phy@62000 {
+				compatible = "amlogic,t7-usb3-pcie-phy";
+				reg = <0x0 0x62000 0x0 0x2000>,
+				      <0x0 0x3a080 0x0 0x20>;
+				clocks = <&pcie CLKID_PCIE_PLL>;
+				clock-names = "ref_clk";
+				resets = <&reset RESET_PCIE1_PHY>,
+					 <&reset RESET_PCIE1_APB>;
+				reset-names = "phy", "apb";
+				assigned-clocks = <&pcie CLKID_PCIE_PLL>;
+				assigned-clock-rates = <100000000>;
+				#phy-cells = <1>;
+			};
+
 			uart_a: serial@78000 {
 				compatible = "amlogic,t7-uart", "amlogic,meson-s4-uart";
 				reg = <0x0 0x78000 0x0 0x18>;
-- 
2.56.1


