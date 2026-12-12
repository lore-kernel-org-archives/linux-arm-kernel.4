Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0F1A5606A334
	for <linux-arm-kernel@archiver.kernel.org>; Sat, 12 Dec 2026 10:32:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Jr026S2C
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=DiyG28jlxnTg6elS3Rh/2ByYomoVHIkvL6rvGkjUaqY=; b=Jr026S2CG1z55n
	V+2I8ZVLSwl1Z5aI08CF2OXMCHLCEREeT0EYFv+MziGqLLQENnyxDRw4IrrfNoj0T7y0c8H0I6mr/
	K9Ht5PPYci221iyw0o26D6OGknpndMdk3JMv4ihmaC+SnWswVrSYg1j21oXbDQEzBwCnBtf0kHx1d
	xqTL6CmsrUMX2i5IpbQ9Oas6nsYtMxBFKOBuRCMm0R0RtPcbc6P2WrAkVxICzYQdWLXgQL/rxjDsF
	oOAaqfP4A5X8OLDY52wNhlAWyr0LYOxE28x/g6TPsnf33jjyW0L3xV8iqvHUyiFUTSSb0owdNCmdY
	U4qyCGPtjZdXEUv45YLg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcKOV-00000002r7y-2g9m;
	Sat, 12 Dec 2026 10:31:59 +0000
Received: from mail-wm1-f42.google.com ([209.85.128.42])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcKNh-00000002qBw-17ed
	for linux-arm-kernel@lists.infradead.org;
	Sat, 12 Dec 2026 10:31:11 +0000
Received: by mail-wm1-f42.google.com with SMTP id 5b1f17b1804b1-4bc1bb3e785so7877795e9.1
        for <linux-arm-kernel@lists.infradead.org>; Sat, 12 Dec 2026 02:31:08 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797071468; x=1797676268;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=DiyG28jlxnTg6elS3Rh/2ByYomoVHIkvL6rvGkjUaqY=;
        b=EHmLNrJ+9PEbwPdKve7UKT7Vmpu1EWrJWhzlCDzhuZ2ayUnGu/TtqlROpy47ohuMjZ
         3bgPL0wRP3tVU9+FydjF4I+QQ9VAxWvCAyVd2XPEninaokuUUtUZ679aUqeUi8tcEirn
         lmo9sdVZ2e79XE6L05H7WTSqhT9gIDUexFNLjnNvtfhggcU3Te/9MpB1xk59wXmB/qPT
         iw3Gl1b4b5edsYz9QDGsjPLTpeZlTVV+wkWxiaLNmazi3/wQeRCE8ekSGAO+5KA0SAHU
         yIlMYhoBkVAnvB5jJjQh39RB8YkeOHrtQAiTu/TIoZuGuSTboQmBxulhFEHA0ECgeIAz
         6A6A==
X-Forwarded-Encrypted: i=1; AL+hErGG9mqNOHnnEf7PaS895nX/Wq2mIQ5V5gxyWPJwKrwoJzlP5M1c764vklpr02yu6raHF2KSj7OWS9IUtM2z3gJy@lists.infradead.org
X-Gm-Message-State: APuU4Z81sqBJp+eRAGCYx7Zp57HofOWmtvG0UM29u0B1bVjKYNg078qm
	5nikwcP0WcNKQUuITzAZPF6FoESktGUi+y2TNlfloPTS1Z5n6CMOszIx
X-Gm-Gg: AZFdTZfh4bNPAUVDdrpGhXCqub3LD/ylODkU+S/MmNMrO7UXdSlw442h7xqs3xOnXNy
	+f1FSNSSOuLfDSfLh0QIUC44QMj5zdQScju6sAWp/aw/lH7l9VQ2+lDN3YvrLeXXfojQdUKA0aX
	yd0iUbGCYJZw6/joDQFzCzX+GQ5ndQg9IzviQ2SfZWoRs45kz6HQPfk3EvFbuMnBLjj+DEXXVp+
	uNPPD/hIkKhY8rMgm0WgXhFkj9eRlTyB3pPJUE1Ik5R/QavGhaUiGyg6H8AXvTabpIUwsyGWqKC
	1rpGJjGuVYsdUwUto4dE/gFxevgbni0NSb8wMyVGGeOfHXxcVO6qT23E4Ob43X7sCyOleG0X9Ys
	wAjvKA2hzcWE6EVTClNf3Eq8OtUp/1hbmmnKJ8xSW3gwNbP0ut6wrKXn1OyRNw/ZUEyTMzy3TYg
	eXBs6xQMzuJDTevcEn/ldoELnxrUDcQsKlTyqsIUSdLdqbdu9aGexkJOls/8Wuek+/tWSE3bvhK
	GQMzy0sJv0zzZdVQfrwkJx22Oo/j4BtcKFA3liEWFNNVZrB+c/5dkyp/Cf68f97yxQcpblGbZnO
	w7skFth5EtJmknRrJ5o0VznP7H0UdyuwXZqMqhAfzdzmfu0K5F1xFkIDvL5fPZJtrW13lFA669Y
	VdIu+XnZvrSrny965AfoTX2uF
X-Received: by 2002:a05:600c:4e48:b0:4bc:1d21:f1cc with SMTP id 5b1f17b1804b1-4bc34d6cb30mr20829225e9.19.1797071467556;
        Sat, 12 Dec 2026 02:31:07 -0800 (PST)
Received: from threads.localdomain ([84.68.176.78])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc30be4985sm26842455e9.4.2026.12.12.02.31.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 02:31:07 -0800 (PST)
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
Subject: [PATCH v2 9/9] arm64: dts: amlogic: t7: add the USB3 PHY
Date: Sat, 12 Dec 2026 10:30:55 +0000
Message-ID: <20261212103055.170862-10-tanure@linux.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261212103055.170862-1-tanure@linux.com>
References: <20261212103055.170862-1-tanure@linux.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261212_023109_451122_C1F99C07 
X-CRM114-Status: GOOD (  11.88  )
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

Signed-off-by: Lucas Tanure <tanure@linux.com>
---
 arch/arm64/boot/dts/amlogic/amlogic-t7.dtsi | 19 +++++++++++++++++--
 1 file changed, 17 insertions(+), 2 deletions(-)

diff --git a/arch/arm64/boot/dts/amlogic/amlogic-t7.dtsi b/arch/arm64/boot/dts/amlogic/amlogic-t7.dtsi
index 28c98ce13526..1d18db52fbd4 100644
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
 			interrupts = <GIC_SPI 130 IRQ_TYPE_EDGE_RISING>;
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


