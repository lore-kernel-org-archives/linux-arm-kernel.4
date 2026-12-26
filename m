Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7EFE0606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Sat, 26 Dec 2026 04:56:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=QzmIUbUr;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=S8BIaKRL
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Content-Transfer-Encoding:Cc:To:In-Reply-To:References:Message-Id:
	Content-Type:MIME-Version:Subject:Date:From:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=OJJHI07mL/kd9RCsuxTu6J6KNjlTusN0vMn7T8O2mVI=; b=QzmIUbUrMCX+4zyRGcpYwBxXkS
	iUybw0Bx5BRskkOSSP0HPyAFBTdNRVhv1j/9Qxj3ZA0fcjoPDyeM6Ynfqxpcmk7nUmmUR8Lr+MayE
	IREXxlkHp5Eq4g+bSO0rk/oloRmLq+VkSb97f+co89m6ckzZiU5RFE0wW/tjCYjbpBMN8TJ8R4OSZ
	VURgu8h2z4XC+W6ieGfjQksOPIf9OaO4NVLON/rpy/By2f29Qb9mxGkwVeNWlyAVOJqkXtbGHq98L
	r30KcDURHT809Y2FA7PLLgN77dQaZl3NDw22Kw2z0EdaYtB6vO4HABbR0ryG08peYlxf/1vq3hLHP
	h+UsK6qA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xhJpB-0000000H0VT-1t0x;
	Sat, 26 Dec 2026 04:56:09 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xhJod-0000000H00V-1FRE;
	Sat, 26 Dec 2026 04:55:35 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id BC10460F94;
	Sat, 26 Dec 2026 04:55:34 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798260934;
	b=qxEIYUHyxYptnrnQIJsWXnFpaOoii94W2k5F0GX0e8eoOiYT54zF0gGDzZZt6L2W5miW
	 tndziyik9BJ0MKbF4K5H9PCspbKasN7Dn0mjhAQ3tjej/OiUZ3laU/WjTAK6U0tWOcEtg
	 rKBTGJI5P6l4EzIWLhb+kzNB/uXRw/nlUjCvtrfftKCoNMJu3t3ubciMEmWj4i1doe9ZL
	 2Ew1TjWCuMw6KvwJOJW3/e0jQmMIezbssLdt2MZKkxDysxWWcVLzWzpDd3LZAa5EQlKzI
	 JumtrKz8RsuZ3udEwExKkR3PmLB1uT4JATWQ5AVcvpB1ChqdkcVFLGhw0MKOdr6t7xQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798260934;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=OJJHI07mL/kd9RCsuxTu6J6KNjlTusN0vMn7T8O2mVI=;
	b=ot6hfnxja2b43unU9gsXS6uQct8NNPxF3wThr9vM5+TDetHM4MxaoKHsJW3uRSXtbbMb
	 ZNdunnoOtzLZV0zHd3U/IiluKeGw5b/sbbA6LsqS7L4Klmr+EJt/ZDPXHgRfs6KV6vnNr
	 LrdMq3vPG1vx+u9w95lOifpzCV422l8n0zNGoz5YR7qv83aT4CJMzXqYUkeRP/iY7qUdf
	 P3GFZEXXcBPlaV//Nqc4Gey4VcwgWWpB9M9J+yoH6K2J5ug4iWywczg19BUe5qTKp17IB
	 +PUoeCtmDkgs+iEjmgbScMqJKh9ZsVyYgu55nWzrjOncQLme2B2Wz6rus/Y1TAPqHtA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 9B9E91F00AC4;
	Sat, 26 Dec 2026 04:55:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798260934;
	bh=OJJHI07mL/kd9RCsuxTu6J6KNjlTusN0vMn7T8O2mVI=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=S8BIaKRLNzMw4edC1mVmHFeN48YgHwyPQzIaTQ2WTmvbVek1YISioVrFq1ZjgxaTK
	 aWHeONV6VEtgFlXC2Mq8ODOnvDfXtTvt/Kh1POKTkabRQIxT25R/h/Kb7iO1K7MVnj
	 8hOeyCwViD1JIOj41mCApE1pBK8FHKMOVm39PzwzvBCPNzq3wZzYTL2KUcYgBJVvGh
	 r3BfRRhE83u8nDHr0vONsHT9wD+WcU3l4DwyqyLzgtX1EdUD0mxkNWnsiMDqYIFXAj
	 kaptVq2GooDqAt/1K7H9yJxa7oTriuxosjdeoHDY0HrUpx4+D4R97XUykOFLZtH1ss
	 TexytyFpQPPbg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 2330A57B42;
	Sat, 26 Dec 2026 04:55:33 +0000 (UTC)
From: Ruiqi Liu via B4 Relay <devnull+Pnut.vip.qq.com@kernel.org>
Date: Sat, 26 Dec 2026 12:55:31 +0800
Subject: [PATCH v3 4/5] arm64: dts: rockchip: Enable USB-C sink role on
 Cool Pi CM5 GenBook
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261226-b4-coolpi-genbook-dts-v3-4-b3988bb49215@vip.qq.com>
References: <20261226-b4-coolpi-genbook-dts-v3-0-b3988bb49215@vip.qq.com>
In-Reply-To: <20261226-b4-coolpi-genbook-dts-v3-0-b3988bb49215@vip.qq.com>
To: Heiko Stuebner <heiko@sntech.de>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>
Cc: Andy Yan <andyshrk@163.com>, devicetree@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, linux-rockchip@lists.infradead.org, 
 Ruiqi Liu <Pnut@vip.qq.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798260929; l=4280;
 i=Pnut@vip.qq.com; s=20261224; h=from:subject:message-id;
 bh=qPpd2tYKjQvQAWS5D3Axn6a89D6+h+m/1WIC5urQkwc=;
 b=ow3k4/sCjfEOFLfSa1EqKI7T76n8C5lCEtknkvH2oeOFSrxtmTOeKMjzXvGebEv8LNQepQZCU
 r0w5i8P+9OABcK2viKhMZW7o/38XIT3RsqOcateDBoHJEBkfCfqkUN8
X-Developer-Key: i=Pnut@vip.qq.com; a=ed25519;
 pk=CdIoF9l3A1vHgPJXQ58zcWntxB44bGqWSczMOfSm8Xk=
X-Endpoint-Received: by B4 Relay for Pnut@vip.qq.com/20261224 with
 auth_id=1990
X-Original-From: Ruiqi Liu <Pnut@vip.qq.com>
Content-Transfer-Encoding: 7bit
X-BeenThere: linux-arm-kernel@lists.infradead.org
X-Mailman-Version: 2.1.34
Precedence: list
List-Id: <linux-arm-kernel.lists.infradead.org>
List-Archive: <http://lists.infradead.org/pipermail/linux-arm-kernel/>
List-Post: <mailto:linux-arm-kernel@lists.infradead.org>
List-Help: <mailto:linux-arm-kernel-request@lists.infradead.org?subject=help>
List-Subscribe: <http://lists.infradead.org/mailman/listinfo/linux-arm-kernel>,
 <mailto:linux-arm-kernel-request@lists.infradead.org?subject=subscribe>
Reply-To: Pnut@vip.qq.com
Sender: "linux-arm-kernel" <linux-arm-kernel-bounces@lists.infradead.org>
X-Spam-Status: No, score=-19.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Ruiqi Liu <Pnut@vip.qq.com>

Describe the HUSB311 (RT1711H-compatible) USB Type-C controller on
i2c4@4e (interrupt on GPIO0_PD5) on Cool Pi CM5 GenBook in a sink-only
5 V / 1 A power role with dual-role USB data (device and host via
DR_Swap), wiring the connector OF graph to usb_host0_xhci
(usb-role-switch) and usbdp_phy0 (orientation-switch).

Hog GPIO0_PA0 (usb-otg-pwren) output-low via &gpio0 and drop the
unreferenced usb_otg_pwren pinctrl state so VBUS sourcing is actively
held disabled in sink-only mode regardless of firmware boot state.

Dual-role power (VBUS sourcing via GPIO0_PA0), higher-voltage PD sink
PDOs (>5 V), and DisplayPort Alt-Mode (dp0) are kept out of scope until
carrier-board power schematics and upstream dw-dp/tcpci OOB HPD bridge
support are complete.

Signed-off-by: Ruiqi Liu <Pnut@vip.qq.com>
---
 .../dts/rockchip/rk3588-coolpi-cm5-genbook.dts     | 105 +++++++++++++++++++--
 1 file changed, 99 insertions(+), 6 deletions(-)

diff --git a/arch/arm64/boot/dts/rockchip/rk3588-coolpi-cm5-genbook.dts b/arch/arm64/boot/dts/rockchip/rk3588-coolpi-cm5-genbook.dts
index 9a18cae5f..922a26c1a 100644
--- a/arch/arm64/boot/dts/rockchip/rk3588-coolpi-cm5-genbook.dts
+++ b/arch/arm64/boot/dts/rockchip/rk3588-coolpi-cm5-genbook.dts
@@ -10,6 +10,7 @@
 #include <dt-bindings/input/input.h>
 #include <dt-bindings/leds/common.h>
 #include <dt-bindings/soc/rockchip,vop2.h>
+#include <dt-bindings/usb/pd.h>
 #include "rk3588-coolpi-cm5.dtsi"
 
 / {
@@ -244,6 +245,15 @@ edp_out_panel: endpoint {
 };
 
 
+&gpio0 {
+	usb-otg-pwren-hog {
+		gpio-hog;
+		gpios = <RK_PA0 GPIO_ACTIVE_HIGH>;
+		line-name = "usb-otg-pwren";
+		output-low;
+	};
+};
+
 /* HDMI CEC is not used */
 &hdmi0 {
 	frl-enable-gpios = <&gpio4 RK_PB0 GPIO_ACTIVE_LOW>;
@@ -278,6 +288,47 @@ &i2c4 {
 	pinctrl-names = "default";
 	pinctrl-0 = <&i2c4m3_xfer>;
 
+	usbc0: typec-port@4e {
+		compatible = "hynetek,husb311", "richtek,rt1711h";
+		reg = <0x4e>;
+		interrupt-parent = <&gpio0>;
+		interrupts = <RK_PD5 IRQ_TYPE_LEVEL_LOW>;
+		pinctrl-names = "default";
+		pinctrl-0 = <&usbc0_int>;
+
+		connector {
+			compatible = "usb-c-connector";
+			label = "USB-C";
+			data-role = "dual";
+			power-role = "sink";
+			op-sink-microwatt = <1000000>;
+			sink-pdos = <PDO_FIXED(5000, 1000,
+					       PDO_FIXED_USB_COMM |
+					       PDO_FIXED_DATA_SWAP)>;
+
+			ports {
+				#address-cells = <1>;
+				#size-cells = <0>;
+
+				port@0 {
+					reg = <0>;
+
+					usbc0_hs: endpoint {
+						remote-endpoint = <&usb_host0_xhci_hs>;
+					};
+				};
+
+				port@1 {
+					reg = <1>;
+
+					usbc0_ss: endpoint {
+						remote-endpoint = <&usbdp_phy0_ss_out>;
+					};
+				};
+			};
+		};
+	};
+
 	cw2015@62 {
 		compatible = "cellwise,cw2015";
 		reg = <0x62>;
@@ -379,13 +430,13 @@ usb_pwren: usb-pwren {
 			rockchip,pins = <1 RK_PD5 RK_FUNC_GPIO &pcfg_pull_up>;
 		};
 
-		usb_otg_pwren: usb-otg-pwren {
-			rockchip,pins = <0 RK_PA0 RK_FUNC_GPIO &pcfg_pull_up>;
-		};
-
 		usb_host_pwren: usb-host-pwren {
 			rockchip,pins = <1 RK_PA7 RK_FUNC_GPIO &pcfg_pull_up>;
 		};
+
+		usbc0_int: usbc0-int {
+			rockchip,pins = <0 RK_PD5 RK_FUNC_GPIO &pcfg_pull_up>;
+		};
 	};
 
 	wifi {
@@ -444,7 +495,29 @@ &u2phy0_otg {
 };
 
 &usbdp_phy0 {
+	orientation-switch;
 	status = "okay";
+
+	ports {
+		#address-cells = <1>;
+		#size-cells = <0>;
+
+		port@0 {
+			reg = <0>;
+
+			usbdp_phy0_ss_out: endpoint {
+				remote-endpoint = <&usbc0_ss>;
+			};
+		};
+
+		port@1 {
+			reg = <1>;
+
+			usbdp_phy0_ss_in: endpoint {
+				remote-endpoint = <&usb_host0_xhci_ss>;
+			};
+		};
+	};
 };
 
 &u2phy1 {
@@ -488,9 +561,29 @@ &usb_host0_ohci {
 
 /* Type C port */
 &usb_host0_xhci {
-	dr_mode = "peripheral";
-	maximum-speed = "high-speed";
+	usb-role-switch;
 	status = "okay";
+
+	ports {
+		#address-cells = <1>;
+		#size-cells = <0>;
+
+		port@0 {
+			reg = <0>;
+
+			usb_host0_xhci_hs: endpoint {
+				remote-endpoint = <&usbc0_hs>;
+			};
+		};
+
+		port@1 {
+			reg = <1>;
+
+			usb_host0_xhci_ss: endpoint {
+				remote-endpoint = <&usbdp_phy0_ss_in>;
+			};
+		};
+	};
 };
 
 /* connected to a HUB for camera and BT */

-- 
Git-157)



