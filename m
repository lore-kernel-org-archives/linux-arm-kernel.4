Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 25BB0606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Tue,  8 Dec 2026 09:54:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=RvLMmZ/J;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fICaKvPf
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=/yBxCNMu6Pbo42oIh8x4Aq2jvN2k9tAo33OU59KDEzc=; b=RvLMmZ/JqhYDFY
	+yw42D6o1JKkp3vgXIS3nlmS3Fj4es4abFga3BBHjm7Q2UFRzvDQecezbuS1jT1+bKw91rveY62N1
	+6uumrCnAaFhD1VWk+PQnotfvbYEro3Fz/fcYeAgI+6kfdOQPbk0s+4Jc7eih1qJ/Hj8LvPLl30gT
	bwy7POzz4efa2Hxtdrg+6jSTFLngD6E0iArFdlf+YgSKlmQ5R1D6HAAgde7s9gNCT6T+u2dCxFy/C
	kkBnoSFG6tayRdzp75pvezoyam3jllUYHeyJJ0UflwldBQ/vpGd1XwNthFuklws4wgNIp1mFeRiU9
	vSKzCk8e9S3Zl35ucWrQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xartd-00000008g42-0E8s;
	Tue, 08 Dec 2026 09:54:05 +0000
Received: from mail-wm1-x32d.google.com ([2a00:1450:4864:20::32d])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xartW-00000008fyn-3wT6
	for linux-arm-kernel@lists.infradead.org;
	Tue, 08 Dec 2026 09:54:03 +0000
Received: by mail-wm1-x32d.google.com with SMTP id 5b1f17b1804b1-4bb70074ab2so33916965e9.0
        for <linux-arm-kernel@lists.infradead.org>; Tue, 08 Dec 2026 01:53:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796723635; x=1797328435; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=/yBxCNMu6Pbo42oIh8x4Aq2jvN2k9tAo33OU59KDEzc=;
        b=fICaKvPfPkeKuOzNt/b9tpVHOSbGky4vLJ3FXuf81e3HKxCDwE9JAZzQ3ezpPBAIaN
         buf127bmknei+fFfTivZGwtfsIluHYArC8hUiZrCrt2Xm/xZRCZJ+hUwhk1RHRudo5CN
         e5u8Zdt95/QFyvep5ghmbhbbPi8v58tvMBvd1M7BVQE7vm4MHSMz3RdCYjsLtrQ6PJ0y
         3bpNLOVjL51UcnN/CPGAjIH8jvkR9L0HUhZOA1R04ytPRE1tAXlSIga3SF1k0zX8UwPO
         eHP9nDeSxOMfvtY/j9Y3uJ/mOVkvGtX19f269EXoLCCqknnQy5TxBZkZlyrHQFYEVF0j
         fiTQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796723635; x=1797328435;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=/yBxCNMu6Pbo42oIh8x4Aq2jvN2k9tAo33OU59KDEzc=;
        b=to2kIJ1PJPSy9f4+D2tZTAKAlVhnKHjOBWlv04nRmfwhXMr2TOaw2Z8pNaaLi1fwbR
         Wn4YeLn4jxrBFWZ264jCA5onwQyk8CPE+tNcb4EMtUdAeYD/UHPrlw5b/EdrF6o9mLEX
         Pt93/cf4OMLUwxacoD3RjAiz2PLb3iQxJwmmsg18zA/w0gC+aP7gMb2xjaU5C8MfGryq
         jeP4pULM05t47zl0bQlH2fCK7Q6i5UnLwIeJh2oVKjaYc8oWJIKy+dTugSzIpXnpRFbn
         Xw6pFbHasoL/3rJbpp9GYtRkZKHXa0Jqeq6by7KTm/FDHATYJrWwJI/4TjXERfa9jzOH
         pVuA==
X-Forwarded-Encrypted: i=1; AL+hErF2MkKvFEQWFXCKkZIo3hVNmgLxQJdFAhsnr69Y5WD2eaMTf7lCKwHxmHbFfwIKW8ed8TXY0wZ6GObtJtD+wXPb@lists.infradead.org
X-Gm-Message-State: APuU4Z8runfUuo+z2qLX1G/CC+pmoPKrLjbw8btLBrHb5lvsbSsLIgK7
	BbtbXI80xpzE5tgdWNwd0Ar2o+BGfBhXlBimRNf04FYONloTrHpAiEY=
X-Gm-Gg: AZFdTZc2V7UumFfs3BwGKkrdpxLV3dR8foUfteWXCS8/7zu0YDAfjfs0hoxqPyux4fb
	L3BbiBLcIRoIPuuPVnKm6wBuirk0r36nfTF8C7Gdf0cdYMiKHo1X/Yv2WXF0ii8+FdXhic5D11Y
	v/F3qjwSyWnsNcJwuZsM70IlIu4mKu4O47tb/gIsBUfM3xLsIF0GpQ6gARFaxKuihyZ83Y5Y57U
	lcakIW1qPmDONVFz0cVb6IYjMtGRCzJme4G11sz5iOgpBcfG9x+7iBj4tb7us24/Osmh8CdgFSh
	+6pc0x0sdYGHxMwnqu8p7UIS6JjuPqkr1q+UDOZvzshcK61zZaoQ7MUEkkRqCcS5+QzrFmKEwDF
	Lwhw+/iblKH21qgeLH3f8ksl3oXcWSg0QjCNzrOsA1PrzC/2Oc7V52HFtqZVI1TrradmJawdaOX
	Mktc6zefqkF2XAgF/hrkqLD8ivUSihWzex7gFyM9str9gnFKy66OvcgOAOOsG6SJD6K6LTpEGff
	RwqdsHc40iu5Jnv9/M07lLl0I8EvMFR5J2wQxj9/Qv/94VmYCDKDo6ZySzDRhCtl7iUbooDaK6e
	FVzDbDhYX8MB6HdMEAq/LiDd1A4hPamUMI551LMVj/x4qoucf9Vp9hi+M/DuI6tJFciQqc4Tfh8
	s0Il7HkJt1XCpZ2D4
X-Received: by 2002:a05:600c:a49:b0:49f:e701:51c8 with SMTP id 5b1f17b1804b1-4bbeb8bd8b3mr269927195e9.9.1796723635311;
        Tue, 08 Dec 2026 01:53:55 -0800 (PST)
Received: from localhost.localdomain ([151.43.59.236])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc06be8ae7sm57290255e9.9.2026.12.08.01.53.53
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Tue, 08 Dec 2026 01:53:54 -0800 (PST)
From: Francesco Saverio Pavone <pavone.lawyer@gmail.com>
To: Jonas Karlman <jonas@kwiboo.se>,
	Detlev Casanova <detlev.casanova@collabora.com>,
	Nicolas Dufresne <nicolas.dufresne@collabora.com>,
	Hans Verkuil <hverkuil@kernel.org>,
	Mauro Carvalho Chehab <mchehab@kernel.org>
Cc: Ezequiel Garcia <ezequiel@vanguardiasur.com.ar>,
	Heiko Stuebner <heiko@sntech.de>,
	linux-media@vger.kernel.org,
	linux-rockchip@lists.infradead.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v6 1/3] media: rkvdec: stop V4L2 jobs before the PM and IOMMU teardown
Date: Tue,  8 Dec 2026 10:53:38 +0100
Message-ID: <20261208095342.67877-2-pavone.lawyer@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261208095342.67877-1-pavone.lawyer@gmail.com>
References: <20261208095342.67877-1-pavone.lawyer@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261208_015402_204042_5597AA44 
X-CRM114-Status: GOOD (  28.60  )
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

rkvdec_remove() tears the whole V4L2 side down in one call, before
runtime PM is disabled and the empty IOMMU domain is freed.

The next patch lets the runtime suspend callback run during remove().
rkvdec_runtime_suspend() looks its state up with dev_get_drvdata(), and
v4l2_device_unregister() clears it: struct rkvdec_dev has v4l2_device
as its first member, so &rkvdec->v4l2_dev and rkvdec are the same
address and the check in v4l2_device_disconnect() matches. The V4L2
device therefore has to be released after the PM teardown.

Moving all of rkvdec_v4l2_cleanup() there would leave /dev/videoN
registered while the empty IOMMU domain is freed, and a job queued in
that window would reach rkvdec_iommu_restore() with a freed domain.

Split the teardown instead. Unregister the media and video devices
first, and release the m2m and V4L2 devices last. The PM calls stay as
they are.

Unregistering stops new ioctls on the video and media nodes, but not
on a request fd that is already open: MEDIA_REQUEST_IOC_QUEUE does not
check that the media device is registered, so a request that already
holds a buffer can still start a job. A job can also be running when
remove() starts, and remove() then frees the m2m device under it, which
has been the case since the driver was added.

So, after unregistering, call v4l2_m2m_suspend(), which stops new jobs
from running and waits for the current one. Nothing in the driver calls
v4l2_m2m_resume(). Once the run op is called, the job ends: the run
op either arms the watchdog, and then the IRQ or the watchdog finishes
the job, or it returns an error, and rkvdec_device_run() finishes the
job itself.

Cancel the watchdog only after that. remove() has cancelled it first
since commit 3228cec23b8b ("media: rkvdec: fix use after free bug in
rkvdec_remove"), and a job still running then was never finished,
because the IRQ handler finishes a job only if it cancels a pending
watchdog.

The finisher wakes the waiter before it returns, so also wait for the
watchdog with cancel_delayed_work_sync() and for the IRQ thread with
disable_irq(), which synchronizes with it. The IRQ number is now kept
in struct rkvdec_dev for that. The IRQ stays disabled for the rest of
remove(), so a late interrupt cannot run rkvdec_iommu_restore() on the
freed empty domain or touch the registers after the PM teardown.

v4l2_m2m_suspend() waits on the context of the running job without
holding a reference to it, and closing that file frees the context.
v4l2_release() calls the driver's release under req_queue_mutex, as
rkvdec supports requests, so hold that mutex across these waits.

This only covers remove() until it drops req_queue_mutex. A job_work
item that the m2m core queues while finishing the last job can still
be pending or running when the m2m device is freed. When the run op
fails, rkvdec_device_run() finishes the job from job_work or from the
caller of a buffer queue ioctl, and nothing waits for the rest of that
call after the wake-up. A file that is closed or still open after
remove() drops the mutex still uses freed memory.

Fixes: cd33c830448b ("media: rkvdec: Add the rkvdec driver")
Signed-off-by: Francesco Saverio Pavone <pavone.lawyer@gmail.com>
---
 .../media/platform/rockchip/rkvdec/rkvdec.c   | 24 +++++++++++++++++--
 .../media/platform/rockchip/rkvdec/rkvdec.h   |  1 +
 2 files changed, 23 insertions(+), 2 deletions(-)

diff --git a/drivers/media/platform/rockchip/rkvdec/rkvdec.c b/drivers/media/platform/rockchip/rkvdec/rkvdec.c
index 6cd7445b18c45..cf5e34f7d7793 100644
--- a/drivers/media/platform/rockchip/rkvdec/rkvdec.c
+++ b/drivers/media/platform/rockchip/rkvdec/rkvdec.c
@@ -1432,11 +1432,15 @@ static int rkvdec_v4l2_init(struct rkvdec_dev *rkvdec)
 	return ret;
 }
 
-static void rkvdec_v4l2_cleanup(struct rkvdec_dev *rkvdec)
+static void rkvdec_v4l2_unregister(struct rkvdec_dev *rkvdec)
 {
 	media_device_unregister(&rkvdec->mdev);
 	v4l2_m2m_unregister_media_controller(rkvdec->m2m_dev);
 	video_unregister_device(&rkvdec->vdev);
+}
+
+static void rkvdec_v4l2_release(struct rkvdec_dev *rkvdec)
+{
 	media_device_cleanup(&rkvdec->mdev);
 	v4l2_m2m_release(rkvdec->m2m_dev);
 	v4l2_device_unregister(&rkvdec->v4l2_dev);
@@ -1853,6 +1857,7 @@ static int rkvdec_probe(struct platform_device *pdev)
 	irq = platform_get_irq(pdev, 0);
 	if (irq < 0)
 		return irq;
+	rkvdec->irq = irq;
 
 	ret = devm_request_threaded_irq(&pdev->dev, irq, NULL,
 					rkvdec_irq_handler, IRQF_ONESHOT,
@@ -1895,14 +1900,29 @@ static void rkvdec_remove(struct platform_device *pdev)
 {
 	struct rkvdec_dev *rkvdec = platform_get_drvdata(pdev);
 
+	rkvdec_v4l2_unregister(rkvdec);
+
+	/*
+	 * An open request fd can still queue a job. Stop the m2m scheduler
+	 * and wait for the running job, which the IRQ or the watchdog ends.
+	 * v4l2_release() frees a context under req_queue_mutex, so holding
+	 * it keeps the context being waited for allocated. The finisher
+	 * wakes the waiter before it returns, so also wait for the watchdog
+	 * and the IRQ thread, and keep the IRQ off for the rest of remove().
+	 */
+	mutex_lock(&rkvdec->mdev.req_queue_mutex);
+	v4l2_m2m_suspend(rkvdec->m2m_dev);
 	cancel_delayed_work_sync(&rkvdec->watchdog_work);
+	disable_irq(rkvdec->irq);
+	mutex_unlock(&rkvdec->mdev.req_queue_mutex);
 
-	rkvdec_v4l2_cleanup(rkvdec);
 	pm_runtime_disable(&pdev->dev);
 	pm_runtime_dont_use_autosuspend(&pdev->dev);
 
 	if (rkvdec->empty_domain)
 		iommu_domain_free(rkvdec->empty_domain);
+
+	rkvdec_v4l2_release(rkvdec);
 }
 
 static int rkvdec_runtime_resume(struct device *dev)
diff --git a/drivers/media/platform/rockchip/rkvdec/rkvdec.h b/drivers/media/platform/rockchip/rkvdec/rkvdec.h
index 42f33b12c2301..7797ff1037a10 100644
--- a/drivers/media/platform/rockchip/rkvdec/rkvdec.h
+++ b/drivers/media/platform/rockchip/rkvdec/rkvdec.h
@@ -141,6 +141,7 @@ struct rkvdec_dev {
 	void __iomem *cache;
 	struct mutex vdev_lock; /* serializes ioctls */
 	struct delayed_work watchdog_work;
+	int irq;
 	struct gen_pool *sram_pool;
 	struct iommu_domain *iommu_domain;
 	struct iommu_domain *empty_domain;
-- 
2.54.0


