Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AF2FE606A32F
	for <linux-arm-kernel@archiver.kernel.org>; Tue,  8 Dec 2026 15:48:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=WYqErULS;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kzFrU0PB
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:
	Content-Transfer-Encoding:Content-Type:MIME-Version:Message-Id:Date:Subject:
	From:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=h0BxDeQCHAm5Ml8B6pOWNWdlbiZUxjJC0LTsQ4le+1A=; b=WYqErULS+hPgCUwfayg2wETDS0
	Fz681qfEqN4S+do5L4tEzJ0VqyajxaXNQ1jvq65lh8lhK41+5+OzXW6LRvwYz2w1QGaJBNQhdNJdp
	rUGSFYTtld+o4ll4sIU3laMFiUIgngoPUKyo+Wh3QlVkxkEfjWZgBJNiSJcixinH9hujRtdW57+/p
	WqOqvVkg6nvagKWCl+AOGR/NbomCBASv9OdC7MtD+HNdmJ/CoaTFtGZnjJ3WJ/Ktdn1RwYJcgnejC
	ffv1qEDdVGTWHo2TUgTgQprZcYxdzcMM1JzNkk00wM2iACAp+IkO26CR9rwO45loJlOc/CcOM4hYG
	GKOoE6dQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaxQ8-00000009UVY-0kQd;
	Tue, 08 Dec 2026 15:48:00 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaxQ4-00000009UQh-10vq;
	Tue, 08 Dec 2026 15:47:58 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 005E041985;
	Tue,  8 Dec 2026 15:47:56 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796744875;
	b=ZtGkzDN5Ls+8Or2Eo4g4c0OsYFnmquM1JpVWVO7g3EiPpc6oNpSVlRSxRs9YceFF1R2x
	 BOmvvoQrPDwpznLLKzJ/pa1nQqOnXA5kwRMzVbH/63C4jPdP6az4YIk573xHy8SsQSdLS
	 XxWrLiFR4bseIcy7r/nRT4q+vMBzYAbeHGbWzL8+fw06hwPfb7w+/3Xj+SJXgeXwBtQt1
	 dd1bxFX8X0yoBT9pP0C6Jg2XslGjGJJ9Dakl0wxprfkKVfFZIlXBa1FZyXeckuQ9bbTsJ
	 P3B289hhWNeRq+2v+75dHC6ElzRewMDvAFBeX5NvCUMGGr22emwt16UvDuXQ6Yh4qeQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796744875;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=h0BxDeQCHAm5Ml8B6pOWNWdlbiZUxjJC0LTsQ4le+1A=;
	b=XjTzQUO3+YxA2iHawWtVmMKn9luyTAzm+lkb5l/qkmz6KP3lX6pVIEyAZJdnGXY5RYrw
	 No2a7LNwJvpTeMNDJMatum2aeBbkN2GnHrUwdEJnbrjZpjfOkH4XHj5mwYyfmuXBPtvuI
	 DfLpfH/z8OrDMCmHT0ceHcR7RZMwR2LpttYhaoI4fz9bGRfKTMy7lFYAdoU+XQZgcqqfK
	 9m9Lxqifd53n9rLnFJKEg3NC4b06NZyQx5nu/USnP91AKhTlaHxdREvpQLOezhXfMhTPp
	 dtkvy8gaeyKzy8MX2N1lN+ltOBJlqdadGX1oD4EJ6KlZUp8mbQM96qwsADCjYpUWP+A==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 385F41F0092B;
	Tue,  8 Dec 2026 15:47:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796744875;
	bh=h0BxDeQCHAm5Ml8B6pOWNWdlbiZUxjJC0LTsQ4le+1A=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=kzFrU0PBAx4GqMnpY4Ip+Qh4BdMMkSP0icJI6QV6bCoUYlBG9WvPAxUgb3f90Q8F+
	 Tjusu7tT9g41UGnrmKGElyiV9WGygRcXxu0TCjThhWMeRVvkW7aq9puVUdkrpXH4Jg
	 f2Pi5mmuipS/PNgjYs5y+Q6zTbOTq0HNBMc2Of9Lo6t/GYYgsdDeZLOQdMwv5qif+p
	 qKmCA1DMpgZr+gZk9daZzQ1IFGyeqz34rawlyVZRh3X10Gx2IpanrMXZdVC7rJHL0V
	 b9g+5bIlO4IvdYbVdTpI49Mfrj9OlZ7gtOk2Utyn0zXd2p4b4E+FBIm9T6UFh8zV2a
	 xt6XITSqDRtJA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id C0871513BF;
	Tue,  8 Dec 2026 15:47:54 +0000 (UTC)
From: Ricardo Pardini via B4 Relay <devnull+ricardo.pardini.net@kernel.org>
Subject: [PATCH v2 0/4] arm64: dts: rockchip: Add Mixtile Blade 3
Date: Tue, 08 Dec 2026 16:47:49 +0100
Message-Id: <20261208-rk3588-mixtile-blade3-v2-0-be24817106e1@pardini.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAKUmGGsC/3WNyw6CMBBFf4V0bU0fgIMr/8OwoGWQUSykrQRD+
 Hd5rF2e5N5zZhbQEwZ2TWbmcaRAvVtBnRJm28o9kFO9MlNC5VIq4P6lMwD+pilSh9x0VY2aQyp
 Aa9sYMJat38FjQ9PuvZcHh495oo2bbFu0FGLvv3t4lNvuaCiR/2mMkgueFpjhRTe6yOE2VL4mR
 2eHkZXLsvwAguE1Fc4AAAA=
X-Change-ID: 20261128-rk3588-mixtile-blade3-840833cfb8bc
To: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Heiko Stuebner <heiko@sntech.de>
Cc: devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, linux-rockchip@lists.infradead.org, 
 Ricardo Pardini <ricardo@pardini.net>, 
 Kevin Zhuang <kevin.zhuang@focalcrest.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=4163;
 i=ricardo@pardini.net; h=from:subject:message-id;
 bh=YvHp3zlZs64jpADez99fPoBk9wvkBfOrPsofPXfCIak=;
 b=owEBbQGS/pANAwAKATteP+Oex+3pAcsmYgBrGCan3UzcPjytt5rBd7aWJY25PyxU/XMyYeC5+
 dY2B1er4y+JATMEAAEKAB0WIQSsGCMM9q/qytxIiJM7Xj/jnsft6QUCaxgmpwAKCRA7Xj/jnsft
 6W5DCACsfZ7s37Xr+j0EBdcJhSdgpWrIBecnezIH4C3Ey6WMKRR7QYSMqY9og4tEGBPhBWpVuPi
 piS9mEwODrBQSAjBRu+yLaXPZrf0k9E6TNt6z1Oax8I/RludPFlLTzS29E9GxBKQordcmNqcpPI
 tAKr1D7z8vfWuo9ARIHAR6ynil7Qw+B3asfaYGv4DoCBXHx+iU/mWUrGOVJv7wGXd1FEByiIA9J
 vW/RGI4kAULrVsktNTwrwyJUpdFbm2oefSdWjDrSqt4YPuZ9YH9qI8qxb76zM42qZpsZxWYrydi
 l1LgxNfLn/zbp9cFM3tPplF0V9ysqdz3mhT2lrIGhWcuRrrf
X-Developer-Key: i=ricardo@pardini.net; a=openpgp;
 fpr=AC18230CF6AFEACADC4888933B5E3FE39EC7EDE9
X-Endpoint-Received: by B4 Relay for ricardo@pardini.net/default with
 auth_id=588
X-Original-From: Ricardo Pardini <ricardo@pardini.net>
X-BeenThere: linux-arm-kernel@lists.infradead.org
X-Mailman-Version: 2.1.34
Precedence: list
List-Id: <linux-arm-kernel.lists.infradead.org>
List-Archive: <http://lists.infradead.org/pipermail/linux-arm-kernel/>
List-Post: <mailto:linux-arm-kernel@lists.infradead.org>
List-Help: <mailto:linux-arm-kernel-request@lists.infradead.org?subject=help>
List-Subscribe: <http://lists.infradead.org/mailman/listinfo/linux-arm-kernel>,
 <mailto:linux-arm-kernel-request@lists.infradead.org?subject=subscribe>
Reply-To: ricardo@pardini.net
Sender: "linux-arm-kernel" <linux-arm-kernel-bounces@lists.infradead.org>
X-Spam-Status: No, score=-14.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

This series adds support for the Mixtile Blade 3, a single board
computer based on the Rockchip RK3588. It's notable as it has
two FUSB302, and a U.2 edge connector that, with a breakout board,
allows for PCIe endpoint mode.

The DT was Co-developed-by Kevin Zhuang (Focalcrest/Mixtile) and was
checked against the public schematic [1].

dt-check-style --mode=strict is clean except where the existing
rockchip DTs differ (pinctrl-names first, no blank line before status,
RK860x and RK806 regulator ordering).

The two RTL8125B NICs sit behind an ASM1182e PCIe switch on pcie2x1l0.
The switch ports and the NICs are described as done in [2].

vcc3v3_minipcie is always-on and boot-on, as a mini-PCIe Wi-Fi card
(AX200) fails to link without it; mSATA (sata2) needs it too.

The microSD slot uses broken-cd (polling) and no cd-gpios. The
socket's card detect is a separate mechanical spring contact, and it's
unreliable. The SDMMC_DET_L wiring itself is fine (GPIO0_A4, external
100K pull-up, [1] page 24).

USB-C1 is the board's power input (USB PD; 12V can also come in
through the U.2 connector), so it is sink only. USB-C0 is dual role.
Both ports have DP alt mode: dp0 goes to USB-C0 through usbdp_phy0 and
dp1 to USB-C1 through usbdp_phy1, with the same graph as in [3]. With
Sebastian Reichel's pending DWC3 glue [4], USBDP [5] and dw-dp [6]
series, an Apple USB-C to HDMI adapter on USB-C0 gives 1080p60 in both
orientations, with USB 3.0 on the adapter working too. A USB-C dock
with PD pass-through on USB-C1 powers the board and gives 1080p60 and
USB 3.0.

Tested on the board with v7.4-rc5: it boots from NVMe (on a U.2 to M.2
adapter) and eMMC, and both 2.5GbE ports, USB 3.0 and DP alt mode on
both Type-C ports, HDMI output with audio, the fan, the GPU (Panfrost)
and the NPU (Mesa Teflon) work.

Patch 4 adds an overlay for a board-to-board PCIe link through the U.2
breakout board, with one board in endpoint mode (tested Gen3 x2 with
pci-epf-test). It sets vpcie3v3-supply on pcie-ep, which the endpoint
binding accepts since Rob's [7], so the series is now based on
linux-next (next-20261207).

Cleanups, ordering and naming were done with Claude's help, based on
review feedback on recent series.

[1] https://damwold5pt25n.cloudfront.net/blade3/file/Schematic_Blade_3_v1.2.0.pdf
[2] https://lore.kernel.org/all/20261109-rk3588-dts-rtl-eth-describe-dt-alias-v6-0-91f1efefba0b@pardini.net/
[3] https://lore.kernel.org/all/20261126-rockchip-usb-c-dp-altmode-v1-0-7991eb5bb426@collabora.com/
[4] https://lore.kernel.org/all/20261114-b4-rockchip-dwc3-rockchip-glue-v19-0-b79fb5f4b42a@collabora.com/
[5] https://lore.kernel.org/all/20261119-b4-rockchip-usbdp-cleanup-part3-v18-0-fb325e336494@collabora.com/
[6] https://lore.kernel.org/all/20261114-synopsys-dw-dp-improvements-v12-0-d42d3dc5bdd4@collabora.com/
[7] https://lore.kernel.org/all/20261109184948.477095-1-robh@kernel.org/

---
Changes in v2:
- Patch 3: drop mmc-hs200-1_8v from &sdhci, it is redundant (Shawn Lin)
- Patch 3: start the pcie2x1l0 root port's bus-range at its secondary
  bus, 0x21 (Sashiko)
- Rebase onto next-20261207, which has the endpoint binding fix [7], so
  CHECK_DTBS is clean for the overlay too
- Link to v1: https://patch.msgid.link/20261206-rk3588-mixtile-blade3-v1-0-49e5e73f3968@pardini.net

---
Ricardo Pardini (4):
      dt-bindings: vendor-prefixes: Add Mixtile
      dt-bindings: arm: rockchip: Add Mixtile Blade 3
      arm64: dts: rockchip: Add Mixtile Blade 3
      arm64: dts: rockchip: Add Mixtile Blade 3 U.2 PCIe endpoint overlay

 .../devicetree/bindings/arm/rockchip.yaml          |    5 +
 .../devicetree/bindings/vendor-prefixes.yaml       |    2 +
 arch/arm64/boot/dts/rockchip/Makefile              |    6 +
 .../rockchip/rk3588-mixtile-blade3-u2-pcie-ep.dtso |   56 +
 .../boot/dts/rockchip/rk3588-mixtile-blade3.dts    | 1318 ++++++++++++++++++++
 5 files changed, 1387 insertions(+)
---
base-commit: 065bc586f60ad077f3887e9d1ebf3b8b9600aecf
change-id: 20261128-rk3588-mixtile-blade3-840833cfb8bc

Best regards,
--  
Ricardo Pardini <ricardo@pardini.net>



