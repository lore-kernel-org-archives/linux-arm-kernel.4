Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 17700606A683
	for <linux-arm-kernel@archiver.kernel.org>; Fri,  1 Jan 2027 13:36:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=0HXgIevI;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Yk72jUuT
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Cc:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Content-Transfer-Encoding:Content-Type:MIME-Version:Message-ID:Date:Subject:
	To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=uzWWiE9e8Jv5LvdUtq38cTwk83IqI1wOTLj59JOq3kg=; b=0HXgIevI5vPp767pnmtFQ855Ah
	dOvYMb3j4DOQwETlNVQaZ+6zSd0owLQCWiNQIUle022SBcxGK4Bm30DBHxEY8Y5b0hdhwPvTkMvDP
	mCIi+1UQGXB52f8I4l/dv0GjuDfhoSlo8GPY5V4Q0vIOLMrGal82ddhY45LxEHtWXAvK57PMs8ECG
	7HeTVyd36Od8jCaO3tavWfPGLYG5qO1huSQcsgCRoJj+NbV7gc3uhxKFsL+Gl8E+1eAKyr5cMvmIr
	6Dt78SC6YURBZ/ClRRMNmavZmQlVg2fJ6OHbJfES9IdzEzA3WPtmuiWfVN5bB7xvm+Vsu+M4m5R4N
	6E0B+MEw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.3 #2 (Red Hat Linux))
	id 1xjcnq-00000001XUG-05dP;
	Fri, 01 Jan 2027 13:36:18 +0000
Received: from mail-wm1-x332.google.com ([2a00:1450:4864:20::332])
	by bombadil.infradead.org with esmtps (Exim 4.100.3 #2 (Red Hat Linux))
	id 1xjcnm-00000001XTb-3ra6
	for linux-arm-kernel@lists.infradead.org;
	Fri, 01 Jan 2027 13:36:16 +0000
Received: by mail-wm1-x332.google.com with SMTP id 5b1f17b1804b1-4bd46dde6e3so51211685e9.3
        for <linux-arm-kernel@lists.infradead.org>; Fri, 01 Jan 2027 05:36:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798810573; x=1799415373; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=uzWWiE9e8Jv5LvdUtq38cTwk83IqI1wOTLj59JOq3kg=;
        b=Yk72jUuTTUeslRCSvNOaCTr8gdLa7miSos9GCRfP+vAfOaYbrjGmR9xb7pIQlSvhCN
         oNO7cIc+dZft+0qqsq01KIIyWMnBBd6PmwkSIBNpMxpxARxCwQj1Mv+IPoZs5f67zGTR
         HwTtL584d0K2sAdp0nucISi3Rg3Alr0ECmAwTq2WwEg3f2cBct6SuvpV2MDcLn/2AsAX
         AHu4dVOccvOuEP03g5nhchrzzEw5T+IMA6XXXM0dvv2PyHVfKxecRUCHNlStAO3JHB/q
         FWFXSzMt9FeyhrNFqzQ4dRveP7K4DtweQfQDAafrp56nAg5+9pi3fNJSf4sfnX9Qwtja
         1Yig==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798810573; x=1799415373;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=uzWWiE9e8Jv5LvdUtq38cTwk83IqI1wOTLj59JOq3kg=;
        b=g40m6nlLliiZv+CaHBZHLc2+7NeQWJA9E8xgdRtCq+T+f6LN/LdU5zbCtMffxATLYN
         TXPkNw9CGgYlxs009moemzX3EGebpY/5bqZcnwTrkMtAuBCpl76fe69iFFHxHw7EhvY0
         CjPwMYaWAKQF/zJsuRe6CyS9HWQjm7gtnr59M67kAu53qRnSkd6qS+p99vADNYKrQP6H
         EuFOrs/TNiIR5GPG0V62Htnnh0f7gZykNaeAvkW7PaoxEMJQQ3WU86b0B0bVL1WjEvgl
         zpRZxABPEZM3Mwx8UJzZwJoutcMy2E7+WOcL9YkPHD1VTQpA1zhr6YSZARZiVZZJLlf4
         bx9w==
X-Forwarded-Encrypted: i=1; AL+hErFPhu1CTq/vrF7lQnzPeNwjf7bketaXPBnpTdimrYS6dqqaiDqS9K24Or0K5KoHO6ShtHyK1ld+j+JDvt0oTINf@lists.infradead.org
X-Gm-Message-State: AB4q+uEA9/v3Qj3FJc04IowEJjud8GtUOU8ygfPTaTW76pDyUDcCoEnW
	/qdylS5qU6RZwKrQZtcS2fDGQiRht+08qyPJYfnnX+LgwcFUEPYaBsb9
X-Gm-Gg: AZFdTZeJhHgJn+zDMvAvZM8tInv/Sqj2fZJs7yvxyadWnXI9IEvI1r6cKxb9jcd7UfL
	WSAZMojJiyL6WF4618wYk+/dtHNuBrJLkYxBDCZ5djHqNVb6sBOuWVyJzboSHq9zuxHVX20UkU6
	1stPxHIHvCGT96RN2J36+slA70l3O38QYjldNoVqPeZdSrcgn5Ude8YqbTXIOfoUk3QuiCAW8tZ
	ZNaHZEG3iMTHCTTl5ZYCoI7d9DlwpTRqYPe8cQsX5PlFyTyF9/nC0C4hz65uh4QHaspLL6pKeOf
	bjZV3JHbHkQ4qrAbkdqK4vl8HjOwRAsbH+7mMnvIUICLCHLMZSzNQ77kS4TVSl4foiX/xmQJ4c1
	SB6q4fTuOyjQhym4e/p28Ovcy4XflDliEw+AbjfBGWWhIAgfKrZGuyjfBqYF/OcUY4JcjvNWBpp
	lGJUaGA2ErLrfgaxhnutJow1bNWjTF9EDNaNjjReoTkHM4Yb0IcUlSJiaEyTBiXqXJIZDjluyLJ
	quowwHYLtxCrJyrwFnwHeKEuJhaozczGIQcjW5Qdlmes7TfOlinLcXhoYaGt5/yXOr/j9SdDba4
	fBLqOPF29aZdQZkZ/0p221GrLvLVwee2pe4Kcf6RdTJPkVIb+WsYgbtej/kPNZFZnRbD27/iJPr
	FdgerkUhFTeRY8Sa31Kw=
X-Received: by 2002:a05:600c:a08b:b0:4bc:9068:fc5a with SMTP id 5b1f17b1804b1-4bdcf8d692bmr465285425e9.19.1798810572735;
        Fri, 01 Jan 2027 05:36:12 -0800 (PST)
Received: from DESKTOP-OSK5VOE ([2a01:e0a:d10:7e20:e1a8:a691:7fba:7056])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4efae474099sm76961960f8f.1.2027.01.01.05.36.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 01 Jan 2027 05:36:12 -0800 (PST)
From: =?UTF-8?q?St=C3=A9phane=20ANCELOT?= <sancelot88@gmail.com>
To: linux-media@vger.kernel.org
Subject: [PATCH v2] media: meson: vdec: ignore the IRQ while a session is torn down
Date: Fri,  1 Jan 2027 14:35:54 +0100
Message-ID: <20270101133554.1956-1-sancelot88@gmail.com>
X-Mailer: git-send-email 2.53.0.windows.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20270101_053614_998245_D073D5F6 
X-CRM114-Status: GOOD (  28.12  )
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

Give the IRQ handlers their own session pointer. Clear it after the wait,
then wait for a handler that may be running. Any later IRQ is ignored.
cur_sess is still set until the end, so no other session can start before.

The bug was found by a player stress test on a X96 Mini (Amlogic S905W).
The analysis, the patch and this text were written with an AI assistant
(Claude Code).

Fixes: 3e7f51bd9607 ("media: meson: add v4l2 m2m video decoder driver")
Signed-off-by: Stéphane ANCELOT <sancelot88@gmail.com>
---

Notes:
    v2: After the automatic review of v1:
      - Ignore the IRQ instead of turning it off and on. In v1, cur_sess was
        cleared before enable_irq(), so a late IRQ could reach a session that had
        just started on another file. Now an IRQ that comes during the teardown
        is delivered and ignored before cur_sess is cleared.
      - No disable_irq()/enable_irq() on an IRQ that is already freed when the
        device is unbound with an open file. The rest of the teardown already
        uses freed data in that case; this patch does not change that.
      - Not changed: two sessions that start at the same time can still race on
        cur_sess in vdec_start_streaming(). That was there before.
    v1: https://lists.infradead.org/pipermail/linux-amlogic/2026-December/032576.html
    
    The oops was seen once, after about 30 min of a stress run, on 6.12.122 with
    local meson-vdec patches: seek fixes and the HEVC codec, which is not in
    mainline. The teardown and the IRQ handlers are the same in mainline, and
    the VP9 codec uses its private data in the IRQ thread in the same way, but I
    have not seen this oops with a mainline codec.
    
    v2 was tested on 6.12.122 with those patches: 107 HEVC streams (1080p and
    2160p) stopped 0 to 600 ms after a seek, and about 1 min of sessions started
    while another one stops, gave no oops. An added message showed no late IRQ
    in these runs, so the new check itself was not exercised. With v1, the same
    HEVC test ignored 2 of them. I did not reproduce the oops with this test
    before the change.
    
    On mainline (f69035c81d74), it was only built, for arm64 with W=1 and no
    warning. It was not run there.
    
    Patch 04/19 of Anand Moon's series covers the same race, but calls
    synchronize_irq() before vdec_poweroff(), so an IRQ can still come after it:
    https://lore.kernel.org/linux-media/20260713120840.17427-5-linux.amoon@gmail.com/
    This patch is independent of that series, and small enough to go in first.
    Anand, feel free to take it into your series instead.

 drivers/staging/media/meson/vdec/vdec.c | 21 +++++++++++++++++++--
 drivers/staging/media/meson/vdec/vdec.h |  4 ++++
 2 files changed, 23 insertions(+), 2 deletions(-)

diff --git a/drivers/staging/media/meson/vdec/vdec.c b/drivers/staging/media/meson/vdec/vdec.c
index c7c755ea9..e2562d132 100644
--- a/drivers/staging/media/meson/vdec/vdec.c
+++ b/drivers/staging/media/meson/vdec/vdec.c
@@ -119,6 +119,14 @@ static void vdec_poweroff(struct amvdec_session *sess)
 
 	sess->should_stop = 1;
 	vdec_wait_inactive(sess);
+
+	/*
+	 * An IRQ can still come. Its thread would run on what is freed from
+	 * here on: ignore it, and wait for the one that may be running.
+	 */
+	WRITE_ONCE(sess->core->irq_sess, NULL);
+	synchronize_irq(sess->core->vdec_irq);
+
 	if (codec_ops->drain)
 		codec_ops->drain(sess);
 
@@ -343,6 +351,7 @@ static int vdec_start_streaming(struct vb2_queue *q, unsigned int count)
 
 	sess->status = STATUS_INIT;
 	core->cur_sess = sess;
+	WRITE_ONCE(core->irq_sess, sess);
 	schedule_work(&sess->esparser_queue_work);
 	return 0;
 
@@ -951,7 +960,11 @@ static const struct v4l2_file_operations vdec_fops = {
 static irqreturn_t vdec_isr(int irq, void *data)
 {
 	struct amvdec_core *core = data;
-	struct amvdec_session *sess = core->cur_sess;
+	struct amvdec_session *sess = READ_ONCE(core->irq_sess);
+
+	/* Raised while the decoder is being stopped */
+	if (!sess)
+		return IRQ_HANDLED;
 
 	sess->last_irq_jiffies = get_jiffies_64();
 
@@ -961,7 +974,10 @@ static irqreturn_t vdec_isr(int irq, void *data)
 static irqreturn_t vdec_threaded_isr(int irq, void *data)
 {
 	struct amvdec_core *core = data;
-	struct amvdec_session *sess = core->cur_sess;
+	struct amvdec_session *sess = READ_ONCE(core->irq_sess);
+
+	if (!sess)
+		return IRQ_HANDLED;
 
 	return sess->fmt_out->codec_ops->threaded_isr(sess);
 }
@@ -1048,6 +1064,7 @@ static int vdec_probe(struct platform_device *pdev)
 	irq = platform_get_irq_byname(pdev, "vdec");
 	if (irq < 0)
 		return irq;
+	core->vdec_irq = irq;
 
 	ret = devm_request_threaded_irq(core->dev, irq, vdec_isr,
 					vdec_threaded_isr, IRQF_ONESHOT,
diff --git a/drivers/staging/media/meson/vdec/vdec.h b/drivers/staging/media/meson/vdec/vdec.h
index 7a5d8e871..ecca719a0 100644
--- a/drivers/staging/media/meson/vdec/vdec.h
+++ b/drivers/staging/media/meson/vdec/vdec.h
@@ -66,6 +66,8 @@ struct amvdec_session;
  * @v4l2_dev: v4l2 device
  * @cur_sess: current decoding session
  * @lock: video device lock
+ * @vdec_irq: decoder interrupt
+ * @irq_sess: session the decoder interrupt works on, NULL once it is torn down
  */
 struct amvdec_core {
 	void __iomem *dos_base;
@@ -91,6 +93,8 @@ struct amvdec_core {
 
 	struct amvdec_session *cur_sess;
 	struct mutex lock;
+	int vdec_irq;
+	struct amvdec_session *irq_sess;
 };
 
 /**
-- 
2.43.0


