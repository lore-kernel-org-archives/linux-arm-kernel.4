Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 62A9F606A688
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 30 Nov 2026 13:03:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=OQiSTxmq;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ncosxF1f
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Content-Transfer-Encoding:Cc:To:In-Reply-To:References:Message-Id:
	Content-Type:MIME-Version:Subject:Date:From:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=kqRyP/AmS/DZguIgIcq/9mRQ4+XsnuUgEuIE90/195g=; b=OQiSTxmqUIRuooy0gRAHp5cwWR
	Ewk4xEUipvbPVBi1NixN1VGtM/e9T48jiTqNG5FsNAJmneMsTJR3jw5Mn0rWhuk8JeLo1FG24vEFx
	ZFCXHzKTnWSQInE9StPnBffNQOKOCflgMMmU30b1Hi0z9iLxfbiobf62S1m8way7BXDqdEPtV0hwQ
	kjTxtcOxqTyazFty3uJp+qUwArjYMdHnQUpiOKfrfZ6U5FB67IYFRjQcjpfGLm/7Sk1Z9VILyxVTH
	rv2spAGPgGxWRGb1p2tjMxTqq8l1AKI1NXPQfnvFLPvPVWHQ3nJyFMQcTvB/4UxRS7Zr26wrbHSbQ
	zb1I77Ig==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xY12r-00000004brA-1cwd;
	Mon, 30 Nov 2026 13:03:49 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xY12W-00000004blL-1dqq
	for linux-arm-kernel@lists.infradead.org;
	Mon, 30 Nov 2026 13:03:31 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id D224F62042;
	Mon, 30 Nov 2026 13:03:27 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796043807;
	b=g8E+Jm7B8TA0JBT8uSW0qM9m/JkSPrJMTT6NTKjlYidTUcnFqr/6CV7ENO3GAnTAg0lt
	 S3V89Smm9mywv9croXIv7Q/9T7uoQ6FJiHRFJJLrMxrkRkd0X7nEAI9HswXO6o31iapZi
	 uuZ54xM/3Q7cRHo77LU3G6wgNC3+b4iHQKF/gmvq5A+bkoL+PtZk/1z5rMjE0d+OTpLrA
	 i0QiaxgJVqXd8zIR+V3Tt7BEcL5dNB9J4E7W1yPF45uN5RHITo5XKZ4O+xOqgOSkBWW4h
	 hf0YMQB4kO6SCsKgAowNrTpCbYCNVD4g87Nf0oa7Gq0d0dNdzXtENVLSEGCkRRyBaSw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796043807;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=kqRyP/AmS/DZguIgIcq/9mRQ4+XsnuUgEuIE90/195g=;
	b=VmfA+iMZoOR7TPDELNG3qGKQKGVyAGWMuWaeK15Ti36R4DBbVtIPjLxFF3DkjqBDRYpd
	 jlvl+gTkJlV4XUdfdlWZwWV2jwe9sSuGQqPAE2WiRmk2b86SdbNwdm7Fvp+CWgx8TGy01
	 5wqagUrn/CS0nNr2Df0MRJAEg2txQP8yaJfzdxk8mJiqVbSuAMN8Nv4dmqYu/O99yTmS8
	 ZvXLyBjZsvKrYZrOxyBONiUiMdWMwSQpZq0s6/lGdp71YhyL98Qzn2ea6T8o0NZ1cemGn
	 dOPyRlS5H5RZu58yvw8g7v0QQr9lCDO4NtGuG9KnIA9TNAgyGy9CBR5CvQa2Fi66cTQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 48DF21F00923;
	Mon, 30 Nov 2026 13:03:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796043807;
	bh=kqRyP/AmS/DZguIgIcq/9mRQ4+XsnuUgEuIE90/195g=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=ncosxF1f7q7oPmTL/HvTenNBAQJ1AbMOFX2sgl5PSaeSWsEidqpBDyH4W6cdRfnkH
	 xcGNKdLtsbcMsw1e2+XI9dUiWu78SrMoX9IEiW8nJyLi7kD20qXrJO/HKJkd8p3/c2
	 vX4bo22LJ4YKxRJHJykuVgZyaCuupV0NMqXTRXASlIae/SDnTN/kySuNVKh7hsmcRP
	 q5OVoZv/CHB0ZNWQjT8lHI0JNbf/lB4u3oyQFzwxeXxTOJKaRju5TIvxabqmbZN2mZ
	 iuq/bVNnohv8uXZgTBkXOgS4v+nUtCroDoC/7jTGBczPDfgRoHiAU5ISNGH44mXJaA
	 4OWLANuAA4mmw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id B115E4E893;
	Mon, 30 Nov 2026 13:03:07 +0000 (UTC)
From: Shigeaki Asai via B4 Relay <devnull+y-asai.0816.docomonet.jp@kernel.org>
Date: Mon, 30 Nov 2026 22:02:37 +0900
Subject: [PATCH 6/7] media: s5p-mfc: allow subscribing to control events
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261130-s5p-mfc-seek-v1-6-6787e278c1d1@docomonet.jp>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796043786; l=2777;
 i=y-asai.0816@docomonet.jp; s=20261004; h=from:subject:message-id;
 bh=RC+cS2cTY8rL1uY5/fx0QAFsFCV3EPdEC0gbRC8YdMo=;
 b=emxRjAhn66AD5YGmblecrKaptVOFn9C/0B0qdYYvmpN1utdv3B1JoX2tqdAeC+QB9pDJ7uxjv
 omFfq3LaH3HCD3xnUjSCFCfrlmyMVKLvuvFdnwZuiqghmbTjBBJphdf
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

The decoder has controls, but vidioc_subscribe_event() only accepts
V4L2_EVENT_EOS and V4L2_EVENT_SOURCE_CHANGE, so subscribing to control
events fails with -EINVAL. v4l2-compliance reports:

  fail: v4l2-test-controls.cpp(1128): subscribe event for control 'User Controls' failed
  test VIDIOC_(UN)SUBSCRIBE_EVENT/DQEVENT: FAIL
  fail: v4l2-test-time32-64.cpp(141): doioctl(node, VIDIOC_SUBSCRIBE_EVENT, &sub)
  test TIME32/64: FAIL

Handle V4L2_EVENT_CTRL with v4l2_ctrl_subscribe_event(). The file
handle already points to the control handler of the context.

Control events are removed in v4l2_fh_exit(), which looks up the
controls in the handler, so free the control handler after
v4l2_fh_exit() in s5p_mfc_release(). Otherwise closing the device after
subscribing to a control event uses the freed handler:

  WARNING: kernel/locking/mutex.c:625 at __mutex_lock+0xba8/0x1088
  DEBUG_LOCKS_WARN_ON(lock->magic != lock)
   v4l2_ctrl_find [videodev] from v4l2_ctrl_del_event+0x1c/0x78 [videodev]
   ...
   v4l2_fh_exit [videodev] from s5p_mfc_release+0xfc/0x25c [s5p_mfc]

Tested on an ODROID-XU4 (Exynos5422) with Kodi/FFmpeg and
v4l2-compliance 1.32.0 on a 7.3.4 kernel (LibreELEC).

The problem was investigated and this patch was prepared with the help
of Claude (AI).

Signed-off-by: Shigeaki Asai <y-asai.0816@docomonet.jp>
---
 drivers/media/platform/samsung/s5p-mfc/s5p_mfc.c     | 2 +-
 drivers/media/platform/samsung/s5p-mfc/s5p_mfc_dec.c | 2 ++
 2 files changed, 3 insertions(+), 1 deletion(-)

diff --git a/drivers/media/platform/samsung/s5p-mfc/s5p_mfc.c b/drivers/media/platform/samsung/s5p-mfc/s5p_mfc.c
index ea0fbf970340..0450c762e5ac 100644
--- a/drivers/media/platform/samsung/s5p-mfc/s5p_mfc.c
+++ b/drivers/media/platform/samsung/s5p-mfc/s5p_mfc.c
@@ -1018,11 +1018,11 @@ static int s5p_mfc_release(struct file *file)
 	}
 	if (dev)
 		dev->ctx[ctx->num] = NULL;
-	s5p_mfc_dec_ctrls_delete(ctx);
 	v4l2_fh_del(&ctx->fh, file);
 	/* vdev is gone if dev is null */
 	if (dev)
 		v4l2_fh_exit(&ctx->fh);
+	s5p_mfc_dec_ctrls_delete(ctx);
 	kfree(ctx);
 	mfc_debug_leave();
 	if (dev)
diff --git a/drivers/media/platform/samsung/s5p-mfc/s5p_mfc_dec.c b/drivers/media/platform/samsung/s5p-mfc/s5p_mfc_dec.c
index 99df8f5e36c8..6b52617254d9 100644
--- a/drivers/media/platform/samsung/s5p-mfc/s5p_mfc_dec.c
+++ b/drivers/media/platform/samsung/s5p-mfc/s5p_mfc_dec.c
@@ -939,6 +939,8 @@ static int vidioc_subscribe_event(struct v4l2_fh *fh,
 		return v4l2_event_subscribe(fh, sub, 2, NULL);
 	case V4L2_EVENT_SOURCE_CHANGE:
 		return v4l2_src_change_event_subscribe(fh, sub);
+	case V4L2_EVENT_CTRL:
+		return v4l2_ctrl_subscribe_event(fh, sub);
 	default:
 		return -EINVAL;
 	}

-- 
2.43.0



