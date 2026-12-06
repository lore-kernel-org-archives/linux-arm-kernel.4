Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 897B1606A322
	for <linux-arm-kernel@archiver.kernel.org>; Sun,  6 Dec 2026 05:58:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=nR/15hza;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DeIYGsiv
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Content-Transfer-Encoding:Cc:To:In-Reply-To:References:Message-Id:
	Content-Type:MIME-Version:Subject:Date:From:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=ftkGVaWmlEcBnSmz/bQQARpxpmtHnb04sqbnV5md88k=; b=nR/15hzasDH3E6grkOB7wNbPCY
	wt6Au7Wpdo78vmSpIR9x9OIqXMlPeQMWU//N0at6SdEDyl96TPdNF6Hx5JRU0cPIdXOFo+f/L80wL
	hQH/7AieoxweE48zbVeS7dKv0RtoSTjvJwQVIxnuzo0jRiBWsfJT61cC0MMqr964MUC0CvN4r0Spk
	4BKcoPlsRpSUvz47Ej83iezx99Ss9wem1yFiYrZHF19GJCcDBgTqDJtffRrMnSMM9nxSayEB5q/QH
	ahTlPKzhcAY8tuy452kmbFWsagNp8ANbCqm/Kl1L8nl7oZR2zGM402DfGJYQ62K2l5e+HKafoDRA8
	a1BQAiEQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xa5GK-00000003Hgd-0e2i;
	Sun, 06 Dec 2026 05:58:16 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xa5Fn-00000003Gnr-3TH6;
	Sun, 06 Dec 2026 05:57:44 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 3E93060F4C;
	Sun,  6 Dec 2026 05:57:43 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796536662;
	b=HPFyEWDYPFpxscWt7seN8xXdOjmeL0706Yduw7rw6lI6E633BKWadBKONHTaWJbXYWUJ
	 qERVV9TG4OovFQNEMcHl0bj0xgtiJ/wQZWXkbD51QVlRBsH3JK0o5IhIoB2pgGSosj9kN
	 ODL7kn/Yy2cG+lTHfqsso3YsdEct0SqtWdlaxORjqPbqJYNO065yg7mJtLoOoDVBkxboX
	 an68oh78QWU+DSsCq6V8OnGoMch4oGqOvfY5urXq1CfsxGgR+PqBaTIkFU1B0T3YIHFQF
	 Ry4MvL6kY4JyVKdaYt6jQQP1rQ1fK2HCAoO0UydE7i9dc0j0lc+qzPsp7Cel5LVR0Qw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796536662;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=ftkGVaWmlEcBnSmz/bQQARpxpmtHnb04sqbnV5md88k=;
	b=oWE6TVRPi2fJt9CMIF7WmvMafWKtuIyrpEUCF2ALLoKBrm/Q31ZiU78knpwEzAc5vvpi
	 tjMnpnan0g3h+QdoHFIpbMn2/y2DN1MysF2P7YPNjfqD6fSHUlIKruatGw/DMw8yKu+Ga
	 ol/TUwqFPl7mznKZCw8mqcr+/UPBuqP46BeGE6sgWI6QTIfO4LdZ/3jIdYmga6VUEfvm2
	 2M1l5pklL0sz5ZoBai0TwK6y5+CXYmbVMaHUZXzCTCFLJtUdYfLczC6ymA/xwQjXlU8Fn
	 KnXlnCqhKE5LLh/5VQQ0H+kl/ej3tqbpzoyfIeBPYol8uEi2Gh00torjG9s+P4ksklA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 0E74F1F00A2C;
	Sun,  6 Dec 2026 05:57:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796536662;
	bh=ftkGVaWmlEcBnSmz/bQQARpxpmtHnb04sqbnV5md88k=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=DeIYGsivbZ9EUkIZj/o2YO/41pXDWrztcj/dWNx5TY1xrj90rQrzzk5SG6PrAGnEB
	 rpcdzyG03X8IpI1u+R41bRxnms0AK+aWAYO+FyhB3iwdBJG1Mt8HVDEEyA7X7qugdf
	 8nSI52ajjTyCt+Y9bCsDc+djcUVAW7FyoXutQrlFnYS7wk+dxAReAIHeawaWGbheRB
	 KMYzobIgs5rXUtUxOjN02bUQ6taSC1xKQUFSFIUWrKYkgsjBgnJjELzE4rWuFyObzs
	 FmeVFes2VVn0eFsk9pUdq2nbcYnaKoWxgTlrkiPv2kVUQZkZjDHkb/0yTN2nYJrskr
	 7uMzhPKmh6EFw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 63FAC50640;
	Sun,  6 Dec 2026 05:57:40 +0000 (UTC)
From: Arun Iyengar via B4 Relay <devnull+aiyengar1990.gmail.com@kernel.org>
Date: Sun, 06 Dec 2026 05:57:49 +0000
Subject: [PATCH v4 14/18] arm64: dts: rockchip: Add the reset lines of the
 RK3588 AV1 IOMMU
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261206-hantro-robust-v4-14-b99d33a5ec6d@gmail.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796536657; l=991;
 i=aiyengar1990@gmail.com; s=20261110; h=from:subject:message-id;
 bh=N909YZvJDjc6Eq9/44zn9avdFUylGlgxFkCrBk5+cUM=;
 b=l+oLvau/0fm1B8xLlfVSk86klqzhG7rJpk/xqjieiY6MZpbjhvB08d8+vayvYDDJsQQlSK1Gk
 DPNVrfcEH7PC/vT/ieDUzmpGZgF6K4+D1Ra0sT7ZyeKXnIf2HwK9RRF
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

The AV1 IOMMU shares the four AV1 resets with the decoder. Describe
them, so that its driver deasserts them before using its registers.

This needs the decoder to get them as released controls ("media:
verisilicon: Acquire the reset lines only while using them").

Signed-off-by: Arun Iyengar <aiyengar1990@gmail.com>
---
 arch/arm64/boot/dts/rockchip/rk3588-base.dtsi | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/arch/arm64/boot/dts/rockchip/rk3588-base.dtsi b/arch/arm64/boot/dts/rockchip/rk3588-base.dtsi
index 227465d446a2..96898fefe840 100644
--- a/arch/arm64/boot/dts/rockchip/rk3588-base.dtsi
+++ b/arch/arm64/boot/dts/rockchip/rk3588-base.dtsi
@@ -1491,6 +1491,8 @@ av1d_mmu: iommu@fdca0000 {
 		clock-names = "core", "iface";
 		#iommu-cells = <0>;
 		power-domains = <&power RK3588_PD_AV1>;
+		resets = <&cru SRST_A_AV1>, <&cru SRST_A_AV1_BIU>,
+			 <&cru SRST_P_AV1>, <&cru SRST_P_AV1_BIU>;
 	};
 
 	vicap: video-capture@fdce0000 {

-- 
2.55.0



