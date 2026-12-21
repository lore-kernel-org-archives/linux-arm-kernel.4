Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 284D7606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 21 Dec 2026 21:53:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=isOxYN+g;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=retroduction.org header.i=alex@retroduction.org header.a=rsa-sha256 header.s=mailjet header.b=VTC4YdFu
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:Cc
	:List-Unsubscribe-Post:Date:Subject:To:From:MIME-Version:Message-Id:Reply-To:
	Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Owner; bh=FSmWKibLZGlmccokR+vF58mI1KxbN4IhkH9jrtTO+fQ=; b=isOxYN+g5tUdK7
	9ksiM1/w0b6oBmmUvhmeiIha61jshfkZi/SpmcxwrFd1kDcUT+qtyTbckaSzxcAI6yrTy1GHAE9GO
	LEILAhKP1Eb5dB7bzcCdjJQ7YGbjgmz7Wqw+g11fmpMUC7SEABDMq40eFgG4tPEJO6p3A6zlDY0fL
	aghhu/n5q+/WPQq4faw8x1mbttWhgHQM1ywdmDju9l1MkLhY+b4ZPcmU8Lj4a005VrUhnUiHKCwZi
	uVNh1jKpJ8e+cbEXWp7hLqSJtuxk5yLGn/gC27Zo8G37rbK607TEWPRadbZBOvn6QxySGMXzbHY2l
	h91To4ET7uqXsUhNEMSQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xflK9-00000009Gsv-0K3j;
	Mon, 21 Dec 2026 21:53:41 +0000
Received: from o59.p38.mailjet.com ([185.250.237.59])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xflK6-00000009Gqp-0vDb
	for linux-arm-kernel@lists.infradead.org;
	Mon, 21 Dec 2026 21:53:39 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; q=dns/txt;
  d=retroduction.org; i=alex@retroduction.org; s=mailjet; t=1797890012; x=1797897212;
  h=Message-Id: MIME-Version: From: To: Subject: Date:
   List-Unsubscribe-Post: List-Unsubscribe: Cc: Feedback-Id:
   X-CSA-Complaints: X-MJ-Mid: X-MJ-SMTPGUID:
   X-REPORT-ABUSE-TO: Content-Transfer-Encoding: To: From:
   Sender: Subject: Date;
  bh=FSmWKibLZGlmccokR+vF58mI1KxbN4IhkH9jrtTO+fQ=;
  b=VTC4YdFuuXbfXZSYwFDtBWpQ3V2nMS77Rbthgtm5mn7C8+k7MtprnUrkd
 KjL85LTg2Or9xCEBt92bTRvNCW3biRPknkGF6ipznqeuJy+cWOiDri+SzCMG
 Sev6JPVw1YoEsvjAdiw6PeFRnzkqu+aVmfCD6w6jl06cKDAA87XRf+na5/s7
 yiegaeyk0pv/VwNJkHPBftSdJAGcg3IrAROBs0pg/6+RDzc2cDS/mOK/Pjll
 3Ry0Fz7tuhToMI8tEZkHcoVJxMYlm0WjE2JZP/HNJqR3JXwm2iivtpsXL8Le
 exHlqHXyuEqA48K4l5ujQVLvZn5inUyKz2pvnQ0fi4UDQ==
Message-Id: <616c4662.AWoAAK1ObRMAAAAAAAAABIv2H98AAYKK2DYAAAAAADXZdwBrKZ_c@mailjet.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
From: Alex Rau <alex@retroduction.org>
To: andrew@lunn.ch, gregory.clement@bootlin.com,
	sebastian.hesselbarth@gmail.com
Subject: [PATCH] ARM: dts: marvell: armada-385-linksys-shelby: add wifi
 radio reset GPIOs
Date: Mon, 21 Dec 2026 22:51:54 +0100
List-Unsubscribe-Post: List-Unsubscribe=One-Click
Cc: robh@kernel.org, krzk+dt@kernel.org, conor+dt@kernel.org,
	linux-arm-kernel@lists.infradead.org, devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org, Alex Rau <alex@retroduction.org>
Feedback-Id: 42:3529079.3193463:MJ
X-CSA-Complaints: csa-complaints@eco.de
X-MJ-Mid: AWoAAK1ObRMAAAAAAAAABIv2H98AAYKK2DYAAAAAADXZdwBrKZ_c_xsUZqk4SrqOaZWruaoMdAAwunc
X-MJ-SMTPGUID: c1ea5b5c-9658-42ab-b627-22a8eee3802e
X-REPORT-ABUSE-TO: Message sent by Mailjet please report to
	abuse@mailjet.com with a copy of the message
Content-Transfer-Encoding: quoted-printable
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261221_135338_533656_82B9CBB6 
X-CRM114-Status: GOOD (  11.38  )
X-Spam-Score: -2.0 (--)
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
X-Spam-Status: No, score=-15.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On the WRT1900ACS, mpp45 (gpio1 13) and mpp46 (gpio1 14) are the PERST#
lines of the 2.4GHz and 5GHz 88W8864 radios, but the device tree does not
describe them. The kernel cannot reset the radios, so reloading their
firmware or recovering a hung radio takes a reboot of the whole board.

Describe the lines as the reset GPIOs of the PCIe ports they belong to
(pcie1: 5GHz radio, pcie2: 2.4GHz radio) and mux both pins to GPIO, since
the boot loader leaves mpp46 in the PCIe reset output function. The
WRT3200ACM uses the same two pins for the same purpose.

Tested on a WRT1900ACS with OpenWrt and kernel 6.18.68: after unbinding
and binding the PCIe controller, both radios load their firmware again
and clients reconnect. Without this patch, neither radio responds until
the board is rebooted. Both radios are also found after warm reboots; a
cold boot was tested on 6.12 only.

The test used a patched build of the out-of-tree mwlwifi driver, since the
unmodified driver hangs in tasklet_kill() when the controller is unbound.

An LLM (Claude) helped find the reset lines and draft this patch.

Link: https://lore.kernel.org/r/20261023175302.2102555-1-mikysal78@gmail.co=
m
Signed-off-by: Alex Rau <alex@retroduction.org>
---
 .../dts/marvell/armada-385-linksys-shelby.dts | 23 +++++++++++++++++++
 1 file changed, 23 insertions(+)

diff --git a/arch/arm/boot/dts/marvell/armada-385-linksys-shelby.dts b/arch=
/arm/boot/dts/marvell/armada-385-linksys-shelby.dts
index f1b1f2241..f4a636df3 100644
--- a/arch/arm/boot/dts/marvell/armada-385-linksys-shelby.dts
+++ b/arch/arm/boot/dts/marvell/armada-385-linksys-shelby.dts
@@ -142,3 +142,26 @@ partition@180000 {
 		};
 	};
 };
+
+&pciec {
+	pinctrl-names =3D "default";
+	pinctrl-0 =3D <&pcie_reset_pins>;
+};
+
+&pcie1 {
+	/* 5GHz radio */
+	reset-gpios =3D <&gpio1 14 GPIO_ACTIVE_LOW>;
+};
+
+&pcie2 {
+	/* 2.4GHz radio */
+	reset-gpios =3D <&gpio1 13 GPIO_ACTIVE_LOW>;
+};
+
+&pinctrl {
+	pcie_reset_pins: pcie-reset-pins {
+		/* mpp45: 2.4GHz radio reset, mpp46: 5GHz radio reset */
+		marvell,pins =3D "mpp45", "mpp46";
+		marvell,function =3D "gpio";
+	};
+};

base-commit: d0fd217d21c00c6c6214b785a7fed441839130ce
--=20
2.47.3

=

