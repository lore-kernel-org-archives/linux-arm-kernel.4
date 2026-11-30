Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5E025606A327
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 30 Nov 2026 03:24:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=ZbkAo/X3;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qmQ2edfN
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-Id:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=KjOU7YARtrXAbkjxgoW/D83MupO/fBHcHqOARUheMbc=; b=ZbkAo/X3Y+ftlI
	gj1d03YeM1NVe2cMzFFcoTU0lZdLzYStkxC7LsRyFd31bi0SG+TGwj2cJkrZ5ifaC+5g8i4h5QsIW
	wYqfrgl5C7Jfw1L2NaUlbaLXLHwDoZ6628DZUoxAPYxHnra8gyCIQT1x50YO75eLsUaFcXufE3fFk
	kHkADsJkarGNnyiU3urQQt+gYGUVhumgGMx5waVbaCaFI1/Rf/x0WCKiIbMxDY8M4/mBcYbxHVGOX
	caxK7iFL4sPLuDdwr1Gtkurs53rSJ9+n1kQlQ7tXeZyk43TpwK/k3zvVAxdp3Jsv5AMFD8+zZvWY+
	SNXHgg2Jl9ITIqugNJnA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXs0P-000000035n6-3CXQ;
	Mon, 30 Nov 2026 03:24:41 +0000
Received: from mail-pg1-x529.google.com ([2607:f8b0:4864:20::529])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXs06-000000035bm-2XmC
	for linux-arm-kernel@lists.infradead.org;
	Mon, 30 Nov 2026 03:24:23 +0000
Received: by mail-pg1-x529.google.com with SMTP id 41be03b00d2f7-cddc250d815so3732120a12.2
        for <linux-arm-kernel@lists.infradead.org>; Sun, 29 Nov 2026 19:24:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796009062; x=1796613862; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=KjOU7YARtrXAbkjxgoW/D83MupO/fBHcHqOARUheMbc=;
        b=qmQ2edfNWcYXN1RCGXTmoz01dnuu8XBBsLnQG5V6HDGtgZweZBnPRpIryzqqrEI2uV
         KLMjEYWtRatBPWXZ64IHDFaKHKJZpXGyfKsCNRKqSqSxsrCoWuTUIjWUCi7Q3UB8pRBj
         /iLje9R2nsOSq0QgD0xW2nZUTZIRbhv0mrcINI6q7EPtIM3ch83IGU/r/R3JMLcImabS
         o7cp4Fpr6NBYPQuhEf+spv6CCtzUqXa12mbpKQI+RRSq8uEd9h2vkUKS6LpTFJSB6EaY
         Wcz93+k7DQToHvSXRrU7SxpYeFiYvGTvTUHmploJbVSM965UC/xZK8wXS1UQeD7Xn65l
         CkHA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796009062; x=1796613862;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=KjOU7YARtrXAbkjxgoW/D83MupO/fBHcHqOARUheMbc=;
        b=q/RAb8qY/3LJ+D2PR3J1uzNeCpJMguTCkl1PzqGEGZ7+9BMWjeU9De5bj9irObbK0f
         uHaBstbXZkYhtjH7PgDtUrErpkpmGTlec2LV1wrO2lUAFqAaDpMyRpknJL39LPsUFlwS
         fvtMLG6PSVVNvRiMbhJKJAtQFmRnD04VtWKvhLkJJft3Jo4ybf6Do0/3sK/gzVh5ioEo
         inPon0dXIM2Ywe4WUq/LMXfZy/iWk4y2pTYjaNeXubDXzzjW6ooL2KqxpodKcTey5qO8
         8fB0B2bzGE6kIHT+cPJKIn7fvuHwR7PQ6Rti658joEPo5aNj1sR13oY+F8jry3NgFUOc
         aH9w==
X-Forwarded-Encrypted: i=1; AL+hErHa4WSQofI2vEkzK9kFo/BxYpAMUId02iGRRJJTKrBMMkay6yNqQLIDszx5UCTN0XMMgJaouDR0DMx35hAllRtT@lists.infradead.org
X-Gm-Message-State: APuU4Z9g4CD14HXnqIXqPgiGarf5outpS2AT8+b6A9eLn3nlpIem82sk
	cnI1tMwblDWeCuaB+Xt4j2zGe+P88W5Xa/LpKaqgc4o/2SF3e7423nb3
X-Gm-Gg: AZFdTZd3JAuIy94j8FJKIiJuZ+zWEbeTBNGC7p/1KHG0tra2wibZzpkLyalhrErDlqK
	XPipe7WEni6mDrgN40YkV/2k8SF+e7HYDc/bBkWgm1rVrC73bjQAV/cpjAEc9W999PRgnCPirSZ
	H6xZMxpeCn8QkhZk+0zcNcv+jSFu40Oypfkxo5ZlxZ/BpbDV/hLtHtH+dh2KhdrvouljCLuz6yw
	uFjuSH8KdK3+e2Jg0MHGEphpCNTaWEbO1HHoAnZw0esOhVqCSX6u5+sB5+MJJLfarmds6j1ykt6
	8Wkni/IdpryddRnx+XuLZ92NcHwvHkqyTsbZ7WizjbmOiMPgfoL16qwDL+zR6GUaATEDMnO+6P7
	TGyGYguTMeU+2HvsIZp10XuHrSkDHjjZAIsrdGbj3/Ez2vvUynuZCPYIiMsAYei3yY8VhVgacAA
	QEXSl2sFRPVXrj9ZY3YSGvq80I+AVEyhbHXUCwqowBtECNXJ/DdgHNvkzqRec2tlNdgqcjSMUbd
	WrViyE4qyKdvR7qEmuyJJsy9I3BlnHKM2QInSQ9gBlMdl9WE6uAFGQTcH53YvJ+doDzVJzV/Gep
	hb7+8FL+C69x2olcuiWbBtxkLbVZ2ilxiMr74QdlE88VOputQuGoG6zOo779gNI7/+Bh5FJpD0v
	9hKY1BSza+z4=
X-Received: by 2002:a17:90b:4ccb:b0:3a0:7261:d58e with SMTP id 98e67ed59e1d1-3b41c8dc8aemr31953218a91.22.1796009061898;
        Sun, 29 Nov 2026 19:24:21 -0800 (PST)
Received: from localhost.localdomain (60-250-196-139.hinet-ip.hinet.net. [60.250.196.139])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b409330ae8sm53207150a91.7.2026.11.29.19.24.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 19:24:21 -0800 (PST)
From: Zi-Yu Chen <zychennvt@gmail.com>
To: Andi Shyti <andi.shyti@kernel.org>,
	linux-i2c@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org
Cc: Jacky Huang <ychuang3@nuvoton.com>,
	Shan-Chun Hung <schung@nuvoton.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Philipp Zabel <p.zabel@pengutronix.de>,
	Andrew Jeffery <andrew@codeconstruct.com.au>,
	Zi-Yu Chen <zychennvt@gmail.com>
Subject: [PATCH RESEND v12 3/3] arm64: dts: nuvoton: Add I2C nodes for MA35D1 SoC
Date: Mon, 30 Nov 2026 11:23:46 +0800
Message-Id: <20261130032346.1720769-4-zychennvt@gmail.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261130032346.1720769-1-zychennvt@gmail.com>
References: <20261130032346.1720769-1-zychennvt@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261129_192422_730416_5805C5AF 
X-CRM114-Status: GOOD (  10.80  )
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
X-Spam-Status: No, score=-11.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	UNWANTED_LANGUAGE_BODY,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Add I2C controller nodes to the MA35D1 SoC dtsi file.
Also, enable the I2C2 interface on the MA35D1 SOM board and
configure its pinctrl to allow communication with the onboard
NAU8822 audio codec

Signed-off-by: Zi-Yu Chen <zychennvt@gmail.com>
---
 .../boot/dts/nuvoton/ma35d1-som-256m.dts      | 20 ++++++
 arch/arm64/boot/dts/nuvoton/ma35d1.dtsi       | 72 +++++++++++++++++++
 2 files changed, 92 insertions(+)

diff --git a/arch/arm64/boot/dts/nuvoton/ma35d1-som-256m.dts b/arch/arm64/boot/dts/nuvoton/ma35d1-som-256m.dts
index a029b660e8dc..488567f830a6 100644
--- a/arch/arm64/boot/dts/nuvoton/ma35d1-som-256m.dts
+++ b/arch/arm64/boot/dts/nuvoton/ma35d1-som-256m.dts
@@ -57,6 +57,18 @@ &clk {
 			   "integer";
 };
 
+&i2c2 {
+	status = "okay";
+	pinctrl-names = "default";
+	pinctrl-0 = <&pinctrl_i2c2>;
+
+	nau8822: audio-codec@1a {
+		compatible = "nuvoton,nau8822";
+		reg = <0x1a>;
+		nuvoton,spk-btl;
+	};
+};
+
 &pinctrl {
 	uart-grp {
 		pinctrl_uart0: uart0-pins {
@@ -100,6 +112,14 @@ pinctrl_uart16: uart16-pins {
 			power-source = <1>;
 		};
 	};
+
+	i2c-grp {
+		pinctrl_i2c2: i2c2-pins {
+			nuvoton,pins = <1 8 4>,
+				       <1 9 4>;
+			bias-disable;
+		};
+	};
 };
 
 &uart0 {
diff --git a/arch/arm64/boot/dts/nuvoton/ma35d1.dtsi b/arch/arm64/boot/dts/nuvoton/ma35d1.dtsi
index 7228ad4735b5..28488889f564 100644
--- a/arch/arm64/boot/dts/nuvoton/ma35d1.dtsi
+++ b/arch/arm64/boot/dts/nuvoton/ma35d1.dtsi
@@ -372,6 +372,78 @@ uart15: serial@407f0000 {
 			status = "disabled";
 		};
 
+		i2c0: i2c@40800000 {
+			compatible = "nuvoton,ma35d1-i2c";
+			reg = <0x0 0x40800000 0x0 0x1000>;
+			interrupts = <GIC_SPI 13 IRQ_TYPE_LEVEL_HIGH>;
+			clocks = <&clk I2C0_GATE>;
+			clock-frequency = <100000>;
+			resets = <&sys MA35D1_RESET_I2C0>;
+			status = "disabled";
+			#address-cells = <1>;
+			#size-cells = <0>;
+		};
+
+		i2c1: i2c@40810000 {
+			compatible = "nuvoton,ma35d1-i2c";
+			reg = <0x0 0x40810000 0x0 0x1000>;
+			interrupts = <GIC_SPI 69 IRQ_TYPE_LEVEL_HIGH>;
+			clocks = <&clk I2C1_GATE>;
+			clock-frequency = <100000>;
+			resets = <&sys MA35D1_RESET_I2C1>;
+			status = "disabled";
+			#address-cells = <1>;
+			#size-cells = <0>;
+		};
+
+		i2c2: i2c@40820000 {
+			compatible = "nuvoton,ma35d1-i2c";
+			reg = <0x0 0x40820000 0x0 0x1000>;
+			interrupts = <GIC_SPI 97 IRQ_TYPE_LEVEL_HIGH>;
+			clocks = <&clk I2C2_GATE>;
+			clock-frequency = <100000>;
+			resets = <&sys MA35D1_RESET_I2C2>;
+			status = "disabled";
+			#address-cells = <1>;
+			#size-cells = <0>;
+		};
+
+		i2c3: i2c@40830000 {
+			compatible = "nuvoton,ma35d1-i2c";
+			reg = <0x0 0x40830000 0x0 0x1000>;
+			interrupts = <GIC_SPI 98 IRQ_TYPE_LEVEL_HIGH>;
+			clocks = <&clk I2C3_GATE>;
+			clock-frequency = <100000>;
+			resets = <&sys MA35D1_RESET_I2C3>;
+			status = "disabled";
+			#address-cells = <1>;
+			#size-cells = <0>;
+		};
+
+		i2c4: i2c@40840000 {
+			compatible = "nuvoton,ma35d1-i2c";
+			reg = <0x0 0x40840000 0x0 0x1000>;
+			interrupts = <GIC_SPI 123 IRQ_TYPE_LEVEL_HIGH>;
+			clocks = <&clk I2C4_GATE>;
+			clock-frequency = <100000>;
+			resets = <&sys MA35D1_RESET_I2C4>;
+			status = "disabled";
+			#address-cells = <1>;
+			#size-cells = <0>;
+		};
+
+		i2c5: i2c@40850000 {
+			compatible = "nuvoton,ma35d1-i2c";
+			reg = <0x0 0x40850000 0x0 0x1000>;
+			interrupts = <GIC_SPI 124 IRQ_TYPE_LEVEL_HIGH>;
+			clocks = <&clk I2C5_GATE>;
+			clock-frequency = <100000>;
+			resets = <&sys MA35D1_RESET_I2C5>;
+			status = "disabled";
+			#address-cells = <1>;
+			#size-cells = <0>;
+		};
+
 		uart16: serial@40880000 {
 			compatible = "nuvoton,ma35d1-uart";
 			reg = <0x0 0x40880000 0x0 0x100>;
-- 
2.34.1


