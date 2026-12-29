Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 90474606A31F
	for <linux-arm-kernel@archiver.kernel.org>; Tue, 29 Dec 2026 20:24:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=jMoh3VAf;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SHdZKXqc
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=UbJQudg941k0Lx+eLzG150+xOoxbd2HP+sPKQpXr2Ws=; b=jMoh3VAfnSsN1x
	fPjzOzotcfXNdvXFnjV4sSbfpuUYwxCOau7NQe7sL6z+/q/cgfxAm0oeFTZCcExt1OxQ+v2w9dN3Q
	6GA4flrqV9WNKC82JUKs0VTAabzxjxu8nXA3/wbYgVf3h2jofxz2SGrzA/on4YNPf2WvZMDZLwFsB
	KABwyok0kCrlhv3dDOekI57ISQEy9tbqXyqOHWdbeyEh+LItPmQRY+wxgtJbhgj4/d2whw1+2WJKX
	ifP0wsh0YGhMoYnld6BpqTdtgp4X0OcuHyfh4g+6UvV+E4B3yuZbSKRpBQLHqC7lBKNIoWL+o/N0i
	VjBIOwtRHMMCj+6PTCfg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xidjz-00000004XaZ-37tJ;
	Tue, 29 Dec 2026 20:24:15 +0000
Received: from mail-qt1-x835.google.com ([2607:f8b0:4864:20::835])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xidjg-00000004XOu-10HB
	for linux-arm-kernel@lists.infradead.org;
	Tue, 29 Dec 2026 20:24:00 +0000
Received: by mail-qt1-x835.google.com with SMTP id d75a77b69052e-5624fb87361so3164311cf.1
        for <linux-arm-kernel@lists.infradead.org>; Tue, 29 Dec 2026 12:23:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798575835; x=1799180635; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=UbJQudg941k0Lx+eLzG150+xOoxbd2HP+sPKQpXr2Ws=;
        b=SHdZKXqcEwkJs1xHlbtPMmqNX03r/fd41pGEpv7FNyyjG3zlJp07lFtNyQw5slv9vT
         58J3oifmAPH6p8m7InjNPykDMAqLkLEwe1m3qAz5Wgkuv7U7CofOIn0NvI1w2xS9OGVG
         Zl2v0Ls+moGugz17Y2Euz5RyleS71n03RAOtmxGcp7x4wNJ78l8cU09QQS4vd3uRy7w0
         Tr0HetydNdDgF9lD3vdhPGILaIlIeYzyq8FhxKawkbu4ev0nsdywYVfHQMRRVJ4G1Y9h
         6FoIK1ZcJ27OqTWpILusBPUvWUu8jnLfbB6Ig/CfFlcf3rFhXWMVExr1yk0JOJO7wduf
         /Srw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798575835; x=1799180635;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=UbJQudg941k0Lx+eLzG150+xOoxbd2HP+sPKQpXr2Ws=;
        b=eLLqDZAc7EkQjFJTQ1xlUwikCHl0mY5S6FUAH+oIBKEypNso092zhEc1KxpG6fw3AC
         ZLZHK8Q26CeFAx3+Vzke5gs5xr3WiT1TzK38aZpzVxHGxwIBhdC9/XiC2xGKrKe+TwtA
         GFxsWkvacrMdx0TbsLr+lPeLxoluTOb3gQrfiJCjXSrxbLLxisNxH4vm+vSeOHo8aFLc
         RI5/4cboacZLazn4NYpv2v/B+AfbMx82bhjiRBuXsrBtHVZisMnP7DCPi4FzAWhHDcXj
         9a/xXSX3Des5XpNgjGHDt67pxtpogJT84mskRwTAJRaCjd0Alih5tqUVqPtU5KWUXCL0
         45Ew==
X-Forwarded-Encrypted: i=1; AL+hErGsoGmwLPxsU7IUAo+Lbm+9nkl88zlV6YF+MeyfVqonB1ykA4Mflrd0cTvhIuBLhcNwCVetc7+By2C8laGxGhMD@lists.infradead.org
X-Gm-Message-State: AB4q+uFNYUQXivW2bYH9eaUXbknefPVISEnAyhVatF+rxnlDB0tQ7Bvv
	s4XrE/kt/EUtWagBfYssM/Rff5D56j4p+y9zbbErEqCNs3oQcPp7u0oY
X-Gm-Gg: AZFdTZerBo9PaiUo3LJKHESijifKmU0OcATHCJU6xiFVJpdybNyWmroHYJeER6r9Ahg
	/qNALv622C3lwhykBtuxUNYiYx6yvJcHYKSH6AVCmKHSiG3rlh4Sl4TX7MEGL4zN9K39ckXlwU4
	SuedcJ2lCFGMI9P1YtQYp3ZPz59KV5A20vnkVtpuNDFzRE07Iy5cJwUZsCcj7mQieoXC/0eksEy
	Ui9itGt5obhl1CzSvMkOM975Dj/y/Y/7vooE3PaamQ2OVtHmFCvF15gVNJ1rPOI5o9RTvo65rJn
	RbOJ/5tWQBM5MSJ5dYxo5ZRayz+ZQaMc28g7wWwEYOF706NDoh6YTrsepshmRjujyuEGaODNTqR
	SnZO0VWn4M0IzFiu1+FJIGfveqthNXCX8pcRKdQKDQIu4x+GoENQmldUjAyF2yaMJ5DXdgxaanO
	l+z/994VyMOdSZCog/bn8j/QjTDvnySB5+89PFB5X9dNuBHMqTw4IQV3QKKfuJ2MKElusR9Y415
	/lJsvSp0a38EeP0PNxBg2shhsDmAJ8NdPvkxedzB9T8V/UM3l/LWu0nmuUqj9Rssq2yDVFD6W/2
	1+spmtnbFhNWfG+2lMr1ZJH5ZV7jTsSzDwvVsnnzVuuorwy2wDMK/CqeM83teg/cSW4yLJh8ik0
	k08GRWFxDp18SJUA88Fs4fnxx8Wxl4LbRJ9QSFpw4CVxRjjwvy4tPSxM8+qPy
X-Received: by 2002:ac8:598b:0:b0:560:83da:8177 with SMTP id d75a77b69052e-5608f42edf8mr416868431cf.9.1798575834900;
        Tue, 29 Dec 2026 12:23:54 -0800 (PST)
Received: from cachyos-mpg-x870e ([142.188.21.115])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-5607c73cae7sm230888251cf.20.2026.12.29.12.23.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 12:23:54 -0800 (PST)
From: Trijal Saha <trijalsaha2012@gmail.com>
To: Krzysztof Kozlowski <krzk@kernel.org>,
	Peter Griffin <peter.griffin@linaro.org>,
	Alim Akhtar <alim.akhtar@samsung.com>,
	Sylwester Nawrocki <s.nawrocki@samsung.com>,
	Chanwoo Choi <cw00.choi@samsung.com>
Cc: Rob Herring <robh@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Stephen Boyd <sboyd@kernel.org>,
	Brian Masney <bmasney+clk@redhat.com>,
	Jerome Brunet <jbrunet+clk@baylibre.com>,
	Wim Van Sebroeck <wim@linux-watchdog.org>,
	Guenter Roeck <linux@roeck-us.net>,
	=?UTF-8?q?Andr=C3=A9=20Draszik?= <andre.draszik@linaro.org>,
	Tudor Ambarus <tudor.ambarus@linaro.org>,
	Marcus Ramberg <marcus@means.no>,
	Luka Gejak <luka.gejak@linux.dev>,
	Arjun Talekar <arjun22talekar@gmail.com>,
	Trijal Saha <trijalsaha2012@gmail.com>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-samsung-soc@vger.kernel.org,
	linux-clk@vger.kernel.org,
	linux-watchdog@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH 12/12] arm64: dts: exynos: google: Add initial Pixel 9 family board support
Date: Tue, 29 Dec 2026 15:19:55 -0500
Message-ID: <20261229201955.731569-13-trijalsaha2012@gmail.com>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <20261229201955.731569-1-trijalsaha2012@gmail.com>
References: <20261229201955.731569-1-trijalsaha2012@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261229_122356_341348_2813089C 
X-CRM114-Status: GOOD (  17.20  )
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
X-Spam-Status: No, score=-15.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FORGED_GMAIL_RCVD,
	FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Describe the memory, the boot framebuffer and the power and volume keys of
the five Pixel 9 boards, and enable both watchdogs with a timeout of 30
seconds. The first 8 GiB of memory are common to all boards, and all but
the Pixel 9a add further banks. The bootloader requires the empty bootargs
property.

The framebuffer depends on the bootloader leaving automatic refresh enabled
on the display controller.

Co-developed-by: Luka Gejak <luka.gejak@linux.dev>
Signed-off-by: Luka Gejak <luka.gejak@linux.dev>
Signed-off-by: Trijal Saha <trijalsaha2012@gmail.com>
---
 arch/arm64/boot/dts/exynos/google/Makefile    |   7 +-
 .../boot/dts/exynos/google/gs401-caiman.dts   |  50 +++++++
 .../boot/dts/exynos/google/gs401-comet.dts    |  50 +++++++
 .../boot/dts/exynos/google/gs401-komodo.dts   |  50 +++++++
 .../dts/exynos/google/gs401-pixel-common.dtsi | 126 ++++++++++++++++++
 .../boot/dts/exynos/google/gs401-tegu.dts     |  30 +++++
 .../boot/dts/exynos/google/gs401-tokay.dts    |  40 ++++++
 7 files changed, 352 insertions(+), 1 deletion(-)
 create mode 100644 arch/arm64/boot/dts/exynos/google/gs401-caiman.dts
 create mode 100644 arch/arm64/boot/dts/exynos/google/gs401-comet.dts
 create mode 100644 arch/arm64/boot/dts/exynos/google/gs401-komodo.dts
 create mode 100644 arch/arm64/boot/dts/exynos/google/gs401-pixel-common.dtsi
 create mode 100644 arch/arm64/boot/dts/exynos/google/gs401-tegu.dts
 create mode 100644 arch/arm64/boot/dts/exynos/google/gs401-tokay.dts

diff --git a/arch/arm64/boot/dts/exynos/google/Makefile b/arch/arm64/boot/dts/exynos/google/Makefile
index 7385f82b03c9..0ba5d7262183 100644
--- a/arch/arm64/boot/dts/exynos/google/Makefile
+++ b/arch/arm64/boot/dts/exynos/google/Makefile
@@ -2,4 +2,9 @@
 
 dtb-$(CONFIG_ARCH_EXYNOS) += \
 	gs101-oriole.dtb \
-	gs101-raven.dtb
+	gs101-raven.dtb \
+	gs401-caiman.dtb \
+	gs401-comet.dtb \
+	gs401-komodo.dtb \
+	gs401-tegu.dtb \
+	gs401-tokay.dtb
diff --git a/arch/arm64/boot/dts/exynos/google/gs401-caiman.dts b/arch/arm64/boot/dts/exynos/google/gs401-caiman.dts
new file mode 100644
index 000000000000..d42dd8623ad6
--- /dev/null
+++ b/arch/arm64/boot/dts/exynos/google/gs401-caiman.dts
@@ -0,0 +1,50 @@
+// SPDX-License-Identifier: GPL-2.0-only
+/*
+ * Caiman Device Tree
+ *
+ * Copyright (C) 2025-2026 Trijal Saha <trijalsaha2012@gmail.com>
+ * Copyright (C) 2026 Luka Gejak <luka.gejak@linux.dev>
+ */
+
+/dts-v1/;
+
+#include "gs401-pixel-common.dtsi"
+
+/ {
+	model = "Caiman";
+	compatible = "google,gs401-caiman", "google,gs401";
+
+	memory@a00000000 {
+		device_type = "memory";
+		reg = <0xa 0x00000000 0x80000000>;
+	};
+
+	memory@a80000000 {
+		device_type = "memory";
+		reg = <0xa 0x80000000 0x80000000>;
+	};
+
+	memory@b00000000 {
+		device_type = "memory";
+		reg = <0xb 0x00000000 0x80000000>;
+	};
+
+	memory@b80000000 {
+		device_type = "memory";
+		reg = <0xb 0x80000000 0x60f83000>;
+	};
+};
+
+&cont_splash_mem {
+	reg = <0x0 0xfac00000 (1280 * 2856 * 4)>;
+
+	status = "okay";
+};
+
+&framebuffer0 {
+	width = <1280>;
+	height = <2856>;
+	stride = <(1280 * 4)>;
+
+	status = "okay";
+};
diff --git a/arch/arm64/boot/dts/exynos/google/gs401-comet.dts b/arch/arm64/boot/dts/exynos/google/gs401-comet.dts
new file mode 100644
index 000000000000..fcac61d5caa9
--- /dev/null
+++ b/arch/arm64/boot/dts/exynos/google/gs401-comet.dts
@@ -0,0 +1,50 @@
+// SPDX-License-Identifier: GPL-2.0-only
+/*
+ * Comet Device Tree
+ *
+ * Copyright (C) 2025-2026 Trijal Saha <trijalsaha2012@gmail.com>
+ * Copyright (C) 2026 Luka Gejak <luka.gejak@linux.dev>
+ */
+
+/dts-v1/;
+
+#include "gs401-pixel-common.dtsi"
+
+/ {
+	model = "Comet";
+	compatible = "google,gs401-comet", "google,gs401";
+
+	memory@a00000000 {
+		device_type = "memory";
+		reg = <0xa 0x00000000 0x80000000>;
+	};
+
+	memory@a80000000 {
+		device_type = "memory";
+		reg = <0xa 0x80000000 0x80000000>;
+	};
+
+	memory@b00000000 {
+		device_type = "memory";
+		reg = <0xb 0x00000000 0x80000000>;
+	};
+
+	memory@b80000000 {
+		device_type = "memory";
+		reg = <0xb 0x80000000 0x60f83000>;
+	};
+};
+
+&cont_splash_mem {
+	reg = <0x0 0xfac00000 (2076 * 2152 * 4)>;
+
+	status = "okay";
+};
+
+&framebuffer0 {
+	width = <2076>;
+	height = <2152>;
+	stride = <(2076 * 4)>;
+
+	status = "okay";
+};
diff --git a/arch/arm64/boot/dts/exynos/google/gs401-komodo.dts b/arch/arm64/boot/dts/exynos/google/gs401-komodo.dts
new file mode 100644
index 000000000000..badda2c933f1
--- /dev/null
+++ b/arch/arm64/boot/dts/exynos/google/gs401-komodo.dts
@@ -0,0 +1,50 @@
+// SPDX-License-Identifier: GPL-2.0-only
+/*
+ * Komodo Device Tree
+ *
+ * Copyright (C) 2025-2026 Trijal Saha <trijalsaha2012@gmail.com>
+ * Copyright (C) 2026 Luka Gejak <luka.gejak@linux.dev>
+ */
+
+/dts-v1/;
+
+#include "gs401-pixel-common.dtsi"
+
+/ {
+	model = "Komodo";
+	compatible = "google,gs401-komodo", "google,gs401";
+
+	memory@a00000000 {
+		device_type = "memory";
+		reg = <0xa 0x00000000 0x80000000>;
+	};
+
+	memory@a80000000 {
+		device_type = "memory";
+		reg = <0xa 0x80000000 0x80000000>;
+	};
+
+	memory@b00000000 {
+		device_type = "memory";
+		reg = <0xb 0x00000000 0x80000000>;
+	};
+
+	memory@b80000000 {
+		device_type = "memory";
+		reg = <0xb 0x80000000 0x60f83000>;
+	};
+};
+
+&cont_splash_mem {
+	reg = <0x0 0xfac00000 (1344 * 2992 * 4)>;
+
+	status = "okay";
+};
+
+&framebuffer0 {
+	width = <1344>;
+	height = <2992>;
+	stride = <(1344 * 4)>;
+
+	status = "okay";
+};
diff --git a/arch/arm64/boot/dts/exynos/google/gs401-pixel-common.dtsi b/arch/arm64/boot/dts/exynos/google/gs401-pixel-common.dtsi
new file mode 100644
index 000000000000..0ae0f4a72e16
--- /dev/null
+++ b/arch/arm64/boot/dts/exynos/google/gs401-pixel-common.dtsi
@@ -0,0 +1,126 @@
+// SPDX-License-Identifier: GPL-2.0-only
+/*
+ * Device Tree nodes common for all GS401-based Pixel phones
+ *
+ * Copyright (C) 2025-2026 Trijal Saha <trijalsaha2012@gmail.com>
+ * Copyright (C) 2026 Luka Gejak <luka.gejak@linux.dev>
+ */
+
+#include <dt-bindings/gpio/gpio.h>
+#include <dt-bindings/input/input.h>
+#include "gs401-pinctrl.h"
+#include "gs401.dtsi"
+
+/ {
+	chosen {
+		/* Required by the bootloader. */
+		bootargs = "";
+
+		framebuffer0: framebuffer-0 {
+			compatible = "simple-framebuffer";
+			memory-region = <&cont_splash_mem>;
+			format = "a8r8g8b8";
+
+			status = "disabled";
+		};
+	};
+
+	gpio-keys {
+		compatible = "gpio-keys";
+		pinctrl-0 = <&key_power>, <&key_voldown>, <&key_volup>;
+		pinctrl-names = "default";
+
+		button-power {
+			label = "KEY_POWER";
+			gpios = <&gpa4 0 GPIO_ACTIVE_LOW>;
+			wakeup-source;
+			linux,code = <KEY_POWER>;
+		};
+
+		button-vol-down {
+			label = "KEY_VOLUMEDOWN";
+			gpios = <&gpa4 1 GPIO_ACTIVE_LOW>;
+			wakeup-source;
+			linux,code = <KEY_VOLUMEDOWN>;
+		};
+
+		button-vol-up {
+			label = "KEY_VOLUMEUP";
+			gpios = <&gpa6 2 GPIO_ACTIVE_LOW>;
+			wakeup-source;
+			linux,code = <KEY_VOLUMEUP>;
+		};
+	};
+
+	memory@80000000 {
+		device_type = "memory";
+		reg = <0x0 0x80000000 0x80000000>;
+	};
+
+	memory@880000000 {
+		device_type = "memory";
+		reg = <0x8 0x80000000 0x80000000>;
+	};
+
+	memory@900000000 {
+		device_type = "memory";
+		reg = <0x9 0x00000000 0x80000000>;
+	};
+
+	memory@980000000 {
+		device_type = "memory";
+		reg = <0x9 0x80000000 0x80000000>;
+	};
+
+	reserved-memory {
+		cont_splash_mem: splash@fac00000 {
+			reg = <0x0 0xfac00000 0x0>;
+			no-map;
+
+			status = "disabled";
+		};
+	};
+};
+
+&ext_24_5m {
+	clock-frequency = <24576000>;
+};
+
+&ext_200m {
+	clock-frequency = <200000000>;
+};
+
+&pinctrl_gpio_alive {
+	key_power: key-power-pins {
+		samsung,pins = "gpa4-0";
+		samsung,pin-function = <GS401_PIN_FUNC_EINT>;
+		samsung,pin-pud = <GS401_PIN_PULL_UP>;
+		samsung,pin-drv = <GS401_PIN_DRV_2_5_MA>;
+	};
+
+	key_voldown: key-voldown-pins {
+		samsung,pins = "gpa4-1";
+		samsung,pin-function = <GS401_PIN_FUNC_EINT>;
+		samsung,pin-pud = <GS401_PIN_PULL_NONE>;
+		samsung,pin-drv = <GS401_PIN_DRV_2_5_MA>;
+	};
+
+	key_volup: key-volup-pins {
+		samsung,pins = "gpa6-2";
+		samsung,pin-function = <GS401_PIN_FUNC_EINT>;
+		samsung,pin-pud = <GS401_PIN_PULL_NONE>;
+		samsung,pin-drv = <GS401_PIN_DRV_2_5_MA>;
+	};
+};
+
+&watchdog_cl0 {
+	timeout-sec = <30>;
+
+	status = "okay";
+};
+
+&watchdog_cl1 {
+	timeout-sec = <30>;
+
+	status = "okay";
+};
diff --git a/arch/arm64/boot/dts/exynos/google/gs401-tegu.dts b/arch/arm64/boot/dts/exynos/google/gs401-tegu.dts
new file mode 100644
index 000000000000..2868a9f9ea4e
--- /dev/null
+++ b/arch/arm64/boot/dts/exynos/google/gs401-tegu.dts
@@ -0,0 +1,30 @@
+// SPDX-License-Identifier: GPL-2.0-only
+/*
+ * Tegu Device Tree
+ *
+ * Copyright (C) 2025-2026 Trijal Saha <trijalsaha2012@gmail.com>
+ * Copyright (C) 2026 Luka Gejak <luka.gejak@linux.dev>
+ */
+
+/dts-v1/;
+
+#include "gs401-pixel-common.dtsi"
+
+/ {
+	model = "Tegu";
+	compatible = "google,gs401-tegu", "google,gs401";
+};
+
+&cont_splash_mem {
+	reg = <0x0 0xfac00000 (1080 * 2424 * 4)>;
+
+	status = "okay";
+};
+
+&framebuffer0 {
+	width = <1080>;
+	height = <2424>;
+	stride = <(1080 * 4)>;
+
+	status = "okay";
+};
diff --git a/arch/arm64/boot/dts/exynos/google/gs401-tokay.dts b/arch/arm64/boot/dts/exynos/google/gs401-tokay.dts
new file mode 100644
index 000000000000..81c0ecd42e32
--- /dev/null
+++ b/arch/arm64/boot/dts/exynos/google/gs401-tokay.dts
@@ -0,0 +1,40 @@
+// SPDX-License-Identifier: GPL-2.0-only
+/*
+ * Tokay Device Tree
+ *
+ * Copyright (C) 2025-2026 Trijal Saha <trijalsaha2012@gmail.com>
+ * Copyright (C) 2026 Luka Gejak <luka.gejak@linux.dev>
+ */
+
+/dts-v1/;
+
+#include "gs401-pixel-common.dtsi"
+
+/ {
+	model = "Tokay";
+	compatible = "google,gs401-tokay", "google,gs401";
+
+	memory@a00000000 {
+		device_type = "memory";
+		reg = <0xa 0x00000000 0x80000000>;
+	};
+
+	memory@a80000000 {
+		device_type = "memory";
+		reg = <0xa 0x80000000 0x80000000>;
+	};
+};
+
+&cont_splash_mem {
+	reg = <0x0 0xfac00000 (1080 * 2424 * 4)>;
+
+	status = "okay";
+};
+
+&framebuffer0 {
+	width = <1080>;
+	height = <2424>;
+	stride = <(1080 * 4)>;
+
+	status = "okay";
+};
-- 
2.98.0


