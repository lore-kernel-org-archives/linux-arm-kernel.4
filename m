Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A828B606A321
	for <linux-arm-kernel@archiver.kernel.org>; Tue, 15 Dec 2026 02:33:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=CLAD9TPY;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZdrSgzVr
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Content-Transfer-Encoding:Cc:To:In-Reply-To:References:Message-Id:
	Content-Type:MIME-Version:Subject:Date:From:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=t8EMiSvUzljbudxHcQZ5qgPNPf4c7f3LKwkrf6syY0U=; b=CLAD9TPYqc53X/YesUIv39BKrK
	6gJrrJvA8kAKP6oPF+9qyoDgpBiLfmRF0qMtzL7pMTvltNHWlgdUlH6sBoqm531P1PO4c0+VdQTfu
	6rD2D4L9mhkntAmgYFbW1n+3txl9zn9zNXnFKZosdRpo4hf+/3SgRLBsu3Nz+A1bkd/qi35VoO8Z5
	O2sN8muFisQzqatf1S65YW1Qzzq2U4nl+apPaADMqNNUxabSvqB2cTf+te3CAxWpgYtwuFPKf+MWX
	gsI5nI0RhPciMoJevm5orgOBkR3XYnT5Fe32jz6K+eRCg4fUGHDPRlfhtPKgLtzivIKLGLxwvb3Bt
	nODFaBNA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdIMI-00000009RkM-1My6;
	Tue, 15 Dec 2026 02:33:42 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdIM7-00000009ReJ-1CU9;
	Tue, 15 Dec 2026 02:33:31 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 0D7FA45506;
	Tue, 15 Dec 2026 02:33:31 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797302010;
	b=IXHvSFeNaSK2BgdgGAhMZp0yFIy+7WOmuT2ga3aFUDBp/Vm2pwejRSPz4BHFqv7Iw0yV
	 2gV6ZsvZ95U3r0bHyebo3PCQyvmakPpPtaKPXaApaaLazE/r+YqwS9GOuIc84viREGs3c
	 P1CenmQkagaKE19rZDKAwuXgqHwklx48uBzFZ+FocCFxcYDD66ZzPK5ZA7HpXoe4djdEy
	 J25KRwEmbg/VB2+PL0ETURcCgp7nP52FmZkJLjVC+8WwL1qr2c48Eb1JEdMFqUcJEHIZC
	 1Lg79iDxD1aEu24iKwj1iib24KcTBTYzmM5ZmYmb+ECzJMXpdWhv9d7VTa9t2g3dSIA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797302010;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=t8EMiSvUzljbudxHcQZ5qgPNPf4c7f3LKwkrf6syY0U=;
	b=Fl7YvwD6C3VlHzouqs/81enwWcR4A9owz4jS82Hq5KL3IKZyfG0I73OPtk9HZyyixR6W
	 /S+OiyNKpchlbHwqD0l06coxymdZxTWpYKTJAwL0ElQ47HyOwaAJows1AuT0Bj/nNja6J
	 ZfaVGAxFNJiTrPBE1jrlQQnRU9inmtuyCWGDxgHgCux6roWXnvI1N2NiJ2jDn+ofJabgF
	 4eTCVGbVsCCH1RtcO4wYE+gV6z5yZv25W2LGHQOrn/8JXDsX/KiRsHB5pI+pbyTEfTJwi
	 JpgPGVNegv5xXWnt3XawIguiyO+/rOSQIs+ifrsrEWwLeI/BhMTBi8kPQ2L9Rj5zGag==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 2FE911F01565;
	Tue, 15 Dec 2026 02:33:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797302010;
	bh=t8EMiSvUzljbudxHcQZ5qgPNPf4c7f3LKwkrf6syY0U=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=ZdrSgzVrUCINThCAtlZ+nQ6sTxwlMnQFDwIyG0Ii1/YqERWIRE2QlA43r7JZfYSaw
	 bzYBNPaAVLARS3xNO5yNeAQLImI3ghuo20cMhdvPedsI+hcLHf6cMxQp1m+FHeMrsd
	 gsCk+2Myds0o8nzTx101NTOzo0Ktdfs28W2aZAyoyLk+nSUFmfWcaXFTPPQ/4WKJli
	 NNRipxcTEIvSdUOxyTyVDHR3flPBeuzLjPT0+8wqewIHbtaEjW8yuu3tTOtsDHW56j
	 obwkaodWkjj0OSxfXFqR7rLtoMerNTQguMGWq6a3j2K0ClZLRTlEPrXaFdbMnTdAZO
	 rEMvgLASZmDlA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id AE00653F20;
	Tue, 15 Dec 2026 02:33:29 +0000 (UTC)
From: Xianwei Zhao via B4 Relay <devnull+xianwei.zhao.amlogic.com@kernel.org>
Date: Tue, 15 Dec 2026 02:33:24 +0000
Subject: [PATCH v5 2/2] arm64: dts: amlogic: c3: Add tempsensor controller
 node
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261215-c3-thermal-v5-2-6f240546e666@amlogic.com>
References: <20261215-c3-thermal-v5-0-6f240546e666@amlogic.com>
In-Reply-To: <20261215-c3-thermal-v5-0-6f240546e666@amlogic.com>
To: Guillaume La Roque <glaroque@baylibre.com>, 
 "Rafael J. Wysocki" <rafael@kernel.org>, Zhang Rui <rui.zhang@intel.com>, 
 Lukasz Luba <lukasz.luba@arm.com>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Neil Armstrong <neil.armstrong@linaro.org>, 
 Kevin Hilman <khilman@baylibre.com>, Jerome Brunet <jbrunet@baylibre.com>, 
 Martin Blumenstingl <martin.blumenstingl@googlemail.com>, 
 Daniel Lezcano <daniel.lezcano@kernel.org>, 
 Daniel Lezcano <daniel.lezcano@kernel.org>
Cc: linux-pm@vger.kernel.org, linux-amlogic@lists.infradead.org, 
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, 
 Xianwei Zhao <xianwei.zhao@amlogic.com>, 
 Liming Xue <liming.xue@amlogic.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797302006; l=2179;
 i=xianwei.zhao@amlogic.com; s=20251216; h=from:subject:message-id;
 bh=kVqAE92BxcunhDKaAKvyyWwO/vnR4xESQDDbMMdHwT4=;
 b=6lSs7xpJ2LM1AH+7X9vBwjLBiU7oIsEmElndkVZCvUuFlP94aCSG1kNn8sjlAcYBb4LpZYlhZ
 Q7q79ZoBPxjATih5gPE+bFZZibV5YdiY8Bw5CA2myixSLRiNLTSzC2Z
X-Developer-Key: i=xianwei.zhao@amlogic.com; a=ed25519;
 pk=dWwxtWCxC6FHRurOmxEtr34SuBYU+WJowV/ZmRJ7H+k=
X-Endpoint-Received: by B4 Relay for xianwei.zhao@amlogic.com/20251216 with
 auth_id=578
X-Original-From: Xianwei Zhao <xianwei.zhao@amlogic.com>
Content-Transfer-Encoding: 7bit
X-BeenThere: linux-arm-kernel@lists.infradead.org
X-Mailman-Version: 2.1.34
Precedence: list
List-Id: <linux-arm-kernel.lists.infradead.org>
List-Archive: <http://lists.infradead.org/pipermail/linux-arm-kernel/>
List-Post: <mailto:linux-arm-kernel@lists.infradead.org>
List-Help: <mailto:linux-arm-kernel-request@lists.infradead.org?subject=help>
List-Subscribe: <http://lists.infradead.org/mailman/listinfo/linux-arm-kernel>,
 <mailto:linux-arm-kernel-request@lists.infradead.org?subject=subscribe>
Reply-To: xianwei.zhao@amlogic.com
Sender: "linux-arm-kernel" <linux-arm-kernel-bounces@lists.infradead.org>
X-Spam-Status: No, score=-20.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Xianwei Zhao <xianwei.zhao@amlogic.com>

Add the CPU temperature sensor node for the C3 SoC.

Use amlogic,c3-cpu-thermal with amlogic,t7-thermal as a fallback
compatible, allowing the existing T7 thermal driver implementation to
support C3 without additional driver changes.

Co-developed-by: Liming Xue <liming.xue@amlogic.com>
Signed-off-by: Liming Xue <liming.xue@amlogic.com>
Signed-off-by: Xianwei Zhao <xianwei.zhao@amlogic.com>
---
 arch/arm64/boot/dts/amlogic/amlogic-c3.dtsi | 42 +++++++++++++++++++++++++++++
 1 file changed, 42 insertions(+)

diff --git a/arch/arm64/boot/dts/amlogic/amlogic-c3.dtsi b/arch/arm64/boot/dts/amlogic/amlogic-c3.dtsi
index 4e6757a57fb9..74639f8046db 100644
--- a/arch/arm64/boot/dts/amlogic/amlogic-c3.dtsi
+++ b/arch/arm64/boot/dts/amlogic/amlogic-c3.dtsi
@@ -757,6 +757,19 @@ clkc_pll: clock-controller@8000 {
 					      "fix";
 			};
 
+			cpu_tsensor: temperature-sensor@20000 {
+				compatible = "amlogic,c3-cpu-thermal",
+					     "amlogic,t7-thermal";
+				reg = <0x0 0x20000 0x0 0x50>;
+				interrupts = <GIC_SPI 30 IRQ_TYPE_LEVEL_HIGH>;
+				clocks = <&clkc_periphs CLKID_SYS_TS_PLL>, <&clkc_periphs CLKID_TS>;
+				clock-names = "bus", "core";
+				assigned-clocks = <&clkc_periphs CLKID_TS>;
+				assigned-clock-rates = <500000>;
+				amlogic,secure-monitor = <&sm 1>;
+				#thermal-sensor-cells = <0>;
+			};
+
 			eth_phy: mdio-multiplexer@28000 {
 				compatible = "amlogic,g12a-mdio-mux";
 				reg = <0x0 0x28000 0x0 0xa4>;
@@ -1127,4 +1140,33 @@ c3_isp_in: endpoint {
 			};
 		};
 	};
+
+	thermal-zones {
+		soc_thermal: soc-thermal {
+			polling-delay = <1000>;
+			polling-delay-passive = <100>;
+			sustainable-power = <272>;
+			thermal-sensors = <&cpu_tsensor>;
+
+			trips {
+				cpu_switch_on: trip-point@0 {
+					temperature = <60000>;
+					hysteresis = <2000>;
+					type = "passive";
+				};
+
+				cpu_control: trip-point@1 {
+					temperature = <75000>;
+					hysteresis = <2000>;
+					type = "passive";
+				};
+
+				cpu_critical: trip-point@2 {
+					temperature = <105000>;
+					hysteresis = <1000>;
+					type = "critical";
+				};
+			};
+		};
+	};
 };

-- 
2.52.0



