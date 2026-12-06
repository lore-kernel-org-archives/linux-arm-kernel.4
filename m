Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 330CE606A32F
	for <linux-arm-kernel@archiver.kernel.org>; Sun,  6 Dec 2026 17:38:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=AQA1AMDW;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kBD8y5Vh
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:
	Content-Transfer-Encoding:Content-Type:MIME-Version:Message-Id:Date:Subject:
	From:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=fNlT6FnNIThwK27jplbxSfEYPDfA/ghJEIPe5VczG+4=; b=AQA1AMDWWK7LRCAVmjpCxl/YBT
	cTEhXmRs0UtGZq6nQJvpv0ItxipCDEmxQFC9A9PjR+boB4p5vWj3xufmuE/bsGJoih12Uu5MX2nU3
	wUWSZnNcGCNXYUv9uXzn+lXAPpKywVsDSCKX5h0kDq+JPAEwhJkGGS2LOv/6snpnq86reh+K23/VL
	YKLkHxBpmlWZqpSHn260vEKuCgm0E38TIG/ffA6mRe5GvqXXu2c8etUL9KUIJN4j4HptVmJpfW72l
	xevKub0l2P0pCNYBDYaTE+8g4h87E3JNzx/sI+h551luPcIXlLiF2zMcq7ClI5lHfOLoDn7U+IF56
	BciA63XA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaGBu-00000003sFG-1avH;
	Sun, 06 Dec 2026 17:38:26 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaGBs-00000003sES-1JUS;
	Sun, 06 Dec 2026 17:38:24 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 6A4FE60F06;
	Sun,  6 Dec 2026 17:38:23 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796578703;
	b=ZiMFcK/r742QhoZLX3JDwstgfy4wKCQ0HMzjuAr9uCtevIGYohxXiKDqm8VLg3lXmH4T
	 y84ImRTaj1AeMryiv6uycTtbVYAu0oZ2v2vTzQEyI2Hqsctjq4k7s17GAGQsi0zZ0/i8f
	 wO0oFA4vocFBCtRyCK5hk+577SxWuqqSBixo0Ejs6p0wfn2xO7EO3dM0WE3H9tvfmquxx
	 wC8mFFisvJJK0m8QnfDYiml4DnE1wy9ZL2KuoB/PpR9MBSoZackQDwhsHWnrqdKltJmr5
	 5afNa0mRJnWDEzfaXM32DPBOpyvE8CdufJWG0FVAmfGSF7vokwp+tpOeGwuQjL+vplw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796578703;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=fNlT6FnNIThwK27jplbxSfEYPDfA/ghJEIPe5VczG+4=;
	b=oLH9cgsfeTnzm/1VKX6SRfyKPnWbueBV1gJODqJcmSx9bJnfG1lyl5MufoViMbZa63P7
	 4tm2ymMYOkEd9f3gbosDO6NEmZhZOJtRWSxMIJUWF7/1w3kVE8hNc0nUHa4BiSg48LHlt
	 yLq/jyvSOV7oSaHk1TW6wBlUhNaTHCSax1tBrU7GXIla8E1T8IEdb5KaUBYu7j+I5b8gu
	 pQfIdphJ1Z5/Xpruo2wnPzKypCtLhtcTypw5pWAHr5lyLfQtv6n9cSlwwskXMgZPR1Xx1
	 2C1dSm26iJ8cFFjMZHUrGslYWPaMTDlnhP7CDW9vcSHWgVRiFs46/aWpDUCqGhZ4M+w==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 6E5031F0092B;
	Sun,  6 Dec 2026 17:38:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796578703;
	bh=fNlT6FnNIThwK27jplbxSfEYPDfA/ghJEIPe5VczG+4=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=kBD8y5VhQyI+46ly54M8c5UUBeAuvRrlxSrGcGft4m9tm9mF2sO7gkAz3W6sGNSSq
	 tzL0AM4ldUg/Ybg4fSkExNfOEekxfTEbu/VgyD5SZT731OhGA1RnAR5TUt9FAYLpkl
	 dswQKdyG2rAo4RjCB3uJyQT77XKDVoi76NnuBdVR7gGwMDOLtqnqHSrETmp1GRv4Xo
	 v9V/07sUoDrOlkoynY2yW3zNGj+eCgJtGwWlUdjcMAptRkm8uhseaZu7jxUNSH+Hve
	 /TyXDImQOKqtj56FII6yKgMYcJ1rULI55iRjDpz11kseY6P+MqrQ7tAbfKkmm0QKZU
	 tGZLAd6ajh6pA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id BD91450828;
	Sun,  6 Dec 2026 17:38:21 +0000 (UTC)
From: Ricardo Pardini via B4 Relay <devnull+ricardo.pardini.net@kernel.org>
Subject: [PATCH 0/4] arm64: dts: rockchip: Add Mixtile Blade 3
Date: Sun, 06 Dec 2026 18:38:02 +0100
Message-Id: <20261206-rk3588-mixtile-blade3-v1-0-49e5e73f3968@pardini.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAHqdFWsC/yXMQQqDMBBA0avIrB0wiZWhVykukjjWUauSqAji3
 U3b5Vv8f0LkIBzhmZ0QeJco85Sg8gx8Z6c3ozTJoAtdKaUJw2AeRPiRY5WR0Y22YYNUFmSMbx0
 5D6ldArdy/L6v+u+4uZ79+p3Bdd2Ld5mfeQAAAA==
X-Change-ID: 20261128-rk3588-mixtile-blade3-840833cfb8bc
To: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Heiko Stuebner <heiko@sntech.de>
Cc: devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, linux-rockchip@lists.infradead.org, 
 Ricardo Pardini <ricardo@pardini.net>, 
 Kevin Zhuang <kevin.zhuang@focalcrest.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=3778;
 i=ricardo@pardini.net; h=from:subject:message-id;
 bh=Xzq//Zfo9gfQu4+cSd8TdT/KN2exLuebyGDtxCZ56Gc=;
 b=owEBbQGS/pANAwAKATteP+Oex+3pAcsmYgBrFZ2LrzM1UUFYBYcaiJxAkNuzd71XUcGojWBYG
 jEHoi7qFwuJATMEAAEKAB0WIQSsGCMM9q/qytxIiJM7Xj/jnsft6QUCaxWdiwAKCRA7Xj/jnsft
 6QDqB/oDidjBEf75E/pgIa4Iy/gqbrqQ9gWdhvu549+YKcrc8DH+Txj+86+WKxUPlglwz5p1kO6
 4k5BG4YR+KD5UJzS8udmwrTe3gQPfI9IzhRoiKfMdolyEq/RMT41cgnsRz7CHFvO1g912C+KW+Y
 /Vau4GZS9fhRUuSKbDNhS+5s3EqURKc1z+qaLeUiobZJUIer1JHARjpUHBhndAXSvtURkelT86E
 U+w30UowaUi6/XrNe5ljntEddf8MW3EeVSN+efra1VuJOXtKM4PufZ1tP8VGXvOECX0DbXfa8mF
 vXfC0A45gbzRQ+M9WGisFe/9XJmxsX26bH/vy/gxOp9kvcDP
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
X-Spam-Status: No, score=-14.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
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
pci-epf-test). CHECK_DTBS gives one warning for it, vpcie3v3-supply on
pcie-ep, as for the ROCK 5B endpoint overlay: the driver uses the
supply in both modes, but the endpoint binding lacks it. I might send a
binding fix separately later if you all agree.

Cleanups, ordering and naming were done with Claude's help, based on
review feedback on recent series.

[1] https://damwold5pt25n.cloudfront.net/blade3/file/Schematic_Blade_3_v1.2.0.pdf
[2] https://lore.kernel.org/all/20261109-rk3588-dts-rtl-eth-describe-dt-alias-v6-0-91f1efefba0b@pardini.net/
[3] https://lore.kernel.org/all/20261126-rockchip-usb-c-dp-altmode-v1-0-7991eb5bb426@collabora.com/
[4] https://lore.kernel.org/all/20261114-b4-rockchip-dwc3-rockchip-glue-v19-0-b79fb5f4b42a@collabora.com/
[5] https://lore.kernel.org/all/20261119-b4-rockchip-usbdp-cleanup-part3-v18-0-fb325e336494@collabora.com/
[6] https://lore.kernel.org/all/20261114-synopsys-dw-dp-improvements-v12-0-d42d3dc5bdd4@collabora.com/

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
 .../boot/dts/rockchip/rk3588-mixtile-blade3.dts    | 1319 ++++++++++++++++++++
 5 files changed, 1388 insertions(+)
---
base-commit: fe6ff8d5d675c01793b9f051d16055dd4aa75244
change-id: 20261128-rk3588-mixtile-blade3-840833cfb8bc

Best regards,
--  
Ricardo Pardini <ricardo@pardini.net>



