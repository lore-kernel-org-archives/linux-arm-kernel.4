Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A4909606A330
	for <linux-arm-kernel@archiver.kernel.org>; Tue,  1 Dec 2026 20:11:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=nsdd8Ktt;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mkH3FzN0
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=COg8Xo6GNeFtOD20I+PiuO2oMB07PuQ5m8kKC49qnDg=; b=nsdd8KttEfZWqd
	d/e/SZ7ArpoWZhFj+1zRNgire/euOhBn19uWv7IDEunsK7IKAUhmiAIR201s5Bkmuv+klLLxbZlwL
	XzhRBGyZsoKFYImCi24DNnHfNmvZogXy8kAsDATT/COHO7ZO2rcsyqIbmei0aU2JDjSEjRVOJ5SUT
	0yOs0XvznHMfnhB+YoTl7JycrHHgpDUPcsdJgkMCuen2dKOjQ2OXeGxqsVQ6ekykHUGCnqMThSodk
	B8+tv18B0NXL8UPaAysRHVkBr8FBHzLlZoI9cMkWogFBiwVLZqlGN2TXOu3KDKe/wdqk/VQCGRV0M
	UmGHnYqs3zANW3x865mg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYUBQ-00000009J4x-42Ba;
	Tue, 01 Dec 2026 20:10:36 +0000
Received: from mail-ej1-x633.google.com ([2a00:1450:4864:20::633])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYUBN-00000009IxE-1PvJ
	for linux-arm-kernel@lists.infradead.org;
	Tue, 01 Dec 2026 20:10:34 +0000
Received: by mail-ej1-x633.google.com with SMTP id a640c23a62f3a-c51373ae637so954806566b.3
        for <linux-arm-kernel@lists.infradead.org>; Tue, 01 Dec 2026 12:10:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796155832; x=1796760632; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=COg8Xo6GNeFtOD20I+PiuO2oMB07PuQ5m8kKC49qnDg=;
        b=mkH3FzN0Alvc3fj8EljkHfFqpHibAT0qvnZJZxzGrRGPDsLPoNwQSRIWU9bjyQa78C
         v4ZzMzKBlyarDaxXxfUx4etPoVzBpkvzgCnTk1WCfU0jCfSIHL4N+TIW47zcFi22M5LY
         FFe/wOwgI8zyqbBioaW5HPnyMVpS4XX2dbkUqdqGtvTJ9O81DtFnnettJDRHmA9ZVObY
         fbxeJS52+HePYRiDEz5x71G6E398s8Z7sziThwaYwQGXZDIcdMprzuVs6Eya0P+X9K3T
         rTVTEhXoti9RPyq9i6UBjvpyhBPslCiUMELyoq3tOroRtrOoZMV9yZIIydUOIRO81EVw
         SB6g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796155832; x=1796760632;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=COg8Xo6GNeFtOD20I+PiuO2oMB07PuQ5m8kKC49qnDg=;
        b=fkYHu8DnLAQxq9vADL80DR8gJ3Fm7YTXNGVqf3DOGfQHr2pAjZ0S+txUAa6qeK++JG
         Msw+QZjn/NeT6Jc6JbAGHa9C99/S2zTpoqYJMGqd/Bvm4F2vg3jQ7qd++AyuGuqYBoIR
         7FrJTcVbTn90r8flcHWgt15pufwrmJ782OD+/esr8N/qY+HMSBqWaP+1dKN1xEaWKpN8
         hkNCsjg8yuN0zgUIo0riGja3NEaPXV/jla3YVzcNWXleUmmFq4c9mnW/PjER9FxR1pX4
         +fD31V9O72u7hlZVOYrXpo9qIS0Jv5gYhvMQ66LTN1nqxjW2qP/hldgrH03YF+KVxX+M
         bhXg==
X-Forwarded-Encrypted: i=1; AL+hErFjXPmSiBSrhhB9y12tDycY1PmdL1hohvlrogNDZN3jhkx6qM52RYQiIaFqb808/sV7QS1t7PKmHjKEdjvtWgY2@lists.infradead.org
X-Gm-Message-State: APuU4Z8VTIbjDO7ALYyd2pE/JThT97Qd83n0k3UNGWfAI2aDDKJo0LdV
	2MhohDjLlL1/6GhickyuTwOYOXd5lxOAoTIBDrEhanLWpnAGxDfweDSL
X-Gm-Gg: AZFdTZfNtQyeWhF62pkRfW5VQ/mq7sOIpJozwnYuvlaDW+OOZ+c1CWaOaggaeMzN1zD
	BTNDj4d7hzZJIOoITfJL3JyvP3K0NY7Yrm0lm0P7z0TCCAdjBUSGmPWiC5PkdkMDTP6V/i9tgXy
	O1AySKrg/c4J/Cb1EshCbfph5hTNk6UX7QPaeGtWAQJhPt18j8fsoG10p54+OE6HTKqqn7dncHm
	/WRyLL2y6u9E0m311sGBkd+NT73WUeBJhaKDw5YQIFZcJHSAayVMa+Hze5Oj9Zrnk+nTfmqkLVw
	ciYvNys+5YgpxplfVS9V0EyJ2gPsiuBRvXGblTuyhvAW6vXgp9tIzZT9nuOe9ZPEwIp/c/arquw
	T7Pp8PLJa+EuDO5WKuh/rbkEyfnIS4JTFxiWBAPMhxiPMvDxyiSBKEGQ68DCK3ILjvgbopSYwW4
	m8IAkOoisbfhQU1FuXRV4V2LbeYtDAeprY3qIbKk73SgpTVRC6hy+ONl6CJNP75QAYtHpZX708g
	gTFKA1gNGHjAbV3yw8KvkLZjLUTn6Khwt5u6oR95jzUDWxrVGnFKjZFEORRLl7YJzOkb3ru0I14
	gN5mNKEGRhA0h9bLJfNTpy72ny6eaOsYnrBm0Ob6JoCJN2/XTAdf6OB01giRgtYxsA==
X-Received: by 2002:a17:906:9542:b0:c46:a607:6922 with SMTP id a640c23a62f3a-c513a99e9e0mr2466601366b.25.1796155831648;
        Tue, 01 Dec 2026 12:10:31 -0800 (PST)
Received: from [192.168.1.100] ([163.245.50.13])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c51fd431524sm299863466b.32.2026.12.01.12.10.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 12:10:31 -0800 (PST)
From: Alexander Letuchiy <asalde.le1@gmail.com>
Date: Tue, 01 Dec 2026 23:10:09 +0300
Subject: [PATCH v4 6/6] arm64: dts: mediatek: Add Xiaomi Poco X4 GT
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261201-initial-mt6895-v4-6-a7079f1d94db@gmail.com>
References: <20261201-initial-mt6895-v4-0-a7079f1d94db@gmail.com>
In-Reply-To: <20261201-initial-mt6895-v4-0-a7079f1d94db@gmail.com>
To: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Matthias Brugger <matthias.bgg@gmail.com>, 
 AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, 
 Sean Wang <sean.wang@mediatek.com>, 
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
 Jiri Slaby <jirislaby@kernel.org>, 
 Daniel Lezcano <daniel.lezcano@kernel.org>, 
 Thomas Gleixner <tglx@kernel.org>, Kees Cook <kees@kernel.org>, 
 Tony Luck <tony.luck@intel.com>, 
 "Guilherme G. Piccoli" <gpiccoli@igalia.com>
Cc: devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, linux-mediatek@lists.infradead.org, 
 linux-serial@vger.kernel.org, phone-devel@vger.kernel.org
X-Mailer: b4 0.15.2
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261201_121033_426720_3153DFD4 
X-CRM114-Status: GOOD (  18.88  )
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
	USER_AGENT_GIT autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Add a device tree for the Xiaomi xaga board, which is sold as Xiaomi
Poco X4 GT, Redmi Note 11T Pro/Pro+ and Redmi K50i. It enables a serial
console on UART0 and the volume down key on the SoC keypad. The power
and volume up keys are connected to the MT6363 PMIC, which isn't
supported yet.

The DT only describes the memory that Linux itself uses, which is the
ramoops region. The bootloader updates the /memory node and adds the
firmware carveouts to /reserved-memory, so their addresses are not
hardcoded here. This DT must not be booted with a bootloader that does
not do this, as Linux would then use memory owned by the firmware.

The ramoops zone sizes place the console zone at the offset where the
bootloader expects to find it.

Signed-off-by: Alexander Letuchiy <asalde.le1@gmail.com>
---
 arch/arm64/boot/dts/mediatek/Makefile              |  1 +
 .../arm64/boot/dts/mediatek/mt6895-xiaomi-xaga.dts | 87 ++++++++++++++++++++++
 2 files changed, 88 insertions(+)

diff --git a/arch/arm64/boot/dts/mediatek/Makefile b/arch/arm64/boot/dts/mediatek/Makefile
index a86fb313b1a9..d73489149ab5 100644
--- a/arch/arm64/boot/dts/mediatek/Makefile
+++ b/arch/arm64/boot/dts/mediatek/Makefile
@@ -6,6 +6,7 @@ dtb-$(CONFIG_ARCH_MEDIATEK) += mt6795-evb.dtb
 dtb-$(CONFIG_ARCH_MEDIATEK) += mt6795-sony-xperia-m5.dtb
 dtb-$(CONFIG_ARCH_MEDIATEK) += mt6797-evb.dtb
 dtb-$(CONFIG_ARCH_MEDIATEK) += mt6797-x20-dev.dtb
+dtb-$(CONFIG_ARCH_MEDIATEK) += mt6895-xiaomi-xaga.dtb
 dtb-$(CONFIG_ARCH_MEDIATEK) += mt7622-rfb1.dtb
 dtb-$(CONFIG_ARCH_MEDIATEK) += mt7622-bananapi-bpi-r64.dtb
 dtb-$(CONFIG_ARCH_MEDIATEK) += mt7981b-cudy-wr3000-v1.dtb
diff --git a/arch/arm64/boot/dts/mediatek/mt6895-xiaomi-xaga.dts b/arch/arm64/boot/dts/mediatek/mt6895-xiaomi-xaga.dts
new file mode 100644
index 000000000000..66f101a81535
--- /dev/null
+++ b/arch/arm64/boot/dts/mediatek/mt6895-xiaomi-xaga.dts
@@ -0,0 +1,87 @@
+// SPDX-License-Identifier: (GPL-2.0 OR MIT)
+/*
+ * Copyright (C) 2026 Alexander Letuchiy <asalde.le1@gmail.com>
+ */
+
+/dts-v1/;
+#include <dt-bindings/input/input.h>
+
+#include "mt6895.dtsi"
+
+/ {
+	model = "Xiaomi Poco X4 GT";
+	compatible = "xiaomi,xaga", "mediatek,mt6895";
+	chassis-type = "handset";
+
+	aliases {
+		serial0 = &uart0;
+	};
+
+	chosen {
+		stdout-path = "serial0:921600n8";
+	};
+
+	memory@40000000 {
+		device_type = "memory";
+		/* The size will be filled in by the bootloader */
+		reg = <0x0 0x40000000 0 0>;
+	};
+
+	reserved-memory {
+		ranges;
+		#address-cells = <2>;
+		#size-cells = <2>;
+
+		/* The firmware carveouts are added by the bootloader. */
+
+		ramoops@48090000 {
+			compatible = "ramoops";
+			reg = <0 0x48090000 0 0xe0000>;
+			no-map;
+			console-size = <0x40000>;
+			ftrace-size = <0x10000>;
+			pmsg-size = <0x10000>;
+			record-size = <0x10000>;
+		};
+	};
+};
+
+&keypad {
+	debounce-delay-ms = <32>;
+	pinctrl-0 = <&keypad_pins>;
+	pinctrl-names = "default";
+	keypad,num-columns = <1>;
+	keypad,num-rows = <1>;
+	linux,keymap = <MATRIX_KEY(0, 0, KEY_VOLUMEDOWN)>;
+
+	status = "okay";
+};
+
+&pio {
+	keypad_pins: keypad-pins {
+		pins-col {
+			pinmux = <PINMUX_GPIO107__FUNC_KPCOL0>;
+			bias-pull-up = <MTK_PUPD_SET_R1R0_01>;
+			input-enable;
+		};
+	};
+
+	uart0_pins: uart0-pins {
+		pins-rx {
+			pinmux = <PINMUX_GPIO88__FUNC_URXD0>;
+			bias-pull-up;
+			input-enable;
+		};
+
+		pins-tx {
+			pinmux = <PINMUX_GPIO89__FUNC_UTXD0>;
+		};
+	};
+};
+
+&uart0 {
+	pinctrl-0 = <&uart0_pins>;
+	pinctrl-names = "default";
+
+	status = "okay";
+};

-- 
2.56.0


