Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E5CAA606A31F
	for <linux-arm-kernel@archiver.kernel.org>; Fri,  1 Jan 2027 17:48:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=k3lMfkzj;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=desiato.20200630 header.b=BmukVCFt;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hqevLzdE
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Cc:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Content-Transfer-Encoding:Content-Type:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=ERU0rXqvFzrGrmfDRA+7cLCwZ/73YDqhrSewkyWMWO4=; b=k3lMfkzjHGcG2wSmOYqibQaT9f
	/bDUpQfiRzHKb+MirS7bLyo38f0DlqFvEcH194NpFBSOeCs/xaQaYYszBBi+iW4lDvSaeMV70Oeoc
	fVx0dcPXxXNTi6a+ppIHYGN6vD1dKzcxAafgUQ+bMi2ecotVNGR1946Nwvy6yUm0JpiZ4HQpRNd4/
	pCFhy8mkX+VH7C+6Zxid4dzw75CM2HzfDtYNqQDumeRO/0jj7vlI23byB8foeC7ZDuVjSFE32X4Ea
	7UAaooldYsM0KIBCLDVa9z4km1EVIX1hr/v0ZrRZ2DgG9ZU1Y1uostEIL8B0pftJ8mjhTkWUTxaUf
	y0hn6GBQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.3 #2 (Red Hat Linux))
	id 1xjgjZ-00000001jcs-3JQI;
	Fri, 01 Jan 2027 17:48:09 +0000
Received: from desiato.infradead.org ([2001:8b0:10b:1:d65d:64ff:fe57:4e05])
	by bombadil.infradead.org with esmtps (Exim 4.100.3 #2 (Red Hat Linux))
	id 1xjgjE-00000001jXE-3HWq
	for linux-arm-kernel@bombadil.infradead.org;
	Fri, 01 Jan 2027 17:48:05 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=desiato.20200630; h=Content-Transfer-Encoding:Content-Type
	:MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Sender:Reply-To:Content-ID:Content-Description;
	bh=ERU0rXqvFzrGrmfDRA+7cLCwZ/73YDqhrSewkyWMWO4=; b=BmukVCFt2aGFWxjYJtpCdWdyVA
	1snSxCLbIQvUWqxibhAhkaXw4m0ebZ8AE3mNloMYBYDHNZGE6b5gUglaDA4prhDO5I3t+8y3Zo2WF
	/TGJOgll03HPzvOMZRb4ps/7X5ITLmnLRO6TXsY8CCyl/8bF1mWa8rxQCT4OQpx5PAtMaVVGjZAkR
	AfLAlQUuq0I6UEwdp/wv0CN9V33ur+exe0ZZaBFoOTQdLcxDGUnUOrAP/KxK/9ljjXsh5bycfKPVo
	gRLCwQArzXPeB41O1EPYAZgFClelzs9GZdbAOFZbuJOxpe/oJg86jFVp6+F+LKYuvUWCzblt/ZPE+
	gxApoS7A==;
Received: from mail-wm1-x329.google.com ([2a00:1450:4864:20::329])
	by desiato.infradead.org with esmtps (Exim 4.100.3 #2 (Red Hat Linux))
	id 1xjgjC-0000000HUWK-08KC
	for linux-arm-kernel@lists.infradead.org;
	Fri, 01 Jan 2027 17:47:47 +0000
Received: by mail-wm1-x329.google.com with SMTP id 5b1f17b1804b1-4bf379eea15so30053475e9.2
        for <linux-arm-kernel@lists.infradead.org>; Fri, 01 Jan 2027 09:47:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798825664; x=1799430464; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=ERU0rXqvFzrGrmfDRA+7cLCwZ/73YDqhrSewkyWMWO4=;
        b=hqevLzdE0/gP81bgZPSil5O5QWo6PATNUxPtA/ssjuv7CE73UOja+gvB6YlFZOYKCM
         T+hkDKBo1Jl+5JdG2xc2mZuAh+Vmy+SrSfAT69iboNQ2dIG4BbSxh48+fbrT7GyTrScP
         u98tpgg0nXVMoEXYBIvnkEX9fX5/3/psno3LHUF0h4jmHmeiiHbNZMb5pxp4HFdr6EFf
         DNLgOTDGDrNoPvzPVtDbeSRxyVNwb8iEL5Bpkf+P9rodn+jY5mHxjMUzRnqXihrhbyMY
         r3DSYf7eT2HR6fr+9pN1lPMp1qwKF6aWhrupiswJJ/i/LOf18dlRVb7X3ptpheNJlzKQ
         bxOg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798825664; x=1799430464;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ERU0rXqvFzrGrmfDRA+7cLCwZ/73YDqhrSewkyWMWO4=;
        b=XlZZQHjW1zb90KjaFgYAtdGk7akxTn3SNC4lSnfhntNSTdkuMSNDEEyFTnL1wQgBtk
         g30PnbH/GhBCUVigmxm2/CsNiKO1LUAU2bE8cNinYm5PVgKs5CqnhrXeqkKz3x9NZNSs
         drbZKh9vrgugDx88cEG6pkCF4NqZSCBiLDa2Z2ECr+ZjZW2r2LtQ2kr5nqqV2QwpdQmR
         z7DFJa80+vg7oI21YWnfb2cYzrZNd+5xDXNENNh//EaiYwymU0MQLLSTOJwFLrrQ2hQH
         G1kLuFSFMy2WTiMc1//DFD+6INFEnb68ATkoejMrVsBToMKgngfEuOkw27fGDhthRj9Z
         /D/A==
X-Forwarded-Encrypted: i=1; AL+hErEl5wnRwtndyQ6OimmzE2d9eHImquzKY8gK1GvA3Y2WmbhplUwMUOR59o5gfD8P5RWDzki7YSgzZx3N29Nn+SFj@lists.infradead.org
X-Gm-Message-State: AB4q+uH9bByNtnDA6XRor5jp3ID9wRzrxIllwTmL9MvLtszeEO/RFmeR
	yN6CGt9P5EzSZQw1jY1oKbRekgrAjJn2Otk1rCpg9+bsmz7G+xC0ecW8
X-Gm-Gg: AZFdTZfbiC2BU0uLb5Qh8ILKmFfMz+KRPrn3HSLGSrKwJYYQRrgSjLsEtU+rxncBpF+
	gGRmBf3LPter6fA5dbXN0AQYSkWg/n89RwureHVZk8h5/2s9f8NM9SCVyFM4gl/Fyri2IaJNo4G
	xPf74liNEcHt251ZLyDv0TGynWi5w3kaNcKtTv3fZlyLmTPRSt/YvyHJMtuFDvr2Pd/Ze2iSdes
	UeUONR/GXCP0QcYEmhQUi7FMd0ehW6d+R67VUs6w2dZeX49sxqoa6Rra1Ryg8nABXXvGwoy7We8
	KmrxrPCt6i4EWoABL1JdFUQ9VyGdCopFuAqNnusIExYY0wiw165FEZWg7EAh/DtWnMDjbnyBL6k
	JSfLLT6IwMFX4dc5Ds2omylFkdGO2wqi38vtek9dhbab+dDlrooD5oRPmvEdYc8YoZlRfhGqkPW
	V3z2SGuvHDt+9QX9LYqD8KxXsi/n2tAjgV+V/CNnJ5XcAQP1Fz/BshOUZgPBc1saHDdSy2wYlo3
	+0Ss4P4b2WvUXepqMN5HHzZCJLyWaa6MCjFfmPVKnaIODtK5VMJRlfDxSH8DzPw2dNGLRNYIE/i
	QSieQJDRym8jm4QozQN2LAB4IoALE/O3DWTwDRk+raYYSz4Hqm/nVD9cJyybKWoc4NdxGQd5j++
	fQsibg5U3fKWf3M7PMsj7qDl81MHXfNtjd0s6uIP/
X-Received: by 2002:a05:600c:3baa:b0:4bd:d328:83d4 with SMTP id 5b1f17b1804b1-4bdd3288777mr472339375e9.3.1798825663874;
        Fri, 01 Jan 2027 09:47:43 -0800 (PST)
Received: from DESKTOP-OSK5VOE ([2a01:e0a:d10:7e20:e1a8:a691:7fba:7056])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb0dd40a5sm945066925e9.1.2027.01.01.09.47.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 01 Jan 2027 09:47:43 -0800 (PST)
From: =?UTF-8?q?St=C3=A9phane=20ANCELOT?= <sancelot88@gmail.com>
To: linux-media@vger.kernel.org
Subject: [PATCH 07/10] media: meson: vdec: vp9: wait for a CAPTURE buffer
Date: Fri,  1 Jan 2027 18:46:56 +0100
Message-ID: <20270101174659.883-8-sancelot88@gmail.com>
X-Mailer: git-send-email 2.53.0.windows.1
In-Reply-To: <20270101174659.883-1-sancelot88@gmail.com>
References: <20270101174659.883-1-sancelot88@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20270101_174746_264955_5B06A16E 
X-CRM114-Status: GOOD (  21.60  )
X-Spam-Score: 0.1 (/)
X-BeenThere: linux-arm-kernel@lists.infradead.org
X-Mailman-Version: 2.1.34
Precedence: list
List-Id: <linux-arm-kernel.lists.infradead.org>
List-Archive: <http://lists.infradead.org/pipermail/linux-arm-kernel/>
List-Post: <mailto:linux-arm-kernel@lists.infradead.org>
List-Help: <mailto:linux-arm-kernel-request@lists.infradead.org?subject=help>
List-Subscribe: <http://lists.infradead.org/mailman/listinfo/linux-arm-kernel>,
 <mailto:linux-arm-kernel-request@lists.infradead.org?subject=subscribe>
Cc: neil.armstrong@linaro.org, nicolas.dufresne@collabora.com, martin.blumenstingl@googlemail.com, khilman@baylibre.com, linux-staging@lists.linux.dev, christianshewitt@gmail.com, linux-kernel@vger.kernel.org, doruk@0sec.ai, gregkh@linuxfoundation.org, linux-amlogic@lists.infradead.org, mchehab@kernel.org, sancelot88@gmail.com, linux-arm-kernel@lists.infradead.org, jbrunet@baylibre.com
Sender: "linux-arm-kernel" <linux-arm-kernel-bounces@lists.infradead.org>
X-Spam-Status: No, score=-14.0 required=3.0 tests=BAYES_00,
	DKIM_ADSP_CUSTOM_MED,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,
	FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Without a free CAPTURE buffer the next picture is not started, and nothing
starts it later: playback freezes.

Remember it, and start the picture when userspace queues a buffer. The
esparser work does this: it runs for each queued buffer, under the session
lock. Forget it in a flush, as the references are freed there.

This is no longer an error: lower the message to dev_dbg().

The analysis, the patch and this text were written with an AI assistant
(Claude Code).

Fixes: 00c43088aa68 ("media: meson: vdec: add VP9 decoder support")
Signed-off-by: Stéphane ANCELOT <sancelot88@gmail.com>
---
 drivers/staging/media/meson/vdec/codec_vp9.c | 20 +++++++++++++++++++-
 drivers/staging/media/meson/vdec/esparser.c  |  9 +++++----
 drivers/staging/media/meson/vdec/vdec.h      |  2 ++
 3 files changed, 26 insertions(+), 5 deletions(-)

diff --git a/drivers/staging/media/meson/vdec/codec_vp9.c b/drivers/staging/media/meson/vdec/codec_vp9.c
index 33f2a65af..d1028ce6b 100644
--- a/drivers/staging/media/meson/vdec/codec_vp9.c
+++ b/drivers/staging/media/meson/vdec/codec_vp9.c
@@ -442,6 +442,9 @@ struct codec_vp9 {
 	struct task_struct *src_change_task;
 	bool resume_now;
 
+	/* The decoder is paused until a CAPTURE buffer is free */
+	bool wait_buf;
+
 	/* Common part with the HEVC decoder */
 	struct codec_hevc_common common;
 
@@ -685,6 +688,9 @@ static void codec_vp9_flush_output(struct amvdec_session *sess)
 		list_del(&tmp->list);
 		kfree(tmp);
 	}
+
+	/* The references are gone: do not start the picture that waits */
+	vp9->wait_buf = false;
 	mutex_unlock(&vp9->lock);
 }
 
@@ -1218,7 +1224,7 @@ static struct vp9_frame *codec_vp9_get_new_frame(struct amvdec_session *sess)
 	}
 
 	if (!vbuf) {
-		dev_err(sess->core->dev, "No dst buffer available\n");
+		dev_dbg(sess->core->dev, "No dst buffer available\n");
 		kfree(new_frame);
 		return NULL;
 	}
@@ -1280,6 +1286,7 @@ static void codec_vp9_process_frame(struct amvdec_session *sess)
 		codec_vp9_rm_noshow_frame(sess);
 
 	vp9->cur_frame = codec_vp9_get_new_frame(sess);
+	vp9->wait_buf = !vp9->cur_frame;
 	if (!vp9->cur_frame)
 		return;
 
@@ -2236,6 +2243,16 @@ static irqreturn_t codec_vp9_isr(struct amvdec_session *sess)
 	return IRQ_WAKE_THREAD;
 }
 
+static void codec_vp9_dst_buf_queued(struct amvdec_session *sess)
+{
+	struct codec_vp9 *vp9 = sess->priv;
+
+	mutex_lock(&vp9->lock);
+	if (vp9->wait_buf)
+		codec_vp9_process_frame(sess);
+	mutex_unlock(&vp9->lock);
+}
+
 struct amvdec_codec_ops codec_vp9_ops = {
 	.start = codec_vp9_start,
 	.stop = codec_vp9_stop,
@@ -2244,4 +2261,5 @@ struct amvdec_codec_ops codec_vp9_ops = {
 	.num_pending_bufs = codec_vp9_num_pending_bufs,
 	.drain = codec_vp9_flush_output,
 	.resume = codec_vp9_resume,
+	.dst_buf_queued = codec_vp9_dst_buf_queued,
 };
diff --git a/drivers/staging/media/meson/vdec/esparser.c b/drivers/staging/media/meson/vdec/esparser.c
index 4632346f0..4a3a892ec 100644
--- a/drivers/staging/media/meson/vdec/esparser.c
+++ b/drivers/staging/media/meson/vdec/esparser.c
@@ -303,10 +303,6 @@ esparser_queue(struct amvdec_session *sess, struct vb2_v4l2_buffer *vbuf)
 	/*
 	 * When max ref frame is held by VP9, this should be -= 3 to prevent a
 	 * shortage of CAPTURE buffers on the decoder side.
-	 * For the future, a good enhancement of the way this is handled could
-	 * be to notify new capture buffers to the decoding modules, so that
-	 * they could pause when there is no capture buffer available and
-	 * resume on this notification.
 	 */
 	if (sess->fmt_out->pixfmt == V4L2_PIX_FMT_VP9) {
 		if (codec_ops->num_pending_bufs)
@@ -374,8 +370,13 @@ void esparser_queue_all_src(struct work_struct *work)
 	struct v4l2_m2m_buffer *buf, *n;
 	struct amvdec_session *sess =
 		container_of(work, struct amvdec_session, esparser_queue_work);
+	struct amvdec_codec_ops *codec_ops;
 
 	mutex_lock(&sess->lock);
+	codec_ops = sess->fmt_out->codec_ops;
+	if (sess->priv && codec_ops->dst_buf_queued)
+		codec_ops->dst_buf_queued(sess);
+
 	v4l2_m2m_for_each_src_buf_safe(sess->m2m_ctx, buf, n) {
 		if (sess->should_stop)
 			break;
diff --git a/drivers/staging/media/meson/vdec/vdec.h b/drivers/staging/media/meson/vdec/vdec.h
index 9af51da76..978c5d212 100644
--- a/drivers/staging/media/meson/vdec/vdec.h
+++ b/drivers/staging/media/meson/vdec/vdec.h
@@ -122,6 +122,7 @@ struct amvdec_ops {
  *	     in pair with @can_recycle
  * @drain: optional call if the codec has a custom way of draining
  * @resume: optional call to resume after a resolution change
+ * @dst_buf_queued: optional call to go on if the decoder lacked a dst buffer
  * @eos_sequence: optional call to get an end sequence to send to esparser
  *		  for flush. Mutually exclusive with @drain.
  * @isr: mandatory call when the ISR triggers
@@ -137,6 +138,7 @@ struct amvdec_codec_ops {
 	void (*recycle)(struct amvdec_core *core, u32 buf_idx);
 	void (*drain)(struct amvdec_session *sess);
 	void (*resume)(struct amvdec_session *sess);
+	void (*dst_buf_queued)(struct amvdec_session *sess);
 	const u8 * (*eos_sequence)(u32 *len);
 	irqreturn_t (*isr)(struct amvdec_session *sess);
 	irqreturn_t (*threaded_isr)(struct amvdec_session *sess);
-- 
2.43.0


