Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0E31C60A3832
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 21 Dec 2026 09:15:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=BKCop+rq;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pFeE56xf
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-Id:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=EOe8gu7iOcwsuCmRbrUSuCTA0sIrkva34b1ZvqeEEVM=; b=BKCop+rq84Ff7v
	+cFkkg7Pn8TZW1nWjXzUEUSYztaWXOXDN8KY6I1tTY8Uo6wyDtpjAVCevHHVgNqUtG1qe+cmDlXee
	zJNtUpHx2Kq/9zVHgRtG4wSxyo4RyHPbnuBs/tuC/oBgehwQyZUJZNGaIOtWA2uFZAwe6WBvXDxCR
	6sZ0t9eFVfUMzKf4JKsDbnrfhLn4PnoZoW13fai4ML2k4xS+rVF03abK5kepzkb1Bn2gPhByCDkKJ
	CgI4nRFAbzKsOjNmku15cVTrld7ydrpHpu/EOZ9v19h9eqXzt7HmdjBPmHDa/rboit87VPYNkTLnW
	zbtqaaVV8OjrEqOPIkug==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfZUg-00000007Yfm-3UAy;
	Mon, 21 Dec 2026 09:15:48 +0000
Received: from mail-wr1-x436.google.com ([2a00:1450:4864:20::436])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfZUc-00000007Ycc-13Cd
	for linux-arm-kernel@lists.infradead.org;
	Mon, 21 Dec 2026 09:15:43 +0000
Received: by mail-wr1-x436.google.com with SMTP id ffacd0b85a97d-4ed62c3bb67so1766947f8f.3
        for <linux-arm-kernel@lists.infradead.org>; Mon, 21 Dec 2026 01:15:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797844540; x=1798449340; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=EOe8gu7iOcwsuCmRbrUSuCTA0sIrkva34b1ZvqeEEVM=;
        b=pFeE56xf55NnRd78wdB7wiR+NgpDq9N5HoBob23D/NLmTCFJ//5BwNKPcE7Yx1VUGQ
         nbZgpar/G+zxJ15ndSDJptRanQfol9Qz79pvjC37OFOX29pRZEmeuh5FWURt5v/078ef
         F7tYpNvTiLPrOyIaQaz+H16ilqaPXlwYY9+1BPQNmnS4JRYxs2GUYZaFGjY/DmqvR3xj
         wtm5BXBI7Ik46cC+z0eY9GmMpbTcLPXoC3KSSITyOkWD/LYpFjD6ijK8JNaZWZ91hqv3
         CfxkQorayhRQlanQFip5a8g3KIwcPCcSHGxGPdL1IbJ59sCG+x9sAnaHfaPNc+63Qwzl
         7/rQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797844540; x=1798449340;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=EOe8gu7iOcwsuCmRbrUSuCTA0sIrkva34b1ZvqeEEVM=;
        b=EsezFdiUDCpa6Ru5YEHf2UhtUuwsht0TbMQ1KkEgnA7L3kM7KkBdLeIZ8BFe1e748V
         /1ZupqMCdzYiPNA3iClZW2M9TIF6YWs81e02k6OorGlfPcz+onlgXdtuufZQcacZZUoY
         AuudTkspkCC7GQZvlNNy03dEEhWIpInSdqhTF91uUcVO/L4rHtVCjRZ5i+ZJ9nL20rtx
         j3g/9QRIYs5K+E02l8pf5GZllgrSvmDePXbPNyQKtByTlNzfxRlDQ4HfU0wleyee5orf
         6h8Kk/MVhJj5x2ShIg/9eczNY7QZ+XQ2Rh8T+b1iWn2Pr4lUounk5WFHz+X8kEtBlq9g
         ZS2A==
X-Forwarded-Encrypted: i=1; AL+hErEsPKk0hnuzQv+mWAb1LXu2YI7u2/SIoimDRWpBL+5KE+nnYqNiARVNNJtNJH9JdMfaSPWSUCb7KWBX4UfSiMDJ@lists.infradead.org
X-Gm-Message-State: AB4q+uGozYgQ/UkeV9Kot5w8vfoRr4UfUzhK+P43JPrVeBF5L4zL10ai
	H3HiO+NwZzxNCv8r7T5OHDrH8F+STqFJCYzH8m7bmXZ+GWmpkjlVa2ba
X-Gm-Gg: AZFdTZc9Ne+xKo6t0nkmWVBGOcj+KpkDGEqSJlWRL59y2Rm9Uz03J1VhAx7Ywfn4GF+
	roLQsS3Mmd1Li75Q7CPIws3NxYoQkAFnp0csEsWEF/YazEquuPLuiEKQijgS+WSpMy2/hK/9FPa
	t/PdmLVwJTp3RpA0DjZn/MvwfbfW0NFzz4bv9vW2UA26g3CWskiI+Et0tARSbmaa5SflzLb2rWL
	vf11p9cCnVjeu5qTFiD3XVndWmYq5sPorv1rO81UTTEbWGKOHqNPh9f0kd5WNqzeTE/z8JBoAtB
	3A2OKRikXmR7HJ7KWGFSuaanRA0ztkcgSj5JdaJWvzEmjRGXBxOKfQbEpnmOMUHS61zGQiBLzk+
	ijLwTAz+ISAHg2J1pz7p71lariwzvoh9k8ISMTbBpObGHV66LL4aQyzQyoWkf1TDGVy3tLGghCB
	tVDlipedgv97yHE0MgtQT7KQLOOv983R70u3OUwHcj+6JEZYbuWei7QL40X9sPIDo0HBUZLh4Cm
	usvg6B/DOsLw3yGw+tK9s6/AagoxeWPj/4ljOX9RZEIVtpf6Qe2ABc0cmILibBjRtngvUMjYzFK
	QnoMGs5tGrWIwFgTMgaOVvrPCWnJEjs1zR8Q5CfyThH8cfR+MfWY26qr6AERjVDqPGqXDT9y7kS
	gTY6JbtNnUzyTSmvNzcon7Q==
X-Received: by 2002:adf:e002:0:20b0:4ed:ebf6:5d38 with SMTP id ffacd0b85a97d-4eedee80378mr7616544f8f.1.1797844540184;
        Mon, 21 Dec 2026 01:15:40 -0800 (PST)
Received: from debian.tailb81abf.ts.net ([213.152.28.84])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4efce5163f6sm6658054f8f.46.2026.12.21.01.15.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 01:15:39 -0800 (PST)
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
	Midgy BALON <midgy971@gmail.com>
Subject: [PATCH v10 01/09] accel: rocket: Introduce per-SoC rocket_soc_data
Date: Mon, 21 Dec 2026 10:15:30 +0100
Message-Id: <20261221091538.17135-2-midgy971@gmail.com>
X-Mailer: git-send-email 2.39.5
In-Reply-To: <20261221091538.17135-1-midgy971@gmail.com>
References: <20261221091538.17135-1-midgy971@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261221_011542_522320_FC1789F1 
X-CRM114-Status: GOOD (  16.87  )
X-Spam-Score: -0.8 (/)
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
X-Spam-Status: No, score=-15.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FORGED_GMAIL_RCVD,
	FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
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


