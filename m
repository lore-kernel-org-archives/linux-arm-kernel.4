Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 61537606A31F
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 31 Dec 2026 18:20:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=ts36MpCz;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QoMw+L7Y
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:Message-Id:
	Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:From:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=TjK6z9+soySvRBQMG9fOaOCSqPVzFMRBDstmYSjKbv8=; b=ts36MpCzIHurjgbxsHILVmksWG
	dIWID1fjwNXUagfpx98MAbUmQQ7wbJQOvEmG2wB0TZ/kWF1mNm7WEB0VncG1WnhOe6KSK6Cg4KsRm
	B2QN+S5hLoAJOXOE+Ud/ttjRMce8ys3Bfsx8Wp1qxuMQy5HGSgkJHmFeYoEjzkmQUBAL8fc8kZUrr
	Bod3122Ed5ese9FT2KGBPPoHnrpLq1cXNlMa5kryXxfHkqklng5uZ5IT2/MHpVNSQP0gm8nXgE1H0
	5WHdKETTtRTrGbAyi54SoD82LYhRIBDrBmSkpYgeQJtVI160pMKEmrP071Z7RwTvqUoPLX7A+QyqI
	jbo510DQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.3 #2 (Red Hat Linux))
	id 1xjKlb-00000000PHN-1TwN;
	Thu, 31 Dec 2026 18:20:47 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.3 #2 (Red Hat Linux))
	id 1xjKlZ-00000000PH5-46f3;
	Thu, 31 Dec 2026 18:20:46 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 701FD611FE;
	Thu, 31 Dec 2026 18:20:45 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798741245;
	b=o1rKoaKfuqry2Gbc9OLo6wq4A4oL7Si7VE61pRRFGXF3Je48RVNT8xMo1OEOSK4IPQHs
	 vuvWADWiftnS4+Pjb2GOiFPUeF58odCj+6HxH5FNK+RquqqwqD2TuDlWDF9x5M4C04Qnu
	 c/9+LD9HQR7EDzmqDTQ03Sqj8xpdF3qBkD6/ISRlRANQKhTEVtUBf30cZt/bLwECwQW/4
	 D+2OrU5CAG0E7QEPXPbFPKV0HMmnWVcTvziv7u14jxllIrlpfuT7O/calHycq1iG9dAl+
	 /mQjqPZ4g5Wh4k5H1Vptq5Shseuhyo121q1ZOMyqaFNv7gwqL8zz87RjcsK2f4oxTPw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798741245;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=TjK6z9+soySvRBQMG9fOaOCSqPVzFMRBDstmYSjKbv8=;
	b=d5dd+56qWxewgdt+dZFj1kCgNDScE32wQYVVHqDWGucsaVC7ybN0SzAgmGEfp0ckfMOs
	 zsn6vQTyp8TjPn+ugE49quE3oxt/mThKUUbcjsSl50MQTAnE8AfegixIywkPPSiD8O6so
	 X7JEnYRZLORyoOX1KiyG3DE7vbaNPxuxKdbglzpgGlxsXEApApzt7sgjuo86lU+vkNXBG
	 +kzPl+IZFhWCA3X1ZvDYahL/1xERKpppzlghNi1pmYNqpUhPtsBP59Lx73HBwK02fN+2e
	 Ck4+lGkqdxD+Jaanefl6dCFnX9dc4o0tY/mQ/CYUaueezsGA6dwQ5zKfFkHaZjJIZwg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id A5F441F000C4;
	Thu, 31 Dec 2026 18:20:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798741245;
	bh=TjK6z9+soySvRBQMG9fOaOCSqPVzFMRBDstmYSjKbv8=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=QoMw+L7YUTpyB9eWW6tk6/3Y9DTeuOQyiFJ7NO7qY0kqaHcz5jmTUAerVTnhZFlbh
	 S/yK6ouW/tab2MP45ygnmlKVOArcd0ohXZ/U/XtgJcSC22d7DbT7LtsvXdbcccutvn
	 rq5mUO6GQtHk4Qb2614uBjeUIuf0OXkYnvZI+dYIdAv4KF1QD3zPW+bU+w7kEQweFA
	 kLXps/OFCG+A5HlSF4Ks/m1U83ZHp4zJkiirw+xSB1FPzGAtl+nknWEeOx2v2/yn8b
	 d+xRJXL1BYSM+nIzUOhrPdEG8yTR8cqHRBXqmVbQbEJF0Ly+7XlJVvosGaTsqKSaDF
	 I5tmJlG1Rn2LQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 1234754E42;
	Thu, 31 Dec 2026 18:20:44 +0000 (UTC)
From: Petr Hodina via B4 Relay <devnull+petr.hodina.protonmail.com@kernel.org>
Date: Thu, 31 Dec 2026 19:20:35 +0100
Subject: [PATCH] arm64: dts: rockchip: Enable USB peripheral mode on
 PinePhone Pro
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261231-b4-pinephonepro-uboot-v1-1-7cee52710e32@protonmail.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXMQQqEMAyF4atI1ga0tIpzlcFFq1HjoimtiiDe3
 TqzefAt3n9BosiU4FNcEOngxOIz6rKAYbF+JuQxG1Slmlopg05jYE9hkTxRcHciG9pm6rTWnTW
 tgfwNkSY+f91v/3fa3UrD9sbgvh+5zuKweQAAAA==
X-Change-ID: 20261225-b4-pinephonepro-uboot-a6f94449a575
To: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Heiko Stuebner <heiko@sntech.de>
Cc: devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-rockchip@lists.infradead.org, Rudraksha Gupta <guptarud@gmail.com>, 
 Quentin Schulz <quentin.schulz@cherry.de>, Ondrej Jirman <megi@xff.cz>, 
 David Heidelberg <david@ixit.cz>, Petr Hodina <petr.hodina@protonmail.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798741243; l=2124;
 i=petr.hodina@protonmail.com; s=20260107; h=from:subject:message-id;
 bh=+X80ODpdqd5XlVfb3ZZccWzcL9dwRLUkvh60WNDWpa0=;
 b=JaJctyMEYHZMsKm3y+cs9DCXl9s8W+oc7p51YTCD7Pv+90E/irJAf8A7ev8Sjswo4pxgk2iQj
 DYxaIoXI1gPD0j+A8vKdcKBzP3R0OQu3N6hyd91XzXyjZ63ymw/DVt/
X-Developer-Key: i=petr.hodina@protonmail.com; a=ed25519;
 pk=3QaVc6AaAu1IsyyH86+LIOOFhD7kCws8Xhe+wwyE7Bg=
X-Endpoint-Received: by B4 Relay for petr.hodina@protonmail.com/20260107
 with auth_id=594
X-Original-From: Petr Hodina <petr.hodina@protonmail.com>
X-BeenThere: linux-arm-kernel@lists.infradead.org
X-Mailman-Version: 2.1.34
Precedence: list
List-Id: <linux-arm-kernel.lists.infradead.org>
List-Archive: <http://lists.infradead.org/pipermail/linux-arm-kernel/>
List-Post: <mailto:linux-arm-kernel@lists.infradead.org>
List-Help: <mailto:linux-arm-kernel-request@lists.infradead.org?subject=help>
List-Subscribe: <http://lists.infradead.org/mailman/listinfo/linux-arm-kernel>,
 <mailto:linux-arm-kernel-request@lists.infradead.org?subject=subscribe>
Reply-To: petr.hodina@protonmail.com
Sender: "linux-arm-kernel" <linux-arm-kernel-bounces@lists.infradead.org>
X-Spam-Status: No, score=-19.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Ondrej Jirman <megi@xff.cz>

Enable the USB 2.0 PHY and the dwc3 controller behind the USB-C port.
Set the controller to peripheral mode so that the port can be used
as a USB gadget (e.g. DFU or mass storage from the u-boot bootloader).

Signed-off-by: Ondrej Jirman <megi@xff.cz>
Tested-by: Petr Hodina <petr.hodina@protonmail.com>
Signed-off-by: Petr Hodina <petr.hodina@protonmail.com>
---
Quentin Schulz asked for this change to go Linux first based on the U-Boot
patch series:
https://lore.kernel.org/u-boot/20261011-b4-pinephone-pro-defconfig-v2-0-6b7be35fbee7@protonmail.com/

The PinePhone Pro device tree leaves the USB 2.0 PHY and the dwc3
controller behind the USB-C port disabled. Therefore the port cannot be used as
a USB gadget for example for DFU or mass storage from U-Boot.

Enable both and set the controller to peripheral mode. The controller is
given only the USB 2.0 PHY and is limited to high-speed, so SuperSpeed is
not enabled.
---
 .../arm64/boot/dts/rockchip/rk3399-pinephone-pro.dts | 20 ++++++++++++++++++++
 1 file changed, 20 insertions(+)

diff --git a/arch/arm64/boot/dts/rockchip/rk3399-pinephone-pro.dts b/arch/arm64/boot/dts/rockchip/rk3399-pinephone-pro.dts
index 1a36d54ddfa2..071515d0c505 100644
--- a/arch/arm64/boot/dts/rockchip/rk3399-pinephone-pro.dts
+++ b/arch/arm64/boot/dts/rockchip/rk3399-pinephone-pro.dts
@@ -810,6 +810,14 @@ &tsadc {
 	status = "okay";
 };
 
+&u2phy0 {
+	status = "okay";
+};
+
+&u2phy0_otg {
+	status = "okay";
+};
+
 &uart0 {
 	pinctrl-names = "default";
 	pinctrl-0 = <&uart0_xfer &uart0_cts &uart0_rts>;
@@ -835,6 +843,18 @@ &uart2 {
 	status = "okay";
 };
 
+&usbdrd3_0 {
+	status = "okay";
+};
+
+&usbdrd_dwc3_0 {
+	dr_mode = "peripheral";
+	maximum-speed = "high-speed";
+	phys = <&u2phy0_otg>;
+	phy-names = "usb2-phy";
+	status = "okay";
+};
+
 &vopb {
 	status = "okay";
 	assigned-clocks = <&cru DCLK_VOP0_DIV>, <&cru DCLK_VOP0>,

---
base-commit: 7fb701e686ca2395cb196a473617499557d0e56c
change-id: 20261225-b4-pinephonepro-uboot-a6f94449a575

Best regards,
--  
Petr Hodina <petr.hodina@protonmail.com>



