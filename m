Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C0DA9606A32D
	for <linux-arm-kernel@archiver.kernel.org>; Sat, 12 Dec 2026 11:00:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=tMX662qt;
	dkim=pass (2048-bit key, unprotected) header.d=aurorasilicon.org header.i=@aurorasilicon.org header.a=rsa-sha256 header.s=sig1 header.b=XxMRG1iw
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=5QJ66SRD3spkBSzNaM348p1tq8z86vmf36gbQmfnhRk=; b=tMX662qtAWj06U
	4FmHhKyddFbSzVKKcqPIl2Y+srqmbWKKrJedA1v52Gq8yOyGAe+769RhUdTPTmWtnsq75yrvzAZU4
	8wSkIsnfylVnRmBm1WY87AyjF0AlfM9lMeSW6URL22PPeXTlGR9RXQDLB8cCg6RNohcBTPGNOnysS
	RO/ilsEgjQzkNPIXxlIBrUhbYhvChTmC9EGxM0AfpYxPd+w2iCVHYjnFiLMwqWkJ/w/a237T/NnqD
	driFB9tlwzIZyhk/L+OvAjrOmWBHtcm/H5iRrrpgBdfAX7a1657UJaZJbYuX3BGfoIpZivkJsFAg0
	UssZD1lnAGurfJOKAq9Q==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcKqB-00000002uhi-0ib2;
	Sat, 12 Dec 2026 11:00:35 +0000
Received: from mr-2006i-snip6-11.eps.apple.com ([2a01:b747:3000:204::5b] helo=outbound.mr.icloud.com)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcKq7-00000002ucZ-0hS1
	for linux-arm-kernel@lists.infradead.org;
	Sat, 12 Dec 2026 11:00:32 +0000
Received: from outbound.mr.icloud.com (unknown [127.0.0.2])
	by p00-icloudmta-asmtp-us-west-2a-100-percent-2 (Postfix) with ESMTPS id B92B318002B9;
	Sat, 12 Dec 2026 11:00:28 +0000 (UTC)
X-ICL-RepId: 01a269e9-5385-7148-8f09-5ce71271ac45
Dkim-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=aurorasilicon.org; s=sig1; t=1797073230; x=1828609230; bh=5QJ66SRD3spkBSzNaM348p1tq8z86vmf36gbQmfnhRk=; h=From:Date:Subject:MIME-Version:Content-Type:Message-Id:To:x-icloud-hme; b=XxMRG1iwWBPfRQ79OKEhtIVEMEhhgiE2LvCUv9J7RHQ1H9eqDmhhD4cjTQibvuI+v8OakVWF94PD9trsZCwoYBr2OjFQiaYI1M4un3kTMGI6XWJnwaHaYZB8OKGrfB/NEEI3Mh1eoLT5rZ6bvB0MBJsD9jA4/m0fZ/ypRnVtv8cjayec1mgB+/qWdXYdP/XIwNmk8wYHuxGDOG49jFLhkiRolJuZTdLgGs7HvxGD5UKCTU5ky4hnNuAp6HDzsicgwu6MZaq1NTo3g+E5wwacKNIs2NWY6n0eLTteCj7cNjjv0pcu8bF5aqJt6ChHqiMoewBoyJWxYXxBmTQnjHzfkw==
mail-alias-created-date: 1786334582283
Received: from [100.86.161.70] (unknown [17.156.200.36])
	by p00-icloudmta-asmtp-us-west-2a-100-percent-2 (Postfix) with ESMTPSA id 2B59F1800315;
	Sat, 12 Dec 2026 11:00:26 +0000 (UTC)
From: Ryan Murray <ryan@aurorasilicon.org>
Date: Sat, 12 Dec 2026 22:00:11 +1100
Subject: [PATCH 8/9] arm64: dts: apple: t8140-j700: Describe the CS42L83
 headphone codec
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261212-patchdrop-arm64-dts-apple-correct-the-t8140-and-t8-e5nkx-v1-8-54315d7a72ec@aurorasilicon.org>
References: <20261212-patchdrop-arm64-dts-apple-correct-the-t8140-and-t8-e5nkx-v1-0-54315d7a72ec@aurorasilicon.org>
In-Reply-To: <20261212-patchdrop-arm64-dts-apple-correct-the-t8140-and-t8-e5nkx-v1-0-54315d7a72ec@aurorasilicon.org>
To: Sven Peter <sven@kernel.org>, Janne Grunau <j@jannau.net>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>
Cc: Neal Gompa <neal@gompa.dev>, asahi@lists.linux.dev, 
 linux-arm-kernel@lists.infradead.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, dj@aurorasilicon.org, 
 Ryan Murray <ryan@aurorasilicon.org>
X-Mailer: b4 0.16.0
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEyMDA0MyBTYWx0ZWRfXwhmwQ42r4/r6
 jXav1mhyxgpPbr2jwqDL+V4Wo1oMZ+j2gFLsGd1+qUpkpQS0d5Fsd1FKUJbg1prkN2tgFvyj5uR
 x7jOlcXlfg2VXt7AXMJ9ON87ox5mwXxVrh9yhKbV+YO7DC8T96QwttKGLGV5julpKayhPi456fC
 poQ0Xw+i8bYw3nUrjt8sr4edah3bc0vPhqDT0fZz6Hni9R84DTQJqURDF/lrieh4k+6FJzGurvg
 Zf6yJMXO3sss7iCuju7VrarPMBIdzFxAwCbxSbuk3Td1l67m3BRgcgUJU8CBiEjhOeDDCuL6Cce
 gcELvUwKRnf4E8xEmElHsWiTRvk0V7ENXUyEWKTwViK3FmaE3DWScV4qPx8Lio=
X-Proofpoint-GUID: QpbbFz21tskjyRwd4vBCPiMr5c42FUNW
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEyMDA0MyBTYWx0ZWRfX8ojm0gwCE8yB
 SDpPNlBRGx7+XpLx2U+ekmC3JMmRFLZaS/PvENLTaEB5q4I/nJfrzrnajlYaTFEVcslebwmoKDl
 ZOCC5ol6tL/M9exHSY7q45dyLEFNorE=
X-Proofpoint-ORIG-GUID: QpbbFz21tskjyRwd4vBCPiMr5c42FUNW
X-Authority-Info-Out: v=2.4 cv=ItSL47/g c=1 sm=1 tr=0 ts=6b1d294e
 cx=c_apl:c_pps:t_out a=9mRn2PO/+PIrVdEbaIuMPg==:117
 a=9mRn2PO/+PIrVdEbaIuMPg==:17 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=c8vfPlyRl1mTKFn8zNL0:22 a=1eZBntpQQtp-Twv6SD3W:22
 a=VwQbUJbxAAAA:8 a=CKCxWeCRAAAA:8 a=vYYQ3R5SpU4VDMxQ0R8A:9 a=QEXdDO2ut3YA:10
 a=98DSvwJP-PC3Li7B9DIO:22
X-JNJ: AAAAAAABqn7JCjHZD/PMfDN2fYCDtsc+wCtl+QDrefo4Q7/UvjZOqIyuJzLVq76snEJG+y
 w4B1YtD5q2ZWPC2m/u8S6uRaTg/csk+uL1p4qX22hKnhY5wmF++XycMgduldKyZlX+8Iiu
 m8XGfG6mpXyNKzUjICktKAZ3Iwey+Em/7LpEhMhw8spaRTV8kW5lr/0IrXRhFHtr7o4aCL
 4s/F3LK/vpetdETUB+DnYhknKvCeCo1Ip28+cohj44n73RkKPOfXXIUP20qsfmx7zWLNCR
 HXZCFogYv2KhA6hXEQCb9mZiG7pvJexeD9Qd90L4ilyYDPSI9Mp37eF3leFOxh7d86GfSo
 adDhL+RfDbDjgfLMoIwB/3AlsSCbfiNmt8+wqPP5hGxkwTc1Sa2RfLqVwmX8d82QTHgwC3
 4ygo386rowQIaHvDKyM+mAV8OjLC47EiWe6E1EIUW4Wtpu1Vw8tyqHqCZZLsW6kQyeMCcA
 fdmHI2TlvJFig1EuX+Y9x0THWhRQloGyYjyevQKSX5+oFPMg7V79n9NTcKX145ztBlmcaz
 HOXVlNIjPV4+aJKGflLq8IVXeFANMaCkyFpABd/7bGd0AaFmkclWJSh4W/2t6FgTsaiczk
 zicTSOfzAuQjX4oG5ODFj+q4cAPtCIfacqj1lNegoBpzgMtt8ogobYnHpEw6zYGGYBFLeS
 orZuHGIeHM5wyKvixvXrfDLYaBkUX22cjAYglOiZnn7+djBpDJ+e86c21wQ0blOCuLt4J2
 7y61vuepR+38jbfu299SqFNZnAWgGbjE6AMY8Gbqfh6eLkEL8eq4GzQipbZU2iExMIpipB
 5Awhnxj3AczHevk3+DoAFNYm7xsaa+XcZEDH8xHiCU6xek7p+EPSbD/7SDrE5fr/CvY=
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261212_030031_383379_FC9E2D5C 
X-CRM114-Status: UNSURE (   8.44  )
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

J700 has a Cirrus Logic CS42L83 on I2C0. The application processor
controls reset on pin 103 and receives the jack interrupt on pin 104.

Use normal tip sense. With cirrus,ts-inv set to 1 on a MacBook Neo,
removing a headset cleared both the headphone and headset microphone
jack indications. Reinserting it asserted both through the codec
interrupt. This checks the tip switch independently of ring sense.

No software supply switches are exposed. Follow James Calligeros's
M1 example and represent each required input as always on. The
physical rail sharing and voltages are unknown.

The codec allows a 2.5 us clock period. Use 375 kHz, the highest rate
available with the 24 MHz reference clock and a minimum divisor of 64.

Link: https://patchwork.kernel.org/series/1199888/
Signed-off-by: Ryan Murray <ryan@aurorasilicon.org>
---
 arch/arm64/boot/dts/apple/t8140-j700.dts | 52 ++++++++++++++++++++++++++++++++
 1 file changed, 52 insertions(+)

diff --git a/arch/arm64/boot/dts/apple/t8140-j700.dts b/arch/arm64/boot/dts/apple/t8140-j700.dts
index 8d4ecbc61..801a18e3d 100644
--- a/arch/arm64/boot/dts/apple/t8140-j700.dts
+++ b/arch/arm64/boot/dts/apple/t8140-j700.dts
@@ -10,6 +10,8 @@
 /dts-v1/;
 
 #include "t8140.dtsi"
+#include <dt-bindings/gpio/gpio.h>
+#include <dt-bindings/sound/cs42l42.h>
 
 / {
 	model = "Apple MacBook Neo (A18 Pro, 2026)";
@@ -44,6 +46,37 @@ memory@10000000000 {
 		reg = <0x100 0 0x2 0>; /* To be filled by loader */
 	};
 
+	/* The codec supply inputs have no exposed switching controls. */
+	jack_va_reg: regulator-codec-va {
+		compatible = "regulator-fixed";
+		regulator-name = "jack-va";
+		regulator-always-on;
+	};
+
+	jack_vcp_reg: regulator-codec-vcp {
+		compatible = "regulator-fixed";
+		regulator-name = "jack-vcp";
+		regulator-always-on;
+	};
+
+	jack_vd_reg: regulator-codec-vd {
+		compatible = "regulator-fixed";
+		regulator-name = "jack-vd";
+		regulator-always-on;
+	};
+
+	jack_vl_reg: regulator-codec-vl {
+		compatible = "regulator-fixed";
+		regulator-name = "jack-vl";
+		regulator-always-on;
+	};
+
+	jack_vp_reg: regulator-codec-vp {
+		compatible = "regulator-fixed";
+		regulator-name = "jack-vp";
+		regulator-always-on;
+	};
+
 	reserved-memory {
 		ranges;
 		#address-cells = <2>;
@@ -52,6 +85,25 @@ reserved-memory {
 	};
 };
 
+&i2c0 {
+	clock-frequency = <375000>;
+
+	status = "okay";
+
+	jack_codec: codec@48 {
+		compatible = "cirrus,cs42l83";
+		reg = <0x48>;
+		interrupts-extended = <&pinctrl_ap 104 IRQ_TYPE_LEVEL_LOW>;
+		reset-gpios = <&pinctrl_ap 103 GPIO_ACTIVE_HIGH>;
+		VA-supply = <&jack_va_reg>;
+		VCP-supply = <&jack_vcp_reg>;
+		VD_FILT-supply = <&jack_vd_reg>;
+		VL-supply = <&jack_vl_reg>;
+		VP-supply = <&jack_vp_reg>;
+		cirrus,ts-inv = <CS42L42_TS_INV_EN>;
+	};
+};
+
 &pinctrl_ap {
 	uart4_rx_pins: uart4-rx-pins {
 		pinmux = <APPLE_PINMUX(85, 2)>;

-- 
2.56.1


