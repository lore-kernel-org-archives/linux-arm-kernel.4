Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A4BDF606A326
	for <linux-arm-kernel@archiver.kernel.org>; Sun,  6 Dec 2026 19:35:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=INqg+Wc0;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fWYcUSfa
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=830a62MbN2fmsR/LyuqPjtnnTMPY5IhHeb7RbYPZoWU=; b=INqg+Wc0R+eDFG
	0jrHw8qd6XfTH3z3WCEGEpt/TRqby+ehhb8i6Vv61Yx0Plrt7Tr3qAlQkRfEKM3pkrToSQR+Vgtea
	iWba6hQKFswbOcDnIOyatbciJNpH1uylh3LZ5o4uHAX0lfdz7A2RBAovt3b9PfLg6nD95O07kQJ0p
	KmKtipQJytrcXP5BbtUH96yL2vbok66FOMWfom3i1KxQXaF6jpXgYrLDls0/M8W0QJuOd5m4gNN55
	I+tVLOHL0T4ND43+HKg2Dfi5P8mmBeFZcjgZn1vS+lKEUbmnBFNO6t2eIM+Prw9XvmK3TeW0Q5Sp1
	BZdwYBcuPg3061YHs+lg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaI1P-000000040Mv-2PQD;
	Sun, 06 Dec 2026 19:35:43 +0000
Received: from mail-wr1-x430.google.com ([2a00:1450:4864:20::430])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaI1N-000000040JP-02N7
	for linux-arm-kernel@lists.infradead.org;
	Sun, 06 Dec 2026 19:35:42 +0000
Received: by mail-wr1-x430.google.com with SMTP id ffacd0b85a97d-490d59c3edaso1664846f8f.1
        for <linux-arm-kernel@lists.infradead.org>; Sun, 06 Dec 2026 11:35:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796585739; x=1797190539; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=830a62MbN2fmsR/LyuqPjtnnTMPY5IhHeb7RbYPZoWU=;
        b=fWYcUSfax6wOc42RWD+dYnIJ72oJ+buQAsM2pMHJ9PCaeTeQfAtYaDdjg9xTCntZ6d
         1eQyib0PxnyIFwT3H557nj5aOl4ABm+IzX6NQyg9Pchrpk04D3KEtMfgXh5CKyVnkW4Z
         Ybgw/TwqEpoVblpJvzg4DtTXpeqlQ1bfh/k+gBglRp3uwjZrGpFqtipM9tdUFvnCNkIW
         kiWBRUIjbJxtbQ2fvPbE20TySoi28LO8SiPXisC77kCAhc7GVUjtb/JA0EHp9TYL2uVm
         WebFeKYZYaxJd8+uoK2AxIibweut1SZkjViep06NDpKrXej3rHK6Wp5p4ou9xypwAY4N
         KRsQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796585739; x=1797190539;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=830a62MbN2fmsR/LyuqPjtnnTMPY5IhHeb7RbYPZoWU=;
        b=Ea6eKA17gvGHaRND6IooKIlCdBX8w8qmGTcqKdvJnNvhVilzQ7W+UF8JiR1TFp5F6+
         DGi4hncR3j5hoKS/Wugt+h9wm4/r8votdTtR41Sf1n6gie5vA5b0lfuEWH+CPe05JRFc
         lGB0EKiZtQoFv077EmPtCzsgsREwo9mL6BmZAaUC5UMv0CG2vH++3xzs0NA8AF0qvxwZ
         mxPaElEC+lByvWlyyaGYCe7Z4mWQr23cRLhiymJgCZQekfsCJ7SET8goIOJPRdxDWJ4Y
         3GDJndQBVZS6+R/6x0SIKeCMJHP96Zff8kt61Uv/lHY8CtjmVKGFa7KawgrmYZ2mz+5T
         +70g==
X-Gm-Message-State: AB4q+uH0n0DJ4x+U6LAWrsmV/tEq+aMq/Ov5nPd/qArYdenzAm1f981/
	mIo/sGzlbipu4fwFpLp8Ii1c7aPtLXVN+PJBlSo3XmoQZpajYw40MjJyxuNCgpvk
X-Gm-Gg: AZFdTZfFd6FPpba4ikXFq7AHy8w6baogMaWUuTgPb7FDYZuqwf5WlnhQWwLYx5E1+X6
	3WsT+YjGTXbZY4N7FOmpJdVs1+aSs1K0QjDzMA0dYCdhMsHC/gOb1BlztMmDp1sp+I2eJfnNbae
	HMNwi3IKZK+GsGRliJXOehwObK+HZPvfx4jBpMYPFGhyGaLe14tqtM2I2D8kdbVkEM4OOtmsgoH
	BiR5dNXanejCXSjfbL7Z+GTK1bhDXPTyrerMqoIzcxl2YI5Y9uW8FEXr78UvtBbxR26E7kY8Zbf
	0EGapF1l7tP+ByqNVA2iY8hZuNqpVlvHBPx3ezXU5lcKLvmZ0jyz8WRmUrFv7PgU3UYcDXvt3X2
	RpBQTAkGbuLdg2kGRTO9W0SmSSG0nxSeKgAkn/IC54+Tuvq/r9Q8xuaS02m3z9+bm4FrWbIQkOM
	ftsyo1YFiAcstGsq3lHA0D5GxQoLhnEdKVigoGtfwAT1KsEmmgn1T266TQ9w8xe0ApZfjps/xzC
	uz1J61TdhOxosKTWXU+gjB75Zxv0Q7vvJJac4s99LLqfxxElKkn8KVnE18v0+no+liClXIxlZ8e
	VF/Y3zt/i1KV0qoeLS+UOEFrLw==
X-Received: by 2002:a5d:5d12:0:b0:4cf:fdcd:68dc with SMTP id ffacd0b85a97d-4cffdcd6b0amr25214427f8f.31.1796585739347;
        Sun, 06 Dec 2026 11:35:39 -0800 (PST)
Received: from localhost ([2a02:8071:50c4:a7a0:969:aa02:c198:7d11])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d172f363b8sm18977134f8f.22.2026.12.06.11.35.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 11:35:39 -0800 (PST)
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
Subject: [PATCH v2 4/4] ARM: dts: broadcom: Add ASUS RT-AX56U
Date: Sun,  6 Dec 2026 20:35:28 +0100
Message-ID: <20261206193528.136838-5-wafgo01@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261206193528.136838-1-wafgo01@gmail.com>
References: <20261206193528.136838-1-wafgo01@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261206_113541_086155_EF901CE4 
X-CRM114-Status: GOOD (  15.42  )
X-Spam-Score: -0.8 (/)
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
X-Spam-Status: No, score=-15.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FORGED_GMAIL_RCVD,
	FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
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
 .../dts/broadcom/bcm6755-asus-rt-ax56u.dts    | 132 ++++++++++++++++++
 2 files changed, 133 insertions(+)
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
index 000000000000..cad20ec1bf5b
--- /dev/null
+++ b/arch/arm/boot/dts/broadcom/bcm6755-asus-rt-ax56u.dts
@@ -0,0 +1,132 @@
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


