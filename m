Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BA107606A321
	for <linux-arm-kernel@archiver.kernel.org>; Sun,  6 Dec 2026 05:59:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=ZauDHca/;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OjxJ+oOL
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Content-Transfer-Encoding:Cc:To:In-Reply-To:References:Message-Id:
	Content-Type:MIME-Version:Subject:Date:From:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=NWtQvYmCIIamze/DV3+UcAhq29ZIaYfGpkAtjJc8j4o=; b=ZauDHca/+uY+FgO1jD6IMv3+9x
	AngItJoqAmKVSHFLmwsM8+Ds5VlnsjkgMunwpxiHLkfevH7pCfnSOAVO2B8LGXZSY13SGZg2cW2Mn
	/lSFgZMQ+7Eu++X5s4YEyjxF46HNFXhKXzhEGvPlhBk4aOxa113HzikARQOZ2pBe2++RHs7b/NPcn
	KGzx/0D9qb26VPYUWnqXlwScXMnx+JTKHSVtoH/HLd7+x2DRFnSxmWp70dWpTymFcox5MXQjEotbd
	KZO/TaliFoVAu+7+Iu5GwfmWHHgLszbdxaNhxKmZem0610zDxrnxFtnQdfdhTOJUcix5SUUycK+kR
	vnOYbhbg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xa5H3-00000003ITs-1pDv;
	Sun, 06 Dec 2026 05:59:01 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xa5Ft-00000003GyO-1odp;
	Sun, 06 Dec 2026 05:57:49 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id C8D3B60FA1;
	Sun,  6 Dec 2026 05:57:48 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796536668;
	b=kpG8QHgWWwHpAQnv6Y01CMxBR6U39lqbGfyhfMUYl3P2K85J8PnWcE8zWF/e9KzC5l9H
	 tjFU7Eza2h7BtVIHJ55JZBbaDo6nBZCwuvnyiQsfmhiOgk/GALCWHAUqTsliK7Xc4pQST
	 exIuG+Hs7lKLY4qpCOWkL7vR8XmbgE3jhtoD9ddacndvQFTyYMZj/0u/gaESJb7MTsllb
	 Se6TtvHtMWGAHKADzbdyF0b3QlpqBeWdk8Q9IuXXbJMD1xjhcbliWs+Z95QfsdLW4QHbT
	 KsPrRMW9uYcTxEThlcBXNW0hegJQmB0yScn0iqUoDsyT253l6GPgAGBpnTFJ4lwLz3Q==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796536668;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=NWtQvYmCIIamze/DV3+UcAhq29ZIaYfGpkAtjJc8j4o=;
	b=xXJTHcGE7AvFuZItTaEd3ac5qUCRiC/we3T5azpb6TSb29XYcQ+7frcWoWLGRhD6yYsQ
	 f5zXr4/0BxIxroU/7+OplVWe53tbsmi51c+ItL0jLaAL8oG2L3L+EVGNgOu0LG9Xew/Hm
	 V3HPfhTpiJH68ZOfofkGgspK9mhBkHUP/hPt6t3APFpk5jKxsEC5sTI+iXhar4/CiKvaE
	 R62Mhz10WzL00wIwSoECh2MadahR55t+mRfltlqFITjPn6rbau7fxzDlnwrcPRgMcYqSr
	 rWZpsMbTRNf7u4jiCHl8OjCxaHGMjHYNu4p5BJ6WZ4yDPjZCPaecndjNhi1OLGYxn+w==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 974561F00A1F;
	Sun,  6 Dec 2026 05:57:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796536668;
	bh=NWtQvYmCIIamze/DV3+UcAhq29ZIaYfGpkAtjJc8j4o=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=OjxJ+oOLltv13FBYMRRor45/KN3zqlOHKA0d5rhlNosU6vzyqj6nAf91WCKS7Sn0a
	 +wReqLDdbdOgWh8dqAk9i3MrhHfx1kvUkJlZNBouAjeWF13DnIwDm4YtWKxj4QC+gS
	 EY1HSdXjjRbiZSGERaLLBl02aAF+YxX2gEmad9gq0Ln1XYQfmrBTBOwsfJOQ7P7E/O
	 GyNL7jmAFacXraOqd7kvXoQMRnsNDEvY/SVAEiVBWSEqe4lCxYhKiZrMG9QJxatWmt
	 rrKNoAqzIhRQnRtaJIV0EhWUkAfbVsAkaJiQ+GwJpkYnk3g44fc5qbFN3NZ+rf58oz
	 LT6J33Mos1pbg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 1871B5064D;
	Sun,  6 Dec 2026 05:57:41 +0000 (UTC)
From: Arun Iyengar via B4 Relay <devnull+aiyengar1990.gmail.com@kernel.org>
Date: Sun, 06 Dec 2026 05:57:53 +0000
Subject: [PATCH v4 18/18] arm64: dts: rockchip: Name the RK3588 AV1 decoder
 resets
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261206-hantro-robust-v4-18-b99d33a5ec6d@gmail.com>
References: <20261206-hantro-robust-v4-0-b99d33a5ec6d@gmail.com>
In-Reply-To: <20261206-hantro-robust-v4-0-b99d33a5ec6d@gmail.com>
To: Nicolas Dufresne <nicolas.dufresne@collabora.com>, 
 Benjamin Gaignard <benjamin.gaignard@collabora.com>, 
 Philipp Zabel <p.zabel@pengutronix.de>, 
 Mauro Carvalho Chehab <mchehab@kernel.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Heiko Stuebner <heiko@sntech.de>, 
 Nicolas Frattaroli <frattaroli.nicolas@gmail.com>, 
 Andrzej Pietrasiewicz <andrzej.p@collabora.com>, 
 Ezequiel Garcia <ezequiel@vanguardiasur.com.ar>, 
 Hans Verkuil <hverkuil@kernel.org>, 
 Boris Brezillon <boris.brezillon@collabora.com>, 
 Jernej Skrabec <jernej.skrabec@gmail.com>, 
 "Joerg Roedel (AMD)" <joro@8bytes.org>, Will Deacon <will@kernel.org>, 
 Robin Murphy <robin.murphy@arm.com>, Ulf Hansson <ulfh@kernel.org>
Cc: linux-media@vger.kernel.org, iommu@lists.linux.dev, 
 linux-rockchip@lists.infradead.org, devicetree@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, linux-pm@vger.kernel.org, 
 linux-kernel@vger.kernel.org, Sergei Khomenkov <shomenkow@gmail.com>, 
 Tharit Tangkijwanichakul <tharitt97@gmail.com>, 
 Sascha Hauer <s.hauer@pengutronix.de>, 
 Arun Iyengar <aiyengar1990@gmail.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796536657; l=1045;
 i=aiyengar1990@gmail.com; s=20261110; h=from:subject:message-id;
 bh=9vVnjrao67n98lLub3uC2hy2enb6HQIdVN6wImiJ2wg=;
 b=EcLbweh64ryloss/xc94oUfre7q8NjUrmYdG7s+84iO29S+DpazQbec26HfCWB/2RAxMj+H7N
 8YtKsecm/4mCcVIQ5tceGDc1KesUHtIACmMS5wKp27d9//rbYZqrd+s
X-Developer-Key: i=aiyengar1990@gmail.com; a=ed25519;
 pk=zXpRgUTrhaFe6jLyPqbBy3ccfkj04w0g2690Wv3mg+0=
X-Endpoint-Received: by B4 Relay for aiyengar1990@gmail.com/20261110 with
 auth_id=1480
X-Original-From: Arun Iyengar <aiyengar1990@gmail.com>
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
Reply-To: aiyengar1990@gmail.com
Sender: "linux-arm-kernel" <linux-arm-kernel-bounces@lists.infradead.org>
X-Spam-Status: No, score=-17.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	FREEMAIL_REPLYTO_END_DIGIT,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Arun Iyengar <aiyengar1990@gmail.com>

The AV1 decoder driver picks its core resets by name. Add the names and
list the resets in the binding order: AXI, AXI BIU, APB, APB BIU.

Signed-off-by: Arun Iyengar <aiyengar1990@gmail.com>
---
 arch/arm64/boot/dts/rockchip/rk3588-base.dtsi | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/arch/arm64/boot/dts/rockchip/rk3588-base.dtsi b/arch/arm64/boot/dts/rockchip/rk3588-base.dtsi
index 96898fefe840..ffaab952d0ee 100644
--- a/arch/arm64/boot/dts/rockchip/rk3588-base.dtsi
+++ b/arch/arm64/boot/dts/rockchip/rk3588-base.dtsi
@@ -1479,7 +1479,9 @@ av1d: video-codec@fdc70000 {
 		clocks = <&cru ACLK_AV1>, <&cru PCLK_AV1>;
 		clock-names = "aclk", "hclk";
 		power-domains = <&power RK3588_PD_AV1>;
-		resets = <&cru SRST_A_AV1>, <&cru SRST_P_AV1>, <&cru SRST_A_AV1_BIU>, <&cru SRST_P_AV1_BIU>;
+		resets = <&cru SRST_A_AV1>, <&cru SRST_A_AV1_BIU>,
+			 <&cru SRST_P_AV1>, <&cru SRST_P_AV1_BIU>;
+		reset-names = "axi", "axi-biu", "apb", "apb-biu";
 		iommus = <&av1d_mmu>;
 	};
 

-- 
2.55.0



