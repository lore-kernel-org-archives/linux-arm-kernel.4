Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 27FFE606A6AF
	for <linux-arm-kernel@archiver.kernel.org>; Wed,  9 Dec 2026 19:19:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=IIFTXO+N;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LhqS9QVV
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:MIME-Version:
	Content-Transfer-Encoding:Content-Type:References:In-Reply-To:Message-ID:
	Subject:Date:Cc:To:From:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=Llictjab5f/B5nE0ERAtE6YTAJb5kfSgBdK7i4T14GU=; b=IIFTXO+NXdahaw4gASoCZOqEam
	XDvIY2LaplcKL6MIBHnCe9mqVaLRUiOh3vS7XQ/K9SIj9AKm6ZU2Wjzm/vfZ/C8qP20UUCzboh1XB
	M/4UgLESL8S/GkkjlztSl+9hPHfSsNARFJfblU9XGEhCgkpoD8JAf1EsrsyMe4R5UvdxkDwF32PhI
	COxNaHonWvAt7ek1IKQbnZPKW2kPbTmsOK7btTv6bLUhS1KlK07Hz0GC445oEicOthWkNH/zVDbUI
	zzY+h/fjo9eyELdK4gwOnnOtRDMuZpb96VSFmbQc1G6Fettx2AqxLBzMlOKe2b3Eb8IoxjmRQTil7
	scBZWK2g==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbNBm-0000000D3jb-0pPn;
	Wed, 09 Dec 2026 19:18:54 +0000
Received: from mail-lj1-x22b.google.com ([2a00:1450:4864:20::22b])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbNBc-0000000D3bX-1vXJ
	for linux-arm-kernel@lists.infradead.org;
	Wed, 09 Dec 2026 19:18:45 +0000
Received: by mail-lj1-x22b.google.com with SMTP id 38308e7fff4ca-3ae7d1ce1bfso13697491fa.1
        for <linux-arm-kernel@lists.infradead.org>; Wed, 09 Dec 2026 11:18:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796843922; x=1797448722; darn=lists.infradead.org;
        h=mime-version:content-transfer-encoding:content-type:references
         :in-reply-to:message-id:subject:date:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Llictjab5f/B5nE0ERAtE6YTAJb5kfSgBdK7i4T14GU=;
        b=LhqS9QVVyqJ/m1twk3mbZmlPPm27SDHfPOdmhWicIsG4sgnNHKQb8h73Gr6Uuzzs5O
         a+JT4/qlvAEKK3Gun/WjIs8rdpiBa3+xinFz2AXAVAMbfPqdAVGoBSmVvwBAu5844pwA
         KqdYLjBBeG1YgiItr3rXmiS7YSVS5ryBLQ2jLYx9tnmigsezcRRcZsBuetSQz0j0ir8i
         VdZaWzgvKSwMKo5QQummY+6mtXluibMmVeHjJxwkEvRFRCH7y8vKHiudQgtakg2V+jDz
         rRL4qlJ6NB6/4R8N/QveLFnGlsqJLu8hg0VUGWTehkmvbHi+CGPem+2mb9jX2pXZnUt4
         6rxQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796843922; x=1797448722;
        h=mime-version:content-transfer-encoding:content-type:references
         :in-reply-to:message-id:subject:date:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Llictjab5f/B5nE0ERAtE6YTAJb5kfSgBdK7i4T14GU=;
        b=oTTclvvmfmwcFHQNhhOiJFUPkqOzjvYyxhBHGrQWx60S+eTFKnixSbyJYlgVinyqOJ
         m3TysqGgRuP9YVdefAy9GvNNMazK2T/OgUrjUvZESEKSWZNo2M8Wzy07Ua4EIDG0ew4o
         ta5qMuqWIfqkS/0d4wCUS1YnvHz3esksadeETxY6oQQYD1i1YJSlLYQjkoXIBsbXkKXn
         0gC46RBJlS88V9PeP1ifCiGAGDf/jWiT4tBB16Tuu6zHDYQWq8NMzLYRvONVHMM/bdLv
         h477y58qFVJZto97TngdC7iGOGxVRmktUrHy5av9r5KO0NRN5+9XZgEl6imH0/uTbkoh
         qNng==
X-Forwarded-Encrypted: i=1; AL+hErGK7vZoblhkuPIGJZryMQw8ogzAtC44FkKdz04Ycp0WGj+l1Wig/3L9KvAravhfDaTF76FDxccFanEZiDjMgJ7m@lists.infradead.org
X-Gm-Message-State: AB4q+uFRPkPOPGIR+HzagUi02ZVGR2j+eMUvfVHyfDs4mkO1pV5CwuEy
	unrLgc1u/ogxpxSoZiqKQvAvPKUnTTeEOnkDN8jmHOMepTnPgv5otWs2
X-Gm-Gg: AZFdTZf2MQVMC8at+4sgJ1x97mmQa2RJ8YdfMGiOdBMMYG1rXAObnKk3Nsac8qxZlTs
	8lKmIpiLEPE4JisW0cwYGlCq7oRjWDSCQnCfJjdQMbQbJar+94Nen4wC9V8qqOOyzF3d3TEhYFU
	eL919ae2NuAzcUSBs/dSv3K3LgTNvd/OGVPi3YzDGH55oTWECemfuhnJllMXmfy1GqffzI19MUG
	RFRZWEf47G30P3ch1Q7ingx73ONVkYDumL5vC8AM1uclCC1SPmtbRZCLX7aw+2oYeIWKnxDZQCp
	Tkiwzwn0vsgggAoeHzpdpKhwrePQbIg2xr+aMA41xSYbRGfoukvHDizWnkU+cScTmreX3gszpGZ
	PHyuUil2pJ5QuSIxJ6ZCTaBU+GBXibWeH6V+6IseLLyddE5+WFJT5MScNb72rYE/GOtOzsQc9SI
	BicE8ELXT5m6UWh3DpqrpfXc3t3lAh5cBYNl7vo+JFSTWwDPY6R6SCF25CyZbMo8FOtGmbNEYdp
	rGx8PFgF7+bsVD4S1U0U7mzKT6dPuUB5lwGF+zJpWvXLEm95d+IUmfpkMgOM4k6VyFVwrJH+CKh
	dGnyzrUwjw3b01xaSJxQfCwYayH8VzhZ3q2f8KGtILYEy/RPrqZNUfc=
X-Received: by 2002:a2e:bcc2:0:b0:3b0:3f97:daf9 with SMTP id 38308e7fff4ca-3b044a6f23cmr10865361fa.29.1796843922244;
        Wed, 09 Dec 2026 11:18:42 -0800 (PST)
Received: from [127.0.1.1] (ip-024-180.users.dtel.ru. [91.210.24.180])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3b0458775cdsm5833761fa.30.2026.12.09.11.18.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 11:18:42 -0800 (PST)
From: Fil Dunsky <filipp.dunsky@gmail.com>
To: Arnd Bergmann <arnd@arndb.de>, Linus Walleij <linusw@kernel.org>,
 Krzysztof Kozlowski <krzk@kernel.org>
Cc: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>,
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
 Jiri Slaby <jirislaby@kernel.org>, Russell King <linux@armlinux.org.uk>,
 Alexandre Belloni <alexandre.belloni@bootlin.com>,
 Drew Fustini <fustini@kernel.org>, Lorenzo Pieralisi <lpieralisi@kernel.org>,
 linux-arm-kernel@lists.infradead.org, devicetree@vger.kernel.org,
 linux-kernel@vger.kernel.org, linux-serial@vger.kernel.org,
 Jason Li <jason.li@cortina-access.com>,
 Conor Dooley <conor.dooley@microchip.com>,
 Fil Dunsky <filipp.dunsky@gmail.com>,
 Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Date: Wed, 09 Dec 2026 22:16:10 +0300
Subject: [PATCH v10 05/10] ARM: debug: Add Cortina Systems CS75xx UART0 support
Message-ID: <20261209-cs75xx-platform-v10-5-157c730d7a41@gmail.com>
In-Reply-To: <20261209-cs75xx-platform-v10-0-157c730d7a41@gmail.com>
References: <20261209-cs75xx-platform-v10-0-157c730d7a41@gmail.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261209_111844_532348_5EBC2BA7 
X-CRM114-Status: GOOD (  16.39  )
X-Spam-Score: -1.1 (-)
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
X-Spam-Status: No, score=-12.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FORGED_GMAIL_RCVD,
	FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Add low-level debug output through UART0 of the Cortina Systems CS75xx
SoCs. The UART is mapped at a fixed virtual address by the generic
debug_ll_io_init(), so no platform map_io is needed.

Reviewed-by: Linus Walleij <linusw@kernel.org>
Signed-off-by: Fil Dunsky <filipp.dunsky@gmail.com>
---
 arch/arm/Kconfig.debug          | 16 ++++++++++++--
 arch/arm/include/debug/cs75xx.S | 37 +++++++++++++++++++++++++++++++++
 2 files changed, 51 insertions(+), 2 deletions(-)
 create mode 100644 arch/arm/include/debug/cs75xx.S

diff --git a/arch/arm/Kconfig.debug b/arch/arm/Kconfig.debug
index abcf14f10276..c43fe288b981 100644
--- a/arch/arm/Kconfig.debug
+++ b/arch/arm/Kconfig.debug
@@ -308,6 +308,15 @@ choice
 		  Say Y here if you want the debug print routines to direct
 		  their output to the second serial port on these devices.
 
+	config DEBUG_CS75XX_UART0
+		bool "Kernel low-level debugging messages via CS75xx UART0"
+		depends on ARCH_CORTINA_ACCESS
+		help
+		  Say Y here if you want the debug print routines to direct
+		  their output to UART0 of Cortina Systems CS75xx SoCs. This
+		  is the console port on the Securifi Almond+. The UART is
+		  expected to be set up by the bootloader.
+
 	config DEBUG_DAVINCI_DA8XX_UART1
 		bool "Kernel low-level debugging on DaVinci DA8XX using UART1"
 		depends on ARCH_DAVINCI_DA8XX
@@ -1531,6 +1540,7 @@ config DEBUG_LL_INCLUDE
 	default "debug/vt8500.S" if DEBUG_VT8500_UART0
 	default "debug/zynq.S" if DEBUG_ZYNQ_UART0 || DEBUG_ZYNQ_UART1
 	default "debug/bcm63xx.S" if DEBUG_BCM63XX_UART || DEBUG_BCMBCA
+	default "debug/cs75xx.S" if DEBUG_CS75XX_UART0
 	default "debug/digicolor.S" if DEBUG_DIGICOLOR_UA0
 	default "debug/brcmstb.S" if DEBUG_BRCMSTB_UART
 	default "mach/debug-macro.S"
@@ -1632,6 +1642,7 @@ config DEBUG_UART_PHYS
 	default 0xe8008000 if DEBUG_R7S72100_SCIF2 || DEBUG_R7S9210_SCIF2
 	default 0xe8009000 if DEBUG_R7S9210_SCIF4
 	default 0xf0000000 if DEBUG_DIGICOLOR_UA0
+	default 0xf0070110 if DEBUG_CS75XX_UART0
 	default 0xf1012000 if DEBUG_MVEBU_UART0_ALTERNATE
 	default 0xf1012100 if DEBUG_MVEBU_UART1_ALTERNATE
 	default 0xf7fc9000 if DEBUG_BERLIN_UART
@@ -1670,7 +1681,7 @@ config DEBUG_UART_PHYS
 		DEBUG_RMOBILE_SCIFA4 || \
 		DEBUG_S3C64XX_UART || \
 		DEBUG_BCM63XX_UART || DEBUG_BCMBCA || DEBUG_ASM9260_UART || \
-		DEBUG_DIGICOLOR_UA0 || \
+		DEBUG_CS75XX_UART0 || DEBUG_DIGICOLOR_UA0 || \
 		DEBUG_AT91_UART || DEBUG_STM32_UART || \
 		DEBUG_STIH41X_ASC2 || DEBUG_STIH41X_SBC_ASC1 || \
 		DEBUG_STIH418_SBC_ASC0
@@ -1708,6 +1719,7 @@ config DEBUG_UART_VIRT
 	default 0xf7000800 if DEBUG_S3C64XX_UART && DEBUG_S3C_UART2
 	default 0xf7000c00 if DEBUG_S3C64XX_UART && DEBUG_S3C_UART3
 	default 0xf7020000 if DEBUG_AT91_SAMA5D2_UART1
+	default 0xf7070110 if DEBUG_CS75XX_UART0
 	default 0xf7fc9000 if DEBUG_BERLIN_UART
 	default 0xf8007000 if DEBUG_HIP04_UART
 	default 0xf8009000 if DEBUG_VEXPRESS_UART0_CA9
@@ -1772,7 +1784,7 @@ config DEBUG_UART_VIRT
 		DEBUG_QCOM_UARTDM || \
 		DEBUG_S3C64XX_UART || \
 		DEBUG_BCM63XX_UART || DEBUG_BCMBCA || DEBUG_ASM9260_UART || \
-		DEBUG_DIGICOLOR_UA0 || \
+		DEBUG_CS75XX_UART0 || DEBUG_DIGICOLOR_UA0 || \
 		DEBUG_AT91_UART || DEBUG_STM32_UART || \
 		DEBUG_STIH41X_ASC2 || DEBUG_STIH41X_SBC_ASC1 || \
 		DEBUG_STIH418_SBC_ASC0
diff --git a/arch/arm/include/debug/cs75xx.S b/arch/arm/include/debug/cs75xx.S
new file mode 100644
index 000000000000..967821add0cb
--- /dev/null
+++ b/arch/arm/include/debug/cs75xx.S
@@ -0,0 +1,37 @@
+/* SPDX-License-Identifier: GPL-2.0-only */
+/*
+ * Debugging macro include header for the Cortina Systems CS75xx UART
+ */
+
+#define CS75XX_UART_TXDAT		0x10
+#define CS75XX_UART_INFO		0x18
+#define CS75XX_UART_INFO_TX_FULL	(1 << 2)
+#define CS75XX_UART_INFO_TX_EMPTY	(1 << 3)
+
+		.macro	addruart, rp, rv, tmp
+		ldr	\rp, =CONFIG_DEBUG_UART_PHYS
+		ldr	\rv, =CONFIG_DEBUG_UART_VIRT
+		.endm
+
+		.macro	senduart, rd, rx
+		ARM_BE8(rev \rd, \rd)
+		str	\rd, [\rx, #CS75XX_UART_TXDAT]
+		ARM_BE8(rev \rd, \rd)
+		.endm
+
+		.macro	waituartcts, rd, rx
+		.endm
+
+		.macro	waituarttxrdy, rd, rx
+1001:		ldr	\rd, [\rx, #CS75XX_UART_INFO]
+		ARM_BE8(rev \rd, \rd)
+		tst	\rd, #CS75XX_UART_INFO_TX_FULL
+		bne	1001b
+		.endm
+
+		.macro	busyuart, rd, rx
+1002:		ldr	\rd, [\rx, #CS75XX_UART_INFO]
+		ARM_BE8(rev \rd, \rd)
+		tst	\rd, #CS75XX_UART_INFO_TX_EMPTY
+		beq	1002b
+		.endm

