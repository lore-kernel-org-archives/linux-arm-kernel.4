Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C1611606A31F
	for <linux-arm-kernel@archiver.kernel.org>; Sat,  2 Jan 2027 11:33:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=SJw5EhKy;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=desiato.20200630 header.b=QdG3GPuu;
	dkim=pass (1024-bit key) header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=WvPvXpo0
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Date:Subject:Cc:To:From:Message-ID:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=pCSLQqRGo5CUMruN3j3Vmn9ajVxHTw//T7GBMBTcFMs=; b=SJw5EhKyjXIPm+
	GMRREXmj4vO37cHnbic3DV3mIgHWJlE9TlpTVhA29wWoQ/JR/UVQJCsTIlMWW32g8F2xSwRR5TjnC
	3PQpkexiPuW7q29cuNQe9KWU2Z2DfM1nU5ayO2rz8NE6BATykoNY6sPq6+07yOtb7dxHxYH4q+Bqa
	MXuSbYahpMQ2Lwa+Bao2Q//rsJqn+DV0GYghA0pRLyH6G+qt4eWLu4HEb2KeUGt9AqQjp++tzStWO
	vIozotjNibB6/yJz7S09Z9NJ2v+FZgseU5Z9c7bD6Z5WsYOz6IGwxgs6do0dyOg/UO/3gJgTPs0Lx
	sVkee0Th6ZKg19/JXowA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.3 #2 (Red Hat Linux))
	id 1xjxMh-00000002So1-22lt;
	Sat, 02 Jan 2027 11:33:39 +0000
Received: from desiato.infradead.org ([2001:8b0:10b:1:d65d:64ff:fe57:4e05])
	by bombadil.infradead.org with esmtps (Exim 4.100.3 #2 (Red Hat Linux))
	id 1xjxMg-00000002Snq-2dbk;
	Sat, 02 Jan 2027 11:33:38 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=desiato.20200630; h=Content-Transfer-Encoding:MIME-Version
	:References:In-Reply-To:Date:Subject:Cc:To:From:Message-ID:Sender:Reply-To:
	Content-Type:Content-ID:Content-Description;
	bh=pCSLQqRGo5CUMruN3j3Vmn9ajVxHTw//T7GBMBTcFMs=; b=QdG3GPuubendXCGw3ihW2328u1
	FBrhWuiWf3w0wfBIBfSouR8F0wekrPVIwDrLUA7rxuRgJnPFC1tE5M+u4IbWV1DjxAcMzOH0K6Sw9
	DHAJqQxz46+j3i61Z2KCWzDJV/gr1y2SrB3lt30UknZaBcaLoO0KLLXESVpnS6jUYwlV7B2BQl6oB
	dEYUGsy0Pi7Mm4mwUuEBp9pjjm/5RsYqRMi7D0FcOt9dbFqUqDJbiMlxn32Rk8L270P6n5I2CZI4G
	gYkJfF5sSRNtGqkHtWlv+VSmcv7bhL8AfkurcnrDb95L1VoIoL7FvgSXD9HMtZkGlf7f7LKpRcZ0W
	n4Ip2+PA==;
Received: from out203-205-221-247.mail.qq.com ([203.205.221.247])
	by desiato.infradead.org with esmtps (Exim 4.100.3 #2 (Red Hat Linux))
	id 1xjxMc-00000000Dho-1smc;
	Sat, 02 Jan 2027 11:33:37 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qq.com; s=s201512;
	t=1798889605; bh=pCSLQqRGo5CUMruN3j3Vmn9ajVxHTw//T7GBMBTcFMs=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=WvPvXpo015P+F2/EbopQYVi+GQ2Wi8nsOFaNq0y9381whj8xnCKVeKjMuX3g/lL1+
	 0tR+Ysjd3DuRuhbJ4MH6afX49viKVWIFsfhSmkRiaFa6dWxteEZSBGo1X5koOmzFmF
	 1EAnHhP9Z2sFls1t/7NAK0iXlMGhcfS2TC4NUiUs=
Received: from feng-VMware-Virtual-Platform.localdomain ([171.88.96.234])
	by newxmesmtplogicsvrsza73-0.qq.com (NewEsmtp) with SMTP
	id 80523A75; Sat, 02 Jan 2027 19:32:05 +0800
X-QQ-mid: xmsmtpt1798889535t9s0kxnc4
Message-ID: <tencent_80C1B09BEAB3C90F6422782FAF4693394E08@qq.com>
X-QQ-XMAILINFO: NmJmobg+FomVMkTsZGk/NJx3AzAbJHAXcdyGSeaJ4LljTFzi2TvBbVNSo+eykZ
	 pxTwjFwtkd04KS7MUp3kd6zXyRDxyr9/bsoYdhYWMQRHjd4vxoMpS4rSvxaiXQdaGJk2z0HEuT16
	 EBoOLxzfDAvpS92Uhik4VfmMJJZPxW5Fly9Yyt5v0li8nqrJA0lEm4SEORKYZItxwxj1vOJJchc7
	 ysOopH41q4VSf0RkFQNdKvNeBeg7zx/wb4xjfqUccMh7vbUW24ZHTNHv+zRkJPnWj4635nmoL8t5
	 +SQhNmrXxzldmH67Zc6J83epm6De6xWufRjR7DIJBCmk5p4WDP/kYlxZXxbf61hgu0sir8mj0914
	 eVVFjzgiGOOesOv2TOEug6CwaEBfYfRqjZq+4ranLvfm770wXee37/yQH6eEZnZWyb4qoMsLfsG5
	 aXKPr4VGOSmlJMR750KE/efxqrimHhoGT7Sk4Qu2oBgBHIAL1XhZjrXGWGabqdZwEJSU6nuoR2G7
	 F8dFvPz4u+KWMXTCs74JqP379bk4VglptQERij2hwd/WfNsX9w9fEWUiLW2lrGY05BkqcyQafIoJ
	 QkIDUr+CwTAtU0V3O/u+Ay+3XGWcf0JKMbl7D9bfLyamHv6eEibAdZyghms2w1aoyeGvNTar+5Bp
	 /M/jwLQOFZyFmPsn2rRrqXWWiJrtsz1UwVeulGT45SwUQCn9P6ce6A1yRrbs7yATGBeKMSkrW3W2
	 rLLF6D74HuEAiwKxShaWJMo1Uh12KvbeyHXO3bCI1Zn1j6yQSITigp9NuMVIrtubY0z5IofAJJcS
	 7LwJZ/1Z5BwlYb91fAiGGmq8dqGSOJPrm6wnF4/acouarwao7EfmMqXz0UZ99hshcyo8p/KHSkr6
	 GBAeCSYm4JoMGqo663YJoogUYWWXlToKnZbhQFtvJniM+pRx8jrm8eiF/0LqZgtemJTByKlnP0Mq
	 8zTVZnxMTljfZXfG5LTNIfKsGTxpBZsaSXK6d1hBOjlp110r+aZOOaYC2sRlv2k8o5pQVe3WHJh3
	 htHTGSYwlFtoA5FQZzqh5wQ/GXf5ilIBJivs4AyivGGriKfrvQMZG7ehH+4hV1MG4zY6rbWFxDen
	 /DjuVUFquX/5MwSed4KVanZzczldtqqHw1FHKX/VcTSPd2AsM2VLP9eJcTaRXV1Q4utN7wn8P332
	 gz1yvXRsMJ00e3cU59c+x7GXBI
X-QQ-XMRINFO: OWPUhxQsoeAVwkVaQIEGSKwwgKCxK/fD5g==
X-QQ-USESPAMBG: true
From: HaiFeng Zhang <3168522529@qq.com>
To: Heiko Stuebner <heiko@sntech.de>
Cc: Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-rockchip@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	HaiFeng Zhang <3168522529@qq.com>
Subject: [PATCH v2 3/3] arm64: dts: rockchip: add support for the Firefly AIO-3399C
Date: Sat,  2 Jan 2027 19:31:24 +0800
X-OQ-MSGID: <20270102113124.114108-3-3168522529@qq.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20270102113124.114108-1-3168522529@qq.com>
References: <20270102113124.114108-1-3168522529@qq.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20270102_113335_078921_B631C612 
X-CRM114-Status: GOOD (  17.34  )
X-Spam-Score: 0.0 (/)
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
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Add a device tree for the Firefly AIO-3399C board, an RK3399 based
board from Firefly.

The board is largely compatible with the Firefly-RK3399 and reuses
rk3399-firefly.dtsi. Compared to that, the AIO-3399C needs:

  - a fixed regulator for the USB hub enable (GPIO1_A0) and the USB
    host supply on GPIO4_D5, with the hub power pins driven high;
  - the suspend voltage selector of vdd_cpu_b set;
  - i2c7 enabled at 400 kHz for the external connector;
  - GPIO1_C6 (hp-con) hogged high, which is required for the analog
    audio path on this board.

The UART, eMMC (HS400), USB host, GMAC and audio (RT5640) were tested.
Signed-off-by: HaiFeng Zhang <3168522529@qq.com>
---
 arch/arm64/boot/dts/rockchip/Makefile         |  1 +
 .../boot/dts/rockchip/rk3399-firefly-aioc.dts | 76 +++++++++++++++++++
 2 files changed, 77 insertions(+)
 create mode 100644 arch/arm64/boot/dts/rockchip/rk3399-firefly-aioc.dts

diff --git a/arch/arm64/boot/dts/rockchip/Makefile b/arch/arm64/boot/dts/rockchip/Makefile
index 0942307..6e041fc 100644
--- a/arch/arm64/boot/dts/rockchip/Makefile
+++ b/arch/arm64/boot/dts/rockchip/Makefile
@@ -154,3 +154,4 @@ dtb-$(CONFIG_ARCH_ROCKCHIP) += rk3588s-nanopi-r6c.dtb
 dtb-$(CONFIG_ARCH_ROCKCHIP) += rk3588s-rock-5a.dtb
 dtb-$(CONFIG_ARCH_ROCKCHIP) += rk3588s-odroid-m2.dtb
 dtb-$(CONFIG_ARCH_ROCKCHIP) += rk3588s-orangepi-5.dtb
+dtb-$(CONFIG_ARCH_ROCKCHIP) += rk3399-firefly-aioc.dtb
diff --git a/arch/arm64/boot/dts/rockchip/rk3399-firefly-aioc.dts b/arch/arm64/boot/dts/rockchip/rk3399-firefly-aioc.dts
new file mode 100644
index 0000000..f6d4e21
--- /dev/null
+++ b/arch/arm64/boot/dts/rockchip/rk3399-firefly-aioc.dts
@@ -0,0 +1,76 @@
+// SPDX-License-Identifier: (GPL-2.0+ OR MIT)
+/*
+ * Device Tree for the Firefly AIO-3399C board.
+ */
+
+
+/dts-v1/;
+#include "rk3399-firefly.dtsi"
+
+/ {
+	model = "Firefly AIO-3399C";
+	compatible = "firefly,aio-3399c", "rockchip,rk3399";
+
+	vcc5v0-hub-en {
+		compatible = "regulator-fixed";
+		enable-active-high;
+		gpio = <&gpio1 RK_PA0 GPIO_ACTIVE_HIGH>;
+		pinctrl-names = "default";
+		pinctrl-0 = <&usb30_hub_en>;
+		regulator-always-on;
+		regulator-name = "vcc5v0_HUB_EN";
+	};
+
+};
+
+&io_domains {
+	bt656-supply = <&vcc_3v0>;
+};
+
+&vdd_cpu_b {
+	fcs,suspend-voltage-selector = <1>;
+};
+
+&usbdrd_dwc3_0 {
+	dr_mode = "host";
+};
+
+&vcc5v0_host {
+	gpio = <&gpio4 RK_PD5 GPIO_ACTIVE_HIGH>;
+};
+
+&vcc5v0_host_en {
+	rockchip,pins = <4 RK_PD5 RK_FUNC_GPIO &pcfg_pull_none>;
+};
+
+&i2c7 {
+	status = "okay";
+	clock-frequency = <400000>;
+};
+
+&pinctrl {
+	pinctrl-names = "default";
+	pinctrl-0 = <&host_hub_vcc>;
+
+	host-hub-vcc {
+		host_hub_vcc: host-hub-vcc {
+			rockchip,pins = <1 RK_PC7 RK_FUNC_GPIO &pcfg_output_high>,
+					<2 RK_PA4 RK_FUNC_GPIO &pcfg_output_high>;
+		};
+	};
+
+	usb3 {
+		usb30_hub_en: usb30-hub-en {
+			rockchip,pins = <1 RK_PA0 RK_FUNC_GPIO &pcfg_pull_none>;
+		};
+	};
+};
+
+&gpio1 {
+	hp-con-hog {
+		gpio-hog;
+		gpios = <RK_PC6 GPIO_ACTIVE_HIGH>;
+		output-high;
+		line-name = "hp-con";
+	};
+};
-- 
2.43.0


