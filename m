Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 412FE606A31F
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 31 Dec 2026 16:41:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=OItgVSXo;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XDYn20uT
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:Message-Id:
	Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:From:
	Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender
	:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=fmu6bmMvSdi5y6ud0aZp+BqvPkDNcC48ZN/4BAZF3eg=; b=OItgVSXoa0vSziEu72R6d86Ywi
	7avRwJMkaPG0JNI8u3pzLuUHaPsTQcPQb8O6hVNoMWdtZbf4Vxj4Hpdd7P/sTiewLJMCagoyS4Bzm
	IoFnulhNfjoWU+uN3Tmr+hr4P6Z43b9LhBi0bA//9BFYM4xC2I1nC5F6hMquoqSwe3Nr85KI/vyxj
	4OXIwppab+2PYBe75EueeHqMmdOihs/Veb8QwjBusfMONM7R0I/TBa52VJ6xg7j1OaQ2gvge3gTNv
	w8iK3XKbo+o4hoaU4VpbefxscyRyR/AbYxhO5knyS7mdls4YoBbiOEni6iklDiF9hFYZoL5JTlf1v
	V10dJAwg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.3 #2 (Red Hat Linux))
	id 1xjJDC-00000000JIM-0Pji;
	Thu, 31 Dec 2026 16:41:10 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.3 #2 (Red Hat Linux))
	id 1xjJDA-00000000JI7-3Lbb;
	Thu, 31 Dec 2026 16:41:08 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id DB35860CED;
	Thu, 31 Dec 2026 16:41:07 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D823A1F000CA;
	Thu, 31 Dec 2026 16:41:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798735267;
	bh=fmu6bmMvSdi5y6ud0aZp+BqvPkDNcC48ZN/4BAZF3eg=;
	h=From:Date:Subject:To:Cc;
	b=XDYn20uTaRsR7coG6igsNbFqW5ZE8R06xiS+4dg/wpd35/KRsDQmPzA+0UvOXV489
	 HgpzVnOAV5mIUTE0wQXswlroH0OqCRGMyZQ65R7wyAxRQ64qhH+AigtnBe3QRyCucD
	 Z+seZPpGNVOnOY2nFRIaarADxikbrdmk2niSAP63wKY2TKn4iVUjXsN73IqNQJSP/S
	 cxNa0xUl7JXgP8xF9vs8iafFvs59IGU9gjO3CJdXog009cBWlGx7119I+3aDTTdT7S
	 dGtL6BnkvpXWOnxJPJ2YzDP7njQH0VNjwXIkDbzImj2Ny/qv3xHwkOKAxpQYTWJb6+
	 IEuqNTkXxGxaA==
From: Mark Brown <broonie@kernel.org>
Date: Thu, 31 Dec 2026 16:38:22 +0000
Subject: [PATCH] arm64: dts: amlogic: gxl: Fix and disable the CPU PMU
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261231-arm64-amlogic-pmu-v1-1-a3c1fec00ebc@kernel.org>
X-B4-Tracking: v=1; b=H4sIAAGFNmsC/yXMQQ6DIBBA0auYWXcSQDS0V2lcIJ3SMaIG1JgY7
 y7V5Vv8v0OiyJTgVewQaeXE45AhHwW4nx08IX+yQQlVS1UKtDHUGm3oR88Op7CgfUqtpamUMBX
 kbor05e16vpvbaWk7cvN/BMdxAvc2XZh1AAAA
X-Change-ID: 20261230-arm64-amlogic-pmu-a91441852085
To: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Neil Armstrong <neil.armstrong@linaro.org>, 
 Kevin Hilman <khilman@baylibre.com>, Jerome Brunet <jbrunet@baylibre.com>, 
 Martin Blumenstingl <martin.blumenstingl@googlemail.com>, 
 =?utf-8?q?Andreas_F=C3=A4rber?= <afaerber@suse.de>, 
 Carlo Caione <carlo@endlessm.com>
Cc: devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-amlogic@lists.infradead.org, Mark Brown <broonie@kernel.org>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=3251; i=broonie@kernel.org;
 h=from:subject:message-id; bh=LFXRPuiOoO1u+Ic45FLmRPtSDTO0dwkuCZi5HRBMrjs=;
 b=owGbwMvMwCWm/754w+YLFp2Mp9WSGLLNWufy+4WnyX349WrGxnnNDDGrVmW0swSE2h7bPkH7l
 WtLzer8jlIWBjEuBlkxRZa4LO6X9SWv1/AdXNgGM4eVCWQIAxenAEwkP4fhD9+iklYurrv59SHz
 Rf8FHruROe3J2shLz/enhfMY7aswX8jwz0DxX3sU5w/tWAvrj7bq8f4mLietpSat+WcvE1RxyUW
 BAQA=
X-Developer-Key: i=broonie@kernel.org; a=openpgp;
 fpr=3F2568AAC26998F9E813A1C5C3F436CA30F5D8EB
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
X-Spam-Status: No, score=-24.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

meson-gx.dtsi describes one PMU overflow interrupt per CPU, on SPIs 137,
138, 153 and 154. That does not match GXL, which combines the overflow
interrupts of all four CPUs into SPI 137.  Downstream kernels for the
board describe the PMU like this[1].

As we route SPI 137 to CPU0 an overflow on any other CPU interrupts
CPU0, meaning the event is lost.  Further, since the interrupt is level
triggered and nothing clears it CPU0 takes it repeatedly until the core
disables it. This was seen when attempting to sample cycles on CPU1 of
an AML-S905X-CC (Le Potato).  It also causes KVM guests to
intermittently lose counter overflows, depending on which CPU they run
on, which can be reproduced with kvm-unit-tests.

The PMU driver does not support this configuration, and both Mark
Rutland[2] and Marc Zyngier[3] have raised substantial concerns with the
idea of attempting to do so.  The Amlogic kernel has some code to allow
the driver to run on these platforms which seems to demonstrate the
concerns Mark and Marc raised[4].

Update the GXL DT to describe the actual hardware configuration, but
also mark the node as disabled given the issues with software support
and note the issue.  The PMU driver would probe with only CPU0, but this
seems more likely to confuse userspace than to be helpful.

GXM includes meson-gxl.dtsi so it gets the same changes.  Downstream
kernels show one combined interrupt per cluster there[5], with SPI 137
covering the same four CPUs as for GXL, so it is also affected and
currently the second cluster is not described accurately.

Link: https://github.com/khadas/linux/blob/d71236547be9b86d527de0f62c2092ec032fd0fa/arch/arm64/boot/dts/amlogic/mesongxl.dtsi#L123 [1]
Link: https://lore.kernel.org/r/20190121172325.GD47506@lakrids.cambridge.arm.com [2]
Link: https://lore.kernel.org/r/8735pcq63o.wl-maz@kernel.org [3]
Link: https://github.com/LineageOS/android_kernel_amlogic_linux-4.9/commit/4e32d573ace2611df25b59d0045833baac3e5708 [4]
Link: https://github.com/khadas/linux/blob/d71236547be9b86d527de0f62c2092ec032fd0fa/arch/arm64/boot/dts/amlogic/mesongxm.dtsi#L245-L257 [5]
Fixes: 15abee8ab055 ("ARM64: dts: amlogic: Add basic support for Amlogic S905X")
Signed-off-by: Mark Brown <broonie@kernel.org>
---
 arch/arm64/boot/dts/amlogic/meson-gxl.dtsi | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/arch/arm64/boot/dts/amlogic/meson-gxl.dtsi b/arch/arm64/boot/dts/amlogic/meson-gxl.dtsi
index f257fe3860f7..b58a5ef1ad2c 100644
--- a/arch/arm64/boot/dts/amlogic/meson-gxl.dtsi
+++ b/arch/arm64/boot/dts/amlogic/meson-gxl.dtsi
@@ -13,6 +13,15 @@
 / {
 	compatible = "amlogic,meson-gxl";
 
+	/*
+	 * The overflow interrupts of all four CPUs are combined into one SPI,
+	 * which the PMU driver does not support.
+	 */
+	arm-pmu {
+		interrupts = <GIC_SPI 137 IRQ_TYPE_LEVEL_HIGH>;
+		status = "disabled";
+	};
+
 	soc {
 		usb: usb@d0078080 {
 			compatible = "amlogic,meson-gxl-usb-ctrl";

---
base-commit: 87b69755cfd30f028f8f8822a7f1ea88036f7d88
base-tree: git://git.kernel.org/pub/scm/linux/kernel/git/torvalds/linux.git master
change-id: 20261230-arm64-amlogic-pmu-a91441852085

Best regards,
--  
Mark Brown <broonie@kernel.org>


