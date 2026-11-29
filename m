Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C2B4D606A31C
	for <linux-arm-kernel@archiver.kernel.org>; Sun, 29 Nov 2026 19:35:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=kpsbRJyn;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tyPqhY57
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:MIME-Version:
	Content-Transfer-Encoding:Content-Type:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender
	:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=dlOBD1Vk8GB8mUt6DcsZ/xzomyatotmjwx7B0OojHN8=; b=kpsbRJynDrupZGOpK99SUlcpqA
	6ERv8nIs6SbgebWTgqGk8ceunmZiIAMhABZaKOp6wcyomx6YJvaOJjrDgjdm+mRtkHZnW1/gQm/ds
	Zx7NkcqzZSwKyG5QaGjNdwWPQ5S+asyBn0GNjU+O6f+Nwx+9CdHlos5ztDEtOj10PLbebe77QJNm+
	KPIVLdHjA6APrzjGtKKB0q9YjCFdc94pDf+9drefwnSKHU0v59mZ3D8wiD7u7x9FB5S3eay/uuc7Y
	JcuGyUSTfruBkHQ33TKbTObW7BG7UFxVUFuPR415Ds4YZ6Y5iezGcC/kXV2dvdE68kWk9qHnvPAEz
	sX5Bledg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXkfx-00000002P1v-1sVU;
	Sun, 29 Nov 2026 19:35:05 +0000
Received: from mail-lf1-x132.google.com ([2a00:1450:4864:20::132])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXkfr-00000002P0S-0H5K
	for linux-arm-kernel@lists.infradead.org;
	Sun, 29 Nov 2026 19:35:03 +0000
Received: by mail-lf1-x132.google.com with SMTP id 2adb3069b0e04-5c14f3dab09so4665321e87.0
        for <linux-arm-kernel@lists.infradead.org>; Sun, 29 Nov 2026 11:34:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795980897; x=1796585697; darn=lists.infradead.org;
        h=mime-version:content-transfer-encoding:content-type:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=dlOBD1Vk8GB8mUt6DcsZ/xzomyatotmjwx7B0OojHN8=;
        b=tyPqhY57D9XEaCF79V4W1q1yHg0C74bRvxi09/o3vxuJaQj6b0TrFK9yxkP8eizMsH
         4c7A2B8Qpzwt8gd0Y+eRm3zSfLGF3BfkIbYwAgp7feV8Infjcu0I8fPzpY7NH2VXNhXa
         WzJgKIexmb9TMRN7rs+ANy3Ipk8Ct43VJrDe99TJ1LtLi2TElRVFukFfwuhBmnGdkJBR
         Sw3O0GxCXLs5d8LD38nfMspQhsXFHHyRot1mGx49j4m2XuNPF4IUdVee4LSD4zbgrwHh
         3S52cjdj5LMG2vfnm2UMFz+PoVH+vHw+0G5euktUx533TU55ARc9UKBMox86De2JNJ5j
         Douw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795980897; x=1796585697;
        h=mime-version:content-transfer-encoding:content-type:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=dlOBD1Vk8GB8mUt6DcsZ/xzomyatotmjwx7B0OojHN8=;
        b=MZlZ70jKqfX14uvSPcbI3wN6AQwb/LVLk3IqGkTzGO5MeJnQN33Lc31Sunph6SdWdO
         31KYjz5mnx0yoTyU27LzgkMhQ6nIMUhDB6+yfCHU23kXKPCo7qPYymOtZyKGjD7kRD7M
         2qJMaggi1k1kYpsj1jqIIAKgLMLLZSCyLcwtqIvTJm7+IAF3JjzTfQLsxyni3ON+At9Y
         ATYotqiYyU05aw4HFuf33Q8EZLz3TLnE+vzaqgGTNLvdxhi8ydXXwJM7uSEJLtALqGHq
         isY5DzpyhNWYuPCHnPcOEPzMjl7FhxKQl1pAmolpqXmpK8yRqLExREDcF2HMMqyJhKPP
         YHtA==
X-Forwarded-Encrypted: i=1; AL+hErEq0IMc/1B0xOI6AVSSFX+fUTyVO3KiWX2g1PJHXtAj/SGbdCvTrbhKULJM6kOflLl89QgtFU4JZSIJqK7fDwR8@lists.infradead.org
X-Gm-Message-State: APuU4Z/tCtJidM1bkf1CIgpCkIOv9/8sNem/2td8wRstalWYCWdJ2bjN
	ddYfGpcVJS5TNRw79b5wYyGDtN+KXEHFPrJn/DZcnU0Zm7H3O4HVysB6LpVxiZpt
X-Gm-Gg: AZFdTZcaB4WCH3FX8E9OfWZgKCT4TEPTx+xC1+JLa18kQMCCAdRQrk3Uc5Lk5zCv3Jg
	cfZ5/JCFZ9bqe+7ClwI7P1VZUi2tyDWjI37E58a4Z5bOzgvR9U6OFH9rE0eDdLMqn+foSFIF9NH
	d81EsKoHvow+2HAsfIj90n/CF0xwHKJjVI43jWmZUzVOEhSN+WAzrJujfO5VTuuSfKHmTtmaL7e
	B5O3I92b5yUYfoJFaYuoQO9tnZ4+hNSUpf2HOgwDgCXpWKH5fzpvQu1QWnqgLxYpkTcUPwiLMiU
	/IlSAdBCQ3LSO8gvrcH/80vbMKuETqWDA4GyYp37wBvu4Ygj2vtiDrewV6V9VgE0nB6h/nhr+DG
	HhWyN43pBfcjGSIWNWwSHTs+LOubpag0fuTjFvNx0n7CfAcONJp+osr7TCe/FcOiIXcdBe74skU
	8IUYn0wV1tpeZFd4MxYi5O8n48CZ0y1RlBIkntHGfC9ZideF0dS3fqoeJKEHgsUnkC9PvoPDXvg
	NKHCO6A5MIB1MRhirZGm/rRk5nJiqR/wGNPm5wsw/YSZ4+lBIU5ffvagpKtvPoFHhV8PXFVdhzy
	CEzskFK18Wm2kzqUGDn1tVOwWrPGvw==
X-Received: by 2002:a05:6512:31cd:b0:5c1:4d49:cd70 with SMTP id 2adb3069b0e04-5c1bc7c9f8bmr9278924e87.26.1795980896814;
        Sun, 29 Nov 2026 11:34:56 -0800 (PST)
Received: from [127.0.1.1] ([5.195.0.150])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c1bd043420sm7561895e87.57.2026.11.29.11.34.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 11:34:56 -0800 (PST)
From: Jiawen Liu <liu1298662399@gmail.com>
To: Vinod Koul <vkoul@kernel.org>,
 Andreas =?utf-8?q?F=C3=A4rber?= <afaerber@suse.de>,
 Manivannan Sadhasivam <mani@kernel.org>
Cc: Frank Li <Frank.Li@kernel.org>, dmaengine@vger.kernel.org,
 linux-arm-kernel@lists.infradead.org, linux-actions@lists.infradead.org
Subject: [PATCH] dmaengine: owl-dma: Handle clock enable failure in probe
Date: Sun, 29 Nov 2026 19:25:33 +0000
Message-ID: <179598034012.2.15395740333230434940.pattern-ext-109.16@gmail.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261129_113501_072908_DBA8AE43 
X-CRM114-Status: GOOD (  13.07  )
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
X-Spam-Status: No, score=-12.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On S900, with firmware device links disabled, the CMU driver can unbind
after owl_dma_probe() gets the DMA clock and before it prepares it. The
clock framework can then return -ENXIO when preparing the retained clock.

Ignoring that error can expose DMA channels without the required clock.
A later registration failure or device removal can also attempt an
unmatched clock disable and unprepare, which can trigger clock warnings.

Check clk_prepare_enable() and return its error after freeing the
descriptor pool. Keep clock teardown on the registration error paths,
where clock setup has succeeded.

Verification covered
the probe and remove paths by source inspection, git diff --check,
checkpatch, and an arm64 defconfig build of drivers/dma/owl-dma.o with
CONFIG_OWL_DMA=y. Runtime and hardware reproduction were not performed.

Fixes: 47e20577c24d ("dmaengine: Add Actions Semi Owl family S900 DMA driver")
Signed-off-by: Jiawen Liu <liu1298662399@gmail.com>
---
 drivers/dma/owl-dma.c | 9 ++++++---
 1 file changed, 6 insertions(+), 3 deletions(-)

diff --git a/drivers/dma/owl-dma.c b/drivers/dma/owl-dma.c
index 31a6c6e01a750..c4032643c49ad 100644
--- a/drivers/dma/owl-dma.c
+++ b/drivers/dma/owl-dma.c
@@ -1199,12 +1199,14 @@ static int owl_dma_probe(struct platform_device *pdev)
 		return -ENOMEM;
 	}
 
-	clk_prepare_enable(od->clk);
+	ret = clk_prepare_enable(od->clk);
+	if (ret)
+		goto err_pool_free;
 
 	ret = dma_async_device_register(&od->dma);
 	if (ret) {
 		dev_err(&pdev->dev, "failed to register DMA engine device\n");
-		goto err_pool_free;
+		goto err_clk_disable;
 	}
 
 	/* Device-tree DMA controller registration */
@@ -1219,8 +1221,9 @@ static int owl_dma_probe(struct platform_device *pdev)
 
 err_dma_unregister:
 	dma_async_device_unregister(&od->dma);
-err_pool_free:
+err_clk_disable:
 	clk_disable_unprepare(od->clk);
+err_pool_free:
 	dma_pool_destroy(od->lli_pool);
 
 	return ret;
-- 
2.34.1

