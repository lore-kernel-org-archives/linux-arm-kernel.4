Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6FA5260A2625
	for <linux-arm-kernel@archiver.kernel.org>; Tue, 22 Dec 2026 12:33:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=MB+LsJhB;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0Cx8ZIoO
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-Id:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=EOe8gu7iOcwsuCmRbrUSuCTA0sIrkva34b1ZvqeEEVM=; b=MB+LsJhBZAkTOH
	YO21ut4ovBqBjPqEloRNo/hzX2NYKqsPX7cOR6xDEeFYpr4JA0qPEFao35HuUGbaJKEEDSSjElnoi
	I57iyivLqqOPmM1yalxpfAu7bSmP8k9sns67BoOnsJoVL95PIGvU7JCMjOjSMu1YToj/C9gzihPWF
	/xrdSgZotHvRShZoPOPCn1aYNYiZRQAJWsfCOY6I7QXfKuzdtI9Tm7QwADKzal73uByz7ITFGEnzo
	eBzH+DKIEcpkFDiVQPsHSm/LgHtOMtJkNL98zK3W3DgP60q0a8nGqR70tK3Sa11Xt6SxTI+/OX8U9
	HDzKBxsCZlYyZM4gMFtQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfz3s-0000000AdGu-121p;
	Tue, 22 Dec 2026 12:33:48 +0000
Received: from mail-wr1-x42b.google.com ([2a00:1450:4864:20::42b])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfz3p-0000000AdDu-3uxH
	for linux-arm-kernel@lists.infradead.org;
	Tue, 22 Dec 2026 12:33:47 +0000
Received: by mail-wr1-x42b.google.com with SMTP id ffacd0b85a97d-4eff3b8cf92so398486f8f.0
        for <linux-arm-kernel@lists.infradead.org>; Tue, 22 Dec 2026 04:33:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797942824; x=1798547624; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=EOe8gu7iOcwsuCmRbrUSuCTA0sIrkva34b1ZvqeEEVM=;
        b=0Cx8ZIoOqq2cbtAZd98jLhAN+HZhgIfGMJkCD9b1Zincr1yWT/gxlXtB7zEgv5xdr3
         FPG9FMs1VtH+BIDI/yGjv8/iROoAotRMPmGaXVCgJ8sm6ppwhGGO8Xvin5gP0JdY4lWf
         TuUcRFVtCmkMnOvqr9Lhz8QVVlSbLtZfU6/alyiOjV8DXQwivmY2kaL2+/8v7ecffOhf
         fRPPBK9ZEOWgA6GQ4u6g4mWvUpkti4I+WKa9uXaWlW6lRdKw2Q84ECCBzFpX/jIOMj5n
         I3MKuUvskJIBrP2Zs4eawuuXhZW2c/kwSdWLnRLMMEZtmrTx7rbjrz1pQIy/7qqjjQmq
         ibOw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797942824; x=1798547624;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=EOe8gu7iOcwsuCmRbrUSuCTA0sIrkva34b1ZvqeEEVM=;
        b=1zbzTZ0/D5cOLL23JCrsdtIwWOut8EmVHUlIjccJCguOCEUCmN4a3bMz8JJSFIMjKU
         JOphhh9NE1MqeCAKqgCWekBiZO6ZTQLf0kkiCo0yhB16YlrAnRj0mXgSgjQgjUQ3ErNT
         LOqgkLn/r2SMzfWByUR5QxqxAVs9gjH82wJQL4dT/N0z59oMRkg7a3aeKMfe7e+k6P3O
         UCfKb0/wj9VqvMO3P+Lzr+JrBuxXKErqd+MgsLazaxz3AvNjIqHhnVIraTsxS+QO3Iz2
         NxTNMZk7x9nhxL8Wtk1+0UrNIuaLOd4Mla+dlcPvmDQVC8LpaGbqPoD88rl+96N79c03
         KguA==
X-Forwarded-Encrypted: i=1; AL+hErEBHWj7OR/I9M9hWTe+nJQ7l+o2Izb/UGrWSaQ5nSa4TcdUuJCnMz5WftPSfEloYnvhRAKUUpRuXFFC98uv0MoB@lists.infradead.org
X-Gm-Message-State: AB4q+uHjAKaKVxZDToc/Ucr3gvcj8YrHUNoh0bWFUODmnQACI5Xqduti
	YqvUmUrM/VVcVfFXkZLDcKLUntvnEov6kZcKeL/neXi2DhoBk+a/QARK
X-Gm-Gg: AZFdTZep/E8sWMXDbkkkCFSRN4hrUccbFEN8gFHxXNSOH6RUrqp/MFnL95pRPFA5w7B
	5OcCgPXvyMN9vMbPFTG7jogiq/vY2JyhXLSSWBsIIcKZIITYOUD0jHqU0AgCNfUldeaDKZ+RUxx
	vDqq0SOZAa8wPk/XSHGYptS4BwxT5PUXcOrt4tdaON3rRIQjZSmjcqOYmiAGQ//JUOivGA5CTXQ
	xpBKELKTeDaelz8DCLlmWAAA5Abv+O8MG217q/gjdD4wIVjkPynl2NNB2GCaS90tIIzL1ce+7My
	OC3vtLFA4KKouUwUUMxA2+D3UiE4lVTLRy8gnBvY673y0s9uM79LHfaOdotkOFiAd3/LN2BjOT3
	Qb4o3E6qvl1OT4yrYTUH7vusWy8NqmfRwacQEV7GYuZaGyUIS9riI2kzCvrmIURN1k+wnk9e/TO
	208ij4I+NbX9r/4aVfc+Fx/K7rb4t0bYIcbfAUEsJ7+zbKg2HFvj6HYl7WcOsLfDWxHTZ4JtrHB
	XDckPVSe19OmIKjf3knPpvVNv51K9MWKHdlExX5BxPnio5wDvIhfmc3mVlU3hvV3t1u5I1TuD+C
	5JF65pLvfVPNRHe92jniXx4S0g+LryXu3w2F/vjaBzz/ehrjSl+aVxpvP442ULh4/lvX34MotJc
	wOs5B+ZU5oHfkZzn8UCZR
X-Received: by 2002:a05:600c:37cd:b0:4bd:d20f:7996 with SMTP id 5b1f17b1804b1-4bdd20f7c6cmr28749945e9.7.1797942823690;
        Tue, 22 Dec 2026 04:33:43 -0800 (PST)
Received: from debian.tailb81abf.ts.net ([213.152.28.84])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4efa786d8b7sm18859168f8f.12.2026.12.22.04.33.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 04:33:43 -0800 (PST)
From: Midgy BALON <midgy971@gmail.com>
To: linux-kernel@vger.kernel.org,
	dri-devel@lists.freedesktop.org,
	linux-arm-kernel@lists.infradead.org,
	linux-rockchip@lists.infradead.org
Cc: Tomeu Vizoso <tomeu@tomeuvizoso.net>,
	Heiko Stuebner <heiko@sntech.de>,
	Oded Gabbay <ogabbay@kernel.org>,
	Joerg Roedel <joro@8bytes.org>,
	Chaoyi Chen <chaoyi.chen@rock-chips.com>,
	Simon Xue <xxm@rock-chips.com>,
	Jiaxing Hu <gahing@gahingwoo.com>,
	Sidong Yang <sidong.yang@furiosa.ai>,
	Midgy BALON <midgy971@gmail.com>
Subject: [PATCH v12 01/09] accel: rocket: Introduce per-SoC rocket_soc_data
Date: Tue, 22 Dec 2026 13:33:33 +0100
Message-Id: <20261222123341.89205-2-midgy971@gmail.com>
X-Mailer: git-send-email 2.39.5
In-Reply-To: <20261222123341.89205-1-midgy971@gmail.com>
References: <20261222123341.89205-1-midgy971@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261222_043345_983148_9D731204 
X-CRM114-Status: GOOD (  16.87  )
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


