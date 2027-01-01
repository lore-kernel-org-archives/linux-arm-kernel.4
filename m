Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B810E606A684
	for <linux-arm-kernel@archiver.kernel.org>; Fri,  1 Jan 2027 17:48:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=C/yNKpQy;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=desiato.20200630 header.b=SsBzbM76;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RhS8WEzx
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Cc:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Content-Transfer-Encoding:Content-Type:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=3WuLDDwlYvMHJQMJKhbutYGo6ackS+XF963a5FPvnuA=; b=C/yNKpQy/9rsYLFGRd//w+cH81
	IIrp7P88mq8lxrm6ZWlML7TXn9gaDDCKETYwO6vtIRsaJ+FlN0tWskH0AwQAq9a8HRuegWb8JsQhf
	IDW9rqf45Hl/aa15huQ1nzqxADgrnEQbVdlYuU+a7707aY+LFGeDXhTLmSx9zfuF2vBWeHMtjD2fY
	99quwBweneJqsMqZ/3Attq3nCrFgLyzPDoG8minG0XOSsyxhoOq/SaCFfvHw9CoZTOFiYEksp8LK1
	d9QTcmu4CDxjA3xsTzHSdgUTECanjKoFZK5DzAXTlTPC0LKWvtWWvTNIk8HfIe829HqGq5+F93iyE
	vZTMqKuA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.3 #2 (Red Hat Linux))
	id 1xjgja-00000001jdh-2QD3;
	Fri, 01 Jan 2027 17:48:10 +0000
Received: from desiato.infradead.org ([2001:8b0:10b:1:d65d:64ff:fe57:4e05])
	by bombadil.infradead.org with esmtps (Exim 4.100.3 #2 (Red Hat Linux))
	id 1xjgjJ-00000001jXT-2YpL
	for linux-arm-kernel@bombadil.infradead.org;
	Fri, 01 Jan 2027 17:48:05 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=desiato.20200630; h=Content-Transfer-Encoding:Content-Type
	:MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Sender:Reply-To:Content-ID:Content-Description;
	bh=3WuLDDwlYvMHJQMJKhbutYGo6ackS+XF963a5FPvnuA=; b=SsBzbM76p+1ZaoB2juiADBAHXI
	iI1CU0xHA6/F7hL+Xy0PRWBzyA3gz/Os3x/FSSWxyOCNrygDhFlUmlj1U8h0XvZAT9u0FDbA27CDC
	5ZuwSlB8wPF2hJlTlTG0cGBGZTNKDz7WDItBiTpMBuDjwm+XQ9tMIbL2zpk99tBhAxwcJ7ppWwH6C
	NVjLJGKb+IZqxgeOsPaBCenFvCqmXtvctvmNzfjmOn3FwILelFM+zQmsuQ2ybRrQRrnnefIm5SQEr
	ajBcstUeFJdjoiscwYlKejBWJ17U7IG1k5OymCtTBhQwHdwnxvQ1a1EwDhRZoOEn/8Y1nXojlgVoK
	vEtFHXyw==;
Received: from mail-wm1-x329.google.com ([2a00:1450:4864:20::329])
	by desiato.infradead.org with esmtps (Exim 4.100.3 #2 (Red Hat Linux))
	id 1xjgjG-0000000HUZK-3f1A
	for linux-arm-kernel@lists.infradead.org;
	Fri, 01 Jan 2027 17:47:52 +0000
Received: by mail-wm1-x329.google.com with SMTP id 5b1f17b1804b1-4bb64ef5a00so56818955e9.3
        for <linux-arm-kernel@lists.infradead.org>; Fri, 01 Jan 2027 09:47:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798825670; x=1799430470; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=3WuLDDwlYvMHJQMJKhbutYGo6ackS+XF963a5FPvnuA=;
        b=RhS8WEzx+kxx7uv2DxEqmSYCzEyHL3ehkqoFVaUI+KVBqAd/WZ/6K6MBtaEtFgZe/7
         rp0dc2OwaCQPkf/mIMWc0T4W/Wdw26VrT5Y1r0hbng12QWI2GwtMg7zwKS5GQ2RzjEBG
         5YzMYW8wi7iKPXqmTA4dvxHv8ByneYSkSuHsBJ1/e4I0nwie5vld4AeOn8hivyCE0NVC
         X2XFm56mI2X/8twre3EpMKIz2iEt7/JxjnJBWLZBUGQbdhJaUpz7YldO69zVwlITxx9x
         DI971GysSzyBDkxmq3wXmCHb2mgOBlX9OTEsEmWkrzGCVZu1iNIT4F6HRn1XH8UROQco
         AXiA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798825670; x=1799430470;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=3WuLDDwlYvMHJQMJKhbutYGo6ackS+XF963a5FPvnuA=;
        b=tsJdvapsQqtcFALi9NG7bmT6jC45BUUoHLcRP3jlvYhXQ8APGK+JV0hQhvmgUT6N1m
         7Yrn1rHg4lfOSZg2MSv+u5T6vUACdX1oNLTTaSBmEV0LWARm0NRGZiwlXs/oUkIqgvkz
         lsqGeXFFtb/cKQhPpH/QMjdR60cg2TYJE/qDnZgeoYQAMUPBRNLOPI3aw75BW0mfe4cj
         R2nV0fu6vS+F0AprD3NDKF/sAe1T5tNGZBhwGePgTkSNKocA8O9uXrywE5J4OLi9/2qz
         RQpP3FhtS9V3lx019UG3jgEAC3DeYa/JLH1xGl5haiZPnp/Th1uwgsZtLoXPgVjAsFjI
         JClg==
X-Forwarded-Encrypted: i=1; AL+hErEBOK2kXEseKKJQHz4H1tEnqX+oB8EiQuo0sSX0fAxbEDWzsePO8ytyednhav8iIHftDRfynM8bCjAykgnVMnSW@lists.infradead.org
X-Gm-Message-State: AB4q+uHpnoft9nIQFdUagH3kNSPrcgs2hZ6wPc9wW2c8Y1U6N5fHLDrp
	VOIuq55ur4P5vJQu2pG26rXA4l7Zdnsqo712KuYWyYqtzOtSU34+hpuu
X-Gm-Gg: AZFdTZd/pWGNkV/Y12L5ruLb+Do1i4rynAnY4WEPoRmRLSuoYXu9uYZZwzs/zw2X6p5
	8B/dwoASunBSt2pRiqxv863qxiLJSn+ikSrOTF3JziNIZm2H7osLeBWYkQeRGAvF5uabPX+utdI
	VtD15VR+W7WmQJQlQA60fWZ9qv5/oR7GijiaF1JT2VFgGMkii6witfHdsmzl+bDYvF3r+vlAkCG
	pdaNZ+rdFhFCbNyV6bAjbAij8WAKiKVU/U21SfVcoQwdedL8GlfyF50AaADuadWzMQr4XXsWY8K
	T+f/Ugl5X0hbzbLsM87Q/m81A52NxKHnNwsupaq9bO4z1efXVIRy/dNR7APjMgWQWKRMhqIry0w
	9ntVgubC/Qn3VRZ33AFR+X9lN78vZONJe0ch/SPozNPrHrT0v8FaK8NJaSNDffN37aiVQt5R35Q
	foUSVm6VL6uJN6/GlFqktEYbE8DSrQm4WbD3/labrhCSTdu1DtYDlbZOYjrF5lEGCUmsncCGHWF
	kdGxG6umNpUoBqO6JCpNYOQFJwptdQivv5o4f9qdS4mqMdn55ELkLQMMKkYzj3j1oXpDzm41fmQ
	5/vm64pgljCwezz5G/CRodVdPoyXG2wZFaPae2OJRy86cBn86YoETol2ZF7LbZyHO150+jBq/21
	DwOhp7ORb1PFnVFTkiUgDQoASRt+CiPWq0nqOi9Br
X-Received: by 2002:a05:600c:a00e:b0:4bd:98d7:bc3e with SMTP id 5b1f17b1804b1-4bdcf8b222bmr542137275e9.24.1798825669581;
        Fri, 01 Jan 2027 09:47:49 -0800 (PST)
Received: from DESKTOP-OSK5VOE ([2a01:e0a:d10:7e20:e1a8:a691:7fba:7056])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb0dd40a5sm945066925e9.1.2027.01.01.09.47.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 01 Jan 2027 09:47:49 -0800 (PST)
From: =?UTF-8?q?St=C3=A9phane=20ANCELOT?= <sancelot88@gmail.com>
To: linux-media@vger.kernel.org
Subject: [PATCH 10/10] media: meson: vdec: vp9: show existing frames without the firmware
Date: Fri,  1 Jan 2027 18:46:59 +0100
Message-ID: <20270101174659.883-11-sancelot88@gmail.com>
X-Mailer: git-send-email 2.53.0.windows.1
In-Reply-To: <20270101174659.883-1-sancelot88@gmail.com>
References: <20270101174659.883-1-sancelot88@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20270101_174751_014216_AEC35866 
X-CRM114-Status: GOOD (  31.33  )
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

A packet with show_existing_frame has a single byte, and nothing to
decode. The firmware often misses the header of the frame that follows:
that frame is lost, and the next ones are wrong up to the next key frame.
In 46 recorded runs of a clip with 279 such packets, 26 frames were lost,
21 of them right after such a packet. Why the firmware does this is not
known.

Do not send these packets to the firmware. Keep the reference to show with
the timestamp, which is in output order, and output the frame once all
that comes before it is complete. Do the same in a flush, where no header
follows, and forget the current and previous frames there: they are freed.

A show_existing_frame inside a larger packet still goes to the firmware.

The analysis, the patch and this text were written with an AI assistant
(Claude Code).

Fixes: 00c43088aa68 ("media: meson: vdec: add VP9 decoder support")
Signed-off-by: Stéphane ANCELOT <sancelot88@gmail.com>
---
 drivers/staging/media/meson/vdec/codec_vp9.c  | 60 ++++++++++++-------
 drivers/staging/media/meson/vdec/esparser.c   | 31 +++++++++-
 drivers/staging/media/meson/vdec/vdec.h       |  2 +
 .../staging/media/meson/vdec/vdec_helpers.c   | 21 ++++++-
 .../staging/media/meson/vdec/vdec_helpers.h   | 12 +++-
 5 files changed, 100 insertions(+), 26 deletions(-)

diff --git a/drivers/staging/media/meson/vdec/codec_vp9.c b/drivers/staging/media/meson/vdec/codec_vp9.c
index 908de0e04..fb49c16b8 100644
--- a/drivers/staging/media/meson/vdec/codec_vp9.c
+++ b/drivers/staging/media/meson/vdec/codec_vp9.c
@@ -672,26 +672,30 @@ vp9_loop_filter_frame_init(struct amvdec_core *core, struct segmentation *seg,
 	}
 }
 
+static void codec_vp9_update_ref(struct codec_vp9 *vp9);
+static void codec_vp9_show_refs(struct amvdec_session *sess);
+
 static void codec_vp9_flush_output(struct amvdec_session *sess)
 {
 	struct codec_vp9 *vp9 = sess->priv;
 	struct vp9_frame *tmp, *n;
 
 	mutex_lock(&vp9->lock);
+	/* No header follows the last frame: it may still have to be shown */
+	codec_vp9_update_ref(vp9);
+	codec_vp9_show_refs(sess);
+
 	list_for_each_entry_safe(tmp, n, &vp9->ref_frames_list, list) {
 		if (!tmp->done) {
-			if (tmp->show)
-				amvdec_dst_buf_done(sess, tmp->vbuf,
-						    V4L2_FIELD_NONE);
-			else
-				v4l2_m2m_buf_queue(sess->m2m_ctx, tmp->vbuf);
-
+			v4l2_m2m_buf_queue(sess->m2m_ctx, tmp->vbuf);
 			vp9->frames_num--;
 		}
 
 		list_del(&tmp->list);
 		kfree(tmp);
 	}
+	vp9->cur_frame = NULL;
+	vp9->prev_frame = NULL;
 
 	/* The references are gone: do not start the picture that waits */
 	vp9->wait_buf = false;
@@ -1496,23 +1500,13 @@ static void codec_vp9_show_frame(struct amvdec_session *sess)
 	}
 }
 
-/*
- * Nothing to decode: output a frame that was hidden so far. The references and
- * the previous frame stay the same for the next frame.
- */
-static void codec_vp9_show_existing_frame(struct amvdec_session *sess)
+/* Output a frame that was hidden so far */
+static void codec_vp9_show_ref(struct amvdec_session *sess, int ref)
 {
 	struct codec_vp9 *vp9 = sess->priv;
-	union rpm_param *param = &vp9->rpm_param;
-	int idx = vp9->ref_frame_map[param->p.frame_to_show_idx & 0x7];
-	struct vp9_frame *tmp, *frame;
-
-	/* The last decoded frame is complete, and comes first */
-	list_for_each_entry(tmp, &vp9->ref_frames_list, list)
-		if (tmp->show)
-			codec_vp9_frame_done(sess, tmp);
+	int idx = vp9->ref_frame_map[ref & 0x7];
+	struct vp9_frame *frame = codec_vp9_get_frame_by_idx(vp9, idx);
 
-	frame = codec_vp9_get_frame_by_idx(vp9, idx);
 	if (frame && !frame->done) {
 		codec_vp9_frame_done(sess, frame);
 	} else {
@@ -1520,9 +1514,25 @@ static void codec_vp9_show_existing_frame(struct amvdec_session *sess)
 		dev_dbg(sess->core->dev, "Can't show frame %d\n", idx);
 		amvdec_drop_ts(sess);
 	}
+}
+
+/*
+ * The last decoded frame is complete. Output it, then the references that the
+ * packets right after it ask to show: these never went to the firmware. The
+ * references and the previous frame stay the same for the next frame.
+ */
+static void codec_vp9_show_refs(struct amvdec_session *sess)
+{
+	struct codec_vp9 *vp9 = sess->priv;
+	struct vp9_frame *tmp;
+	int ref;
+
+	list_for_each_entry(tmp, &vp9->ref_frames_list, list)
+		if (tmp->show)
+			codec_vp9_frame_done(sess, tmp);
 
-	/* Go to the next frame */
-	amvdec_write_dos(sess->core, VP9_DEC_STATUS_REG, VP9_10B_DECODE_SLICE);
+	while ((ref = amvdec_next_show_ref(sess)) >= 0)
+		codec_vp9_show_ref(sess, ref);
 }
 
 static void vp9_tree_merge_probs(unsigned int *prev_prob,
@@ -2234,6 +2244,7 @@ static irqreturn_t codec_vp9_threaded_isr(struct amvdec_session *sess)
 
 	vp9->prev_frame = vp9->cur_frame;
 	codec_vp9_update_ref(vp9);
+	codec_vp9_show_refs(sess);
 
 	codec_vp9_fetch_rpm(sess);
 	if (!vp9->has_keyframe && !codec_vp9_is_keyframe(vp9)) {
@@ -2243,7 +2254,10 @@ static irqreturn_t codec_vp9_threaded_isr(struct amvdec_session *sess)
 	vp9->has_keyframe = true;
 
 	if (vp9->rpm_param.p.show_existing_frame) {
-		codec_vp9_show_existing_frame(sess);
+		/* Not a packet of its own. Show it, and go to the next frame */
+		codec_vp9_show_ref(sess, vp9->rpm_param.p.frame_to_show_idx);
+		amvdec_write_dos(core, VP9_DEC_STATUS_REG,
+				 VP9_10B_DECODE_SLICE);
 		goto unlock;
 	}
 
diff --git a/drivers/staging/media/meson/vdec/esparser.c b/drivers/staging/media/meson/vdec/esparser.c
index 4a3a892ec..7d320d99e 100644
--- a/drivers/staging/media/meson/vdec/esparser.c
+++ b/drivers/staging/media/meson/vdec/esparser.c
@@ -287,6 +287,27 @@ static u32 esparser_get_offset(struct amvdec_session *sess)
 	return offset;
 }
 
+/*
+ * A VP9 packet of a single byte has show_existing_frame set: there is nothing
+ * to decode. The firmware often misses the header that follows such a packet,
+ * so the driver shows the frame itself. Returns the reference, or -1.
+ */
+static int esparser_vp9_show_ref(struct amvdec_session *sess,
+				 struct vb2_buffer *vb, u32 payload_size)
+{
+	const u8 *vaddr;
+
+	if (sess->fmt_out->pixfmt != V4L2_PIX_FMT_VP9 || payload_size != 1)
+		return -1;
+
+	/* frame_marker = 2, profile 0 to 2, show_existing_frame = 1 */
+	vaddr = vb2_plane_vaddr(vb, 0);
+	if (!vaddr || (*vaddr & 0xc8) != 0x88 || (*vaddr & 0x30) == 0x30)
+		return -1;
+
+	return *vaddr & 0x7;
+}
+
 static int
 esparser_queue(struct amvdec_session *sess, struct vb2_v4l2_buffer *vbuf)
 {
@@ -297,6 +318,7 @@ esparser_queue(struct amvdec_session *sess, struct vb2_v4l2_buffer *vbuf)
 	u32 payload_size = vb2_get_plane_payload(vb, 0);
 	dma_addr_t phy = vb2_dma_contig_plane_dma_addr(vb, 0);
 	u32 num_dst_bufs = 0;
+	int show_ref = esparser_vp9_show_ref(sess, vb, payload_size);
 	u32 offset;
 	u32 pad_size;
 
@@ -322,7 +344,8 @@ esparser_queue(struct amvdec_session *sess, struct vb2_v4l2_buffer *vbuf)
 
 	offset = esparser_get_offset(sess);
 
-	ret = amvdec_add_ts(sess, vb->timestamp, vbuf->timecode, offset, vbuf->flags);
+	ret = amvdec_add_ts(sess, vb->timestamp, vbuf->timecode, offset,
+			    vbuf->flags, show_ref);
 	if (ret) {
 		v4l2_m2m_buf_done(vbuf, VB2_BUF_STATE_ERROR);
 		return ret;
@@ -335,6 +358,12 @@ esparser_queue(struct amvdec_session *sess, struct vb2_v4l2_buffer *vbuf)
 	vbuf->field = V4L2_FIELD_NONE;
 	vbuf->sequence = sess->sequence_out++;
 
+	if (show_ref >= 0) {
+		atomic_inc(&sess->esparser_queued_bufs);
+		v4l2_m2m_buf_done(vbuf, VB2_BUF_STATE_DONE);
+		return 0;
+	}
+
 	if (sess->fmt_out->pixfmt == V4L2_PIX_FMT_VP9) {
 		payload_size = vp9_update_header(core, vb);
 
diff --git a/drivers/staging/media/meson/vdec/vdec.h b/drivers/staging/media/meson/vdec/vdec.h
index d692da9ec..61bd6c77c 100644
--- a/drivers/staging/media/meson/vdec/vdec.h
+++ b/drivers/staging/media/meson/vdec/vdec.h
@@ -34,6 +34,7 @@ struct amvdec_buffer {
  * @offset: offset in the VIFIFO where the associated packet was written
  * @flags: flags from the v4l2 buffer
  * @used_count: times this timestamp was checked for a match with a dst buffer
+ * @show_ref: VP9 reference to show again, or -1 for a packet to decode
  */
 struct amvdec_timestamp {
 	struct list_head list;
@@ -42,6 +43,7 @@ struct amvdec_timestamp {
 	u32 offset;
 	u32 flags;
 	u32 used_count;
+	int show_ref;
 };
 
 struct amvdec_session;
diff --git a/drivers/staging/media/meson/vdec/vdec_helpers.c b/drivers/staging/media/meson/vdec/vdec_helpers.c
index 633d04f62..824134b87 100644
--- a/drivers/staging/media/meson/vdec/vdec_helpers.c
+++ b/drivers/staging/media/meson/vdec/vdec_helpers.c
@@ -228,7 +228,8 @@ int amvdec_set_canvases(struct amvdec_session *sess,
 EXPORT_SYMBOL_GPL(amvdec_set_canvases);
 
 int amvdec_add_ts(struct amvdec_session *sess, u64 ts,
-		  struct v4l2_timecode tc, u32 offset, u32 vbuf_flags)
+		  struct v4l2_timecode tc, u32 offset, u32 vbuf_flags,
+		  int show_ref)
 {
 	struct amvdec_timestamp *new_ts;
 	unsigned long flags;
@@ -241,6 +242,7 @@ int amvdec_add_ts(struct amvdec_session *sess, u64 ts,
 	new_ts->tc = tc;
 	new_ts->offset = offset;
 	new_ts->flags = vbuf_flags;
+	new_ts->show_ref = show_ref;
 
 	spin_lock_irqsave(&sess->ts_spinlock, flags);
 	list_add_tail(&new_ts->list, &sess->timestamps);
@@ -249,6 +251,23 @@ int amvdec_add_ts(struct amvdec_session *sess, u64 ts,
 }
 EXPORT_SYMBOL_GPL(amvdec_add_ts);
 
+int amvdec_next_show_ref(struct amvdec_session *sess)
+{
+	struct amvdec_timestamp *tmp;
+	unsigned long flags;
+	int ret = -1;
+
+	spin_lock_irqsave(&sess->ts_spinlock, flags);
+	tmp = list_first_entry_or_null(&sess->timestamps,
+				       struct amvdec_timestamp, list);
+	if (tmp)
+		ret = tmp->show_ref;
+	spin_unlock_irqrestore(&sess->ts_spinlock, flags);
+
+	return ret;
+}
+EXPORT_SYMBOL_GPL(amvdec_next_show_ref);
+
 void amvdec_remove_ts(struct amvdec_session *sess, u64 ts)
 {
 	struct amvdec_timestamp *tmp;
diff --git a/drivers/staging/media/meson/vdec/vdec_helpers.h b/drivers/staging/media/meson/vdec/vdec_helpers.h
index 8f53c11dc..761513ceb 100644
--- a/drivers/staging/media/meson/vdec/vdec_helpers.h
+++ b/drivers/staging/media/meson/vdec/vdec_helpers.h
@@ -55,9 +55,19 @@ void amvdec_dst_buf_done_offset(struct amvdec_session *sess,
  * @tc: timecode to add
  * @offset: offset in the VIFIFO where the associated packet was written
  * @flags: the vb2_v4l2_buffer flags
+ * @show_ref: VP9 reference to show again, or -1 for a packet to decode
  */
 int amvdec_add_ts(struct amvdec_session *sess, u64 ts,
-		  struct v4l2_timecode tc, u32 offset, u32 flags);
+		  struct v4l2_timecode tc, u32 offset, u32 flags, int show_ref);
+
+/**
+ * amvdec_next_show_ref() - Reference that the next output has to show again
+ *
+ * @sess: current session
+ *
+ * Returns -1 if the next output comes from a decoded packet.
+ */
+int amvdec_next_show_ref(struct amvdec_session *sess);
 void amvdec_remove_ts(struct amvdec_session *sess, u64 ts);
 
 /**
-- 
2.43.0


