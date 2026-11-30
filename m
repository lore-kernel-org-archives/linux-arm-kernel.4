Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 10044606A33F
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 30 Nov 2026 13:03:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=18EoWDeG;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Bmc3x2Q2
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Content-Transfer-Encoding:Cc:To:In-Reply-To:References:Message-Id:
	Content-Type:MIME-Version:Subject:Date:From:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=1IBhLg2m02DRgs+h5fObjaTGVUG3qUnV61xWZWKzOsU=; b=18EoWDeGMvKCk4LHu1od1deIPr
	Wx94ONSxJZaGxxy9jETC6OE2UmYOZw2XqWvhkBCmCExiYh/sS6+K3wG6v/UrAjuvC+fBvCQAwwBXy
	HCPfD0Oa20t08cYGOcFy8uWqIhfFAfjKvdfSdFP5pqs6D2jqpVllugTx9BeOlmj/e+ohpshPej1Qv
	SR0Sb4w2r+PFmHsmqGUVa10c3vd0U7xHapbsJNtNz07u8lH7JMVgDTcKQJ5vJYKMSPXt+N5rvpN3Y
	5aA/AoENDhqgLeKwM/zrCITLJMYvyn/Fo6D2LiaJqR8Yr1u//zCSKCXsp+KdouS57IxK7q8UsOAbg
	PERaBM1Q==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xY12r-00000004bqW-0AZB;
	Mon, 30 Nov 2026 13:03:49 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xY12O-00000004bjb-3at3
	for linux-arm-kernel@lists.infradead.org;
	Mon, 30 Nov 2026 13:03:20 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 4D7FE62042;
	Mon, 30 Nov 2026 13:03:20 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796043799;
	b=EQL5lz+zEoAPnnIeubsgluz7xfOEuUker7HVNNTHKRPjfZacNdaYzVaoXVfxtYUyeKsQ
	 GTSfmVnN5+83qSvAAjgmAQc1w0JxBjNnmWZ/jCRPYKXBjrJqDOm4dpldLt+Upt/B2gCLV
	 NAqoVqW8Sda+X9zrG38fWWNmYc63cSyDvrIbu+Ja9mGFIoDYF2ExgmCtkUfSR8iNeTvbB
	 LkJJfHh3fJMgGOzSMFJyKYv6qRHm8TymyhH/A+MW6KafOo3CeFB3K+NBUslgGR83Zq/+b
	 tM8UhyoBGQz8vxQSu1M74CwaWcUDRv5LmzgmO9jzXU+lf1mWuReyjJ9Ha8aJO/0TkHg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796043799;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=1IBhLg2m02DRgs+h5fObjaTGVUG3qUnV61xWZWKzOsU=;
	b=bGhrbTViON3W05dD3X6BNwcTmzPvEs+9iAjmiIf/SzN9LmJ2JlVbUeL6shPakjvCofkw
	 rSJ1/3IVi+t/0cUI9cJyboKwTd1TXbwpKeKtiQ7a3znq7uYiTE3ZhWChYbR4y0VLeiBxx
	 H3JRIIMgu7paqv+CifbxxwgzZRrultdzS6CFxmcBtYfYnJosac2f4BqeE+7GC8dpXuusg
	 6a7jrwDAmxpkqSJtttp5O1IqvYeAcQ5OHJ1cUghfhCqz43VTfCppBQMfIqcWAynKyaH/q
	 6FnMYSm1SrzPfJ3DmCQlbqkbC4iLT7nRCD/tgPcRpfJFQKDfG9+5ycqK/w4vjdZLoAA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id E0C7D1F00925;
	Mon, 30 Nov 2026 13:03:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796043799;
	bh=1IBhLg2m02DRgs+h5fObjaTGVUG3qUnV61xWZWKzOsU=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=Bmc3x2Q21tTGNUhV6mPcMkbL/l3Rfm+ICIF/5/lYB5niGxxR3/L0+OKSbSPHW2qII
	 TSCaKQBhxYjYuhFcBG8QP6diqilQKstIuxuGs69fM5h1dHngldOAOBQf5cGX/PL9Ry
	 NsKxYnkQo1FECWsCdcEdd5fc4Em9YHvGMc0KaL7or2Oe01W/GPQPeHMY8i+pZP5spl
	 NJ683alRATwmsC1RJjz5LBxalIfQ6L0E0s+5qUFCleQfoHAoTWFW2q53LmbppYxu3d
	 yEUUfwcigzZWq84h8iBpmfa0nONMek49tKdC7Q1ye2axlsEsijSgrhS0TV1BKnGo3E
	 kOl7xw3879E5Q==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 6E4BF4E88B;
	Mon, 30 Nov 2026 13:03:07 +0000 (UTC)
From: Shigeaki Asai via B4 Relay <devnull+y-asai.0816.docomonet.jp@kernel.org>
Date: Mon, 30 Nov 2026 22:02:35 +0900
Subject: [PATCH 4/7] media: s5p-mfc: keep the remaining capture buffers
 queued after a drain
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261130-s5p-mfc-seek-v1-4-6787e278c1d1@docomonet.jp>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796043786; l=2631;
 i=y-asai.0816@docomonet.jp; s=20261004; h=from:subject:message-id;
 bh=s5D+1eDcAfvFb7311NdcEo5yNSvI6zQEcI936e+AkH0=;
 b=HtS7ZxfdDt5L6CWcs9y295HawM9ixxjRuaAZ7hbUnSH3UoLhU4npj/epGYr7W1ZEhrDmkDodW
 XyQaB4/Atz9AE4lTB/3fv2OtLcmqvz4/mFdiFfigGDw1DWDsMWBfezk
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

When all frames have been extracted at the end of a drain, the driver
returns every queued capture buffer empty and marked with
V4L2_BUF_FLAG_LAST. The stateful decoder interface only expects a
single buffer marked with V4L2_BUF_FLAG_LAST. Clients such as FFmpeg
stop dequeuing after that buffer, so the other buffers are not queued
again and decoding stalls after V4L2_DEC_CMD_START because fewer than
pb_count buffers are available.

Return only one buffer at the end of a drain and keep the others queued.
On a resolution change all buffers are still returned, as they have to
be reallocated.

Tested on an ODROID-XU4 (Exynos5422) with Kodi/FFmpeg on a 7.3.4
kernel (LibreELEC).

The problem was investigated and this patch was prepared with the help
of Claude (AI).

Fixes: 52722ca8c532 ("[media] s5p-mfc: Set last buffer flag")
Signed-off-by: Shigeaki Asai <y-asai.0816@docomonet.jp>
---
 drivers/media/platform/samsung/s5p-mfc/s5p_mfc.c | 15 ++++++++++++---
 1 file changed, 12 insertions(+), 3 deletions(-)

diff --git a/drivers/media/platform/samsung/s5p-mfc/s5p_mfc.c b/drivers/media/platform/samsung/s5p-mfc/s5p_mfc.c
index 03e7eac8d1f7..ea0fbf970340 100644
--- a/drivers/media/platform/samsung/s5p-mfc/s5p_mfc.c
+++ b/drivers/media/platform/samsung/s5p-mfc/s5p_mfc.c
@@ -222,7 +222,8 @@ static void s5p_mfc_watchdog_worker(struct work_struct *work)
 		mutex_unlock(&dev->mfc_mutex);
 }
 
-static void s5p_mfc_handle_frame_all_extracted(struct s5p_mfc_ctx *ctx)
+static void s5p_mfc_handle_frame_all_extracted(struct s5p_mfc_ctx *ctx,
+					       bool return_all)
 {
 	struct s5p_mfc_buf *dst_buf;
 	struct s5p_mfc_dev *dev = ctx->dev;
@@ -250,6 +251,14 @@ static void s5p_mfc_handle_frame_all_extracted(struct s5p_mfc_ctx *ctx)
 
 		ctx->dec_dst_flag &= ~(1 << dst_buf->b->vb2_buf.index);
 		vb2_buffer_done(&dst_buf->b->vb2_buf, VB2_BUF_STATE_DONE);
+
+		/*
+		 * At the end of a drain only one buffer is needed to signal
+		 * the last buffer. Keep the others queued so that they can be
+		 * used when decoding is restarted.
+		 */
+		if (!return_all)
+			break;
 	}
 }
 
@@ -409,13 +418,13 @@ static void s5p_mfc_handle_frame(struct s5p_mfc_ctx *ctx,
 					V4L2_EVENT_SRC_CH_RESOLUTION,
 			};
 
-			s5p_mfc_handle_frame_all_extracted(ctx);
+			s5p_mfc_handle_frame_all_extracted(ctx, true);
 			ctx->state = MFCINST_RES_CHANGE_END;
 			v4l2_event_queue_fh(&ctx->fh, &ev_src_ch);
 
 			goto leave_handle_frame;
 		} else {
-			s5p_mfc_handle_frame_all_extracted(ctx);
+			s5p_mfc_handle_frame_all_extracted(ctx, false);
 		}
 	}
 

-- 
2.43.0



