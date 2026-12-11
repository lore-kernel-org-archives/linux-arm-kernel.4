Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D45BC606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Fri, 11 Dec 2026 07:54:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=mHSrpBGF;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=jPID65ZO
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=cSP2vK2fsW9W6k0F3HJQVM4kL/jA+vK+TP42GrJKUnk=; b=mHSrpBGFRW9rFq
	xKHm8Zc7AYMn6hRvupluOgaqd7LHbvbmju8TEkYDHGPqh19kOKTRRJ96U2IWF5f03wh/NdvhMOTpD
	M0TWhkDyHFkNQ6UErJPuuXnanKlFzhBt9dJAu1ytg/fHTF3Hf5IEcN2Zuud4elvQ5FKatc/x8enBR
	Gdbib86uov3zvOuv0kg/BsH5pJxeR90auG0TobqPB5/G78XEQ7glNnlaZHO9yFZ+WyRvZqqhcU2Xb
	JUX7QU5TLNUpQnfl82fwYBjVpMZPysd5dJywVcrhjY98h0Or6lDNou1TVX1wJ9d+N5nMPzFhzempU
	3HEgIr6ct1gbnhL16+og==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbvSR-0000000HaiH-36N2;
	Fri, 11 Dec 2026 07:54:23 +0000
Received: from mail-wm1-x32e.google.com ([2a00:1450:4864:20::32e])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbvSL-0000000Haau-2osd
	for linux-arm-kernel@lists.infradead.org;
	Fri, 11 Dec 2026 07:54:19 +0000
Received: by mail-wm1-x32e.google.com with SMTP id 5b1f17b1804b1-4bb72b44a97so2718895e9.0
        for <linux-arm-kernel@lists.infradead.org>; Thu, 10 Dec 2026 23:54:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1796975656; x=1797580456; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=cSP2vK2fsW9W6k0F3HJQVM4kL/jA+vK+TP42GrJKUnk=;
        b=jPID65ZONqJhRyYdDkZLoFVu4IQDG6oLGbX2No4I/7P9iCs9mxqV/RkiZ9xfjlNCWY
         PdqBgIJTACGmPY1ILWuzOE/t4Z+xohGiuxJrsvo7gzw0Y+9N9DsKfBD1i1PkDqu1Af1E
         /iubXWDxsfW8qmUIqCLSE9NZzB0nDFh5JonXM9LGLVaKSDNStqcIGMBoFzFDN6F1XxuP
         ZjMymyiFShjYu7crfrU3XfLylDrZqvTQrMqVTiDws0Sx/fDsH9KZgKn8vhzRW3G7QmUj
         MVeAs4YC6s6ktcbKT3f8mKGRd/njuwfm7HD41sO1EdumxhoCTAESBhzA3TgUcx0SdS3b
         l5Yg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796975656; x=1797580456;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=cSP2vK2fsW9W6k0F3HJQVM4kL/jA+vK+TP42GrJKUnk=;
        b=j8JrQJGprqTWJx7zuLVyX06Vu3fDv3Zc0FNOFAzm7ecRIBwY2nh4MqFRoKS7cGMgQp
         nNtentcJbtkOh59//kLxv3oJKOdsWc4FAI0zCDIZlDEgQ737IBC7oBMDODqkeRniVl9b
         Ig2a9/LtKoq2n57XFEN6LxP0AHZRvXUZXqquQ1KgaiqqHXvusj7AcfIFaEBBay0BqY4H
         jc1sCkVsMc6k4bgXE/K5VigONRyV+hSn4JUjpgjzv4DVFnBWrAC77aDSlEztYiYLRqD3
         nl8nZoE8ZgOlThQqCEvK8GFT8DsrJRWOftc3pnhIDXDfkG484E6eVfup2iy7KV0cb5AU
         7B7A==
X-Gm-Message-State: APuU4Z/j1XeOibGLnlEfKMqnEgt9ZTUlmZGLWWWt3o9WF2U6bPfJ1Rje
	sX0VRAhMW6PjPdUtgUU6DIz3pWywBv0kjxqqy+oD3pz6WQxw6xyrPI6kkzFQTBb2c0o=
X-Gm-Gg: AZFdTZcu8r7XYLuxVIaz2GnA7jzU8wqNQOrdC6Tr/kDqYqf+fedS1W0nuVSUSo1QxaL
	HfrEegeQJMmHiCEmDDMAcbV4SBgBOwA1WC0sh21+Neb4bpSa8sE5cy3x6JHr5ikd3JjgG0SIdoB
	3Yb2yd3SxfY7iFiWb0/uQZy+4j+3mjnEvL4xF4GqfWYI0r2vSCI8o3GgRtU1walsgc4F9D7baBD
	7rSEFHrsY80IAjVzl4lYsWDGrjQyPPDW8G5RcYm7rjy5xt/VQ7T7jgIshMSGqpdV664hylswx4w
	L8TsEqmP5EUgcJFgxBFa7Em5HbwNnAY0etAuQE//TCY32XkkU/oqahrKeJBspV9prKKHMlU42Mp
	n0uvjgO3nAvZ6ujUF71POVuypSn6Qzx1oTifErRBB0YbBpILbkHtfyPIE5TWHpi0jixJPYwAgqE
	gagLNoQK//YieG4KYQn3hY3zPNKl4BBEq7iS4Ttx1cPKMMeQNmgWtaAHrpaBjP1V8aEZ06BHiPY
	kPfvMhteewQyVbxLSz24rbVjskU9y2fjkCZShwak9jhn6pcj/M8f3e+yscISBiVcGL+UtmMcx2G
	F9nBeqmfmuC8IDmb13M/uGWGZaX7mF97Bi4U7i55UuoXsZYjyo2YoNv6469DYkYfZbyGAUac7Kw
	bOYWIskaOASph+5wa4jRvb6bX7WhH5OlksPE3pX7ck1iT7MLFi5L0
X-Received: by 2002:a05:600c:548d:b0:4a2:1a:a120 with SMTP id 5b1f17b1804b1-4bc279fdd45mr31758765e9.6.1796975655709;
        Thu, 10 Dec 2026 23:54:15 -0800 (PST)
Received: from macbook.tail959722.ts.net (host-95-246-144-141.retail.telecomitalia.it. [95.246.144.141])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc27a0df60sm19566785e9.0.2026.12.10.23.54.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 23:54:15 -0800 (PST)
From: Carlo Caione <ccaione@baylibre.com>
Date: Fri, 11 Dec 2026 08:54:04 +0100
Subject: [PATCH v3 2/4] arm64: dts: amlogic: s7: add the PLL clock
 controller
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261211-upstream-s7-clk-dt-v3-2-3ec9796b557b@baylibre.com>
References: <20261211-upstream-s7-clk-dt-v3-0-3ec9796b557b@baylibre.com>
In-Reply-To: <20261211-upstream-s7-clk-dt-v3-0-3ec9796b557b@baylibre.com>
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
X-CRM114-CacheID: sfid-20261210_235417_927707_80F74357 
X-CRM114-Status: UNSURE (   8.21  )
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


