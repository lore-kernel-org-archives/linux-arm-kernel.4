Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3A565606A32A
	for <linux-arm-kernel@archiver.kernel.org>; Tue,  1 Dec 2026 13:20:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=UsEmQYki;
	dkim=pass (2048-bit key, unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=fdoXoqLV
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=c7YnRgUDDwG1IJQjVtyKX8+7fj2a+KhjS1hrwtJwJUM=; b=UsEmQYki1vcaOS
	REsybtx2MzeRTQwNdNXhsxDZj7kVRjBYvE7BY+O6RFU5wyU21Byz1BiQtKvjlZBlRtpC2IIzTiCWU
	0ogdMJhnPHWGGfbuW9L9y29ZY2ZrWhHaG5Vsq5cPp1aiqZS9IwrUM+1G3ga6/qpHrRSQGA48Y3BrO
	TcxRIiZUZmtP3Rdkym1cK3M8pR0JgMD5Goie4SBuBplrHujeBLYrgRZpHhMjs3/Lx/e1szpnF4dB1
	dq+siOnwNgNhUnTxiKhm2f4whSd0nJYjm0+/BbBv4XKCDXeJuUVJljAATIYgx9OC5dRcLzOuuwBi2
	6f8Y02hxcm+xbldSOmZQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYNm0-00000008DsL-2TH2;
	Tue, 01 Dec 2026 13:19:56 +0000
Received: from mail-ej1-x635.google.com ([2a00:1450:4864:20::635])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYNlu-00000008DgH-0lYA
	for linux-arm-kernel@lists.infradead.org;
	Tue, 01 Dec 2026 13:19:52 +0000
Received: by mail-ej1-x635.google.com with SMTP id a640c23a62f3a-c5126505cb3so1582736666b.0
        for <linux-arm-kernel@lists.infradead.org>; Tue, 01 Dec 2026 05:19:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796131188; x=1796735988; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=c7YnRgUDDwG1IJQjVtyKX8+7fj2a+KhjS1hrwtJwJUM=;
        b=fdoXoqLVGudDiMXvalpYpL8VnOpwNlgx4hau30f+W24i2sx2id7U/adxRLhMjOO3S1
         NZPJ831SBxHbmk61sc46pYIeAHsS7QC2pa5f8QMcqb6Zb90Q7boEr0YJV2sPjL03e9tU
         volccJ92m78Dr7lL7whondU2jKxSTQbv4bG17fbltxUbRSMnTasCO0qbDZO2s3sHiSjw
         wDLEzNvQLyO/JPtJZdQICJfaE+Iym+mfc0apV7yweaPp1kgrWY1MJxpTEv2EPFRbcD+9
         BkDN0NhpUKZWGE2U+9SWm6Ph8x8p3nG4FJoJdhdGHVUF+DLcrfEZm31hTTamBZGnT1VV
         Dmig==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796131188; x=1796735988;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=c7YnRgUDDwG1IJQjVtyKX8+7fj2a+KhjS1hrwtJwJUM=;
        b=ECEJEqlkSo++toUS/gVkQ5hSM1nW7jZCm8cEOxMnfm8hMI9fqrwueOV9jOL6F5B/dj
         aLgbby5Zh/r7Yny++lbtzGF8jA3rOO88Xl1+cpAk85di/Fv6T+PBBZRNBemKm3P8Cqc0
         MNJ6FVE5E0DGuLXCRfHzHkblZFzMo7ZYy+bUUDg2/8WMmZ17jZAAHXSBlO4KcuGHjDBh
         9/nnPO9hI6MxtRqFpy3emDBxrjUAX8loO/G0bUeN6YmLvFQBvD5shHZXsTNbc1gnR+uh
         l/J1o3rCQs/uzPBqLOiUDoxfSz/71pTsyQ0bQs8XFT2KSbaifDVMVtSr7aHEafNCd+xA
         4ZnQ==
X-Forwarded-Encrypted: i=1; AL+hErH8ude/7fQGKrCRVSN1eCi/+Jmyhn/zEbJv+vuIZu1Dxv7PTk7iLMchTSrvwe96rPvv5cg9mnC2TbvWXN8BJIMz@lists.infradead.org
X-Gm-Message-State: APuU4Z9n7mbwrf0Un1Ls+3mkMI92MdWypNiSc/jkMX2gng67EDViyGWS
	QGRrC/0qR+9YkjJndCQB6yXZnKOqfKwIi6lbJMZ9pH9wadbH9gTKq4bEpA5jpsAB3E4=
X-Gm-Gg: AZFdTZerXkSjzhM0hZRBos4SJfgtFpYxnhMparVxMFPTLvkyDa10YIpcAmUJjxDE0Ky
	JVFNup52CFS2Lu7/B3fkJ9fltaxub5X+0HyWuxBOktm+X4XTZfqA1Zg7OOaM8OJ2uwshGm43KdH
	d5ZIpQDBsq9QR+FKBmh++ia/OeEb5QTWnOBavbZVGBMU2i32W2pCDTgIDySckgwf+6DDp+tj26I
	16TBK5AehZYrQA7MsImH2Wq9nYUYZ77ZQ31l1JzYT/BTDnjDt23TlgY0N9DXz7MDz0FRWyTOnOh
	T3ZnnqNdDGd8oyFTFEhGFZtPmbogIFCIsAvX+SwP9LMPVE3iUZOhmUQJF+vWhiILaQ4Ez0kJ4Qa
	QOOnXPOpoYHQpYDY62phPipJI5Jfanf1yFoVce1vL8Q7cGtWmJBJowWsC+RM4td4nMeS4CUtKyk
	vdUqrTdrFlImBcKZnpjkHlKOYaLDKwSX53PHx+It6mAI9e4jTCkWjp8FddTxyp03wCTS7gGc0OU
	tB2f3+4xC2FEFENNLJo2Y3yu7PaBWRUus3XNf2RkLVxuwgRWIWj0gedpYUHBs1PimnlZB6i59pA
	JS1rJPEK9jB4k9GAZR4H+sltlksBuH7BtUYUV6f3OAmdaH9qiwBmx0PtJ44Hft1EawjBc7DDLKO
	VHmcTwyIm14e2ZfoNnw==
X-Received: by 2002:a17:906:7d42:b0:c4c:d6a3:f4bb with SMTP id a640c23a62f3a-c513a999e3dmr2470204366b.10.1796131188127;
        Tue, 01 Dec 2026 05:19:48 -0800 (PST)
Received: from puffmais2.c.googlers.com (226.124.90.34.bc.googleusercontent.com. [34.90.124.226])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c513afc6fb3sm1243292966b.62.2026.12.01.05.19.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 05:19:47 -0800 (PST)
From: =?utf-8?q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>
Date: Tue, 01 Dec 2026 13:19:46 +0000
Subject: [PATCH 2/4] arm64: dts: exynos: gs101: tune CPU thermal zones
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261201-b4-acpm-tmu-irq-storm-v1-2-265039ee23d5@linaro.org>
References: <20261201-b4-acpm-tmu-irq-storm-v1-0-265039ee23d5@linaro.org>
In-Reply-To: <20261201-b4-acpm-tmu-irq-storm-v1-0-265039ee23d5@linaro.org>
To: Tudor Ambarus <tudor.ambarus@linaro.org>, 
 Krzysztof Kozlowski <krzk@kernel.org>, 
 Peter Griffin <peter.griffin@linaro.org>, 
 Alim Akhtar <alim.akhtar@samsung.com>, 
 Bartlomiej Zolnierkiewicz <bzolnier@gmail.com>, 
 "Rafael J. Wysocki" <rafael@kernel.org>, 
 Daniel Lezcano <daniel.lezcano@kernel.org>, Zhang Rui <rui.zhang@intel.com>, 
 Lukasz Luba <lukasz.luba@arm.com>, Alexey Klimov <alexey.klimov@linaro.org>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>
Cc: Christian Loehle <christian.loehle@arm.com>, 
 linux-samsung-soc@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-pm@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, 
 =?utf-8?q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>
X-Mailer: b4 0.14.3
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261201_051950_274669_92268387 
X-CRM114-Status: GOOD (  16.42  )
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
X-Spam-Status: No, score=-18.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The GS101 CPU thermal zones are polled every 250 ms while a passive
trip is exceeded and have no sustainable-power.

A 250 ms polling period is too slow for these clusters: on Pixel 6 with
both Cortex-X1 cores loaded, the big cluster zone rises from 85 °C to
above 100 °C within 8 ms. With all eight cores loaded for 60 s under
step_wise, the big cluster zone reaches the hot trip at 100 °C, where
the hardware throttles the CPUs. power_allocator's control loop runs at
the polling period, and because it has to estimate the sustainable power
from the lowest OPPs, it keeps the big cluster at 851-984 MHz for about
90% of an 8 s run on the two Cortex-X1 cores.

Poll every 10 ms instead. Add sustainable-power, lower the switch-on
trips from 80 °C to 70 °C and raise little-mitigate from 90 °C to
95 °C; these are the values of the vendor kernel's gs101.dtsi
(sustainable_power, switch-on and control temperature), and boards can
override them.

The vendor kernel polls every 50 ms. 50 ms suffices for step_wise, but
not for power_allocator: with the gains it derives from
sustainable-power (100 mW/K above and 200 mW/K below the control
temperature of the big cluster) it oscillates at 50 ms and at 20 ms,
and is only steady at 10 ms. The vendor kernel's own controller uses
60 mW/K. Using the vendor's k_po/k_pu/k_i/integral_cutoff gains via
sysfs stabilizes power_allocator at 50 ms (5-7 interrupts, 92-93 °C,
1.05-1.11 M iter/s), but those gains have no DT binding.

Pixel 6, non-debug kernel. Columns are TMU interrupts, peak temperature
of the big cluster zone and the throughput of a busy loop on the two
Cortex-X1 cores in million iterations per second. Measured with the
acpm-tmu IRQ-storm fix (patches 3-4) applied; all rows but the first
have the other changes of this patch applied.

Both Cortex-X1 cores loaded for 8 s, 2 to 10 runs per cell from up to
three boots:

  polling (ms)  step_wise                  power_allocator
  250 (before)  2-6 96-99 °C 1.01-1.12   29-30  81-89 °C 0.48-0.52
  250           4-8 95-99 °C 1.01-1.12   30-32  91-93 °C 0.80-0.87
  50            3-4 93-95 °C 1.09-1.18   97-116 91-93 °C 0.87-1.02
  20            3-4 91-93 °C 1.06-1.15   5-202  90-92 °C 0.79-1.09
  10            3-4 93-95 °C 1.08-1.18   4-6    89-91 °C 1.03-1.14

All eight cores loaded for 60 s, 1 to 7 runs per cell:

  polling (ms)  step_wise                   power_allocator
  250 (before)  11-75 100-101 °C 0.68-0.74  368   84 °C    0.42
  250           44-46 101 °C     0.69-0.73  162   99 °C    0.52
  50            5-6   95-98 °C   0.75-0.80  573   97 °C    0.51
  20            5     92-94 °C   0.71-0.79  5-389 91-92 °C 0.62-0.78
  10            5     91-93 °C   0.70-0.79  4-5   91-92 °C 0.69-0.77

A zone is only polled while its switch-on trip is active (above 70 °C
until cooling below 68 °C), so an idle phone is not polled at all. With
the switch-on trips lowered so that all three zones of an idle phone are
polled continuously, the polling takes less than 1% of one CPU at 10 ms,
and the battery current rises by 42-49 mA at 10 ms, 20 ms and 50 ms
alike, and by 24 mA at 250 ms.

Signed-off-by: André Draszik <andre.draszik@linaro.org>
---
 arch/arm64/boot/dts/exynos/google/gs101-tmu.dtsi | 17 ++++++++++-------
 1 file changed, 10 insertions(+), 7 deletions(-)

diff --git a/arch/arm64/boot/dts/exynos/google/gs101-tmu.dtsi b/arch/arm64/boot/dts/exynos/google/gs101-tmu.dtsi
index b81c332e6c42..4be34b4087c8 100644
--- a/arch/arm64/boot/dts/exynos/google/gs101-tmu.dtsi
+++ b/arch/arm64/boot/dts/exynos/google/gs101-tmu.dtsi
@@ -12,8 +12,9 @@
 / {
 	thermal-zones {
 		cpucl0-thermal {
-			polling-delay-passive = <250>;
+			polling-delay-passive = <10>;
 			polling-delay = <0>;
+			sustainable-power = <200>;
 			thermal-sensors = <&tmu_top 2>;
 
 			cooling-maps {
@@ -28,13 +29,13 @@ map0 {
 
 			trips {
 				little_switch_on: little-switch-on {
-					temperature = <80000>;
+					temperature = <70000>;
 					hysteresis = <2000>;
 					type = "passive";
 				};
 
 				little_mitigate: little-mitigate {
-					temperature = <90000>;
+					temperature = <95000>;
 					hysteresis = <5000>;
 					type = "passive";
 				};
@@ -54,8 +55,9 @@ little_critical: little-critical {
 		};
 
 		cpucl1-thermal {
-			polling-delay-passive = <250>;
+			polling-delay-passive = <10>;
 			polling-delay = <0>;
+			sustainable-power = <1000>;
 			thermal-sensors = <&tmu_top 1>;
 
 			cooling-maps {
@@ -68,7 +70,7 @@ map0 {
 
 			trips {
 				mid_switch_on: mid-switch-on {
-					temperature = <80000>;
+					temperature = <70000>;
 					hysteresis = <2000>;
 					type = "passive";
 				};
@@ -94,8 +96,9 @@ mid_critical: mid-critical {
 		};
 
 		cpucl2-thermal {
-			polling-delay-passive = <250>;
+			polling-delay-passive = <10>;
 			polling-delay = <0>;
+			sustainable-power = <2000>;
 			thermal-sensors = <&tmu_top 0>;
 
 			cooling-maps {
@@ -108,7 +111,7 @@ map0 {
 
 			trips {
 				big_switch_on: big-switch-on {
-					temperature = <80000>;
+					temperature = <70000>;
 					hysteresis = <2000>;
 					type = "passive";
 				};

-- 
2.56.1.839.g22a8290db9-goog


