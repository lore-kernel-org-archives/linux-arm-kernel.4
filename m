Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5F04B606A31F
	for <linux-arm-kernel@archiver.kernel.org>; Fri,  1 Jan 2027 17:48:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=H0OlABuh;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=desiato.20200630 header.b=DAw8RtrB;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NMYelUd4
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Cc:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Content-Transfer-Encoding:Content-Type:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=oFpZLZwUMvAWBykU3dIlDrnrjdxSZZli8TdAIKFexf4=; b=H0OlABuhuuIiDTFdd0tjYW5/oa
	VFMIaO5bJefcD/YjMQIkaT67kkL/UBgVaPTya+/95zCcxXj5gx7JfMrWDtg6ScuwJXepnIVCccG0R
	pH6pSbip8KozGzYHhP3+rZ0HQBZuYhDmacMKgOipQgDiBkS+b9NxCANs28fHZez26mcN/037wCWbF
	mTHyEG4nfSl0BPFGoFpIlN99naHci4eTKglS2BtpNQXK3UngyFCzZgLxGiod+Jw0c80tzsLgtYVOt
	+5gDZxtqew1gikOD9svAIAY27RXNOrjYauWBBjj1B8QFwFB1Js0oweu2bgE0Jl6KgRD7zW5+gFckT
	5smMNGsQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.3 #2 (Red Hat Linux))
	id 1xjgjZ-00000001jch-1ra6;
	Fri, 01 Jan 2027 17:48:09 +0000
Received: from desiato.infradead.org ([2001:8b0:10b:1:d65d:64ff:fe57:4e05])
	by bombadil.infradead.org with esmtps (Exim 4.100.3 #2 (Red Hat Linux))
	id 1xjgjG-00000001jXL-1E2v
	for linux-arm-kernel@bombadil.infradead.org;
	Fri, 01 Jan 2027 17:48:05 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=desiato.20200630; h=Content-Transfer-Encoding:Content-Type
	:MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Sender:Reply-To:Content-ID:Content-Description;
	bh=oFpZLZwUMvAWBykU3dIlDrnrjdxSZZli8TdAIKFexf4=; b=DAw8RtrBVBvx85oVBfGBYY3/Cc
	rvsTSEHXQw2nOkiCHeGzFJAYd6ujSydejnjU7LVRDzyXLdwwt+Ki77uWYc7eKuVJA9qSq8xwxuKst
	9o62B/6Swt5LdGsss9KHNLp8mJhwzuIZWEaQ89o2PUqQcNs9N/7ZYj7m1xzxgoIir9Kdr8pJx1PTC
	FHPyrZEOTOAeU827dG3nYiCytpyAvNOC8/5u2GrnvQBA0FnM5kTCE38L37gwzdU3uXcjtRJAJ/na4
	Um/6+x48JXFekpNTsrAeRUXDstBExoQIyfdqcMH3Cn7pWkdUEVO+9pEu1QZpUZv6QMPXqnHFeebu0
	R12q6Byw==;
Received: from mail-wr1-x431.google.com ([2a00:1450:4864:20::431])
	by desiato.infradead.org with esmtps (Exim 4.100.3 #2 (Red Hat Linux))
	id 1xjgjD-0000000HUWz-2TfP
	for linux-arm-kernel@lists.infradead.org;
	Fri, 01 Jan 2027 17:47:49 +0000
Received: by mail-wr1-x431.google.com with SMTP id ffacd0b85a97d-4f16b07fb09so2841641f8f.3
        for <linux-arm-kernel@lists.infradead.org>; Fri, 01 Jan 2027 09:47:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798825666; x=1799430466; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=oFpZLZwUMvAWBykU3dIlDrnrjdxSZZli8TdAIKFexf4=;
        b=NMYelUd4DYeJIdVYhheU3JNkGgQVlTa1z9gjWTXr76Ox81DqBOdJrjOSBbQHAx3YeP
         oUzSfXC0ZQVMPXq3AxbJ46kdqQh/+gT072LVJ5Ay6o1PoxTxhYt2v7zl5r6YVzpHnRDq
         E69bmWe1TkVRqbzYJibJTI1TYUaUXWddhuL/Cj/1GoQRoZTP6eQSbu9cG/53zAVlORip
         HmrHr22gU6kihdPT9myJ8Z9WTCyL3Dp0rP/8eW9gubLvoK8pDGQRIL0q3cw5jMq2QZWI
         2FoEOIad8h3UnoUj4BPnieVhwG/9OVe6azEoMcdYcybz3qdsbSL4S0TEk3f8y9oP0kGT
         AFOQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798825666; x=1799430466;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=oFpZLZwUMvAWBykU3dIlDrnrjdxSZZli8TdAIKFexf4=;
        b=Bvj1jaYggc7wjWXAnhTkH4qk9i2klbaEGV33eXyOKqLweyyQckiTibNxe0g/dMzEc+
         l1rxXZQ1OrmlNsQu/4FGRoY6m2k+RdF9ZM7TLmlmVZGapFmglXKoa/8uW3Zp5XhkhTuk
         cOraL5gk9PjoLVmJZYSikmNuSKA6qdJr5AOaWgQsw6h2gU34ra88U6KjInBl8nYSMChB
         sok1y1o9tLSPhNrYB0dcs6LWSP4t3SfDkr5vXw6f89J4527xyyxQ15byAp3HXhIiONjf
         K805cwlueB3Fjj9bSEq3fQzcTMaK0bgvVzSH4jnVNZpzaN1LJvD/6Nbn93M3nzIMD7FS
         zPYg==
X-Forwarded-Encrypted: i=1; AL+hErFnytlWYF3mJgjS7Rk8A7b7FuFM4wImhpqOfFoFIziSA8Qj0AtQGzpsH8FZAXkhA8Fa4+UxC1qUdJ7spcfq/2gO@lists.infradead.org
X-Gm-Message-State: AB4q+uGsOsZKEHii1nUc6PW6aW9be5NNsI/7ZVtb6ckC0ggIU0si3C6t
	KIiqFiWqUikPGZP9uajWX1TK0HfA8kcT2iqjyKahM+nG8S9szgL5jnxt
X-Gm-Gg: AZFdTZd4tCNP5cZPIv3vA/3L+/Sgx3YRZ7edXbKR7J5zuwyupYNInDkogoTpJJZK8Cm
	AVNrg8YVa2x7ysCvVEUGG2tZbhM91s9Dmefmz+SL7vBjfDLMz0W/NBJbTxN8JDT/DA5LkfOa882
	UZIrLuZI9yx5mZT01ajINb/0eOsXSm5goxaomNwBfUBzChn8z4eFGxHh6WxDAmrr1Li8Mo42DrJ
	FOyy8ZqdelTWmFGYfhG4hKha7uK/KRdvCwjoGgd3jxhQW3mBbD1x4Lm//D78siVNXibUsYncUbZ
	kjkg/1Y6ePGVzl9xwo7kYMroLIH5djtoeJVgnO8Oo9L/beUruCXSRV6qdBU11INFjrZRMT5Si/B
	4dgh3sWhXhICRzjHMzx8JKQhslc5P+bdkNIixpxL7J/jXBlMtN+QHab0sgH43C1gWccjMs6HBTf
	Eh5N3NEm913h4ZtqujG34NY5kN5iu7FuqGC9nOP3MZ3/zBRnxObtwdaj+/4zUBLm6pG/Xf3ExWB
	AWAQTTFZD6bsfdVg6ah2i5qcya5y/5988nSqX/2Vy0BA1PPMyPkSUoWuoycPD9MKP10BocR8pmQ
	rKcTqZOxWWalFTAqSMeI3r7/s6pevapVBf9vWzumjETQTRRenveH/tzu1H+a5XCvX6bEEMfSJJb
	Np820TDL2flblglPVtUE=
X-Received: by 2002:a05:600c:83c4:b0:4bb:b6a5:3747 with SMTP id 5b1f17b1804b1-4bdcf8a0addmr477189585e9.18.1798825665851;
        Fri, 01 Jan 2027 09:47:45 -0800 (PST)
Received: from DESKTOP-OSK5VOE ([2a01:e0a:d10:7e20:e1a8:a691:7fba:7056])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb0dd40a5sm945066925e9.1.2027.01.01.09.47.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 01 Jan 2027 09:47:45 -0800 (PST)
From: =?UTF-8?q?St=C3=A9phane=20ANCELOT?= <sancelot88@gmail.com>
To: linux-media@vger.kernel.org
Subject: [PATCH 08/10] media: meson: vdec: vp9: wait for a key frame
Date: Fri,  1 Jan 2027 18:46:57 +0100
Message-ID: <20270101174659.883-9-sancelot88@gmail.com>
X-Mailer: git-send-email 2.53.0.windows.1
In-Reply-To: <20270101174659.883-1-sancelot88@gmail.com>
References: <20270101174659.883-1-sancelot88@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20270101_174747_702543_C6D906D0 
X-CRM114-Status: GOOD (  16.01  )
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

When the stream starts on another frame, as after two quick seeks, its
references do not exist. It is decoded anyway ("couldn't find VP9 ref -1")
and playback often freezes.

Discard everything up to the first key frame. The value that tells the
firmware to skip a frame comes from the Amlogic vendor driver, where it is
VP9_10B_DISCARD_NAL too.

The analysis, the patch and this text were written with an AI assistant
(Claude Code).

Fixes: 00c43088aa68 ("media: meson: vdec: add VP9 decoder support")
Signed-off-by: Stéphane ANCELOT <sancelot88@gmail.com>
---
 drivers/staging/media/meson/vdec/codec_vp9.c | 31 ++++++++++++++++++++
 1 file changed, 31 insertions(+)

diff --git a/drivers/staging/media/meson/vdec/codec_vp9.c b/drivers/staging/media/meson/vdec/codec_vp9.c
index d1028ce6b..e49b259d1 100644
--- a/drivers/staging/media/meson/vdec/codec_vp9.c
+++ b/drivers/staging/media/meson/vdec/codec_vp9.c
@@ -16,6 +16,7 @@
 /* HEVC reg mapping */
 #define VP9_DEC_STATUS_REG	HEVC_ASSIST_SCRATCH_0
 	#define VP9_10B_DECODE_SLICE	5
+	#define VP9_10B_DISCARD_NAL	6
 	#define VP9_HEAD_PARSER_DONE	0xf0
 #define VP9_RPM_BUFFER		HEVC_ASSIST_SCRATCH_1
 #define VP9_SHORT_TERM_RPS	HEVC_ASSIST_SCRATCH_2
@@ -445,6 +446,9 @@ struct codec_vp9 {
 	/* The decoder is paused until a CAPTURE buffer is free */
 	bool wait_buf;
 
+	/* A key frame was found: the references are valid */
+	bool has_keyframe;
+
 	/* Common part with the HEVC decoder */
 	struct codec_hevc_common common;
 
@@ -2148,6 +2152,27 @@ static void adapt_coef_probs(int prev_kf, int cur_kf, int pre_fc,
 	}
 }
 
+static bool codec_vp9_is_keyframe(struct codec_vp9 *vp9)
+{
+	union rpm_param *param = &vp9->rpm_param;
+
+	return !param->p.show_existing_frame &&
+	       param->p.frame_type == KEY_FRAME;
+}
+
+/* The stream starts on a frame that lacks its references, as after a seek */
+static void codec_vp9_discard_frame(struct amvdec_session *sess)
+{
+	struct codec_vp9 *vp9 = sess->priv;
+	union rpm_param *param = &vp9->rpm_param;
+
+	/* Hidden frames have no timestamp of their own */
+	if (param->p.show_existing_frame || param->p.show_frame)
+		amvdec_drop_ts(sess);
+
+	amvdec_write_dos(sess->core, VP9_DEC_STATUS_REG, VP9_10B_DISCARD_NAL);
+}
+
 static irqreturn_t codec_vp9_threaded_isr(struct amvdec_session *sess)
 {
 	struct amvdec_core *core = sess->core;
@@ -2202,6 +2227,12 @@ static irqreturn_t codec_vp9_threaded_isr(struct amvdec_session *sess)
 	codec_vp9_update_ref(vp9);
 
 	codec_vp9_fetch_rpm(sess);
+	if (!vp9->has_keyframe && !codec_vp9_is_keyframe(vp9)) {
+		codec_vp9_discard_frame(sess);
+		goto unlock;
+	}
+	vp9->has_keyframe = true;
+
 	if (vp9->rpm_param.p.show_existing_frame) {
 		codec_vp9_show_existing_frame(sess);
 		goto unlock;
-- 
2.43.0


