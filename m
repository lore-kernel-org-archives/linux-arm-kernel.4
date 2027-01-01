Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 25715606A683
	for <linux-arm-kernel@archiver.kernel.org>; Fri,  1 Jan 2027 17:48:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=FuSwIyni;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PCaQVK/u
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Cc:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Content-Transfer-Encoding:Content-Type:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=TU0NIg9kxMoNGa+T51WWoMH/8XqPtYzwMvBf/V21FtA=; b=FuSwIyni5qOtBOcwZfpVae+GRJ
	TJkjWsc23KrqLJGub15c3evb/af7U3+qPeR5/wLAH35VQSAuWmi6ltyZL7peKOIC++aDnhmFpfyqy
	RQC80VfALc3AvnWYUnVWWOqF70Aojz4KkYAtA/m924vm3pTJ03vUD9jtYe9cyz3eFaGYMuvthHSOK
	G/J+MJ44/uR6CjHMwQbEje1bLbVgfu69aukjzC4VppYP9F5dKlNBdoicuGfJ5eyeMGDsq5pIxcDu+
	zv7PKXhcV6TkvC2WeI7T6sN2yT3vVsN72+hv5zIcxRKEctilWBXs+ngeFboQnyfymQhqdYY1DtXPO
	Cb1+cfaw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.3 #2 (Red Hat Linux))
	id 1xjgkG-00000001jxe-1amq;
	Fri, 01 Jan 2027 17:48:52 +0000
Received: from mail-wm1-x32d.google.com ([2a00:1450:4864:20::32d])
	by bombadil.infradead.org with esmtps (Exim 4.100.3 #2 (Red Hat Linux))
	id 1xjgjL-00000001jVe-3Edd
	for linux-arm-kernel@lists.infradead.org;
	Fri, 01 Jan 2027 17:48:11 +0000
Received: by mail-wm1-x32d.google.com with SMTP id 5b1f17b1804b1-4bdbf05de88so63728615e9.2
        for <linux-arm-kernel@lists.infradead.org>; Fri, 01 Jan 2027 09:47:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798825655; x=1799430455; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=TU0NIg9kxMoNGa+T51WWoMH/8XqPtYzwMvBf/V21FtA=;
        b=PCaQVK/upmx9tknStB98IBvh3LhdwkX0FrFyFxi4vkYx9aVX0tZpzG+hA/nITJf+BA
         Wlvk7WRjqCuPIl/2wOi+GlGKA0PErBjS4aSNIbXbSeOJpYxHG4YJQaAkmrzCTSY/RBWq
         KccNvio9SKeHkCY1j267VVDemOc5eRwIPascFiyq2oGb7NcQgatdJsAZUkjTf6q8UJUM
         3czxhvOS9kJfXvScx4w99q2TLdkHAFGUUTNB6aQ8J3gkdKFcxpsRC3sxL0yiTdQUJWVO
         rDm/FJy7eWsug4lCbb8HbWJbdLOR/KI18ETXEKeafmLNj0OxotKXifS5wEheH+0FKxo/
         tufw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798825655; x=1799430455;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=TU0NIg9kxMoNGa+T51WWoMH/8XqPtYzwMvBf/V21FtA=;
        b=G3C2Pr/fUFRzjxBaqE9Sqz6M63F7erj/OuqqWsnH/x+hahCqP4Vp8CvzM3ChArAp0S
         wN2LWxjObhLMNkXCYN6AMKSisDS6uCEtdsrifprDVSilOQ06C0aen0y1NSkAKPPo6ID+
         y7cf96lBAG7YViWc8aQquJ0wha2MHTGxK+i1Jh61Gb9cVo6fnSV6Rfnnr2DYQjDYZQke
         8wiFRu3QW6q+bSzOQEq064eP8kC47eYim0JMKDR4zxiYzqXFi8ccD27ZY5gBpAl+0l7t
         WkxyryYhkdMkIHXtSW4UMdCwafRYl7KlsKNOcRbJRMKNUtX8Ln9MJLCThYm8T7vD89Np
         Efqg==
X-Forwarded-Encrypted: i=1; AL+hErGisJA56GP7rD4J44+cmQqbo+AT260exSdMyVcjymaO3vES47C6YAzXcfWHL+hNHWitQ6m5f6Qxw2kIg+jZJ5yH@lists.infradead.org
X-Gm-Message-State: AB4q+uG2+SHGXNvXiMUaRjR2PxkVnE0jLE2I1M+HW3NBHrhvPmk+pidp
	BWAN/RAn59KFiTDkvCQc32KUkRAB8+Nk2HzMpHu2QbTZsgtzEcPrYKxE
X-Gm-Gg: AZFdTZePyqfyKWOtjSeTQFtZ3jYZYf9jsW8XHDMeP/PI9nqgutla77qKxZuqIJzJg6J
	Q9OYIJ39F308Ulp7DoN9Z5BkSgooP/GsX6a7x+HdlnzcXnlgRZqUovjJF2bu5IrUctT21K0i3cB
	2U9phYliVNPDpBRL9kkAmzu0dhM+oOtzqfPQcPloyo3bEyW6GkkfdAjN+azBrvUNIGKLGdum4fd
	QPM0R58quwTFEyx1QDcwi+ctpjOORDVxJWlVSkFqwxLBuhBL2RfGvYrJhH9xcABAJ2uyGrwZyJE
	R7JHN+VF4NUDd1Fhm+LpB7ci/m+cZsbwR8B0wtxClOXJIRLYI9Eh1Cx2gitkA/Fm9Ei1c1njphg
	6CM+oBd0YUq6tmkGOPRWGaCQSFnMoyS6D8Z8L+FileTkf5320h3IbX3ARSmmGTBpif3+xDHiQn3
	BKTWXrjhFoxrrCoFCXuHUI4rQw9IvZOYLdnjVQ1eBkzCJJEralnxrZLqI4o4BcKU6Br3YnRRP5p
	yLR9suyjo+h+YwM2+LJc0vlL6a59jGiIhD6MGRI+BOEhT+7m3JFtu5fxfTfLA0frNtfU9mmooa+
	TR3rs21sYL7suFDtiOUE2Ke18qAZtHxE/WbpPGZgA45woBcF5lSgY28gefpo74MdH7zjdsH7XuV
	KPQ7+h+p39BTPZ0PJKJw=
X-Received: by 2002:a05:600c:3111:b0:4bc:1dce:fa57 with SMTP id 5b1f17b1804b1-4bdcf8c1317mr508411015e9.35.1798825655315;
        Fri, 01 Jan 2027 09:47:35 -0800 (PST)
Received: from DESKTOP-OSK5VOE ([2a01:e0a:d10:7e20:e1a8:a691:7fba:7056])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb0dd40a5sm945066925e9.1.2027.01.01.09.47.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 01 Jan 2027 09:47:35 -0800 (PST)
From: =?UTF-8?q?St=C3=A9phane=20ANCELOT?= <sancelot88@gmail.com>
To: linux-media@vger.kernel.org
Subject: [PATCH 03/10] media: meson: vdec: resume if the CAPTURE buffers already fit
Date: Fri,  1 Jan 2027 18:46:52 +0100
Message-ID: <20270101174659.883-4-sancelot88@gmail.com>
X-Mailer: git-send-email 2.53.0.windows.1
In-Reply-To: <20270101174659.883-1-sancelot88@gmail.com>
References: <20270101174659.883-1-sancelot88@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20270101_094805_714473_FFEC9A21 
X-CRM114-Status: GOOD (  17.27  )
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

The firmware can parse the stream header after userspace allocated its
CAPTURE buffers, but before it starts the queue. amvdec_src_change() then
clears changed_format and waits for new buffers. If the old ones fit,
userspace has no reason to change them: STREAMON does not resume the
decoder, and no picture ever comes. With ffmpeg this happens at random
when a video starts.

Remember the resolution the buffers were allocated for, and resume at
STREAMON if it is still the right one and there are enough of them.

The analysis, the patch and this text were written with an AI assistant
(Claude Code).

Fixes: 3e7f51bd9607 ("media: meson: add v4l2 m2m video decoder driver")
Signed-off-by: Stéphane ANCELOT <sancelot88@gmail.com>
---
 drivers/staging/media/meson/vdec/vdec.c | 17 ++++++++++++++++-
 drivers/staging/media/meson/vdec/vdec.h |  4 ++++
 2 files changed, 20 insertions(+), 1 deletion(-)

diff --git a/drivers/staging/media/meson/vdec/vdec.c b/drivers/staging/media/meson/vdec/vdec.c
index c7c755ea9..7c7c8331b 100644
--- a/drivers/staging/media/meson/vdec/vdec.c
+++ b/drivers/staging/media/meson/vdec/vdec.c
@@ -250,6 +250,8 @@ static int vdec_queue_setup(struct vb2_queue *q, unsigned int *num_buffers,
 		}
 
 		process_num_buffers(q, sess, num_buffers, true);
+		sess->cap_width = sess->width;
+		sess->cap_height = sess->height;
 		break;
 	default:
 		return -EINVAL;
@@ -278,6 +280,19 @@ static void vdec_vb2_buf_queue(struct vb2_buffer *vb)
 	schedule_work(&sess->esparser_queue_work);
 }
 
+/*
+ * The stream header can be parsed while userspace allocates its buffers. If
+ * they fit anyway, userspace has no reason to change them.
+ */
+static bool vdec_cap_fits(struct amvdec_session *sess)
+{
+	return sess->changed_format ||
+	       (sess->cap_width == sess->width &&
+		sess->cap_height == sess->height &&
+		sess->num_dst_bufs >=
+			v4l2_ctrl_g_ctrl(sess->ctrl_min_buf_capture));
+}
+
 static int vdec_start_streaming(struct vb2_queue *q, unsigned int count)
 {
 	struct amvdec_session *sess = vb2_get_drv_priv(q);
@@ -301,7 +316,7 @@ static int vdec_start_streaming(struct vb2_queue *q, unsigned int count)
 
 	if (sess->status == STATUS_NEEDS_RESUME &&
 	    q->type == V4L2_BUF_TYPE_VIDEO_CAPTURE_MPLANE &&
-	    sess->changed_format) {
+	    vdec_cap_fits(sess)) {
 		codec_ops->resume(sess);
 		sess->status = STATUS_RUNNING;
 		return 0;
diff --git a/drivers/staging/media/meson/vdec/vdec.h b/drivers/staging/media/meson/vdec/vdec.h
index 7a5d8e871..9af51da76 100644
--- a/drivers/staging/media/meson/vdec/vdec.h
+++ b/drivers/staging/media/meson/vdec/vdec.h
@@ -209,6 +209,8 @@ enum amvdec_status {
  * @keyframe_found: flag set once a keyframe has been parsed
  * @num_dst_bufs: number of destination buffers
  * @changed_format: the format changed
+ * @cap_width: width when the destination buffers were allocated
+ * @cap_height: height when the destination buffers were allocated
  * @canvas_alloc: array of all the canvas IDs allocated
  * @canvas_num: number of canvas IDs allocated
  * @vififo_vaddr: virtual address for the VIFIFO
@@ -258,6 +260,8 @@ struct amvdec_session {
 	unsigned int keyframe_found;
 	unsigned int num_dst_bufs;
 	unsigned int changed_format;
+	u32 cap_width;
+	u32 cap_height;
 
 	u8 canvas_alloc[MAX_CANVAS];
 	u32 canvas_num;
-- 
2.43.0


