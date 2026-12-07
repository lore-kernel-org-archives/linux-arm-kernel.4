Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7C8E7606A31C
	for <linux-arm-kernel@archiver.kernel.org>; Mon,  7 Dec 2026 21:58:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=CxEcUaxa;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fwjo6HIv
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:
	Content-Transfer-Encoding:Content-Type:MIME-Version:Message-Id:Date:Subject:
	From:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=/mpxPWZe7v7P65k879mj/m87X7E/32LRiAlBo/l0QN4=; b=CxEcUaxaHC5ejz8ONoVLPz3VVo
	8fRCag0kqvFGwVuajA1GobF3NNK2sN3vNtpSk/FK3aTiXEOrSc19q45406k4K3hKB/GMwSauV0yRf
	zjj0j3c+iv6s7BSnafWBRHZg2c6kHwmG6KdoJqjYXalPbYrhU25jgR2Lr0uTgQDgWYVDPrBVUIQOa
	ZVlKbUDBxxSByplOO5v3LJBabBOFYqnlKWbTsTKOssDkBnwMDIfriudMn/07LbGiGHzXG9P1/mNyn
	gFrNsKCA784+jOrPYOJpA2GGNrtHQbeMdY+zsFfpeidG9ms5DgEhXQEztrzBlj2cDRJEDpa0GkkV6
	cCLkdaPw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xagie-00000007YMZ-255u;
	Mon, 07 Dec 2026 21:58:00 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xagid-00000007YLd-1Qre;
	Mon, 07 Dec 2026 21:57:59 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id B72FF41536;
	Mon,  7 Dec 2026 21:57:58 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796680678;
	b=JKdL9+xrKhJiD8CbHAPNAE4+aAyz85m+WHWvdnLJ9mF/pQT5HV97zkB3yc21C2yZlsZB
	 Rr9V+cWWb2mRkTlgTT+IYbsYBRy6lH+TD/6wbD3I8ol6u3Iia4wNG/RXZefUeOJAD9eqZ
	 aikXhwqBwnjcHkfr9GasGDI4qDoxqjdosS6zaiwgq1d/FoWgF5FGZD8wdjzBJbIv26CfC
	 Q1lQ0poBCuem82OiYeK/zqJwqhaTkYD5jGiICo8LLADPw0h8UsNqFv5+xoEM0feVrgTLa
	 XKxkYq1zSyFlywrhPBh/yv1hxv9pLfZWgYdqZj5YnHoJUjCBjScgpOJ1Mhcz3mUkqjw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796680678;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=/mpxPWZe7v7P65k879mj/m87X7E/32LRiAlBo/l0QN4=;
	b=LC4rQgDwUKUc5vYX9xvDVHYpDYeSfruzN9tW0j3EJuUg8EoKbLXyXXsp49tYCjam1ck5
	 y+FnbD9Z0UfRv89YOPHuFzB8fppaLVZsdQdKUHEAHX3kVzK9oM5GhjATMpkrpIxXXvqy6
	 PGMwdXFQMO1bYfNk/RQ5GxGUVJIzx4w7M0HiRWzkoaY0QomPm55YLIl1ZK+mCasgYuRzr
	 SdJWXzjtMlj7VpbqtQBP7pYCLbyVazaIvLzIu/dKrDV4bwodxWAd5JNfaEu7orhuTNufO
	 KvJCQApxjHBFU0Ssxn5CweEGa31dBufm3kBAlqRSsoXF61rrOabRcQOeUGOMB6QUbmg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 1E8531F00936;
	Mon,  7 Dec 2026 21:57:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796680678;
	bh=/mpxPWZe7v7P65k879mj/m87X7E/32LRiAlBo/l0QN4=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=fwjo6HIvRGtLcYxogxoL+ATIyFVQsQY1fadmpqoXR5RVVXLyl+LqmXAF1IjgFYsiE
	 qPcHZ12wMPRW6SMFZpTVKfMnlvTPhJEkROAtILzI5IAJKiRGFm9qRWQC6Ly2ylP3lo
	 Lw/rBsvrYL0CnM8mnqrRpllsIr2tGJF+7lEpdKV4TERzL2VUbu0jamI4kiIeZbwVuf
	 RVOE14/WHLCBSbIVhwTaOd4sVnFqT6QzS1MkwPs/zpo0XpDCN6pL/NVBdSpwAJjYJu
	 qWu3IbyB6sNUPPvn9kwOeAt//6AsNnSZhS21ugCdmoykLT1m2syvgFMr4Ip2+/PVpB
	 opO16EBKD43YA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 6977850F38;
	Mon,  7 Dec 2026 21:57:57 +0000 (UTC)
From: Joachim Eastwood via B4 Relay <devnull+joachim.eastwood.gmail.com@kernel.org>
Subject: [PATCH v3 0/2] arm64: dts: rockchip: fix hdmi on
 rk3588-h96-max-v58
Date: Mon, 07 Dec 2026 22:57:14 +0100
Message-Id: <20261207-dw-hdmi-qp-bridge_attach-v3-0-088dda295def@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/32Nyw6CMBBFf8V0bU3bQQFX/ocxprQDjJGHLaKG8
 O9SjNGNLk9y7zkD8+gIPdsuBuawJ09NPQEsF8yUui6Qk52YKaE2Uso1tzde2or4peWZI1vgUXe
 dNiXXYNIIdKQNAJvurcOc7rN6f3ixv2YnNF3whUVJvmvcY273MuzemeR3ppdccIRYpEpkJs5hV
 1SazivTVCxkevURKSH/iNQk0kIYQAUiSZNv0TiOT4BE3j8bAQAA
X-Change-ID: 20261115-dw-hdmi-qp-bridge_attach-a3c943a4ac33
To: Heiko Stuebner <heiko@sntech.de>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Alexey Charkov <alchark@gmail.com>, 
 Viktor Oreshkin <imselfish@stek29.rocks>
Cc: devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-rockchip@lists.infradead.org, 
 Joachim Eastwood <joachim.eastwood@gmail.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796680676; l=1955;
 i=joachim.eastwood@gmail.com; s=20260701; h=from:subject:message-id;
 bh=L/p1sDIsOuTI/+MR82kdteTa2udLkWE2Urfy5SBlmYM=;
 b=M9zB8HIDupZfpmhEchOUXP2byzn8nRaI6dpZgJ7J4J3cdIb7jrTmZqazVe4mhY4Q7Et4MYAQl
 3ADmXBLI6g5AgDgeUsQgljhaE7mitZbeUs2KbeB15GEj8o4wdX77PIl
X-Developer-Key: i=joachim.eastwood@gmail.com; a=ed25519;
 pk=ZN/8xWtdYaSd5oEfloYSZ1a+/ri0n0VZqjlEeHlbXFU=
X-Endpoint-Received: by B4 Relay for joachim.eastwood@gmail.com/20260701
 with auth_id=846
X-Original-From: Joachim Eastwood <joachim.eastwood@gmail.com>
X-BeenThere: linux-arm-kernel@lists.infradead.org
X-Mailman-Version: 2.1.34
Precedence: list
List-Id: <linux-arm-kernel.lists.infradead.org>
List-Archive: <http://lists.infradead.org/pipermail/linux-arm-kernel/>
List-Post: <mailto:linux-arm-kernel@lists.infradead.org>
List-Help: <mailto:linux-arm-kernel-request@lists.infradead.org?subject=help>
List-Subscribe: <http://lists.infradead.org/mailman/listinfo/linux-arm-kernel>,
 <mailto:linux-arm-kernel-request@lists.infradead.org?subject=subscribe>
Reply-To: joachim.eastwood@gmail.com
Sender: "linux-arm-kernel" <linux-arm-kernel-bounces@lists.infradead.org>
X-Spam-Status: No, score=-19.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

This patch series is an attempt to fix the broken HDMI out on the H96
MAX V58 board. On this board the on-chip DDC controller doesn't manage
to read the EDID with the default pinctrl settings on scl/sda pins. The
root cause of this is not known.

It was noted in the original submission of H96 MAX V58 [1] that HDMI was
untested but was assumed to be working. This is not the case.

Patch 1: Enable pull-ups on scl/sda HDMI pins to make EDID read work.
Patch 2: Enable HDMI sound on the board.

Tested on both an old Samsung TV and a more recent LG.

Also note that there is no schematics for H96 MAX V58 so it's not
possible to see where they screwed up the design. No other board in
mainline require this type of workaround.

Based on linux-rockchip v7.5-armsoc/dts64 branch.

[1]: https://lore.kernel.org/all/20250108-rk3588-h96-max-v58-v2-0-522301b905d6@gmail.com/

Signed-off-by: Joachim Eastwood <joachim.eastwood@gmail.com>
---
Changes in v3:
- Drop DRM patches since its possible to use dw-hdmi-qp internal i2c.
  Thanks to Viktor Oreshkin for figuring out this.
- Add patch to enable pull-ups on scl/sda.
- Link to v2: https://patch.msgid.link/20261201-dw-hdmi-qp-bridge_attach-v2-0-a00c3e230898@gmail.com

Changes in v2:
- Select DRM_DISPLAY_CONNECTOR in Kconfig to prevent a possible eternal
  probe defer (Sashiko).
- Rebased on drm misc next
- Link to v1: https://patch.msgid.link/20261118-dw-hdmi-qp-bridge_attach-v1-0-e370920bc7f3@gmail.com

---
Joachim Eastwood (2):
      arm64: dts: rockchip: fix hdmi ddc on rk3588-h96-max-v58
      arm64: dts: rockchip: enable hdmi sound on rk3588-h96-max-v58

 arch/arm64/boot/dts/rockchip/rk3588-h96-max-v58.dts | 16 ++++++++++++++++
 1 file changed, 16 insertions(+)
---
base-commit: e42edb4815efdd4bc402d99c409ae494d0f52c53
change-id: 20261115-dw-hdmi-qp-bridge_attach-a3c943a4ac33

Best regards,
--  
Joachim Eastwood <joachim.eastwood@gmail.com>



