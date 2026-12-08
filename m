Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0D265606A33A
	for <linux-arm-kernel@archiver.kernel.org>; Tue,  8 Dec 2026 11:16:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=vvvOOuBE;
	dkim=pass (1024-bit key) header.d=mail.sdu.edu.cn header.i=@mail.sdu.edu.cn header.a=rsa-sha256 header.s=default header.b=LrQ8NdQb
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-Id:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=o3UXCprvWP9krweOwDPPdhZopFCl1yxMy44m/uICofE=; b=vvvOOuBEhDHhPBM5RfJUEKe8Jt
	vcfFaJY43MLAFz5I9kfDN4eE00Kde0CKfmeWbbDOoAp5xBKd6zpu3svAKzqYKhcOerecsrVxL9mhh
	Jtd/ujzedPlat43s+8JAXeF5ZfetsYLCfkzTbmLHHM+/4GLNH31IseoGUt5nzlIdzKeI2CKB/5XXt
	Y27SIn/G907qYWD+/uf3qF/gscaHCoXhlDe5gVXoPgqg1C+bBOfg3VNnHoyaSINtEzM0imIBFfiCZ
	x5HoCH6hEnrpUnI/OzlDutJR17ia+ztaAkVIq7WyLbvA6qd0AcjPVu2jIHdB8cRrx7WYd6JQc3yTo
	vgPbr8MQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xatBc-00000008qhf-2lII;
	Tue, 08 Dec 2026 11:16:44 +0000
Received: from mail-m49198.qiye.163.com ([45.254.49.198])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xatBZ-00000008qhJ-2qnp
	for linux-arm-kernel@lists.infradead.org;
	Tue, 08 Dec 2026 11:16:43 +0000
Received: from user.localdomain (unknown [223.80.110.101])
	by smtp.qiye.163.com (Hmail) with ESMTP id 702864751;
	Tue, 8 Dec 2026 19:16:37 +0800 (GMT+08:00)
From: Tian Xuechen <202300460064@mail.sdu.edu.cn>
To: s.nawrocki@samsung.com,
	mchehab@kernel.org
Cc: krzk@kernel.org,
	peter.griffin@linaro.org,
	alim.akhtar@samsung.com,
	sakari.ailus@linux.intel.com,
	linux-media@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-samsung-soc@vger.kernel.org
Subject: [PATCH] media: exynos4-is: Get camera clocks before populating child devices
Date: Tue,  8 Dec 2026 19:16:36 +0800
Message-Id: <20261208111636.2420985-1-202300460064@mail.sdu.edu.cn>
X-Mailer: git-send-email 2.34.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-HM-Tid: 0aa2555eab8c03a2kunm5835a67c12ce17
X-HM-MType: 10
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVkaGkpDVkJLSx8ZT01ITh5OSFYeHw
	5VEwETFhoSFyQUDg9ZV1kYEgtZQVlJSUhVQ0tVSkpLVUpLSllXWRYaDxIVHRRZQVlPS0hVSktJQk
	NDTFVKS0tVS1kG
DKIM-Signature: a=rsa-sha256;
	b=LrQ8NdQbW2CelrtqpVpiH838JS+C4euKYfaSBN0ovRtn/Pki1YKb4A/5ec9/de6cRQP9K2NQkoCtQQMVFsmeVMC4965MF+M5d/MVqGEaQRGxZlq0gKCnIWes8U2CWYbUN6Ah/FKp75f8RoPPpzUnYnV2/LjAPxXmJEqHlEon+HY=; c=relaxed/relaxed; s=default; d=mail.sdu.edu.cn; v=1;
	bh=o3UXCprvWP9krweOwDPPdhZopFCl1yxMy44m/uICofE=;
	h=date:mime-version:subject:message-id:from;
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261208_031642_181598_805FBC7B 
X-CRM114-Status: UNSURE (   9.54  )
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
X-Spam-Status: No, score=-19.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FROM_LOCAL_DIGITS,
	FROM_LOCAL_HEX,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

fimc_md_probe() creates the camera platform devices before looking up
the camera clocks. If the clock lookup fails, probe returns with the
children still registered.

Populate the children after acquiring the clocks, just before
registering their media entities. The clocks come from the SoC clock
controller and can be acquired before the camera children exist.

This issue was found by our static analysis tool under development.

Fixes: 7d3b26da468d ("media: samsung: exynos4-is: drop simple-bus from compatibles")
Signed-off-by: Tian Xuechen <202300460064@mail.sdu.edu.cn>
---
 drivers/media/platform/samsung/exynos4-is/media-dev.c | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/drivers/media/platform/samsung/exynos4-is/media-dev.c b/drivers/media/platform/samsung/exynos4-is/media-dev.c
index bc7087eb761a..729aba168b5a 100644
--- a/drivers/media/platform/samsung/exynos4-is/media-dev.c
+++ b/drivers/media/platform/samsung/exynos4-is/media-dev.c
@@ -1430,10 +1430,6 @@ static int fimc_md_probe(struct platform_device *pdev)
 	if (!fmd)
 		return -ENOMEM;
 
-	ret = of_platform_populate(dev->of_node, NULL, NULL, dev);
-	if (ret < 0)
-		return -ENOMEM;
-
 	spin_lock_init(&fmd->slock);
 	INIT_LIST_HEAD(&fmd->pipelines);
 	fmd->pdev = pdev;
@@ -1471,6 +1467,10 @@ static int fimc_md_probe(struct platform_device *pdev)
 
 	v4l2_async_nf_init(&fmd->subdev_notifier, &fmd->v4l2_dev);
 
+	ret = of_platform_populate(dev->of_node, NULL, NULL, dev);
+	if (ret < 0)
+		goto err_clk;
+
 	ret = fimc_md_register_platform_entities(fmd, dev->of_node);
 	if (ret)
 		goto err_clk;

base-commit: e7aa57247700733e52a8e2e4dee6a52c2a76de02

