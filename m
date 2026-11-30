Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4DB81606A325
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 30 Nov 2026 13:03:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Jde5PeK6;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ao8xetEA
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Content-Transfer-Encoding:Cc:To:In-Reply-To:References:Message-Id:
	Content-Type:MIME-Version:Subject:Date:From:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=OIa3kJGkvhPMsR6IQDn6G87ibyrJ00a30U7aWLthDoU=; b=Jde5PeK6CNRZW15jkIk2IlzBlX
	79m1xjoR4Dg+9h9Irvb/5LhSj1RbuebI0cwDt2m30PR75REX2CGqQwLtelMHbbeaOTBGQZqHEAPQS
	pSyiRu8O3e09GyOEbDwZbq0uhZPTnqO4g6dAOaSYD2GLT5LvRis7YQsvATspaZbwziFecbfwFAYuz
	PCAj/FNbvKCkn44m9IM7KEFCXdBJwISNXN6nBnDSRcCE7RCpNTcAyEDdp+YYbUl0xUvEOvpjgj9g2
	APGdy4BblpN4RaI02XBUgOzoKDaRdTV6AfPXRJHXnmi6GrfmiVzeYRkk8Fh3VjT/Ol5yEElftuoeK
	O1O75yKw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xY12r-00000004br0-19wo;
	Mon, 30 Nov 2026 13:03:49 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xY12P-00000004bkH-26Ut
	for linux-arm-kernel@lists.infradead.org;
	Mon, 30 Nov 2026 13:03:21 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 451394196A;
	Mon, 30 Nov 2026 13:03:21 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796043801;
	b=PzLlgT39Ro/55xhIysmtJr8Hu8H0DjCmQ85cEzrho1lMBETDgfkLdNVrdMHSsEq891I+
	 pzzpaZ4nfiF4OTC7DwZutKpCGRHcyfta6qnqtBaoqSrldE6wYkjZhQI4eLqmN9oRih/B5
	 n+xreez2qlgHgJJNSUzmHGfNaHaR/5koB1oqS8ahr6EdpsMtoMskxQCTtcEp5rqTzG1m0
	 U+H9y3TuRDUnw8fSi/CP8XO2pzuHitFIX0fKa4+xDWuTddDAGqYpWV2Upe2q8QC5YwDiG
	 szNVYDItTbGJNCgcFhX6ygk6W2vOjOyUjpRio52pTOn+HaRe1gZHfZDIiwUOJ1Q7jqw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796043801;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=OIa3kJGkvhPMsR6IQDn6G87ibyrJ00a30U7aWLthDoU=;
	b=W1ARRgBga9zJ8OYIKUTiMhOa+cxRHJxgSiu4JMXsmGpT9EHSkRUg5n3ZQDTCg4UhnPd/
	 DyG74hfIYRSo0Xy1mw6opnGoDFQn/oB+1KiGhP7mnysHFJDel3HOzdsfmlYHdreyZjpF+
	 8/vDbjR7sfpWrFSJ5SEia93eAS3qtXOfoC6MimyZ5f+BW/3lNrheqTF+B7amNGq0/Dsr3
	 q3UpJOZQNmHfR9Vlxe6s9Pg3sSAciDvrxW1MWtIG1zIi828GUNUAU3wcUs/i8QlUQJOIy
	 3ik7pjC1rV4We2b2up1EJSdWhGtGzOD/SoGsBJZ/kIpgks1a8dyx67c02HGsYblqAUQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 7E0F81F0089B;
	Mon, 30 Nov 2026 13:03:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796043801;
	bh=OIa3kJGkvhPMsR6IQDn6G87ibyrJ00a30U7aWLthDoU=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=ao8xetEAt4/dtFCwQTWpDNmd5EVBEqsDZ5nRwwA89keBlbMd4wxjRxNkuSvvFR5UQ
	 ehOn0g3OAvtPfaLlxeIJDYIWyoTH1cvB1YwEagZCecvOJMSK6uazryssWoJOQyABuD
	 BdfVBACAOjqpOwXz8dRM8G67xyP1E5yEoVfQS5UF3gJRPG3/Nbe8qCFLiYaWgyyMUQ
	 FlATIPbopQfiTEh12F5Jff8ldUaW0C7+/0mQkJScE7+MGIojsgPfQNLFpIgh2IouuE
	 L9N0CQymmEJbre9Z0SDFczlQp75N3Qy77qxCX8uDAyuoEL4LW4EZtXrD/Rd5FHcaAV
	 wzF/ICRib7kEA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 0A7FD4E874;
	Mon, 30 Nov 2026 13:03:07 +0000 (UTC)
From: Shigeaki Asai via B4 Relay <devnull+y-asai.0816.docomonet.jp@kernel.org>
Date: Mon, 30 Nov 2026 22:02:32 +0900
Subject: [PATCH 1/7] media: s5p-mfc: clear the EOS flag when a buffer is
 queued
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261130-s5p-mfc-seek-v1-1-6787e278c1d1@docomonet.jp>
References: <20261130-s5p-mfc-seek-v1-0-6787e278c1d1@docomonet.jp>
In-Reply-To: <20261130-s5p-mfc-seek-v1-0-6787e278c1d1@docomonet.jp>
To: Marek Szyprowski <m.szyprowski@samsung.com>, 
 Andrzej Hajda <andrzej.hajda@intel.com>, 
 Mauro Carvalho Chehab <mchehab@kernel.org>, 
 Kyngmin Park <kyungmin.park@samsung.com>, 
 Kamil Debski <k.debski@samsung.com>, Philipp Zabel <p.zabel@pengutronix.de>
Cc: linux-arm-kernel@lists.infradead.org, linux-media@vger.kernel.org, 
 linux-kernel@vger.kernel.org, Shigeaki Asai <y-asai.0816@docomonet.jp>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796043786; l=2288;
 i=y-asai.0816@docomonet.jp; s=20261004; h=from:subject:message-id;
 bh=xCpX/ncMpwYuRJ7jpZDiQpvipJkhphneSY4u7ib6g2g=;
 b=JwY6PP6+m+RlibWLy93qqXshKOeT1wpvEX0oHs3iYziQ4IASMraWUljH7wxHtI5m9wkgVuEdo
 /BGaNE3DWd4A3R/IrXvG0HpDJJMjmZKUWY0Nv6QioZdyms9Lre01xWj
X-Developer-Key: i=y-asai.0816@docomonet.jp; a=ed25519;
 pk=jkd95ViSn8i/X3oPMHYG1A8mae8IOwOKGE64kzLqC5c=
X-Endpoint-Received: by B4 Relay for y-asai.0816@docomonet.jp/20261004 with
 auth_id=1110
X-Original-From: Shigeaki Asai <y-asai.0816@docomonet.jp>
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
Reply-To: y-asai.0816@docomonet.jp
Sender: "linux-arm-kernel" <linux-arm-kernel-bounces@lists.infradead.org>
X-Spam-Status: No, score=-18.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Shigeaki Asai <y-asai.0816@docomonet.jp>

V4L2_DEC_CMD_STOP marks the last queued source buffer with
MFC_BUF_FLAG_EOS. The flag is kept in the per-index buffer state and is
never cleared, so it is still set when the application queues the same
buffer index again after the drain. Decoding then stops (the context
enters the FINISHING state) every time that buffer is used, for example
after a seek in Kodi, which drains the decoder first.

The same applies to the destination buffers, which are marked with
MFC_BUF_FLAG_EOS when all frames are extracted.

Clear MFC_BUF_FLAG_EOS together with MFC_BUF_FLAG_USED when a buffer is
queued.

Tested on an ODROID-XU4 (Exynos5422) with Kodi/FFmpeg on a 7.3.4
kernel (LibreELEC).

The problem was investigated and this patch was prepared with the help
of Claude (AI).

Fixes: a34026e75bd1 ("[media] s5p-mfc: Add support for EOS command and EOS event in video decoder")
Fixes: 4d0b0ed63660 ("[media] s5p-mfc: use MFC_BUF_FLAG_EOS to identify last buffers in decoder capture queue")
Signed-off-by: Shigeaki Asai <y-asai.0816@docomonet.jp>
---
 drivers/media/platform/samsung/s5p-mfc/s5p_mfc_dec.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/drivers/media/platform/samsung/s5p-mfc/s5p_mfc_dec.c b/drivers/media/platform/samsung/s5p-mfc/s5p_mfc_dec.c
index afd28beabfde..1b6ea99bd415 100644
--- a/drivers/media/platform/samsung/s5p-mfc/s5p_mfc_dec.c
+++ b/drivers/media/platform/samsung/s5p-mfc/s5p_mfc_dec.c
@@ -1137,14 +1137,14 @@ static void s5p_mfc_buf_queue(struct vb2_buffer *vb)
 
 	if (vq->type == V4L2_BUF_TYPE_VIDEO_OUTPUT_MPLANE) {
 		mfc_buf = &ctx->src_bufs[vb->index];
-		mfc_buf->flags &= ~MFC_BUF_FLAG_USED;
+		mfc_buf->flags &= ~(MFC_BUF_FLAG_USED | MFC_BUF_FLAG_EOS);
 		spin_lock_irqsave(&dev->irqlock, flags);
 		list_add_tail(&mfc_buf->list, &ctx->src_queue);
 		ctx->src_queue_cnt++;
 		spin_unlock_irqrestore(&dev->irqlock, flags);
 	} else if (vq->type == V4L2_BUF_TYPE_VIDEO_CAPTURE_MPLANE) {
 		mfc_buf = &ctx->dst_bufs[vb->index];
-		mfc_buf->flags &= ~MFC_BUF_FLAG_USED;
+		mfc_buf->flags &= ~(MFC_BUF_FLAG_USED | MFC_BUF_FLAG_EOS);
 		/* Mark destination as available for use by MFC */
 		spin_lock_irqsave(&dev->irqlock, flags);
 		set_bit(vb->index, &ctx->dec_dst_flag);

-- 
2.43.0



