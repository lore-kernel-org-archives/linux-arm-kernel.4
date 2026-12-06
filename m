Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 86B91606A334
	for <linux-arm-kernel@archiver.kernel.org>; Sun,  6 Dec 2026 05:58:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=n4pVbLFQ;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dg7QJyPe
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Content-Transfer-Encoding:Cc:To:In-Reply-To:References:Message-Id:
	Content-Type:MIME-Version:Subject:Date:From:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=mXW1wewczGT/BPFwqoIqLmcYwudOKcPA0BnU2Yj5JTw=; b=n4pVbLFQc2KmsCps/5THdYZOlB
	oFSLuQiHTPFtHudEqFTaN5I18hmu1ksrb/yLgzLfuB5fgj4srHLARCutJ6q/GLmD4k1bG21qsX/E+
	FVK18/yMT9W3bb/ybpw/rlvlX6VLV3ocn7mBWBwQvaKGqWODPx7MrcwLuhp5UIr5PATE3iWdjIQDe
	0VQ0HgL+Bo0SN/0XE3eaA3HsmwxVf+2fOjLo95TjYOWNJukVc7F8IUVN2N1e1PRfi4oKOMAhlblgr
	O3ZwBghJL9dV87At94qKHQfZfJJD+itaQuKBTDRXKX0h+7KJJ1VLxLvWBsLUcSpQO60QX/pn9Ae0W
	RqOPLuQg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xa5Fr-00000003GvF-2qnY;
	Sun, 06 Dec 2026 05:57:47 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xa5Fl-00000003GmD-1E6r;
	Sun, 06 Dec 2026 05:57:41 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 0A74640907;
	Sun,  6 Dec 2026 05:57:41 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796536660;
	b=nuA/ClHN7eLd96+w7aCdvryobNvD0Kzt5E9o9ussc1dNj6uoqkWTEzs2rjh8s3+VLsPs
	 4b8nkZtEEiakTnFle0MNB+pSAIPaQsymPFHhE3q8K6ACjtrUgqF2tE15qzjqTBnTiZitY
	 RgQfc5pneWR3m5LgeY2JAHXjwl5QtnacHgBEaB4PZkM2ac5/TmKt+DsHUJi/txDj8xWY5
	 nf1TGjtV5l4yUd2zHgczKVv9Vo79Crj+ct8qCjHTsvrxtwDnQX++lT15ah2cbgsI3CVyR
	 mLcH1pO4mifSdaONjHPj62rPAQ917E1BusfqafpbxcOVLoWMdrgns4vZP/JIDFXTW+w==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796536660;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=mXW1wewczGT/BPFwqoIqLmcYwudOKcPA0BnU2Yj5JTw=;
	b=0+R+Ax8Dnu9cjdEFqhV64UqZdwmU2X8wrICcoiwH/uVK6QMETavzkBszwMn3Y+nV0g1t
	 OJQ/zgGwJoLxT93OXSOIgy9UKdrfqFSRZBsbNAzQU0hOL1a/RcuuHToFcYZVfLtMtHyLC
	 sMPXpScRxsE1HEKiBUxn0coeGP5+SzX6hTMQX3s6Q1BzvnuRusTnhBVOgmZEkPuP7gxqF
	 zyGERwlhxOrfWIE/go5N8BygC6l9IqgSNtidjsdJA3j1OO8A4ZA7aa6za3HBbUy6ooNRk
	 WHgoWy7EnX1pblTyF0MIbJ/hONsHVdRm2oNHqp2+GLbppC/FAkQ47rxkBfWtJ3rWQow==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id C1D591F00A17;
	Sun,  6 Dec 2026 05:57:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796536660;
	bh=mXW1wewczGT/BPFwqoIqLmcYwudOKcPA0BnU2Yj5JTw=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=dg7QJyPe4Bjkn8AqSRqi8xLhvXkqRoSLdsKHG1/fGpd8bjHr10ffWRxMQhILNc8gO
	 eGEbo3KBn/R11O6zmJjOEx36mWwvgOzubz/OqRlykBxBXlhAQVftIkd8hz7UivPQpx
	 n6MHfPo1xKVqeJtrgu33OArPTIiyJ0Q6UomO6V8iESb4uB2O0/zs5tiVTC/GQepSws
	 HaXYRbEn9z+7lvKD39QqGwJE2iVztf2BDD10ruP1RhR07GBbtdJ8+0rAZfOQdYgBnm
	 TQ0dniZ+6QDjFgqalQqbJevmdrOTKSeoCjq3n9XzUJyqlRwzifvyhFxnfYJyxErza4
	 rR0EERZIvTXvQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id C66C950620;
	Sun,  6 Dec 2026 05:57:38 +0000 (UTC)
From: Arun Iyengar via B4 Relay <devnull+aiyengar1990.gmail.com@kernel.org>
Date: Sun, 06 Dec 2026 05:57:40 +0000
Subject: [PATCH v4 05/18] media: verisilicon: Don't hold the VPU in reset
 after remove
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261206-hantro-robust-v4-5-b99d33a5ec6d@gmail.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796536657; l=2111;
 i=aiyengar1990@gmail.com; s=20261110; h=from:subject:message-id;
 bh=vw61HNLr/JIDPjihzl5fPdOMCuOqD7r+QCdrFifNkw0=;
 b=EOabO5iDK64wrbrmyujXoWHSKMhbIbgSTdA+aeSoFnsoTxw0DydHCDlhuQ/Dt8n+KYqtIG89f
 AH0YeAaVYiQCgeYjtMFRHwAFpPJgMeJ83Su1n81JKWSeASMJlFbwmLf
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

On the RK3588 the AV1 decoder resets include its bus interface resets,
which also reset its IOMMU. On unbind, hantro_remove() asserts them while
the IOMMU is runtime active; when it autosuspends, vsi_iommu_suspend()
writes its registers in reset and the SError panics the system. Hit when
reloading the module.

A runtime suspended VPU has its resets deasserted and its clocks off.
Leave it so on remove and on probe failure instead of asserting the
resets.

Fixes: ea71631b7129 ("media: hantro: add support for reset lines")
Cc: stable@vger.kernel.org
Signed-off-by: Arun Iyengar <aiyengar1990@gmail.com>
---
 drivers/media/platform/verisilicon/hantro_drv.c | 8 +-------
 1 file changed, 1 insertion(+), 7 deletions(-)

diff --git a/drivers/media/platform/verisilicon/hantro_drv.c b/drivers/media/platform/verisilicon/hantro_drv.c
index 40ff60dd098a..a5d0c09a3534 100644
--- a/drivers/media/platform/verisilicon/hantro_drv.c
+++ b/drivers/media/platform/verisilicon/hantro_drv.c
@@ -1224,7 +1224,7 @@ static int hantro_probe(struct platform_device *pdev)
 	ret = clk_bulk_prepare(vpu->variant->num_clocks, vpu->clocks);
 	if (ret) {
 		dev_err(&pdev->dev, "Failed to prepare clocks\n");
-		goto err_pm_disable_assert_reset;
+		goto err_pm_disable;
 	}
 
 	ret = v4l2_device_register(&pdev->dev, &vpu->v4l2_dev);
@@ -1278,11 +1278,6 @@ static int hantro_probe(struct platform_device *pdev)
 	v4l2_device_unregister(&vpu->v4l2_dev);
 err_clk_unprepare:
 	clk_bulk_unprepare(vpu->variant->num_clocks, vpu->clocks);
-err_pm_disable_assert_reset:
-	pm_runtime_dont_use_autosuspend(vpu->dev);
-	pm_runtime_disable(vpu->dev);
-	reset_control_assert(vpu->resets);
-	return ret;
 err_pm_disable:
 	pm_runtime_dont_use_autosuspend(vpu->dev);
 	pm_runtime_disable(vpu->dev);
@@ -1318,7 +1313,6 @@ static void hantro_remove(struct platform_device *pdev)
 	}
 	v4l2_device_unregister(&vpu->v4l2_dev);
 	clk_bulk_unprepare(vpu->variant->num_clocks, vpu->clocks);
-	reset_control_assert(vpu->resets);
 }
 
 static int hantro_runtime_resume(struct device *dev)

-- 
2.55.0



