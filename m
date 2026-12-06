Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1FEFC606A32F
	for <linux-arm-kernel@archiver.kernel.org>; Sun,  6 Dec 2026 01:18:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=flDVJIq3;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gt8+ZlRa
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Content-Transfer-Encoding:Cc:To:In-Reply-To:References:Message-Id:
	Content-Type:MIME-Version:Subject:Date:From:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=mXuBvPqefWEodQyP3aXP9wk4qJ3K/LSrjiL9VG5GYGo=; b=flDVJIq33NbwtT3jsEaFew5QUj
	USNk5XyUJOJIjffaQWqPiwrAXnoevZJRWLQE9EEHEu51NxiCq84QHo+HyPazuw5kYZtw1O1F/ai37
	tlQ1526yMdFeKPUgQdXWNypsO1NlYKvl6Qftb0LkVgwMY/jPHH4TyqlUJCpnjo5G7Qp2sLMNEJYPu
	ToUnoGTUA88ESFSjG+v56/zEdmRGPja71SSlQPHWq/L7mIQ7MSFg2kMKRxV2gNipr8skDLiIOftyd
	Y9MEkItWKhSyY0BUXvkzqOMaZr+W3pNAhAPZV1GUsjQJ8Q20wzPS8iUG8PccrugNT4e1Asva/edpm
	R0wh3Uew==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xa0t1-000000034dM-0hn0;
	Sun, 06 Dec 2026 01:17:55 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xa0sz-000000034cG-1REs;
	Sun, 06 Dec 2026 01:17:53 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 109B440C13;
	Sun,  6 Dec 2026 01:17:53 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796519872;
	b=Xy7E87gQxaWDINiXMMGn95GsxKpmM1TLNL9vvYaQP2mc/XAFkxIcDYOPrIv15IYNF2UZ
	 KJGMyoQgUz+9M4K/VdYyXb3jCepHU5VyLGg/iKPZl6Zn1zf8Ra9IMHpSVR1IKxyQHVDAn
	 HZwfItz/kk6fXmQXyLJ9aE0BsVzgdAsv0dP8Cu1wZoxw8YMljGpzz36xJdeGUaxORRBql
	 ZnL+k5rnXjf+nTENmWuCB7b2x6Gas3y/lP/U9Ty0PUzv/5G8jG2Sm7t0OYYY+//gzR2IJ
	 aHg7Nfi13ud81uTmRlIW8jNZY5m4X5r6fF5Dy56H0Tx1FmqOQ6drMkazmR5TFw0Kw/A==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796519872;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=mXuBvPqefWEodQyP3aXP9wk4qJ3K/LSrjiL9VG5GYGo=;
	b=G7MBiJ8vYJj4wf3km/Ryudm1Y4dZSkZKo31oX49zu+blw1c4umzdPtRMpPz5BhajrGYw
	 yDoOvd36dIxDvcYQOArg305UAz5QSLRXJIhJtRVtJH14FU0E87SU86n4sAM76Z/2Jq8VX
	 fO6IXl1/k3u+bQ8C+UTTMyzwhHtdz8pAj8ifwEO1jbcDr9xs1jmTeUUAXviIyxPyk6k+s
	 lergQUo1w5zSf9FKZczHT0Apt4q0w9lKMXdHg/4SvijbCnLhoxpSZS1hYo2RGu4O3iLyK
	 2YaTJgFxp2EawPEl6rqEyXUs/4gIHeIHF9yl8Rc5U04zsMog/J/GwieGoCTkR9ofYSQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 635E41F00A10;
	Sun,  6 Dec 2026 01:17:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796519872;
	bh=mXuBvPqefWEodQyP3aXP9wk4qJ3K/LSrjiL9VG5GYGo=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=gt8+ZlRaCL+FIKSXhzCca+WK1mj/8SrNnBZ55pJbg+NazobOXuKXUaG8VxS4v0Jjw
	 RmYYFkqZm1AdTNeJZ6ZHoXRgW+be3kIOOtrbUq8AJf17EUQ9XefMbeLrq5ameXAjLa
	 4D7regY2/dMvURlZIBFz6nZsG8QqjLxsq3Yuj9jFBqdk1wIzDoGFrVLjV0jv/uZ4ZC
	 /40YAe4fRp+Lmcjuim8tHr/6z68ZN+ZkzPo0wN+8ZoeQhbbm45tnRxI1MfaBDIuNiX
	 hpIkTxzb50GvQcSaCQk3bGXlMHZkTAMoZTQebw7U8ThIH0n2kaMXEkxRTs1lCS/Kz8
	 Wxs9qyCTlBlTA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id DEF505054C;
	Sun,  6 Dec 2026 01:17:51 +0000 (UTC)
From: Arun Iyengar via B4 Relay <devnull+aiyengar1990.gmail.com@kernel.org>
Date: Sun, 06 Dec 2026 01:17:53 +0000
Subject: [PATCH v3 3/4] iommu/rockchip: Fix the poll period and timeout of
 FORCE_RESET
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261206-iommu-rockchip-faults-v3-3-c74f38a3b6eb@gmail.com>
References: <20261206-iommu-rockchip-faults-v3-0-c74f38a3b6eb@gmail.com>
In-Reply-To: <20261206-iommu-rockchip-faults-v3-0-c74f38a3b6eb@gmail.com>
To: "Joerg Roedel (AMD)" <joro@8bytes.org>, Will Deacon <will@kernel.org>, 
 Robin Murphy <robin.murphy@arm.com>, Heiko Stuebner <heiko@sntech.de>, 
 Jeffy Chen <jeffy.chen@rock-chips.com>, Tomasz Figa <tfiga@chromium.org>
Cc: Simon Xue <xxm@rock-chips.com>, iommu@lists.linux.dev, 
 linux-arm-kernel@lists.infradead.org, linux-rockchip@lists.infradead.org, 
 linux-kernel@vger.kernel.org, Arun Iyengar <aiyengar1990@gmail.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796519871; l=1162;
 i=aiyengar1990@gmail.com; s=20261110; h=from:subject:message-id;
 bh=izg6rAapDsHycd81j4IgMl9rWUUw69SA11tsZU+uC48=;
 b=foyEVcuoc1pqq8gKDj8uqTWaCL0Kcke2UhpxdTilwHgD7sN/j3jEGv6AbmFJdn2N33P4Nqf9Y
 btiKnA2ZDkzCVlXctJaNpZWqXnZR4Dpb3ehw4EU3btTuPCoyboy/TYW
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

rk_iommu_force_reset() passes the 100 ms timeout as the poll period and
the 1 ms poll timeout as the timeout. A reset that is not done at the
first read sleeps 25-100 ms, reads once more and gives up.

Poll every RK_MMU_POLL_PERIOD_US for up to RK_MMU_FORCE_RESET_TIMEOUT_US.

Fixes: 0416bf6479ac ("iommu/rockchip: Use iopoll helpers to wait for hardware")
Signed-off-by: Arun Iyengar <aiyengar1990@gmail.com>
---
 drivers/iommu/rockchip-iommu.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/drivers/iommu/rockchip-iommu.c b/drivers/iommu/rockchip-iommu.c
index 1dc4fb8fb476..b54603d294b5 100644
--- a/drivers/iommu/rockchip-iommu.c
+++ b/drivers/iommu/rockchip-iommu.c
@@ -536,8 +536,8 @@ static int rk_iommu_force_reset(struct rk_iommu *iommu)
 	rk_iommu_command(iommu, RK_MMU_CMD_FORCE_RESET);
 
 	ret = readx_poll_timeout(rk_iommu_is_reset_done, iommu, val,
-				 val, RK_MMU_FORCE_RESET_TIMEOUT_US,
-				 RK_MMU_POLL_TIMEOUT_US);
+				 val, RK_MMU_POLL_PERIOD_US,
+				 RK_MMU_FORCE_RESET_TIMEOUT_US);
 	if (ret) {
 		dev_err(iommu->dev, "FORCE_RESET command timed out\n");
 		return ret;

-- 
2.55.0



