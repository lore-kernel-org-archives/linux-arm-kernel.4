Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1BFC8606A325
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 30 Nov 2026 13:03:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=pCoKNBBB;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TwijRsy7
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Content-Transfer-Encoding:Cc:To:In-Reply-To:References:Message-Id:
	Content-Type:MIME-Version:Subject:Date:From:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=/vTCcmP8wlqHRKwSDALKXGxW75R2Auc8I8S9wPTbcrU=; b=pCoKNBBBCM31M0KKnffe5JtJOf
	aIorZlSQ8HlbBwKUlpMBOarfdfsa/OatBn3tZWcSHzexXYiTrw8rV1xspG1/8NvJC9wFziHRWsM2G
	Ym14/Tr+2z62Gj5uS/3DbYBiIKb7qSifZDMul2cQv9zF19AGXBp1Z6qTiQK66B7CQBKt3yNC8jEgH
	NhI32pmKIjGtJbRIXz1JPDMwI8dW4pOy4Lhz2WULqS65vhgeOC5THYmpGoYRbMjYxGOkCNBV/zfNy
	8oCTmGgvjb+6nb+5GumyJqwfsiDlJHf4NNYOHnZRTa3NAnh1AL37FawKDGUbGEdq1GQSfG2c5bEnc
	H4SUZ5Xw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xY12O-00000004bjr-3rWB;
	Mon, 30 Nov 2026 13:03:20 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xY12N-00000004bjF-3vvV
	for linux-arm-kernel@lists.infradead.org;
	Mon, 30 Nov 2026 13:03:19 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 61FEC44FC2;
	Mon, 30 Nov 2026 13:03:19 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796043799;
	b=nSUE8S/STjXW6V3I9DBioZf7WbGokQjS7F0N6Q334tfK8nSSvD+KUF6i9woyFwcfndcR
	 oqltebMFE9S3SZkPPkPtNNp9rHC3Lj9fGf9MdNJ5vYGV1xPUpQGz3ccnp1JyrNTGDGuU3
	 LSJgK0HDOeIEtCiT4L06N4XL+jcz03pfTofZ6rWTp2SLRczB+enxPsX0Gcd6/+B5iT3nB
	 LZRMD2cuyjd+b0svucLOnZVGSTvO2D+qihojp358MubtKritslu4aPT5i66hKr0OJwUUO
	 EXy37pXM2eSnUppLLek8GU9Zw38qgDo3/jmSr1yR3gsSK4LZr4MM2sMvlKewc4Tsuxw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796043799;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=/vTCcmP8wlqHRKwSDALKXGxW75R2Auc8I8S9wPTbcrU=;
	b=dNqWNZqbepHpUYtZfE9g/vEr/h6jNFRrZtdObPaFzpZsNEIlP6bv4gzjAXpyY7oCVUJn
	 VrjVmbuLQAKpgUIfZLlL8Tk10lxoBUmzyt9XkjUJ2++E05W14F7BtvBym5jAvlrEuVVOI
	 MgrwAyDOzO2yRxJaFXQJfH3tLa6LreH4lXHNJZB9qfqqc0bAXo23nNH3pxtZr8uzJ+a9I
	 9j5Y2GmENPMh4GV1Eu9yyPyisV+1f82eUD1PkbQdmkZzUQBIafDMfVfWXyDTv0DNut8tl
	 d1rS9F1ptWskX4uOnZ+l9mtHt0ykcrtsDFN7B5QakXWxMl9de6XBPS/KmJK+1zncbHA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id C17CF1F00924;
	Mon, 30 Nov 2026 13:03:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796043799;
	bh=/vTCcmP8wlqHRKwSDALKXGxW75R2Auc8I8S9wPTbcrU=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=TwijRsy7Z6JULPY8Tna7CkvAP8pN431XjkKMzkk0Af+DdqfhSzPRtg89CnnDscXkA
	 M5kKUran9fmMUxmezQMMzutlT1pSokhag0iCTWYY8TFuBUC/MGByAh6OGZOMrkeI0M
	 GGQ2gYgrXRwEdk6u0vktLbukn2vUhVGjJ8E2moDU2nBlZYifylpFTNu6naMF5kcMCw
	 qTtOnTPAN8YsoSrgrqTahRkuFErv8fo4F71qVjxQAlg5n+/6l7T1YE2HFzVafP5EKP
	 9qNkYe0+sxpfBZkcj+WgRKXBkTQgwzFG8RMK+T3qJFBx3C6odRFN9q6JAb0GnGqx3H
	 vWpUsweoa1DuQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 4E1914E884;
	Mon, 30 Nov 2026 13:03:07 +0000 (UTC)
From: Shigeaki Asai via B4 Relay <devnull+y-asai.0816.docomonet.jp@kernel.org>
Date: Mon, 30 Nov 2026 22:02:34 +0900
Subject: [PATCH 3/7] media: s5p-mfc: report the supported H.264 decoder
 profiles
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261130-s5p-mfc-seek-v1-3-6787e278c1d1@docomonet.jp>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796043786; l=2526;
 i=y-asai.0816@docomonet.jp; s=20261004; h=from:subject:message-id;
 bh=k0JXthK8mv97YjWggSNsfoq/jkECuD6rbERXzQk686c=;
 b=kwwhY7BC0zivxCXw4B1JRKi/Ed750DV/YopDrob5BxwP/b+//m8hanzFl/fu7+iaIybBnP398
 9H3p1FLOM9ACygOiFG+7v2CHqAOBU+H+IylarkoQZ7hQeh4b5IIEyXt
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

The MFC decodes H.264 up to the High profile only: it supports neither
more than 8 bits nor other chroma formats than 4:2:0. The firmware does
not reject such streams (e.g. High 10) either, but outputs corrupted
frames, so applications have no way to know that they should use
another decoder.

Add a read-only V4L2_CID_MPEG_VIDEO_H264_PROFILE menu control to the
decoder, listing the profiles that can be decoded (Baseline,
Constrained Baseline, Main and High), as other stateful decoders do.
The stateful decoder interface lets clients query the supported
profiles with this control.

Tested on an ODROID-XU4 (Exynos5422) with Kodi/FFmpeg on a 7.3.4
kernel (LibreELEC).

The problem was investigated and this patch was prepared with the help
of Claude (AI).

Signed-off-by: Shigeaki Asai <y-asai.0816@docomonet.jp>
---
 drivers/media/platform/samsung/s5p-mfc/s5p_mfc_dec.c | 20 ++++++++++++++++++++
 1 file changed, 20 insertions(+)

diff --git a/drivers/media/platform/samsung/s5p-mfc/s5p_mfc_dec.c b/drivers/media/platform/samsung/s5p-mfc/s5p_mfc_dec.c
index b46ccc0d9f3d..281bb733ffa8 100644
--- a/drivers/media/platform/samsung/s5p-mfc/s5p_mfc_dec.c
+++ b/drivers/media/platform/samsung/s5p-mfc/s5p_mfc_dec.c
@@ -1207,6 +1207,7 @@ const struct v4l2_ioctl_ops *get_dec_v4l2_ioctl_ops(void)
 int s5p_mfc_dec_ctrls_setup(struct s5p_mfc_ctx *ctx)
 {
 	struct v4l2_ctrl_config cfg;
+	struct v4l2_ctrl *ctrl;
 	int i;
 
 	v4l2_ctrl_handler_init(&ctx->ctrl_handler, NUM_CTRLS);
@@ -1245,6 +1246,25 @@ int s5p_mfc_dec_ctrls_setup(struct s5p_mfc_ctx *ctx)
 		if (controls[i].is_volatile && ctx->ctrls[i])
 			ctx->ctrls[i]->flags |= V4L2_CTRL_FLAG_VOLATILE;
 	}
+
+	/*
+	 * Report the H.264 profiles that can be decoded, so that applications
+	 * can use another decoder for the others: there is no support for
+	 * more than 8 bits or for other chroma formats than 4:2:0 (High 10,
+	 * High 4:2:2, High 4:4:4), and the firmware does not reject such
+	 * streams but outputs corrupted frames.
+	 */
+	ctrl = v4l2_ctrl_new_std_menu(&ctx->ctrl_handler, &s5p_mfc_dec_ctrl_ops,
+				      V4L2_CID_MPEG_VIDEO_H264_PROFILE,
+				      V4L2_MPEG_VIDEO_H264_PROFILE_HIGH,
+				      BIT(V4L2_MPEG_VIDEO_H264_PROFILE_EXTENDED),
+				      V4L2_MPEG_VIDEO_H264_PROFILE_HIGH);
+	if (ctx->ctrl_handler.error) {
+		mfc_err("Adding H264 profile control failed\n");
+		return ctx->ctrl_handler.error;
+	}
+	ctrl->flags |= V4L2_CTRL_FLAG_READ_ONLY;
+
 	return 0;
 }
 

-- 
2.43.0



