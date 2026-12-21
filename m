Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 77469606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 21 Dec 2026 01:21:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=fi/vVvTd;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TbjM9NKG
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=+2wItnhYH42VvpundlrN5gZqpqRgqKJYe1L2qXJ3bhM=; b=fi/vVvTdBOHWtnjxZM26xeUt2Z
	J5qeRxOxu/mLgUFcMFy75k+AnX+2EByvr7K9WJNkuT9tsN3820VM/7zBZISUIN+32anGi93kiwLXt
	xv7dyAVx+IvO6YgnWTwYPB2uk4C9XWuxCwlCIlFGqQTXooKKS9+norau82JfMotU/qoPEOx3btoXz
	4yeIaxDLybP/pHKMAThL3ArC0WactxnKFyuZXp+ioM1vaCyzDJn2Da7Lyzh3hla6xAKtBxfj0dQC7
	qtGoBzrqe5ws0ZQxVwnSOVSyirx3DCvLi4CrU0bEUp9J3BvnC2zUz4GCaWo6pUb8e2zjPQMj5TWZ2
	Ukhr3jZQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfS5G-000000071aV-3hWl;
	Mon, 21 Dec 2026 01:21:02 +0000
Received: from mail-qt1-x82a.google.com ([2607:f8b0:4864:20::82a])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfS5E-000000071a8-2uQP
	for linux-arm-kernel@lists.infradead.org;
	Mon, 21 Dec 2026 01:21:02 +0000
Received: by mail-qt1-x82a.google.com with SMTP id d75a77b69052e-56073bddeb9so11914501cf.0
        for <linux-arm-kernel@lists.infradead.org>; Sun, 20 Dec 2026 17:20:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797816059; x=1798420859; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=+2wItnhYH42VvpundlrN5gZqpqRgqKJYe1L2qXJ3bhM=;
        b=TbjM9NKGvwt1XEnvQ0TmL2y0YYo5HHuxqik3BDjIrEYOh5Q9XFZw5nPJt9PDA9hRR3
         hJY7RWy1vgVdMGlIi4+AGgpe/cRKEsMLRQwx5fE9jmUvjFZpc0/5QffYdrjh3Y345MLI
         dXbLWRWmCF/9RKCIJSfGQC758Uqp6giOb5iQ++WCDHLLwgycTaUNn7cEAxl2IcCrW2Ez
         YRAIO/Fw481T1Exfl/vAq7+dXKwnSRxt9bzd8u/Y3GOrT7OlV0B8iNVqyyAhiBHxrvPL
         83fUroNT7L3FDBPswD4UxyvZVREl/GFChk3DHVp9aggJDXOFl6h4HOlc9CkD4gl8Co+X
         nz/A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797816059; x=1798420859;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=+2wItnhYH42VvpundlrN5gZqpqRgqKJYe1L2qXJ3bhM=;
        b=rFPPuvJFubRkZLUgYyBKDhmrgRVGwc90KFuWvDKFuUqiyB8bbgZ9n1JnW/FNsLstD9
         J5PrCq6hYDXqQADrPKxr5iJoLjbdZ5u7YwGUncmbBwHHWFOH0x1S7DR+6RmMFTjNe4yw
         jpq3FrhJ6sWwGPAdvWV0zvadb8ml/PRfQgDMPDENslwlipGSSmWgKPnJoQMnGBzR8ZMN
         qX3KZBfk0Wn8wUx3CO+brGbJAgpTX7n1igfsl+9LxeYbg1jIYy4jCmqC3oHdXcXx1V+f
         B9gu9hr2CTJtskKnEOZrWM5Xv5p92Ag1FLqKui6afjGGXgrxYKL0M2cX7Pp/dPsmf+2u
         XO2w==
X-Forwarded-Encrypted: i=1; AL+hErG1E5V5pAtDWR8wVB3343ugsB8JEfV1Bm+c9B2tc7MNrwX9ZEZ+ttSnNuQH5D/Ee+C4J6X405cP7vrF+cUkSxPj@lists.infradead.org
X-Gm-Message-State: AB4q+uGcKaRuGVG6V4psyG6lGBtWn5f9MTbuuz5byRLThVWn9eqsPy/h
	OHm44IySIBi+sE9voZQT4FEuEEXHa9O2PWF9ngazTagFpf1+htF5Iqjm
X-Gm-Gg: AZFdTZfduqZ/DqbSnO1ey8O838ZeCCnSaMOxptunryczL+/o9MI2lj36CABim9NLZHb
	sTf1KI+0a6wNGrv1qFgU4PdPVjlLoDLcOKpMPZ7z3h7fV1AQv/GoTT+g8vnFM+KRAhwbOZtMEW1
	3AA0thi30UQ66YwzMhpqKnwIDRdEmG8Rwxo0phdjUN8TrywSh365Qfl+NDzpwVIyA8Wi75cXFpK
	smARCh8IFLsUl43V5yk1oHiOBDamxD2iN/12xQZfHPOu8wEpgdxWHKhMySJPRvM5nV4Y1aszRDw
	dBb0X8qccxUeA9Opwb5fvXu2Ng08wlW8/PyU/aVKLYBu7RMd1Oat90BGP4SWCWqoJLHAAC+j9zu
	nDMHGH2FHVzN3Y3JzsUVo6teS0LHiLhNKIQd96l1QCn6prBGaP4UjCnAJ3TqQHJ6mNgQkAghY4n
	I+LrGX45nGgGLYSRg8/cfNpqlj9eSPUJcXwdVfUeOzqfg6k1wHteGiwp+QQoUVYqYAssuZYcV/e
	7YuLM70CJSsa62LXGaNmDZeWAWmTxTyZIeaOSBcY7sDoKlQR1S+shKUGUT3WADqrFO8I2qe6iit
	KYoWUwgJyoc09HXRBVlA5/PqVUpyiPMhLpOnM6X7+8Cjz1w8g/vwIpplPmXSdvId1GnrZI6AfFu
	nMLFVcu6w6NnW3AL51BIWatF3L1rGaQ==
X-Received: by 2002:a05:622a:512:b0:55e:e89:9f32 with SMTP id d75a77b69052e-56066a01896mr109311371cf.37.1797816058801;
        Sun, 20 Dec 2026 17:20:58 -0800 (PST)
Received: from LAPTOP-DPAKMOI4.it.purdue.edu (pal-210-106-74.itap.purdue.edu. [128.210.106.74])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-5606fb3b58fsm42628741cf.11.2026.12.20.17.20.58
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 17:20:58 -0800 (PST)
From: Yifei Gao <gyf161023@gmail.com>
To: Eddie James <eajames@linux.ibm.com>,
	Mauro Carvalho Chehab <mchehab@kernel.org>,
	Joel Stanley <joel@jms.id.au>,
	Andrew Jeffery <andrew@codeconstruct.com.au>,
	Ryan Chen <ryan_chen@aspeedtech.com>,
	Billy Tsai <billy_tsai@aspeedtech.com>
Cc: linux-media@vger.kernel.org,
	openbmc@lists.ozlabs.org,
	linux-arm-kernel@lists.infradead.org,
	linux-aspeed@lists.ozlabs.org,
	Yifei Gao <gyf161023@gmail.com>
Subject: [PATCH] media: aspeed: Serialize resolution work with the v4l2 paths
Date: Mon, 21 Dec 2026 01:20:51 +0000
Message-ID: <20261221012052.21507-1-gyf161023@gmail.com>
X-Mailer: git-send-email 2.43.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261220_172100_752911_63B56929 
X-CRM114-Status: GOOD (  19.54  )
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

aspeed_video_resolution_work() runs mode detection and starts frames
without any lock, racing with open(), S_INPUT, start_streaming() and
buf_queue(). Concurrent detections steal each other's results, and
concurrent frame starts can leak the BCD buffer. If stop_streaming()
runs between the worker's STREAMING test and start_frame, the engine
DMAs into a buffer already returned to vb2.

The worker cannot take video_lock, so add hw_lock nested inside it and
take it around mode detection, frame start and the STREAMING clear.

Found by static analysis.

Fixes: d2b4387f3bdf ("media: platform: Add Aspeed Video Engine driver")
Assisted-by: Claude:claude-opus-5-5
Signed-off-by: Yifei Gao <gyf161023@gmail.com>
---
Compile-tested only.

 drivers/media/platform/aspeed/aspeed-video.c | 27 +++++++++++++++++++-
 1 file changed, 26 insertions(+), 1 deletion(-)

diff --git a/drivers/media/platform/aspeed/aspeed-video.c b/drivers/media/platform/aspeed/aspeed-video.c
index 95bb3b75d..32dbee9a0 100644
--- a/drivers/media/platform/aspeed/aspeed-video.c
+++ b/drivers/media/platform/aspeed/aspeed-video.c
@@ -287,6 +287,8 @@ struct aspeed_video_perf {
  *
  * version:		holds the version of aspeed SoC
  * res_work:		holds the delayed_work for res-detection if unlock
+ * hw_lock:		serializes mode detection and frame start between
+ *			res_work and the v4l2/vb2 paths
  * buffers:		holds the list of buffer queued from user
  * flags:		holds the state of video
  * sequence:		holds the last number of frame completed
@@ -323,6 +325,7 @@ struct aspeed_video {
 	struct vb2_queue queue;
 	struct video_device vdev;
 	struct mutex video_lock;	/* v4l2 and videobuf2 lock */
+	struct mutex hw_lock;
 
 	struct regmap *scu;
 	struct regmap *gfx;
@@ -1408,6 +1411,8 @@ static void aspeed_video_init_regs(struct aspeed_video *video)
 
 static void aspeed_video_start(struct aspeed_video *video)
 {
+	mutex_lock(&video->hw_lock);
+
 	aspeed_video_on(video);
 
 	aspeed_video_init_regs(video);
@@ -1417,6 +1422,8 @@ static void aspeed_video_start(struct aspeed_video *video)
 
 	/* Set timings since the device is being opened for the first time */
 	aspeed_video_update_timings(video, &video->detected_timings);
+
+	mutex_unlock(&video->hw_lock);
 }
 
 static void aspeed_video_stop(struct aspeed_video *video)
@@ -1546,6 +1553,8 @@ static int aspeed_video_set_input(struct file *file, void *fh, unsigned int i)
 		return -EINVAL;
 	}
 
+	mutex_lock(&video->hw_lock);
+
 	video->input = i;
 
 	if (video->version == 6) {
@@ -1565,6 +1574,8 @@ static int aspeed_video_set_input(struct file *file, void *fh, unsigned int i)
 	if (!video->v4l2_input_status)
 		aspeed_video_update_timings(video, &video->detected_timings);
 
+	mutex_unlock(&video->hw_lock);
+
 	return 0;
 }
 
@@ -1846,6 +1857,8 @@ static void aspeed_video_resolution_work(struct work_struct *work)
 	struct aspeed_video *video = container_of(dwork, struct aspeed_video,
 						  res_work);
 
+	mutex_lock(&video->hw_lock);
+
 	aspeed_video_on(video);
 
 	/* Exit early in case no clients remain */
@@ -1873,6 +1886,8 @@ static void aspeed_video_resolution_work(struct work_struct *work)
 	}
 
 done:
+	mutex_unlock(&video->hw_lock);
+
 	clear_bit(VIDEO_RES_CHANGE, &video->flags);
 	wake_up_interruptible_all(&video->wait);
 }
@@ -1966,9 +1981,10 @@ static int aspeed_video_start_streaming(struct vb2_queue *q,
 	video->perf.duration_max = 0;
 	video->perf.duration_min = 0xffffffff;
 
+	mutex_lock(&video->hw_lock);
 	aspeed_video_update_regs(video);
-
 	rc = aspeed_video_start_frame(video);
+	mutex_unlock(&video->hw_lock);
 	if (rc) {
 		aspeed_video_bufs_done(video, VB2_BUF_STATE_QUEUED);
 		return rc;
@@ -1983,7 +1999,9 @@ static void aspeed_video_stop_streaming(struct vb2_queue *q)
 	int rc;
 	struct aspeed_video *video = vb2_get_drv_priv(q);
 
+	mutex_lock(&video->hw_lock);
 	clear_bit(VIDEO_STREAMING, &video->flags);
+	mutex_unlock(&video->hw_lock);
 
 	rc = wait_event_timeout(video->wait,
 				!test_bit(VIDEO_FRAME_INPRG, &video->flags),
@@ -1995,11 +2013,15 @@ static void aspeed_video_stop_streaming(struct vb2_queue *q)
 		 * Need to force stop any DMA and try and get HW into a good
 		 * state for future calls to start streaming again.
 		 */
+		mutex_lock(&video->hw_lock);
+
 		aspeed_video_reset(video);
 
 		aspeed_video_init_regs(video);
 
 		aspeed_video_get_resolution(video);
+
+		mutex_unlock(&video->hw_lock);
 	}
 
 	aspeed_video_bufs_done(video, VB2_BUF_STATE_ERROR);
@@ -2018,9 +2040,11 @@ static void aspeed_video_buf_queue(struct vb2_buffer *vb)
 	list_add_tail(&avb->link, &video->buffers);
 	spin_unlock_irqrestore(&video->lock, flags);
 
+	mutex_lock(&video->hw_lock);
 	if (test_bit(VIDEO_STREAMING, &video->flags) &&
 	    !test_bit(VIDEO_FRAME_INPRG, &video->flags) && empty)
 		aspeed_video_start_frame(video);
+	mutex_unlock(&video->hw_lock);
 }
 
 static const struct vb2_ops aspeed_video_vb2_ops = {
@@ -2331,6 +2355,7 @@ static int aspeed_video_probe(struct platform_device *pdev)
 	video->dev = &pdev->dev;
 	spin_lock_init(&video->lock);
 	mutex_init(&video->video_lock);
+	mutex_init(&video->hw_lock);
 	init_waitqueue_head(&video->wait);
 	INIT_DELAYED_WORK(&video->res_work, aspeed_video_resolution_work);
 	INIT_LIST_HEAD(&video->buffers);
-- 
2.34.1


