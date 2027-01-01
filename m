Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 11F7B606A689
	for <linux-arm-kernel@archiver.kernel.org>; Fri,  1 Jan 2027 17:49:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=DmLMMoMU;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kBI9k2Zs
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Cc:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Content-Transfer-Encoding:Content-Type:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=W6hfgiSterTllrlqR75N3MxPrkacsH1Ghz6QuCCxujs=; b=DmLMMoMU56e11ZEkIWQ7RqJSxh
	ZeLiPjbQJjOmz/Jd/xyZZkpWEzhN5jPXp2qKKLkHLYV47mtAnQ5aSE9tn3Y3tULaszfZkmU5qWqAG
	4dzg7Obi/i8Rrxtsb8Wzy9YFqCxf4xJPx3ljNDAnlCowGiPITO4RDvJGKjbSHBGK18t3amo8+6V48
	nvfcbElEQaF0DGZ86RrZFMiYffjR91IvDBfrf4ktYrjx6iE5KhSDoJKMu1Wg74L94HeEymemfZo6H
	A/eVnPsSGJmn+2tAoFUEyffEQ5tR/IWYpz0QS6KUK4pnELTu7+jWQiecLi/j2wQnu5F/Axp1zvnLC
	LoKbzIJQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.3 #2 (Red Hat Linux))
	id 1xjgkN-00000001k9W-2osQ;
	Fri, 01 Jan 2027 17:48:59 +0000
Received: from mail-wm1-x335.google.com ([2a00:1450:4864:20::335])
	by bombadil.infradead.org with esmtps (Exim 4.100.3 #2 (Red Hat Linux))
	id 1xjgjL-00000001jWl-3EyC
	for linux-arm-kernel@lists.infradead.org;
	Fri, 01 Jan 2027 17:48:23 +0000
Received: by mail-wm1-x335.google.com with SMTP id 5b1f17b1804b1-4a2000d5fb1so45411525e9.1
        for <linux-arm-kernel@lists.infradead.org>; Fri, 01 Jan 2027 09:47:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798825660; x=1799430460; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=W6hfgiSterTllrlqR75N3MxPrkacsH1Ghz6QuCCxujs=;
        b=kBI9k2ZsOGIVb+/QytQLxYRRQ6S2leyEWGbwODkD/wl+BmYi4CTraUWBCYxAHzwjFc
         vzchLNuOoFkWF3aeMXo/xcQWJltqxjIaZcNEEWMj4SusCb+LXK3LEN3eDX070zrD7sJL
         NwumbLZWGuN5u4X6nnOYL32HPtJYxC4juJ6M1hAJ4jnHoJ6maakVsUKpSrz4E+xfd9ei
         v2+l+uS7i+uMJJL4dt0fj9wW7ivF+LBN1c8ssiY2jOxxt6a5wAPPkc2DFOxsA5JhHpjR
         OFysHbw7keTt0Okc3Vh7Q13BcXhpsdr3J8g6iqJIdqgW2DZQbehZ/PSHpgAp5gJfkGDY
         axkA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798825660; x=1799430460;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=W6hfgiSterTllrlqR75N3MxPrkacsH1Ghz6QuCCxujs=;
        b=WFU6kztSYcUd/fyvPN3MgEmCWukO+TAfT8N6yWu4QE1hiZfs8vfXkUYOJvXgK7Vs5S
         GsRUL+SdX1VZlPL6rsVMRhzKXLbyTHKJu5TYrMK/DfbTzJ5A3gyLo2fjj8uMRKwjDmva
         jcqu4AfC+r6B9VEpmLVlE7Btq42J95060rcLj99a/ZFCb64CVlXe3e0IahDpMCGwTMC7
         XRJh/Ds69ic0Uj2/CrH+/PLiJazbqz6CGrO9hxwFQVQs6GC5nY2lCBZ0fSm/kPMg38gN
         L62Neqj/XXF42YsPHYsiO0d4vFgm3aLLeKSQuyuofAsQEOI1W1MJGY9ZmGN+45x1sY16
         cyZw==
X-Forwarded-Encrypted: i=1; AL+hErFmawFD/9p7mbYSoT7xutjGuWKzSzIoSAfDq6NPBQNh8zxtFEbjyZfFgL/jWfy9obeGv9MZzCnWtBojg60DRHSC@lists.infradead.org
X-Gm-Message-State: AB4q+uGVy85D8jklORKzDK5ad0+xF3FoXg3T7SsyfFsIwV5uZ5JJfRhg
	ouSEK+mTbYrA3TTvmPsyhGrv1Ovvcj1mJodNMwoso/hgIBR5+WXKeBMk
X-Gm-Gg: AZFdTZesbA1ri1ZiYIlUKm/ZDpi7ePU01CeHKyDMTW/oFGMsqJOCFMfJfFcp6H6kWm3
	VScrOTr063WHYEVRslbgNzvTT+CQcpNzUNb2IkB5I/QRDd+uY6GTe5xkM/ZXh7ZblM4Hkrry9sO
	tvAnU74gcXfVBkTIhDVw6Q3ibIjZJIUlJTTPc8EXmCAnlwX4XjecZfj/6uX9SFblf3psfypCtvj
	0GyPwugkz0tFbYn1jI+QT0M05lIEgsJH0wHsoBn81GIpPqjPikQy9NF+w4Wl/TnYuJ4NR+dnF/+
	SEKM609ypAxsdJgwHMKuKUj+dXhNujccO3qw8AANjDiVUi1PWgzSaXbGt1DRxooryKFq9nRlBPx
	nk9NY0rP/IdElEeU/6Ggz0eJq3s7cdxuoTHuDtbIB1hRfrt2S3cx9ye+Qasw45+d51jKBDDuPlE
	DUF+BodXoC8JDHx6QaMteR+9Qr+Frm5Ht1fSnw1Drp3s9xbLoBlmmlaiWPwlk0nv8PBMFxKEceP
	kL0/1/Y3n6PTUDPUKNKPTbnyzlfB0FkTj1w3RUuUzkyn6c/UBPnv0CGLQQr02Mm6ikyNB8dFdhm
	NYQbS8KY/+ilN4z9ywcierGKEefBztM6XwFns6BweSY80h0tNQ/1/fe8DbW2MOnAi5FeX6YRFxX
	KNRuZzXeE9ATyYC2ShRE=
X-Received: by 2002:a05:600c:4ecd:b0:4bd:bb06:c608 with SMTP id 5b1f17b1804b1-4bdcf8b8dfemr545220195e9.27.1798825659936;
        Fri, 01 Jan 2027 09:47:39 -0800 (PST)
Received: from DESKTOP-OSK5VOE ([2a01:e0a:d10:7e20:e1a8:a691:7fba:7056])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb0dd40a5sm945066925e9.1.2027.01.01.09.47.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 01 Jan 2027 09:47:39 -0800 (PST)
From: =?UTF-8?q?St=C3=A9phane=20ANCELOT?= <sancelot88@gmail.com>
To: linux-media@vger.kernel.org
Subject: [PATCH 05/10] media: meson: vdec: vp9: handle show_existing_frame
Date: Fri,  1 Jan 2027 18:46:54 +0100
Message-ID: <20270101174659.883-6-sancelot88@gmail.com>
X-Mailer: git-send-email 2.53.0.windows.1
In-Reply-To: <20270101174659.883-1-sancelot88@gmail.com>
References: <20270101174659.883-1-sancelot88@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20270101_094805_736820_16DD94C2 
X-CRM114-Status: GOOD (  21.93  )
X-Spam-Score: -1.9 (-)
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

A header with show_existing_frame has no picture to decode: it shows a
frame that was decoded before, usually a hidden one. The driver only logs
it, then takes a new buffer and decodes into it with stale parameters. The
output is wrong, and so are the references of what follows.

Output the frame of the reference map instead, after the last decoded one,
and go to the next header. The references and the previous frame do not
change.

If the frame was already output, its buffer belongs to userspace and it is
not shown again. Drop the timestamp, so that the next pictures keep
theirs.

The analysis, the patch and this text were written with an AI assistant
(Claude Code).

Fixes: 00c43088aa68 ("media: meson: vdec: add VP9 decoder support")
Signed-off-by: Stéphane ANCELOT <sancelot88@gmail.com>
---
 drivers/staging/media/meson/vdec/codec_vp9.c  | 80 ++++++++++++++-----
 .../staging/media/meson/vdec/vdec_helpers.c   | 20 +++++
 .../staging/media/meson/vdec/vdec_helpers.h   |  7 ++
 3 files changed, 85 insertions(+), 22 deletions(-)

diff --git a/drivers/staging/media/meson/vdec/codec_vp9.c b/drivers/staging/media/meson/vdec/codec_vp9.c
index 067c06fac..5dfd44e9e 100644
--- a/drivers/staging/media/meson/vdec/codec_vp9.c
+++ b/drivers/staging/media/meson/vdec/codec_vp9.c
@@ -1240,16 +1240,6 @@ static struct vp9_frame *codec_vp9_get_new_frame(struct amvdec_session *sess)
 	return new_frame;
 }
 
-static void codec_vp9_show_existing_frame(struct codec_vp9 *vp9)
-{
-	union rpm_param *param = &vp9->rpm_param;
-
-	if (!param->p.show_existing_frame)
-		return;
-
-	pr_debug("showing frame %u\n", param->p.frame_to_show_idx);
-}
-
 static bool codec_vp9_is_ref(struct codec_vp9 *vp9, struct vp9_frame *frame);
 
 static void codec_vp9_rm_noshow_frame(struct amvdec_session *sess)
@@ -1258,7 +1248,8 @@ static void codec_vp9_rm_noshow_frame(struct amvdec_session *sess)
 	struct vp9_frame *tmp, *n;
 
 	list_for_each_entry_safe(tmp, n, &vp9->ref_frames_list, list) {
-		if (tmp->show)
+		/* Userspace has the buffer if it was shown later on */
+		if (tmp->show || tmp->done)
 			continue;
 
 		/*
@@ -1295,15 +1286,13 @@ static void codec_vp9_process_frame(struct amvdec_session *sess)
 	if (!vp9->cur_frame)
 		return;
 
-	pr_debug("frame %d: type: %08X; show_exist: %u; show: %u, intra_only: %u\n",
-		 vp9->cur_frame->index,
-		 param->p.frame_type, param->p.show_existing_frame,
+	pr_debug("frame %d: type: %08X; show: %u, intra_only: %u\n",
+		 vp9->cur_frame->index, param->p.frame_type,
 		 param->p.show_frame, param->p.intra_only);
 
 	if (param->p.frame_type != KEY_FRAME)
 		codec_vp9_sync_ref(vp9);
 	codec_vp9_update_next_ref(vp9);
-	codec_vp9_show_existing_frame(vp9);
 
 	if (codec_hevc_use_mmu(core->platform->revision, sess->pixfmt_cap,
 			       vp9->is_10bit))
@@ -1452,21 +1441,34 @@ static bool codec_vp9_is_ref(struct codec_vp9 *vp9, struct vp9_frame *frame)
 	return false;
 }
 
+static void codec_vp9_frame_done(struct amvdec_session *sess,
+				 struct vp9_frame *frame)
+{
+	struct codec_vp9 *vp9 = sess->priv;
+
+	if (frame->done)
+		return;
+
+	pr_debug("Doning %u\n", frame->index);
+	amvdec_dst_buf_done(sess, frame->vbuf, V4L2_FIELD_NONE);
+	frame->done = 1;
+	vp9->frames_num--;
+}
+
 static void codec_vp9_show_frame(struct amvdec_session *sess)
 {
 	struct codec_vp9 *vp9 = sess->priv;
 	struct vp9_frame *tmp, *n;
 
 	list_for_each_entry_safe(tmp, n, &vp9->ref_frames_list, list) {
-		if (!tmp->show || tmp == vp9->cur_frame)
+		if (tmp == vp9->cur_frame)
 			continue;
 
-		if (!tmp->done) {
-			pr_debug("Doning %u\n", tmp->index);
-			amvdec_dst_buf_done(sess, tmp->vbuf, V4L2_FIELD_NONE);
-			tmp->done = 1;
-			vp9->frames_num--;
-		}
+		if (tmp->show)
+			codec_vp9_frame_done(sess, tmp);
+
+		if (!tmp->done)
+			continue;
 
 		if (codec_vp9_is_ref(vp9, tmp) || tmp == vp9->prev_frame)
 			continue;
@@ -1477,6 +1479,35 @@ static void codec_vp9_show_frame(struct amvdec_session *sess)
 	}
 }
 
+/*
+ * Nothing to decode: output a frame that was hidden so far. The references and
+ * the previous frame stay the same for the next frame.
+ */
+static void codec_vp9_show_existing_frame(struct amvdec_session *sess)
+{
+	struct codec_vp9 *vp9 = sess->priv;
+	union rpm_param *param = &vp9->rpm_param;
+	int idx = vp9->ref_frame_map[param->p.frame_to_show_idx & 0x7];
+	struct vp9_frame *tmp, *frame;
+
+	/* The last decoded frame is complete, and comes first */
+	list_for_each_entry(tmp, &vp9->ref_frames_list, list)
+		if (tmp->show)
+			codec_vp9_frame_done(sess, tmp);
+
+	frame = codec_vp9_get_frame_by_idx(vp9, idx);
+	if (frame && !frame->done) {
+		codec_vp9_frame_done(sess, frame);
+	} else {
+		/* Missing, or already given to userspace: one output less */
+		dev_dbg(sess->core->dev, "Can't show frame %d\n", idx);
+		amvdec_drop_ts(sess);
+	}
+
+	/* Go to the next frame */
+	amvdec_write_dos(sess->core, VP9_DEC_STATUS_REG, VP9_10B_DECODE_SLICE);
+}
+
 static void vp9_tree_merge_probs(unsigned int *prev_prob,
 				 unsigned int *cur_prob,
 				 int coef_node_start, int tree_left,
@@ -2167,6 +2198,11 @@ static irqreturn_t codec_vp9_threaded_isr(struct amvdec_session *sess)
 	codec_vp9_update_ref(vp9);
 
 	codec_vp9_fetch_rpm(sess);
+	if (vp9->rpm_param.p.show_existing_frame) {
+		codec_vp9_show_existing_frame(sess);
+		goto unlock;
+	}
+
 	if (codec_vp9_process_rpm(vp9)) {
 		vp9->resume_now = false;
 		WRITE_ONCE(vp9->src_change_task, current);
diff --git a/drivers/staging/media/meson/vdec/vdec_helpers.c b/drivers/staging/media/meson/vdec/vdec_helpers.c
index f02c21d5a..633d04f62 100644
--- a/drivers/staging/media/meson/vdec/vdec_helpers.c
+++ b/drivers/staging/media/meson/vdec/vdec_helpers.c
@@ -270,6 +270,26 @@ void amvdec_remove_ts(struct amvdec_session *sess, u64 ts)
 }
 EXPORT_SYMBOL_GPL(amvdec_remove_ts);
 
+void amvdec_drop_ts(struct amvdec_session *sess)
+{
+	struct amvdec_timestamp *tmp;
+	unsigned long flags;
+
+	spin_lock_irqsave(&sess->ts_spinlock, flags);
+	tmp = list_first_entry_or_null(&sess->timestamps,
+				       struct amvdec_timestamp, list);
+	if (tmp)
+		list_del(&tmp->list);
+	spin_unlock_irqrestore(&sess->ts_spinlock, flags);
+
+	if (!tmp)
+		return;
+
+	kfree(tmp);
+	atomic_dec(&sess->esparser_queued_bufs);
+}
+EXPORT_SYMBOL_GPL(amvdec_drop_ts);
+
 static void dst_buf_done(struct amvdec_session *sess,
 			 struct vb2_v4l2_buffer *vbuf,
 			 u32 field, u64 timestamp,
diff --git a/drivers/staging/media/meson/vdec/vdec_helpers.h b/drivers/staging/media/meson/vdec/vdec_helpers.h
index 4bf3e61d0..8f53c11dc 100644
--- a/drivers/staging/media/meson/vdec/vdec_helpers.h
+++ b/drivers/staging/media/meson/vdec/vdec_helpers.h
@@ -60,6 +60,13 @@ int amvdec_add_ts(struct amvdec_session *sess, u64 ts,
 		  struct v4l2_timecode tc, u32 offset, u32 flags);
 void amvdec_remove_ts(struct amvdec_session *sess, u64 ts);
 
+/**
+ * amvdec_drop_ts() - Forget the oldest timestamp, no picture comes out for it
+ *
+ * @sess: current session
+ */
+void amvdec_drop_ts(struct amvdec_session *sess);
+
 /**
  * amvdec_set_par_from_dar() - Set Pixel Aspect Ratio from Display Aspect Ratio
  *
-- 
2.43.0


