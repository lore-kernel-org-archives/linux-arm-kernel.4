Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 785BD606A68A
	for <linux-arm-kernel@archiver.kernel.org>; Mon,  7 Dec 2026 12:31:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=VaCYOx5b;
	dkim=pass (1024-bit key) header.d=rock-chips.com header.i=@rock-chips.com header.a=rsa-sha256 header.s=default header.b=NuIL5I5E
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-Id:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=xY6DFccX4FNA2MZDY1VnCQTrbmPMkqx/s2WCVTk9uWw=; b=VaCYOx5bfUJ7Yq
	kbcqd/P+NK+vPP+0iBSa97R7IXctJEXJkUxGVV7KKzSK3rpvpNGk6XhZ7KI+orFDZy2SGfNaG2iwL
	D0joSqKicnZLUlbTxbgrDoI4XOjtX23o3SEQBjsWELH/bohjqkUiY7nRj0J5AKPaird7I3XSN1VXg
	crRtdgq+G9r12UpO+MHIFQQYb7f2bpqjVW5I1Obfl1i/bcocvN5X8F3h94RmQOtjWbatt5HZvVjM3
	ZxIC1nu6KI8+gACx0raGTji+izGxDV8eXdiPckQmQu3BGDTCFf+lzKSRwWeGdG6QZtbos18LjxLXk
	w5wwPOIGwkXQDptDNU5Q==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaXrs-00000005cIO-0Fkp;
	Mon, 07 Dec 2026 12:30:56 +0000
Received: from mail-m128156.netease.com ([103.209.128.156])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaXrm-00000005cBw-1PlD;
	Mon, 07 Dec 2026 12:30:52 +0000
Received: from zyb-HP-ProDesk-680-G2-MT.. (unknown [61.154.14.86])
	by smtp.qiye.163.com (Hmail) with ESMTP id 7002b623d;
	Mon, 7 Dec 2026 20:30:46 +0800 (GMT+08:00)
From: Damon Ding <damon.ding@rock-chips.com>
To: Nicolas Frattaroli <nicolas.frattaroli@collabora.com>,
	=?UTF-8?q?Uwe=20Kleine-K=C3=B6nig?= <ukleinek@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Heiko Stuebner <heiko@sntech.de>,
	William Breathitt Gray <wbg@kernel.org>,
	Lee Jones <lee@kernel.org>
Cc: Amin Gattout <amin.gattout@gmail.com>,
	Sebastian Reichel <sebastian.reichel@collabora.com>,
	Michael Riesch <michael.riesch@collabora.com>,
	Alexey Charkov <alchark@flipper.net>,
	Detlev Casanova <detlev.casanova@collabora.com>,
	Shawn Lin <shawn.lin@rock-chips.com>,
	Chaoyi Chen <chaoyi.chen@rock-chips.com>,
	Cristian Ciocaltea <cristian.ciocaltea@collabora.com>,
	linux-rockchip@lists.infradead.org,
	linux-pwm@vger.kernel.org,
	linux-iio@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	mfd@lists.linux.dev,
	Damon Ding <damon.ding@rock-chips.com>
Subject: [PATCH v6 5/5] arm64: dts: rockchip: add PWM nodes to RK3576 SoC dtsi
Date: Mon,  7 Dec 2026 20:30:26 +0800
Message-Id: <20261207123026.2491912-6-damon.ding@rock-chips.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261207123026.2491912-1-damon.ding@rock-chips.com>
References: <20261207123026.2491912-1-damon.ding@rock-chips.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-HM-Tid: 0aa2507c31d403a8kunmc4eca8ca24fe00
X-HM-MType: 1
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVkaQ08aVhoYT04eThhMHhpLS1YVFA
	kWGhdVEwETFhoSFyQUDg9ZV1kYEgtZQVlNSlVKTk9VSk9VQ01ZV1kWGg8SFR0UWUFZT0tIVUpLSE
	pKQk1VSktLVUpCWQY+
DKIM-Signature: a=rsa-sha256;
	b=NuIL5I5EbfRyTeJGltcf202BZKxjvUGtr3eH+4cVl7rG0qwPFi1xBEJqRzVQYmLtCCINPPaJ4Dv1RGDRUwX2UrW0K0OmKLBSiCoZwEdZlbw6UbGzOIM7qyewXribkuIQ0A/mxYDCxs+jqKoJkJK6NGKKW3rge6wOTUUuZaBORmc=; c=relaxed/relaxed; s=default; d=rock-chips.com; v=1;
	bh=xY6DFccX4FNA2MZDY1VnCQTrbmPMkqx/s2WCVTk9uWw=;
	h=date:mime-version:subject:message-id:from;
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261207_043050_703434_A9EC6861 
X-CRM114-Status: UNSURE (   8.71  )
X-CRM114-Notice: Please train this message.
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
X-Spam-Status: No, score=-15.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,UNWANTED_LANGUAGE_BODY,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Nicolas Frattaroli <nicolas.frattaroli@collabora.com>

The RK3576 SoC features three distinct PWM controllers, with variable
numbers of channels. Add each channel as a separate node to the SoC's
device tree.

Each channel is modelled as a multi-function controller node carrying
the shared resources. Its function children use a suffix:
"<channel>_output" for PWM generation and "<channel>_capture" for
capture.

Signed-off-by: Nicolas Frattaroli <nicolas.frattaroli@collabora.com>
Signed-off-by: Damon Ding <damon.ding@rock-chips.com>

---

Changes in v6:
- Model each channel as a PWMv4 controller node with function child nodes.
- Add a PWM generation child and a capture child per channel.
---
 arch/arm64/boot/dts/rockchip/rk3576.dtsi | 400 +++++++++++++++++++++++
 1 file changed, 400 insertions(+)

diff --git a/arch/arm64/boot/dts/rockchip/rk3576.dtsi b/arch/arm64/boot/dts/rockchip/rk3576.dtsi
index 9d9e9d7868a0..5a87511ef667 100644
--- a/arch/arm64/boot/dts/rockchip/rk3576.dtsi
+++ b/arch/arm64/boot/dts/rockchip/rk3576.dtsi
@@ -1047,6 +1047,56 @@ uart1: serial@27310000 {
 			status = "disabled";
 		};
 
+		pwm0_2ch_0: pwm@27330000 {
+			compatible = "rockchip,rk3576-pwm";
+			reg = <0x0 0x27330000 0x0 0x1000>;
+			clocks = <&cru CLK_PMU1PWM>, <&cru PCLK_PMU1PWM>,
+				 <&cru CLK_PMU1PWM_OSC>, <&cru CLK_PMU1PWM_RC>;
+			clock-names = "pwm", "pclk", "osc", "rc";
+			interrupts = <GIC_SPI 100 IRQ_TYPE_LEVEL_HIGH>;
+			#address-cells = <0>;
+			#size-cells = <0>;
+			status = "disabled";
+
+			pwm0_2ch_0_output: pwm {
+				compatible = "rockchip,rk3576-pwm-output";
+				pinctrl-names = "default";
+				pinctrl-0 = <&pwm0m0_ch0>;
+				#pwm-cells = <3>;
+				status = "disabled";
+			};
+
+			pwm0_2ch_0_capture: capture {
+				compatible = "rockchip,rk3576-pwm-capture";
+				status = "disabled";
+			};
+		};
+
+		pwm0_2ch_1: pwm@27331000 {
+			compatible = "rockchip,rk3576-pwm";
+			reg = <0x0 0x27331000 0x0 0x1000>;
+			clocks = <&cru CLK_PMU1PWM>, <&cru PCLK_PMU1PWM>,
+				 <&cru CLK_PMU1PWM_OSC>, <&cru CLK_PMU1PWM_RC>;
+			clock-names = "pwm", "pclk", "osc", "rc";
+			interrupts = <GIC_SPI 101 IRQ_TYPE_LEVEL_HIGH>;
+			#address-cells = <0>;
+			#size-cells = <0>;
+			status = "disabled";
+
+			pwm0_2ch_1_output: pwm {
+				compatible = "rockchip,rk3576-pwm-output";
+				pinctrl-names = "default";
+				pinctrl-0 = <&pwm0m0_ch1>;
+				#pwm-cells = <3>;
+				status = "disabled";
+			};
+
+			pwm0_2ch_1_capture: capture {
+				compatible = "rockchip,rk3576-pwm-capture";
+				status = "disabled";
+			};
+		};
+
 		pmu: power-management@27380000 {
 			compatible = "rockchip,rk3576-pmu", "syscon", "simple-mfd";
 			reg = <0x0 0x27380000 0x0 0x800>;
@@ -2809,6 +2859,356 @@ uart9: serial@2adc0000 {
 			status = "disabled";
 		};
 
+		pwm1_6ch_0: pwm@2add0000 {
+			compatible = "rockchip,rk3576-pwm";
+			reg = <0x0 0x2add0000 0x0 0x1000>;
+			clocks = <&cru CLK_PWM1>, <&cru PCLK_PWM1>,
+				 <&cru CLK_OSC_PWM1>, <&cru CLK_RC_PWM1>;
+			clock-names = "pwm", "pclk", "osc", "rc";
+			interrupts = <GIC_SPI 102 IRQ_TYPE_LEVEL_HIGH>;
+			#address-cells = <0>;
+			#size-cells = <0>;
+			status = "disabled";
+
+			pwm1_6ch_0_output: pwm {
+				compatible = "rockchip,rk3576-pwm-output";
+				pinctrl-names = "default";
+				pinctrl-0 = <&pwm1m0_ch0>;
+				#pwm-cells = <3>;
+				status = "disabled";
+			};
+
+			pwm1_6ch_0_capture: capture {
+				compatible = "rockchip,rk3576-pwm-capture";
+				status = "disabled";
+			};
+		};
+
+		pwm1_6ch_1: pwm@2add1000 {
+			compatible = "rockchip,rk3576-pwm";
+			reg = <0x0 0x2add1000 0x0 0x1000>;
+			clocks = <&cru CLK_PWM1>, <&cru PCLK_PWM1>,
+				 <&cru CLK_OSC_PWM1>, <&cru CLK_RC_PWM1>;
+			clock-names = "pwm", "pclk", "osc", "rc";
+			interrupts = <GIC_SPI 103 IRQ_TYPE_LEVEL_HIGH>;
+			#address-cells = <0>;
+			#size-cells = <0>;
+			status = "disabled";
+
+			pwm1_6ch_1_output: pwm {
+				compatible = "rockchip,rk3576-pwm-output";
+				pinctrl-names = "default";
+				pinctrl-0 = <&pwm1m0_ch1>;
+				#pwm-cells = <3>;
+				status = "disabled";
+			};
+
+			pwm1_6ch_1_capture: capture {
+				compatible = "rockchip,rk3576-pwm-capture";
+				status = "disabled";
+			};
+		};
+
+		pwm1_6ch_2: pwm@2add2000 {
+			compatible = "rockchip,rk3576-pwm";
+			reg = <0x0 0x2add2000 0x0 0x1000>;
+			clocks = <&cru CLK_PWM1>, <&cru PCLK_PWM1>,
+				 <&cru CLK_OSC_PWM1>, <&cru CLK_RC_PWM1>;
+			clock-names = "pwm", "pclk", "osc", "rc";
+			interrupts = <GIC_SPI 104 IRQ_TYPE_LEVEL_HIGH>;
+			#address-cells = <0>;
+			#size-cells = <0>;
+			status = "disabled";
+
+			pwm1_6ch_2_output: pwm {
+				compatible = "rockchip,rk3576-pwm-output";
+				pinctrl-names = "default";
+				pinctrl-0 = <&pwm1m0_ch2>;
+				#pwm-cells = <3>;
+				status = "disabled";
+			};
+
+			pwm1_6ch_2_capture: capture {
+				compatible = "rockchip,rk3576-pwm-capture";
+				status = "disabled";
+			};
+		};
+
+		pwm1_6ch_3: pwm@2add3000 {
+			compatible = "rockchip,rk3576-pwm";
+			reg = <0x0 0x2add3000 0x0 0x1000>;
+			clocks = <&cru CLK_PWM1>, <&cru PCLK_PWM1>,
+				 <&cru CLK_OSC_PWM1>, <&cru CLK_RC_PWM1>;
+			clock-names = "pwm", "pclk", "osc", "rc";
+			interrupts = <GIC_SPI 105 IRQ_TYPE_LEVEL_HIGH>;
+			#address-cells = <0>;
+			#size-cells = <0>;
+			status = "disabled";
+
+			pwm1_6ch_3_output: pwm {
+				compatible = "rockchip,rk3576-pwm-output";
+				pinctrl-names = "default";
+				pinctrl-0 = <&pwm1m0_ch3>;
+				#pwm-cells = <3>;
+				status = "disabled";
+			};
+
+			pwm1_6ch_3_capture: capture {
+				compatible = "rockchip,rk3576-pwm-capture";
+				status = "disabled";
+			};
+		};
+
+		pwm1_6ch_4: pwm@2add4000 {
+			compatible = "rockchip,rk3576-pwm";
+			reg = <0x0 0x2add4000 0x0 0x1000>;
+			clocks = <&cru CLK_PWM1>, <&cru PCLK_PWM1>,
+				 <&cru CLK_OSC_PWM1>, <&cru CLK_RC_PWM1>;
+			clock-names = "pwm", "pclk", "osc", "rc";
+			interrupts = <GIC_SPI 106 IRQ_TYPE_LEVEL_HIGH>;
+			#address-cells = <0>;
+			#size-cells = <0>;
+			status = "disabled";
+
+			pwm1_6ch_4_output: pwm {
+				compatible = "rockchip,rk3576-pwm-output";
+				pinctrl-names = "default";
+				pinctrl-0 = <&pwm1m0_ch4>;
+				#pwm-cells = <3>;
+				status = "disabled";
+			};
+
+			pwm1_6ch_4_capture: capture {
+				compatible = "rockchip,rk3576-pwm-capture";
+				status = "disabled";
+			};
+		};
+
+		pwm1_6ch_5: pwm@2add5000 {
+			compatible = "rockchip,rk3576-pwm";
+			reg = <0x0 0x2add5000 0x0 0x1000>;
+			clocks = <&cru CLK_PWM1>, <&cru PCLK_PWM1>,
+				 <&cru CLK_OSC_PWM1>, <&cru CLK_RC_PWM1>;
+			clock-names = "pwm", "pclk", "osc", "rc";
+			interrupts = <GIC_SPI 107 IRQ_TYPE_LEVEL_HIGH>;
+			#address-cells = <0>;
+			#size-cells = <0>;
+			status = "disabled";
+
+			pwm1_6ch_5_output: pwm {
+				compatible = "rockchip,rk3576-pwm-output";
+				pinctrl-names = "default";
+				pinctrl-0 = <&pwm1m0_ch5>;
+				#pwm-cells = <3>;
+				status = "disabled";
+			};
+
+			pwm1_6ch_5_capture: capture {
+				compatible = "rockchip,rk3576-pwm-capture";
+				status = "disabled";
+			};
+		};
+
+		pwm2_8ch_0: pwm@2ade0000 {
+			compatible = "rockchip,rk3576-pwm";
+			reg = <0x0 0x2ade0000 0x0 0x1000>;
+			clocks = <&cru CLK_PWM2>, <&cru PCLK_PWM2>,
+				 <&cru CLK_OSC_PWM2>, <&cru CLK_RC_PWM2>;
+			clock-names = "pwm", "pclk", "osc", "rc";
+			interrupts = <GIC_SPI 108 IRQ_TYPE_LEVEL_HIGH>;
+			#address-cells = <0>;
+			#size-cells = <0>;
+			status = "disabled";
+
+			pwm2_8ch_0_output: pwm {
+				compatible = "rockchip,rk3576-pwm-output";
+				pinctrl-names = "default";
+				pinctrl-0 = <&pwm2m0_ch0>;
+				#pwm-cells = <3>;
+				status = "disabled";
+			};
+
+			pwm2_8ch_0_capture: capture {
+				compatible = "rockchip,rk3576-pwm-capture";
+				status = "disabled";
+			};
+		};
+
+		pwm2_8ch_1: pwm@2ade1000 {
+			compatible = "rockchip,rk3576-pwm";
+			reg = <0x0 0x2ade1000 0x0 0x1000>;
+			clocks = <&cru CLK_PWM2>, <&cru PCLK_PWM2>,
+				 <&cru CLK_OSC_PWM2>, <&cru CLK_RC_PWM2>;
+			clock-names = "pwm", "pclk", "osc", "rc";
+			interrupts = <GIC_SPI 109 IRQ_TYPE_LEVEL_HIGH>;
+			#address-cells = <0>;
+			#size-cells = <0>;
+			status = "disabled";
+
+			pwm2_8ch_1_output: pwm {
+				compatible = "rockchip,rk3576-pwm-output";
+				pinctrl-names = "default";
+				pinctrl-0 = <&pwm2m0_ch1>;
+				#pwm-cells = <3>;
+				status = "disabled";
+			};
+
+			pwm2_8ch_1_capture: capture {
+				compatible = "rockchip,rk3576-pwm-capture";
+				status = "disabled";
+			};
+		};
+
+		pwm2_8ch_2: pwm@2ade2000 {
+			compatible = "rockchip,rk3576-pwm";
+			reg = <0x0 0x2ade2000 0x0 0x1000>;
+			clocks = <&cru CLK_PWM2>, <&cru PCLK_PWM2>,
+				 <&cru CLK_OSC_PWM2>, <&cru CLK_RC_PWM2>;
+			clock-names = "pwm", "pclk", "osc", "rc";
+			interrupts = <GIC_SPI 110 IRQ_TYPE_LEVEL_HIGH>;
+			#address-cells = <0>;
+			#size-cells = <0>;
+			status = "disabled";
+
+			pwm2_8ch_2_output: pwm {
+				compatible = "rockchip,rk3576-pwm-output";
+				pinctrl-names = "default";
+				pinctrl-0 = <&pwm2m0_ch2>;
+				#pwm-cells = <3>;
+				status = "disabled";
+			};
+
+			pwm2_8ch_2_capture: capture {
+				compatible = "rockchip,rk3576-pwm-capture";
+				status = "disabled";
+			};
+		};
+
+		pwm2_8ch_3: pwm@2ade3000 {
+			compatible = "rockchip,rk3576-pwm";
+			reg = <0x0 0x2ade3000 0x0 0x1000>;
+			clocks = <&cru CLK_PWM2>, <&cru PCLK_PWM2>,
+				 <&cru CLK_OSC_PWM2>, <&cru CLK_RC_PWM2>;
+			clock-names = "pwm", "pclk", "osc", "rc";
+			interrupts = <GIC_SPI 111 IRQ_TYPE_LEVEL_HIGH>;
+			#address-cells = <0>;
+			#size-cells = <0>;
+			status = "disabled";
+
+			pwm2_8ch_3_output: pwm {
+				compatible = "rockchip,rk3576-pwm-output";
+				pinctrl-names = "default";
+				pinctrl-0 = <&pwm2m0_ch3>;
+				#pwm-cells = <3>;
+				status = "disabled";
+			};
+
+			pwm2_8ch_3_capture: capture {
+				compatible = "rockchip,rk3576-pwm-capture";
+				status = "disabled";
+			};
+		};
+
+		pwm2_8ch_4: pwm@2ade4000 {
+			compatible = "rockchip,rk3576-pwm";
+			reg = <0x0 0x2ade4000 0x0 0x1000>;
+			clocks = <&cru CLK_PWM2>, <&cru PCLK_PWM2>,
+				 <&cru CLK_OSC_PWM2>, <&cru CLK_RC_PWM2>;
+			clock-names = "pwm", "pclk", "osc", "rc";
+			interrupts = <GIC_SPI 112 IRQ_TYPE_LEVEL_HIGH>;
+			#address-cells = <0>;
+			#size-cells = <0>;
+			status = "disabled";
+
+			pwm2_8ch_4_output: pwm {
+				compatible = "rockchip,rk3576-pwm-output";
+				pinctrl-names = "default";
+				pinctrl-0 = <&pwm2m0_ch4>;
+				#pwm-cells = <3>;
+				status = "disabled";
+			};
+
+			pwm2_8ch_4_capture: capture {
+				compatible = "rockchip,rk3576-pwm-capture";
+				status = "disabled";
+			};
+		};
+
+		pwm2_8ch_5: pwm@2ade5000 {
+			compatible = "rockchip,rk3576-pwm";
+			reg = <0x0 0x2ade5000 0x0 0x1000>;
+			clocks = <&cru CLK_PWM2>, <&cru PCLK_PWM2>,
+				 <&cru CLK_OSC_PWM2>, <&cru CLK_RC_PWM2>;
+			clock-names = "pwm", "pclk", "osc", "rc";
+			interrupts = <GIC_SPI 113 IRQ_TYPE_LEVEL_HIGH>;
+			#address-cells = <0>;
+			#size-cells = <0>;
+			status = "disabled";
+
+			pwm2_8ch_5_output: pwm {
+				compatible = "rockchip,rk3576-pwm-output";
+				pinctrl-names = "default";
+				pinctrl-0 = <&pwm2m0_ch5>;
+				#pwm-cells = <3>;
+				status = "disabled";
+			};
+
+			pwm2_8ch_5_capture: capture {
+				compatible = "rockchip,rk3576-pwm-capture";
+				status = "disabled";
+			};
+		};
+
+		pwm2_8ch_6: pwm@2ade6000 {
+			compatible = "rockchip,rk3576-pwm";
+			reg = <0x0 0x2ade6000 0x0 0x1000>;
+			clocks = <&cru CLK_PWM2>, <&cru PCLK_PWM2>,
+				 <&cru CLK_OSC_PWM2>, <&cru CLK_RC_PWM2>;
+			clock-names = "pwm", "pclk", "osc", "rc";
+			interrupts = <GIC_SPI 114 IRQ_TYPE_LEVEL_HIGH>;
+			#address-cells = <0>;
+			#size-cells = <0>;
+			status = "disabled";
+
+			pwm2_8ch_6_output: pwm {
+				compatible = "rockchip,rk3576-pwm-output";
+				pinctrl-names = "default";
+				pinctrl-0 = <&pwm2m0_ch6>;
+				#pwm-cells = <3>;
+				status = "disabled";
+			};
+
+			pwm2_8ch_6_capture: capture {
+				compatible = "rockchip,rk3576-pwm-capture";
+				status = "disabled";
+			};
+		};
+
+		pwm2_8ch_7: pwm@2ade7000 {
+			compatible = "rockchip,rk3576-pwm";
+			reg = <0x0 0x2ade7000 0x0 0x1000>;
+			clocks = <&cru CLK_PWM2>, <&cru PCLK_PWM2>,
+				 <&cru CLK_OSC_PWM2>, <&cru CLK_RC_PWM2>;
+			clock-names = "pwm", "pclk", "osc", "rc";
+			interrupts = <GIC_SPI 115 IRQ_TYPE_LEVEL_HIGH>;
+			#address-cells = <0>;
+			#size-cells = <0>;
+			status = "disabled";
+
+			pwm2_8ch_7_output: pwm {
+				compatible = "rockchip,rk3576-pwm-output";
+				pinctrl-names = "default";
+				pinctrl-0 = <&pwm2m0_ch7>;
+				#pwm-cells = <3>;
+				status = "disabled";
+			};
+
+			pwm2_8ch_7_capture: capture {
+				compatible = "rockchip,rk3576-pwm-capture";
+				status = "disabled";
+			};
+		};
+
 		saradc: adc@2ae00000 {
 			compatible = "rockchip,rk3576-saradc", "rockchip,rk3588-saradc";
 			reg = <0x0 0x2ae00000 0x0 0x10000>;
-- 
2.34.1


