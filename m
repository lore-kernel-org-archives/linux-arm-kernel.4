Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7A7A4606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 24 Dec 2026 16:20:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=2t3JsFhm;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=e7aN//tW
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Content-Transfer-Encoding:Cc:To:In-Reply-To:References:Message-Id:
	Content-Type:MIME-Version:Subject:Date:From:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=d5NV1t3RePS4qRKMYFydvaUKWDUxXIa/imlAbV6LFAU=; b=2t3JsFhmh6Ezyp69ymMqstp1/a
	pDkSUAxmGkhj8UHwixcxfkn0d+fnfUmfDJnQ/iE6gcsxrd8HoXaHTiVvuUqUoM9R7Zm9JyTpelkCX
	Nuei0A0byuEz4np9TOSkclGv52ReRTz/EoYKNKRxDPS/k3GyXD18wzh/TIbDksL3ZIRSueINP35Zo
	/bqqYuMEHg//0WQt0nSPf+0s1/C+FLWLywLb8W+VJ9m81azTwSKX4W7neGj0Ci/JzPkUIjjzKT/m6
	kjOR6m+W16DRE+Rn3u7DRnMvJWcAVC6OvSZ1x8hIq3I/dH5oDCsdWDYCGKQ8PTJqoUzrAkthsGoCQ
	f1hs6hdg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xglYK-0000000FSvz-0CsV;
	Thu, 24 Dec 2026 16:20:28 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xglXb-0000000FSKk-1GlQ;
	Thu, 24 Dec 2026 16:19:43 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id B67A561937;
	Thu, 24 Dec 2026 16:19:42 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798129182;
	b=N4yWXIu6MHnRW0lVGWJ0VV252F/oFWBcodYFlli+LKGfBojHqDhkSmD6Zaz7kgVdSMkV
	 2uJOi3Y2jF/leZ22ob5skbZDpxz0UCLfPNuEh1jovEJgaEgKTBmH98qlNmjQUcAKxRzKO
	 VEcm/b4xW0W7Rfv2nJzNuceFNK0R3DAWN8h5Ng5NdyPmz25zTWn9V5uyWo2Dwe9i7MdaU
	 PRXsDV7+ePJ2axwXdWIui9XHQCRxoA+m5ATE69BtVP6N2BdYP5mri+QiIfUQqXTcaEdxB
	 A+kx/WtIww4/Ydc87UNBmI2wTv/7uyt9+K8YBQ79I/QRs+XRQQeDtz9ytLzkig7rZ1w==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798129182;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=d5NV1t3RePS4qRKMYFydvaUKWDUxXIa/imlAbV6LFAU=;
	b=yNd+f+hymx+3usq7EjZIKI1/3dzHpkcfppNud3Ugt77cEzEC5d24U5GDK3JQVCs/6MgX
	 4q63KATqhWKoAqoHBAtrw2QFtF+4v6umMnT2HpCFB+BuS0ZQ1isGTRSjn99MfDEWjDngg
	 KJROqbO1k63kucBs39vZqhU8VgbxWa8evaIL7HogpK16OmeLknLRa0h5t7pVUkKpPfnGt
	 sr1JnuszlGksN9JHkEtq7pyYiZwuHoGuKxA4W7ti0VH6EHMhBYuwuiKY5nT0zhwo5Fr3Y
	 naG64KEHhVFVqNy+RN8PIVXlwbNnN8vimdbsd/lapKHrIrW/bc8XRRXp8s8X7XY60Bw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id AAF8F1F000DA;
	Thu, 24 Dec 2026 16:19:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798129182;
	bh=d5NV1t3RePS4qRKMYFydvaUKWDUxXIa/imlAbV6LFAU=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=e7aN//tWYv3JVM5/EGtZEWvo/sU8KBDW3R4mtX5VeMsL1Vhkqilt6vkqfSgx1eK1x
	 HsCfkEvchvVrnJqNTmJ3RaCjHvW3Axvlc1xqxZ2lUu/SaGlyvtFNEVegrEBbmzSBNC
	 BtqWDEYLE6k8HlBlCK/Q1iqcQktMiy2RQM6LbFwZjg7uo3DISQMJLLiboRxTclXQOh
	 8sqKmqf5z5Ju0f895vLBpNlYQz3KSG7OC3az/j2nMoXRLSp1GbdTxPV2JD73D/zjwN
	 3r4vLg916r4KfuJtfU6Wx+fhiXPUnWDTNlx6la7iMX6Xwrde4LJIqv9lyRvffnrB5B
	 e9esIJW60VnZQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 378A757611;
	Thu, 24 Dec 2026 16:19:41 +0000 (UTC)
From: Ruiqi Liu via B4 Relay <devnull+Pnut.vip.qq.com@kernel.org>
Date: Fri, 25 Dec 2026 00:19:41 +0800
Subject: [PATCH v2 4/5] arm64: dts: rockchip: Enable USB-C sink role on
 Cool Pi CM5 GenBook
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261225-b4-coolpi-genbook-dts-v2-4-ecb1fac4b5aa@vip.qq.com>
References: <20261225-b4-coolpi-genbook-dts-v2-0-ecb1fac4b5aa@vip.qq.com>
In-Reply-To: <20261225-b4-coolpi-genbook-dts-v2-0-ecb1fac4b5aa@vip.qq.com>
To: Heiko Stuebner <heiko@sntech.de>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>
Cc: Andy Yan <andyshrk@163.com>, devicetree@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, linux-rockchip@lists.infradead.org, 
 Ruiqi Liu <Pnut@vip.qq.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798129179; l=3883;
 i=Pnut@vip.qq.com; s=20261224; h=from:subject:message-id;
 bh=o9wITy62dY/JWSONc02XjbQfPyh7ZjX6ZBm1KeVp5UI=;
 b=2Z7jBgAPkX5reMziJV7CuvVMXQ3tKxsuR+Iyrtt3opCBkCFTPGBwz11P8a4vixmUIQ6iASoh0
 fksB3hIFyugDPy5VeKx6q/MTBtDYAstWNp5T3Ohi53t2WvD4gKo+JB4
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
X-Spam-Status: No, score=-20.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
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
(usb-role-switch) and usbdp_phy0 (orientation-switch).  Configure
usb_otg_pwren (GPIO0_PA0) with pull-down bias so VBUS sourcing remains
disabled in sink-only mode.

Dual-role power (VBUS sourcing via GPIO0_PA0), higher-voltage PD sink
PDOs (>5 V), and DisplayPort Alt-Mode (dp0) are kept out of scope until
carrier-board power schematics and upstream dw-dp/tcpci OOB HPD bridge
support are complete.

Signed-off-by: Ruiqi Liu <Pnut@vip.qq.com>
---
 .../dts/rockchip/rk3588-coolpi-cm5-genbook.dts     | 94 +++++++++++++++++++++-
 1 file changed, 91 insertions(+), 3 deletions(-)

diff --git a/arch/arm64/boot/dts/rockchip/rk3588-coolpi-cm5-genbook.dts b/arch/arm64/boot/dts/rockchip/rk3588-coolpi-cm5-genbook.dts
index dfb53b360..ba0eadc93 100644
--- a/arch/arm64/boot/dts/rockchip/rk3588-coolpi-cm5-genbook.dts
+++ b/arch/arm64/boot/dts/rockchip/rk3588-coolpi-cm5-genbook.dts
@@ -10,6 +10,7 @@
 #include <dt-bindings/input/input.h>
 #include <dt-bindings/leds/common.h>
 #include <dt-bindings/soc/rockchip,vop2.h>
+#include <dt-bindings/usb/pd.h>
 #include "rk3588-coolpi-cm5.dtsi"
 
 / {
@@ -278,6 +279,47 @@ &i2c4 {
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
@@ -380,12 +422,16 @@ usb_pwren: usb-pwren {
 		};
 
 		usb_otg_pwren: usb-otg-pwren {
-			rockchip,pins = <0 RK_PA0 RK_FUNC_GPIO &pcfg_pull_up>;
+			rockchip,pins = <0 RK_PA0 RK_FUNC_GPIO &pcfg_pull_down>;
 		};
 
 		usb_host_pwren: usb-host-pwren {
 			rockchip,pins = <1 RK_PA7 RK_FUNC_GPIO &pcfg_pull_up>;
 		};
+
+		usbc0_int: usbc0-int {
+			rockchip,pins = <0 RK_PD5 RK_FUNC_GPIO &pcfg_pull_up>;
+		};
 	};
 
 	wifi {
@@ -444,7 +490,29 @@ &u2phy0_otg {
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
@@ -488,9 +556,29 @@ &usb_host0_ohci {
 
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



