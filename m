Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 27534606A32D
	for <linux-arm-kernel@archiver.kernel.org>; Wed,  9 Dec 2026 08:08:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=TOexUhfS;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=R69AHV5U
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=ydHnN+rFPsjrkr9x3hUSKj6RCM7Fh2N8PSMDiGftrnw=; b=TOexUhfST5Nv1I
	CIk01dklG2Q4vJvYiUtHM0ufcLyiL6p09TwAEq4QiEIFbQEv2bWXVOPIkcb4F5yrU17s5m4K4UfVT
	bI6unU6Ul7MOyaI5c/m6tNJ3pH3e5BMdtAwggADEHDekDGh0tpB5Hy4ftmGyfJP4jH/UyPefgM0ry
	zSlumIY9leBXwWvnN0Ywhg7ZEGwbp1KcrxjMK8wEN0ris51iAtjd9+KKT/MwmltpkE6oA9fYNHOcA
	9Of7XCFUqxMJsquXMonawkHqzqYEwpfurxvBtneFo+HbRYRtpZ4PPivGGgdHznnKUHz5K6mCbDjQn
	YcwZL0/CncYV0GUR4x1A==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbCiP-0000000BAnT-3Pv7;
	Wed, 09 Dec 2026 08:07:53 +0000
Received: from mail-ed1-x536.google.com ([2a00:1450:4864:20::536])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbChI-0000000BAZF-0Ve7
	for linux-arm-kernel@lists.infradead.org;
	Wed, 09 Dec 2026 08:06:45 +0000
Received: by mail-ed1-x536.google.com with SMTP id 4fb4d7f45d1cf-6bcbb79c939so628936a12.2
        for <linux-arm-kernel@lists.infradead.org>; Wed, 09 Dec 2026 00:06:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796803596; x=1797408396; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ydHnN+rFPsjrkr9x3hUSKj6RCM7Fh2N8PSMDiGftrnw=;
        b=R69AHV5UEnLSKapDNBkREvQUpn6l898+kn8LvbMpSXVDYI16uxVYurhNHZacM8V3XV
         iy7uBdMm0EjhOEuo5Cv1KMCRWePq6YwA+NLjc3C1hUOm16pGqXVn0c+syFzkm1EyFOPX
         JdkDVJXqzc0ZLIWIwSqy+H5yZK2pbPuGMsRByLv429KOEDcQvPMTskYCss76R5RZioJn
         fQpUWewyl5n0lOqNxhmIMdTQgeytDa09bheOyIJC90b88qeXiCSs1nljPDeehNBh6dF8
         0BxW69PcgoyunxBpvsEtT8YJbMvtKJYiYaAh2zt2clkhT738z7wUBieklcPSTZTDAcV5
         ZKFQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796803596; x=1797408396;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ydHnN+rFPsjrkr9x3hUSKj6RCM7Fh2N8PSMDiGftrnw=;
        b=kawqNiqonnaEj5iEc59DOKnBsfeFkRS+K1cOXHmjGS82UfqGYiEdpVTJvfmwWXWOtm
         NQtTijGW3QUaGr/reHynrsT+L86SlDkOd8N6WfX5sT5W5/gAbOtqacV/Z7nVVgAIpkZa
         mRvAREQzeKSiICmcYNWvUU1tPwjwo+AaMos2mc8U2lncYAIIZkfcRTyDV80AaFyxzsmQ
         XzbD9okDkNLm8xaJGnppvwJYfWl4sSMpiE8B0Gj9gxZyXuL9wtPq85GGXoalugmIQD3L
         pJynFuBSxZYQnrpSyl/8iWSB4lvRC1e0AjIarwkHVwNVJxdwOVnLdPYh8Ve4Yrz78GQi
         IN+w==
X-Gm-Message-State: AB4q+uGc7YdV2uh4GoBUDZV8sO/9Qv++DnBc/1gEwvP637MV7qUrVz0E
	rVSEkJI8co/LqcJn6h7IC08pVzMGdkvmixHz0idWu3SZJG/B2fLtxOdaSilgn0Cu
X-Gm-Gg: AZFdTZcywwv/gByS2MCw6kmWMiB0YmZwwzBwjtd41zMH0RVUYAWOR6QyVaSZA7BzVyU
	v0b/NiqCBefe1eUoVq2lVXIkRJHyQtqYfDh/330FVwe2qdyCsDQPV1ycQ5Jt7i/ROCbdkW23g1A
	fGIMFtzOHQx2RrB01hRzMxWwPhQGc22WtFoOWOIXzQZj3mo9eUQdTsBki218VzyiOPMyBlPCCel
	dWgu3tyfbMjS4QwdUXevx1V4leuwCOKbTTNoLinkeyiEt9QiBGqbKokNRM7/Jv0Yi3O/6ftWFfx
	0ULmfuHJd7p1wlK441o73v7gmWVjkGTaoi2kWI94TvusILQ2qW1fAJEjaJYuiUpmhAGwhmziF/1
	/Q7GvQOu1tEfSWUD8inefX+CAVrAYOEIm29Ow3/pvT0tbRdhEgTh7B/ysjCFk71R5ShBCt6qqpk
	MjS7eNF0puNJN5ESGDigiDMehMAFrJEsDo+suLWdcr9lLBTY9puA9Mh7A2FvZvWXNZmINp81Mt5
	La3mI68Ipk09OkK6zT7DS3BRIMs1mbJisWV4xDEjjbn8StxhjuR4w/UsmSM6g/c3cXiUbXPfUHS
	GN81pb6PfMb5KTg617xH0VwZe1lwMpsdO70ikdsT8hkDFiuO
X-Received: by 2002:a05:6402:2108:b0:6b6:4dcd:967e with SMTP id 4fb4d7f45d1cf-6be65e57e7cmr891247a12.20.1796803595926;
        Wed, 09 Dec 2026 00:06:35 -0800 (PST)
Received: from localhost ([2a02:8071:50c4:c600:bfe9:2afd:b7e0:2df])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6be65e250cdsm483755a12.4.2026.12.09.00.06.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 00:06:35 -0800 (PST)
From: Wadim Mueller <wafgo01@gmail.com>
To: linux-arm-kernel@lists.infradead.org,
	Florian Fainelli <florian.fainelli@broadcom.com>,
	William Zhang <william.zhang@broadcom.com>,
	Anand Gore <anand.gore@broadcom.com>,
	Kursad Oney <kursad.oney@broadcom.com>,
	=?UTF-8?q?Rafa=C5=82=20Mi=C5=82ecki?= <rafal@milecki.pl>
Cc: Linus Walleij <linusw@kernel.org>,
	Jie Feng <hjf3108@gmail.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Lee Jones <lee@kernel.org>,
	Ray Jui <ray.jui@broadcom.com>,
	Scott Branden <scott.branden@broadcom.com>,
	Russell King <linux@armlinux.org.uk>,
	Lorenzo Pieralisi <lpieralisi@kernel.org>,
	bcm-kernel-feedback-list@broadcom.com,
	devicetree@vger.kernel.org,
	mfd@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	Wadim Mueller <wafgo01@gmail.com>
Subject: [PATCH v3 4/4] ARM: dts: broadcom: Add ASUS RT-AX56U
Date: Wed,  9 Dec 2026 09:06:29 +0100
Message-ID: <20261209080629.24676-5-wafgo01@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261209080629.24676-1-wafgo01@gmail.com>
References: <20261209080629.24676-1-wafgo01@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261209_000644_231683_A691A7CB 
X-CRM114-Status: GOOD (  16.24  )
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
X-Spam-Status: No, score=-16.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

BCM6755, 512 MiB RAM, 256 MiB NAND, CFE bootloader.

Working: serial, 4 CPUs, watchdog, reboot and NAND (read-only, stock
layout). The base MAC address in the CFE NVRAM is described as an NVMEM
cell for the Ethernet controller, which will be added together with its
binding.

Signed-off-by: Wadim Mueller <wafgo01@gmail.com>
---
 arch/arm/boot/dts/broadcom/Makefile           |   1 +
 .../dts/broadcom/bcm6755-asus-rt-ax56u.dts    | 143 ++++++++++++++++++
 2 files changed, 144 insertions(+)
 create mode 100644 arch/arm/boot/dts/broadcom/bcm6755-asus-rt-ax56u.dts

diff --git a/arch/arm/boot/dts/broadcom/Makefile b/arch/arm/boot/dts/broadcom/Makefile
index 2552e11b5e31..84e5d0d049cb 100644
--- a/arch/arm/boot/dts/broadcom/Makefile
+++ b/arch/arm/boot/dts/broadcom/Makefile
@@ -38,6 +38,7 @@ dtb-$(CONFIG_ARCH_BCM2835) += \
 	bcm2835-rpi-zero.dtb \
 	bcm2835-rpi-zero-w.dtb
 dtb-$(CONFIG_ARCH_BCMBCA) += \
+	bcm6755-asus-rt-ax56u.dtb \
 	bcm6846-genexis-xg6846b.dtb \
 	bcm947622.dtb \
 	bcm963138.dtb \
diff --git a/arch/arm/boot/dts/broadcom/bcm6755-asus-rt-ax56u.dts b/arch/arm/boot/dts/broadcom/bcm6755-asus-rt-ax56u.dts
new file mode 100644
index 000000000000..23e2788be939
--- /dev/null
+++ b/arch/arm/boot/dts/broadcom/bcm6755-asus-rt-ax56u.dts
@@ -0,0 +1,143 @@
+// SPDX-License-Identifier: (GPL-2.0+ OR MIT)
+/*
+ * ASUS RT-AX56U (BCM6755, BCM47622 family)
+ *
+ * Stock CFE has no PSCI, so the SoC uses brcm,bca-smp for the secondary CPUs.
+ */
+
+/dts-v1/;
+
+#include "bcm47622.dtsi"
+
+/ {
+	model = "ASUS RT-AX56U";
+	compatible = "asus,rt-ax56u", "brcm,bcm6755", "brcm,bcm47622",
+		     "brcm,bcmbca";
+
+	aliases {
+		serial0 = &uart0;
+	};
+
+	chosen {
+		stdout-path = "serial0:115200n8";
+	};
+
+	memory@0 {
+		device_type = "memory";
+		reg = <0x0 0x20000000>;
+	};
+
+	reserved-memory {
+		#address-cells = <1>;
+		#size-cells = <1>;
+		ranges;
+
+		/* CFE holding pen for the secondary CPUs */
+		secondary-boot@0 {
+			reg = <0x00000000 0x00008000>;
+		};
+	};
+};
+
+&{/psci} {
+	status = "disabled";
+};
+
+&CA7_0 {
+	enable-method = "brcm,bca-smp";
+};
+
+&CA7_1 {
+	enable-method = "brcm,bca-smp";
+	cpu-release-addr = <0xff800568>;
+};
+
+&CA7_2 {
+	enable-method = "brcm,bca-smp";
+	cpu-release-addr = <0xff800568>;
+};
+
+&CA7_3 {
+	enable-method = "brcm,bca-smp";
+	cpu-release-addr = <0xff800568>;
+};
+
+&uart0 {
+	status = "okay";
+};
+
+&mdio {
+	status = "okay";
+
+	wan_phy: ethernet-phy@8 {
+		reg = <8>;
+	};
+};
+
+&nand_controller {
+	brcm,wp-not-connected;
+	status = "okay";
+};
+
+&nandcs {
+	brcm,nand-ecc-use-strap;
+
+	/* stock layout */
+	partitions {
+		compatible = "fixed-partitions";
+		#address-cells = <1>;
+		#size-cells = <1>;
+
+		partition@0 {
+			label = "cferom";
+			reg = <0x0 0x100000>;
+			read-only;
+
+			nvmem-layout {
+				compatible = "fixed-layout";
+				#address-cells = <1>;
+				#size-cells = <1>;
+
+				base_mac_addr: mac@106a0 {
+					reg = <0x106a0 0x6>;
+				};
+			};
+		};
+
+		partition@100000 {
+			label = "image";
+			reg = <0x100000 0x5f00000>;
+			read-only;
+		};
+
+		partition@6000000 {
+			label = "image_update";
+			reg = <0x6000000 0x5f00000>;
+			read-only;
+		};
+
+		partition@bf00000 {
+			label = "misc1";
+			reg = <0xbf00000 0x800000>;
+			read-only;
+		};
+
+		partition@c700000 {
+			label = "misc2";
+			reg = <0xc700000 0x2f00000>;
+			read-only;
+		};
+
+		partition@f600000 {
+			label = "misc3";
+			reg = <0xf600000 0x100000>;
+			read-only;
+		};
+
+		partition@f700000 {
+			label = "data";
+			reg = <0xf700000 0x800000>;
+			read-only;
+		};
+	};
+};
-- 
2.56.1


