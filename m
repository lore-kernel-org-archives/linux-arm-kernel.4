Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 89045606A324
	for <linux-arm-kernel@archiver.kernel.org>; Tue, 15 Dec 2026 22:47:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=zcLooxZ7;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lHIQ9vQp
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=TIZnDApWB/WjUaz7HFih1BtYmaozumUlYxwZa58QUWc=; b=zcLooxZ7nW4J1s
	cjL6jHb6Kn/xMx9kVVuuma6WNQUtcqHHk0J1ja1p3w8yXjVrVx2BX/eKNZ5mfvKhn6W7+VUytt65o
	yUcmGg6Imjqz9/nTTmAPXFJyM9wnAkV8/PD1S8mrumvNVhFDB5sD/gvPExZKsFrf+ajM/hlhg1hcs
	DuW2KIJmB+XClUf+y/y3MPOB/2KkKSLtnrykf3wdd6KnzpSbhJFZmKMTeJzGcoCMDzpQQHGV6Y93v
	4cf3JeJrH3S1iQWvaZzZnoocKMRnXagZo3NJDmV0/N22BlXZF6ayhVFDDfgqmdo7k4A0mMsWzzI/u
	xBXql+gaGZGPkWpLFMWQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdbJI-0000000BlCY-1tXA;
	Tue, 15 Dec 2026 22:47:52 +0000
Received: from mail-wr1-x434.google.com ([2a00:1450:4864:20::434])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdbJD-0000000BlAD-2hBU
	for linux-arm-kernel@lists.infradead.org;
	Tue, 15 Dec 2026 22:47:49 +0000
Received: by mail-wr1-x434.google.com with SMTP id ffacd0b85a97d-4cf418d85bbso820845f8f.2
        for <linux-arm-kernel@lists.infradead.org>; Tue, 15 Dec 2026 14:47:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797374866; x=1797979666; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=TIZnDApWB/WjUaz7HFih1BtYmaozumUlYxwZa58QUWc=;
        b=lHIQ9vQp7ATsaJw4kF70CroA36VJ1ucHw5H80Q6IhGESZg/t/e7YiO++QZIzxdi2JM
         BhkrrHLzY9gEjXn6fQk96jxJfjRmQA4QqpMVWdAbiWDg5kQVMslJXJ8AUyfbCGbC97+z
         +A4NTUAFcwZZxc4dEcyowy08/CGLuOARvcAcwY7m5qne2JUWYqqXf94u2Idy9sECVoDg
         /A738SsnLHo4hMHKTE4ID60mwH+ScEax0JDZKq2dQV5kdcYzqzaiIOa3NHLRYOCx7MDg
         d5mefsNgp/RdjR1z4kXzhTP2yONiIzZQMAqao5MJWwB2WLFRjFk7C0hfZNxGTyiY/beq
         xapg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797374866; x=1797979666;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=TIZnDApWB/WjUaz7HFih1BtYmaozumUlYxwZa58QUWc=;
        b=zRE7hDNQ8d/w4ibF6UUrp8d+VsxJKU9lr87u1ZCgz4sAID7jzsWAxgRX2Fqco2gfB9
         uxud5KPrL1I2adAaEzTdnNd5+SWYF9lS9lvOsiqEtVF6K1MsBrtoE1ME0/Kto+Xwf2yx
         FbS1Uph4iTJcTd/osQK//5KwXVDY8uSBAkelD06jmP2MDVedsIFCwJLJbcbVP/p9T31a
         KlE4TDvmuvp9RLyxZr133THp0Ff9Fs2sfnYs8PRFjbk94OPwiJncMA7rpklLCeMTXv6d
         ZHMdGoKrWoZM1uufecou0peV7DkjVQmGJCVXr/iM5Vq74BDYWyhZf3+12bW65OEs7s9F
         t2Nw==
X-Gm-Message-State: AB4q+uG8INym7M0ekF4xkjUCROiD+U6wLI/Q27uQFgP7MYGNQCRn6iY2
	ZXUyDwt2VoUA8/O6KSp2895k7aVH0xxB8twAfWdARV7RrXqDm3i/Qg4PC+bcOjdR
X-Gm-Gg: AZFdTZdIhyLy7a4hLohhSM/7tdUdcb1yxER+XiEtvTfynzPyvt82INcDoGvFKwef+39
	KIZw55XO6Bd/lnjg1KbO//IHMfPAp88I4MA8Vsj5LacZ+tZngju9Rc4edsrx6ReQhlQh2FxRQSt
	RbpL+u+b4PHbz4SqDmVNCiSG66phvxwnZy7G62KqegC1nVS3mirXj1MvPI/vvdRtTvkBl+qnJLN
	LDY0v6H/1RGkjJ4DO+f7GvCp85liMwSVzP9QGtgL4q0ceg2eY9XXAYLcWwbBXSLmshgi5kjMae5
	s7ItMSFMVdmcJPd6ZhdS+Sh713dqgla1Zx8/UjIURUoN8xesXfMc5AVT48FiquL+OfqnPgvNaHR
	F+IAOZCX2fcuiLPwLdrQEUBM2Di9Id4Ock5ezgk49VlYF6E4vfyV2UHdAHvHQkGi09xTdA4SZKb
	YFp9aUER1uzV6oKSE1K2ZmCO1zMpb12E9thOLYrvD8EQhYsltS8lcRlHpxW2SZkcgIiDv1kHFlo
	S2E/D7Eqi4Nqz3x/4LUlXyDUnVNcc0VXmRtbsSFPEJSmg3bwZJ5XNoblgwX7h2NrpC681sDdV5h
	taBZvh+WFz/GnfkMX1Z0LQeCoQ==
X-Received: by 2002:a05:6000:24ca:b0:4c3:c220:c1a0 with SMTP id ffacd0b85a97d-4ea5d095dd4mr1204855f8f.56.1797374865832;
        Tue, 15 Dec 2026 14:47:45 -0800 (PST)
Received: from localhost ([2a02:8071:50c4:c600:c50d:f66:cf58:3d8d])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5ccc00b5sm1386491f8f.59.2026.12.15.14.47.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 14:47:45 -0800 (PST)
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
	Ray Jui <ray.jui@broadcom.com>,
	Scott Branden <scott.branden@broadcom.com>,
	Russell King <linux@armlinux.org.uk>,
	Lorenzo Pieralisi <lpieralisi@kernel.org>,
	bcm-kernel-feedback-list@broadcom.com,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Wadim Mueller <wafgo01@gmail.com>
Subject: [PATCH v5 3/3] ARM: dts: broadcom: Add ASUS RT-AX56U
Date: Tue, 15 Dec 2026 23:47:38 +0100
Message-ID: <20261215224738.191955-4-wafgo01@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261215224738.191955-1-wafgo01@gmail.com>
References: <20261215224738.191955-1-wafgo01@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261215_144747_803693_2BF75C90 
X-CRM114-Status: GOOD (  17.19  )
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

CFE loads and starts the PMC firmware at 0x4000000, so this memory is
reserved.

Signed-off-by: Wadim Mueller <wafgo01@gmail.com>
---
 arch/arm/boot/dts/broadcom/Makefile           |   1 +
 .../dts/broadcom/bcm6755-asus-rt-ax56u.dts    | 150 ++++++++++++++++++
 2 files changed, 151 insertions(+)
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
index 000000000000..329b79bbcb1c
--- /dev/null
+++ b/arch/arm/boot/dts/broadcom/bcm6755-asus-rt-ax56u.dts
@@ -0,0 +1,150 @@
+// SPDX-License-Identifier: (GPL-2.0+ OR MIT)
+/*
+ * ASUS RT-AX56U (BCM6755, BCM47622 family)
+ *
+ * Author: Wadim Mueller <wafgo01@gmail.com>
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
+	compatible = "asus,rt-ax56u", "brcm,bcm6755", "brcm,bcmbca";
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
+
+		/* PMC firmware, loaded and started by CFE */
+		pmc-firmware@4000000 {
+			reg = <0x04000000 0x00100000>;
+			no-map;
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


