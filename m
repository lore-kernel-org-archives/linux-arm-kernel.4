Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 83C59606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Fri, 11 Dec 2026 07:54:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=BmCy78xq;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=LIAd1tHv
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=ZvW3cqcyjubruVc0q+AvwBiFgwWZdhKEG4RzwQZKjnI=; b=BmCy78xqRyadMc
	sVLTfTMIbfAVrKk0vb3Krwa2d363kHdGcfDqyVha/JH5HLyEZkRClJAsnQ5IMStclEllV2TNpDJch
	ft3uv9dvh3b3OI1bwDoUK0jJe8h0J9O3wQ96OTaOyUn+wkcZv4OOak7ak2j51q1fLXteIYo53XCKs
	hMyr8qDh2vRbsAJYFzyg+UdZsaUKGDSw5VMPRtch1Qowh5emCb4qq9I+XLbIaWUM6E4SSFOreembf
	cje6sJQ/Az63b4KjHGLGNbid/ZbuSweah+T7yZp/lEreYQRwptEZf5+0M3l6/iLYs/QZYK1qPGiss
	ZJKx5viINypQxsH1TjUw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbvSc-0000000Hatf-1MuB;
	Fri, 11 Dec 2026 07:54:34 +0000
Received: from mail-wm1-x331.google.com ([2a00:1450:4864:20::331])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbvSP-0000000Haed-2GO3
	for linux-arm-kernel@lists.infradead.org;
	Fri, 11 Dec 2026 07:54:22 +0000
Received: by mail-wm1-x331.google.com with SMTP id 5b1f17b1804b1-4bb5b8ef642so6182895e9.1
        for <linux-arm-kernel@lists.infradead.org>; Thu, 10 Dec 2026 23:54:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1796975659; x=1797580459; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ZvW3cqcyjubruVc0q+AvwBiFgwWZdhKEG4RzwQZKjnI=;
        b=LIAd1tHvqt+oNWP5ttEut+0mvvYW2sRKAE/Kgk/x1dLJY5/Jsrj+yoEfglx55RoHUR
         oz9jz5vRp5bKQ4n0cM8+HWqSEHGkNJWTYX0GmAkybNoALKYnqoQrEiuBfpo1E7lUXu9a
         CKrCq3NZlwMBEuG/D5vfGZnrlOaom0JKqFlIV2li0GD4EpiiBpMbAmwlPRMg57PYN1tN
         KKMY4LLlHOh9x6i5l58h4Yr9KiAQeE+KAHbAsKIC4r8mlfq4/b4yxi1NmuDY/rROtpWl
         mDA932laPjrsWzb0BPE709Vq8Uo5D+FmbO5/F6eBjksiSNymxkt9LtW6eFcUG14/sIjG
         LRag==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796975659; x=1797580459;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ZvW3cqcyjubruVc0q+AvwBiFgwWZdhKEG4RzwQZKjnI=;
        b=Xs787PHXc9cgMJ0/5kgZIf9Ids11mZoR/Gz10qZTNfI4XzIa6ZHVX1Sy5m0Bzq47Fw
         jU8IX0IEwZWvd3CutK7KoIeZEAMrkFd+f/394CCI7rcSA8yoNF2SDBaF9wn42g4dWwCp
         xZ1yovfl6m37M4oZl1I28rk2AixgMl6/0wKn0bl6hGtrqbSckisJUlmkVmjnu5HOYvM4
         LsjYKWmIxVpYvPunTlaD5vGTmCaHt4ln7jFr5Ezuu6X2Zxbmy8oWE9V81VS8qTDDtk2+
         Hmqd8uWiHIiErx06NxFhP0ejZz0RCYt0r8Q+69tdagA3Yn4BZoD5Yqy57hw7+2GfWdbR
         aD9A==
X-Gm-Message-State: APuU4Z+LEW7/IDK7pDkZBP0qDiNzRozMaV5omoxNWFLrli4hpbcMcCn2
	tTc1fRzis9V1sT0esloryaRy1V4Dt9UBWBz2i/Qz2dlQZUHotKfFIquDI4C+eBAEkDQ=
X-Gm-Gg: AZFdTZfBZoxJSbHyM/ZNaBPl2xDmXLoO9Bl/WY50Q6KYhZBuwMfMs1dvAZ4EsBHCkkD
	DF1JCpU89VcfM9r514RDXBbFu+GiuGQYpZBVTDuCA9lTZlelAFAdkU4AWv1BdqPmSPAx/B+U0WF
	8hpPO1aVGPjUQ0WMzJmlcqhwcVXP/HY6vZvw3j6ilM7QVNzeG2mIum+OooDMI/1nuBEFNdGUy+I
	cCjHCnPf+xfAyVGmBQIlm/ARYJ928z7TUDCwqGHj9H2DHya3oJLuA83VUaFRgy56XNxMyTpxDFX
	Cx0hkftLbZukf6ap9Zo3cX7pMPeckidURztcrRnMToQzS/nLUDXtNoofwYqcUDErZLK7ac5DySQ
	j8ViW/vO2wG4c6k0zxXKmRqFmsHDTK219Ln33HUZKpsSpFbdYH6VwClshiGnp5hprIwXdp/CzU4
	6SPx99KVWWg1XZpSXOqJj4jBtGiPSIN8SAPbkdSx1VSHfMhTDAkhdOwcNToKIJFvMxVR25bGttu
	Zh5Cj5KOCoQhCK/8MjqneaMHVIM1CF4MIz9b8QkCSDYb2Nk43P0i/cvo5KOJVJiOoOds1KM+3+I
	B5wCXnEJC1R9AQMYM1AEqCsFLtnuYam50PKvzpSBG/SaAJuuppoedhTqgyD/Id1SyMD6yI+rf0p
	O6FC92WDGooaWbhqBCYC4X6RPHYQ6w0E=
X-Received: by 2002:a05:600c:3b1f:b0:4a7:8fe8:130c with SMTP id 5b1f17b1804b1-4bc27a3f11emr30387295e9.28.1796975659620;
        Thu, 10 Dec 2026 23:54:19 -0800 (PST)
Received: from macbook.tail959722.ts.net (host-95-246-144-141.retail.telecomitalia.it. [95.246.144.141])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc27a0df60sm19566785e9.0.2026.12.10.23.54.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 23:54:18 -0800 (PST)
From: Carlo Caione <ccaione@baylibre.com>
Date: Fri, 11 Dec 2026 08:54:06 +0100
Subject: [PATCH v3 4/4] arm64: dts: amlogic: s7: use the real UART B pclk
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261211-upstream-s7-clk-dt-v3-4-3ec9796b557b@baylibre.com>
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
X-CRM114-CacheID: sfid-20261210_235421_633059_9636C432 
X-CRM114-Status: GOOD (  10.67  )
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

uart_b lists the crystal for all three of its clocks because the S7
clock controllers were not described when it was added.

Point its pclk to CLKID_SYS_UART_B, so the UART holds its bus clock
gate instead of leaving it without a user.

Signed-off-by: Carlo Caione <ccaione@baylibre.com>
---
 arch/arm64/boot/dts/amlogic/amlogic-s7.dtsi | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/arch/arm64/boot/dts/amlogic/amlogic-s7.dtsi b/arch/arm64/boot/dts/amlogic/amlogic-s7.dtsi
index d692b77acd32..80ab60c0eca1 100644
--- a/arch/arm64/boot/dts/amlogic/amlogic-s7.dtsi
+++ b/arch/arm64/boot/dts/amlogic/amlogic-s7.dtsi
@@ -7,6 +7,7 @@
 #include <dt-bindings/interrupt-controller/arm-gic.h>
 #include <dt-bindings/gpio/gpio.h>
 #include <dt-bindings/pinctrl/amlogic,pinctrl.h>
+#include <dt-bindings/clock/amlogic,s7-peripherals-clkc.h>
 #include <dt-bindings/clock/amlogic,s7-pll-clkc.h>
 #include <dt-bindings/power/amlogic,s7-pwrc.h>
 #include "amlogic-s7-scmi-clk.h"
@@ -217,7 +218,7 @@ uart_b: serial@7a000 {
 					     "amlogic,meson-s4-uart";
 				reg = <0x0 0x7a000 0x0 0x18>;
 				interrupts = <GIC_SPI 169 IRQ_TYPE_EDGE_RISING>;
-				clocks = <&xtal>, <&xtal>, <&xtal>;
+				clocks = <&xtal>, <&clkc_periphs CLKID_SYS_UART_B>, <&xtal>;
 				clock-names = "xtal", "pclk", "baud";
 				status = "disabled";
 			};

-- 
2.56.1


