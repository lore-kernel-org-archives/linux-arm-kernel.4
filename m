Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 17590606A32D
	for <linux-arm-kernel@archiver.kernel.org>; Tue,  8 Dec 2026 13:35:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=mOz2O5Vx;
	dkim=pass (2048-bit key) header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=MxnubO3n
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=Qn7ce+fCHPbIUzZVse+8UfgO83t1sQsKALCn60NxK2w=; b=mOz2O5VxKUYQCS
	u0TJbWLtFTtrYeJIf61tEwHtdzNSqEqCT8+JsXpUHGi/SdrpEnSvWzYrTC1UVZGTpqdEAv3ui4SKc
	iStquQhSjDlmnqFhTpn8QNMx4xyZicKUKQIwj0NdomJ7ulsqdtNlUY0DGKFqE4vMp7gp2GFatkTY3
	o9ZSPQnweZYYMa+010ZZQlvO/V48G+YofRvcS/qgdv1urHzmLTRbFW0n9hPR9HgMDVAZYikvB/cez
	nPnjXK3hAsPQMXSgG2Bbu4MwhwhoaJ42xkAbYcdQAxXHybpSeE6SC8sp7zCzkHeaXYH/pbFYVy0A+
	M00Y99MdsmTL0TzyXP4w==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xavLc-000000095ha-0fRl;
	Tue, 08 Dec 2026 13:35:12 +0000
Received: from mx1.white.stw.pengutronix.de ([185.203.200.13])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xavLP-000000095bf-1PiY
	for linux-arm-kernel@lists.infradead.org;
	Tue, 08 Dec 2026 13:35:01 +0000
Received: from drehscheibe.grey.stw.pengutronix.de (drehscheibe.grey.stw.pengutronix.de [IPv6:2a0a:edc0:0:c01:1d::a2])
	(Authenticated sender: relay-from-drehscheibe.grey.stw.pengutronix.de)
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPSA id 56A41205C6E;
	Tue, 08 Dec 2026 14:34:56 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796736896;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=Qn7ce+fCHPbIUzZVse+8UfgO83t1sQsKALCn60NxK2w=;
	b=MxnubO3n/6H+f6vMSofGxywH7Dej7vJMrDIME/DoJvwIfl42CPp4Lbj2bu80uZMp1mH1XD
	PB9dwj2pfUaxZqAhQb8f7TDgfXgp2WbvNckxwHZasYp6nOYfplQLQFBFVvID76CaSAm5D2
	pazukfvfsF/JFOeGq+vQqyk56ftgH5Trme6vQEIgltrEY9fHGrI/aVH0YG8EtBRRs9HRJz
	jpOBGVZnrneJ7++kITEcfWl71rLU7kxv83dJdlJFFTpV2SHNazG/VCGd1PeD/7fr/Jk0h2
	YkqZZD64bK0ZqA8dbIDsETrch+yD71BHxwBiLCkN/mtgx+YdnI6jvuUkv1qpNQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796736896;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=Qn7ce+fCHPbIUzZVse+8UfgO83t1sQsKALCn60NxK2w=;
	b=CrmCs1WqkTniVbrYas1hBxyEt/oD/QqKZF+zLKUjG7IteeQbRHjBxnhU6oVpY2nz0hSnFr
	JwcGIe6F0cjW5Dcvl0jEsfoxdag67LRFEOJxgWHN1jQ/5lT46zMh7O61WqYVp6rSqsb7n6
	XmoOIu3nuDftyd3lYMBL45muu5P6+UgrnVP4203nnW+nV15TRMQtRvSJ0Y2Xe1TVTdOGHi
	ji/M1HOfwamVqxaGLetkPEy1NwnKJBBj1mDH7wmP/YlSIVlSbEbsyJhlPODKMN1V88e+QH
	v3NFRMp+XHiPuKNKC49l+Tasd3Jv9+QhWM5kMfEJq38yaJVEuSjI1Np+Whtyfw==
ARC-Authentication-Results: i=1;
	ORIGINATING;
	auth=pass smtp.auth=relay-from-drehscheibe.grey.stw.pengutronix.de smtp.mailfrom=f.diener@pengutronix.de
ARC-Seal: i=1; s=20260414; d=pengutronix.de; t=1796736896; a=rsa-sha256;
	cv=none;
	b=Qpg+wa3OvCTqUtUtNwJnDj9Vu8AfAoC57TPeEKVkPOM3+HodUGUdEZ10HnpzMcWi+N6kbW
	LrG+Myw/SZW50RTCY67bgg7Z5qMF730zEya34QZ+rQ/ZE0sftzZyNvbKCaf8kspjDK93rn
	3QklLqr7s81IKHPCNBRR1HcQJwYIiyUFeaCIZOeMSRAk13Gmcn3AQiKTbgQl7aKYq5SW5R
	PqV4D50Ahrs3xdQjD88Umz2zQV1X4a1bNQgiXYdDbqCuJkHFGQXPFW2J9Tkg70modiSb/N
	RAhkC1x44mJ/ns8qYieAMaFPyVHkqVtHTP1pCmH/kBPpBUzIhW+fTF1lLTN8iA==
Received: from ptz.office.stw.pengutronix.de ([2a0a:edc0:0:900:1d::77] helo=[127.0.0.2])
	by drehscheibe.grey.stw.pengutronix.de with esmtp (Exim 4.96)
	(envelope-from <f.diener@pengutronix.de>)
	id 1xavLM-003QPd-0r;
	Tue, 08 Dec 2026 14:34:56 +0100
From: Freimut Diener <f.diener@pengutronix.de>
Date: Tue, 08 Dec 2026 14:34:40 +0100
Subject: [PATCH v3 3/3] arm64: dts: freescale: imx93-11x11-frdm-common:
 Describe USB2 VBUS supply
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261208-imx93-frdm-fixes-v3-3-5e42fe477166@pengutronix.de>
References: <20261208-imx93-frdm-fixes-v3-0-5e42fe477166@pengutronix.de>
In-Reply-To: <20261208-imx93-frdm-fixes-v3-0-5e42fe477166@pengutronix.de>
To: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Frank Li <Frank.Li@nxp.com>, 
 Sascha Hauer <s.hauer@pengutronix.de>, 
 Pengutronix Kernel Team <kernel@pengutronix.de>, 
 Fabio Estevam <festevam@gmail.com>, Shawn Guo <shawnguo@kernel.org>, 
 Francesco Valla <francesco@valla.it>
Cc: devicetree@vger.kernel.org, imx@lists.linux.dev, 
 linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org, 
 kernel@pengutronix.de, Freimut Diener <f.diener@pengutronix.de>
X-Mailer: b4 0.15.2
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261208_053459_532587_E40861A9 
X-CRM114-Status: UNSURE (   9.21  )
X-CRM114-Notice: Please train this message.
X-Spam-Score: -2.8 (--)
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
X-Spam-Status: No, score=-19.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The FRDM-i.MX93 USB2 Type-A host port receives its 5 V VBUS supply
through an SGM2526 load switch. The switch's enable input is tied to
the always-on VDD_3V3 rail, keeping VBUS enabled whenever the board
is powered.

Describe the switch output as an always-on fixed regulator and
reference it from the USB2 PHY's vbus-supply property.

This provides the PHY with its actual VBUS supply instead of
falling back to a dummy regulator, which else triggers a warning:

        usb_phy_generic usbphynop2: dummy supplies not allowed for exclusive requests (id=vbus)

Signed-off-by: Freimut Diener <f.diener@pengutronix.de>
---
 arch/arm64/boot/dts/freescale/imx93-11x11-frdm-common.dtsi | 12 ++++++++++++
 1 file changed, 12 insertions(+)

diff --git a/arch/arm64/boot/dts/freescale/imx93-11x11-frdm-common.dtsi b/arch/arm64/boot/dts/freescale/imx93-11x11-frdm-common.dtsi
index b3dfe516b1d55..53bca5363f087 100644
--- a/arch/arm64/boot/dts/freescale/imx93-11x11-frdm-common.dtsi
+++ b/arch/arm64/boot/dts/freescale/imx93-11x11-frdm-common.dtsi
@@ -49,6 +49,14 @@ button-k3 {
 		};
 	};
 
+	reg_usb2_vbus: regulator-usb2-vbus {
+		compatible = "regulator-fixed";
+		regulator-name = "usb2-vbus";
+		regulator-min-microvolt = <5000000>;
+		regulator-max-microvolt = <5000000>;
+		regulator-always-on;
+	};
+
 	reg_usdhc2_vmmc: regulator-usdhc2 {
 		compatible = "regulator-fixed";
 		off-on-delay-us = <12000>;
@@ -387,6 +395,10 @@ &usbotg2 {
 	status = "okay";
 };
 
+&usbphynop2 {
+	vbus-supply = <&reg_usb2_vbus>;
+};
+
 &usdhc1 {
 	bus-width = <8>;
 	non-removable;

-- 
2.56.1


