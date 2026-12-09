Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B0E68606A338
	for <linux-arm-kernel@archiver.kernel.org>; Wed,  9 Dec 2026 15:37:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=ItWghaEQ;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=desiato.20200630 header.b=PGZGam6g;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pE8QhrDs
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=2aOV6ErW+HBB8nx7f9u9bK/ODSSEIlbm+t084jOew5Q=; b=ItWghaEQrFcZM4
	EnNWZz1Oiz5AjQSdlMk2rMx5RsMT70IH+jhWU45DHEBkS8OsnaNYKsY+HN2smBlga1JQRn1sV+VMa
	rHDtjKYgiZWDRP5LM/eVozssGvC5YcNtWMY3sGutQnTK8QPzb2zmxNo+w3m0cx4Ep53w5+FWuT3l4
	4ZKphPyRWoxdk1AyYJFvxqRxVGJLoG0c4h+JNsHgnzQAwlANB1racs6scUii9bIDQ6+E9VYWwq+cV
	GXco6xYZDwYCSjkv3qw9ok0wTtvN+oCO7+FxaACoMVrlCwVqhpO/JmXC/SziYKpkQC0PXaftya+S3
	uV4dKG1AvAQj9jQYq+Xg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbJjI-0000000CTV1-1USe;
	Wed, 09 Dec 2026 15:37:16 +0000
Received: from desiato.infradead.org ([2001:8b0:10b:1:d65d:64ff:fe57:4e05])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbJj1-0000000CTHX-2a4v
	for linux-arm-kernel@bombadil.infradead.org;
	Wed, 09 Dec 2026 15:37:00 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=desiato.20200630; h=Content-Transfer-Encoding:MIME-Version
	:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:Sender:Reply-To:
	Content-Type:Content-ID:Content-Description;
	bh=2aOV6ErW+HBB8nx7f9u9bK/ODSSEIlbm+t084jOew5Q=; b=PGZGam6gPaiXsRDtxGtJwcBSo+
	22UwhW0uo98s0OiZ938yuCk5zR2dekOZmfXhlcDQOtVirA+mt3SfV0f+p8JhwlEa+pQqRIHWwXaTy
	SNy5hKJbmv6f6cOzzKK+mHyqETDw0omX9UgdWgHY3r59KXHYM2xBm1uKGEP9lA1RTI9xzcaaEjm8g
	gNdUJkAHPdBsJ/2433itNJrnnGjf7wl2lOc4I6C7cq2D+Fzva3DWIE6I2dwhMDA8wQATlSkiHtmfA
	Q3Muk5QpRTas6F5pdTC+FBOKVf4lXlQsDsMAQ5ak0CfpQXQhu6P0tUWyfm96SdYtvoA7+2YIALs0S
	YE19VMwA==;
Received: from mail-wm1-x335.google.com ([2a00:1450:4864:20::335])
	by desiato.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbJix-00000000qLV-0q0J
	for linux-arm-kernel@lists.infradead.org;
	Wed, 09 Dec 2026 15:36:57 +0000
Received: by mail-wm1-x335.google.com with SMTP id 5b1f17b1804b1-4bb666304fdso19743645e9.0
        for <linux-arm-kernel@lists.infradead.org>; Wed, 09 Dec 2026 07:36:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796830613; x=1797435413; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=2aOV6ErW+HBB8nx7f9u9bK/ODSSEIlbm+t084jOew5Q=;
        b=pE8QhrDsReBAWI3SScizxYyYulXp/zmmW84l3IVeIZdm26fElBD0/a/fyCm3eMtECt
         2mZzeGQmePNIm0/Gp2pyHE13ZhJ+5eGaDCJkI5UomSoSiBY0I5d7knkNjb76Wal7uVB1
         b3tHBA5Bb0AVBvidoWp8divtywBwcIeSCrjjllVWxjjKKO1u7U4p0XQCnoDjknxfbaYJ
         2veggvFwPY3d8BqIWLFU5C3RBunmP5edbvaj1eFoIiHqGXFCSzQnngfiW6/y/+SfpfWS
         5bhbEiPxyPSJhWGiZhLK9fzNrBFuFF7JuP5RFk6tiFspHDOqA3/AycznqmoLSR7ofIJX
         dlkg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796830613; x=1797435413;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=2aOV6ErW+HBB8nx7f9u9bK/ODSSEIlbm+t084jOew5Q=;
        b=nBjsi0whhCKTB0bBIXWhsWjxj708ZeXua+CsStrMoun1IGnTdUgPJfHm4pdYiuLDmr
         fm/Rgu8eIWhMjCZF2dH6Auz+LDo7uGxHiQ4LeUxEcgE1GPsowGUHLRdrgHIEf1sumNG5
         wkhoxw+SQXtG2KlJ/1xOH9OlNqOoHC62EpgHDXC2yccZ4Xj/EeXHkwH1KMCe9z3b7vHS
         L2clEbAlB1wh/MSWLNYeH5ogh6WOVigzjdHmvcZa7ryKB8EzgHOtOCX2UT95PnjU8FZs
         LZfIzdupj6s3YeMbA9zb3gZjUMcYy9e9r8Sw4DUPegNsN7ipEJ0/QrowxsHIuEqYtnGA
         kIuQ==
X-Forwarded-Encrypted: i=1; AL+hErGcfYfvmcDwJe9UnXt59IjLIQA2LCS6CD/8naYpLzsurywP3nKT8ob2VCeK68e7IDUT/X6jI2edLdauvdtLdf9c@lists.infradead.org
X-Gm-Message-State: APuU4Z9gN+ARG9WCOYjMHif2o0c9I41T1TDVsD/8GzjDUvQ1HHeYyUlu
	rk8UAA/oe6RrU0awxgbTKMC+nJogSEIso6PM0HqlZ0rnKEuk3RwvfGDu
X-Gm-Gg: AZFdTZcMmajODTt1+vEn6sHrTnGUstKxsyFsSr8lBLPw5JXaK3pHc3t8cm1Epkz+Kph
	A7arpke1b3PCACcTt71ycB8ex9nQNKI4Hc5Xqerseg4x9XQFJZF561Yd/vVQVX/mmUAi1G43L0a
	QbCT8hd7ghJdhcXG9sdoI+qRD2K53UfSz70DPtuHAHF1GKxdr4Aa0owp1kZMan7mFUcCEDBPKYA
	0KLvvHPYWAgfyY0k+SVOalU9JDaM1mE87Op1+GIuCPl3Nk3Hft3I9IspyExXoDtoBKZNkNHhagu
	r0j8e6IXCIIQspdY+eMF2r/s6X5v3k8kEKzrtLO1pIz8aRRiqgoO0gGyozBsMTxGwq2oDYjy9eg
	W4jJ9FEJDWK57DN6wS1i/VfdePmsnn/SNhbS7Z1neDav7BS+vfqskcA/XqEMUcO7lJrhYU06Tnq
	6cwJTRwzJUttcP/9phBzha3Zq+88lR/GUUvwANdG7rbFe+uzSpA+RgA9lX4YKUaH61FbLbOSQAk
	o/+gIHerazbFw8Lj5EcLtEhYh7DSSG8MZ5hrI0HTpbk5AvpSSj5jjUME+Uq83dOo2S2BC4HQTOZ
	pFRMaqG6qBlVS2w8hg5WHnI1A7V28wmhgomqzhEmqL+aopCgttBvz19aliIUW0RevPFEOfTwInu
	Lk6FppqI8DxQ7QOLDoztmiA7133tvI3N6MU1JOX424LFLvjaC4HppdoTPM5gBaxLlV4M6tkTD/6
	M89JD+aQtohQfd
X-Received: by 2002:a05:600c:540e:b0:4a2:1960:6fa with SMTP id 5b1f17b1804b1-4bc0ed0dd8amr52495045e9.4.1796830612964;
        Wed, 09 Dec 2026 07:36:52 -0800 (PST)
Received: from cypher.home.roving-it.com ([2001:8b0:fb11:0:3889:86e0:d449:e2e1])
        by smtp.googlemail.com with ESMTPSA id 5b1f17b1804b1-4bc0f2468cfsm55783625e9.5.2026.12.09.07.36.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 07:36:52 -0800 (PST)
From: Peter Robinson <pbrobinson@gmail.com>
To: Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Florian Fainelli <florian.fainelli@broadcom.com>,
	Broadcom internal kernel review list <bcm-kernel-feedback-list@broadcom.com>,
	Andrea della Porta <andrea.porta@suse.com>,
	Stefan Wahren <wahrenst@gmx.net>,
	Gregor Herburger <gregor.herburger@linutronix.de>,
	=?UTF-8?q?Ma=C3=ADra=20Canal?= <mcanal@igalia.com>,
	devicetree@vger.kernel.org,
	linux-rpi-kernel@lists.infradead.org,
	linux-arm-kernel@lists.infradead.org,
	Dave Stevenson <dave.stevenson@raspberrypi.com>,
	Phil Elwell <phil@raspberrypi.com>
Cc: Peter Robinson <pbrobinson@gmail.com>
Subject: [PATCH 4/7] arm64: dts: broadcom: Describe the D0 stepping by default
Date: Wed,  9 Dec 2026 15:36:24 +0000
Message-ID: <20261209153639.727669-5-pbrobinson@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261209153639.727669-1-pbrobinson@gmail.com>
References: <20261209153639.727669-1-pbrobinson@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261209_153655_347436_A11E0B81 
X-CRM114-Status: GOOD (  16.76  )
X-Spam-Score: -0.2 (/)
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
X-Spam-Status: No, score=-16.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The bcm2712.dtsi describes the C1 stepping of the SoC and the differences
of the D0 stepping are applied as overrides by bcm2712-d-rpi-5-b.dts,
the C1 stepping is only found on model 5B rev 1.0 boards, with later
revs, the 500 devices, and the CM5 all containing the D0 rev of the SoC.
To make the dtbs more straight forward flip the description and put all
the C1 specifics into the original bcm2712-rpi-5-b.dts so we don't have
to keep overriding the now more common D1 stepping for the newer
5B/500/CM5 boards.

There's no functional change, the generated .dtb files are the same.

Signed-off-by: Peter Robinson <pbrobinson@gmail.com>
---
 .../boot/dts/broadcom/bcm2712-d-rpi-5-b.dts   | 18 +----------------
 .../boot/dts/broadcom/bcm2712-rpi-5-b.dts     | 20 +++++++++++++++++++
 arch/arm64/boot/dts/broadcom/bcm2712.dtsi     | 20 ++++++++++++-------
 3 files changed, 34 insertions(+), 24 deletions(-)

diff --git a/arch/arm64/boot/dts/broadcom/bcm2712-d-rpi-5-b.dts b/arch/arm64/boot/dts/broadcom/bcm2712-d-rpi-5-b.dts
index ae4b7c587dbc5..3f8955560c82b 100644
--- a/arch/arm64/boot/dts/broadcom/bcm2712-d-rpi-5-b.dts
+++ b/arch/arm64/boot/dts/broadcom/bcm2712-d-rpi-5-b.dts
@@ -1,7 +1,7 @@
 // SPDX-License-Identifier: (GPL-2.0 OR MIT)
 /dts-v1/;
 
-#include "bcm2712-rpi-5-b.dts"
+#include "bcm2712-rpi-5-b.dtsi"
 
 / {
 	compatible = "raspberrypi,5-model-b-d0", "brcm,bcm2712-d0";
@@ -9,8 +9,6 @@ / {
 };
 
 &gio_aon {
-	brcm,gpio-bank-widths = <15 6>;
-
 	gpio-line-names =
 		"RP1_SDA", // AON_GPIO_00
 		"RP1_SCL", // AON_GPIO_01
@@ -40,17 +38,3 @@ &gio_aon {
 		"PMIC_SCL", // AON_SGPIO_04
 		"PMIC_SDA"; // AON_SGPIO_05
 };
-
-&pinctrl {
-	compatible = "brcm,bcm2712d0-pinctrl";
-	reg = <0x7d504100 0x20>;
-};
-
-&pinctrl_aon {
-	compatible = "brcm,bcm2712d0-aon-pinctrl";
-	reg = <0x7d510700 0x1c>;
-};
-
-&uart10 {
-	interrupts = <GIC_SPI 120 IRQ_TYPE_LEVEL_HIGH>;
-};
diff --git a/arch/arm64/boot/dts/broadcom/bcm2712-rpi-5-b.dts b/arch/arm64/boot/dts/broadcom/bcm2712-rpi-5-b.dts
index bb06c5ffc823a..344b7bfe331d0 100644
--- a/arch/arm64/boot/dts/broadcom/bcm2712-rpi-5-b.dts
+++ b/arch/arm64/boot/dts/broadcom/bcm2712-rpi-5-b.dts
@@ -7,3 +7,23 @@ / {
 	compatible = "raspberrypi,5-model-b", "brcm,bcm2712";
 	model = "Raspberry Pi 5";
 };
+
+/* The remainder of this file undoes the BCM2712 D0 stepping defaults */
+
+&gio_aon {
+	brcm,gpio-bank-widths = <17 6>;
+};
+
+&pinctrl {
+	compatible = "brcm,bcm2712c0-pinctrl";
+	reg = <0x7d504100 0x30>;
+};
+
+&pinctrl_aon {
+	compatible = "brcm,bcm2712c0-aon-pinctrl";
+	reg = <0x7d510700 0x20>;
+};
+
+&uart10 {
+	interrupts = <GIC_SPI 121 IRQ_TYPE_LEVEL_HIGH>;
+};
diff --git a/arch/arm64/boot/dts/broadcom/bcm2712.dtsi b/arch/arm64/boot/dts/broadcom/bcm2712.dtsi
index edae2f3584a8d..29f68ed22d1fd 100644
--- a/arch/arm64/boot/dts/broadcom/bcm2712.dtsi
+++ b/arch/arm64/boot/dts/broadcom/bcm2712.dtsi
@@ -2,8 +2,14 @@
 #include <dt-bindings/interrupt-controller/arm-gic.h>
 #include <dt-bindings/soc/bcm2835-pm.h>
 
+/*
+ * This file describes the D0 stepping of the BCM2712, which is the one found
+ * on the vast majority of boards. Boards using the earlier C1 stepping have to
+ * override the few nodes that differ.
+ */
+
 / {
-	compatible = "brcm,bcm2712";
+	compatible = "brcm,bcm2712-d0";
 
 	#address-cells = <2>;
 	#size-cells = <2>;
@@ -260,7 +266,7 @@ mailbox: mailbox@7c013880 {
 		uart10: serial@7d001000 {
 			compatible = "arm,pl011", "arm,primecell";
 			reg = <0x7d001000 0x200>;
-			interrupts = <GIC_SPI 121 IRQ_TYPE_LEVEL_HIGH>;
+			interrupts = <GIC_SPI 120 IRQ_TYPE_LEVEL_HIGH>;
 			clocks = <&clk_uart>, <&clk_vpu>;
 			clock-names = "uartclk", "apb_pclk";
 			arm,primecell-periphid = <0x00341011>;
@@ -277,8 +283,8 @@ pm: watchdog@7d200000 {
 		};
 
 		pinctrl: pinctrl@7d504100 {
-			compatible = "brcm,bcm2712c0-pinctrl";
-			reg = <0x7d504100 0x30>;
+			compatible = "brcm,bcm2712d0-pinctrl";
+			reg = <0x7d504100 0x20>;
 		};
 
 		gio: gpio@7d508500 {
@@ -305,8 +311,8 @@ uarta: serial@7d50c000 {
 		};
 
 		pinctrl_aon: pinctrl@7d510700 {
-			compatible = "brcm,bcm2712c0-aon-pinctrl";
-			reg = <0x7d510700 0x20>;
+			compatible = "brcm,bcm2712d0-aon-pinctrl";
+			reg = <0x7d510700 0x1c>;
 		};
 
 		random: rng@7d208000 {
@@ -328,7 +334,7 @@ gio_aon: gpio@7d517c00 {
 			reg = <0x7d517c00 0x40>;
 			gpio-controller;
 			#gpio-cells = <2>;
-			brcm,gpio-bank-widths = <17 6>;
+			brcm,gpio-bank-widths = <15 6>;
 			/* The lack of 'interrupt-controller' property here is intended:
 			 * don't use GIO_AON as an interrupt controller because it will
 			 * clash with the firmware monitoring the PMIC interrupt via the VPU.
-- 
2.56.1


