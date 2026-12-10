Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B3D1D606A32E
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 10 Dec 2026 20:14:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=h1SEg7O0;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=azBX0Pb/
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Content-Transfer-Encoding:Cc:To:In-Reply-To:References:Message-Id:
	Content-Type:MIME-Version:Subject:Date:From:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=ko8str36Y12VEA9xT5kCWL6hEqZTLIJjFfZDzsoUQ7s=; b=h1SEg7O0i5l6II486s7EBKGtnv
	tsjjhQnWcjWUgg4Re5bFbXaJST0QtxLhSWyQC9qnFENpAhXV2gU1xlsHCVj53cH6o5G5D7ZpSm3iJ
	CA8i0cN4qPcacWbZ+L67RZ39j4y7abAkI/pfN3d38bPCU0vNjuvYPQJmH83pK9mdKpLT2kqHgTmdY
	CMBYobFFGyxKdX1QOR9HuHefWy661xTRcHqyfl3GEMsbxZpNdbiAR1LFnJnXq85RQo59dzPxj7n3+
	KZzE4kLimzpOeAGyEqLHzTPiYYiiLHSSr6Ulpavj8S7DPGIQiXziTjTDJQ54wc13LoHF0DOVTJ8dN
	lx/8dDiQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbkXF-0000000GVah-3I6Q;
	Thu, 10 Dec 2026 20:14:37 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbkXE-0000000GVZP-17DC;
	Thu, 10 Dec 2026 20:14:36 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 0B2FF44E70;
	Thu, 10 Dec 2026 20:14:36 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796933675;
	b=xb7XuA3LE6vYVMfhNjm/4fnobbQ0hf8tW0IlT37xe+F8Ymq1qxI+ofHIr3C8vQtkEnwW
	 nGoYQrvScFXrzaDIm0kELrl+tumDVBD7OxbzsSxkFZiTEpyukGU5kQGRESOaKYdFy3RcI
	 AE4rwUHYDPLLIEYK/kCsCdi/ncsd87NMp1JNk0d218U8rzo9sruRs6uBT54WsWu+zuazm
	 P/7urEFTRUDbzhu9FlQru0xy2pBzCQH+tu/qtqsAOCLkxfCLUDH176p4NREtYaEFvN2/h
	 t8axVn/u1lWqXbZJHspmZgy7YdsFPoL6GJbtflsfIeiT1S/1BCiPqr9KdRzZnRhouJA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796933675;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=ko8str36Y12VEA9xT5kCWL6hEqZTLIJjFfZDzsoUQ7s=;
	b=e4vOyKwcEaN6s/0kSlyUIgEFUcBGQPo1R4L1i6mzRYqrOk4FwfJ5a1HS3F1P9c2UXsaf
	 TFHOdUehkh+PGuNNK0Br4ISlvEwUZjLgsDUcirSqRIe/h69u8jPLu3NFQh1sIXNnyob8u
	 9qmeBr4Gw2SkA713/bOHjcCCGuQOXECS5nk9xerx2A7jxOq09Bp2ajAcMW3ojKcPEMo5M
	 z0Ntlf74VOv3Q2HZskxmAZub0YXpVF/SzBne82nnRLSPcyn7XOAGVRpMRURhmXmd0pyIP
	 0tnAbqy+ktpMEb6gMoerP9F2uVRIw5lI311MGQIlDMZOqI19IbkSpTY36lRrbK2UZaQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 9538D1F00A06;
	Thu, 10 Dec 2026 20:14:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796933675;
	bh=ko8str36Y12VEA9xT5kCWL6hEqZTLIJjFfZDzsoUQ7s=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=azBX0Pb/prXDqNOYl1bP3cHtAeBY36+3F+iALzzlX+MAsV5WSZOPpauYXzNhW0Azx
	 aAtOtfG10R4wUDbqhEDtJUkz4hABHVS5VB8w7zth+Ds901DTxyix5efmCrX+hDLzpN
	 FjzKv3UGiyFYYjRLQahPmRBS0TBY24CS7vdHFW1aeWEKSRBW0a6J8FrA8uBBGUi6vr
	 UdVuU128/y8H4sQ8qdf+f+Vji7VbiK1aP0MaebT07t3TU/Catq3ssiKJEJkfHqtgZf
	 QnBCzdbj24+RHLrLDbuVe/xsWBogDbbR1LHcyV+xCZ6dtitTVcWDgO2BkDVhEjwKbH
	 CQ5dxZfYFhqoQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 2135A522C7;
	Thu, 10 Dec 2026 20:14:34 +0000 (UTC)
From: Arun Iyengar via B4 Relay <devnull+aiyengar1990.gmail.com@kernel.org>
Date: Thu, 10 Dec 2026 20:14:35 +0000
Subject: [PATCH v5 3/3] arm64: dts: rockchip: Add the clock and reset of
 the RK3588 PCIe SMMU
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261210-smmu-v3-pcie-pd-v5-3-05caafd9401b@gmail.com>
References: <20261210-smmu-v3-pcie-pd-v5-0-05caafd9401b@gmail.com>
In-Reply-To: <20261210-smmu-v3-pcie-pd-v5-0-05caafd9401b@gmail.com>
To: Will Deacon <will@kernel.org>, Robin Murphy <robin.murphy@arm.com>, 
 "Joerg Roedel (AMD)" <joro@8bytes.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Heiko Stuebner <heiko@sntech.de>, 
 Niklas Cassel <cassel@kernel.org>
Cc: Pranjal Shrivastava <praan@google.com>, 
 linux-arm-kernel@lists.infradead.org, iommu@lists.linux.dev, 
 linux-kernel@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-rockchip@lists.infradead.org, 
 Sebastian Reichel <sebastian.reichel@collabora.com>, 
 Shawn Lin <shawn.lin@rock-chips.com>, Simon Xue <xxm@rock-chips.com>, 
 Finley Xiao <finley.xiao@rock-chips.com>, 
 Arun Iyengar <aiyengar1990@gmail.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796933673; l=1037;
 i=aiyengar1990@gmail.com; s=20261110; h=from:subject:message-id;
 bh=t/g+pNBiRoD0rdFZrx0NxcKY5w4/gVZZrK4FzRkJKzY=;
 b=iVJ/Xb/o0IelT0ARALHXKgpmP56JecO6fUhWkZWdsUAn45G6ATsALsOyGzhdTdah2Rya5zrTU
 /01wKfJ65y0Azs0rS+GAt2RV7ihLa2DiKItL6GhtXQcXIZ74IJ6Esfi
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
X-Spam-Status: No, score=-17.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	FREEMAIL_REPLYTO_END_DIGIT,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Arun Iyengar <aiyengar1990@gmail.com>

With no PCIe controller enabled (e.g. Orange Pi 5, M.2 in SATA mode),
ACLK_MMU_PCIE is gated as unused and reboot hangs in SMMU shutdown.

Fixes: da92d3dfc871 ("arm64: dts: rockchip: enable the mmu600_pcie IOMMU on the rk3588 SoC")
Reviewed-by: Sebastian Reichel <sebastian.reichel@collabora.com>
Signed-off-by: Arun Iyengar <aiyengar1990@gmail.com>
---
 arch/arm64/boot/dts/rockchip/rk3588-base.dtsi | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/arch/arm64/boot/dts/rockchip/rk3588-base.dtsi b/arch/arm64/boot/dts/rockchip/rk3588-base.dtsi
index aa69fd3793fd..45c1bb335447 100644
--- a/arch/arm64/boot/dts/rockchip/rk3588-base.dtsi
+++ b/arch/arm64/boot/dts/rockchip/rk3588-base.dtsi
@@ -559,6 +559,8 @@ mmu600_pcie: iommu@fc900000 {
 			     <GIC_SPI 374 IRQ_TYPE_EDGE_RISING 0>,
 			     <GIC_SPI 367 IRQ_TYPE_EDGE_RISING 0>;
 		interrupt-names = "eventq", "gerror", "priq", "cmdq-sync";
+		clocks = <&cru ACLK_MMU_PCIE>;
+		resets = <&cru SRST_A_MMU_PCIE>;
 		#iommu-cells = <1>;
 	};
 

-- 
2.55.0



