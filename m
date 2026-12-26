Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 76DE9606A32D
	for <linux-arm-kernel@archiver.kernel.org>; Sat, 26 Dec 2026 11:48:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=vv0iYDpt;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AbOI+sB7
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Content-Transfer-Encoding:Cc:To:In-Reply-To:References:Message-Id:
	Content-Type:MIME-Version:Subject:Date:From:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=j3X9FSj77pEYy2ROr056IpV30scvFs8+Xl9wyR+NzkA=; b=vv0iYDptx04+TFWcsPqZqVK3dU
	Pi/1ioF8zpluaHIKBTqad9uAPDMPhov+kHwKzsKHTmnvy5WDgAWcxCNjZm/uIGCD2lIKEbhMm+Fhb
	JfeTnufjAc4lstnFDIbSz/osje9uWRRumhGv1JSS7ZKT4sN8aONv+DygNk+eEH5ae9/CpTEr6HTji
	lBwPFTjwQF7dpXorbTRvKIxiP8tkp/nh6+rze1mtV5rTB+g4cUHfRzIm+Y8TUs4Y2Z4Vp5g96i9wp
	v4tHCIRcXl1EmtFc9QXgsipEDUDAJWDB3Cgquf2/eTVOqMIHY+7VKKtMDKKrDXWk65Qhsi+QBkG08
	319gRXjQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xhQFr-0000000HNjh-1rFO;
	Sat, 26 Dec 2026 11:48:07 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xhQFo-0000000HNhS-1Vea
	for linux-arm-kernel@lists.infradead.org;
	Sat, 26 Dec 2026 11:48:05 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 508F261188;
	Sat, 26 Dec 2026 11:48:03 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798285683;
	b=zetjz7quclyI/xVtPDjYTqnkeLFKtVcEkxT/sZfm5Hvud2UdTUEMCAEfkLK4BzKRnKsp
	 sfpUFh7IuC8rw2HgdE7VRII3mjdtlbPTIsmOkE1iRyqt9iD2uiPQLiBorNDxkZyqfg9wg
	 s+pCbqZT+Yw1QzF7NATwfrISin1Mnx0gBzjCAm6hSYOUcz88jE+8OTvN7k8vEoG0Dc6hT
	 vRka7W0fj8PZFpLP2/WrjgoixlRBn0huv8rcevhYKY8uiCZYhTxa4FxWp3QSQvIPZ7WeF
	 Uyg5ww/cZBON/aGZJlDV0sA+/w7XnsCZ5ygsB+bNtXyufXIJa6X8WHEHvDfxwnmfXbA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798285683;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=j3X9FSj77pEYy2ROr056IpV30scvFs8+Xl9wyR+NzkA=;
	b=0b4tBWZTvoULSP0wChOGZrQNKpOfGtPyn9vDmXTQ9qQNgNT8ulcVybujclOX5TvVYjKi
	 S7Dd7cXHp/guPvdytd9W6G2pe1ANB4gP20rKfVHxWl8KVEicv1tzqtvtEbZRCV+61o+tH
	 V7TGc9GcEK8M9rljYCLuHwHXpVds8Kv39pBmsjB4Oujv6tEr21loHe9/mRIaHjaJJRkAm
	 /k62wB8dlfscYgm3VKGRf6C23LSkjYuakEkFRSsq0G0g7b0IMW8jY3a0dOH4rFU9wPhmq
	 hYam7R6eU5BLcybLdNJw3ya4IoR2JoBhH9oSzmVQOLL8fOY5vCZBgbSPcOoSLbmYOkw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 858D51F008B3;
	Sat, 26 Dec 2026 11:48:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798285683;
	bh=j3X9FSj77pEYy2ROr056IpV30scvFs8+Xl9wyR+NzkA=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=AbOI+sB7+0KhviYODTh56QjzAyEIs0W/41whTMlsBok789TNKa70VWAq7FUH5HexU
	 siTO2MqzfzqEbyfJy6vHjmOtHiEe5tB0T56dHkqtyVv7yxUXpSLZCIpUjZoN1N/lRg
	 1ZPuzBiLL6ayhvXreDrFykbgNqS0p2o9Zq/7gSh+RYtWIHpNIcqua4/il5RnMH8pIc
	 kX55FUBiEcYZSIdj5KHCf54f4V53sOB5nVxzCuFGuMHn6eOcit4yAujTb6JQTH+P0k
	 GzncxJzoaktpecvWYIQ1i3EZno+9pitpu37W748h9neNh1qQD1J9bDYvbyTsnZCNJx
	 4NQ6aV8/xnC/g==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 1246D57C25;
	Sat, 26 Dec 2026 11:48:02 +0000 (UTC)
From: Jiang Tianyou via B4 Relay <devnull+jiangtianyou189.gmail.com@kernel.org>
Date: Sat, 26 Dec 2026 11:48:01 +0000
Subject: [PATCH 2/3] drm/exynos: decon7: Check exynos_dpi_bind() return and
 fix cleanup
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261226-drm-exynos-decon7-fixes-v1-2-96addf831c89@gmail.com>
References: <20261226-drm-exynos-decon7-fixes-v1-0-96addf831c89@gmail.com>
In-Reply-To: <20261226-drm-exynos-decon7-fixes-v1-0-96addf831c89@gmail.com>
To: sw0312.kim@samsung.com, alim.akhtar@samsung.com, inki.dae@samsung.com, 
 airlied@gmail.com, krzk@kernel.org, simona@ffwll.ch
Cc: dri-devel@lists.freedesktop.org, linux-samsung-soc@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798285679; l=1487;
 i=jiangtianyou189@gmail.com; s=default; h=from:subject:message-id;
 bh=FeVxXauiUjP/Kk1ID9UwVDsD9wCQU+GT64yqxsOI68Q=;
 b=TcyBN9ltOV/5vqC/lilGiLSDS/H6KoMCLq3hAEhkrxSRUYF0gXgD+J8cI9hFcjrFvPqkzECsT
 N305CLumW42Ao9hCKyNXCp3n423O6X/4UYkiFDjj53jV25Dc5YYiLqY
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

decon_bind() ignores the return value of exynos_dpi_bind() and returns
early without calling decon_ctx_remove(ctx) when exynos_plane_init()
fails, unlike the exynos_drm_crtc_create() failure path immediately
below.

Propagate errors from exynos_dpi_bind() and call decon_ctx_remove(ctx)
on both failure paths so driver context resources are cleaned up
consistently.

Signed-off-by: Jiang Tianyou <jiangtianyou189@gmail.com>
---
 drivers/gpu/drm/exynos/exynos7_drm_decon.c | 13 ++++++++++---
 1 file changed, 10 insertions(+), 3 deletions(-)

diff --git a/drivers/gpu/drm/exynos/exynos7_drm_decon.c b/drivers/gpu/drm/exynos/exynos7_drm_decon.c
index fade2d6..7f0214e 100644
--- a/drivers/gpu/drm/exynos/exynos7_drm_decon.c
+++ b/drivers/gpu/drm/exynos/exynos7_drm_decon.c
@@ -642,8 +642,10 @@ static int decon_bind(struct device *dev, struct device *master, void *data)
 
 		ret = exynos_plane_init(drm_dev, &ctx->planes[i], i,
 					&ctx->configs[i]);
-		if (ret)
+		if (ret) {
+			decon_ctx_remove(ctx);
 			return ret;
+		}
 	}
 
 	exynos_plane = &ctx->planes[DEFAULT_WIN];
@@ -654,8 +656,13 @@ static int decon_bind(struct device *dev, struct device *master, void *data)
 		return PTR_ERR(ctx->crtc);
 	}
 
-	if (ctx->encoder)
-		exynos_dpi_bind(drm_dev, ctx->encoder);
+	if (ctx->encoder) {
+		ret = exynos_dpi_bind(drm_dev, ctx->encoder);
+		if (ret) {
+			decon_ctx_remove(ctx);
+			return ret;
+		}
+	}
 
 	return 0;
 

-- 
2.98.0



