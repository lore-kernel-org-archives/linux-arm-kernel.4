Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 96218606A32A
	for <linux-arm-kernel@archiver.kernel.org>; Sat, 26 Dec 2026 11:48:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Jr5AcchJ;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Lfl/qrpv
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Content-Transfer-Encoding:Cc:To:In-Reply-To:References:Message-Id:
	Content-Type:MIME-Version:Subject:Date:From:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=w5G1pNmDsIHIyss5inFHoi3SsqH0Qyuy2oN+eOcvzJw=; b=Jr5AcchJ1lfRMR4PMrpBvtBmPW
	+U0evdpkv/XaelXuCbJiL7EYhd//1p+j/74bJxxG404KHjge6rO/6jiETvzsNl4wfGhEkWVsBg518
	h9sSYG1NJCbKcHq7sa7oJ/foTjXakD4Wvw9MvsX0DMuYteLtje+PACvNb2KCG4yViXeQOHM5IxbDE
	XUk+1Wr2S4vgmlV5vr7ve4AN7WTu25u7dZf6R5e+3sPu15DIUtQyOg0gZZEGIj7I3Eh0Pc7e/2qhW
	aUD8fnytgsmAZamtMXvNcwF4P3zwlVWPEmb3hoMUkWowd0al9oFRLgKWtxWCxCQSs5LOR35wc7wDd
	xbtjMP4g==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xhQGP-0000000HO6d-2Q5H;
	Sat, 26 Dec 2026 11:48:41 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xhQGF-0000000HO1s-2XKd
	for linux-arm-kernel@lists.infradead.org;
	Sat, 26 Dec 2026 11:48:31 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 5FA6341429;
	Sat, 26 Dec 2026 11:48:31 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798285711;
	b=uQ8sDb76AtMkt57m/a6tYa/xj7qPkfw9nWomTl7PUig1BVyzfjZo1tP2+BK8o84OiY31
	 ZAhuiIMV7z57/zd6lpggstpzfv3LXTnZtjNfop23xNcVQP8+XbgOCDbjUe8AWPdrZYdK4
	 ugGzQZ7CJ9DaR7KnCRGNh+jAYUzHU6gbDG6PA70ZKNUoBnvHGNiwb6Wo/wAAi65UOu5em
	 c8RWS9Y0rFm7JUGGtWTqDfcLs4bR1trew7slExDFjX5n70Qa+UPpIidN8j1UEmpGZTx4C
	 tlWq6oSp2t+ued3Vf7sCvWJ8ayz3Ac6hR8gjuzrVDnoTrGdA0EmAZqkDmO+4knwDkJg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798285711;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=w5G1pNmDsIHIyss5inFHoi3SsqH0Qyuy2oN+eOcvzJw=;
	b=A+rqSvr27t+RzasqTzUttKkTiiR7UdLCZV3IcIfrDKF92Lu1udKFYK9a/W1tl8EQM+sK
	 UqzEEtSsK9cj8FAH9O1QdMLq9uR8aCryYDbaisvxNU61HTOm82w3rSgtf5/V0xXRtrc7a
	 VmzgC3LVEFeyLA4qBfnLOVsBmJ8V2ycn4/dX3GqvAST9J5Mf3Oi9frI0FLBCJ4yQzsKU7
	 fSpddfpterPFAJMpapK6o+KwMil9dEFW+vEd6E3WthduJO5ZXO1YyTSAXOE6eYb3jZICB
	 gqu47xfPqRz7OrLUtQ79vBRl+0a6z+eUtcALINm3udtzyLAb0Vzgkfi90xVFfDgfzwA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id BDD3B1F000D9;
	Sat, 26 Dec 2026 11:48:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798285711;
	bh=w5G1pNmDsIHIyss5inFHoi3SsqH0Qyuy2oN+eOcvzJw=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=Lfl/qrpvV+VvocortsmBElYcmY+cLmFK4+Mz3buQ26PKuj+1BCIYt6lW3MRcGE/HX
	 1SYEaskY8+CPG5RoaU3mjxHKzF1QHMzt4yda2t6rw65JtIiQLeH0fiDRAyl4nrSmXQ
	 6ACkzW4MKCS4LMxRh+xVz4/rKxAy4orPvBw+vo1n3DHJoFO/8CnGG/Fig0/1rrY4QU
	 3E3IMh9bpa29y3JK/GKimuzZf4w6bncfOwMaynaG80CjXhWdntuAUUWSabZfSprCoj
	 1N0ONiBokdOut18ZmLttNItAxZLkUe2cBzAPz0zHVN9NkF32Gpw2awLs9YX1IpPRI/
	 1Q+MtBE9rRbsA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 4A9E957C3B;
	Sat, 26 Dec 2026 11:48:30 +0000 (UTC)
From: Jiang Tianyou via B4 Relay <devnull+jiangtianyou189.gmail.com@kernel.org>
Date: Sat, 26 Dec 2026 11:48:29 +0000
Subject: [PATCH 1/2] drm/exynos: dpi: Fix OF node refcount leak for
 panel_node
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261226-drm-exynos-dpi-lifecycle-v1-1-caa6323f5202@gmail.com>
References: <20261226-drm-exynos-dpi-lifecycle-v1-0-caa6323f5202@gmail.com>
In-Reply-To: <20261226-drm-exynos-dpi-lifecycle-v1-0-caa6323f5202@gmail.com>
To: sw0312.kim@samsung.com, krzk@kernel.org, inki.dae@samsung.com, 
 airlied@gmail.com, simona@ffwll.ch, alim.akhtar@samsung.com
Cc: dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, linux-samsung-soc@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798285709; l=1334;
 i=jiangtianyou189@gmail.com; s=default; h=from:subject:message-id;
 bh=XeLUVUO81gUa5OOJWm26R34jZM8TRIVvnImuWv+Dr6Y=;
 b=LWrLJEehFiVW9z4QYZVET+QD81kV80cpj/LRKPptIPD3LIVkdn0TPoPDEOyOarRMLQY6pBadv
 IpQv9Qe233KB2tBcOemUmymLLB4odxrTnC7v3Nz9EGLJN/HxyNzb3hy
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

exynos_dpi_parse_dt() acquires a reference to ctx->panel_node via
of_graph_get_remote_node(), but exynos_dpi_probe() never drops it on
any path: parse errors (-ENOMEM or of_get_videomode() failure),
of_drm_find_panel() errors (including -EPROBE_DEFER), display-timings
with a remote panel node, or normal probe success.

ctx->panel_node is never used after of_drm_find_panel(). Call
of_node_put(ctx->panel_node) on the parse-error path and immediately
after of_drm_find_panel(), clearing the pointer to NULL.

Signed-off-by: Jiang Tianyou <jiangtianyou189@gmail.com>
---
 drivers/gpu/drm/exynos/exynos_drm_dpi.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/drivers/gpu/drm/exynos/exynos_drm_dpi.c b/drivers/gpu/drm/exynos/exynos_drm_dpi.c
index 53b012a..a489322 100644
--- a/drivers/gpu/drm/exynos/exynos_drm_dpi.c
+++ b/drivers/gpu/drm/exynos/exynos_drm_dpi.c
@@ -235,12 +235,15 @@ struct drm_encoder *exynos_dpi_probe(struct device *dev)
 
 	ret = exynos_dpi_parse_dt(ctx);
 	if (ret < 0) {
+		of_node_put(ctx->panel_node);
 		devm_kfree(dev, ctx);
 		return NULL;
 	}
 
 	if (ctx->panel_node) {
 		ctx->panel = of_drm_find_panel(ctx->panel_node);
+		of_node_put(ctx->panel_node);
+		ctx->panel_node = NULL;
 		if (IS_ERR(ctx->panel))
 			return ERR_CAST(ctx->panel);
 	}

-- 
2.98.0



