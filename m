Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 389FA606A332
	for <linux-arm-kernel@archiver.kernel.org>; Fri,  4 Dec 2026 10:05:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=pvnIxpbP;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=McGUW/tY
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=/JD3YirJJixHkSqqH0Z991jSdoBn0CUunXmYT+zPoKw=; b=pvnIxpbPv9r6Y9
	g+Bn0yygk6wtwdAF+ykYZTb4JDfZGwTmLIgoIgHsYgb4U/KueDlpa/k8XKVjdQvfuOL7owhqpkLXg
	zAerFvZ4UD5Ui9qnCWE02SBzdwRoV0h3xpTI5yLbINPxuBkvCVxH/sLcIzupAKNZmnCzlBQQUMmmN
	X8VcOWdZI485tbpmtYFEdF/zwCyrRtOQjZZ5yzgvbQWqaJOLuL3m/zXXmhVqrsUNpjj19CVbHGVz1
	S7rW3HbbJKsmxJN9/MMXp0ux4usaHowOtVIw0IGxoeIpvYhR2DnGstm3qWPVQDkyd1tO1SF1cfOMe
	PxsXXCxCczolBAoiXjpQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZQAY-0000000HTOI-410J;
	Fri, 04 Dec 2026 10:05:34 +0000
Received: from mail-ej1-x630.google.com ([2a00:1450:4864:20::630])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZQAS-0000000HTKl-3Jr8
	for linux-arm-kernel@lists.infradead.org;
	Fri, 04 Dec 2026 10:05:33 +0000
Received: by mail-ej1-x630.google.com with SMTP id a640c23a62f3a-c4d2b741ed9so128413266b.2
        for <linux-arm-kernel@lists.infradead.org>; Fri, 04 Dec 2026 02:05:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796378727; x=1796983527; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=/JD3YirJJixHkSqqH0Z991jSdoBn0CUunXmYT+zPoKw=;
        b=McGUW/tYC6YxwQiFjw9TovcW7ujqu4PT0lbw+lHxWl0W3YBx/VFx2u8Om6L1X6Dfax
         6jZOJuA7p5wFnJLH0l9/7FEG5y1S+4F1KGHKPnF2vfev5x2vm768kSC0u2A3kVbh9krU
         uKg4kaTnnHaqxrjqk6+q8iYuz4B3u6sibDgE/wCuXoVTJ22MwgOZKq1j8NCybehr895t
         tW+c3Y/DrzyDaPpPLXigBS0VCnL0Lw0EbW0tZFw41PAbsFuscKZFXV1erYUdhVeh7/JD
         yoNCe3vITL6Cn020iHxyBc2cpPwjq0E8WG3ZRtEhQrCgcZvtITVVOA0kt5QJ3+dOLDZt
         6Q9w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796378727; x=1796983527;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=/JD3YirJJixHkSqqH0Z991jSdoBn0CUunXmYT+zPoKw=;
        b=vJh8SuyAg4vlQL2XRmgZwbwEq3Psg7uXGOnPufv7JDDolu2/A097pZ+BubI7zhavml
         brlYfMXePiSWJaRXTld9vCrI/Ta5vo5N4DBqyMMdzZBuni3YZ6WaN4NMOtgPasZhXR/E
         rTvRiggKCUHX3JHkdSLg7j9rz9NiODqkkH8CHuiyvmVZsa2YB8H68t4UkCCrm9NnTweZ
         6vhy1tBMTuY++F4E/GkSuEBlWas6f8w1VQ3xID6Nxz5HqK0abPbXNpM3TsjzqZuJtTV/
         z0UY6aGLjY9DOr2Hrx6yRaooiyP2lNiFLTiK0fzElyTQUxmDXlnERdFHKXC30eE02maE
         Em2Q==
X-Forwarded-Encrypted: i=1; AL+hErFOXPEqMgp7cTjp7Iqt3ggfjgeLHprRC1fZGfWr0TlwDiI1yRDtg9dRE8SNnpRmaSyAAdCJNu1/dYcu8iVsb9nI@lists.infradead.org
X-Gm-Message-State: APuU4Z+E2r3E/hYtZVMkmY09VEEkfQOJtsGtKzSP+ezJVe8t+5iI+bLd
	G6OODVZl0h6hkvI5sg5akXewSwdvWRux6a4nmm62fFjf8bncnWvC+xeXw182AW1gRDQ=
X-Gm-Gg: AZFdTZfyjR6Krv3fjcz4IYxRp2xxWPMIdEc/kwVUxf0Sq9yW71o27TMl99O9ktJ6aOF
	cQDY7xqK5CjeOGQjvSFSEPFnqKyueoQmsrD6CyOSNIL9qkTIAui3veX0BoZgLC30oCOKKBtb/jo
	VVb2R4xLb3ULfZYZ1/8xYgOW/stth564dDw/C76nOUBbD+CS+d6hOnkcFpv/KfFLMe3+M850/ra
	KVdxsoSUW9S0Ss9KJCW9hwnTpnRNtwt37sWZhnYTZkwA+JM7InHlAH7tU4un2ME5uDxAYUj0pXx
	t0hM8S5uiEsWs8yPDUyrIXHdCe+md/8HuhSG4jGbUQZefl8KBdm9Qz8J9CElQi4mzyLBJ0dQbvd
	cGnWCeY7HGy5XPkFG9R1himysOP+6Lr5N5J87UZfFchYUWOfUkw8vcK5jqyKmc2seaqAALT/VuQ
	wc3HL/AFvAmTkg1y57U1gA+MYl3F5GNIoi7pBqdPXdoZoLvvimlXAy3vme9fbL6iowpzuMibNgV
	3hJT+cuXvalF3s9qQQomdjvV1cnh0P1Vsh9AcgVtFE5IY74ZdWF3qeOTATJjjm8Oh2Ic97hPIbt
	Y6CVOYCTt7yPMJtqOkKPP1TlSpH1jMNW80/BDkP0IyC9IwR+SO96ErYwkJuKZD1juORhoS0xFDh
	pXaeOpWihrW516E6fh1w4pRxJFRkpL32yY7rY9xw=
X-Received: by 2002:a17:907:790b:b0:c41:960c:8c62 with SMTP id a640c23a62f3a-c52625b552amr87400666b.30.1796378726686;
        Fri, 04 Dec 2026 02:05:26 -0800 (PST)
Received: from puffmais2.c.googlers.com (226.124.90.34.bc.googleusercontent.com. [34.90.124.226])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c525b42be89sm96229666b.59.2026.12.04.02.05.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 02:05:26 -0800 (PST)
From: =?utf-8?q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>
Date: Fri, 04 Dec 2026 10:05:24 +0000
Subject: [PATCH v2 2/6] arm64: dts: exynos: gs101: tune CPU thermal zones
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261204-b4-acpm-tmu-irq-storm-v2-2-614fe39140ce@linaro.org>
References: <20261204-b4-acpm-tmu-irq-storm-v2-0-614fe39140ce@linaro.org>
In-Reply-To: <20261204-b4-acpm-tmu-irq-storm-v2-0-614fe39140ce@linaro.org>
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
X-CRM114-CacheID: sfid-20261204_020529_100314_381E92A0 
X-CRM114-Status: GOOD (  14.44  )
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
X-Spam-Status: No, score=-19.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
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
above 100 °C from one sensor reading to the next (about 13 ms apart).
With all eight cores loaded for 60 s under step_wise, the big cluster
zone reaches the hot trip at 100 °C, where the hardware throttles the
CPUs. power_allocator recomputes its power budget only on zone updates,
which outside TMU interrupts happen once per polling period. Without
sustainable-power, it estimates the budget from the lowest OPPs and
keeps the big cluster at 851-984 MHz for about 90% of an 8 s dual-X1
run.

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
Cortex-X1 cores in million iterations per second. Measured with
"thermal/drivers/samsung: acpm-tmu: fix IRQ storm" and
"thermal/drivers/samsung: acpm-tmu: add .get_trend()" applied; all rows
but the first have sustainable-power and the updated trips applied.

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
polled continuously, polling takes less than 1% of one CPU at 10 ms,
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
2.56.1.915.g69d5ec7298-goog


