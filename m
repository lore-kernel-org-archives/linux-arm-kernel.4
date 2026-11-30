Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2DC6E606A686
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 30 Nov 2026 13:03:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=2AwNTfBK;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=L7IlzidF
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Content-Transfer-Encoding:Cc:To:In-Reply-To:References:Message-Id:
	Content-Type:MIME-Version:Subject:Date:From:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=jN34rmzzV0BSVbvic5FzoS51pn8kS1w7GAs2NjkJ8d0=; b=2AwNTfBK+2z3HAukzK4P8U3HOf
	QLPFLrzc2B1bIdBMXnRjXaaFo3/ONjzN0fMtF6K9gmFgk9ZyQ2HeBvcsSejnGZfXz8xL0xLphgsTU
	BJOLRLc/FPlLOo1gU6qjJoe42ibUv2E2SC61WAhuucqgoHWyeZa8Mq7gnTK4yiLGrloN10Cp0zWNU
	v/j+MCowf5uiwlBNB5jiHFc1SXlQkdyJQTylsXFL0+7ik5IRp2HqWDSrfLtVP7Kf69oj9tHxQGcAm
	65js8f87uT32KgWTzuhnbaj0/oQONmihDYsak5uuj616Wxph3ORx72zMjgsFZ8thA18jF7Sy99P/k
	QT/TmMRQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xY12r-00000004bql-0dfO;
	Mon, 30 Nov 2026 13:03:49 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xY12P-00000004bk9-1xeN
	for linux-arm-kernel@lists.infradead.org;
	Mon, 30 Nov 2026 13:03:21 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 0B5B740BD5;
	Mon, 30 Nov 2026 13:03:21 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796043800;
	b=fQVUuxcaPtlhxQNZfZ/zHDO9tflAB7fqsyFoUOp4UL7WN9zyqbWTTk++5Q8Y9vODa39V
	 z4QxiufU19IrcbgeO6z6rrLatBtzZW1P0OFh/9/LHgoDljoIKNuw6CiM2ADiyQyOTuoQF
	 zXopXBcI/d1Io/7NZFimjhIsbWAO7g1clYvl2CSp+Z8NqHjvBRDVjCEDgXj+H9hD8QE7z
	 aQjULCgnzPtKa+tTN/8fKzC4KByJFnbviJtTi9KKi2HzKOQzZWb5AWnknrpyYpvk4U10l
	 vwaC7ZdT+6nI3o9hVTxJoWSGT5klaHVbh/QHlwWfdq7ZGre4b/1IRVbePwqBb1DMQkg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796043800;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=jN34rmzzV0BSVbvic5FzoS51pn8kS1w7GAs2NjkJ8d0=;
	b=Ar0Vcxr+MClYKQUeNBKW9rFD85uMRpLspsImbb+GTxv15FWvW3bXxdx1xrMCCt04tWMH
	 ncgRLi7aD2o/8BgoFPrFzK4i30fs0avj9q2Nrir3UkogHDn5hWFUp6HJd/MmeiL1pJgiP
	 9L0SPlEadTPn+G+Vz+DRiX5dfEmtj7nrOlxf/RD7Z6cG82wu4Hvhst60S1j+fIoX/iiC6
	 iKISpZ1NYneQ0ahhrjXxZQMOIBp4ZOFExgqTo/5urBn4z+bduakmO6n7RNebQQNDlgvB5
	 kSNH3Slgi2Akd0o0cB2KN3zyLgxX1HdATIfobwRgxtxWPI7ShvDW3aedta6Wh6O596w==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 9F0121F0089C;
	Mon, 30 Nov 2026 13:03:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796043800;
	bh=jN34rmzzV0BSVbvic5FzoS51pn8kS1w7GAs2NjkJ8d0=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=L7IlzidF6lLCXCPYNTknMZjqGLWYp79SgY7ZwianM6WEzRsYHS74EdlOcd2uyeGwu
	 qkPO+SVPAH5YCNi7/HCeMXBT7uEfPOVHzslvew6GfsX29xDmKOV79gMfbKxw61JzYO
	 UTm2agmnhJobBQegzDpxqPP7nDRVtDyUKnAgoqcn3wWTp0IBX25Da/1A+nht99G2EU
	 /Y4o4p6GS0FmGTrQ1DKglwzCFzOLQq7iFoWfPSRLzt2U5Qg40cswqVZ+gvJPNN4kY1
	 +plEFwh/Epnu/8fSkfFSXkr0UzMX2vUxhPvX2s1H0mkI45U+qPxYotjXNszvDTTaPT
	 HS+Xyx/pMjrig==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 2BF754E870;
	Mon, 30 Nov 2026 13:03:07 +0000 (UTC)
From: Shigeaki Asai via B4 Relay <devnull+y-asai.0816.docomonet.jp@kernel.org>
Date: Mon, 30 Nov 2026 22:02:33 +0900
Subject: [PATCH 2/7] media: s5p-mfc: support V4L2_DEC_CMD_START
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261130-s5p-mfc-seek-v1-2-6787e278c1d1@docomonet.jp>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796043786; l=2044;
 i=y-asai.0816@docomonet.jp; s=20261004; h=from:subject:message-id;
 bh=wjptus0FyOWvSbLwn6XXWQ7og8ZCfkkJA+CtmAO6x0k=;
 b=0hY30IsW4X+zem2k/mqmRNRF2TPbQ9ILrcA+tYYSmm/xckmMLFsVKD9brWsgV+cIYXlrcHz02
 ipWuRxSK3pvANam+/0VYBc/BRnhaU2G6eZgTxGSP0nMvnJ8xfLfJAuY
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

The stateful decoder interface requires V4L2_DEC_CMD_START to resume
decoding after a drain, but the driver only implements
V4L2_DEC_CMD_STOP and returns -EINVAL for START. Clients such as
FFmpeg issue START after a seek, so the capture queue stays in the
"last buffer dequeued" state and decoding does not resume.

Implement START the same way as restarting the capture queue: put the
instance back into the running state, clear the last buffer state of
the capture queue and schedule the context if it is ready. If the
CAPTURE queue is not streaming, return 0 without doing anything, as
the specification says that the command does not fail in that case.

Tested on an ODROID-XU4 (Exynos5422) with Kodi/FFmpeg on a 7.3.4
kernel (LibreELEC).

The problem was investigated and this patch was prepared with the help
of Claude (AI).

Signed-off-by: Shigeaki Asai <y-asai.0816@docomonet.jp>
---
 drivers/media/platform/samsung/s5p-mfc/s5p_mfc_dec.c | 19 +++++++++++++++++++
 1 file changed, 19 insertions(+)

diff --git a/drivers/media/platform/samsung/s5p-mfc/s5p_mfc_dec.c b/drivers/media/platform/samsung/s5p-mfc/s5p_mfc_dec.c
index 1b6ea99bd415..b46ccc0d9f3d 100644
--- a/drivers/media/platform/samsung/s5p-mfc/s5p_mfc_dec.c
+++ b/drivers/media/platform/samsung/s5p-mfc/s5p_mfc_dec.c
@@ -888,6 +888,25 @@ static int vidioc_decoder_cmd(struct file *file, void *priv,
 			spin_unlock_irqrestore(&dev->irqlock, flags);
 		}
 		break;
+	case V4L2_DEC_CMD_START:
+		if (cmd->flags != 0)
+			return -EINVAL;
+
+		if (!vb2_is_streaming(&ctx->vq_dst))
+			return 0;
+
+		spin_lock_irqsave(&dev->irqlock, flags);
+		if (ctx->state == MFCINST_FINISHING ||
+		    ctx->state == MFCINST_FINISHED)
+			ctx->state = MFCINST_RUNNING;
+		spin_unlock_irqrestore(&dev->irqlock, flags);
+
+		vb2_clear_last_buffer_dequeued(&ctx->vq_dst);
+
+		if (s5p_mfc_ctx_ready(ctx))
+			set_work_bit_irqsave(ctx);
+		s5p_mfc_hw_call(dev->mfc_ops, try_run, dev);
+		break;
 	default:
 		return -EINVAL;
 	}

-- 
2.43.0



