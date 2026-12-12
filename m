Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B8D8A606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Sat, 12 Dec 2026 12:37:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=QH61ECiL;
	dkim=pass (1024-bit key) header.d=foxmail.com header.i=@foxmail.com header.a=rsa-sha256 header.s=s201512 header.b=OAfmibMM
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Date:Subject:Cc:To:From:Message-ID:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=PY+Z0HxBRuUu1b7QaxdvXfE/jMX1oxjz4hRLzZyuG+8=; b=QH61ECiLIpQ0i4aOjl8V8di1tG
	0H4o3c1De2QNKt2hWhaluRR/5/mvLr+o3LfphsPKSoiR2dp4xk+o+0Amvw7AhHZJdXTCpghq+32Cn
	1edt1SMQKg2eFuF7EvXbAFMDrgH0atSALIO6t3ywP9tWZgB3aenx/IHaI26ds/VgCJN4T23L22QeC
	URv8+1ceftnKZLT1/IO16EQyrlQGgMSAV1Shait7rXw7N0oMV6T3AL2KcZS9YXMxC3HKv9QYBuD9s
	aorbMDeX4yairo6vvvkvH/v2S4b/gAFsYoi4U0LBlLV4DMQeETMJr/KQwlXK7TbZGAamjncpG66Je
	TkdFLUkQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcMLU-000000033ET-0dqS;
	Sat, 12 Dec 2026 12:37:00 +0000
Received: from out162-62-58-216.mail.qq.com ([162.62.58.216])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcMLR-000000033DB-1a0N;
	Sat, 12 Dec 2026 12:36:59 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=foxmail.com;
	s=s201512; t=1797079011;
	bh=PY+Z0HxBRuUu1b7QaxdvXfE/jMX1oxjz4hRLzZyuG+8=;
	h=From:To:Cc:Subject:Date;
	b=OAfmibMMOfpBS7UUDWH6pJLL72IcpOZSRzJfIcM9yHc0HrF0siGQfvZkTIOozlcc4
	 e2ZNhtmzB/QpRqYMi/rYAKFsquD2ygCHb6vaEyFop7fIIcaYNI5fAItgKlRymbqA++
	 8b9J+2Us37Or546M1GaZpT8uPp/KiROWN+CGxaO0=
Received: from inspur.tailcf5bc0.ts.net ([58.206.232.74])
	by newxmesmtplogicsvrsza63-0.qq.com (NewEsmtp) with SMTP
	id 9303B6DC; Sat, 12 Dec 2026 20:36:48 +0800
X-QQ-mid: xmsmtpt1797079008th0ui2dba
Message-ID: <tencent_19455CFE4F15243398964E9868363613CF06@qq.com>
X-QQ-XMAILINFO: N/WmRbclY25GWFm2oVTvzxxRhLWmUy/QRzH5R0FWcgwPoS8H5jJrSwfjiM3mCv
	 mKzzTQ4ZTNuakxkZixRfpZjNLvbsZVI7Jl6PDu+Ffi3wXHFgJiMvYH42wJEOrFmP1I2iESE324Jk
	 Qz1rDI/lRqtyWEY1OuJ9QSLdegbpB7d7vzxJfh7O+i1DSwsv6EBPPsBrkdU0ay0sB3j6uBjD9SWE
	 MjWByYQK5lpS7+nhVeXDUE72Mr5ze4dv1l2NddM+avYHUIsNpW8W8KC9pYkoEn9jwqGFNt5i94sd
	 9dopuAWNpM3+jUuwDcuXh0ReDhRWUoRGIDI+ugHgVOktfe+Px9ApxP2qSDg3Q02xKm58uo6uWMij
	 /yinc6fi3B8ligHEzGEE23tZMAcitQMQTeEmpk+2BTjaH5AU3NW9rTxJbuOUpOKIJuu9mPPnCLg8
	 ouz81QdYeMv1+V39RnOmwyhNUXFwB1ZX7kQmVDrTNk9wfP0gEYj5fgot5eFJYVLLceJN/mc0fN65
	 xPTbMqAm2X13wI+C9iceCFHqH/9j/pS3yyxqJ3Ymo0UEvkNF3+2HyAv2ZQRrS5oFMgMfsbtq8mYo
	 CWPGTjhoMWjn+JCOntFEgUVULFboB7bIjLuVajl43S2k2MqgDfWegM/XzRUG4UkcmLqH/J7xQyUC
	 NVHnlkdzJ4/iDaL9+q8JAciEoGxuA4rhHMFxpKkUeir9aL4kcpGaVp2NAFC2B5aR3jPfg3pJhfDN
	 aXwxwRBenpyQjdWA2Mkvb4TUjHcnSR/pRvWT58Thf1o0s1jv7QnFg5iG5o23wWdKSJDeHOMAjOUv
	 3/8ddGKvCeYXRkviIKT4khsc8lFDryw+xbAPOhZii3I9hdIqXwrbc2eZkaCLTlnrL7Cb/xI7hxLG
	 oZzypWXpejygYysoPaSioV5+19pAaqn09HiT8zv50IheNjWNt/w8pWBz/F8zqj5W65nnlq07pWlx
	 bYRy/2RAMhbGSrvGVPMO6Tv7ZkccTEFgN2zqchkbjUwCdIcMQMBx2KpntvkSy+Bh2JTvDBY8vQJK
	 HYMxkxmtVcV/50fdGqcmFHh5ADdZnPRLevIS2Zv/9ZjzDovtd8796zWQy1kp4CaQNrwZWdPgs9bb
	 ybKxpWClmwlXxZi2dro+FD436G/Q==
X-QQ-XMRINFO: NS+P29fieYNwqS3WCnRCOn9D1NpZuCnCRA==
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
Subject: [PATCH] media: ge2d: free the IRQ before releasing m2m_dev
Date: Sat, 12 Dec 2026 12:36:45 +0000
X-OQ-MSGID: <20261212123646.2193865-1-chenglingfei@foxmail.com>
X-Mailer: git-send-email 2.43.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261212_043657_940308_81FBCEBD 
X-CRM114-Status: UNSURE (   9.99  )
X-CRM114-Notice: Please train this message.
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

An injected IRQ callback during removal produced this KASAN report.

  BUG: KASAN: slab-use-after-free in __raw_spin_lock_irqsave+0x4c/0xc0
  Read of size 1
  Call Trace:
    __raw_spin_lock_irqsave+0x4c/0xc0
    _raw_spin_lock_irqsave+0x12/0x40
    v4l2_m2m_job_finish+0x61/0x140 [v4l2_mem2mem]
    ge2d_isr+0x29b/0x2c0 [ge2d]

  Allocated by task 85:
    v4l2_m2m_init+0xdc/0x340 [v4l2_mem2mem]
    ge2d_probe+0x535/0x780 [ge2d]

  Freed by task 85:
    v4l2_m2m_release+0x1e/0x40 [v4l2_mem2mem]
    ge2d_remove+0x59/0xc0 [ge2d]

Free the IRQ before releasing m2m_dev in ge2d_remove() and in the
probe error path. Save the IRQ number obtained during probe so that
removal can use it without another lookup.

Fixes: 59a635327ca7 ("media: meson: Add M2M driver for the Amlogic GE2D Accelerator Unit")
Cc: stable@vger.kernel.org
Reported-by: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
Signed-off-by: Lingfei Cheng <chenglingfei@foxmail.com>
---

Tested on Linux 7.4-rc6 (292ac9b693fa) in QEMU with a simulated
device, synthetic MMIO and interrupt-callback injection in a widened
teardown window.

The unpatched driver produced the report above. All three patched runs
completed without warnings. In each run, the IRQ action was removed
before m2m_dev was freed.

Real Amlogic hardware and natural interrupt timing were not tested.

A reproducer is available privately on request.

 drivers/media/platform/amlogic/meson-ge2d/ge2d.c | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/drivers/media/platform/amlogic/meson-ge2d/ge2d.c b/drivers/media/platform/amlogic/meson-ge2d/ge2d.c
index 53fc703..4d717e0 100644
--- a/drivers/media/platform/amlogic/meson-ge2d/ge2d.c
+++ b/drivers/media/platform/amlogic/meson-ge2d/ge2d.c
@@ -100,6 +100,7 @@ struct meson_ge2d {
 	struct mutex mutex;
 
 	struct ge2d_ctx *curr;
+	int irq;
 };
 
 #define FMT(_fourcc, _alpha, _depth, _map)		\
@@ -948,6 +949,7 @@ static int ge2d_probe(struct platform_device *pdev)
 		dev_err(ge2d->dev, "failed to request irq\n");
 		return ret;
 	}
+	ge2d->irq = irq;
 
 	rst = devm_reset_control_get(ge2d->dev, NULL);
 	if (IS_ERR(rst)) {
@@ -1009,6 +1011,7 @@ static int ge2d_probe(struct platform_device *pdev)
 	return 0;
 
 rel_m2m:
+	devm_free_irq(&pdev->dev, ge2d->irq, ge2d);
 	v4l2_m2m_release(ge2d->m2m_dev);
 rel_vdev:
 	video_device_release(ge2d->vfd);
@@ -1025,6 +1028,7 @@ static void ge2d_remove(struct platform_device *pdev)
 	struct meson_ge2d *ge2d = platform_get_drvdata(pdev);
 
 	video_unregister_device(ge2d->vfd);
+	devm_free_irq(&pdev->dev, ge2d->irq, ge2d);
 	v4l2_m2m_release(ge2d->m2m_dev);
 	v4l2_device_unregister(&ge2d->v4l2_dev);
 	clk_disable_unprepare(ge2d->clk);


