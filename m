Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 06300606A31F
	for <linux-arm-kernel@archiver.kernel.org>; Wed, 23 Dec 2026 17:29:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=OkaV4sfZ;
	dkim=pass (1024-bit key) header.d=vip.qq.com header.i=@vip.qq.com header.a=rsa-sha256 header.s=s201512 header.b=nniJTigK
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Date:Subject:Cc:To:From:Message-ID:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=Kt64imybIaEUX2CFenFpEZx/KONQADDMmCc25xDle34=; b=OkaV4sfZatzUHK
	fiuG/3xpEDozvmn0fNX8eF/pS/p24qurN078XCKPZuS/lulInUxfCooWgzaStFLDkHSJ5xAx3OBp0
	L6MPsSfkBbh9zbJHt8r/vIpBICHxv1RRS4ZYCi3OSFSzFEU9vKgRqkFvn0p7KT51nmYVIRZOgFx46
	RbqDm2hMjsAvRylBaiSkh2dYAtHpyYoZI9QYT3j8ZEx9YFpYZzrxtSMElGD/L7O6m/wDK65Ib/0P9
	MSyOPsjogkhbNdBJ+ZPXf/cEf776L7NafJy9ukWYSCp1N5exvymWCRvmopuQQbXfKdXFECSS/4UU6
	Tush0CIgCnahJtDF2gAQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgQ9B-0000000DvYu-0Blj;
	Wed, 23 Dec 2026 17:29:05 +0000
Received: from out203-205-221-242.mail.qq.com ([203.205.221.242])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgQ98-0000000DvWA-1HHf;
	Wed, 23 Dec 2026 17:29:04 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=vip.qq.com;
	s=s201512; t=1798046939;
	bh=Kt64imybIaEUX2CFenFpEZx/KONQADDMmCc25xDle34=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=nniJTigK06a1qrGO0eEQAqtAFFyG7xnQ/KRkLKJ/9B+KmXjJDgG+o9BcTrcVZqrWB
	 XQdEU8Ha5elJ7NBf8wFwFGkzrzSTdnTTPd9B8yNr5WshoKTa/pNrYSWhw4aqsPtBxT
	 PSOxT6MDGFZ+N811G/KxIq8nYZiX2wyd01Thb55Y=
Received: from localhost ([122.4.67.128])
	by newxmesmtplogicsvrsza53-0.qq.com (NewEsmtp) with SMTP
	id 6F2198C8; Thu, 24 Dec 2026 01:27:50 +0800
X-QQ-mid: xmsmtpt1798046870tdabe2kvx
Message-ID: <tencent_9F78DECAE539EB5ACCEA08433809F6A67305@qq.com>
X-QQ-XMAILINFO: MllZffuBkEb5cZbx4wIQXu8D1l+P8SsxdD/h+oe1YzOTa+0rD14BvfloGJIWBp
	 bYIArMhiAECQzMYGkIWkH8hIHIHMlvY2fwJETHIp6Tyui+lbCpLO5QiuUSAz07XI2qOb1qEXuuUb
	 DFvFRsIuCNUGpgH4c2Ngtd/mDlNL49J2CLYVFqgnM+DVQZwCCwAHkWyzXBkgV76HRSUNBs11rrA1
	 82YcQwoKU0Ugk7DfrpQuVndBvL6apxzFALGWb2WpGyJAbLceHTROjo98BwXRWJSgp1iI41tH4RKV
	 6bq/dNMgwsNzbJPHNEagE9nb3pfjAkhqAq5YsIoWeLmbiuCwlp9Xu+A/JXviV/tSTSNJ3eZYNN0Q
	 SXk/tCWGgreNyPfTK2eoHvTdlJSNH4lePylH/1xpx/98rDyfjoC8EZhulAqpYpCQZTy4FMsnjftg
	 gTxE4rAFQTU04pncLE4kBrcankVN06Ch2eDJjABQzKyu1CorkBfVmmi09+8co9ic3ZzamWI29ans
	 vSD4R5ywgUVvVoKXaXmbNPh+TBbA4ZEOsAjgLeUpfmUwTHQ70Gy6SYVSkreOdCiQC3fGzugkvuMG
	 TGQjdXsDaZXRpylTIMItqfGawIZnhIe3cMtPAf+17/aoTrwFdEwjiC+PePQ9BoYPnsTc85QnL/zs
	 4kwAlGy5CtvisaJcDzvwLz1tClZMLRX7lHlFgxIGTYKtX1ZkiVZsgjPzG5Xa3zlfIGyT7C5Rf7MN
	 w3KWoHDkzRw/ynALpmixm1bzjH1dIq1qzttyvPlT02mtLpCXMmrIg0vmcjaL4JOBIDDqiLheAgiv
	 GcWzyxr7CwdrauVYV7nICica3ruzdgnn12Ry8gZO6/+QDZxHGNAhRlDZXXpfLKAQQiUOHeXuxmP3
	 BbMFsBsLgU6FCipFYSUchM5/pm8DeCfsrbSyi4vPXnMYUXsGuw0hwKv0lHMyI8oEfbofc2U0ZJsF
	 r8G3iLVbV/c035QWVCg27pqVciN8/OjQf9+WUNs8/sxg4DVpWvY9Wn2CoxUFxv7oZf5BFL6CyEUf
	 udO85z9nFwI2u4WYKwb/9BdKAR6Oaj5Gpi4Jb4b4C3/dghkqZrvLVt7L7V2lCqz8umBeL1wib3NS
	 xT6rer4i5cyqN3jyM=
X-QQ-XMRINFO: OD9hHCdaPRBwH5bRRRw8tsiH4UAatJqXfg==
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
Subject: [PATCH 3/5] arm64: dts: rockchip: Add speaker amp and HP detect on Cool Pi CM5 GenBook
Date: Thu, 24 Dec 2026 01:27:45 +0800
X-OQ-MSGID: <20261223172747.41301-3-Pnut@vip.qq.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261223172747.41301-1-Pnut@vip.qq.com>
References: <20261223172747.41301-1-Pnut@vip.qq.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261223_092902_685343_7D4B13E2 
X-CRM114-Status: GOOD (  10.52  )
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

Replace the inherited generic audio-graph-card node ("rk3588-es8316")
on Cool Pi CM5 GenBook with a dedicated simple-audio-card node named
"coolpi-genbook" so the laptop can describe its GPIO-controlled stereo
speaker amplifier (GPIO1_PA6, active-high), 3.5 mm headphone jack
detection (GPIO1_PB5, active-high with pull-up), and separate internal
(MIC1) and headset (MIC2) microphone inputs without breaking the
shared rk3588-es8316 ALSA UCM2 profile used by other RK3588 boards.

VCC-supply is intentionally omitted on speaker-amplifier (falling back
to a dummy regulator) because no carrier-board schematic is available
to verify the exact physical power rail feeding the amplifier.

Testing:
- Static checks: make ARCH=arm64 W=1 CHECK_DTBS=y passes with zero
  new warnings on rk3588-coolpi-cm5-genbook.dtb and
  rk3588-coolpi-cm5-evb.dtb (EVB DTB byte-identical to Patch 1).
- Physical hardware (Cool Pi CM5 GenBook via equivalent DT overlay on
  Armbian 7.3.10-edge-rockchip64, PipeWire 1.6.2 + WirePlumber,
  companion coolpi-genbook ALSA UCM2, 2026-12-23):
  * Sound card probes as card0 simple-card - coolpi-genbook
    (id=coolpigenbook) exposing all 37 ALSA controls including
    Speaker Switch and Headphones Jack.
  * Built-in stereo speakers: clean, pop-free playback; centered
    stereo phase comparison confirmed Playback Polarity 'Normal' is
    louder and in-phase vs 'R Invert'; amp gpio-6 transitions
    out lo -> out hi -> out lo cleanly after 5 s DAPM pmdown_time.
  * 3.5 mm headphone jack: GPIO_ACTIVE_HIGH polarity confirmed
    (gpio-13 in lo -> in hi -> in lo; Headphones Jack off -> on ->
    off); headphone playback clean while speakers stay 100% silent
    (gpio-6 out lo); a 2.5 s forced Speaker Switch=on probe confirmed
    no mechanical speaker disconnect in the 3.5 mm jack.
  * Internal microphone (MIC1 / lin1-rin1): clear 5 s voice capture
    (-19.6 dBFS RMS, -3.8 dBFS voice peak after initial 200 ms ADC
    startup transient).
  * PipeWire auto-switching: unplugged defaults to Speaker + Internal
    Microphone (lin1-rin1); plug/unplug cleanly switches between
    Headphones (Speaker Switch=off, gpio-6 out lo) and Speaker.
- Untested scope:
  * 4-pole TRRS headset microphone capture on MIC2 (lin2-rin2) was
    not physically tested (only a 3-pole TRS headphone was available).
  * 6.18.70-current was tested offline via fdtoverlay only; full
    rebuilt DTB boot (replacing overlay testing) remains follow-up.

Tool-assisted development disclosure (per
Documentation/process/generated-content.rst):
- DTS/DTBO authoring, offline dtbs_check/UCM2 validation, automated
  non-physical HIL, 2026-12-23 live physical audio verification, and
  v5 patch packaging: Antigravity CLI (Gemini Neon / gemini-4-neon).
- OpenAI Codex (gpt-6.3-astra): completed prior v2 UCM isolation
  review and non-physical HIL audit; final v5 cross-vendor audit is
  scheduled prior to upstream submission.

Signed-off-by: Ruiqi Liu <Pnut@vip.qq.com>
---
 arch/arm64/boot/dts/rockchip/rk3588-coolpi-cm5-genbook.dts | 54 ++++++++++++++++++++++
 1 file changed, 54 insertions(+)

diff --git a/arch/arm64/boot/dts/rockchip/rk3588-coolpi-cm5-genbook.dts b/arch/arm64/boot/dts/rockchip/rk3588-coolpi-cm5-genbook.dts
index 66e641d..dfb53b3 100644
--- a/arch/arm64/boot/dts/rockchip/rk3588-coolpi-cm5-genbook.dts
+++ b/arch/arm64/boot/dts/rockchip/rk3588-coolpi-cm5-genbook.dts
@@ -16,6 +16,8 @@
 	model = "CoolPi CM5 GenBook";
 	compatible = "coolpi,pi-cm5-genbook", "coolpi,pi-cm5", "rockchip,rk3588";
 
+	/delete-node/ analog-sound;
+
 	backlight: backlight {
 		compatible = "pwm-backlight";
 		enable-gpios = <&gpio4 RK_PA3 GPIO_ACTIVE_HIGH>;
@@ -38,6 +40,40 @@
 		gpios = <&gpio1 RK_PC0 GPIO_ACTIVE_LOW>;
 	};
 
+	es8316-sound {
+		compatible = "simple-audio-card";
+		pinctrl-names = "default";
+		pinctrl-0 = <&hp_det>;
+		simple-audio-card,name = "coolpi-genbook";
+		simple-audio-card,aux-devs = <&speaker_amp>;
+		simple-audio-card,format = "i2s";
+		simple-audio-card,hp-det-gpios = <&gpio1 RK_PB5 GPIO_ACTIVE_HIGH>;
+		simple-audio-card,mclk-fs = <256>;
+		simple-audio-card,pin-switches = "Speaker";
+		simple-audio-card,widgets =
+			"Microphone", "Mic Jack",
+			"Microphone", "Internal Mic",
+			"Headphone", "Headphones",
+			"Speaker", "Speaker";
+		simple-audio-card,routing =
+			"MIC1", "Internal Mic",
+			"MIC2", "Mic Jack",
+			"Headphones", "HPOL",
+			"Headphones", "HPOR",
+			"Speaker Amplifier INL", "HPOL",
+			"Speaker Amplifier INR", "HPOR",
+			"Speaker", "Speaker Amplifier OUTL",
+			"Speaker", "Speaker Amplifier OUTR";
+
+		simple-audio-card,cpu {
+			sound-dai = <&i2s0_8ch>;
+		};
+
+		simple-audio-card,codec {
+			sound-dai = <&es8316>;
+		};
+	};
+
 	gpio-keys {
 		compatible = "gpio-keys";
 		pinctrl-names = "default";
@@ -164,6 +200,14 @@
 		pinctrl-0 = <&usb_host_pwren>;
 		vin-supply = <&vcc5v0_usb>;
 	};
+
+	speaker_amp: speaker-amplifier {
+		compatible = "simple-audio-amplifier";
+		enable-gpios = <&gpio1 RK_PA6 GPIO_ACTIVE_HIGH>;
+		pinctrl-names = "default";
+		pinctrl-0 = <&spk_amp_en>;
+		sound-name-prefix = "Speaker Amplifier";
+	};
 };
 
 &edp1 {
@@ -298,6 +342,16 @@
 };
 
 &pinctrl {
+	es8316 {
+		hp_det: hp-det {
+			rockchip,pins = <1 RK_PB5 RK_FUNC_GPIO &pcfg_pull_up>;
+		};
+
+		spk_amp_en: spk-amp-en {
+			rockchip,pins = <1 RK_PA6 RK_FUNC_GPIO &pcfg_pull_none>;
+		};
+	};
+
 	hdmi {
 		hdmi0_tx_on_h: hdmi0-tx-on-h {
 			rockchip,pins = <4 RK_PB0 RK_FUNC_GPIO &pcfg_pull_none>;

base-commit: f0457033b41dc8e59db6532666f1f9024c1b4418
-- 
2.47.0


