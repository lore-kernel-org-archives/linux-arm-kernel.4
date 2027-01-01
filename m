Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9C9E4606A683
	for <linux-arm-kernel@archiver.kernel.org>; Fri,  1 Jan 2027 17:48:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=xhBkQBvu;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=desiato.20200630 header.b=PunRytlQ;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rxoP3SvZ
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Cc:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Content-Transfer-Encoding:Content-Type:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=co4nmyPAfdPHMysXccKwfv2jauUc/sMTW8OF4R1CbKk=; b=xhBkQBvuzcaXH3Tl0xByEm6CIy
	Uvtq8fJ5mTUSxmhJAju/909ISnnUPJIvZ2MGki+uvi8IRdMmbx2awthOC4miXGLqnmjMszWgEL4Dv
	+S3D9K4Nhtqc/l/Bm8XmV/8R7+3d6cCd2Y6i03dafmy+sCezDfQXh7nkhSF8E52Ok3MMbRGrzXx6g
	CBFerzqs4GpbDFGAgfJLWCillIderyWHrEvKSS40x390roR9UhsAXuj1H7pUWJefh76Z1bj36P4VM
	DvvBtaV8x0GK9CnMuD6+qtlaJhBw2YjNM8lTmZ+5gz1eqIy7B3h38WrvIU/NFBfoa6FFj3ibCkKPF
	vYLvxC2A==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.3 #2 (Red Hat Linux))
	id 1xjgja-00000001jdB-0CUA;
	Fri, 01 Jan 2027 17:48:10 +0000
Received: from desiato.infradead.org ([2001:8b0:10b:1:d65d:64ff:fe57:4e05])
	by bombadil.infradead.org with esmtps (Exim 4.100.3 #2 (Red Hat Linux))
	id 1xjgjI-00000001jXR-0N0n
	for linux-arm-kernel@bombadil.infradead.org;
	Fri, 01 Jan 2027 17:48:05 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=desiato.20200630; h=Content-Transfer-Encoding:Content-Type
	:MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Sender:Reply-To:Content-ID:Content-Description;
	bh=co4nmyPAfdPHMysXccKwfv2jauUc/sMTW8OF4R1CbKk=; b=PunRytlQJJIm9kz0qHphD+Vdw3
	E0qcg/OtzGmc/eXEMeT45/qIH6zrJl1vXKpYS+fVy+1NWt5/tOrKO2Qp/iAkjaSz1DHHCyQyMnzGn
	17povYlJbxzMlURb56RQEJOzm+KEPN4zwGbxO+daF8cgXYT5aPCK5aUAX/oXrFz5v3/MmIZPLw9dI
	hyoME3yAuZXePYhC0Q0sYhJ1XevczgC5A69ms2t4X3unjUcflUAXhZIg/afP1cF/RaWcSNGmsV9vV
	RGSoqeMHak0Rd9z8fU5sULVmbb5GNH5NURLPis+WTSoxSAOKH9TVEWFKBtqa+2/2KXzfFzhHALfXw
	YIHxWOKA==;
Received: from mail-wm1-x32c.google.com ([2a00:1450:4864:20::32c])
	by desiato.infradead.org with esmtps (Exim 4.100.3 #2 (Red Hat Linux))
	id 1xjgjF-0000000HUYD-1SWK
	for linux-arm-kernel@lists.infradead.org;
	Fri, 01 Jan 2027 17:47:51 +0000
Received: by mail-wm1-x32c.google.com with SMTP id 5b1f17b1804b1-4bdc09f8e68so75957305e9.1
        for <linux-arm-kernel@lists.infradead.org>; Fri, 01 Jan 2027 09:47:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798825668; x=1799430468; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=co4nmyPAfdPHMysXccKwfv2jauUc/sMTW8OF4R1CbKk=;
        b=rxoP3SvZD5yFESHu7sA0s1oTnKPhJe/6YZuCaS4epYsIoWqSCxQhsntzUvGAjBzyFk
         Z1ph4SNMYpqvnM9VjUsIzGDwfLQfJ/fY5HRMf/25Qn2iUQbLbjbi21LSUAciowVtIrcg
         54JA7kcMHPVX3N8NqahOi+08ROTUKiBdv15LXSSBWPkokIi6zu2Goy3LkKiSelwR/6Wn
         Ml2AbPiW5dNdVcVy6gIeBSjY1pgltqU2b77FtwdUduu3RWt4+BAxBUCK0Vzg/qzhLkFr
         0EdGwyES3G2fB7lwuVjbvpe6hsSN1zD6GXpvHcmxVUxzK0ns6XsX+GcYIcXJeWabJdIe
         ZlkQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798825668; x=1799430468;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=co4nmyPAfdPHMysXccKwfv2jauUc/sMTW8OF4R1CbKk=;
        b=P1fqL1LhCgU82U1zB7MFBqKXKmnn9uH3AbNjKMlfowxKo59/iYQxLNA1BuJw1AKs9f
         rRMZ8upMujVJRIKNAFEVBOLC3UYdRBghuEKrLQEUFyr9pa45UqNoJwd6wTybbkQqyWVs
         TuHxQLZQ3YMGeNQcRQSLqsNA035SaJ+m6nZETGEFmFq2VYiDHu0l1zRTBACzlLJKbUYi
         vA4z+1G9CKRGXrrWk4cnW73GXPNdyT8meDp9WbfbU4HITaH1gxqzuE4angbqZ88f4/GV
         xSNlpYI9uxhPbuiRcpmlhK+9v+yFwJejxU0nBVRuir+sKr4VWYlNl3/dXCvE/ugc9QCA
         cxWw==
X-Forwarded-Encrypted: i=1; AL+hErF0xDynHEVg9l1QBHc2vF2luVuGOqkg5rVJGqRF9kZkF5depu1KhDwlaZ3Do4iiC9J6Nx3UKTRJZbwx8mEY8wni@lists.infradead.org
X-Gm-Message-State: AB4q+uGfV4OV/pRdBEK9RXQGNJ1+w8ZOaTkHZg2VzLG8HN9LFmG+ET9/
	Zr8uYvczbg47nY8LXpY/S/REaFShl5Xlw4vG3e8ftRvSFR6Y7e5WzXEt
X-Gm-Gg: AZFdTZezC9MkVabaM+zWZiaCHZ5UG2XaQF855MB/+U2PPni5GYy5pgB8eXbJyGyGvuW
	23sjSo8ShaK31jT4rpYDOkQS6A6uIszgHTWtmw9MRrLpLxKU4xPKNJcMLzV9tQn3M4kTV52X1xh
	m0gqzxYLsDZswq89//1+z9CZgtWXloJr+34yVxIqdvc+T/pMex2777b4t3IqIVfsQ4mW8UIKNMp
	xaVDH9fDoMujyJg/hiuGBzdF0hS9959/Ueh2eRWX5beOvZzI7dteci7v0zS/RJUtBUywvUV0Qxw
	lXGw0U5YxNxP//mHmkDtOZeh1cFYmsPLee2tFsCRLaFtRHykFDPc3WGN0ga2/julrhrsH4tfov1
	sCNqx3479EziBZZ4aLNtK3fHgHR6KfTDvU4TVtHuc93Dz8yS42Xsj8ugTvmQ34O3gSYzoL/NLmO
	fifAlrGNgdtMUvvsXJ5YjNUhF+rCtyb9f1hzpqtdWxNCdksg2+I4wMkSn0Ii9GUe3t7NMIjlJwQ
	UhYwyrOWTbB6NSHwjZUlmgnUTtjpovI5ViXGuizAG5E1KYFz7GvxjtlEw6QXwA18lGNXsWNvbAd
	AITq0kXGy2eQDtnJKy1pY2OXUbp63b0lVtBStAH3RfWRSakMfVpPhw9+3DJOOAWr1mZJxfbOF4B
	GGkPylw/Bqk0GuZptNB0=
X-Received: by 2002:a05:600c:45c3:b0:4bd:ab80:92f5 with SMTP id 5b1f17b1804b1-4bdcf8aa30bmr489715925e9.15.1798825667760;
        Fri, 01 Jan 2027 09:47:47 -0800 (PST)
Received: from DESKTOP-OSK5VOE ([2a01:e0a:d10:7e20:e1a8:a691:7fba:7056])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb0dd40a5sm945066925e9.1.2027.01.01.09.47.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 01 Jan 2027 09:47:47 -0800 (PST)
From: =?UTF-8?q?St=C3=A9phane=20ANCELOT?= <sancelot88@gmail.com>
To: linux-media@vger.kernel.org
Subject: [PATCH 09/10] media: meson: vdec: vp9: decode the last picture completely
Date: Fri,  1 Jan 2027 18:46:58 +0100
Message-ID: <20270101174659.883-10-sancelot88@gmail.com>
X-Mailer: git-send-email 2.53.0.windows.1
In-Reply-To: <20270101174659.883-1-sancelot88@gmail.com>
References: <20270101174659.883-1-sancelot88@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20270101_174749_491273_B27EDF5C 
X-CRM114-Status: GOOD (  17.79  )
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

V4L2_DEC_CMD_STOP waits for the decoder to be idle, then returns the last
picture. But the end of its data is still in the input FIFO of the
decoder, as nothing comes after it: the picture is returned partly
decoded.

Send 4 KiB of zeros before the drain. The end of stream sequence was only
used by codecs without a drain op. VP9 now needs both.

The analysis, the patch and this text were written with an AI assistant
(Claude Code).

Fixes: 00c43088aa68 ("media: meson: vdec: add VP9 decoder support")
Signed-off-by: Stéphane ANCELOT <sancelot88@gmail.com>
---
 drivers/staging/media/meson/vdec/codec_vp9.c | 10 ++++++++++
 drivers/staging/media/meson/vdec/vdec.c      | 12 +++++++-----
 drivers/staging/media/meson/vdec/vdec.h      |  2 +-
 3 files changed, 18 insertions(+), 6 deletions(-)

diff --git a/drivers/staging/media/meson/vdec/codec_vp9.c b/drivers/staging/media/meson/vdec/codec_vp9.c
index e49b259d1..908de0e04 100644
--- a/drivers/staging/media/meson/vdec/codec_vp9.c
+++ b/drivers/staging/media/meson/vdec/codec_vp9.c
@@ -698,6 +698,15 @@ static void codec_vp9_flush_output(struct amvdec_session *sess)
 	mutex_unlock(&vp9->lock);
 }
 
+/* VP9 has no end of stream code: only push the last picture through the FIFO */
+static const u8 *codec_vp9_eos_sequence(u32 *len)
+{
+	static const u8 eos_sequence[SZ_4K];
+
+	*len = ARRAY_SIZE(eos_sequence);
+	return eos_sequence;
+}
+
 static u32 codec_vp9_num_pending_bufs(struct amvdec_session *sess)
 {
 	struct codec_vp9 *vp9 = sess->priv;
@@ -2291,6 +2300,7 @@ struct amvdec_codec_ops codec_vp9_ops = {
 	.threaded_isr = codec_vp9_threaded_isr,
 	.num_pending_bufs = codec_vp9_num_pending_bufs,
 	.drain = codec_vp9_flush_output,
+	.eos_sequence = codec_vp9_eos_sequence,
 	.resume = codec_vp9_resume,
 	.dst_buf_queued = codec_vp9_dst_buf_queued,
 };
diff --git a/drivers/staging/media/meson/vdec/vdec.c b/drivers/staging/media/meson/vdec/vdec.c
index 7c7c8331b..fd4c9769a 100644
--- a/drivers/staging/media/meson/vdec/vdec.c
+++ b/drivers/staging/media/meson/vdec/vdec.c
@@ -751,17 +751,19 @@ vdec_decoder_cmd(struct file *file, void *fh, struct v4l2_decoder_cmd *cmd)
 
 	v4l2_m2m_mark_stopped(sess->m2m_ctx);
 
-	if (codec_ops->drain) {
-		vdec_wait_inactive(sess);
-		codec_ops->drain(sess);
-	} else if (codec_ops->eos_sequence) {
+	if (codec_ops->eos_sequence) {
 		u32 len;
 		const u8 *data = codec_ops->eos_sequence(&len);
 
 		esparser_queue_eos(sess->core, data, len);
-		vdec_wait_inactive(sess);
 	}
 
+	if (codec_ops->drain || codec_ops->eos_sequence)
+		vdec_wait_inactive(sess);
+
+	if (codec_ops->drain)
+		codec_ops->drain(sess);
+
 	return ret;
 }
 
diff --git a/drivers/staging/media/meson/vdec/vdec.h b/drivers/staging/media/meson/vdec/vdec.h
index 978c5d212..d692da9ec 100644
--- a/drivers/staging/media/meson/vdec/vdec.h
+++ b/drivers/staging/media/meson/vdec/vdec.h
@@ -124,7 +124,7 @@ struct amvdec_ops {
  * @resume: optional call to resume after a resolution change
  * @dst_buf_queued: optional call to go on if the decoder lacked a dst buffer
  * @eos_sequence: optional call to get an end sequence to send to esparser
- *		  for flush. Mutually exclusive with @drain.
+ *		  for flush. Sent before @drain is called.
  * @isr: mandatory call when the ISR triggers
  * @threaded_isr: mandatory call for the threaded ISR
  */
-- 
2.43.0


