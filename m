Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2B03C606A31F
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 31 Dec 2026 09:27:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=VL2iCQAI;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zyDaoSX8
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-Id:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=+Ac0dVNJvlsPKD9pvGjW7IhBtiAGkCYbygiOjTysbrk=; b=VL2iCQAIP0in8DXprwFDlNgGNw
	9LCAP+ICb/LUZOkeeeBg6ySCiLdKb2t3KJ4iweCh12UwhppsOpOmYU64f76vGPttjqqktKg0BMDbB
	ydLaETeauwtOdH5UH7MfBtggm6T6sBPXa5bh22hxbLh7Ug4F7O8GcGQArHsDgHeq72lXPlUkBzIwh
	wwSo2+KfyL4itcfukkmxW+XYylE4OGWu2BE4IYctNs6LNyfjXeM6aUTiikshBthv+4iVnvITdF/jM
	lTLdeJkGicADe3tM+GWBEasaM9cG7AcjJOZ/BzdFyIvk2IkLpq8vLwMBKZc6sZnZJtZ3K5FFxxvJt
	Mhtc2cfA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xjCR8-000000076nw-23dw;
	Thu, 31 Dec 2026 09:27:06 +0000
Received: from mail-pg1-x530.google.com ([2607:f8b0:4864:20::530])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xjCR6-000000076na-0hEd
	for linux-arm-kernel@lists.infradead.org;
	Thu, 31 Dec 2026 09:27:05 +0000
Received: by mail-pg1-x530.google.com with SMTP id 41be03b00d2f7-ce3fbd1c7a1so3374375a12.0
        for <linux-arm-kernel@lists.infradead.org>; Thu, 31 Dec 2026 01:27:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798709223; x=1799314023; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=+Ac0dVNJvlsPKD9pvGjW7IhBtiAGkCYbygiOjTysbrk=;
        b=zyDaoSX8oF25G4+S8jPXIaNXK4RxniLB076XBp/PYe6qoRJgYxVmZirlKQdsDhQJYZ
         xvStPqSsJRtBsT4LrduPcaterm+Eqzja6FWtRxhL50f0a1UooNag6sr3K69AQ1vopFRv
         aR31/4y9jOCaTXqPnRTyzLVYvgiu5or6v/mTAA7STefhxBXIjGGVhWIYqHPs8VZ76OKz
         kr03JJTvXk6frPJKO7iMBC8e/ELdo0SKX7mZjFTH4bWXYJdptZPTdZCN5/6jr+bI5xA7
         VAWgFu78WQtNtq/iivPJsvOQMBqpVll6eVHYrCSCzhPh4HBQ7FMtQcKSuiq48gyWln72
         b/EA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798709223; x=1799314023;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=+Ac0dVNJvlsPKD9pvGjW7IhBtiAGkCYbygiOjTysbrk=;
        b=YlsP8wFomQAMKz6jgtxDXMVMMfKbf+lHN0BIkdvJVS0Q5niWjaJQoMDwzPnA8Er8X5
         1R7i7Wo9Wv7z5DCI76xVAaay4ts97pABXsmiu080Gc0AKFYIaRRNoFFu1Bf5wW+qlvQa
         YTsGlHtss6+aVQ8nvdDQGeMKz7vOvvmrJMrDXb5QcNf+Px7IcLka+S02iFzAQJyiEaC6
         Do1LyR7EenJy9zJf1ZOI5MKS7Q4/OdLQAzjgjF92a5Kn85UInmKMPNf1vebdsy+AP3Hj
         1iUYmnTAaDA1e19N6PvmB4Rt/sBUccrbc5a6ly8vG7dDgAFBKkTl6K9IAm1BFevgUeJL
         1c+A==
X-Gm-Message-State: AB4q+uHQs3vWeF7v4cjcQg5IHlABI79jJg18i9bXs84kWdl0YujLTHpf
	sb9aGz3OQT/X4jWbAFK+c1wBIHECUNwy90T3mEqi+dz9UwEzJswXkugb
X-Gm-Gg: AZFdTZf7OR+aMqOmCK62mGZFNxFMHK2lAPS5oeaJYabmtriDrhC/r9DefRBn4ALOIc9
	3RBv1BwoMPKa9691ii8mKgHLESRyXGgeHPGIGi8+AuEBU+4B8M0fC8i2K+RzCZmJ+6+sGb7djAH
	HUTC4Pn15D3H4UjwnbxUZYN9eGkaULi8fuWlVuFHVzJnHEO7STlquLtfCEj3PEACmvBaF8NWu/g
	vnJTfMhdzoLfzZIW6wONYA0EJk5GVuo7IavHGy4eFeJmUO31FtKPHQOUAxTwFOhBF/5owOsI6rm
	yVbyNnR1ctHAsZnzxJkqEOrErKxS39JeyxBx65O1++NazbQyaqEmMmQJJvgt7BBdDm0hHW0dMA2
	Nb8ats680z+cB2onCNWINyI1flEBLT2S+YCe2IFrqGlrosmda7yytin0zqLBjPZ4dwTVX4LQbaa
	gLDn2N4ra+qvENBX5feA9L1kUiMS9zNq7HzRkezEa8Q12D1w1yNZ+AGeTRGK4VIYLP4WGnbsvQk
	TesmoG6cYI9C8CPPd1imX2hK4jIB0I/7TwqIchwjB2vw2UuLS9i/ZLcigEQIVR4+TVDb5gz/80K
	T+uHXsHzg3KW0i8hkM9cy0uWLChCzF01lbX0HshmO8FINhXyxq8vNe7dQGU6tnxtlDAkVtLBwCi
	3
X-Received: by 2002:a17:90b:3803:b0:3bc:e1de:f548 with SMTP id 98e67ed59e1d1-3bce1def966mr4770468a91.34.1798709222934;
        Thu, 31 Dec 2026 01:27:02 -0800 (PST)
Received: from cqian-s3.. ([175.159.214.250])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b9ae221f3esm64782507a91.0.2026.12.31.01.27.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 01:27:02 -0800 (PST)
From: Ginger Li <ginger.jzllee@gmail.com>
To: Marek Szyprowski <m.szyprowski@samsung.com>,
	Andrzej Hajda <andrzej.hajda@intel.com>
Cc: linux-arm-kernel@lists.infradead.org,
	linux-media@vger.kernel.org
Subject: [PATCH] media: s5p-mfc: Unregister the video devices before clearing ctx->dev
Date: Thu, 31 Dec 2026 17:26:59 +0800
Message-Id: <20261231092659.856308-1-ginger.jzllee@gmail.com>
X-Mailer: git-send-email 2.34.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261231_012704_205741_117037BD 
X-CRM114-Status: GOOD (  12.79  )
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
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

s5p_mfc_remove() clears ctx->dev of every open file while the video
devices are still registered. Everything that runs until they are
unregistered finds a NULL pointer:

  CPU0 s5p_mfc_remove()             CPU1 s5p_mfc_poll()
  mutex_lock(&dev->mfc_mutex)
  ctx->dev = NULL
  mutex_unlock(&dev->mfc_mutex)
                                    dev = ctx->dev
                                    mutex_lock(&dev->mfc_mutex)
                                    -> NULL pointer dereference
  video_unregister_device(..)

The ioctls and the interrupt handler use ctx->dev in the same way.

In s5p_mfc_remove(), unregister the devices before clearing the ctx->dev
pointers. Also disable the interrupt before the pointers are cleared.
Let s5p_mfc_poll() directly use video_drvdata() to get the device pointer.

Found by an experimental static analyzer for concurrency bugs. The
bug was further examined through source-code inspection. The patch is
assisted by Claude-Opus-5.6.

Fixes: d695c12c57fe ("[media] media: s5p-mfc fix invalid memory access from s5p_mfc_release()")
Signed-off-by: Ginger Li <ginger.jzllee@gmail.com>
---
 drivers/media/platform/samsung/s5p-mfc/s5p_mfc.c | 14 ++++++++------
 1 file changed, 8 insertions(+), 6 deletions(-)

diff --git a/drivers/media/platform/samsung/s5p-mfc/s5p_mfc.c b/drivers/media/platform/samsung/s5p-mfc/s5p_mfc.c
--- a/drivers/media/platform/samsung/s5p-mfc/s5p_mfc.c
+++ b/drivers/media/platform/samsung/s5p-mfc/s5p_mfc.c
@@ -1027,7 +1027,7 @@ static __poll_t s5p_mfc_poll(struct file *file,
 				 struct poll_table_struct *wait)
 {
 	struct s5p_mfc_ctx *ctx = file_to_ctx(file);
-	struct s5p_mfc_dev *dev = ctx->dev;
+	struct s5p_mfc_dev *dev = video_drvdata(file);
 	struct vb2_queue *src_q, *dst_q;
 	struct vb2_buffer *src_vb = NULL, *dst_vb = NULL;
 	__poll_t rc = 0;
@@ -1458,12 +1458,19 @@ static void s5p_mfc_remove(struct platform_device *pdev)
 
 	v4l2_info(&dev->v4l2_dev, "Removing %s\n", pdev->name);
 
+	timer_shutdown_sync(&dev->watchdog_timer);
+	cancel_work_sync(&dev->watchdog_work);
+
+	video_unregister_device(dev->vfd_enc);
+	video_unregister_device(dev->vfd_dec);
+
 	/*
 	 * Clear ctx dev pointer to avoid races between s5p_mfc_remove()
 	 * and s5p_mfc_release() and s5p_mfc_release() accessing ctx->dev
 	 * after s5p_mfc_remove() is run during unbind.
 	 */
 	mutex_lock(&dev->mfc_mutex);
+	disable_irq(dev->irq);
 	for (i = 0; i < MFC_NUM_CONTEXTS; i++) {
 		ctx = dev->ctx[i];
 		if (!ctx)
@@ -1473,11 +1480,6 @@ static void s5p_mfc_remove(struct platform_device *pdev)
 	}
 	mutex_unlock(&dev->mfc_mutex);
 
-	timer_shutdown_sync(&dev->watchdog_timer);
-	cancel_work_sync(&dev->watchdog_work);
-
-	video_unregister_device(dev->vfd_enc);
-	video_unregister_device(dev->vfd_dec);
 	v4l2_device_unregister(&dev->v4l2_dev);
 	s5p_mfc_unconfigure_dma_memory(dev);
 
--
2.46.0

