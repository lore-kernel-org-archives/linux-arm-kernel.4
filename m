Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B5883606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Sun, 13 Dec 2026 12:46:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=NQeWxIFk;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Gpr6xQqD
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=S50VkXH8Y5yuUI2dN9KeW/P0cisZM49w+K8/yeUohLk=; b=NQeWxIFk3WmVeE
	pjpoylmjcwVbH0ls3sPTf0MMzrqLhrqHxL2v7+IloGLIdrvaG6hDH1uFMgvyb9IUzid9KBXvIyzWV
	D1KOIstYsTBzCKulJgwBoYF6trlGY7+c2Er3l9BIbulT2b3/o9exwblq8ZzEGhP96BupqEaTsO79f
	mcpOd739HVjvmofzfOiCgtvvN2ISHdiv+WHhQfpy2nmblmJirsy7TPKU6TpWizdxPxGO+DfQeRRuR
	f8Xaygp0BdFxxPjnFRqL3LRzM1g3jnQFOiFUJxGPUzfAjNsYTduH7yTD001qJJOippJWdQHrtV7jw
	yEQnF9dsxa5G6kqBTe8g==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xciy9-00000004pUm-2jLv;
	Sun, 13 Dec 2026 12:46:25 +0000
Received: from mail-dy1-x132a.google.com ([2607:f8b0:4864:20::132a])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xciy7-00000004pTS-0a8Q
	for linux-arm-kernel@lists.infradead.org;
	Sun, 13 Dec 2026 12:46:24 +0000
Received: by mail-dy1-x132a.google.com with SMTP id 5a478bee46e88-3282db206d3so5679963eec.0
        for <linux-arm-kernel@lists.infradead.org>; Sun, 13 Dec 2026 04:46:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797165982; x=1797770782; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=S50VkXH8Y5yuUI2dN9KeW/P0cisZM49w+K8/yeUohLk=;
        b=Gpr6xQqDu/0V4stdhZjGkUrfqZyFTVIa43FhWNPlnFJWMzxG2nh+Xs4/qqlmc8LXHJ
         spwIkEMnHa+MgVIC91t2wDVQTZbMgmo9qbDGAVWkEAgFDakAgizApFCyWv/T2WnIEB6Y
         U7oeniXvW2mhXZKdiKLZSin2tLdBsr3jjFlb8y5GGWtCoVH7Tks4d+0/JDCEwAJK2b5K
         zQNe53YnGaal5ohLOPmMNs8DU2lNsmRygAl0fQwrIAGG5QDeJLh9IbwQ6XwYwyR5sXBy
         +IMD9YkQX/4bVBsinxBCzoGfdflw4MYTjOReoj0BF8y4re22qkKgwzODBHAvppeGfVvI
         rw0A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797165982; x=1797770782;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=S50VkXH8Y5yuUI2dN9KeW/P0cisZM49w+K8/yeUohLk=;
        b=209VomgzhUOjpaxTG9gO4MMZF6WiYJkTHB4cXSmcvuISU7nfhI/wKcacfcueXyijt9
         A37dJhPLZIAB1xbHCVZbw33xTWGFWiy15nxBXajOXeUgd+aMLm6/uzIuiMmD583Dm2Ua
         khdtUw67eLVXYuhoeLwdNcaf0pr3QZUmkAPqk3dusxWos+DkiigmlUaFiDtx5haLw2Bh
         zQJdW3ICkOe2b2tQ3ZxmZul18LgfcEPLkfmSudYJKHKiDKIERGuVnBCVTwAw7kduS2YS
         FK2I9zRadRyzz1fe/7wOZ69K/wmTULeIsdPAMYkEaqdNifGtxNDtDv3r7viRGVjq5udC
         zZPA==
X-Forwarded-Encrypted: i=1; AL+hErFS6sINpkmt8GGNqDlCG7MJYTdDnPx+Tl8cRQbVbv0xSTW0fq+fdzlqkByRckW5Jmb2sOisXpKBx1+XrwzkMsAk@lists.infradead.org
X-Gm-Message-State: AB4q+uEF1tWRNkKSgmC0+9XgyDpjELvc9CHzd5i9GUNKL/baMIAc+5Sp
	ihJ5GUdNpRGMkxYhgsGzhwoAqbI8p0MnscEzyjUxKTs4H7zcn4BP4NJ4
X-Gm-Gg: AZFdTZeHJPgjacPcUZpBsC0aLYfcJGbWh6e5un2+m7aTza+E5wXb4sH1YVm5Ibnf5ma
	t8GLd0iBrluC0oA7Hf9792hmrz9Rw8xtSQa7nolR965OP9iASRSn3qTEbaZYlA5sUT7SsPVaCGN
	6jyyvK9wLlfykAaGaGFatOhK4hdMfJZzW4VuwZEtRrbTJJLAy6foOnrkM6BdgszbHANFPdNeWux
	3SN8DnpaF+sUFwz8aQyXz5QG/HzpcQQoyGg5yoYavu4alAem61f5BG31ds1jcmakL1BfWnCG2dt
	I1vpYBh9N+LIYXmSUrVGJzHkdpr4ISTgWUTk8K/LlpQsGtBijJtyavTCyWhusdr0blAaMNf+id/
	AFZWOuqFIZDwtS8R+i6jQufd6084lFhV7fRslTUk21xD+3/VUh9o6RngrS4tqEuvoz2NT63RdWF
	dEXA6LGpADWfaVknyVVNxCGDxYTwxjEumcKWOuOqoLQaz5V6RdXx/yKENWr6sW0hGhN8sbfnR+E
	4FCNGz5v67wUMEIgluL7Os6JYqjvIi5aMyd+BMf0OWEce7yiY1GYCYbBWPTdFnvtl7j4vG8l/F3
	3qr3celG9dm7huZl8pVVBtMjLNpQBSPwT3cJYEsLSYxMqFbH88tOg4V0uwOkosibcoz/
X-Received: by 2002:a05:7300:d50e:b0:387:4867:8052 with SMTP id 5a478bee46e88-389fc4b0e26mr4249214eec.0.1797165982200;
        Sun, 13 Dec 2026 04:46:22 -0800 (PST)
Received: from debian.prasanth ([103.183.205.154])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389f770a967sm19881855eec.26.2026.12.13.04.46.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 04:46:21 -0800 (PST)
From: Prasanth Kumar Padarthi <prasanth.padarthi10@gmail.com>
To: Rob Herring <robh@kernel.org>
Cc: Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Joel Stanley <joel@jms.id.au>,
	Andrew Jeffery <andrew@codeconstruct.com.au>,
	Ryan Chen <ryan_chen@aspeedtech.com>,
	Billy Tsai <billy_tsai@aspeedtech.com>,
	devicetree@vger.kernel.org (open list:OPEN FIRMWARE AND FLATTENED DEVICE TREE BINDINGS),
	linux-arm-kernel@lists.infradead.org (moderated list:ARM/ASPEED MACHINE SUPPORT),
	linux-aspeed@lists.ozlabs.org (moderated list:ARM/ASPEED MACHINE SUPPORT),
	linux-kernel@vger.kernel.org (open list),
	Prasanth Kumar Padarthi <prasanth.padarthi10@gmail.com>,
	Andrew Lunn <andrew@lunn.ch>
Subject: [PATCH v11 2/2] ARM: dts: aspeed: Add ASRock Rack B650D4U BMC
Date: Sun, 13 Dec 2026 18:15:41 +0530
Message-ID: <20261213124542.127482-3-prasanth.padarthi10@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261213124542.127482-1-prasanth.padarthi10@gmail.com>
References: <20261213124542.127482-1-prasanth.padarthi10@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261213_044623_195846_C8A3498A 
X-CRM114-Status: GOOD (  14.50  )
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
	USER_AGENT_GIT autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Add device-tree support for the BMC on the ASRock Rack B650D4U server
motherboard. The board supports AMD EPYC 4004/4005 and Ryzen 7000/8000/
9000 processors and uses an AST2600 for out-of-band management.

Upstream support lets Linux and OpenBMC use the existing AST2600 drivers
with a shared hardware description. The board's ADC channels are exposed
through IIO-to-hwmon for voltage monitoring.

Link: https://www.asrockrack.com/general/productdetail.asp?Model=B650D4U

Reviewed-by: Andrew Lunn <andrew@lunn.ch> # MAC0 and MDIO nodes only
Signed-off-by: Prasanth Kumar Padarthi <prasanth.padarthi10@gmail.com>
---
 arch/arm/boot/dts/aspeed/Makefile             |   1 +
 .../dts/aspeed/aspeed-bmc-asrock-b650d4u.dts  | 169 ++++++++++++++++++
 2 files changed, 170 insertions(+)
 create mode 100644 arch/arm/boot/dts/aspeed/aspeed-bmc-asrock-b650d4u.dts

diff --git a/arch/arm/boot/dts/aspeed/Makefile b/arch/arm/boot/dts/aspeed/Makefile
index 6874b621d..fcb94e62c 100644
--- a/arch/arm/boot/dts/aspeed/Makefile
+++ b/arch/arm/boot/dts/aspeed/Makefile
@@ -10,6 +10,7 @@ dtb-$(CONFIG_ARCH_ASPEED) += \
 	aspeed-bmc-ampere-mtmitchell.dtb \
 	aspeed-bmc-arm-stardragon4800-rep2.dtb \
 	aspeed-bmc-asrock-altrad8.dtb \
+	aspeed-bmc-asrock-b650d4u.dtb \
 	aspeed-bmc-asrock-e3c246d4i.dtb \
 	aspeed-bmc-asrock-e3c256d4i.dtb \
 	aspeed-bmc-asrock-paul-ipmi-card.dtb \
diff --git a/arch/arm/boot/dts/aspeed/aspeed-bmc-asrock-b650d4u.dts b/arch/arm/boot/dts/aspeed/aspeed-bmc-asrock-b650d4u.dts
new file mode 100644
index 000000000..522c4d53e
--- /dev/null
+++ b/arch/arm/boot/dts/aspeed/aspeed-bmc-asrock-b650d4u.dts
@@ -0,0 +1,169 @@
+// SPDX-License-Identifier: GPL-2.0
+/dts-v1/;
+
+#include "aspeed-g6.dtsi"
+
+/ {
+	compatible = "asrock,b650d4u-bmc", "aspeed,ast2600";
+	model = "ASRock Rack B650D4U BMC";
+
+	chosen {
+		stdout-path = "serial4:115200n8";
+	};
+
+	iio-hwmon {
+		compatible = "iio-hwmon";
+		io-channels = <&adc0 0>, <&adc0 1>, <&adc0 2>, <&adc0 3>,
+			      <&adc0 4>, <&adc0 5>, <&adc0 6>, <&adc0 7>,
+			      <&adc1 0>, <&adc1 1>, <&adc1 2>, <&adc1 3>,
+			      <&adc1 4>, <&adc1 5>, <&adc1 6>, <&adc1 7>;
+	};
+
+	memory@80000000 {
+		device_type = "memory";
+		reg = <0x80000000 0x20000000>;
+	};
+
+	reserved-memory {
+		ranges;
+		#address-cells = <1>;
+		#size-cells = <1>;
+
+		gfx_memory: framebuffer {
+			compatible = "shared-dma-pool";
+			alignment = <0x01000000>;
+			reusable;
+			size = <0x01000000>;
+		};
+	};
+};
+
+&adc0 {
+	pinctrl-0 = <&pinctrl_adc0_default>,
+		    <&pinctrl_adc1_default>,
+		    <&pinctrl_adc2_default>,
+		    <&pinctrl_adc3_default>,
+		    <&pinctrl_adc4_default>,
+		    <&pinctrl_adc5_default>,
+		    <&pinctrl_adc6_default>,
+		    <&pinctrl_adc7_default>;
+	pinctrl-names = "default";
+	aspeed,int-vref-microvolt = <2500000>;
+
+	status = "okay";
+};
+
+&adc1 {
+	pinctrl-0 = <&pinctrl_adc8_default>,
+		    <&pinctrl_adc9_default>,
+		    <&pinctrl_adc10_default>,
+		    <&pinctrl_adc11_default>,
+		    <&pinctrl_adc12_default>,
+		    <&pinctrl_adc13_default>,
+		    <&pinctrl_adc14_default>,
+		    <&pinctrl_adc15_default>;
+	pinctrl-names = "default";
+	aspeed,int-vref-microvolt = <2500000>;
+
+	status = "okay";
+};
+
+&fmc {
+	status = "okay";
+
+	flash@0 {
+		compatible = "jedec,spi-nor";
+		reg = <0>;
+		label = "bmc";
+		spi-max-frequency = <50000000>;
+		spi-rx-bus-width = <4>;
+		m25p,fast-read;
+
+		status = "okay";
+
+#include "openbmc-flash-layout-64.dtsi"
+	};
+};
+
+&gfx {
+	memory-region = <&gfx_memory>;
+
+	status = "okay";
+};
+
+&gpio0 {
+	gpio-line-names =
+		/* A0-A7 */     "", "", "", "", "", "", "", "",
+		/* B0-B7 */     "", "", "", "", "", "", "", "",
+		/* C0-C7 */     "", "", "", "", "", "", "", "",
+		/* D0-D7 */     "", "", "", "", "", "", "", "",
+		/* E0-E7 */     "", "", "", "", "", "", "", "",
+		/* F0-F7 */     "", "", "", "", "", "", "", "",
+		/* G0-G7 */     "", "", "", "", "", "", "", "",
+		/* H0-H7 */     "", "", "", "", "", "", "", "",
+		/* I0-I7 */     "", "", "", "", "", "", "", "",
+		/* J0-J7 */     "", "", "", "", "", "", "", "",
+		/* K0-K7 */     "", "", "", "", "", "", "", "",
+		/* L0-L7 */     "", "", "", "", "", "", "", "",
+		/* M0-M7 */     "", "", "", "", "", "", "", "",
+		/* N0-N7 */     "", "", "", "", "", "", "", "",
+		/* O0-O7 */     "", "", "", "", "", "", "", "",
+		/* P0-P7 */     "button-reset-n", "control-reset-n",
+				"button-power-n", "control-power-n",
+				"button-nmi-n", "control-nmi-n",
+				"", "",
+		/* Q0-Q7 */     "", "", "", "", "", "", "", "",
+		/* R0-R7 */     "", "", "", "", "", "", "", "",
+		/* S0-S7 */     "", "", "", "", "", "", "", "",
+		/* T0-T7 */     "", "", "", "", "", "", "", "",
+		/* U0-U7 */     "", "", "", "", "", "", "", "",
+		/* V0-V7 */     "", "", "", "", "", "", "", "",
+		/* W0-W7 */     "", "", "", "", "", "", "", "",
+		/* X0-X7 */     "", "", "", "", "", "", "", "",
+		/* Y0-Y7 */     "", "", "", "", "", "", "", "",
+		/* Z0-Z7 */     "", "", "", "", "", "", "", "";
+};
+
+&i2c7 {
+	status = "okay";
+
+	eeprom@57 {
+		compatible = "atmel,24c128";
+		reg = <0x57>;
+		pagesize = <16>;
+
+		nvmem-layout {
+			compatible = "fixed-layout";
+			#address-cells = <1>;
+			#size-cells = <1>;
+
+			eth0_macaddress: macaddress@3f80 {
+				reg = <0x3f80 6>;
+			};
+		};
+	};
+};
+
+&mac0 {
+	nvmem-cells = <&eth0_macaddress>;
+	nvmem-cell-names = "mac-address";
+	phy-handle = <&ethphy0>;
+	phy-mode = "rgmii-id";
+	pinctrl-0 = <&pinctrl_rgmii1_default>;
+	pinctrl-names = "default";
+
+	status = "okay";
+};
+
+&mdio0 {
+	status = "okay";
+
+	ethphy0: ethernet-phy@0 {
+		compatible = "ethernet-phy-ieee802.3-c22";
+		reg = <0>;
+	};
+};
+
+&uart5 {
+	status = "okay";
+};
-- 
2.47.3


