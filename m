Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ACB88606A31F
	for <linux-arm-kernel@archiver.kernel.org>; Fri,  1 Jan 2027 17:49:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=EQ7/8PXx;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qvBFGmzb
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Cc:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Content-Transfer-Encoding:Content-Type:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=1QAn7ES5FSlQp68SGfRkbuU5FqhKQ/cVgaP95H3E+XI=; b=EQ7/8PXxxfsIkF07V43j0iIIzy
	+GXgenBu/cU2HuzKh09qBMmvqx4RUScLYldkhf52F6BQSLG4bL7eYl78mJyz2k/2FCC8WMVM1/WQd
	jvTm3SNCDQBeEbZDiKisGdX69eQ+7cpNXv6BhzCk2D4s83y4qxXx0aEdANH0YV3YFw2yzJECQJPaE
	ZQv87gqONcpE47RM8EtT8GvXLYEnF9+tGOKimRpEl7C+QkpwqYWhwkTU41WhbSj4KZVN4XWKVjan8
	TszVBbROtECDwGqwLY+lj4MeFDMLbbqa1fElwgnT186KqhMMj8XHRkcubtUpoHeFZcdloIxmtV6dw
	Ha0dkI9w==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.3 #2 (Red Hat Linux))
	id 1xjgkL-00000001k4J-0WoA;
	Fri, 01 Jan 2027 17:48:57 +0000
Received: from mail-wm1-x32e.google.com ([2a00:1450:4864:20::32e])
	by bombadil.infradead.org with esmtps (Exim 4.100.3 #2 (Red Hat Linux))
	id 1xjgjL-00000001jWn-3FLv
	for linux-arm-kernel@lists.infradead.org;
	Fri, 01 Jan 2027 17:48:11 +0000
Received: by mail-wm1-x32e.google.com with SMTP id 5b1f17b1804b1-4bdb38d83adso63397795e9.3
        for <linux-arm-kernel@lists.infradead.org>; Fri, 01 Jan 2027 09:47:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798825662; x=1799430462; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=1QAn7ES5FSlQp68SGfRkbuU5FqhKQ/cVgaP95H3E+XI=;
        b=qvBFGmzbfm4Eg4suv4JI+1O9OjnMNOBoCr2D2S+whb8ryvSuLlcvGsiSaLWc+QEzvh
         LdUV0M2Kk12yyRZJxERMPEsgDkTFPHvMqabfuT7gv6qtYuVNDblktbrXItf8ukeonce/
         trdR46O4ukXEfv7tp9zVJTUdWAt7ejqbxiNIPVU1ur/pxbjCnTjbURN2nEahqeanRuI1
         xAgqmWTF9xwYDtN9ubDb1gct9FLr7jnw46QnqS+70SEdIclLUBebSNJG4K+M0dbW/729
         E0vcZKcQ3DbYaGTaZ9LZP99Ah5R0BBPef90/ygcfKBPo3sFebEQU512vuGqBTxrvmEqY
         D+Lw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798825662; x=1799430462;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=1QAn7ES5FSlQp68SGfRkbuU5FqhKQ/cVgaP95H3E+XI=;
        b=VHb9K19FI2DUd+pqU8LLoINCBZgTer58lxY5CmX9/T5SIAZeyev4WI1Z2dQ4Ejuh4h
         +VgdStTn9+HtGCGVXQEce4NMtSpA8G5k1VZtCI3O0OWuGUxSbYi6WhpdbEiuVjmbHopO
         WYUCgZaHZ7WByMAvGQJuPiaVe2ScbZ9KYeptR1X36ImspEHTIxnELcXjYYBLoYZBZYp/
         +KYTwVX4C8gQH+DUgNLn4EgTm/0aM2DKDNHdou3SDyiJ3OFVuav6JoankLn7MPQMNt3P
         ZSY6j8LT3X7u5LzbeNmPg6cozng1TdDbQjDdGwgQ9mwsZ1lwXP5meg5KPbb8Zy0vQan1
         z+Ew==
X-Forwarded-Encrypted: i=1; AL+hErF/o152LWW9oWn7aCaTh9PjVwPP/cJLlsOp4OzNVHr3uP9zVBcJfDdbNe18nwgIZbLCTrBj5hB3JU58yZnuqqMF@lists.infradead.org
X-Gm-Message-State: AB4q+uEVRoW4Npd3Ch0MLMIOIdTvvC+CL6iXCjU0EPS3rvvB5Y9XL25i
	TEuqJNMFlsiY3GvMxf3tFtv3i5ArN7Mm0KMQDT3iLjHLNc1JczoRE+1l
X-Gm-Gg: AZFdTZdUbJDp9qV90iEezzjaTFVYWzOl4DGo3O68LNHMFBqHZ/QH77lmZjIgqdkZ4xI
	4qGLw+CezYh7ALV9cv6RIi1EkTZ1E4XEzdloe1M5/yCIPUiEIKkuVBMVk2LPVba+GrXoTzZYXFL
	yio/yO7UQSbvf4bBvVnruGD625l1tms8A3CWjzSkZTQpGlguVpkisLT9IlkRlQ3JPwCSv6EH2X0
	Gs8TBHrxV4dHW0TOC19ZDzvZdQe5ApyvWgu6nRllNJnN/HNL7eRZWH5tg7UI0craSe6FGa9r/df
	mn0ReZyP2umRkLToxFCqGOWp5duY5lYU1+QqeGu8QiooMfsQ5Vr1fiMOBOLgXQdEePaI86rXk2v
	7ZHOMJW2uv1UqpLBrEg9InOPzX0gKkj+qVsz8Zlw/2A+kYEAma94EC1whtOp9I2oQHl3c3H/LTs
	qzAP0RVbka3DlDfAfE2748rq/CH1qrFsRJo/IZFNYIVBcuicT/hPigvnBJfBqsA/Fo9YIM8k+eb
	yGQnCEhzfp3nbRlI0GKI4mlkMjwbt456ZS59CcAnWN+mjdLvAagWnduYI1+j0oxIDD9Ci5pVUDq
	73EedQ3InTfRc7Btr/Kr5SXMaTgbKe0iYsIpQF1Q37AGGZpKVnGGx7oh3+n7Y2LcFNjITh1WIyX
	0EDDgXq1Uq+XG90Y5004=
X-Received: by 2002:a05:600d:1c:b0:4bd:bed9:22ab with SMTP id 5b1f17b1804b1-4bdcf85bce6mr397382025e9.1.1798825662071;
        Fri, 01 Jan 2027 09:47:42 -0800 (PST)
Received: from DESKTOP-OSK5VOE ([2a01:e0a:d10:7e20:e1a8:a691:7fba:7056])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb0dd40a5sm945066925e9.1.2027.01.01.09.47.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 01 Jan 2027 09:47:41 -0800 (PST)
From: =?UTF-8?q?St=C3=A9phane=20ANCELOT?= <sancelot88@gmail.com>
To: linux-media@vger.kernel.org
Subject: [PATCH 06/10] media: meson: vdec: vp9: do not loop over the buffers in use
Date: Fri,  1 Jan 2027 18:46:55 +0100
Message-ID: <20270101174659.883-7-sancelot88@gmail.com>
X-Mailer: git-send-email 2.53.0.windows.1
In-Reply-To: <20270101174659.883-1-sancelot88@gmail.com>
References: <20270101174659.883-1-sancelot88@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20270101_094805_740671_D09AE4DB 
X-CRM114-Status: GOOD (  14.00  )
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

Userspace may queue a buffer that is still a reference. When two or more
of them are queued and no other, codec_vp9_get_new_frame() swaps them
forever, in the IRQ thread. This was found by reading the code.

Look for an unused buffer once instead.

The analysis, the patch and this text were written with an AI assistant
(Claude Code).

Fixes: 00c43088aa68 ("media: meson: vdec: add VP9 decoder support")
Signed-off-by: Stéphane ANCELOT <sancelot88@gmail.com>
---
 drivers/staging/media/meson/vdec/codec_vp9.c | 25 +++++++++-----------
 1 file changed, 11 insertions(+), 14 deletions(-)

diff --git a/drivers/staging/media/meson/vdec/codec_vp9.c b/drivers/staging/media/meson/vdec/codec_vp9.c
index 5dfd44e9e..33f2a65af 100644
--- a/drivers/staging/media/meson/vdec/codec_vp9.c
+++ b/drivers/staging/media/meson/vdec/codec_vp9.c
@@ -1201,31 +1201,28 @@ static struct vp9_frame *codec_vp9_get_new_frame(struct amvdec_session *sess)
 {
 	struct codec_vp9 *vp9 = sess->priv;
 	union rpm_param *param = &vp9->rpm_param;
-	struct vb2_v4l2_buffer *vbuf;
+	struct vb2_v4l2_buffer *vbuf = NULL;
+	struct v4l2_m2m_buffer *buf, *n;
 	struct vp9_frame *new_frame;
 
 	new_frame = kzalloc_obj(*new_frame);
 	if (!new_frame)
 		return NULL;
 
-	vbuf = v4l2_m2m_dst_buf_remove(sess->m2m_ctx);
+	/* Userspace also queues buffers that are still used as references */
+	v4l2_m2m_for_each_dst_buf_safe(sess->m2m_ctx, buf, n) {
+		if (!codec_vp9_get_frame_by_idx(vp9, buf->vb.vb2_buf.index)) {
+			vbuf = &buf->vb;
+			break;
+		}
+	}
+
 	if (!vbuf) {
 		dev_err(sess->core->dev, "No dst buffer available\n");
 		kfree(new_frame);
 		return NULL;
 	}
-
-	while (codec_vp9_get_frame_by_idx(vp9, vbuf->vb2_buf.index)) {
-		struct vb2_v4l2_buffer *old_vbuf = vbuf;
-
-		vbuf = v4l2_m2m_dst_buf_remove(sess->m2m_ctx);
-		v4l2_m2m_buf_queue(sess->m2m_ctx, old_vbuf);
-		if (!vbuf) {
-			dev_err(sess->core->dev, "No dst buffer available\n");
-			kfree(new_frame);
-			return NULL;
-		}
-	}
+	v4l2_m2m_dst_buf_remove_by_buf(sess->m2m_ctx, vbuf);
 
 	new_frame->vbuf = vbuf;
 	new_frame->index = vbuf->vb2_buf.index;
-- 
2.43.0


