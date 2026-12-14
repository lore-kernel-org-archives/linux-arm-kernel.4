Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CAA2C606A32E
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 14 Dec 2026 04:08:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=n8tB5hrr;
	dkim=pass (1024-bit key) header.d=foxmail.com header.i=@foxmail.com header.a=rsa-sha256 header.s=s201512 header.b=Dr0MrfKr
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Date:Subject:Cc:To:From:Message-ID:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=HYZxeCH9ZyaPCfkzebd+LgzfMT2W8T08Kn7EGqRZGYU=; b=n8tB5hrraQ9nvA
	RiKd/DpbNSSPCoGbNjZuuEWNtGuPhEwsAfVXru6Ay1Fnty0JS4dEwjAhFl3bcqaUHoZxAVo/XZJVh
	/bwv651eR2XFSjcQ2vhGY7BfcvR71HE+sfEp1A2mztSXlEL+HNlAg8dELN+8cPxzvxm65MmvBln0E
	BWfwgf94utCRSrVKstHg/CRnwfBd73CU6cs+vKAzswuYlZmheeb62B1f4iVrjSjswLD2yDPVPQSbK
	NGBV+qZJzW3H8LodvOsgo/QBdWVQ59kCMvO5SJDKLiYMoro+nThPNQFNxdsKLoLm5t2IP4kP1XsHq
	JUASftlcUioQHXrsNAfw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcxMO-00000006AKq-1kWl;
	Mon, 14 Dec 2026 04:08:24 +0000
Received: from out162-62-57-137.mail.qq.com ([162.62.57.137])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcxMK-00000006AK9-0hLS;
	Mon, 14 Dec 2026 04:08:23 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=foxmail.com;
	s=s201512; t=1797221290;
	bh=HYZxeCH9ZyaPCfkzebd+LgzfMT2W8T08Kn7EGqRZGYU=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Dr0MrfKrXF533fyKpKdjjx66jPy+u6IKDOy4RDqzc4qsVibMmRGBhedZRkOTBtFJM
	 rpA1tx2ybIqiDnrZnEiwahcpgBdhu1BK7iLFiDEYcQCVQ2AeO/g7IfUfhw0CMUpLUb
	 F6UBrXyy9VQEmebqJn9nPesTMoLWydVczneoL+Hs=
Received: from inspur.tailcf5bc0.ts.net ([58.206.232.74])
	by newxmesmtplogicsvrsza63-0.qq.com (NewEsmtp) with SMTP
	id 207A5C99; Mon, 14 Dec 2026 12:08:07 +0800
X-QQ-mid: xmsmtpt1797221287t532330yk
Message-ID: <tencent_1E9094607A3AB1A255D8033C6E71DE3F2308@qq.com>
X-QQ-XMAILINFO: N/WmRbclY25GJsJaj6h1FDMBIH5YrqcL0jcNuq7UDhH5lweMwVDK1VcWI38LRC
	 rnxPe9mPzGd3F/Sh5ZlXOJevTm1/Q1NCIauLVbuH6w82+EoDzw8Dt8vOToRwRBseQj/sdPSf+bdP
	 H0x+Qh6r57N0NqeO44is5/Dsko0x11S/8l1zSs3jYKygX9nOOJrdDu3NMiGxLIM7+WSYTUfL8kgl
	 0TCNR6DufMdKvjzyX/yFgq7vEhyp5VodBFxRQgNZiIWKp1NcsYDoBsvFHw2X3Xi1NSajDX9+hXVV
	 cW08nQe9Zv2tDxdiZp5Q+lpyhVWDlco477IGCaEXIGfHxUp78kopkLVuxv/V/EYbSCiMqnLUffaE
	 qcaiU7CQ2r/tQ+tHer9IsqbR+xw5JkV9nNPCRYA3raqstH8zqkFzaHC7cot8z0WPOXEa1rEe58Ee
	 WxMUBuatn6boL5/xRghKgz2Ht+FywITSgprRpYCGqLscP3Za8GZLkuVk6/npGUC1NIy3wPAC3lt6
	 sxSj2GRph1FSps1VvbnIEbkMBYlEIXIPTsdMu6PF1aRZHZB4PBwrv6Xz5OrfoZkcwLYAHSUH9ry1
	 PKfvMvcfgi53WEp9b13IKLNnscMH4f3Ce6nJtp+cHow/XIlaqrxw03FFbEOhU29/iJ8R9FRmeHjB
	 wvfGDIutTn94VVkMZAzwMERe+KuHOyKOSDvZZxa9EQ37Dsgj1QY6o0Fjrvra5qc2AL62rDNPh0Rk
	 a6mCqeHSXvsVPqQ/Yt/vhcVtgsJFUysWPsgTSPbWbIROaA9LvrXORWQfN6AEYcDbUmgtVrW8zZCc
	 tV9tXLFUR/OAy2wr9s6FnB2QdymrHoWAc043tCxiZ4S/s6IjWY3eG0gLmRkh+YwBcUgdUFdktMoO
	 ZEJUTPyl4SbxJGZGdKPFZqZs4M30UPHt+NNDRxQ6OiXveIPsYJwHnHGA4h19nnlac1cvNLcunPow
	 tCgT6U6q3ferYr3Ed6TsqslcbLzh5XZCVjCkw85zVOXUDbniTuJ5D34wPps6lEXBLPJUBGLWS32n
	 zybwvW8yPIeuzkp94yuOS8losfgAh4mhsfMvHS74Mjmb6ecT6ro/hF55UE3WYUWtXFFYRL8JQPbo
	 UtOcc7wOMuPrumodZ0w78Fk+bHdbm/1XM/5nZS
X-QQ-XMRINFO: Nq+8W0+stu50tPAe92KXseR0ZZmBTk3gLg==
From: Lingfei Cheng <chenglingfei@foxmail.com>
To: Neil Armstrong <neil.armstrong@linaro.org>,
	Mauro Carvalho Chehab <mchehab@kernel.org>,
	Kevin Hilman <khilman@baylibre.com>
Cc: Hans Verkuil <hverkuil@kernel.org>,
	Jerome Brunet <jbrunet@baylibre.com>,
	Martin Blumenstingl <martin.blumenstingl@googlemail.com>,
	linux-media@vger.kernel.org,
	linux-amlogic@lists.infradead.org,
	linux-arm-kernel@lists.infradead.org,
	Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>,
	Lingfei Cheng <chenglingfei@foxmail.com>
Subject: [PATCH v2] media: ge2d: free the IRQ before releasing m2m_dev
Date: Mon, 14 Dec 2026 04:08:05 +0000
X-OQ-MSGID: <20261214040805.1323675-1-chenglingfei@foxmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <sashiko-outbox-265550@kernel.org>
References: <tencent_19455CFE4F15243398964E9868363613CF06@qq.com> <sashiko-outbox-265550@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261213_200820_743032_367CD983 
X-CRM114-Status: GOOD (  14.51  )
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
X-Spam-Status: No, score=-16.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

ge2d_remove() releases m2m_dev before the managed IRQ is freed by
devres. If an interrupt arrives while a job is still active,
ge2d_isr() can pass the freed m2m_dev to v4l2_m2m_job_finish(),
resulting in a use-after-free.

Some probe error paths also disable the clock while the managed IRQ
handler remains registered.

An injected IRQ callback during removal produced this KASAN report.

  BUG: KASAN: slab-use-after-free in __raw_spin_lock_irqsave+0x4c/0xc0
  Read of size 1
  Call Trace:
    __raw_spin_lock_irqsave+0x4c/0xc0
    _raw_spin_lock_irqsave+0x12/0x40
    v4l2_m2m_job_finish+0x61/0x140 [v4l2_mem2mem]
    ge2d_isr+0x29b/0x2c0 [ge2d]

  Allocated by task 86:
    v4l2_m2m_init+0xdc/0x340 [v4l2_mem2mem]
    ge2d_probe+0x535/0x780 [ge2d]

  Freed by task 86:
    v4l2_m2m_release+0x1e/0x40 [v4l2_mem2mem]
    ge2d_remove+0x59/0xc0 [ge2d]

Request the IRQ with request_irq() after enabling the clock and
initializing m2m_dev. This keeps the handler unregistered on earlier
probe failures. Free the IRQ before releasing m2m_dev and disabling
the clock on removal and video registration failure. Save the IRQ
number obtained during probe for use during removal.

Fixes: 59a635327ca7 ("media: meson: Add M2M driver for the Amlogic GE2D Accelerator Unit")
Cc: stable@vger.kernel.org
Reported-by: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
Signed-off-by: Lingfei Cheng <chenglingfei@foxmail.com>
---

Changes in v2
- Use request_irq() and free_irq() for explicit IRQ lifetime management.
- Request the IRQ after m2m initialization and add a separate rel_irq
  error label so only paths with a registered IRQ call free_irq().

Link: https://lore.kernel.org/r/tencent_19455CFE4F15243398964E9868363613CF06@qq.com
Link: https://lore.kernel.org/r/sashiko-outbox-265550@kernel.org

Tested on Linux 7.4-rc6 (292ac9b693fa) in QEMU with a simulated
device, synthetic MMIO and interrupt-callback injection in a widened
teardown window.

The unpatched driver produced the report above. All three patched runs
completed without warnings. In each run, the IRQ action was removed
before m2m_dev was freed.

Real Amlogic hardware and natural interrupt timing were not tested.

A reproducer is available privately on request.

 drivers/media/platform/amlogic/meson-ge2d/ge2d.c | 25 ++++++++++++++--------
 1 file changed, 16 insertions(+), 9 deletions(-)

diff --git a/drivers/media/platform/amlogic/meson-ge2d/ge2d.c b/drivers/media/platform/amlogic/meson-ge2d/ge2d.c
index 53fc70385b57..5d7960414500 100644
--- a/drivers/media/platform/amlogic/meson-ge2d/ge2d.c
+++ b/drivers/media/platform/amlogic/meson-ge2d/ge2d.c
@@ -100,6 +100,7 @@ struct meson_ge2d {
 	struct mutex mutex;
 
 	struct ge2d_ctx *curr;
+	int irq;
 };
 
 #define FMT(_fourcc, _alpha, _depth, _map)		\
@@ -941,14 +942,6 @@ static int ge2d_probe(struct platform_device *pdev)
 	if (IS_ERR(ge2d->map))
 		return PTR_ERR(ge2d->map);
 
-	irq = platform_get_irq(pdev, 0);
-	ret = devm_request_irq(ge2d->dev, irq, ge2d_isr, 0,
-			       dev_name(ge2d->dev), ge2d);
-	if (ret < 0) {
-		dev_err(ge2d->dev, "failed to request irq\n");
-		return ret;
-	}
-
 	rst = devm_reset_control_get(ge2d->dev, NULL);
 	if (IS_ERR(rst)) {
 		dev_err(ge2d->dev, "failed to get core reset controller\n");
@@ -997,10 +990,21 @@ static int ge2d_probe(struct platform_device *pdev)
 		goto rel_vdev;
 	}
 
+	irq = platform_get_irq(pdev, 0);
+	if (irq < 0) {
+		ret = irq;
+		goto rel_m2m;
+	}
+
+	ret = request_irq(irq, ge2d_isr, 0, dev_name(ge2d->dev), ge2d);
+	if (ret)
+		goto rel_m2m;
+	ge2d->irq = irq;
+
 	ret = video_register_device(vfd, VFL_TYPE_VIDEO, -1);
 	if (ret) {
 		v4l2_err(&ge2d->v4l2_dev, "Failed to register video device\n");
-		goto rel_m2m;
+		goto rel_irq;
 	}
 
 	v4l2_info(&ge2d->v4l2_dev, "Registered %s as /dev/%s\n",
@@ -1008,6 +1012,8 @@ static int ge2d_probe(struct platform_device *pdev)
 
 	return 0;
 
+rel_irq:
+	free_irq(ge2d->irq, ge2d);
 rel_m2m:
 	v4l2_m2m_release(ge2d->m2m_dev);
 rel_vdev:
@@ -1025,6 +1031,7 @@ static void ge2d_remove(struct platform_device *pdev)
 	struct meson_ge2d *ge2d = platform_get_drvdata(pdev);
 
 	video_unregister_device(ge2d->vfd);
+	free_irq(ge2d->irq, ge2d);
 	v4l2_m2m_release(ge2d->m2m_dev);
 	v4l2_device_unregister(&ge2d->v4l2_dev);
 	clk_disable_unprepare(ge2d->clk);


