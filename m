Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1D998606A697
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 10 Dec 2026 14:59:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=PcemrP8R;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=ZZ+6kmCg
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=cSP2vK2fsW9W6k0F3HJQVM4kL/jA+vK+TP42GrJKUnk=; b=PcemrP8RJFlycW
	BfBis53Hd4yM1yK4e0vHvppVqNO4QcD6JDsFhQVEtnBF0F4zihNj2kFO18e47aNDym/JhMv4RDa9T
	vdv3qGrnepDb/Cvc/EFzgKKqHk/VZWK87SALApZF5u42+whmkr+bHyUyYMPo/N4WHFy3UcmJUm99y
	7wWh34zi7fOAtMPWaocJYfz6KYjVzpzyII2LFngYV0RvyBQNAJvQZtnTlRkD6+nQ0JG1hnru18LIx
	4qXWUQALbNrI2F5wAippWQyGrgctxDd0+Nlkpnm52bDt4P/anR0b1ddzwfWL/pPptlZwtkX/yfZ/V
	2pAr13bdvGmoHBKYmLSw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbfbu-0000000Fdd4-3dU6;
	Thu, 10 Dec 2026 14:59:06 +0000
Received: from mail-wm1-f48.google.com ([209.85.128.48])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbfbf-0000000FdFa-1eVN
	for linux-arm-kernel@lists.infradead.org;
	Thu, 10 Dec 2026 14:59:00 +0000
Received: by mail-wm1-f48.google.com with SMTP id 5b1f17b1804b1-4bb69f5b161so15620955e9.0
        for <linux-arm-kernel@lists.infradead.org>; Thu, 10 Dec 2026 06:58:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1796914729; x=1797519529; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=cSP2vK2fsW9W6k0F3HJQVM4kL/jA+vK+TP42GrJKUnk=;
        b=ZZ+6kmCgTJptZ2wu7H177IOs95Ys7oHy6GwkX4jNzaZZVjRsOVDU+FlL/C2ES/aVUm
         vTDxrZ1ZyPQXetUNhw3vY+sTP/zLnXJcanNVzM5MQijNOPuKajLCsnO6qX3fbjZihZAF
         1jyKLSQxPXi+xYbKq+SX3UDm0hlr3py9Le0xPO5Gx6EqGia2IGArV4cIyrMdIyKTd/l7
         8j729Orix3J8a9XbiJh0iSj62115hH3fHv0kY9EmbUVvIMv4iDAo+ogVujN8CfPrOlcw
         HJJdA9mZcP5sAwvvvzzEIE5fOdMDMtoDY2RJI21i5nZe0fodY9vmmjZ0hWHDA0lhzrKT
         xLrA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796914729; x=1797519529;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=cSP2vK2fsW9W6k0F3HJQVM4kL/jA+vK+TP42GrJKUnk=;
        b=t88FgVIoESrvUIwRLNBX8qeQl2crVUAttVQRe2Dln8NDJjzYGuqzNdr6OpYcCTjpUc
         0rdavA6poP/GIy65fMLxskgYVec+y+Wnp+7WTfZaeu2Q6/ogFcrBln7ORzeI3k8wLqTp
         WCD66dCN8WNanqwrUiWO/AFc1jtkzGz7ZVJx1mrbsjerGJ3vmHzQb9phRyK6L9RCpJa3
         E5TUBq83LJn6oDds5B+G8BgrHAh2e9ahM5SK6fd6Ds+q3s9RhxIf+EZxz2ITHyL+Ez30
         mptszaBDQItT1d9gbDiPXLm0RdATy28Qb5pVkLZWB5NyhP1XtKT1yH2+VP3oIdZEMYTf
         luQA==
X-Gm-Message-State: APuU4Z+TnOLNoLhV6BZZ4U2KQSwaPTnDLfA5by64Ih7G/8TYyd+0qeec
	AKgk2+kG+IwWqCCz4oZdQpqkGxGsCH1nJQ41l0Hh1QxlddijL3l626EjVoXsTFpSoB56a9gs9Ih
	LTl8rXoo=
X-Gm-Gg: AZFdTZcEqxkFrONH8GHJMA4XrJ6LSB5ZuqFt9jPoYRS7vAW0fGjtJSQeT6N0ySdYg3q
	Tj2tIIU+8cfGxYM1Tk35XjXh9FD6FrdoQD+CDcc6phruxyT6B34xkGxVqgIGtghf8+eBV4UVSPK
	WSAnXx7wp6f1TJfelYB6m+rA786gG6h2EbFuY1XKq+HCr0B/stFPx25YLGbAq+XvdKvLDJ286Np
	XyvziEzahJse7TK4Om/FQobbdAR9gIkZW0u9fUPvsf448IQOzaJ9lacad+zjFRg2lzB+LMG4BCe
	jQ2il08ZjIxXYBGksf1lDSEHFbXKC/e1lFn6E+WdpXKK6y4FDD+cPfN7txzPInwt04Ed37/cXUe
	a+IsUCClRVMU8QAtJg5EJEF/LifbWYbX8UNJGHOPHMrh0vSPONma0XGnAWsslOifLvbtwN04veB
	aJqmN6O42Krgci62J30h7IzqznW7cqL2LhYFd401AUH6oYaWikzf2F/RdvJ6/LzLk79sX1nuvTB
	Kx0JszXJZL9TMjXWR/CkNbaOdPSab7BdsyBCTIHW//MnaoAI3rlMDYlC6GBCMF5WP9Kt3a6gW0F
	0e1bJyFtnIj2i6HRE3pt4S/IIY5UeuUuEf4l4JNJBA3U9MlxZN7kd00Bhva6Byf1FvsC1kPqghC
	XDC9tevP5pGEmIrC0z5RpxCcN5waY3K+pdJqA
X-Received: by 2002:a05:600c:4694:b0:4bb:ac6c:de67 with SMTP id 5b1f17b1804b1-4bc0ed24d49mr116870415e9.14.1796914728944;
        Thu, 10 Dec 2026 06:58:48 -0800 (PST)
Received: from macbook.tail959722.ts.net (host-95-246-144-141.retail.telecomitalia.it. [95.246.144.141])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e0298aa84fsm13578901f8f.45.2026.12.10.06.58.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 06:58:48 -0800 (PST)
From: Carlo Caione <ccaione@baylibre.com>
Date: Thu, 10 Dec 2026 15:58:38 +0100
Subject: [PATCH v2 2/3] arm64: dts: amlogic: s7: add the PLL clock
 controller
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261210-upstream-s7-clk-dt-v2-2-1b6840d5905d@baylibre.com>
References: <20261210-upstream-s7-clk-dt-v2-0-1b6840d5905d@baylibre.com>
In-Reply-To: <20261210-upstream-s7-clk-dt-v2-0-1b6840d5905d@baylibre.com>
To: Neil Armstrong <neil.armstrong@linaro.org>, 
 Kevin Hilman <khilman@baylibre.com>, Jerome Brunet <jbrunet@baylibre.com>, 
 Martin Blumenstingl <martin.blumenstingl@googlemail.com>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-kernel@lists.infradead.org, linux-amlogic@lists.infradead.org, 
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Carlo Caione <ccaione@baylibre.com>
X-Mailer: b4 0.16.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261210_065851_478369_8E9FF46B 
X-CRM114-Status: UNSURE (   8.40  )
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
X-Spam-Status: No, score=-19.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Add the PLL clock controller of the Amlogic S7 SoC family. The fixed,
GP0, HIFI0 and HIFI1 PLLs share one SCMI reference clock; the HDMI PLL
has its own.

Signed-off-by: Carlo Caione <ccaione@baylibre.com>
---
 arch/arm64/boot/dts/amlogic/amlogic-s7.dtsi | 17 +++++++++++++++++
 1 file changed, 17 insertions(+)

diff --git a/arch/arm64/boot/dts/amlogic/amlogic-s7.dtsi b/arch/arm64/boot/dts/amlogic/amlogic-s7.dtsi
index 69dec312e7d6..79bfa03ced9d 100644
--- a/arch/arm64/boot/dts/amlogic/amlogic-s7.dtsi
+++ b/arch/arm64/boot/dts/amlogic/amlogic-s7.dtsi
@@ -7,6 +7,7 @@
 #include <dt-bindings/interrupt-controller/arm-gic.h>
 #include <dt-bindings/gpio/gpio.h>
 #include <dt-bindings/pinctrl/amlogic,pinctrl.h>
+#include <dt-bindings/clock/amlogic,s7-pll-clkc.h>
 #include <dt-bindings/power/amlogic,s7-pwrc.h>
 #include "amlogic-s7-scmi-clk.h"
 
@@ -161,6 +162,22 @@ apb: bus@fe000000 {
 			#size-cells = <2>;
 			ranges = <0x0 0x0 0x0 0xfe000000 0x0 0x480000>;
 
+			clkc_pll: clock-controller@8000 {
+				compatible = "amlogic,s7-pll-clkc";
+				reg = <0x0 0x8000 0x0 0x1e8>;
+				#clock-cells = <1>;
+				clocks = <&scmi_clk CLKID_SCMI_TOP_PLL_OSC>,
+					 <&scmi_clk CLKID_SCMI_TOP_PLL_OSC>,
+					 <&scmi_clk CLKID_SCMI_TOP_PLL_OSC>,
+					 <&scmi_clk CLKID_SCMI_TOP_PLL_OSC>,
+					 <&scmi_clk CLKID_SCMI_HDMI_PLL_OSC>;
+				clock-names = "fix",
+					      "gp0",
+					      "hifi0",
+					      "hifi1",
+					      "hdmi";
+			};
+
 			uart_b: serial@7a000 {
 				compatible = "amlogic,s7-uart",
 					     "amlogic,meson-s4-uart";

-- 
2.56.1


