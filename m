Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9D24760A2605
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 10 Dec 2026 11:57:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=AXYippsH;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=S/EW1AZF
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Content-Transfer-Encoding:Cc:To:In-Reply-To:References:Message-Id:
	Content-Type:MIME-Version:Subject:Date:From:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=yZme0HCxXoorZL8r0UX7xqkXtC9CtOopmzvValuYNvQ=; b=AXYippsHRURR1aCzRInHB7Fd9w
	ywuFt57QvvvFEOr9hOz6pnWfQHCQc4SZ9t8dEc9I9ArPzxLgEhRu8Mq8fknCX56PSgGXLNvwZUce2
	mIygN5b/LezTItgmfaPLiTmPTMnyK5LRps0G4PP6zQadgjkPvckycDxsoKhkqRdeRhSxkuDORJZ70
	IK7DpnpqkpaIXbkIIjDoEDqJ1wMMEFp4+nzB1VcMgN9VK4ebSqG3c0R81VeKKwoy8vKD8BqRugk4D
	icfFfmmrdioA/EvV2Tyg66vsgVZwM552erEWZL+12EdEWsPxTTZZYHIxJup4dvQ6vd6E6dDQiZVB1
	Z9Eust7g==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbclp-0000000EsO0-3hsi;
	Thu, 10 Dec 2026 11:57:09 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbcll-0000000EsKz-2oyp
	for linux-arm-kernel@lists.infradead.org;
	Thu, 10 Dec 2026 11:57:06 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id EFF2E627CF;
	Thu, 10 Dec 2026 11:57:04 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796903824;
	b=LbFzlAahoGu1Lk0QwMXlwrlm5k7jZhnOeKv4UhZtrkALF9D9uZTa2Ozwn3S3By7aIOdd
	 /E3Upwz2Y6bpHGMntGsGvegSFMZG7CPRjAaM5qNtCjPnCnu6iccreQmw6lBUyfAWz9dqi
	 QT0KYA1XCZVGFX6s8gxQbClk1hRQ/+B7okpugne4SBpwcKh/jWwG7+iE8MHdkev0gpXSu
	 3nj+dzujHtG/mVuiqfBucNBmtHTDxlzBIbJk6jKZOBz5i9ZyK2XGbpQk6DDRV+0PDh4KO
	 01WURh/fUtVXrGtbFepZzpzL7W06HQAX3Veum92r/6ZrLu9CN9hiDSvoSrmefNJV6uw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796903824;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=yZme0HCxXoorZL8r0UX7xqkXtC9CtOopmzvValuYNvQ=;
	b=Qu+fg94NecjX2jpIOw3ApAs5mlBevDL5Yt7WpEiSeop+GL4phxoFIQBbE+4YORijLLY8
	 aqcRdN+T4mqb1F7DFU4SbFbDxlaGIhaM08o1ufiqISkSXdVCV9CWwoTuqKtlgd8Bl7I3o
	 6aR/wk9cv/22tz2RrsgjUHf+gkENjxMMIWCnBItceoGSpP19yN0Em0kexpreraSlwe0VP
	 EIrClCNkfIWoCFzqpguTj/jwo4pOHdRuRHWoPPLH51I8B/QI20MNsBdh3m7FaWd45uEHe
	 ox9y9ec1ZvTiU80+jyPrACxxgcqUjc+AxQAADVYn9SSQ5Q3GCR9Y+61Dg/23FQYQx3Q==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id D8A911F00A3F;
	Thu, 10 Dec 2026 11:57:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796903824;
	bh=yZme0HCxXoorZL8r0UX7xqkXtC9CtOopmzvValuYNvQ=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=S/EW1AZFGkHXMEaLFHpgUSTAmhiUhyHGJ+MS1hi1D+zSoixGrLaWhviK9Pl3hdhGX
	 RBiBalxyoRXqY2r2VtGj4duw2lVYD7xMu6F8uv748Y0gmf+KwYQAxacqEg4Jjgqydi
	 V46B5Duc5bLw/EBj1wcBdRM6V/E7C0ROC7/t3a4jN3BIVukfqvLDLR7vyEhNyclzl1
	 LBmSxeVApF6lgobCLrmYHkSr/u/DRB527gALV071P+rfxanwyQBcU7JmoNnhVZ3kyh
	 ZkV8JUPaMfZnpDUDxglQhn1RtTiX0i5pUMbbScPLIii+cD3xqAAVJHwkknqXlwk0ty
	 9UUhRsRCnAc5A==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 415DD51FE1;
	Thu, 10 Dec 2026 11:57:00 +0000 (UTC)
From: Ghennadi Procopciuc via B4 Relay <devnull+ghennadi.procopciuc.oss.nxp.com@kernel.org>
Date: Thu, 10 Dec 2026 13:56:49 +0200
Subject: [PATCH v2 5/7] arm64: dts: s32n79: add the MRU MSI controller
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261210-b4-s32n79-mru-msi-v2-5-1a6a67d990c8@oss.nxp.com>
References: <20261210-b4-s32n79-mru-msi-v2-0-1a6a67d990c8@oss.nxp.com>
In-Reply-To: <20261210-b4-s32n79-mru-msi-v2-0-1a6a67d990c8@oss.nxp.com>
To: Conor Dooley <conor+dt@kernel.org>, Thomas Gleixner <tglx@kernel.org>, 
 Jassi Brar <jassisinghbrar@gmail.com>, Frank Li <Frank.Li@nxp.com>, 
 Rob Herring <robh@kernel.org>, Sascha Hauer <s.hauer@pengutronix.de>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>
Cc: echanude@redhat.com, aruizrui@redhat.com, Radu Rendec <radu@rendec.net>, 
 ghennadi.procopciuc@oss.nxp.com, clizzi@redhat.com, 
 NXP S32 Linux Team <s32@nxp.com>, linux-kernel@vger.kernel.org, 
 Pengutronix Kernel Team <kernel@pengutronix.de>, 
 Fabio Estevam <festevam@gmail.com>, linux-arm-kernel@lists.infradead.org, 
 eballetb@redhat.com, devicetree@vger.kernel.org, imx@lists.linux.dev
X-Mailer: b4 0.15.1
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796903817; l=3478;
 i=ghennadi.procopciuc@oss.nxp.com; s=20261113; h=from:subject:message-id;
 bh=jq7W5tQes0uHBGQrJXs5JOw0Ie495AL3KUeWGBaAO0A=;
 b=YwYXmq0TOKVrx+4r+LoJMFukRlDKEroHFSjbDbgjiCDrZzCOxk2UlvypCqFhYv/D00cD5i5kQ
 2DikVEibjyvCswbr40WmkIGUqDMuyosz/jEkmAbWg9I+MDiYIx7lcIi
X-Developer-Key: i=ghennadi.procopciuc@oss.nxp.com; a=ed25519;
 pk=hNLk4ZpONFOVJg3NdDWRU2LtaL+HBg4W2I1KU0+XBmo=
X-Endpoint-Received: by B4 Relay for
 ghennadi.procopciuc@oss.nxp.com/20261113 with auth_id=1509
X-Original-From: Ghennadi Procopciuc <ghennadi.procopciuc@oss.nxp.com>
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
Reply-To: ghennadi.procopciuc@oss.nxp.com
Sender: "linux-arm-kernel" <linux-arm-kernel-bounces@lists.infradead.org>
X-Spam-Status: No, score=-19.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Ghennadi Procopciuc <ghennadi.procopciuc@oss.nxp.com>

Add the MRU MSI controller node with eight MRU instances as its children,
four from APS0 and four from APS2, each with its register space, SPI and
register interface clock. The other MRU instances are not part of the
node.

The node sits in a new bus@40a00000 that covers the APS MRU address
range. The controller node and its children are disabled by default.

Signed-off-by: Ghennadi Procopciuc <ghennadi.procopciuc@oss.nxp.com>
---
 arch/arm64/boot/dts/freescale/s32n79.dtsi | 97 +++++++++++++++++++++++++++++++
 1 file changed, 97 insertions(+)

diff --git a/arch/arm64/boot/dts/freescale/s32n79.dtsi b/arch/arm64/boot/dts/freescale/s32n79.dtsi
index 65cf65e82832..7d36c19d1f0e 100644
--- a/arch/arm64/boot/dts/freescale/s32n79.dtsi
+++ b/arch/arm64/boot/dts/freescale/s32n79.dtsi
@@ -12,6 +12,103 @@ / {
 	#address-cells = <2>;
 	#size-cells = <2>;
 
+	bus@40a00000 {
+		compatible = "simple-bus";
+		ranges = <0x40a00000 0x0 0x40a00000 0x2000000>;
+		#address-cells = <1>;
+		#size-cells = <1>;
+
+		mru_msi: msi-controller@40a40000 {
+			compatible = "nxp,s32n79-mru-msi";
+			ranges = <0x0 0x40a40000 0x1100000>;
+			#address-cells = <1>;
+			#size-cells = <1>;
+			msi-controller;
+			#msi-cells = <0>;
+			status = "disabled";
+
+			/* APS0 mru1 */
+			mailbox@0 {
+				compatible = "nxp,s32n79-mru";
+				reg = <0x0 0x40000>;
+				interrupts = <GIC_SPI 705 IRQ_TYPE_LEVEL_HIGH>;
+				clocks = <&clks 0x10a>;
+				clock-names = "ipg";
+				status = "disabled";
+			};
+
+			/* APS0 mru2 */
+			mailbox@40000 {
+				compatible = "nxp,s32n79-mru";
+				reg = <0x40000 0x40000>;
+				interrupts = <GIC_SPI 706 IRQ_TYPE_LEVEL_HIGH>;
+				clocks = <&clks 0x10a>;
+				clock-names = "ipg";
+				status = "disabled";
+			};
+
+			/* APS0 mru3 */
+			mailbox@80000 {
+				compatible = "nxp,s32n79-mru";
+				reg = <0x80000 0x40000>;
+				interrupts = <GIC_SPI 707 IRQ_TYPE_LEVEL_HIGH>;
+				clocks = <&clks 0x10a>;
+				clock-names = "ipg";
+				status = "disabled";
+			};
+
+			/* APS0 mru4 */
+			mailbox@c0000 {
+				compatible = "nxp,s32n79-mru";
+				reg = <0xc0000 0x40000>;
+				interrupts = <GIC_SPI 708 IRQ_TYPE_LEVEL_HIGH>;
+				clocks = <&clks 0x10a>;
+				clock-names = "ipg";
+				status = "disabled";
+			};
+
+			/* APS2 mru1 */
+			mailbox@1000000 {
+				compatible = "nxp,s32n79-mru";
+				reg = <0x1000000 0x40000>;
+				interrupts = <GIC_SPI 735 IRQ_TYPE_LEVEL_HIGH>;
+				clocks = <&clks 0x12e>;
+				clock-names = "ipg";
+				status = "disabled";
+			};
+
+			/* APS2 mru2 */
+			mailbox@1040000 {
+				compatible = "nxp,s32n79-mru";
+				reg = <0x1040000 0x40000>;
+				interrupts = <GIC_SPI 736 IRQ_TYPE_LEVEL_HIGH>;
+				clocks = <&clks 0x12e>;
+				clock-names = "ipg";
+				status = "disabled";
+			};
+
+			/* APS2 mru3 */
+			mailbox@1080000 {
+				compatible = "nxp,s32n79-mru";
+				reg = <0x1080000 0x40000>;
+				interrupts = <GIC_SPI 737 IRQ_TYPE_LEVEL_HIGH>;
+				clocks = <&clks 0x12e>;
+				clock-names = "ipg";
+				status = "disabled";
+			};
+
+			/* APS2 mru4 */
+			mailbox@10c0000 {
+				compatible = "nxp,s32n79-mru";
+				reg = <0x10c0000 0x40000>;
+				interrupts = <GIC_SPI 738 IRQ_TYPE_LEVEL_HIGH>;
+				clocks = <&clks 0x12e>;
+				clock-names = "ipg";
+				status = "disabled";
+			};
+		};
+	};
+
 	cis-bus {
 		compatible = "simple-bus";
 		ranges = <0x4f200000 0x0 0x4f200000 0xc00000>;

-- 
2.43.0



