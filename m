Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9C39260A262A
	for <linux-arm-kernel@archiver.kernel.org>; Wed, 16 Dec 2026 08:12:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=x3b2xJ+Y;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sZsYKBJY
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-Id:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=LZHPq4msvvMQcXeWuSf8jiT4EycUSgoRdoeTiM7Cs40=; b=x3b2xJ+YLJYIHB
	9Sfl8oeMf8FsnXMOOds1+9RECa+TTeow33feEbYULcWBCs3IaTfZXJpbkG35XzkPiR317P0F8/Lp/
	AT/98am+dqFfmD/iUMULhrJsmoG2kEV5kf+1fmOZgP114FeYYB2HKKGPeLo7+BS8BIZdY/SYTtSV6
	KDZX0C/2FSQVbNB3ZNgvL8XACZROPvTwm+Y4sbFigrHCUUH8Ga0LfKvU/A6Te6cDSlHYJulpnNZwp
	2YiDtVmNm67VBr2pLQpbgmL0tUGoPl9gieAfWfHiLHD8UluzukcO+KK/nyt/B3d5v+m1Fa1C1pJph
	/LprYV3JnKyzgoNCxxhQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdk7F-0000000Cu7Y-3G8c;
	Wed, 16 Dec 2026 08:12:01 +0000
Received: from mail-wr1-x430.google.com ([2a00:1450:4864:20::430])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdk75-0000000Cts6-0o64
	for linux-arm-kernel@lists.infradead.org;
	Wed, 16 Dec 2026 08:11:53 +0000
Received: by mail-wr1-x430.google.com with SMTP id ffacd0b85a97d-48dfc0421d9so1279152f8f.1
        for <linux-arm-kernel@lists.infradead.org>; Wed, 16 Dec 2026 00:11:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797408709; x=1798013509; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=LZHPq4msvvMQcXeWuSf8jiT4EycUSgoRdoeTiM7Cs40=;
        b=sZsYKBJYvrvSaLi3xzEdjII/24e+f3HdZiQi6mkTds/Vt+VjLsqHEkjiZJL0DoHv2B
         UmwSL8UPzncAjEL3kion6C84ASm1zGSd/rSShM6y/lBsk24tRJvHGvXJq/Mt9Lpytucb
         i+glM/dEvfZrS7Le9XgKcww9jlQ9nT4+q4pN7Yp2EFS5JT/xegnWtvhPC9toZ7LT7z0p
         nfsdsawosjM8tPVLHFnyv+FWUAB5znenr8lAv0J7VlC39ooRxeTcrZ/399gCKFe+p6/T
         kldZCZf9JW9CNYO7S0dtgEZagcxUiPWzkMM84pFYmmLDdMNhWcpAEG70mPMgwGV999bi
         YbTg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797408709; x=1798013509;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=LZHPq4msvvMQcXeWuSf8jiT4EycUSgoRdoeTiM7Cs40=;
        b=qbmrB3z8OFsJJBiiPhYMB81ZN/SX+s8s7giH9/+Fc3GzkLjbeIylUbkQ1asLTQqP8P
         xaGm6QNMU2dUWENBQRS5O52bUokLqP9uR72l9yLHKPvUEvDEiR+vcwh0YU3ajrAJzWPL
         Rk8f65ukNJHKkfYQRD3pliCaKyBTwQTk4kZvhRxsr0ZtIyY0EuvNggSPihcw4pDzqT9e
         5ZI0aDKkClhtJKXWozLcGaW20hVW+fGIVkrcJuxF/0gFTia+F3yucJN7l5pmOkIkqpuM
         Jh/c9NBLwQ/gKZEoZs3KoPxzugOHRs9jPJO0tViKKFkK1L6a4V5adKT6IS/Ue6oH4c3X
         Er3g==
X-Forwarded-Encrypted: i=1; AL+hErHL2+mYeEoEGdce3Zo6gKTmr2VfLmm7smMIrEb3U3yW/rynEcAa6duNLfsyOP8/S/Y6J3gEtA1kYiskoPmO1v+y@lists.infradead.org
X-Gm-Message-State: AB4q+uGxx3NolbdlZLPNPW/7ksn0OZOlXgq9jJmB6j9r3rDT7cVf+kfW
	U+RXFjNLl2iq6/kvftwRzGHtR8E2H3GXJEFoetDzXQColKnP3bd4NDsq
X-Gm-Gg: AZFdTZepPPrTjQN7RphvfzMLFd6F98jJYTn969J9R3VjuQ+yR/OmppeN9NwO8LKrhjR
	XlXvtnzC5gSQ/X4WpG6+PxaDZSEZap3fzoC+N8h87QiFjBuuZuzthEC4aLsPV3au3SO08duz7KO
	dSeXjV/0hvAD6q/vx90mYBlIsNnnUozDZa+v5WbzjAw0uBRFM9KlatIa77QkRA4ez25eXFk928F
	iCqMQmM/AB6l0Cfb3NptYLs4xOSNYs2mh0oxniRW6d4fkvxZu0e98QrJIJVfIuf5xl5P1TUzNIN
	OVeK4UW4awfE4DjmoM6ULDyjwDzbmKaHCOPvQk/2T78RYzkWHngXfCeN5mfBPByvO31WhYgnBLi
	VmSnAwJqeetf1l39mjDAMIXKZeIscTi1QY+StRg3FEZ69R7Z3fDURGyVx10qhtH4geJnuYD9H14
	HkCcCkKWPG2t8LDO6wWXGDCmXqINg3EvF2h9jVuHnLzG3cSiO5IU6pmF01Nwt4zA2rwFF+QJoC7
	V13szL9AHKCxDSVCmD8KFIdQoG67Sbphwfqa5WBbTcbKozHGg4K58+QG4d7jm+Wmxqa8m0PVe3X
	TlxqhZB8RMeUnkM4XJuPp7wnEhdeiJNT36ggKJSQ1/NUJ+azaY2g8MKxoThzIXvseGacq+A24/A
	kMxHYd+ldtLcwG53FLU1Q33RRU63tr37pTJMNvr7i/w==
X-Received: by 2002:a05:6000:2011:b0:4b7:66fb:b15d with SMTP id ffacd0b85a97d-4ea7f47eeb5mr2540509f8f.11.1797408709441;
        Wed, 16 Dec 2026 00:11:49 -0800 (PST)
Received: from debian.tailb81abf.ts.net ([213.152.28.84])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5be5c76csm3789773f8f.28.2026.12.16.00.11.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 00:11:48 -0800 (PST)
From: MidG971 <midgy971@gmail.com>
To: linux-kernel@vger.kernel.org,
	dri-devel@lists.freedesktop.org,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-rockchip@lists.infradead.org
Cc: tomeu@tomeuvizoso.net,
	heiko@sntech.de,
	ogabbay@kernel.org,
	joro@8bytes.org,
	robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org,
	chaoyi.chen@rock-chips.com,
	xxm@rock-chips.com,
	gahing@gahingwoo.com,
	Midgy BALON <midgy971@gmail.com>
Subject: [PATCH 05/13] accel: rocket: Introduce per-SoC rocket_soc_data
Date: Wed, 16 Dec 2026 09:11:35 +0100
Message-Id: <20261216081143.2332759-7-midgy971@gmail.com>
X-Mailer: git-send-email 2.39.5
In-Reply-To: <20261216081143.2332759-1-midgy971@gmail.com>
References: <20261216081143.2332759-1-midgy971@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261216_001151_595798_B8D603E7 
X-CRM114-Status: GOOD (  16.17  )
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

From: Midgy BALON <midgy971@gmail.com>

Add a per-SoC data structure carried in the OF match table, currently
holding only the NPU AXI address width, and use it for the per-core DMA
mask instead of a hardcoded 40-bit value.  No functional change: the
RK3588 AXI master is 40-bit.  This prepares for SoCs with a narrower
address width.

Signed-off-by: Midgy BALON <midgy971@gmail.com>
---
 drivers/accel/rocket/rocket_core.c | 7 ++++++-
 drivers/accel/rocket/rocket_core.h | 9 +++++++++
 drivers/accel/rocket/rocket_drv.c  | 6 +++++-
 3 files changed, 20 insertions(+), 2 deletions(-)

diff --git a/drivers/accel/rocket/rocket_core.c b/drivers/accel/rocket/rocket_core.c
index d4c06ad4b..bacd4456d 100644
--- a/drivers/accel/rocket/rocket_core.c
+++ b/drivers/accel/rocket/rocket_core.c
@@ -7,6 +7,7 @@
 #include <linux/dma-mapping.h>
 #include <linux/err.h>
 #include <linux/iommu.h>
+#include <linux/of.h>
 #include <linux/platform_device.h>
 #include <linux/pm_runtime.h>
 #include <linux/reset.h>
@@ -21,6 +22,10 @@ int rocket_core_init(struct rocket_core *core)
 	u32 version;
 	int err = 0;
 
+	core->soc_data = of_device_get_match_data(dev);
+	if (!core->soc_data)
+		return dev_err_probe(dev, -EINVAL, "missing SoC match data\n");
+
 	core->resets[0].id = "srst_a";
 	core->resets[1].id = "srst_h";
 	err = devm_reset_control_bulk_get_exclusive(&pdev->dev, ARRAY_SIZE(core->resets),
@@ -56,7 +61,7 @@ int rocket_core_init(struct rocket_core *core)
 
 	dma_set_max_seg_size(dev, UINT_MAX);
 
-	err = dma_set_mask_and_coherent(dev, DMA_BIT_MASK(40));
+	err = dma_set_mask_and_coherent(dev, DMA_BIT_MASK(core->soc_data->dma_bits));
 	if (err)
 		return err;
 
diff --git a/drivers/accel/rocket/rocket_core.h b/drivers/accel/rocket/rocket_core.h
index 0b7e82ae7..97c028879 100644
--- a/drivers/accel/rocket/rocket_core.h
+++ b/drivers/accel/rocket/rocket_core.h
@@ -12,6 +12,14 @@
 
 #include "rocket_registers.h"
 
+/**
+ * struct rocket_soc_data - per-SoC configuration data
+ * @dma_bits: Physical address width reachable by the NPU's AXI master.
+ */
+struct rocket_soc_data {
+	unsigned int dma_bits;
+};
+
 #define rocket_pc_readl(core, reg) \
 	readl((core)->pc_iomem + (REG_PC_##reg))
 #define rocket_pc_writel(core, reg, value) \
@@ -43,6 +51,7 @@ struct rocket_core {
 	 * the devicetree.
 	 */
 	unsigned int index;
+	const struct rocket_soc_data *soc_data;
 
 	int irq;
 	void __iomem *pc_iomem;
diff --git a/drivers/accel/rocket/rocket_drv.c b/drivers/accel/rocket/rocket_drv.c
index e62a20ede..306962f0c 100644
--- a/drivers/accel/rocket/rocket_drv.c
+++ b/drivers/accel/rocket/rocket_drv.c
@@ -242,8 +242,12 @@ static void rocket_remove(struct platform_device *pdev)
 	}
 }
 
+static const struct rocket_soc_data rk3588_soc_data = {
+	.dma_bits = 40,
+};
+
 static const struct of_device_id dt_match[] = {
-	{ .compatible = "rockchip,rk3588-rknn-core" },
+	{ .compatible = "rockchip,rk3588-rknn-core", .data = &rk3588_soc_data },
 	{}
 };
 MODULE_DEVICE_TABLE(of, dt_match);
-- 
2.39.5


