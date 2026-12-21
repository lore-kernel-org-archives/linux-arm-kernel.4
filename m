Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5ADE2606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 21 Dec 2026 01:22:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=mfa84Bk4;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KkQ9GKbA
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=OXqY7UQeeJ4LLmcIYq/rTm0AHF+GTuv/TD3USA71Ubw=; b=mfa84Bk4r3KAr6
	d5/oU43DrMYfJE8WAVh/6FUGbCbdWhDzqoMuvx1XiULm1N2EKhpvBbAw9Eswh4SVKigCFadLfIWRt
	7hD/ipvrLG5FnoM1OIXU8U2BqK0KLYZ8DQNPiBCyxRgno+RpHCC9SxAtKf1LDw9qEdkMKjKsXvHul
	NA3ndnDTFc3smXvNqSLOkrveipiKSY65TkjFC+a7AueDKWMYmG3f/5hMSsSyoBOT5NOq/EyViFkGM
	ElIiSEh5whNozRU6OZ1Ir1O56UtTGaUvdT6WZyj6uX5Aj+2oLjg6AOVKvtp4t73uzXGtKwFLhkTU4
	+chN27CBKZLr55cdSVBw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfS6W-000000071kB-2Jjv;
	Mon, 21 Dec 2026 01:22:20 +0000
Received: from mail-qk1-x731.google.com ([2607:f8b0:4864:20::731])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfS6N-000000071gr-2EJe
	for linux-arm-kernel@lists.infradead.org;
	Mon, 21 Dec 2026 01:22:12 +0000
Received: by mail-qk1-x731.google.com with SMTP id af79cd13be357-94c91e29ebaso519557585a.0
        for <linux-arm-kernel@lists.infradead.org>; Sun, 20 Dec 2026 17:22:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797816130; x=1798420930; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=OXqY7UQeeJ4LLmcIYq/rTm0AHF+GTuv/TD3USA71Ubw=;
        b=KkQ9GKbAWih51NCe1jmthnQfEv72p7wX2UzT2sHWmKmnS53i5uOM8UVRUgDtyQCxyP
         +giI7QOIcCxmA4XupQpYWCmL/t+GYEBVkVr/TLQlhhKbLTm3r9pgwfUEvYkOdOZ+gZDT
         IijexdMjorePGdyZUMwXcjqcsE65ZxMgwIwmGdNVYJr/WBkZVGYKOqGy10H+M5H8ax0a
         w9M8b/q5k4/toyNZ8L7Qio3ZgiOHKXKikQoRvvdF7tTjdlMxL0DpnYMZi+kPAuJTP01Z
         TkNibNyYtpjRpNbFYBINUyxd1Hewx0/F2XjoVmVaxtcAzpQoJH3EpLCpM59L36/hb22B
         7XRA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797816130; x=1798420930;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=OXqY7UQeeJ4LLmcIYq/rTm0AHF+GTuv/TD3USA71Ubw=;
        b=vZRyvpi925zV01yb8BlBJEEHybFG4PmT4qLYtGVsU1HTWWN5BL2135mXwafGlBwbLv
         38aF4rKNYjcOlNyMvab0dmaVVSSCiKvTyL9g79YQ1L5v1gMlmJeZWKN3DT3HPCxmU9Tn
         mnsT4gjNobuSjFDEQlceGO39lbJZRUBzert8FBFthHjw00MRpKt2lQtaSp7MAeOeuk5E
         DfKXER4jPWCga7JuTd6/38HnL/WCAtu77U0ddCPDeEsZH8pApczNkM4T0+COs7vpk0ct
         J7yNUk2irJp0akmtS+G2BM4ng8U5vG/TbcP/0Z1Iv+fY09NW5hQQOxIi33PHhCVyRkd7
         nKMQ==
X-Forwarded-Encrypted: i=1; AL+hErFP9XwkDHRsrwCgWQoyJg7V9dgdj1XUE/y+ulKgIKEkP3rXvoxD55zZb60eSqEqoN6IHv5nVP2w0rD8N5wtLvqP@lists.infradead.org
X-Gm-Message-State: AB4q+uFUvjkvHsqwbsjH7D14eSLjKsWRP8yMiv0KSAAYJX0yy6EdYFI/
	nCUbGs2aLJbrReI5OYpXRJQnQoF+zk7fyegn5tY7nsd2E8tYgKO1d0uW
X-Gm-Gg: AZFdTZcT1xC83UykcBJdTz7jVIaJOG80wESVSpSA3CqBZZf6C4o6i69a2syCwAmm3Y6
	qTsSqklclZ44QF7aHTkDV6YEXnCFyboT1sb3FtTvi4OMUkFcHB5LK2FmngZkzYiTd+HMGTShcpu
	oZwz0nnCN68hQuNnjhRm0n8VIBFhYya8QZeTzb7xxpJCdLzZNJ4jpARLMr3oOcM/qIndKWROkIz
	MjHwiz/0FtVHI4effqoUiNkDgkygWJVQIicE+ZhzBMYtP3FH5Y+wsSlgsHVm2dFeq4HgMQqF3Px
	vQIEH6rZwY4wUBU/Rmk/QxngRZ5amfJCuDxYrJTgd/AEXr7aD62jNd7S1pC6sqG4RbclKLuUPp/
	X/7vJP9pzfE8w9sUy8or2QLwRkDh0FdpFSInfE/HDbxUFmPWiRSCYLMrLBTu0L+C/38rrlMLqqV
	XjwOqepH04w9hj7lsnMmHkOgWIxZg7uV4ly/tTNcPxEKKB7CgEux7CxPg/aPpYw5NMTFDaAkZJh
	nEm/AV0BJJCG0jm8cao/3pVy3ozihJWdxDGFn9Hx3M5YxBbZeDNaa1cmInaQdFTaYHM8wt9/wH9
	xA7RI8M/gbwaIZC+r4d8114rXg7Md1y4d74wWY7K2TLxvTcN3QzZhrjr1SkFFHrHkiVQwPfVT76
	7vF/1PqBhKxNgJ6vgn1oUgGpMu70lcQ==
X-Received: by 2002:a05:620a:40c6:b0:93f:11ee:ba5f with SMTP id af79cd13be357-9520c326267mr1086407685a.79.1797816130108;
        Sun, 20 Dec 2026 17:22:10 -0800 (PST)
Received: from LAPTOP-DPAKMOI4.it.purdue.edu (pal-210-106-74.itap.purdue.edu. [128.210.106.74])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-9529c19192dsm334571285a.33.2026.12.20.17.22.09
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 17:22:09 -0800 (PST)
From: Yifei Gao <gyf161023@gmail.com>
To: Hugues Fruchet <hugues.fruchet@foss.st.com>,
	Alain Volmat <alain.volmat@foss.st.com>,
	Mauro Carvalho Chehab <mchehab@kernel.org>,
	Maxime Coquelin <mcoquelin.stm32@gmail.com>,
	Alexandre Torgue <alexandre.torgue@foss.st.com>
Cc: linux-media@vger.kernel.org,
	linux-stm32@st-md-mailman.stormreply.com,
	linux-arm-kernel@lists.infradead.org,
	Yifei Gao <gyf161023@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH 2/2] media: stm32: dcmi: take dcmi->lock in dcmi_graph_notify_complete()
Date: Mon, 21 Dec 2026 01:21:56 +0000
Message-ID: <20261221012201.22580-3-gyf161023@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261221012201.22580-1-gyf161023@gmail.com>
References: <20261221012201.22580-1-gyf161023@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261220_172211_581528_E55BB0AB 
X-CRM114-Status: GOOD (  15.61  )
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
Sender: "linux-arm-kernel" <linux-arm-kernel-bounces@lists.infradead.org>
X-Spam-Status: No, score=-16.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The video node is registered in dcmi_probe(), but the source subdev and
the format state are set up later in dcmi_graph_notify_complete()
without dcmi->lock. An open() or ioctl that runs in between can
dereference a NULL dcmi->sd_formats, since dcmi_formats_init() sets
num_of_sd_formats first, and dcmi_set_default_fmt() can overwrite a
format that S_FMT has just applied.

Hold dcmi->lock while the source and format state are set up, and read
dcmi->source in dcmi_open() only after taking the lock.

Found by static analysis.

Fixes: 34f8d704a32a ("media: stm32-dcmi: add media controller support")
Cc: stable@vger.kernel.org
Assisted-by: Claude:claude-opus-5-5
Signed-off-by: Yifei Gao <gyf161023@gmail.com>
---
Compile-tested only.

 drivers/media/platform/st/stm32/stm32-dcmi.c | 33 +++++++++++++-------
 1 file changed, 22 insertions(+), 11 deletions(-)

diff --git a/drivers/media/platform/st/stm32/stm32-dcmi.c b/drivers/media/platform/st/stm32/stm32-dcmi.c
index 72a9170e9..2c7d30250 100644
--- a/drivers/media/platform/st/stm32/stm32-dcmi.c
+++ b/drivers/media/platform/st/stm32/stm32-dcmi.c
@@ -1527,12 +1527,14 @@ MODULE_DEVICE_TABLE(of, stm32_dcmi_of_match);
 static int dcmi_open(struct file *file)
 {
 	struct stm32_dcmi *dcmi = video_drvdata(file);
-	struct v4l2_subdev *sd = dcmi->source;
+	struct v4l2_subdev *sd;
 	int ret;
 
 	if (mutex_lock_interruptible(&dcmi->lock))
 		return -ERESTARTSYS;
 
+	sd = dcmi->source;
+
 	ret = v4l2_fh_open(file);
 	if (ret < 0)
 		goto unlock;
@@ -1845,6 +1847,7 @@ static int dcmi_framesizes_init(struct stm32_dcmi *dcmi)
 static int dcmi_graph_notify_complete(struct v4l2_async_notifier *notifier)
 {
 	struct stm32_dcmi *dcmi = notifier_to_dcmi(notifier);
+	struct v4l2_subdev *source;
 	int ret;
 
 	/*
@@ -1852,47 +1855,55 @@ static int dcmi_graph_notify_complete(struct v4l2_async_notifier *notifier)
 	 * we search for the source subdevice
 	 * in order to expose it through V4L2 interface
 	 */
-	dcmi->source = media_entity_to_v4l2_subdev(dcmi_find_source(dcmi));
-	if (!dcmi->source) {
+	source = media_entity_to_v4l2_subdev(dcmi_find_source(dcmi));
+	if (!source) {
 		dev_err(dcmi->dev, "Source subdevice not found\n");
 		return -ENODEV;
 	}
 
+	/*
+	 * The video device is already registered, so serialize the format
+	 * setup below against open() and the ioctls.
+	 */
+	mutex_lock(&dcmi->lock);
+
+	dcmi->source = source;
+
 	dcmi->vdev->ctrl_handler = dcmi->source->ctrl_handler;
 
 	ret = dcmi_formats_init(dcmi);
 	if (ret) {
 		dev_err(dcmi->dev, "No supported mediabus format found\n");
-		return ret;
+		goto unlock;
 	}
 
 	ret = dcmi_framesizes_init(dcmi);
 	if (ret) {
 		dev_err(dcmi->dev, "Could not initialize framesizes\n");
-		return ret;
+		goto unlock;
 	}
 
 	ret = dcmi_get_sensor_bounds(dcmi, &dcmi->sd_bounds);
 	if (ret) {
 		dev_err(dcmi->dev, "Could not get sensor bounds\n");
-		return ret;
+		goto unlock;
 	}
 
 	ret = dcmi_set_default_fmt(dcmi);
 	if (ret) {
 		dev_err(dcmi->dev, "Could not set default format\n");
-		return ret;
+		goto unlock;
 	}
 
 	ret = devm_request_threaded_irq(dcmi->dev, dcmi->irq, dcmi_irq_callback,
 					dcmi_irq_thread, IRQF_ONESHOT,
 					dev_name(dcmi->dev), dcmi);
-	if (ret) {
+	if (ret)
 		dev_err(dcmi->dev, "Unable to request irq %d\n", dcmi->irq);
-		return ret;
-	}
 
-	return 0;
+unlock:
+	mutex_unlock(&dcmi->lock);
+	return ret;
 }
 
 static void dcmi_graph_notify_unbind(struct v4l2_async_notifier *notifier,
-- 
2.34.1


