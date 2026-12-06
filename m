Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BC437606A322
	for <linux-arm-kernel@archiver.kernel.org>; Sun,  6 Dec 2026 05:58:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=bFWQeiG7;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OTZdDYCj
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Content-Transfer-Encoding:Cc:To:In-Reply-To:References:Message-Id:
	Content-Type:MIME-Version:Subject:Date:From:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=6u6ouOlvy5CVnvBiIqB2qWs2l1HgXmIcb1tzDxLx/uA=; b=bFWQeiG7TUr9YTbBI/DEHT16tt
	y+ll54/Yb29C9ZN1JhTVSNdff0dkDwX2Z+sTnvP39fOGHA6/mW+5Or9uyPrwFq/dU0FtYdz9LSvAb
	wtqbOIr3I7Tu6nEAVKiAqFbInvOCumtS5xPHzRtRvAjY/HWrbcPPLi04dC5EofSBkaPeBY6L5+G/o
	jI1a/fo/r3LkVzgEQvthGhJVz+x/jxjaDQM5gUaozbitcLq3IhRlzUEc87aiqougXxJj3lI6z+wtP
	ZAWnbqeAZoTF99fdqxhCJyIBQkNU1Ws1iY2XhuMwPB0vaZtiG809SqvRaUKXPhHEZ0QwYRyVONSjs
	/H/Dej/A==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xa5Fq-00000003GtA-3j86;
	Sun, 06 Dec 2026 05:57:46 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xa5Fl-00000003Gm2-0Zki;
	Sun, 06 Dec 2026 05:57:41 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id D1DFE44047;
	Sun,  6 Dec 2026 05:57:40 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796536660;
	b=yfNCsdlyz281TdCIoUJXYWBdI5/UIpJkPaJZizVCFqq4PfKSJ29ltrDrwDlnEVZr53M4
	 OcxmYjFkCgBoBq40cgkIbqTrXij030ngvySqxqEsCUtWoHyEXa21GEpwJU0lF5748JB2k
	 Lg1nBj3oHh/MxzqSi6cdvBYy6L4sfAM+iJx1Fk8anwp4AhxfWN/W6Qpjy8UyT1vii1N7C
	 s6olicOZ8IKqEA0zkpb4xra+1CF8wXAWUyzoBqZiakvbyWRT/D+yIDdkMsqWYR0Di9ec+
	 3qJr+60LJpU8F0EeMgwZ23ROaTkELODs5VCCUOJWBlbD/J1dqKXrY1fXF4ZEUIf9ZTw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796536660;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=6u6ouOlvy5CVnvBiIqB2qWs2l1HgXmIcb1tzDxLx/uA=;
	b=AL+WPSMfBnFaMhXSsHYmH85NacM//PxUfnRuI60ZhiRsCzp3o6mn+NEmRy7VTKcj7z6M
	 2ro9xftQ1Wa6TfIVDWF6p3haNXK+z9hqYFDmZVIprCLGOgNff5Q+o96pDGv01XItLhU5u
	 AJej6QVjejt8sLw7DyEL1UeHAsfC0yOf94hPDi4GTbbdM/SZAPACto0PPvREoDBArbscU
	 uyfR4KMF0TPIVLZ/r92uSN4tt/NasXZUdYpsLZNp8DYUd+mVCR+X4L5Lhh6Sg9wUVFFgE
	 defOjFp6BRoUAyEZ6DTAXyJvb7HiWoWHSmXcZBtdsR/sjA7D/Mf+TiYyt5CqupvIAqw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id EC6801F00A21;
	Sun,  6 Dec 2026 05:57:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796536660;
	bh=6u6ouOlvy5CVnvBiIqB2qWs2l1HgXmIcb1tzDxLx/uA=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=OTZdDYCjh4fsQyYHrLuzdJ5EWsOYkGQL27DCvzNOiVCvg4S5MVZvaJpmX2xrPlZ3T
	 9qw5ZX4qIM5uNZ+1xeP5Me0nABiHms8mv+t7J7+jmL6huiZUzw0iub6dHpZxHfdmNY
	 SkXpkNjyTNXQjAJsFBcnB/Ua3X2cMig6Nt/zGoQAV+GOp5MDosCCHvQwGiWBFGCwED
	 //YkKjJ2YLh8ukHGYfDR/xN/MMFoJxhMyDeFY+zq0s5tfRrV4nnMXy6Ef9VY0sK4ch
	 I0aQ1xhqQf8onHixnprzx6spYWxjXvRYbY6nOqbgNXbj+1CaM4tE8etC0dNS7hJF95
	 hbpwrkM208N0A==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 2745150628;
	Sun,  6 Dec 2026 05:57:39 +0000 (UTC)
From: Arun Iyengar via B4 Relay <devnull+aiyengar1990.gmail.com@kernel.org>
Date: Sun, 06 Dec 2026 05:57:42 +0000
Subject: [PATCH v4 07/18] media: verisilicon: Enable the Rockchip encoder
 interrupt again after a reset
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261206-hantro-robust-v4-7-b99d33a5ec6d@gmail.com>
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
 Arun Iyengar <aiyengar1990@gmail.com>, stable@vger.kernel.org
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796536657; l=1763;
 i=aiyengar1990@gmail.com; s=20261110; h=from:subject:message-id;
 bh=WzjqG5v94Z+yzb3QqWHlFua8zDRIQYJu4wXEckikBO4=;
 b=XGX4BisjV7I+GEOo0A1poAslE9NoudE7DjdW91yrhmqoiwi4o2W0UWufIzVK66EePCgX2OzRL
 cLXiew4fGF6CyWE6E/L+nDvJeUSGFAreLuIl/siuzgTkS1ntpeLWnv5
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

The reset operations of the Rockchip VEPU1 and VEPU2 encoders disable
the encoder interrupt before stopping the encoder. Nothing enables it
again: the encoder run functions don't write the interrupt register,
only the interrupt handler does. Every later job on the encoder then
times out as well.

Clear the interrupt register at the end of the reset, as the interrupt
handler does after each frame.

Fixes: 775fec69008d ("media: add Rockchip VPU JPEG encoder driver")
Cc: stable@vger.kernel.org
Signed-off-by: Arun Iyengar <aiyengar1990@gmail.com>
---
 drivers/media/platform/verisilicon/rockchip_vpu_hw.c | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/drivers/media/platform/verisilicon/rockchip_vpu_hw.c b/drivers/media/platform/verisilicon/rockchip_vpu_hw.c
index 614d54e3a8ef..d54ba36d4449 100644
--- a/drivers/media/platform/verisilicon/rockchip_vpu_hw.c
+++ b/drivers/media/platform/verisilicon/rockchip_vpu_hw.c
@@ -476,6 +476,8 @@ static void rockchip_vpu1_enc_reset(struct hantro_ctx *ctx)
 	vepu_write(vpu, H1_REG_INTERRUPT_DIS_BIT, H1_REG_INTERRUPT);
 	vepu_write(vpu, 0, H1_REG_ENC_CTRL);
 	vepu_write(vpu, 0, H1_REG_AXI_CTRL);
+	/* Only the interrupt handler writes this register: enable the interrupt again. */
+	vepu_write(vpu, 0, H1_REG_INTERRUPT);
 }
 
 static void rockchip_vpu2_dec_reset(struct hantro_ctx *ctx)
@@ -494,6 +496,8 @@ static void rockchip_vpu2_enc_reset(struct hantro_ctx *ctx)
 	vepu_write(vpu, VEPU_REG_INTERRUPT_DIS_BIT, VEPU_REG_INTERRUPT);
 	vepu_write(vpu, 0, VEPU_REG_ENCODE_START);
 	vepu_write(vpu, 0, VEPU_REG_AXI_CTRL);
+	/* Only the interrupt handler writes this register: enable the interrupt again. */
+	vepu_write(vpu, 0, VEPU_REG_INTERRUPT);
 }
 
 /*

-- 
2.55.0



