Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3EC77606A32F
	for <linux-arm-kernel@archiver.kernel.org>; Wed,  2 Dec 2026 10:01:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=4wYlYM3+;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=casper.20170209 header.b=dDu0nR3H;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ADJFpaYE
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=S9pGOAh78Ai4E/d02ImzTtt5nH5KDkoF88N8MNxa+2s=; b=4wYlYM3+SYtaOk
	5p79vLe0GeoQQa1GlzbVzWztcfV8cxqrDFdxf47GSSqGmXebYIF1yhUGj5yg8Q7B7TxABcv6cKhde
	9ogU5VZ+aMGBHalk9ll1sNODjhKIzdT3PJIcpY/UjWSdEx0lsmmMdfD7OuC6h4qLmJ2iNnb07Ls4s
	xxX/sbV2++Ym4KqGsaoBUlnHBcQQ3wTH08ofDlXy3B2ETUzCXgCyQCYOQO2P/SjFtnBySCe65/J5j
	wb/4ZMpYHEfcYVT5mPEj0eIIlp9rE+HCNZOAht5NIM/A8ID3PnoK0ObJJmkAYZ7Ye9NXRdyh61yQP
	eI+HQF7DJVSRH56W3Nxg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYh8M-0000000AyBr-3W7a;
	Wed, 02 Dec 2026 10:00:18 +0000
Received: from casper.infradead.org ([2001:8b0:10b:1236::1])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYh8K-0000000Ay8B-3fOy
	for linux-arm-kernel@bombadil.infradead.org;
	Wed, 02 Dec 2026 10:00:17 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=casper.20170209; h=Content-Transfer-Encoding:MIME-Version:
	References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:Sender:Reply-To:
	Content-Type:Content-ID:Content-Description;
	bh=S9pGOAh78Ai4E/d02ImzTtt5nH5KDkoF88N8MNxa+2s=; b=dDu0nR3HEWjqcg+BME+6GT2YXc
	UX7BlmtLnrlY6YcZpjQtkRyeAKGxSkoEMDGQraDLMQMPBpuhKOkt0Nmnn1bQeiNtwmxczPTUw2gw3
	zld1KeurEAYYcf4MROF+cjjQOClkOfri+lCwLTdRqa5Sy/gzx49dFSxZomKFfWftKCMVM/4gd56MW
	e18IWLsXncWcWQcWEyvkXP263l2yIEy553Ate99g/X3IsZ3bRqqGR2mtWY25Mzi+7CNll/Nea4D6L
	8eJAHcVagws8WXdMqza1T9HD2BsoWXBl00lfpcx1BFI5EKyPH513FO+JHV0QZpkO1CNsvjO/Q+hKg
	smEg9ABQ==;
Received: from mail-ej1-x636.google.com ([2a00:1450:4864:20::636])
	by casper.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYh8H-000000069cm-21lN
	for linux-arm-kernel@lists.infradead.org;
	Wed, 02 Dec 2026 10:00:15 +0000
Received: by mail-ej1-x636.google.com with SMTP id a640c23a62f3a-c4d427836e9so1681750366b.1
        for <linux-arm-kernel@lists.infradead.org>; Wed, 02 Dec 2026 02:00:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796205610; x=1796810410; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=S9pGOAh78Ai4E/d02ImzTtt5nH5KDkoF88N8MNxa+2s=;
        b=ADJFpaYEUxX97x2hVO60uk82o5h1t7zsyySaRsgWWviPmb/uYup6in17cZplV5Wnyy
         oX9KqdWF2OEssi/4394uYhXkJBnUpNzqUtHV8KaOnRSIDhTdGiplaC9qn+WNnoq0bmLw
         jmynxTI3jpXc28cwFYRjvgE8UQKs5uLB8zTAqjy249R8XINTAoNkcHnKU4QeEtKDDSPq
         xYZYQSUa/omVT0SshOIhSt1MfvCQG44yHpkMdMP9Y+O/NufrrmbmJjvh83rmGOHXuLPv
         pHhY93mrW55aOB3Y6Pru2m/konNysBNdF36wCDmuHCd9NT6mPh7j/RdiNcOWMSjrxnHu
         lX/g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796205610; x=1796810410;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=S9pGOAh78Ai4E/d02ImzTtt5nH5KDkoF88N8MNxa+2s=;
        b=Ve0DcmF0ZmZ8MibcDoK3vmbxKsSczt6wNDhgabNzQeCmW5SW4F7pOwmXTbkgaw6LMH
         lnNRra8rH0CGS0b6kcN9vymDQbuPIHBa1KJIj9qIuimQK/AmwThr6zvzOIh2y0qk5FoQ
         /r5ZLr7ijwS81biOadzzRtWlao76fjMPAucKLT8vTK//46AAezGf2vchZ6ppm//FlOZt
         2zOqkv1bnMYHj2TWkhS2i6GOjslH7mmo3j/ur4bzbuyWfKWWxBn3+Q7tVp9Q7mYRvDcj
         y91h1Xv8yJ8on2ZByyynjdfhM1F3l2b4qsb1EqRmCncuxVM5FFNPy/E27lC5tCOTx3O8
         nfpA==
X-Forwarded-Encrypted: i=1; AL+hErEw/USPJVuv0QIhq9weFg212MKfZbjoMFERxI8tnVXNhlLyfz2YweV7hespi5COOs0YPh0Pz240c6p00gbfdoKh@lists.infradead.org
X-Gm-Message-State: APuU4Z9QfpfWJ5mxwCkyFleWIWAELctR2jx3RhAlIJXgcM2hTbiWaUac
	1xkLsK/+CyW0EWEbL8nVtaAlc+SLZvdG9SKPvtoLVyT2ReHxG8WcOXta
X-Gm-Gg: AZFdTZec6Cb2fmvsB5TtiTjdIKIOn5/PzgJMkemlKNTfWAgUroRtFkpJM9VNuniCMvc
	xfAABQiUXcmXTIE68vMQWr/eNpx9HVDqgKJnmVuUP80vDUTfnGTAZ4zCEnZSyE4wLCbqjeQQWPk
	8PmQXVMAK5SteFucv9m80aAwcJMp3ADbyiVJdwB31Slvp0dQOD/RhYynUXRLADZA3/Vnb0jVibE
	khFDLblC1hSd4N8no1j3Huj7f6zj2F4TH9E82a3ZY4i0iWyG3VsXAjY81y5Ckd/6bUgpv0eWiKe
	RRINkAAd+uQ++Rp4F4Okp5JaebvKYFCRoLOfFDMxz/BokkrHgWIl/psE7kZmdhOKQa+NneqSS0I
	PqIKKfLKNIhE/iciJmo/LHEwOo3Nin4mNGWUICFOSeBFirUthByAITE4K4vdmp/5YYJrXdfZ5NV
	mXPgo3fzd/axWmU1RR+p+RZ97hJwUN4wp5HI2HU2Cf9ZI3dTK828P41gL3rgK7hgmrRtTS7VMsB
	VH2Z3vxs0RwKkRKk8wVFVG6WH6XOS1qMhgejNe4vCO/c8cXwhJKI5AHymoPRKF+pN6Dw63Bs4ec
	PqfKgjCutczEKnuWNAGQwBFHZ6ODywM55dE+526J
X-Received: by 2002:a17:906:3b04:b0:c29:3c97:c994 with SMTP id a640c23a62f3a-c513ab47f35mr2478920066b.35.1796205610104;
        Wed, 02 Dec 2026 02:00:10 -0800 (PST)
Received: from kordpc.lan ([2a13:e746:396c:c600::8f9])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c513afc6fb3sm1313240866b.62.2026.12.02.02.00.09
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 02:00:09 -0800 (PST)
From: Kordian Chmielewski <kudzo51@gmail.com>
To: Florian Fainelli <florian.fainelli@broadcom.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>
Cc: William Zhang <william.zhang@broadcom.com>,
	Anand Gore <anand.gore@broadcom.com>,
	Kursad Oney <kursad.oney@broadcom.com>,
	=?UTF-8?q?Rafa=C5=82=20Mi=C5=82ecki?= <rafal@milecki.pl>,
	bcm-kernel-feedback-list@broadcom.com,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH 2/2] arm64: dts: broadcom: bcmbca: bcm4908: Add DT for TP-Link Archer AX6000 v1
Date: Wed,  2 Dec 2026 11:00:06 +0100
Message-ID: <20261202100006.157858-3-kudzo51@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261202100006.157858-1-kudzo51@gmail.com>
References: <20261202100006.157858-1-kudzo51@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261202_100013_546927_FEE752AD 
X-CRM114-Status: GOOD (  15.58  )
X-Spam-Score: -1.9 (-)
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

The TP-Link Archer AX6000 v1 is a router based on the BCM4908, with 1 GiB
of RAM and 128 MiB of NAND. Describe its buttons, its USB ports, the four
LAN sockets on the SoC's switch, and the bootloader and firmware
partitions of its NAND.

The case numbers these LAN sockets in the opposite order to the switch
ports: socket 1 is port 3.

Port 7 of the switch is left out: the crossbar can connect it to the
SerDes, which leads to the 2.5G WAN PHY, or to the RGMII pins of the
BCM53134S, and bcm_sf2 cannot route the SerDes yet.

Signed-off-by: Kordian Chmielewski <kudzo51@gmail.com>
---
 arch/arm64/boot/dts/broadcom/bcmbca/Makefile  |   1 +
 .../bcm4908-tplink-archer-ax6000-v1.dts       | 113 ++++++++++++++++++
 2 files changed, 114 insertions(+)
 create mode 100644 arch/arm64/boot/dts/broadcom/bcmbca/bcm4908-tplink-archer-ax6000-v1.dts

diff --git a/arch/arm64/boot/dts/broadcom/bcmbca/Makefile b/arch/arm64/boot/dts/broadcom/bcmbca/Makefile
index 9a8461d91c8c..2fe00776b59f 100644
--- a/arch/arm64/boot/dts/broadcom/bcmbca/Makefile
+++ b/arch/arm64/boot/dts/broadcom/bcmbca/Makefile
@@ -5,6 +5,7 @@ dtb-$(CONFIG_ARCH_BCMBCA) += \
 				bcm4906-zyxel-ex3510b.dtb \
 				bcm4908-asus-gt-ac5300.dtb \
 				bcm4908-netgear-raxe500.dtb \
+				bcm4908-tplink-archer-ax6000-v1.dtb \
 				bcm94908.dtb \
 				bcm4912-asus-gt-ax6000.dtb \
 				bcm94912.dtb \
diff --git a/arch/arm64/boot/dts/broadcom/bcmbca/bcm4908-tplink-archer-ax6000-v1.dts b/arch/arm64/boot/dts/broadcom/bcmbca/bcm4908-tplink-archer-ax6000-v1.dts
new file mode 100644
index 000000000000..145e52e05ee4
--- /dev/null
+++ b/arch/arm64/boot/dts/broadcom/bcmbca/bcm4908-tplink-archer-ax6000-v1.dts
@@ -0,0 +1,113 @@
+// SPDX-License-Identifier: GPL-2.0-or-later OR MIT
+
+#include <dt-bindings/gpio/gpio.h>
+#include <dt-bindings/input/input.h>
+
+#include "bcm4908.dtsi"
+
+/ {
+	compatible = "tplink,archer-ax6000-v1", "brcm,bcm4908", "brcm,bcmbca";
+	model = "TP-Link Archer AX6000 v1";
+
+	memory@0 {
+		device_type = "memory";
+		reg = <0x00 0x00 0x00 0x40000000>;
+	};
+
+	gpio-keys-polled {
+		compatible = "gpio-keys-polled";
+		poll-interval = <100>;
+
+		key-led {
+			label = "LED";
+			linux,code = <KEY_LIGHTS_TOGGLE>;
+			gpios = <&gpio0 22 GPIO_ACTIVE_LOW>;
+		};
+
+		key-wps {
+			label = "WPS";
+			linux,code = <KEY_WPS_BUTTON>;
+			gpios = <&gpio0 23 GPIO_ACTIVE_LOW>;
+		};
+
+		key-restart {
+			label = "Reset";
+			linux,code = <KEY_RESTART>;
+			gpios = <&gpio0 26 GPIO_ACTIVE_LOW>;
+		};
+
+		key-wifi {
+			label = "WiFi";
+			linux,code = <KEY_RFKILL>;
+			gpios = <&gpio0 30 GPIO_ACTIVE_LOW>;
+		};
+	};
+};
+
+&usb_phy {
+	brcm,ioc = <1>;
+	brcm,ipp = <1>;
+	status = "okay";
+};
+
+&ehci {
+	status = "okay";
+};
+
+&ohci {
+	status = "okay";
+};
+
+&xhci {
+	status = "okay";
+};
+
+&ports {
+	port@0 {
+		label = "lan4";
+	};
+
+	port@1 {
+		label = "lan3";
+	};
+
+	port@2 {
+		label = "lan2";
+	};
+
+	port@3 {
+		label = "lan1";
+	};
+};
+
+&nand_controller {
+	status = "okay";
+};
+
+&nandcs {
+	nand-ecc-strength = <4>;
+	nand-ecc-step-size = <512>;
+	nand-on-flash-bbt;
+
+	partitions {
+		compatible = "brcm,bcm4908-partitions";
+		#address-cells = <1>;
+		#size-cells = <1>;
+
+		partition@0 {
+			label = "cferom";
+			reg = <0x0 0x100000>;
+			read-only;
+		};
+
+		partition@100000 {
+			compatible = "brcm,bcm4908-firmware";
+			reg = <0x100000 0x3900000>;
+		};
+
+		partition@3a00000 {
+			compatible = "brcm,bcm4908-firmware";
+			reg = <0x3a00000 0x3900000>;
+		};
+	};
+};
-- 
2.56.1


