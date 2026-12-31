Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D6ECC606A31F
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 31 Dec 2026 17:43:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=dIs5dclR;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ENmXL5Au
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Cc:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Content-Transfer-Encoding:Content-Type:MIME-Version:Message-ID:Date:Subject:
	To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=ZGA1boMpqP0NaClrTcbssstQvXzve+ebzKLcrAi0GhY=; b=dIs5dclR08c+AyCrhlGQQrBMmQ
	FRKONjL6Pq8Om6LvfP9+wPYYBeWRG/haU7+LU3++zEkEtq0+AUEUMxWwJDFQF1K1S562xPaMwyFWO
	1tpJJSKRwSqtZWibJxPRamO11JuuAQh+1lSSXbBfQR2pNifQQ6R0vE/+a0pH8/V01wd1/l8pJ/OLD
	iII2uBi6sYNj00F5gGlHilhguxL4svqFbpwHgcrK4K1x+Pwwi3vkjww89+zrtrMKoYveaIaSsUVhw
	AuYZK8qKQQHO51H6q8yf7A9LiS7Qh5nNl2BfSTP8bljAL9UVjAbeomBZAe9HpYpe3QBUJn7+uHoK1
	i/etfFsA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.3 #2 (Red Hat Linux))
	id 1xjKBl-00000000MOg-1H7h;
	Thu, 31 Dec 2026 17:43:45 +0000
Received: from mail-wr1-x429.google.com ([2a00:1450:4864:20::429])
	by bombadil.infradead.org with esmtps (Exim 4.100.3 #2 (Red Hat Linux))
	id 1xjKBi-00000000MNi-1V33
	for linux-arm-kernel@lists.infradead.org;
	Thu, 31 Dec 2026 17:43:44 +0000
Received: by mail-wr1-x429.google.com with SMTP id ffacd0b85a97d-4ef23c94113so4881093f8f.1
        for <linux-arm-kernel@lists.infradead.org>; Thu, 31 Dec 2026 09:43:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798739020; x=1799343820; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ZGA1boMpqP0NaClrTcbssstQvXzve+ebzKLcrAi0GhY=;
        b=ENmXL5AuLGnQXOSxSgNaqV4M6qiGXhiLGjKCCPZC8hHGQCj5k2j7qhgQNjrnrSpbGc
         6HV+JY3pHBfoK3ig9E8HHezfXBN562NtfmIFa8cQ8RX1igz5NnUE3q4WZMCBpUN4XTcK
         eAtqf2CdMdCUaFaJtPm2G8ik0+LUYX6fLqs+Bxk5jcGIYsfjwLdh+QMKgt2Gq1NmiLcY
         pdYjmRwAgR+wRltosNdny9ikZxQ1IUNQHT5TuxM8k+VqzlkAhsFHTwZXuC+yLLp3as0g
         NIE9Z30V5xOpUZbk71s52a5cxrubJh8cieHVDlQbtViBu+DXUSsWwaDMvpIermmMe8NQ
         c7nQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798739020; x=1799343820;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=ZGA1boMpqP0NaClrTcbssstQvXzve+ebzKLcrAi0GhY=;
        b=hV/Tpobf0e8VG20vNJSqqiUwJi0PfY4xuy6hECBR2qF9NEVhtJYMmfYDUP9zaujjM0
         t3EvqyBN+SLhLhxqLwTyC3JLV45VUMJUL3tQOHkxzQzbfwuTngHzyxp0k3eZdVHb8uqN
         wv+cMTCRPlFcR2+gxI0mnZtg2HHJjVI6WuHPoIuo2zAoqxRJHDvXwVJFJ1mDZ93gG09j
         PwlLsZgPaa7DOpriwn91+Veh8oAH7l3hGBtOGfG5gineKlGmbYgy4wJuVS5WNXTi7Rgs
         fVBKGZ6vhH7qvqrk7QegpIal3BZ+gsuOoupNv2cSgz+W/JrA+w96UPgtjfKJPqSiPSRV
         h6OA==
X-Forwarded-Encrypted: i=1; AL+hErE14mlK5ekuFAoNRupgnsMTu9BoNoA3Qy8q3JKyL0Az8EWVlXWj1sjh2ptNgA/lWHruFdQNrqMlcn1uXZ6krr+X@lists.infradead.org
X-Gm-Message-State: AB4q+uF/egpcLmvW6tFpxS+p284ianAEqAboLOo5DGu0/ffosxVR3UW6
	80DaPlGvxx3tF+DcOQSTXdPfowoNDvW5aRDXUMmkgiidAbLqLWj+llssMRniapesB64=
X-Gm-Gg: AZFdTZfa+h1KAGHgg0+eaFkF7OWUmamCBOtt4Jp+RGULbYdz/ZZWirOxVUPXXfkU77I
	ccaA4a0Mgigy7/nVy4slx5x4iHxIop0rXZ//8UPifJcJjIQVcMtkKPgjYMsUE7yGxsyTez8n5EQ
	D3eMFnqPdyTxEuFpxl7SxyqIXYGm8lwdCF2DqdZCSEXKMybICgzhxwDlpQsvmi+HCZYxdh/cV2r
	tyFH0Z37ZDNjkI7Pm9DwipZHd9yVoP1b17ySyq+f9195pUO+usGukdJGl6W+RhP/sJgjmjFtvYl
	Wfvxeb4ACY2S7mQUA6NIXZj6CcZ/ndVBSL6Q1Pr9SuvfANZ8ehnP2/kGliC0lnf+2rKLGy1C66Z
	sz7Q/zDjC5lB142CNOuq08SGFlU2aIXFH193gKp8LpW8Mm3qz9Qra55A3EQ2yW7kVJsr93w5f57
	VeGgCjn8pZ2LduHOId4LbsaV7xkgsSKI8UvwPp+EHCccNSoIEWtygvaZDQMTJKzlGzy4VaweX54
	rIKQkrEafKF4Ubl6IijNkSJ72jPu/8c+ZTKW47d7d5zsZGFZsabVczq7Lqs4PwzHDlqV08FPGYF
	a9PIzqFt1EDcP+w+hj2GEzlku80BRe/J4YmHFhzO+I7Z5ivyQW9IAuxuSlFhTquA9zFXSFYunPo
	JnyOLVKADZYTdiujXle8=
X-Received: by 2002:a05:600c:1d04:b0:4bf:41d3:7491 with SMTP id 5b1f17b1804b1-4bf41d37500mr122799675e9.11.1798739020417;
        Thu, 31 Dec 2026 09:43:40 -0800 (PST)
Received: from DESKTOP-OSK5VOE ([2a01:e0a:d10:7e20:200c:fdec:fc4d:f3db])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bf4a7bb2dcsm13669065e9.2.2026.12.31.09.43.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 09:43:40 -0800 (PST)
From: =?UTF-8?q?St=C3=A9phane=20ANCELOT?= <sancelot88@gmail.com>
To: linux-media@vger.kernel.org
Subject: [PATCH] media: meson: vdec: keep the IRQ off while a session is torn down
Date: Thu, 31 Dec 2026 18:43:19 +0100
Message-ID: <20261231174319.1579-1-sancelot88@gmail.com>
X-Mailer: git-send-email 2.53.0.windows.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261231_094342_425427_B4AF68E1 
X-CRM114-Status: GOOD (  22.65  )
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

vdec_poweroff() waits for 50 ms without an IRQ, then the codec and its
buffers are freed. Nothing stops an IRQ from coming after that wait. Its
thread then works on a codec that is being freed: it can take a CAPTURE
buffer after the last drain and read sess->priv once it is NULL. With an
HEVC stream stopped right after a seek:

  videobuf2_common: driver bug: stop_streaming operation is leaving buffer 6 in active state
  Unable to handle kernel read from unreadable memory at virtual address 0000000000000490

0x490 is the offset of a list head in the private data of the codec.

Disable the IRQ after the wait, which also waits for a running thread, and
enable it again once there is no session. An IRQ raised in between is
delivered at that point: ignore it when there is no session.

The bug was found by a player stress test on a X96 Mini (Amlogic S905W).
The analysis, the patch and this text were written with an AI assistant
(Claude Code).

Fixes: 3e7f51bd9607 ("media: meson: add v4l2 m2m video decoder driver")
Signed-off-by: Stéphane ANCELOT <sancelot88@gmail.com>
---

Notes:
    The oops was seen once, after about 30 min of a stress run, on 6.12.122 with
    local meson-vdec patches: seek fixes and the HEVC codec, which is not in
    mainline. The teardown and the IRQ handlers are the same in mainline, and
    the VP9 codec uses its private data in the IRQ thread in the same way, but I
    have not seen this oops with a mainline codec.
    
    With the same change on 6.12.122, 92 HEVC streams (1080p and 2160p) stopped
    0 to 600 ms after a seek gave no oops. An added message showed that an IRQ
    was ignored for lack of a session 2 times. I did not reproduce the oops with
    this test before the change.
    
    On mainline (f69035c81d74), it was only built, for arm64 with W=1 and no
    warning. It was not run there.
    
    Patch 04/19 of Anand Moon's series covers the same race, but calls
    synchronize_irq() before vdec_poweroff(), so an IRQ can still come after it:
    https://lore.kernel.org/linux-media/20260713120840.17427-5-linux.amoon@gmail.com/
    This patch is independent of that series, and small enough to go in first.
    Anand, feel free to take it into your series instead.

 drivers/staging/media/meson/vdec/vdec.c | 16 ++++++++++++++++
 drivers/staging/media/meson/vdec/vdec.h |  2 ++
 2 files changed, 18 insertions(+)

diff --git a/drivers/staging/media/meson/vdec/vdec.c b/drivers/staging/media/meson/vdec/vdec.c
index c7c755ea9..1e0c71d4e 100644
--- a/drivers/staging/media/meson/vdec/vdec.c
+++ b/drivers/staging/media/meson/vdec/vdec.c
@@ -119,6 +119,13 @@ static void vdec_poweroff(struct amvdec_session *sess)
 
 	sess->should_stop = 1;
 	vdec_wait_inactive(sess);
+
+	/*
+	 * An IRQ can still come. Its thread would run on what is freed from
+	 * here on: wait for it, and keep the IRQ off until there is no session.
+	 */
+	disable_irq(sess->core->vdec_irq);
+
 	if (codec_ops->drain)
 		codec_ops->drain(sess);
 
@@ -417,6 +424,7 @@ static void vdec_stop_streaming(struct vb2_queue *q)
 		sess->priv = NULL;
 		core->cur_sess = NULL;
 		sess->status = STATUS_STOPPED;
+		enable_irq(core->vdec_irq);
 	}
 
 	if (q->type == V4L2_BUF_TYPE_VIDEO_OUTPUT_MPLANE) {
@@ -953,6 +961,10 @@ static irqreturn_t vdec_isr(int irq, void *data)
 	struct amvdec_core *core = data;
 	struct amvdec_session *sess = core->cur_sess;
 
+	/* Raised while the decoder was being stopped */
+	if (!sess)
+		return IRQ_HANDLED;
+
 	sess->last_irq_jiffies = get_jiffies_64();
 
 	return sess->fmt_out->codec_ops->isr(sess);
@@ -963,6 +975,9 @@ static irqreturn_t vdec_threaded_isr(int irq, void *data)
 	struct amvdec_core *core = data;
 	struct amvdec_session *sess = core->cur_sess;
 
+	if (!sess)
+		return IRQ_HANDLED;
+
 	return sess->fmt_out->codec_ops->threaded_isr(sess);
 }
 
@@ -1048,6 +1063,7 @@ static int vdec_probe(struct platform_device *pdev)
 	irq = platform_get_irq_byname(pdev, "vdec");
 	if (irq < 0)
 		return irq;
+	core->vdec_irq = irq;
 
 	ret = devm_request_threaded_irq(core->dev, irq, vdec_isr,
 					vdec_threaded_isr, IRQF_ONESHOT,
diff --git a/drivers/staging/media/meson/vdec/vdec.h b/drivers/staging/media/meson/vdec/vdec.h
index 7a5d8e871..0a00e7572 100644
--- a/drivers/staging/media/meson/vdec/vdec.h
+++ b/drivers/staging/media/meson/vdec/vdec.h
@@ -66,6 +66,7 @@ struct amvdec_session;
  * @v4l2_dev: v4l2 device
  * @cur_sess: current decoding session
  * @lock: video device lock
+ * @vdec_irq: decoder interrupt, off while a session is torn down
  */
 struct amvdec_core {
 	void __iomem *dos_base;
@@ -91,6 +92,7 @@ struct amvdec_core {
 
 	struct amvdec_session *cur_sess;
 	struct mutex lock;
+	int vdec_irq;
 };
 
 /**

base-commit: f69035c81d74357401522b7e4275fa6d7f482a85
-- 
2.43.0


