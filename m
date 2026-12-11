Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A7CB8606A33A
	for <linux-arm-kernel@archiver.kernel.org>; Fri, 11 Dec 2026 09:36:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=kdaNnOv1;
	dkim=pass (1024-bit key) header.d=stu.pku.edu.cn header.i=@stu.pku.edu.cn header.a=rsa-sha256 header.s=default header.b=P9W3jDyK
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=A4b7p7JoIEGtvNDjqfviqgm0KRcAYcwnM3d+SAwQtVA=; b=kdaNnOv13oFYA3R4NPlpc4nAVM
	auvLJoCKZbq6mFr6pBxuF5rA22v1L1TYxrjFW6p888ajormikYRFwtfIxUKTwIZ6futiSEOi4Xzur
	aiSWG9UCx6RpUFh9t0L947RjLZcFWRg2JgsapmfmMO7q0TcAeLWhyALN6Hpa4fym/SfLE1FL/xIqK
	I2wEOPNYqFyDKfvSlLcI5iltAdAUROEZFzcVLrOUAKgQxoCrOQstlqaMZN7DTIIILZGYD2j633OBL
	Luwke10X8g/UDj2dzGjl/dyXzTxfhqEwb4rozKax83AZd7cagFNmEAf17MG5fglpgZzNauOhuIcnz
	qt2bKlPQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbx32-00000000FiJ-2Ri5;
	Fri, 11 Dec 2026 09:36:16 +0000
Received: from mail-m49197.qiye.163.com ([45.254.49.197])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbx2N-00000000Fb9-38fc
	for linux-arm-kernel@lists.infradead.org;
	Fri, 11 Dec 2026 09:36:15 +0000
Received: from AAStation.lan (unknown [58.206.232.49])
	by smtp.qiye.163.com (Hmail) with ESMTP id 709708f90;
	Fri, 11 Dec 2026 17:35:33 +0800 (GMT+08:00)
From: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
To: Jernej Skrabec <jernej.skrabec@gmail.com>,
	linux-media@vger.kernel.org,
	linux-sunxi@lists.linux.dev
Cc: Mauro Carvalho Chehab <mchehab@kernel.org>,
	Chen-Yu Tsai <wens@kernel.org>,
	Samuel Holland <samuel@sholland.org>,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH] media: sun8i-rotate: init m2m before video_register_device
Date: Fri, 11 Dec 2026 17:35:31 +0800
Message-ID: <20261211093532.608514-1-yuanfuxie@stu.pku.edu.cn>
X-Mailer: git-send-email 2.43.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-HM-Tid: 0aa26475378003a1kunm41262f85d1b3b
X-HM-MType: 10
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVlDSk0aVkkYTU5JTRhKSxhNGlYeHw
	5VEwETFhoSFyQUDg9ZV1kYEgtZQVlOQ1VJS01VSUhJVU9CWVdZFhoPEhUdFFlBWU9LSFVKS0lCQ0
	NMVUpLS1VLWQY+
DKIM-Signature: a=rsa-sha256;
	b=P9W3jDyKhNP/l9saJW71b2f/70fS0cWvkSpBr/susoBAPpB7aCYnk8ZigTx7M1/QGpv5akwjtXK77EahZWYH3unhWLVdkuCzpePB8+MPgN9aVdK15dWkND1kqGHtuqOsC1TIe2GXa29Nh136kwNwIwh7kMdCZM5UltY10pk2OWE=; s=default; c=relaxed/relaxed; d=stu.pku.edu.cn; v=1;
	bh=A4b7p7JoIEGtvNDjqfviqgm0KRcAYcwnM3d+SAwQtVA=;
	h=date:mime-version:subject:message-id:from;
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261211_013535_982433_720A8A29 
X-CRM114-Status: GOOD (  13.23  )
X-Spam-Score: -2.1 (--)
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
X-Spam-Status: No, score=-19.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

rotate_probe() registers the video device with video_register_device()
before calling v4l2_m2m_init().  The character device is created inside
video_register_device(), so /dev/videoN is openable while
dev->m2m_dev is still NULL.

rotate_open() stores that NULL pointer in the m2m context, and the
matching close() goes through v4l2_m2m_ctx_release() into
v4l2_m2m_cancel_job(), which takes m2m_dev->job_spinlock without a NULL
check.  A plain open() and close() issued while the probe is between
the two calls therefore dereferences the NULL m2m device.

Move v4l2_m2m_init() ahead of video_register_device() and release the
m2m device if the video device registration fails.

The crash seen when the device is opened and closed during the window:

 Oops: general protection fault, probably for non-canonical address
 0xdffffc0000000046: 0000 [#1] SMP KASAN NOPTI
 KASAN: null-ptr-deref in range [0x0000000000000230-0x0000000000000237]
 RIP: 0010:kasan_byte_accessible+0x15/0x30
 Call Trace:
  <TASK>
  v4l2_m2m_cancel_job+0x9c/0x320 [v4l2_mem2mem]
  v4l2_m2m_ctx_release+0x12/0x30 [v4l2_mem2mem]
  rotate_release+0x83/0xa0 [sun8i_rotate]
  v4l2_release+0x130/0x1b0
  __fput+0x1f6/0x4b0
  __x64_sys_close+0x55/0x90
  </TASK>

Fixes: d77182ada3d4 ("media: sun8i: Add Allwinner A83T Rotate driver")
Cc: stable@vger.kernel.org
Signed-off-by: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
---
 .../sunxi/sun8i-rotate/sun8i_rotate.c         | 21 +++++++++----------
 1 file changed, 10 insertions(+), 11 deletions(-)

Tested on the 7.4.0-rc6 kernel 292ac9b693fa (KASAN, lockdep) with QEMU and
the unmodified driver built from the same tree.  A kprobe widened the
return of __video_register_device() by one second, and a plain open()
and close() of the appearing /dev/video0 was issued from the other CPU.
Before the patch, 3/3 runs hit a general protection fault / KASAN
null-ptr-deref in v4l2_m2m_cancel_job, reached from rotate_release();
with the patch, the same open() and close() succeeded and no splat was
reported (1/1).  The patch applies to v7.4-rc6 (292ac9b693fa) and
checkpatch --strict is clean; W=1 and default builds add no new
warnings.

diff --git a/drivers/media/platform/sunxi/sun8i-rotate/sun8i_rotate.c b/drivers/media/platform/sunxi/sun8i-rotate/sun8i_rotate.c
index b603f70dc6cf..077d4e3a234e 100644
--- a/drivers/media/platform/sunxi/sun8i-rotate/sun8i_rotate.c
+++ b/drivers/media/platform/sunxi/sun8i-rotate/sun8i_rotate.c
@@ -795,9 +795,19 @@ static int rotate_probe(struct platform_device *pdev)
 		 rotate_video_device.name);
 	video_set_drvdata(vfd, dev);
 
+	dev->m2m_dev = v4l2_m2m_init(&rotate_m2m_ops);
+	if (IS_ERR(dev->m2m_dev)) {
+		v4l2_err(&dev->v4l2_dev,
+			 "Failed to initialize V4L2 M2M device\n");
+		ret = PTR_ERR(dev->m2m_dev);
+
+		goto err_v4l2;
+	}
+
 	ret = video_register_device(vfd, VFL_TYPE_VIDEO, 0);
 	if (ret) {
 		v4l2_err(&dev->v4l2_dev, "Failed to register video device\n");
+		v4l2_m2m_release(dev->m2m_dev);
 
 		goto err_v4l2;
 	}
@@ -805,23 +815,12 @@ static int rotate_probe(struct platform_device *pdev)
 	v4l2_info(&dev->v4l2_dev,
 		  "Device registered as /dev/video%d\n", vfd->num);
 
-	dev->m2m_dev = v4l2_m2m_init(&rotate_m2m_ops);
-	if (IS_ERR(dev->m2m_dev)) {
-		v4l2_err(&dev->v4l2_dev,
-			 "Failed to initialize V4L2 M2M device\n");
-		ret = PTR_ERR(dev->m2m_dev);
-
-		goto err_video;
-	}
-
 	platform_set_drvdata(pdev, dev);
 
 	pm_runtime_enable(dev->dev);
 
 	return 0;
 
-err_video:
-	video_unregister_device(&dev->vfd);
 err_v4l2:
 	v4l2_device_unregister(&dev->v4l2_dev);
 

