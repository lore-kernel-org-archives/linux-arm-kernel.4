Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 866E9606A31F
	for <linux-arm-kernel@archiver.kernel.org>; Fri,  1 Jan 2027 17:49:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=uCf9HkmB;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vJ6vAOXN
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Cc:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Content-Transfer-Encoding:Content-Type:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=0HxnedjbfEhGiI75IvOo1mdJwQjybRMqXh92wkaMtys=; b=uCf9HkmBZFsrKUowIwV3SoyYv2
	IDV08UGzH/87/snxtarD+x6KLZX6s+D5lzpJGU+Yi4vm5BfwU6B+QuCXu77+OuDDtfjyLv1l9K9Uf
	RbJzcaatQu3sTkP5GKsNEFF/OWugO3rdrFFYPPYITtITgCQn543Q9pF8rrFaQSpcyxdKRDoC9TQ7F
	m135PF6+y1RYkb4HwQod4/b4uusR4TdVAWHZOYxmhXg7YUKviIh8+eNoe0SjgkATif5N/6xSS8fJ0
	DB2EpvzkbN+JEFHvYYgIYT4bE6gKVBL2SiJa8YcB3a2UM3hfrJTAvnM87RlEx4xeDVlrAa7dADwxY
	xDuA95tA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.3 #2 (Red Hat Linux))
	id 1xjgkP-00000001kDj-36sT;
	Fri, 01 Jan 2027 17:49:01 +0000
Received: from mail-wr1-x42e.google.com ([2a00:1450:4864:20::42e])
	by bombadil.infradead.org with esmtps (Exim 4.100.3 #2 (Red Hat Linux))
	id 1xjgjL-00000001jVb-3ESo
	for linux-arm-kernel@lists.infradead.org;
	Fri, 01 Jan 2027 17:48:52 +0000
Received: by mail-wr1-x42e.google.com with SMTP id ffacd0b85a97d-4f13c94e364so3973450f8f.0
        for <linux-arm-kernel@lists.infradead.org>; Fri, 01 Jan 2027 09:47:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798825653; x=1799430453; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=0HxnedjbfEhGiI75IvOo1mdJwQjybRMqXh92wkaMtys=;
        b=vJ6vAOXNA95eKFezenD/yldCaenQvRXJXQ2FIcnVNby8o9RtsLiySSzEcKa/Kuyptv
         rqiavLhfW4gjg3Pt56KruYD5Zzo0pKK5WgysFxjyvbJbMF7qLk4xxSgMwSd8lfoz73ID
         +TKufVyeyhNuGiP9FgvxXiEX5sfqoIb847csNPQgKyoNo02i82yY0Fp5rRhAU14HRqgN
         1VhJlaoHOrymRh9/ZAPbScuWeCCR4FcVyyDrZWL5Vt+avQGky986kGpWbvpIEEEuBE0h
         pUA2H+9fn/2qHj3GD+izPxr76MIibPfo0Pen6Rw7x6PTBdQMaEj2bjWplZUY+jcw9pbv
         WCMg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798825653; x=1799430453;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=0HxnedjbfEhGiI75IvOo1mdJwQjybRMqXh92wkaMtys=;
        b=lqg3JUt6e8/ZMLbFrGxF2sJC1ux/idlLXteXpk/G7LHKEcqu6EWoFt/jpiPcSklx/v
         a3IVGekn1pOB9aOhNZSF/eOWy70DlCf5VJQx6JFXqwmncmCFwbpY22NJJyKRfKNFWmT2
         zDcdPjMtydwOLk3e27iArSmYBb0apUsYKQLz2ia9R3Ti4VnYDt8B4BEeplqOw7oAQwJx
         9AUeU+HuukpbU+AIJFEl33V0NNCMr3sVjmok2hnXRZAlI2R/LTCXn6dZOmUkhKA6EoRc
         xtfbWEUNx75K+eDparMUSAYFRlNMmNywznxgXtiKms8V0e/Qe9X9n/hBtuBIDXjhk9dS
         X6Pw==
X-Forwarded-Encrypted: i=1; AL+hErEmhw/9T7XXxQ0hDYWo43Dmuuuv9g6ygraVdkT5w0m8p7Pb+tdOvuYjxNleZHB3/+zj0jO6Mf0eqOxXUY24ff0X@lists.infradead.org
X-Gm-Message-State: AB4q+uGIINFGHMS60mz80Mn+X2Yyl78FjNOU6Gi8OQd+R+OgFmBEp9KY
	gd84g8/U+7amNX6A8BYVitBb81f/OvFgA2Of9aJ2Ag7Sb8UwtKjJeYKW
X-Gm-Gg: AZFdTZdxKYJf54K+uLHddf29Ptd2QyXke7ei7c8n5zEHLv6EsgylQA+5UZtm9DqT5hU
	FNjqdLvCpoK1LvLtzkApU/sqTjKuU4peEOKJj9wOdYt0P90dIHy/D1goyOmvY35v2OydsMy4RPu
	Sa2FmwTl2XuhwJQorlF7DA2IukjSEAgZ2HCDcAWJMOTF2IKPJepooFFvrYQz/0qUK0UH/C9ITri
	U2PmDJ72bJxMd6iKem+suak4bwYXjQkvtNwawz2Rt7ZJlh1F0fvLIjsfrZAMbOBIUeYiiYgkOoI
	t10+liOOIs0DGNTZLuSuu3p1zaSerEXCSpdX2UE94rAET/cHVLSEmawkIlvE7oA5134vShUYGWk
	7xmOedutqZtHtEfHBtAYMX3futz/dRxZJJ9Bc7I/iBMWfFXWnvItMOXWpZ4g8YxSZBC96R5ZTtq
	rERuV8juJPe01uySo8FU31+TQvnDV+UjJyH1z1EoVVq11BMZJwzljNSX/jjCv32fv0+hng3Gt2k
	wMJazcWGkajUHuymkzluhjH3coXXvkpkQkH6E5GSmejrIk33ri3hBJ9R4UgfqbC1ziu/7YRKstn
	6zNLOP7lk010JMEsDaB5rHwT1vrGZKn6JCCMAL8/Ua//LkiSg+c85Z9F2FsOclj0XGehYmpyXT7
	xAaJB3MQYMz5foOSMbJE=
X-Received: by 2002:a05:600c:470a:b0:4bc:23a9:d35e with SMTP id 5b1f17b1804b1-4bdcf8beb35mr516137205e9.10.1798825653305;
        Fri, 01 Jan 2027 09:47:33 -0800 (PST)
Received: from DESKTOP-OSK5VOE ([2a01:e0a:d10:7e20:e1a8:a691:7fba:7056])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb0dd40a5sm945066925e9.1.2027.01.01.09.47.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 01 Jan 2027 09:47:32 -0800 (PST)
From: =?UTF-8?q?St=C3=A9phane=20ANCELOT?= <sancelot88@gmail.com>
To: linux-media@vger.kernel.org
Subject: [PATCH 02/10] media: meson: vdec: vp9: do not deadlock when the buffers already fit
Date: Fri,  1 Jan 2027 18:46:51 +0100
Message-ID: <20270101174659.883-3-sancelot88@gmail.com>
X-Mailer: git-send-email 2.53.0.windows.1
In-Reply-To: <20270101174659.883-1-sancelot88@gmail.com>
References: <20270101174659.883-1-sancelot88@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20270101_094805_744299_A6697878 
X-CRM114-Status: GOOD (  18.11  )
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

codec_vp9_threaded_isr() calls amvdec_src_change() with vp9->lock held. If
the CAPTURE queue already streams with buffers that fit, that function
calls the resume op at once, which takes the same lock: the IRQ thread
waits for itself, and no picture is decoded.

Note that the resume was asked for, and do it at the end of the source
change, once the previous frames are cleaned up.

The analysis, the patch and this text were written with an AI assistant
(Claude Code).

Fixes: 00c43088aa68 ("media: meson: vdec: add VP9 decoder support")
Signed-off-by: Stéphane ANCELOT <sancelot88@gmail.com>
---
 drivers/staging/media/meson/vdec/codec_vp9.c | 29 ++++++++++++++++++--
 1 file changed, 26 insertions(+), 3 deletions(-)

diff --git a/drivers/staging/media/meson/vdec/codec_vp9.c b/drivers/staging/media/meson/vdec/codec_vp9.c
index 263744f5d..de7ccfb27 100644
--- a/drivers/staging/media/meson/vdec/codec_vp9.c
+++ b/drivers/staging/media/meson/vdec/codec_vp9.c
@@ -438,6 +438,10 @@ struct codec_vp9 {
 	/* VP9 context lock */
 	struct mutex lock;
 
+	/* Set while the IRQ thread, which holds the lock, reports a change */
+	struct task_struct *src_change_task;
+	bool resume_now;
+
 	/* Common part with the HEVC decoder */
 	struct codec_hevc_common common;
 
@@ -1359,13 +1363,13 @@ static void codec_vp9_process_lf(struct codec_vp9 *vp9)
 				: (param->p.seg_lf_info[i] & 0x3f);
 }
 
-static void codec_vp9_resume(struct amvdec_session *sess)
+static void codec_vp9_do_resume(struct amvdec_session *sess)
 {
 	struct codec_vp9 *vp9 = sess->priv;
 
-	mutex_lock(&vp9->lock);
+	lockdep_assert_held(&vp9->lock);
+
 	if (codec_hevc_setup_buffers(sess, &vp9->common, vp9->is_10bit)) {
-		mutex_unlock(&vp9->lock);
 		amvdec_abort(sess);
 		return;
 	}
@@ -1374,7 +1378,20 @@ static void codec_vp9_resume(struct amvdec_session *sess)
 	codec_hevc_setup_decode_head(sess, vp9->is_10bit);
 	codec_vp9_process_lf(vp9);
 	codec_vp9_process_frame(sess);
+}
+
+static void codec_vp9_resume(struct amvdec_session *sess)
+{
+	struct codec_vp9 *vp9 = sess->priv;
 
+	/* Called back by our own amvdec_src_change(): finish there first */
+	if (READ_ONCE(vp9->src_change_task) == current) {
+		vp9->resume_now = true;
+		return;
+	}
+
+	mutex_lock(&vp9->lock);
+	codec_vp9_do_resume(sess);
 	mutex_unlock(&vp9->lock);
 }
 
@@ -2152,7 +2169,10 @@ static irqreturn_t codec_vp9_threaded_isr(struct amvdec_session *sess)
 
 	codec_vp9_fetch_rpm(sess);
 	if (codec_vp9_process_rpm(vp9)) {
+		vp9->resume_now = false;
+		WRITE_ONCE(vp9->src_change_task, current);
 		amvdec_src_change(sess, vp9->width, vp9->height, 16);
+		WRITE_ONCE(vp9->src_change_task, NULL);
 
 		/* No frame is actually processed */
 		vp9->cur_frame = NULL;
@@ -2164,6 +2184,9 @@ static irqreturn_t codec_vp9_threaded_isr(struct amvdec_session *sess)
 		if (vp9->frames_num)
 			codec_vp9_save_refs(vp9);
 
+		if (vp9->resume_now)
+			codec_vp9_do_resume(sess);
+
 		goto unlock;
 	}
 
-- 
2.43.0


