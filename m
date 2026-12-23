Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6E4D6606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Wed, 23 Dec 2026 17:28:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=zKiRy0TO;
	dkim=pass (1024-bit key) header.d=vip.qq.com header.i=@vip.qq.com header.a=rsa-sha256 header.s=s201512 header.b=O23KBotQ
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Date:Subject:Cc:To:From:Message-ID:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=gWDPw8+6/m3zbJl+N1f+Ay/PcPnD5dJFfe7BddEbeOw=; b=zKiRy0TOybCbU0
	AGoJeKJZjaYdFNYgQtMLDbqLAiDXhir0QkU/sNWCZho6Qp0rnzt6U8kNiTFyhtSBCFVJMcZm5a04f
	q3ZCoyxQ5fZBvPvIFAD+Y78S7hxTcrBIrhvas92hTRtNrWlSVphe0rGPUtbhDFLYyoh4n6lRhmgPX
	RjQ6igk58m46ei1zHcI3iSlZPOJr2LwJlCIHeFeP9OJL93clL+cZmbDC4PL5u4PzA4ZNSbxnuGhlm
	lpqrHmA7i7UmyIiXwDQ66WqTZIXqxWRqcFST7/hSXzMSeZ/MeUzb0WwkUDK5cPGEzDXqVq6Wzib4L
	u/S0wwSy5mCx2agDg/7Q==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgQ8B-0000000DuuN-3V3D;
	Wed, 23 Dec 2026 17:28:03 +0000
Received: from out162-62-63-194.mail.qq.com ([162.62.63.194])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgQ87-0000000DurD-267V;
	Wed, 23 Dec 2026 17:28:01 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=vip.qq.com;
	s=s201512; t=1798046873;
	bh=gWDPw8+6/m3zbJl+N1f+Ay/PcPnD5dJFfe7BddEbeOw=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=O23KBotQCGB5ZnjUmdiJZNL5RVudMeG6TbgaFs8YfsNaiQcpvOsEkk23cteyy2ehH
	 vN3fINDrompz1K+3+7rpwaTZJ3h55F197WGXzfthfYwxpCLuaaEXbYNue4DKNhlzfk
	 sUkUk444wFTQbBXgxSmn83sw9e00rVVsRrR+LqaU=
Received: from localhost ([122.4.67.128])
	by newxmesmtplogicsvrszc43-0.qq.com (NewEsmtp) with SMTP
	id 6F38AC3C; Thu, 24 Dec 2026 01:27:51 +0800
X-QQ-mid: xmsmtpt1798046871tqazkfodb
Message-ID: <tencent_E48C2C2831C2A325613F58834E9F792A9707@qq.com>
X-QQ-XMAILINFO: Od8s58PY460W+uzzsfIfuDrZUXB7e6VDYTJdPZ/nyJH2Q/404dkOHvNB+pnBSc
	 0l9ZoplMAel7M0y11/lS6R4+ItRxbKtHRdKTPccN7Rb7iy0W5MHJWvaBw9uTwtAXbMU4783JO2gJ
	 hjpuRTuSdKfdpv1KFbHTo10UrRyYXBcJRMkPUvu+S17h9ha3TEA9Ky2YzozI5WXTqPfvoRy5Blpf
	 P60QmkWsZ3g6SuDWr3kU5Bm+Ht+MLvR9VEa/ydYn/jJfWlnJdUK1A3Hb3ucG6/PvId1wNlFeqUUK
	 q//YrwWxodNNX92yZdXgboOcOw+LAEA/dyKVmVAqAxYlHNjHcpmlOjc8q1aN/H5FduXXXZLPp/mb
	 Zpf0V0KPb7DWHaYUspg6Lfv/j0bxDqtKvrGUgd9dcWLf6HRBwNTwovKryItuuThXaihOAeXhf1xP
	 B0pcFqlc403L1stlDq54oy6xXwZsHeiWLuq8PsV8lGzgA6QRf5362XVzoJsOf8J+RRWXnN8f5cjh
	 zvWCZ7PuoMV2ZoxAFH3KjedcMXq82QwDpLdypBh6Tbrxtn07tzyCtf5cCR+L2S6o+EnCYguHbnTh
	 a6HkmQhqvGlxHNI+e1FhCUcGKQpdQtYAT+8FPl7SBEvEx4LdxhC+UrPakzxo+PALyvWaomOfU8Ng
	 q5NqsFmqRj3BibxhkVuns3oezGlRqbw2/LnAqD8eSHfbXc+wSy/hgymQJIXKZq87782o1rX348gi
	 Bl4H2zRzcWcYY1VWENhuDH0uifmc2Gn0jRj2VbPemFZCUcyfm8pDUJi/fN1lcU6oQGgLAEZOpoRn
	 AXZVOktMlNIp+m77G21Ion3L4Xb0ZolO344xR36hgwv6fdxxEQ4PNhkLFJej2WsbM8TDsbR98VUN
	 gx7tpKa23J1LDInd/3qolptZwxX1/39E0HLzdv/KGGlGfRmkO/8jHqtMAPoIp7uMGJCdWYIz1QX8
	 x+4/yfAiinHSAkxUufhRJMFxeH/efcahBviWpXcpvN0Npq1YhX4ij/V6YGewnF+tdBZ8477wDKNJ
	 5IevhCV+31rcPZPn1RoV5VE6Z9Fu6y9VaQD/zMZI+qJW3mF0CgirFCRfAs/TSa70cM+AYEcKgQr0
	 sHvip06aQn06ZyKa99MJPf8P43FcqM77cNwDg2sDtaxNSwUuY=
X-QQ-XMRINFO: OWPUhxQsoeAVwkVaQIEGSKwwgKCxK/fD5g==
X-QQ-USESPAMBG: true
From: Ruiqi Liu <Pnut@vip.qq.com>
To: Heiko Stuebner <heiko@sntech.de>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>
Cc: Andy Yan <andyshrk@163.com>,
	Ruiqi Liu <Pnut@vip.qq.com>,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-rockchip@lists.infradead.org
Subject: [PATCH 4/5] arm64: dts: rockchip: Enable USB-C sink role on Cool Pi CM5 GenBook
Date: Thu, 24 Dec 2026 01:27:46 +0800
X-OQ-MSGID: <20261223172747.41301-4-Pnut@vip.qq.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261223172747.41301-1-Pnut@vip.qq.com>
References: <20261223172747.41301-1-Pnut@vip.qq.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261223_092800_133793_A460E50A 
X-CRM114-Status: GOOD (  12.96  )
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
X-Spam-Status: No, score=-16.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Describe the HUSB311 (RT1711H-compatible) USB Type-C controller on
i2c4@4e (interrupt on GPIO0_PD5) on Cool Pi CM5 GenBook in a safe
sink-only 5 V / 1 A power role with dual-role USB data (device and
host via DR_Swap), wiring the connector OF graph to usb_host0_xhci
(usb-role-switch) and usbdp_phy0 (orientation-switch).  Also change
usb_otg_pwren (GPIO0_PA0) pinctrl bias to pull-down so VBUS sourcing
remains safely disabled.

Dual-role power (VBUS sourcing via GPIO0_PA0), higher-voltage PD sink
PDOs (>5 V), and DisplayPort Alt-Mode (dp0) are intentionally kept out
of scope until carrier-board power schematics/measurements and
upstream dw-dp/tcpci OOB HPD bridge support are complete.

Testing:
- Static checks: make ARCH=arm64 W=1 CHECK_DTBS=y passes with zero
  new warnings on rk3588-coolpi-cm5-genbook.dtb and
  rk3588-coolpi-cm5-evb.dtb (EVB DTB byte-identical to Patch 1).
- Physical hardware (Cool Pi CM5 GenBook via equivalent DT overlay on
  Armbian 7.3.10-edge-rockchip64, 2026-12-23):
  * Unplugged: tcpci_rt1711h bound 4-004e, port_type=[sink],
    power_role=[sink], GPIO0_PA0 stayed pull-down / level 0, IRQ 97=0.
  * 65 W USB-PD 3.0 + PPS charger: strictly negotiated 5000 mV /
    1000 mA (SNK_READY, zero 9-20 V step-up) on both reverse and
    normal orientations.
  * Device role (direct host connection): data_role=[device],
    fc000000.usb/mode=device, usb_comm=true, flipped cleanly between
    reverse and normal.
  * Host role (DR_Swap) + SuperSpeed USB 3.1: direct self-powered
    USB 3.1 hub negotiated DR_Swap (sink+host) on both orientations;
    normal orientation enumerated full 5000M SuperSpeed on Bus 008
    (2x 05e3:0626 hubs, SD reader, AX88179A GbE, SanDisk Extreme Pro).
  * Warm-reboot U-Boot UMS recovery (reboot ums -> Armbian mainline
    U-Boot v2025.04 ums mmc 0): verified PASS on both normal and
    reverse orientations (0x2207:0x0010 62.5 GB eMMC exposed in
    24-42 s, clean eject back to Linux).
- Known limitations and caveats:
  * Hot-flipping to reverse orientation drops USB 3.1 hub speed to
    480M on Bus 007 due to an upstream phy-rockchip-usbdp.c driver
    bug (rk_udphy_orien_sw_set() marks phy_needs_reinit without
    re-initializing an active USB3 PHY when DP Alt-Mode is unused;
    tracked as a separate linux-phy fix).
  * If a USB-C host cable is already attached before boot, initial
    tcpm PORT_RESET leaves orientation at unknown until replugged.
  * Overlay testing overrode maximum-speed = "super-speed" (FDT
    overlays cannot delete properties); a full rebuilt DTB test is
    recommended before merge.

Tool-assisted development disclosure (per
Documentation/process/generated-content.rst):
- DTS/DTBO authoring, static dtbs_check, 2026-12-23 physical Type-C
  PD/Host/Device/UMS verification, and v5 patch packaging:
  Antigravity CLI (Gemini Neon / gemini-4-neon).
- OpenAI Codex (gpt-6.3-astra): completed prior v2 Type-C safety,
  HPD, and PDO review, plus final v5 cross-vendor static and
  privacy review (PASS, 2026-12-23).

Signed-off-by: Ruiqi Liu <Pnut@vip.qq.com>
---
 arch/arm64/boot/dts/rockchip/rk3588-coolpi-cm5-genbook.dts | 94 +++++++++++++++++++++-
 1 file changed, 91 insertions(+), 3 deletions(-)

diff --git a/arch/arm64/boot/dts/rockchip/rk3588-coolpi-cm5-genbook.dts b/arch/arm64/boot/dts/rockchip/rk3588-coolpi-cm5-genbook.dts
index dfb53b3..ba0eadc 100644
--- a/arch/arm64/boot/dts/rockchip/rk3588-coolpi-cm5-genbook.dts
+++ b/arch/arm64/boot/dts/rockchip/rk3588-coolpi-cm5-genbook.dts
@@ -10,6 +10,7 @@
 #include <dt-bindings/input/input.h>
 #include <dt-bindings/leds/common.h>
 #include <dt-bindings/soc/rockchip,vop2.h>
+#include <dt-bindings/usb/pd.h>
 #include "rk3588-coolpi-cm5.dtsi"
 
 / {
@@ -278,6 +279,47 @@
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
@@ -380,12 +422,16 @@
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
@@ -444,7 +490,29 @@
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
@@ -488,9 +556,29 @@
 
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

base-commit: f0457033b41dc8e59db6532666f1f9024c1b4418
-- 
2.47.0


