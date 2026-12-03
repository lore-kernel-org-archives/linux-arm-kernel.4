Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8A56A606A32C
	for <linux-arm-kernel@archiver.kernel.org>; Thu,  3 Dec 2026 15:57:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=pI3aPCB2;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Nybc6xD3
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=/X1/hjIs7oHhkGnE8xLoaZGtPHst9cVuk46qi7F4an0=; b=pI3aPCB2YZhPj+
	+lxkB717HpOJnfoiIDuaT7IOK8VeYozhJvqW6r6RFrON0gglQeV0jw5tWZyFNUS1/Em1azPhWri21
	jPZKjVpL0bYrT+b5JsDu9KMWLfSt6JOFboJ13VrDdlSUh9dB+fXYr8YFR7QziYm1JYdjpExHgfHDy
	pxw+Ujy8GtWEArTzUEVk7K+Dd1Av57NmTYbECs++w9kFBcimtOUJXUIne+n7VZKVMSsi9v0n312MT
	nm0gzVHq6btW4VaDaG5QqseHdi6z5aenjI3d4g/3e+PWMS6+pQEisBs6kh2CrXFvkzdWK1a58KBvL
	xltvm5sjNMhcQnWXjfIQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZ9Bl-0000000FD1K-27ZZ;
	Thu, 03 Dec 2026 15:57:41 +0000
Received: from mail-ed1-x533.google.com ([2a00:1450:4864:20::533])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZ9Bg-0000000FCzX-3B7u
	for linux-arm-kernel@lists.infradead.org;
	Thu, 03 Dec 2026 15:57:39 +0000
Received: by mail-ed1-x533.google.com with SMTP id 4fb4d7f45d1cf-6b86bbce3d1so19506360a12.0
        for <linux-arm-kernel@lists.infradead.org>; Thu, 03 Dec 2026 07:57:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796313455; x=1796918255; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=/X1/hjIs7oHhkGnE8xLoaZGtPHst9cVuk46qi7F4an0=;
        b=Nybc6xD3DyhbIj6zk+hWcWpWleHWWxau4oLsqf/KrSGRjo4yzm6GD1BLB4UHh6i+zq
         D3XCZ+FaA0GvlINcADVO8yvbVIxa0IuQS6urkVwfXo9+i0CYcMOj+gCxFg4okqSPmHwl
         Vmgi+0BT2MusErA+V3wOv8vr8sxlbAY7YlrBgXHJXX70lyAYS08NNQssmZ65nDk1gw8G
         tNGw7JDsuMZ3lpC4QInv2HXVzK0+SA6Eq/RZPp5TTgHrCwLkDy+4He1oH+X11bzAIBVx
         +WydlScv2jBUF9UeiD/X3M9xsp1tg3Te5xxqp5II+mlnavT6Sh3NuDRo2CkVyCp5Gjcu
         oSEA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796313455; x=1796918255;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=/X1/hjIs7oHhkGnE8xLoaZGtPHst9cVuk46qi7F4an0=;
        b=cYopl5B8CYeYF/nAwWPyu4ny9VrQ90/ktz6v+Zhef3KWd9RZFR0H+FcHv8reHadUTe
         9C3dt/9maARLcqIfPYBKqi1goxnL+dSnkTJP6DZssOk4FuRXgu97VJDav0AF9iApfgJN
         E7q8NdIot0/C6nX8yMkhXNMaEzfjV97GSs/t4RVtPSYd8tdu+yVS0PYLTxHxZOSgSaXz
         SXRsYey2FcDKw8llm4DOUocOtysa6iiR8dJdJfSK8mvqOsGAFuaEIYQMFxGJ8xy3xiPH
         yiYAwjwlR7OFbesREo37d3Y5sFyyzFEfFnMBeNC/PfK5emGGNIXIzcNA0q4Q8U0n2Qeh
         8yng==
X-Forwarded-Encrypted: i=1; AL+hErGgJDTm3YYWGvMa6hflk+dIexgxCzvs2DoPl4dWQC8ub3OIZaMV0t3hsuGz0oK/8ff45+WGUe6SJs9iOBtO3hR2@lists.infradead.org
X-Gm-Message-State: APuU4Z+hte4/r53BizH/57KT4kDCsHbuROwBhgHFiU2lXJQxEE9lxABA
	Oktbb+EHqaG2+xPEwSTEeb6DQk/pbNk3Y9sE/FbFFblUxWbXKjWV5j5M
X-Gm-Gg: AZFdTZcplGgdyyN9qDc1cgbGesyhTrfaO1MVXMrxne2n5V9kshJEdGBGcfD0Z8hyBRF
	i6rOAck/50fUvBhziXrjdBvhMmv0b/IFRyTApdmin1RWR4rMGJBcNvjryN8BDku/vg50CAwShKk
	NE0ycjiPHbdTrk7o3nRukfMgmCN1R3o5FmbFJrppbYMiYhUVcQO2+E4SpCbJTZJz/6+XnSMmjoY
	bDJlMPt3bwSdjNXxBkXKYvm8+oUPknnIAkkHItXvbCZrF62ugCyDLRMBmUdhC1qQgLVO/jvfLGT
	JpBMuWmOPhBU/z++EMff3dkVv8uzXtsAVqkqHXWkFLkrLQMqfPjTiHpry+YhqcJCB5caHh0nC1K
	hMGczSG9fIMXBFBju3JmSE5uNgOqnBrNlPCm7LsK/3JbeXGD/3nckH2DUKHb3xz65CEstINV557
	UeIAEf9ezCcY9MuaEJQPu77CuGsgcWrEaBUjH8pmiU/3qpiK/Ga7kwASapuX09FAUuK2ueW+61f
	q8gLCKga+xki2Won+19FF16kOHGydF89tdWKnosAClFHvYn64Pj4skDe3C9kfomNf8DvdsbuzOG
	pfqBje5DdInflNmFOy/9RKtvIjJBZT8h6utooV7I2ZFGW9jDHIKgKgefcgxbdqR5klkip+LwXZg
	Fx4os24YydH9YA6HzG1c4fXiwseXZuNdH77qnRODoXbDS
X-Received: by 2002:a05:6402:5411:b0:6bc:6b2e:9375 with SMTP id 4fb4d7f45d1cf-6bc6b2e96f0mr3840216a12.6.1796313454568;
        Thu, 03 Dec 2026 07:57:34 -0800 (PST)
Received: from thinkpad16.ts.appmire.be ([94.110.48.221])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6bc65ddf159sm1896383a12.10.2026.12.03.07.57.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 07:57:34 -0800 (PST)
From: Jeroen Trappers <jeroen.trappers@gmail.com>
To: rafael@kernel.org,
	daniel.lezcano@kernel.org,
	sven@kernel.org,
	j@jannau.net,
	robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org
Cc: rui.zhang@intel.com,
	lukasz.luba@arm.com,
	neal@gompa.dev,
	towinchenmi@gmail.com,
	konradybcio@kernel.org,
	asahi@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org,
	linux-pm@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH 3/3] arm64: dts: apple: t7000: Add die temperature sensors and thermal zones
Date: Thu,  3 Dec 2026 16:56:00 +0100
Message-ID: <20261203155600.3911447-4-jeroen.trappers@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261203155600.3911447-1-jeroen.trappers@gmail.com>
References: <20261203155600.3911447-1-jeroen.trappers@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261203_075736_820355_01456FB0 
X-CRM114-Status: GOOD (  14.85  )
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
X-Spam-Status: No, score=-15.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Describe the A8's die temperature sensors and add three zones: the CPU
complex (TCC sensor 2) and the two power manager sensors. The CPUs
throttle from 70 C (apple-soc-cpufreq is the cooling device), 90 C is
hot and 100 C, the alarm temperature in the boot chain's device tree,
is critical, below the hardware failsafe (SoCHOT) at 120 / 125 C. The
CPUs are the only cooling device, so the power manager sensors, which
also see the GPU's heat, throttle them too.

The sensor page lies after the end of the pmgr node's range
(0x20e000000 + 0x24000), like the watchdog's.

The trips were validated on the iPhone 6 (N61); they are conservative
for the other T7000 devices, which share the SoC.

The nodes were drafted with an LLM coding assistant and reviewed by me.

Signed-off-by: Jeroen Trappers <jeroen.trappers@gmail.com>
---
 arch/arm64/boot/dts/apple/t7000.dtsi | 119 +++++++++++++++++++++++++++
 1 file changed, 119 insertions(+)

diff --git a/arch/arm64/boot/dts/apple/t7000.dtsi b/arch/arm64/boot/dts/apple/t7000.dtsi
index 0342455d3444..ecac3d3b59b4 100644
--- a/arch/arm64/boot/dts/apple/t7000.dtsi
+++ b/arch/arm64/boot/dts/apple/t7000.dtsi
@@ -12,6 +12,7 @@
 #include <dt-bindings/interrupt-controller/apple-aic.h>
 #include <dt-bindings/interrupt-controller/irq.h>
 #include <dt-bindings/pinctrl/apple.h>
+#include <dt-bindings/thermal/thermal.h>
 
 / {
 	interrupt-parent = <&aic>;
@@ -34,6 +35,7 @@ cpu0: cpu@0 {
 			reg = <0x0 0x0>;
 			cpu-release-addr = <0 0>; /* To be filled in by loader */
 			performance-domains = <&cpufreq>;
+			#cooling-cells = <2>;
 			operating-points-v2 = <&typhoon_opp>;
 			enable-method = "spin-table";
 			device_type = "cpu";
@@ -47,6 +49,7 @@ cpu1: cpu@1 {
 			reg = <0x0 0x1>;
 			cpu-release-addr = <0 0>; /* To be filled in by loader */
 			performance-domains = <&cpufreq>;
+			#cooling-cells = <2>;
 			operating-points-v2 = <&typhoon_opp>;
 			enable-method = "spin-table";
 			device_type = "cpu";
@@ -216,6 +219,14 @@ wdt: watchdog@20e027000 {
 			interrupts = <AIC_IRQ 4 IRQ_TYPE_LEVEL_HIGH>;
 		};
 
+		die_temp: thermal-sensor@20e02b000 {
+			compatible = "apple,t7000-thermal";
+			reg = <0x2 0x0e02b000 0x0 0x1000>,
+			      <0x2 0x02230000 0x0 0x1000>;
+			reg-names = "soc", "tcc";
+			#thermal-sensor-cells = <1>;
+		};
+
 		aic: interrupt-controller@20e100000 {
 			compatible = "apple,t7000-aic", "apple,aic";
 			reg = <0x2 0x0e100000 0x0 0x100000>;
@@ -274,6 +285,114 @@ i2c3_pins: i2c3-pins {
 		};
 	};
 
+	/*
+	 * The CPUs throttle from 70 C, 90 C is hot and 100 C (the alarm
+	 * temperature in the boot chain's device tree) is critical, below
+	 * the hardware failsafe (SoCHOT) at 120 / 125 C. The CPUs are the
+	 * only cooling device, so the power manager sensors, which also see
+	 * the GPU's heat, throttle them as well.
+	 */
+	thermal-zones {
+		cpu-thermal {
+			polling-delay-passive = <250>;
+			polling-delay = <1000>;
+			thermal-sensors = <&die_temp 4>;
+
+			trips {
+				cpu_alert: cpu-alert {
+					temperature = <70000>;
+					hysteresis = <3000>;
+					type = "passive";
+				};
+
+				cpu-hot {
+					temperature = <90000>;
+					hysteresis = <3000>;
+					type = "hot";
+				};
+
+				cpu-crit {
+					temperature = <100000>;
+					hysteresis = <0>;
+					type = "critical";
+				};
+			};
+
+			cooling-maps {
+				map0 {
+					trip = <&cpu_alert>;
+					cooling-device = <&cpu0 THERMAL_NO_LIMIT THERMAL_NO_LIMIT>;
+				};
+			};
+		};
+
+		soc0-thermal {
+			polling-delay-passive = <250>;
+			polling-delay = <1000>;
+			thermal-sensors = <&die_temp 0>;
+
+			trips {
+				soc0_alert: soc0-alert {
+					temperature = <70000>;
+					hysteresis = <3000>;
+					type = "passive";
+				};
+
+				soc0-hot {
+					temperature = <90000>;
+					hysteresis = <3000>;
+					type = "hot";
+				};
+
+				soc0-crit {
+					temperature = <100000>;
+					hysteresis = <0>;
+					type = "critical";
+				};
+			};
+
+			cooling-maps {
+				map0 {
+					trip = <&soc0_alert>;
+					cooling-device = <&cpu0 THERMAL_NO_LIMIT THERMAL_NO_LIMIT>;
+				};
+			};
+		};
+
+		soc1-thermal {
+			polling-delay-passive = <250>;
+			polling-delay = <1000>;
+			thermal-sensors = <&die_temp 1>;
+
+			trips {
+				soc1_alert: soc1-alert {
+					temperature = <70000>;
+					hysteresis = <3000>;
+					type = "passive";
+				};
+
+				soc1-hot {
+					temperature = <90000>;
+					hysteresis = <3000>;
+					type = "hot";
+				};
+
+				soc1-crit {
+					temperature = <100000>;
+					hysteresis = <0>;
+					type = "critical";
+				};
+			};
+
+			cooling-maps {
+				map0 {
+					trip = <&soc1_alert>;
+					cooling-device = <&cpu0 THERMAL_NO_LIMIT THERMAL_NO_LIMIT>;
+				};
+			};
+		};
+	};
+
 	timer {
 		compatible = "arm,armv8-timer";
 		interrupt-parent = <&aic>;
-- 
2.47.3


