Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1CD60606A322
	for <linux-arm-kernel@archiver.kernel.org>; Sun,  6 Dec 2026 01:18:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=wr6yytCz;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BRWy6YYo
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Content-Transfer-Encoding:Cc:To:In-Reply-To:References:Message-Id:
	Content-Type:MIME-Version:Subject:Date:From:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=ctTSddonSs0BoosFQwrTjykMnquTcQV4kBea69kWWb4=; b=wr6yytCzzxsoacahm1QOulW73N
	tDyx4y98g3f99pvEJ7vNSe+iRf1ba6LXJM2aarO5/pM6Xckvr43QFa7ClPuLbwjAmUW6ZXxRBZMxl
	pzkc5KHe8BvlJh/mNOLiDys530aZTVhmexlXtj6rhYCcYTGufKy15FEt6WdqTPE/hZsH99OzRnbyD
	8+1JNf7WMQ0cwvCLlM+6H2nx0Cm6BHAXAR05PKISFVyGr+O1UZMm/BKnZz9FQ1b4jhe4BHIfW0rhE
	UxtSk3zxLLmGLrh9RuLU4+g7qI8Z4//QIuIPeDn+zF48kAkLXd/QekxCbmcf2azad9SRoQ+eVpfJP
	H+VeRUZw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xa0t1-000000034dc-2uKT;
	Sun, 06 Dec 2026 01:17:55 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xa0sz-000000034cA-3UOz;
	Sun, 06 Dec 2026 01:17:53 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id CDE9960620;
	Sun,  6 Dec 2026 01:17:52 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796519872;
	b=XpUFZEFRGmZxtlDitrGecW+Ep8ijOb2J8Vq5ziPh0+gxb0azrU/o/aEkgWgoRRzcXydO
	 Kx11Te3RsU6hqZahaUb09Fa9ZjdjbSpUftVf7BISKYbtMNMDjfkSYOfBMEBn0x6MgIplY
	 ySkFufi4yN173ru17XS5Ikj4NoBQ324mvZaakGdni4/6ekRrr8dpPfBIDKp8KypbAiTpO
	 PuckATKfBP4pOYp3Z25NnCxP9PKOKYvYdj95dppxPdl7Y4zAd7CW2RvqYZDgdG3Ry/of7
	 OXRZ9u6tDmhpLR2lOjb+PgxsH+PuZiIyk1aF7z2FxodGGQJvDHyfc1lMs5YOsgF9nKQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796519872;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=ctTSddonSs0BoosFQwrTjykMnquTcQV4kBea69kWWb4=;
	b=KBh6jmcp3n3zD8SbdaSQ0hbzfRnRvsVt7ytUB+pXz2aRERfrbUHYUOY4+PMqaAtasKYy
	 YX2+Tb/YpKqdhPze2YhctIkFA8VjENB94li7LS8goeBwXepfSuAVPk+6BDGjiXxu7Sz5r
	 05koFRfOsdED9WRnSK5PsgQDH/4i2AW3zjXj5KHuNcF4EvCF2GTq26x67fMaEF8kzf7Hx
	 0iLXPea3rin2z9csVwh/R45hiYfr0nsjSttW2UHpkdnMN8ux+EUS0JLW5f0mu6ZTiDdZ1
	 17oP14/KzeA3uTqjKT8S9NFwkyvlnN8GS/NrojxH7o4oSbUpWbs1QVEygsUDkYkhk3Q==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 06C351F00A07;
	Sun,  6 Dec 2026 01:17:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796519872;
	bh=ctTSddonSs0BoosFQwrTjykMnquTcQV4kBea69kWWb4=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=BRWy6YYoyupaWx4oE11zphFcjYSSgzbIr/UFqnGZlI5RZHInW8SE+8BnOkdCra+7/
	 klwYd3NQ3MvxqovJBfhIcjJW8KRJwK6ExB17maI9wPS4BewLMKTshAkV/dbsT4cHrW
	 h15QXl8BMMgmxqGLQH83hJCS5/WVz0Mh0kCGj04VeawvM9gCTVQ0yAC/2/e1dHeq4x
	 ASTK6Y2kDix5K9PBq3PLX36xPm2hkxwY3l3Z5cIymSwpUu9fFxmMWRwVPXBEE7B67Z
	 ooHmeMjTSqZlD9DFqgNHuaNF0DrjhsRc7XTDI+cVGkARHobIeKzq3JBf00kqjeuupy
	 mEs0LG5dk3jJw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 8798050544;
	Sun,  6 Dec 2026 01:17:51 +0000 (UTC)
From: Arun Iyengar via B4 Relay <devnull+aiyengar1990.gmail.com@kernel.org>
Date: Sun, 06 Dec 2026 01:17:51 +0000
Subject: [PATCH v3 1/4] iommu/rockchip: Fail probe if an MMU bank cannot be
 mapped
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261206-iommu-rockchip-faults-v3-1-c74f38a3b6eb@gmail.com>
References: <20261206-iommu-rockchip-faults-v3-0-c74f38a3b6eb@gmail.com>
In-Reply-To: <20261206-iommu-rockchip-faults-v3-0-c74f38a3b6eb@gmail.com>
To: "Joerg Roedel (AMD)" <joro@8bytes.org>, Will Deacon <will@kernel.org>, 
 Robin Murphy <robin.murphy@arm.com>, Heiko Stuebner <heiko@sntech.de>, 
 Jeffy Chen <jeffy.chen@rock-chips.com>, Tomasz Figa <tfiga@chromium.org>
Cc: Simon Xue <xxm@rock-chips.com>, iommu@lists.linux.dev, 
 linux-arm-kernel@lists.infradead.org, linux-rockchip@lists.infradead.org, 
 linux-kernel@vger.kernel.org, Arun Iyengar <aiyengar1990@gmail.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796519871; l=1063;
 i=aiyengar1990@gmail.com; s=20261110; h=from:subject:message-id;
 bh=B1piyHF0Y3cAOPBuA2H/nMbUGdu+RaHgAOaYnKdddyM=;
 b=woH/XLkIszwCrjjVD8aSQHKR2sThbefR9RB0HpeJJc/wJ4M8A1sY0Uqo9aonHVbhOrcd8oli2
 5le6GhTfU3nCGTJtSzG3grXtyElq2f8OaQUYNdj6l8zjCIgBW8ZBtQ6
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

If a bank other than the last fails to map, its ERR_PTR stays in
bases[] below num_mmu, and the first attach or interrupt reads a
register through it and oopses. If the last bank fails, the IOMMU
runs without it. Fail probe in both cases.

No IOMMU node in the mainline Rockchip DTs has a reg that overlaps
another node.

Fixes: cd6438c5f844 ("iommu/rockchip: Reconstruct to support multi slaves")
Signed-off-by: Arun Iyengar <aiyengar1990@gmail.com>
---
 drivers/iommu/rockchip-iommu.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/iommu/rockchip-iommu.c b/drivers/iommu/rockchip-iommu.c
index 45d78fca6758..c9e1183daa5f 100644
--- a/drivers/iommu/rockchip-iommu.c
+++ b/drivers/iommu/rockchip-iommu.c
@@ -1266,7 +1266,7 @@ static int rk_iommu_probe(struct platform_device *pdev)
 			continue;
 		iommu->bases[i] = devm_ioremap_resource(&pdev->dev, res);
 		if (IS_ERR(iommu->bases[i]))
-			continue;
+			return PTR_ERR(iommu->bases[i]);
 		iommu->num_mmu++;
 	}
 	if (iommu->num_mmu == 0)

-- 
2.55.0



