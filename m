Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BA14F60A263F
	for <linux-arm-kernel@archiver.kernel.org>; Thu,  3 Dec 2026 12:04:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=QC1E47EF;
	dkim=pass (1024-bit key) header.d=mail.sdu.edu.cn header.i=@mail.sdu.edu.cn header.a=rsa-sha256 header.s=default header.b=F7LQp9AD
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=0UDLGKL6jHOtuhISNe3WMKkGBhXCjSB7E8Cs30wBQZA=; b=QC1E47EF+p39SIH41MUyw7v/DD
	mBY/OSDLF+gXJDXPrE6CIF6wsLn8FhiIw1P+VEHH6IGgMe+wEWeueAW4TtMyk/tNmqEhzQydY0elq
	DqkUB9d7PkaGv/c26w6TWuvXZQFVGtMMSHIHBP4Y2bVol57exuUwC/14xG9kbh9BOES3lJB/40Xhg
	TSt2Nq11Mjf8hmxE8MM+ww4e7QVRIkimndm7IffcQdDlUVOepCQyP9sWaNoNx5IFcDEKtO46HbcFs
	gPuB4wtYJZwUshHMifAqc2ZXcco1CAZrMLopOWgOny2c7zVgr1SFMxz8M+lpMyRJ8/4KyP/WRtP+N
	S/cV/uGQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZ5Xl-0000000EVwm-36lZ;
	Thu, 03 Dec 2026 12:04:09 +0000
Received: from mail-m155101.qiye.163.com ([101.71.155.101])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZ5Xe-0000000EVoT-3itT
	for linux-arm-kernel@lists.infradead.org;
	Thu, 03 Dec 2026 12:04:07 +0000
Received: from lgs.. (unknown [101.76.249.61])
	by smtp.qiye.163.com (Hmail) with ESMTP id 56fbe41a5;
	Thu, 3 Dec 2026 19:58:55 +0800 (GMT+08:00)
From: Guangshuo Li <liguangshuo@mail.sdu.edu.cn>
To: yannick.fertre@foss.st.com,
	raphael.gallais-pou@foss.st.com,
	philippe.cornu@foss.st.com,
	maarten.lankhorst@linux.intel.com,
	mripard@kernel.org,
	tzimmermann@suse.de,
	airlied@gmail.com,
	simona@ffwll.ch,
	mcoquelin.stm32@gmail.com,
	alexandre.torgue@foss.st.com
Cc: eric@anholt.net,
	neil.armstrong@linaro.org,
	dri-devel@lists.freedesktop.org,
	linux-stm32@st-md-mailman.stormreply.com,
	linux-arm-kernel@lists.infradead.org
Subject: [PATCH] drm/stm: Fix potential use-after-free of pending IRQ threads
Date: Thu,  3 Dec 2026 19:58:54 +0800
Message-ID: <20261203115854.2319339-1-liguangshuo@mail.sdu.edu.cn>
X-Mailer: git-send-email 2.43.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-HM-Tid: 0aa23bc5995d03a1kunm13180beb5cf89c
X-HM-MType: 10
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVlDHUNPVk4fHkweS0NMT0wYT1YeHw
	5VEwETFhoSFyQUDg9ZV1kYEgtZQVlKS0pVTE1VSU9CVU1KWVdZFhoPEhUdFFlBWU9LSFVKS0lITk
	NDVUpLS1VLWQY+
DKIM-Signature: a=rsa-sha256;
	b=F7LQp9ADBGVR9rapfyB1AGv6s8jeJjDj8yYupipUZFOLiR8O2u1RQmfPFhbxps3dlZV36PFW83kFVtbiahzAVcRjG4GWikwM3iHhFisgV5C01RNN9lriSaAQQFKPrTN+z1IgCuRokhvb/ttFT+0zX2VvDw5yk6cBC+GXapm93/4=; c=relaxed/relaxed; s=default; d=mail.sdu.edu.cn; v=1;
	bh=0UDLGKL6jHOtuhISNe3WMKkGBhXCjSB7E8Cs30wBQZA=;
	h=date:mime-version:subject:message-id:from;
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261203_040406_089706_63DDD67C 
X-CRM114-Status: UNSURE (   8.51  )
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
X-Spam-Status: No, score=-18.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Disabling the LTDC interrupt source during removal does not wait for
an already awakened IRQ thread. The thread can still access the DRM
device and its managed data after stm_drm_platform_remove() drops the
last device reference.

Release the managed IRQs in ltdc_unload() before the DRM device is put.

Fixes: b759012c5fa7 ("drm/stm: Add STM32 LTDC driver")
Signed-off-by: Guangshuo Li <liguangshuo@mail.sdu.edu.cn>
---
 drivers/gpu/drm/stm/ltdc.c | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/drivers/gpu/drm/stm/ltdc.c b/drivers/gpu/drm/stm/ltdc.c
index 5311e0b3e8dc..35aa33f4c459 100644
--- a/drivers/gpu/drm/stm/ltdc.c
+++ b/drivers/gpu/drm/stm/ltdc.c
@@ -2103,8 +2103,15 @@ int ltdc_load(struct drm_device *ddev)
 
 void ltdc_unload(struct drm_device *ddev)
 {
+	struct platform_device *pdev = to_platform_device(ddev->dev);
+	struct ltdc_device *ldev = ddev->dev_private;
+	int i;
+
 	drm_dbg_driver(ddev, "\n");
 
+	for (i = 0; i < ldev->caps.nb_irq; i++)
+		devm_free_irq(ddev->dev, platform_get_irq(pdev, i), ddev);
+
 	pm_runtime_disable(ddev->dev);
 }
 

base-commit: d06ce6f1eb5eeffd4ebcfde345dc34a98131d106
-- 
2.43.0


