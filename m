Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0AB2B606A33D
	for <linux-arm-kernel@archiver.kernel.org>; Sat, 26 Dec 2026 11:48:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=izfyAXxC;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gXKaxN/t
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Content-Transfer-Encoding:Cc:To:In-Reply-To:References:Message-Id:
	Content-Type:MIME-Version:Subject:Date:From:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=HW3PkuuWcrUWgpq8f9ikcEx75OjG5O++ovysArFWLl4=; b=izfyAXxCF6UjjtHwx1cKTRfOAJ
	TYzLLQU8P8aUVwDtdfzijarT8ih0RoCYbwEYS2nBHMajGBTT78gRv9DkPv1p11yjueP+nQ8KZVT1I
	SQTvVdQEiUXfmPdW/swDYzQbJ16j8QBDYFxNvYeCqZaYo6vj/AeT+a29YLvh13T4kJhhLVXiBeMKG
	dpRxDEY+pI0S8TOasalMLzZiKbMWTXAU0yow5TFK9G+BV2tEvarJzcxurYnBSXKPRf9SvTseYvwu9
	DkcI0+Doq2bObkZEGP3u+icC2NJoYfBUAslcLwvAA9RZgtCRWJks3QQCQCVYLirVeHlptJkZ7djTj
	LhquM+xw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xhQGO-0000000HO5O-3fFI;
	Sat, 26 Dec 2026 11:48:40 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xhQG6-0000000HNwd-2joa
	for linux-arm-kernel@lists.infradead.org;
	Sat, 26 Dec 2026 11:48:22 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 66AA34368A;
	Sat, 26 Dec 2026 11:48:22 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798285702;
	b=2I/giKxrv6NAct/Kt8J7SphuiERG6eHL9RrMYxI7dhG8egqMeH5w175GHR2gMQ/dUnd1
	 QCmIT7VotVJEIBe5oCv7olh0on7rlXUGRtrGWfOXTceUSfaPOWef+Dpxp3SkBu+d2/d6y
	 uBnIiTOHJkdqZMjdhXGcIadlny5FHTAVzYbuLKDjblOtApCMgPyZNpz4vA1Z5SNSx7iTh
	 JRuHt0ibMVnVl73z08Bg5uIIcOz/7n4fv3Fds8B7C8PdbTNAQCP3kFBwQyVNGK6cm1mr0
	 5bWyjqO/Uf23Q6msrxtRj+PWjYRZdGwF2j82MhK+FDQvwJx2ciitubmyaO6bw7190FQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798285702;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=HW3PkuuWcrUWgpq8f9ikcEx75OjG5O++ovysArFWLl4=;
	b=PXdwWiS7QdG5QRT8z3yw3WqC3tLq77oI+75OUCOtYgfvNdOQcqvfXRSABX4TM+u20EUy
	 F7/dYdwh1/BgtlziyqyKOuAXit+DB8Zr3dXZGwA2lD9XvIEZWnYxc+vHZa7GggrDj+Sb1
	 U45t3rCx8/FPjCp57ACytoVajnfSQW/kWexCSYiwYLkK1qnghvbm78aUVjWEhdQdQljfm
	 iEeQJBmeNX9t42X9ko2fZ1X6qjyeAblzaBS+SbaAykb5a4VTpc/zG6vbz71vU+QzC7aAJ
	 mKn1aTT1FXn23TR7z5to6+OWGMvKe3zvHCXqwIzrbCySt1JkKuvr3zQ+miT3+l/zm9w==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id CB7271F000DD;
	Sat, 26 Dec 2026 11:48:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798285702;
	bh=HW3PkuuWcrUWgpq8f9ikcEx75OjG5O++ovysArFWLl4=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=gXKaxN/tljDO3bnPESBaNu1pZBNRU80wn8nusY2KZSMdqpEliBmtEpavxLkzuf3UZ
	 Q2BqKPcqCkHOvPP8+/GrVX0hMdnttYjpRd4J1o8LnXQHDt+H/0bUdQq3a79rLnI2xO
	 o54evHPYCeOwKbONuMmbcCCRpQrrbInJQ5KqEOfibCZnmQ5DHNBiuLQPlNnOO3I0sP
	 fvSI+lCT5RrI5iklub/N/rx61YL4mrqflJFf9oZ2OKePm87FqVl5Jewroiy3dC32/z
	 M9n1FN1xXQhP6Gd+PnlCOQtXt3bWcD5ojW2Fh+vfGaP6n+R7Jappue8u8PAZYT7iAs
	 Cwr3Smp7z2zPg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 5761957C33;
	Sat, 26 Dec 2026 11:48:21 +0000 (UTC)
From: Jiang Tianyou via B4 Relay <devnull+jiangtianyou189.gmail.com@kernel.org>
Date: Sat, 26 Dec 2026 11:48:21 +0000
Subject: [PATCH 2/2] drm/exynos: fimd: Check exynos_dpi_bind() return value
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261226-drm-exynos-fimd-fixes-v1-2-0926487bf05e@gmail.com>
References: <20261226-drm-exynos-fimd-fixes-v1-0-0926487bf05e@gmail.com>
In-Reply-To: <20261226-drm-exynos-fimd-fixes-v1-0-0926487bf05e@gmail.com>
To: sw0312.kim@samsung.com, krzk@kernel.org, simona@ffwll.ch, 
 airlied@gmail.com, inki.dae@samsung.com, alim.akhtar@samsung.com
Cc: linux-arm-kernel@lists.infradead.org, linux-samsung-soc@vger.kernel.org, 
 linux-kernel@vger.kernel.org, dri-devel@lists.freedesktop.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798285699; l=1373;
 i=jiangtianyou189@gmail.com; s=default; h=from:subject:message-id;
 bh=FKRbk3Q6vrc0EJVpir1wHhISQg04nV/5KNa4wg7XGzg=;
 b=Thzimaa1q9hLAZid184vuwtxUrt+4Y+AlyWe4FMFSPNaYrIvwC3xTEd0uzxcm18DSpdRijA7D
 mZSbcmVWVpxBg/X9jDkNf9nsUdbnS11CNcUIahkzFn+CtfsiWqAue/Y
X-Developer-Key: i=jiangtianyou189@gmail.com; a=ed25519;
 pk=4uLehdKTyYvyZDq7e33C2k5cY7Jo95krjI//yU5NOKo=
X-Endpoint-Received: by B4 Relay for jiangtianyou189@gmail.com/default with
 auth_id=1914
X-Original-From: Jiang Tianyou <jiangtianyou189@gmail.com>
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
Reply-To: jiangtianyou189@gmail.com
Sender: "linux-arm-kernel" <linux-arm-kernel-bounces@lists.infradead.org>
X-Spam-Status: No, score=-17.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	FREEMAIL_REPLYTO_END_DIGIT,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Jiang Tianyou <jiangtianyou189@gmail.com>

fimd_bind() ignores the return value of exynos_dpi_bind(), allowing
bind to succeed with an uninitialized or connector-less encoder when
drm_encoder_init(), exynos_drm_set_possible_crtcs(), or
exynos_dpi_create_connector() fails.

Propagate the error from exynos_dpi_bind(). Do not call
exynos_dpi_remove() on error here because ctx->panel's reference is
acquired during fimd_probe() and releasing it during bind failure would
leave a dangling pointer and cause a double-put on rebind; instead,
exynos_drm_bind() cleans up DRM mode objects via
drm_mode_config_cleanup().

Signed-off-by: Jiang Tianyou <jiangtianyou189@gmail.com>
---
 drivers/gpu/drm/exynos/exynos_drm_fimd.c | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/drivers/gpu/drm/exynos/exynos_drm_fimd.c b/drivers/gpu/drm/exynos/exynos_drm_fimd.c
index 1b05dc3..22f6faa 100644
--- a/drivers/gpu/drm/exynos/exynos_drm_fimd.c
+++ b/drivers/gpu/drm/exynos/exynos_drm_fimd.c
@@ -1148,8 +1148,11 @@ static int fimd_bind(struct device *dev, struct device *master, void *data)
 		ctx->crtc->pipe_clk = &ctx->dp_clk;
 	}
 
-	if (ctx->encoder)
-		exynos_dpi_bind(drm_dev, ctx->encoder);
+	if (ctx->encoder) {
+		ret = exynos_dpi_bind(drm_dev, ctx->encoder);
+		if (ret)
+			return ret;
+	}
 
 	if (is_drm_iommu_supported(drm_dev)) {
 		int ret;

-- 
2.98.0



