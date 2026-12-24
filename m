Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 29FAE606A334
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 24 Dec 2026 11:35:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=R1OPSSJa;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=d7AcWCL+
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:
	Content-Transfer-Encoding:Content-Type:MIME-Version:Message-Id:Date:Subject:
	From:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=cdHqNPqavAWb2pnBoQjoSGaf+Qx9H8+TVnZ7fg14mok=; b=R1OPSSJaJ6mdGfKGHERTCmuGoC
	299VjUwzSwtnyjnr3B3D4MTPZoIj5IV8Qn10Nmqs7oVCIsYoikx1FYy1KxD4Dz231TUvjSInOd0R+
	ZirmrtbzcqgDObMZMEF5bcEXeb/P4VCHWMtQId48NfM5hoD1w20AX2PgL51KRi4CdpoHYhiBhmPYk
	56XZRtau78KkAREA2OMK5wQwlimRF98D6fGrCImQvukcTHui+SBrXQEsco8F/bzr+lvJr5bDjlz7a
	EqXWQ3QiSj3qbgFigYUFoSReNtRrCJ9oi3QmhypPdCIz+7ge9HmDvZebcwjiehKpQE1pxQ9pUiYju
	KKnZGAFg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgh6U-0000000EzNL-2IVx;
	Thu, 24 Dec 2026 11:35:26 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgh6T-0000000EzMu-2BuA;
	Thu, 24 Dec 2026 11:35:25 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id AD026605DC;
	Thu, 24 Dec 2026 11:35:24 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798112124;
	b=CHPe+3IRKvq3UzevPQtcetVAEwOSRDqhdAJdLAlIHPBt/kDjtGEkIJlkhSYcI8a3yEVW
	 DZRIFTlPYw44Ow90Jcdb6WtE9E6gKE3UhfwXujEi1plsZD4fB1ySaE4xS1fJ/NCE2rhIU
	 lAKIWP+/NB6eonIV3u8Agv6y4uUcoKOMpHyAeUAsL9IPADHR2n+/6+hEjVd/u+oAU1tf1
	 d7MvBpAkITfsA+NEYDlZdCVBZo7UyC3p5kHLm4cLInlXgbQRAyGRWmT/QFU/Pv6quggSa
	 tohEQwFSM6iscLUKFwikEynYkPf/fGO7JuarmtI3mQm5yjbqidGdsoKvgkTBJ6PQlcA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798112124;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=cdHqNPqavAWb2pnBoQjoSGaf+Qx9H8+TVnZ7fg14mok=;
	b=LF8vWgbRkOKH7XLsA3AbyCUWj8tv0s2sra2PCmCmeeM8B4QkWlNuLVUMLT3CFTL4+Ih/
	 fFUGK8Stb5dOHDNZYCPPPBgUFvAg+b0XbdY2/Vu0CfasA7yW23WcTjTjbws5Is/g8to7j
	 QTsC7CALYgWunnc8fzHtv0a+Ig452CqZhPNvvqta6cLu+BfUudhU6Yj3df5RXiQX9XFjE
	 Tbkr34cieaQ/t1cFUbUN1Xl7BbeMRm54upqyQSqz4i5/W+B7Ll+fDFE5WxeQffVj7y+et
	 3UXOj7AaO+Ey7H6J0Vbjo1KRCRafYP7w+lCxgoU4mzJw6Jty4VfFPj5H3MSIVhi4OHQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id C18771F000D9;
	Thu, 24 Dec 2026 11:35:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798112124;
	bh=cdHqNPqavAWb2pnBoQjoSGaf+Qx9H8+TVnZ7fg14mok=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=d7AcWCL+/fNq7+q0ZeycwG1MD/qFDZjP5PFasDB4x6rUAUmNHLLB8cdUbZcX9AGaO
	 4tKteNswqwbsXCSMvdOx14Ia0FsYON9juNeo0gxkM1FsjyyR0kSYW/NYbDRePKQDGx
	 2sCZ26RMmdSpcBu+j4VjBU02Y6KWI+25i5lPGTx4Fiw3RWJBCrAelhmhGnH6ebHENa
	 UnoMixwz51xL6WNCA5y3VilkWGzBA55mg331w2COmL61SGXlAwEGv204HnoBXjtebF
	 rEYaTQhmjv5ASQ99oUruX1OAc3ayTo99x6eG1WmT54Gri7t6lZ6pfxKBLMjAJMWEvv
	 LIm+kg4xZIWUQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 4DDFB574FD;
	Thu, 24 Dec 2026 11:35:23 +0000 (UTC)
From: Bobek Brzeczyszczykiewicz via B4 Relay <devnull+admin.roadbobek.com@kernel.org>
Subject: [PATCH v4 0/3] usb/phy: sunxi: Assert reset before deasserting on
 init
Date: Thu, 24 Dec 2026 22:36:31 +1100
Message-Id: <20261224-usb-sunxi-reset-fix-v4-0-efb9ae349374@roadbobek.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/33NQQ7CIBAF0KsY1mIYmNLWlfcwLoCOisZioG1qT
 O8u1Y0xjcs/+fP+kyWKnhLbrp4s0uCTD20OuF4xdzbtibhvcmZSSA0AJe+T5alvR88jJer40Y+
 8ASOEAERhapY/75Hy+a3uD5+censh183U3Dj71IX4eM8OMPf+LwzABXfSlpoEVUiwi8E0Nli6b
 ly4sXllkF+OVMuOzA5SAY0yGmuNS476doplR2WnKgqHStd4LKtfZ5qmF7IhSnRcAQAA
X-Change-ID: 20261117-usb-sunxi-reset-fix-d1a0001440a9
To: Bin Liu <b-liu@ti.com>, Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
 Chen-Yu Tsai <wens@kernel.org>, Jernej Skrabec <jernej.skrabec@gmail.com>, 
 Samuel Holland <samuel@sholland.org>, 
 Philipp Zabel <p.zabel@pengutronix.de>, Felipe Balbi <balbi@ti.com>, 
 Hans de Goede <hansg@kernel.org>, Vinod Koul <vkoul@kernel.org>, 
 Neil Armstrong <neil.armstrong@linaro.org>, 
 Manivannan Sadhasivam <mani@kernel.org>, Maxime Ripard <mripard@kernel.org>, 
 Kishon Vijay Abraham I <kishon@kernel.org>, 
 Andre Przywara <andre.przywara@arm.com>
Cc: linux-usb@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-sunxi@lists.linux.dev, linux-kernel@vger.kernel.org, 
 linux-phy@lists.infradead.org, 
 Bobek Brzeczyszczykiewicz <admin@roadbobek.com>, 
 Manivannan Sadhasivam <manivannan.sadhasivam@oss.qualcomm.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798112191; l=3927;
 i=admin@roadbobek.com; s=20261117; h=from:subject:message-id;
 bh=DEaXNBHYv58igBq4PaxIFszGz2SqrWYcBto57CKSJbE=;
 b=jiUOQ0qERqtvgO9df4GsSCIqOC9cabpDoWtQ+vLwqQu+OdLnpneVBbVOFggwzC1roWK2KXLdg
 icZa6R7Owf+CjOkKOFbLwgOnnrrk57kyCtrvs3Ul/fm2uUPxEiKz9ZG
X-Developer-Key: i=admin@roadbobek.com; a=ed25519;
 pk=TcWSTwITMylwCZLYbw80sv2LQx1zButqiT90TFVvhas=
X-Endpoint-Received: by B4 Relay for admin@roadbobek.com/20261117 with
 auth_id=1548
X-Original-From: Bobek Brzeczyszczykiewicz <admin@roadbobek.com>
X-BeenThere: linux-arm-kernel@lists.infradead.org
X-Mailman-Version: 2.1.34
Precedence: list
List-Id: <linux-arm-kernel.lists.infradead.org>
List-Archive: <http://lists.infradead.org/pipermail/linux-arm-kernel/>
List-Post: <mailto:linux-arm-kernel@lists.infradead.org>
List-Help: <mailto:linux-arm-kernel-request@lists.infradead.org?subject=help>
List-Subscribe: <http://lists.infradead.org/mailman/listinfo/linux-arm-kernel>,
 <mailto:linux-arm-kernel-request@lists.infradead.org?subject=subscribe>
Reply-To: admin@roadbobek.com
Sender: "linux-arm-kernel" <linux-arm-kernel-bounces@lists.infradead.org>
X-Spam-Status: No, score=-20.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

When a bootloader such as U-Boot (for example with
CONFIG_USB_MUSB_HOST=y) initializes USB host mode and boots Linux
without stopping USB first, both the MUSB controller and USB PHY
reset lines are already deasserted when Linux probes them.

Because reset_control_deassert() alone is a no-op on an already
deasserted reset line, stale hardware register state persists across
boot. On Allwinner A33, MUSB stays wedged in a_wait_bcon with
DevCtl=0x99, Power=0xf0, and a frozen Frame counter even across
hot-unplug and replug.

This series ensures both the MUSB controller and USB PHYs are reset
cleanly regardless of prior bootloader state, and fixes a related
PHY2 clock reference imbalance spotted during review:

- Patch 1 briefly asserts glue->rst before deasserting it in
  sunxi_musb_init().
- Patch 2 asserts all PHY resets in sun4i_usb_phy_probe() before
  registering the PHY provider, avoiding disrupting shared PHY2 on SoCs
  with needs_phy2_siddq.
- Patch 3 fixes a pre-existing phy2->clk2 reference imbalance in
  sun4i_usb_phy_init() on SoCs with needs_phy2_siddq.

Tested on an Allwinner A33 Q8 tablet (Laser MID-786).

Signed-off-by: Bobek Brzeczyszczykiewicz <admin@roadbobek.com>
---
Changes in v4:
- Drop the unrelated devm_reset_control_get_exclusive() renames from
  Patches 1 and 2 to keep the Fixes commits minimal (Manivannan
  Sadhasivam).
- Drop the unnecessary usleep_range(10, 20) from sun4i_usb_phy_probe()
  and update the error log string to "Error asserting PHY reset"
  (Manivannan Sadhasivam).
- Collect Reviewed-by tag from Manivannan Sadhasivam on Patch 3.
- Link to v3: https://patch.msgid.link/20261125-usb-sunxi-reset-fix-v3-0-855c43694f78@roadbobek.com

Changes in v3:
- Check the return value of reset_control_assert(glue->rst) in
  sunxi_musb_init() and jump to error_clk_disable on failure
  (Philipp Zabel).
- Link to v2: https://patch.msgid.link/20261123-usb-sunxi-reset-fix-v2-0-4e51d3a64964@roadbobek.com

Changes in v2:
- Use devm_reset_control_get_exclusive() in both sunxi_musb_probe() and
  sun4i_usb_phy_probe() (Philipp Zabel).
- Move the USB PHY reset assertion from sun4i_usb_phy_init() to
  sun4i_usb_phy_probe() so initializing PHY2 on SoCs with
  needs_phy2_siddq does not reset an already active shared PHY2.
- Add Fixes tags to both reset patches.
- Add Patch 3 fixing the pre-existing phy2->clk2 clock reference
  imbalance in sun4i_usb_phy_init().
- Link to v1: https://patch.msgid.link/20261117-usb-sunxi-reset-fix-v1-0-c2b76e0e84e1@roadbobek.com

To: Bin Liu <b-liu@ti.com>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: Chen-Yu Tsai <wens@kernel.org>
To: Jernej Skrabec <jernej.skrabec@gmail.com>
To: Samuel Holland <samuel@sholland.org>
To: Philipp Zabel <p.zabel@pengutronix.de>
To: Felipe Balbi <balbi@ti.com>
To: Hans de Goede <hansg@kernel.org>
To: Vinod Koul <vkoul@kernel.org>
To: Neil Armstrong <neil.armstrong@linaro.org>
To: Manivannan Sadhasivam <mani@kernel.org>
To: Maxime Ripard <mripard@kernel.org>
To: Kishon Vijay Abraham I <kishon@kernel.org>
To: Andre Przywara <andre.przywara@arm.com>
Cc: linux-usb@vger.kernel.org
Cc: linux-arm-kernel@lists.infradead.org
Cc: linux-sunxi@lists.linux.dev
Cc: linux-kernel@vger.kernel.org
Cc: linux-phy@lists.infradead.org

---
Bobek Brzeczyszczykiewicz (3):
      usb: musb: sunxi: Assert reset before deasserting on init
      phy: sun4i-usb: Assert PHY resets in sun4i_usb_phy_probe()
      phy: sun4i-usb: Fix phy2->clk2 reference imbalance in sun4i_usb_phy_init()

 drivers/phy/allwinner/phy-sun4i-usb.c | 19 ++++++++++++++++++-
 drivers/usb/musb/sunxi.c              |  5 +++++
 2 files changed, 23 insertions(+), 1 deletion(-)
---
base-commit: 666539eecdf4db623f5e3c3e55cf9f2dfad24aa4
change-id: 20261117-usb-sunxi-reset-fix-d1a0001440a9

Best regards,
--  
Bobek Brzeczyszczykiewicz <admin@roadbobek.com>



