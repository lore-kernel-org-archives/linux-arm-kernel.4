Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 33D37606A327
	for <linux-arm-kernel@archiver.kernel.org>; Wed,  2 Dec 2026 15:43:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=0EZUAduO;
	dkim=pass (2048-bit key, unprotected) header.d=matheusmbar.com header.i=@matheusmbar.com header.a=rsa-sha256 header.s=fm3 header.b=x5qYIpRv;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm3 header.b=5Nj7UTZI
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=Wah0LUbVD0nIcXpsbnBA971WXOK2BCjosCKmzCQCGAs=; b=0EZUAduOgxKpZN
	zu1hHsQjLRsBC4a0dud08/5Hmq3Fz2ksyrHGV3yMQ4WPbGb9dzJhCmdZXV0NxoncW6Uvf56+UTVjb
	MDZhDGr5JXii3kojijzicag4+rxAcJbkDGVEIPCKaof5kKKq4yoB8roN4EJ7MOzpLqh3nNZNlt4Wk
	JP5Xfmc3vlgI4KXo13sjBrd0Tyfhfjx1WCVamLppLaGyGgiz0+A1lqP1Dv8Us/0WoKCh4KhO684D5
	Sg9/ffTJjMVbCTC0uoDts7ynUnDEVeabEC2QUEQs+KmhuYu9liQd/kaZeFWWYD7A7nUEUuykIb9E4
	8MMKvSzw9+iAMme9cncg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYmUO-0000000C16M-1yi5;
	Wed, 02 Dec 2026 15:43:24 +0000
Received: from fout-a1-smtp.messagingengine.com ([103.168.172.144])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYmUJ-0000000C14d-2qEp
	for linux-arm-kernel@lists.infradead.org;
	Wed, 02 Dec 2026 15:43:23 +0000
Received: from phl-compute-03.internal (phl-compute-03.internal [10.202.2.43])
	by mailfout.phl.internal (Postfix) with ESMTP id E5190EC1150
	for <linux-arm-kernel@lists.infradead.org>; Wed,  2 Dec 2026 10:43:18 -0500 (EST)
Received: from phl-frontend-04 ([10.202.2.163])
  by phl-compute-03.internal (MEProxy); Wed, 02 Dec 2026 10:43:18 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=matheusmbar.com;
	 h=cc:cc:content-transfer-encoding:content-type:content-type
	:date:date:from:from:in-reply-to:in-reply-to:message-id
	:mime-version:references:reply-to:subject:subject:to:to; s=fm3;
	 t=1796226198; x=1796312598; bh=Wah0LUbVD0nIcXpsbnBA971WXOK2BCjo
	sCKmzCQCGAs=; b=x5qYIpRvvbQYDIy5re/pUSWtrnmjVD8XFZq8Kzs/m7JRTZFN
	1LEy3uw1Cy3if2Dw7oI7cndynNWt9nBZo7Y0z/VK3q4bFiWwpvI/4SexpZ5RaZte
	sX3biBkGPlQf7Nq7JzRiCh5ofIReg0oS6OutQz/5P6bh5ECI47s9tiXh/kg9JFX5
	8RKhCzjTdpQCZM4llNOXjfogS42YumUfNAXGGmm0e/RqVTa/jC7HN4mhKP6Gcb3O
	C+1Ei6BVnUdn/q9sYXqAGTkiMwOR/oWjLZZeB+mkQWeUIv+WKYM4tSn2fuFTRQRS
	Cqpe+0mZvyJdgx64nPYwB0/749hWghxx0IlnNg==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to:x-me-proxy
	:x-me-sender:x-me-sender:x-sasl-enc; s=fm3; t=1796226198; x=
	1796312598; bh=Wah0LUbVD0nIcXpsbnBA971WXOK2BCjosCKmzCQCGAs=; b=5
	Nj7UTZIRYDKiEcUGlrVUwvRJ3nOvKhaUJgkoO0CyESiuRw/h6dwJSh3qaxCo32Pf
	tx2AG+C2yJEsQV2prZlv0DqAvSO5vziaSTKssa+0cP2JGPQE+EIIQu7N1jTCWH/D
	cutAURyQbxFvr76vBVIGBv/o7dqjWg135BxATq+Av8v3jeY2//hrSqH2L23NCbNP
	deQZ8FxcEXlrSfi2z66DsNooiQbzbRnpgFrrZLYhSE9xWUuWpDZ2rPNYN1qMi5Ch
	j/yldwnuFroZwt6VzfqThsu7J2NMawlW1oZJwUmenQfDydGJUTOcmHN2BtRBD9P1
	6/etHezt5LhA/UMlgMDbg==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=matheusmbar.com a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796226198; d=matheusmbar.com;
	mf=PGNvZGVAbWF0aGV1c21iYXIuY29tPg==;
	rt=PGxpbnV4LWFybS1rZXJuZWxAbGlzdHMuaW5mcmFkZWFkLm9yZz4=;
	s=fm3:rsa-sha256:ieShaueE1rmMcMJdbCTKfVSb9Vf+Sw8GXuNeJeBMYnstPO6
	c6LN9Z+8Ujt3VOWwC4JoHVfuLO1ZlUxzSEWRX3djSwytFYngahXkpWgnLkox4yPm
	VId4ytWhLDiMr3XI3JvzW/D8W+7WHnuOfEB0GC+0mWlly0Vu22hwKaQ31j0O42rr
	JOOr+cGYbWNNJkCPTwhdlMT4Ue/sCGBJrLwOZEq1ARHK+j/tMZmjy8QwDQ95eqyg
	vuHiyuwRW8aACbRXaITmksBLyWSJTWPUrg8H3SEzr8PxHKHWgDyZpDZbWWB86zPN
	EbDpxIZFZ2J7niZtsrxxJAYjTGN8LtwQp0+kr0Q==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-transfer-encoding,content-type,date,feedback-id,
	from,in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:sj//WaZTCfqotIAvisKjJspH9iGXZn6Fhs2Gfgbssac=:AeQoLxiPRUYGQM4EsvC+mG6CNmyAgGo6ctM70guj7TI=;
X-ME-Sender: <xms:ljwQa78cnU7XhPKT-opY8HHOED1CMbTYVEWI8a6acebpJvJAsHQnig>
    <xme:ljwQazmqsblMFuT0RQYMIBCnjkiQChcy4Zl9bvI6k1yfi9WbCClC5_5biDw0jddW6
    -yzntaTRpX92cde5R_MFs3eFsfyS2TpK6dGaebl80aMel3vMDtuwV0>
X-ME-Received: <xmr:ljwQa2DL69m6zh18yVVXEv9J9QOYL262dE2eUK4XpF1QGn6MUJ4n0VZKRK3LHQs>
X-ME-Proxy-Cause: dmFkZTGuPNbRVUqdinJ+fd/rX4EuFCgZy4lK76pVHw/f9CQO7Cz+qMGz3mTrVZ0OANIzfS
    XEYU8X8acMSANzo25JgLt+L6DUI99HHIsbgREU/mAeu+N3FCENt0x/Q240DcNt/fnwmFKn
    1AaAT5/fBNzk0mjPmr+kiov23k5p+60nOgg1bN/UIZOjMM7JO+LPhzuvHclEcQu/85lmgV
    v9cWIy4akqFX0PQWpUIiuQm9vCN6iXPU7TJ2OwdMMoIp6ZGurd2Gqcut5rhVM+8FRsm1PQ
    IbxvO4baenipsXMxJT5oOsQnm/m84ZMS12MCsqKyzvRRgBvVopD24/LcJIZOr3jId7OrlC
    oT3gvIHppx1ssjBZdGwqAveyntZS4yg92BtMDCkS60GTxGujHN8gEPEHP+0Fush/N336yr
    C6U28xegm0MMY6I0PO69VCX287U9wW1y/t4juVckcpmvTSfCH/NtX7ta0QdthbiqMqYJ89
    f7Gpbo1df5h2HeevPqe9VU2v5RSDPIq71qz2DpXTg4gpinc239IOcgyeabJUTvVwBuJWOo
    NO9J3Lh4erf1K8h9+KfSHfu2sYF+kwDigHpyvdtjf54F3IbrbPSqK/7D0Qz1h50LQODmlX
    /8mUCndsdq2+3f5bkjVWqLME5Ydz5A82zIC8JCg0ZEfc3217K/cLhhOyRUww
X-ME-Proxy: <xmx:ljwQa8VCzxsMh7W2h_GO_Wi7XO6XCzYWiJr1RKSnck89Cl2rVgFJFQ>
    <xmx:ljwQa0-lKTmqda900jBe3CBRWBZXiUTN2uohG9VPYCmRhXBlUQLwEw>
    <xmx:ljwQa-SZwtrN6-_8gDJgHzFsvZesMpA-7Fa-Z96WGYnRG7q2c2hUqA>
    <xmx:ljwQa5T02NfXkRxtsjqVqUMHaXnVXtuq64fIMXHF4Px0XvJ8j61y-A>
    <xmx:ljwQa-IxirDqrssun-p-XgtZLKSdOQIbbzxieyBqgHuSigDmVhgWr9A0>
Feedback-ID: i91de4862:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Wed,
 2 Dec 2026 10:43:10 -0500 (EST)
From: Matheus Barbosa <code@matheusmbar.com>
Date: Wed, 02 Dec 2026 12:42:21 -0300
Subject: [PATCH 4/4] arm64: dts: ti: k3-am69-aquila: Add Lotus carrier
 board
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261202-am69-aquila-v1-4-b0cc598db8e1@toradex.com>
References: <20261202-am69-aquila-v1-0-b0cc598db8e1@toradex.com>
In-Reply-To: <20261202-am69-aquila-v1-0-b0cc598db8e1@toradex.com>
To: Nishanth Menon <nm@ti.com>, Vignesh Raghavendra <vigneshr@ti.com>, 
 Tero Kristo <kristo@kernel.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-kernel@lists.infradead.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, Matheus Barbosa <matheus.barbosa@toradex.com>, 
 Leonardo Costa <leonardo.costa@toradex.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796226155; l=14693;
 i=matheus.barbosa@toradex.com; s=20261126; h=from:subject:message-id;
 bh=RSQgTTbdBaPtJA//67/K9GmyElPx9igm5wgm68xray8=;
 b=xTwbiUHMpfRVWzWZh8AlrmqMro5TlkqYV5o1G8a/trF0H+wrW4Yy8/A0oNz3/EfsN4m9aXILe
 fy+vyo0gi+vDLVTD+GO/z9C/SkAdWGQ1VkQvZGfSJxtprTq5O7hvWxH
X-Developer-Key: i=matheus.barbosa@toradex.com; a=ed25519;
 pk=nbRbrhyVEeV4PdOEJwdbmmXZlxYfdmLcWcWWHCJsIbQ=
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261202_074319_868094_D9E70E7E 
X-CRM114-Status: GOOD (  17.07  )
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
X-Spam-Status: No, score=-18.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Matheus Barbosa <matheus.barbosa@toradex.com>

Add support for the Aquila AM69 SoM mated with the Lotus Carrier Board.
Lotus is a carrier board for the Aquila family featuring a small form
factor (Nano-ITX 120mm x 120mm) and built for volume production.

It features 1x 1Gbit/s Ethernet, 1x 10Gbit/s SFP+ cage, 2x RS-485 (Isolated
and Non-Isolated), 4x CAN (3x Non-Isolated, 1x Isolated), 3x isolated
digital I/O, 1x CSI, 1x DSI, 1x TPM 2.0 chip, 1x microSD slot,
1x USB-C DRP, 1x USB 3 hub, DisplayPort through a Mini DP connector,
1x M.2 Key-B slot with USB / SIM card connector for a modem and
1x M.2 Key-M slot for NVMe SSD.

Route CPSW9G port 2 to SERDES2 lane 3 for the ETH_2 SFP+ cage (10 Gbps).
No other SGMII port can be routed into SERDES1 lane 3, so MSP_9 is unused.

Link: https://www.toradex.com/computer-on-modules/aquila-arm-family/ti-am69
Link: https://www.toradex.com/products/carrier-board/lotus
Co-developed-by: Leonardo Costa <leonardo.costa@toradex.com>
Signed-off-by: Leonardo Costa <leonardo.costa@toradex.com>
Signed-off-by: Matheus Barbosa <matheus.barbosa@toradex.com>
---

The description of main_cpsw0_port2 matches the hardware: the SFP+ cage
is wired to CPSW9G port 2 through SERDES2 lane 3, and "10gbase-r" is the
correct phy-mode for it. The binding already accepts it, and dtbs_check
is clean.

Driver support for 10GBASE-R in am65-cpsw-nuss and phy-gmii-sel is under
review on netdev:
https://lore.kernel.org/all/20261130-v1-aquila-am69-add-xfi-support-v1-0-d2a3ca4f284f@toradex.com/

The series does not depend on it at build time and can be merged as is.
Until the driver support lands, only the SFP+ port stays down; the rest
of the board works. Once it lands, the SFP+ port works with no DT change.
---
 arch/arm64/boot/dts/ti/Makefile                 |   1 +
 arch/arm64/boot/dts/ti/k3-am69-aquila-lotus.dts | 566 ++++++++++++++++++++++++
 2 files changed, 567 insertions(+)

diff --git a/arch/arm64/boot/dts/ti/Makefile b/arch/arm64/boot/dts/ti/Makefile
index da654153a35b..e18facaa2c6b 100644
--- a/arch/arm64/boot/dts/ti/Makefile
+++ b/arch/arm64/boot/dts/ti/Makefile
@@ -230,6 +230,7 @@ dtb-$(CONFIG_ARCH_K3) += k3-am69-aquila-dev-dsi-to-hdmi.dtb
 dtb-$(CONFIG_ARCH_K3) += k3-am69-aquila-dsi-to-hdmi.dtbo
 dtb-$(CONFIG_ARCH_K3) += k3-am69-aquila-dsi-to-lvds-panel-cap-touch-10inch.dtbo
 dtb-$(CONFIG_ARCH_K3) += k3-am69-aquila-dsi-to-lvds-v2-panel-cap-touch-10inch.dtbo
+dtb-$(CONFIG_ARCH_K3) += k3-am69-aquila-lotus.dtb
 dtb-$(CONFIG_ARCH_K3) += k3-am69-aquila-panel-cap-touch-10inch-dsi.dtbo
 dtb-$(CONFIG_ARCH_K3) += k3-am69-aquila-panel-cap-touch-7inch-dsi.dtbo
 dtb-$(CONFIG_ARCH_K3) += k3-am69-sk.dtb
diff --git a/arch/arm64/boot/dts/ti/k3-am69-aquila-lotus.dts b/arch/arm64/boot/dts/ti/k3-am69-aquila-lotus.dts
new file mode 100644
index 000000000000..9550adc11915
--- /dev/null
+++ b/arch/arm64/boot/dts/ti/k3-am69-aquila-lotus.dts
@@ -0,0 +1,566 @@
+// SPDX-License-Identifier: GPL-2.0-only OR MIT
+/*
+ * Copyright (c) Toradex
+ *
+ * https://www.toradex.com/computer-on-modules/aquila-arm-family/ti-am69
+ * https://www.toradex.com/products/carrier-board/lotus
+ */
+
+/dts-v1/;
+
+#include <dt-bindings/phy/phy.h>
+#include <dt-bindings/pwm/pwm.h>
+#include "k3-am69-aquila.dtsi"
+
+/ {
+	model = "Toradex Aquila AM69 on Lotus Board";
+	compatible = "toradex,aquila-am69-lotus",
+		     "toradex,aquila-am69",
+		     "ti,j784s4";
+
+	aliases {
+		eeprom1 = &carrier_eeprom;
+		ethernet1 = &main_cpsw0_port2;
+	};
+
+	/* Aquila DP_1 */
+	dp-connector {
+		compatible = "dp-connector";
+		dp-pwr-supply = <&reg_3v3_dp>;
+		label = "Display Port";
+		type = "mini";
+
+		port {
+			dp_connector_in: endpoint {
+				remote-endpoint = <&dp0_out>;
+			};
+		};
+	};
+
+	lotus-1v8-voltage {
+		compatible = "voltage-divider";
+		full-ohms = <39000>; /* 12k + 27k */
+		/* Aquila ADC_3 */
+		io-channels = <&aquila_adc 2>;
+		output-ohms = <27000>;
+	};
+
+	lotus-3v3-voltage {
+		compatible = "voltage-divider";
+		full-ohms = <54000>; /* 27k + 27k */
+		/* Aquila ADC_2 */
+		io-channels = <&aquila_adc 1>;
+		output-ohms = <27000>;
+	};
+
+	lotus-5v-voltage {
+		compatible = "voltage-divider";
+		full-ohms = <39000>; /* 27k + 12k */
+		/* Aquila ADC_1 */
+		io-channels = <&aquila_adc 0>;
+		output-ohms = <12000>;
+	};
+
+	reg_3v3_dp: regulator-3v3-dp {
+		compatible = "regulator-fixed";
+		pinctrl-names = "default";
+		pinctrl-0 = <&pinctrl_gpio_21_dp>;
+		/* Aquila GPIO_21_DP (AQUILA B57) */
+		gpio = <&main_gpio0 21 GPIO_ACTIVE_HIGH>;
+		enable-active-high;
+		regulator-always-on;
+		regulator-boot-on;
+		regulator-max-microvolt = <3300000>;
+		regulator-min-microvolt = <3300000>;
+		regulator-name = "DP_3V3";
+		startup-delay-us = <10000>;
+	};
+
+	sfp: sfp {
+		compatible = "sff,sfp";
+		pinctrl-names = "default";
+		pinctrl-0 = <&pinctrl_i2s1_sync_gpio>,
+			    <&pinctrl_i2s1_d_out_gpio>,
+			    <&pinctrl_i2s1_d_in_gpio>,
+			    <&pinctrl_i2s1_mclk_gpio>,
+			    <&pinctrl_gpio_19_dsi_1>,
+			    <&pinctrl_pwm4_dp_gpio>;
+		i2c-bus = <&mcu_i2c0>;
+		los-gpios = <&main_gpio0 13 GPIO_ACTIVE_HIGH>;
+		maximum-power-milliwatt = <4000>;
+		mod-def0-gpios = <&main_gpio0 27 GPIO_ACTIVE_LOW>;
+		rate-select0-gpios = <&main_gpio0 49 GPIO_ACTIVE_HIGH>;
+		rate-select1-gpios = <&main_gpio0 16 GPIO_ACTIVE_HIGH>;
+		tx-disable-gpios = <&main_gpio0 30 GPIO_ACTIVE_HIGH>;
+		tx-fault-gpios = <&main_gpio0 26 GPIO_ACTIVE_HIGH>;
+	};
+};
+
+/* On-module ETH_1 MDIO */
+&davinci_mdio {
+	status = "okay";
+};
+
+&dp0_ports {
+	port@4 {
+		reg = <4>;
+
+		dp0_out: endpoint {
+			remote-endpoint = <&dp_connector_in>;
+		};
+	};
+};
+
+&dss {
+	status = "okay";
+};
+
+&main0_thermal {
+	cooling-maps {
+		map0 {
+			cooling-device = <&fan 1 1>;
+			trip = <&main0_alert0>;
+		};
+
+		map1 {
+			cooling-device = <&fan 2 2>;
+			trip = <&main0_alert1>;
+		};
+	};
+};
+
+&main1_thermal {
+	cooling-maps {
+		map0 {
+			cooling-device = <&fan 1 1>;
+			trip = <&main1_alert0>;
+		};
+
+		map1 {
+			cooling-device = <&fan 2 2>;
+			trip = <&main1_alert1>;
+		};
+	};
+};
+
+&main2_thermal {
+	cooling-maps {
+		map0 {
+			cooling-device = <&fan 1 1>;
+			trip = <&main2_alert0>;
+		};
+
+		map1 {
+			cooling-device = <&fan 2 2>;
+			trip = <&main2_alert1>;
+		};
+	};
+};
+
+&main3_thermal {
+	cooling-maps {
+		map0 {
+			cooling-device = <&fan 1 1>;
+			trip = <&main3_alert0>;
+		};
+
+		map1 {
+			cooling-device = <&fan 2 2>;
+			trip = <&main3_alert1>;
+		};
+	};
+};
+
+&main4_thermal {
+	cooling-maps {
+		map0 {
+			cooling-device = <&fan 1 1>;
+			trip = <&main4_alert0>;
+		};
+
+		map1 {
+			cooling-device = <&fan 2 2>;
+			trip = <&main4_alert1>;
+		};
+	};
+};
+
+&main_cpsw0 {
+	status = "okay";
+};
+
+/* Aquila ETH_2_XGMII, SFP+ cage */
+&main_cpsw0_port2 {
+	managed = "in-band-status";
+	phy-mode = "10gbase-r";
+	phys = <&cpsw0_phy_gmii_sel 2>, <&serdes2_sgmii_link>;
+	phy-names = "mac", "serdes";
+	sfp = <&sfp>;
+
+	status = "okay";
+};
+
+/* Aquila PWM_1 */
+&main_ehrpwm0 {
+	status = "okay";
+};
+
+/* Aquila PWM_2 */
+&main_ehrpwm1 {
+	status = "okay";
+};
+
+&main_gpio0 {
+	pinctrl-names = "default";
+	pinctrl-0 = <&pinctrl_gpio_01>,
+		    <&pinctrl_gpio_02>,
+		    <&pinctrl_gpio_03>,
+		    <&pinctrl_i2s1_bclk_gpio>; /* DI1_RB */
+};
+
+/* Aquila I2C_3_DSI1 */
+&main_i2c0 {
+	status = "okay";
+};
+
+/* Aquila I2C_4_CSI1 */
+&main_i2c1 {
+	status = "okay";
+};
+
+/* Aquila I2C_5_CSI2 */
+&main_i2c2 {
+	status = "okay";
+};
+
+/* Aquila I2C_6 */
+&main_i2c5 {
+	status = "okay";
+};
+
+/* Aquila CAN_1 */
+&main_mcan10 {
+	status = "okay";
+};
+
+/* Aquila CAN_3 */
+&main_mcan13 {
+	status = "okay";
+};
+
+/* Aquila SD_1 */
+&main_sdhci1 {
+	status = "okay";
+};
+
+/* Aquila SPI_2 */
+&main_spi0 {
+	status = "okay";
+};
+
+/* Aquila SPI_1 */
+&main_spi2 {
+	pinctrl-0 = <&pinctrl_main_spi2>,
+		    <&pinctrl_main_spi2_cs0>,
+		    <&pinctrl_gpio_05>;
+	/* Aquila SPI_1_CS (Aquila D09), Aquila GPIO_05 (Aquila C21) */
+	cs-gpios = <&main_gpio0 39 GPIO_ACTIVE_LOW>,
+		   <&wkup_gpio0 29 GPIO_ACTIVE_LOW>;
+
+	status = "okay";
+
+	tpm@1 {
+		compatible = "infineon,slb9670", "tcg,tpm_tis-spi";
+		reg = <1>;
+		pinctrl-names = "default";
+		pinctrl-0 = <&pinctrl_gpio_06>;
+		/* Aquila GPIO_06 (Aquila C22) */
+		interrupt-parent = <&wkup_gpio0>;
+		interrupts = <30 IRQ_TYPE_EDGE_FALLING>;
+		spi-max-frequency = <12000000>;
+	};
+};
+
+/* Aquila UART_1 as Non-Isolated RS-485 */
+&main_uart4 {
+	rs485-rts-active-low;
+	linux,rs485-enabled-at-boot-time;
+
+	status = "okay";
+};
+
+/* Aquila UART_3, used as the Linux console */
+&main_uart8 {
+	status = "okay";
+};
+
+&mcu_cpsw {
+	status = "okay";
+};
+
+/* On-module ETH_1 RGMII */
+&mcu_cpsw_port1 {
+	status = "okay";
+};
+
+/* Aquila I2C_1 */
+&mcu_i2c0 {
+	clock-frequency = <100000>;
+
+	status = "okay";
+
+	fan_controller: fan@18 {
+		compatible = "ti,amc6821";
+		reg = <0x18>;
+		#pwm-cells = <2>;
+
+		fan: fan {
+			cooling-levels = <102 179 255>;
+			#cooling-cells = <2>;
+			pwms = <&fan_controller 40000 PWM_POLARITY_INVERTED>;
+		};
+	};
+
+	gpio@20 {
+		compatible = "ti,tca6408";
+		reg = <0x20>;
+		#gpio-cells = <2>;
+		gpio-controller;
+		gpio-line-names =
+			"DO1_EN",
+			"DO2_EN",
+			"DO3_EN",
+			"",
+			"DI1_EN",
+			"DI2_EN",
+			"DI3_EN",
+			"";
+	};
+
+	temperature-sensor@4f {
+		compatible = "ti,tmp1075";
+		reg = <0x4f>;
+	};
+
+	/* USB-C DRP (TCPC USB PD PHY) */
+	tcpc@52 {
+		compatible = "nxp,ptn5110", "tcpci";
+		reg = <0x52>;
+		pinctrl-names = "default";
+		pinctrl-0 = <&pinctrl_usb1_int>;
+		interrupt-parent = <&main_gpio0>;
+		interrupts = <28 IRQ_TYPE_EDGE_FALLING>;
+
+		connector {
+			compatible = "usb-c-connector";
+			data-role = "dual";
+			op-sink-microwatt = <0>;
+			power-role = "dual";
+			self-powered;
+			sink-pdos = <PDO_FIXED(5000, 0, PDO_FIXED_USB_COMM)>;
+			source-pdos = <PDO_FIXED(5000, 3000, PDO_FIXED_USB_COMM)>;
+			try-power-role = "sink";
+
+			ports {
+				#address-cells = <1>;
+				#size-cells = <0>;
+
+				port@0 {
+					reg = <0>;
+
+					usb_1_con_hs: endpoint {
+						remote-endpoint = <&usb0_hs>;
+					};
+				};
+
+				port@1 {
+					reg = <1>;
+
+					usb_1_con_ss: endpoint {
+						remote-endpoint = <&usb0_ss_mux>;
+					};
+				};
+			};
+		};
+	};
+
+	carrier_eeprom: eeprom@57 {
+		compatible = "st,24c02", "atmel,24c02";
+		reg = <0x57>;
+		pagesize = <16>;
+	};
+};
+
+/* Aquila I2C_2 */
+&mcu_i2c1 {
+	status = "okay";
+};
+
+/* Aquila CAN_2 */
+&mcu_mcan0 {
+	status = "okay";
+};
+
+/* Aquila CAN_4 */
+&mcu_mcan1 {
+	status = "okay";
+};
+
+/* Aquila UART_4 */
+&mcu_uart0 {
+	status = "okay";
+};
+
+&mhdp {
+	status = "okay";
+};
+
+/* Aquila QSPI_1 */
+&ospi0 {
+	pinctrl-names = "default";
+	pinctrl-0 = <&pinctrl_mcu_ospi0_4bit>, <&pinctrl_mcu_ospi0_cs0>;
+
+	status = "okay";
+
+	flash@0 {
+		compatible = "jedec,spi-nor";
+		reg = <0>;
+		spi-max-frequency = <66000000>;
+		spi-rx-bus-width = <4>;
+		spi-tx-bus-width = <4>;
+		cdns,read-delay = <0>;
+		cdns,tchsh-ns = <3>;
+		cdns,tsd2d-ns = <10>;
+		cdns,tshsl-ns = <30>;
+		cdns,tslch-ns = <8>;
+	};
+};
+
+/* Aquila PCIE_1, M.2 Key-M */
+&pcie0_rc {
+	status = "okay";
+};
+
+/* Aquila PCIE_2, M.2 Key-B */
+&pcie1_rc {
+	status = "okay";
+};
+
+&serdes2 {
+	status = "okay";
+};
+
+/* Aquila ETH_2_XGMII. USXGMII shares the 10GBASE-R PHY layer */
+&serdes2_sgmii_link {
+	cdns,phy-type = <PHY_TYPE_USXGMII>;
+};
+
+&serdes4 {
+	status = "okay";
+};
+
+/*
+ * Route CPSW9G port 2 to SERDES2 lane 3 for the ETH_2 SFP+ cage (10 Gbps).
+ * SERDES1 lane 3 (MSP_9) can only carry port 2, so it is left unused.
+ */
+&serdes_ln_ctrl {
+	idle-states = <J784S4_SERDES0_LANE0_PCIE1_LANE0>,     /* Aquila PCIE_2 L0          */
+		      <J784S4_SERDES0_LANE1_PCIE1_LANE1>,     /* Aquila PCIE_2 L1          */
+		      <J784S4_SERDES0_LANE2_PCIE3_LANE0>,     /* On-module PCIe Wi-Fi      */
+		      <J784S4_SERDES0_LANE3_USB>,             /* Aquila USB0 SS            */
+		      <J784S4_SERDES1_LANE0_PCIE0_LANE0>,     /* Aquila PCIE_1 L0          */
+		      <J784S4_SERDES1_LANE1_PCIE0_LANE1>,     /* Aquila PCIE_1 L1          */
+		      <J784S4_SERDES1_LANE2_PCIE2_LANE0>,     /* On-module PCIe USB Bridge */
+		      <J784S4_SERDES1_LANE3_IP4_UNUSED>,      /* Aquila SGMII MSP_9        */
+		      <J784S4_SERDES2_LANE0_QSGMII_LANE5>,    /* Aquila SGMII MSP_6        */
+		      <J784S4_SERDES2_LANE1_QSGMII_LANE6>,    /* Aquila SGMII MSP_7        */
+		      <J784S4_SERDES2_LANE2_QSGMII_LANE7>,    /* Aquila SGMII MSP_8        */
+		      <J784S4_SERDES2_LANE3_QSGMII_LANE2>,    /* Aquila ETH_2 xGMII        */
+		      <J784S4_SERDES4_LANE0_EDP_LANE0>,       /* Aquila DP L0              */
+		      <J784S4_SERDES4_LANE1_EDP_LANE1>,       /* Aquila DP L1              */
+		      <J784S4_SERDES4_LANE2_EDP_LANE2>,       /* Aquila DP L2              */
+		      <J784S4_SERDES4_LANE3_EDP_LANE3>;       /* Aquila DP L3              */
+};
+
+&serdes_wiz2 {
+	/* 156.25 MHz reference clock required for USXGMII/XFI */
+	assigned-clock-parents = <&k3_clks 406 9>;
+
+	status = "okay";
+};
+
+&serdes_wiz4 {
+	status = "okay";
+};
+
+/* Aquila ADC_[1-4] */
+&tscadc0 {
+	status = "okay";
+};
+
+&usb0 {
+	status = "okay";
+
+	port {
+		usb0_hs: endpoint {
+			remote-endpoint = <&usb_1_con_hs>;
+		};
+	};
+};
+
+&usb0ss_mux {
+	status = "okay";
+
+	port {
+		usb0_ss_mux: endpoint {
+			remote-endpoint = <&usb_1_con_ss>;
+		};
+	};
+};
+
+&usbss0 {
+	status = "okay";
+};
+
+&wkup0_thermal {
+	cooling-maps {
+		map0 {
+			cooling-device = <&fan 1 1>;
+			trip = <&wkup0_alert0>;
+		};
+
+		map1 {
+			cooling-device = <&fan 2 2>;
+			trip = <&wkup0_alert1>;
+		};
+	};
+};
+
+&wkup1_thermal {
+	cooling-maps {
+		map0 {
+			cooling-device = <&fan 1 1>;
+			trip = <&wkup1_alert0>;
+		};
+
+		map1 {
+			cooling-device = <&fan 2 2>;
+			trip = <&wkup1_alert1>;
+		};
+	};
+};
+
+&wkup_gpio0 {
+	pinctrl-names = "default";
+	pinctrl-0 = <&pinctrl_gpio_04>,
+		    <&pinctrl_gpio_07>, /* DI2_RB */
+		    <&pinctrl_gpio_08>; /* DI3_RB */
+};
+
+/* Aquila UART_2 as Isolated RS-485 */
+&wkup_uart0 {
+	rs485-rts-active-low;
+	linux,rs485-enabled-at-boot-time;
+
+	status = "okay";
+};

-- 
2.53.0


