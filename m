Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 12B9C606A697
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 17 Dec 2026 00:18:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=iNy55UyS;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=f17gbBof
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-Id:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=EOe8gu7iOcwsuCmRbrUSuCTA0sIrkva34b1ZvqeEEVM=; b=iNy55UySbDwJAO
	PM+QNJc3FuEXazQysw/SoEElEdNFm5799jqvZ1Bs4OA/Ut7T5QBfXOzTWZGVwlSHIZPqiVbh5Hj/0
	GYhv5mzMigHXoV3uA0KzIlYkc1TOAwk4tEfk7JgAk4VCTuFHorNtuXvPioa37yisUsMZIkTN34fsl
	YIp2mZ5abnDf+6o0PTENYQpOF3FReDnhBOuLxyllRSg7B/Ik8DMzSHU8zTgojJZDA280hHY6+wCb1
	j1hRMP0buWs1UXKJYCEYJaGTIIauqBDzQ+yMe7i3tEGjPPbK9UMVR6ADUkmY/01qm0HkBJlnVy9QZ
	l61l8P9CqCgslm2Ou3ig==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdzC9-0000000FNiu-3qZr;
	Thu, 17 Dec 2026 00:18:05 +0000
Received: from mail-wr1-x433.google.com ([2a00:1450:4864:20::433])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdzBn-0000000FNMK-2QNA
	for linux-arm-kernel@lists.infradead.org;
	Thu, 17 Dec 2026 00:17:45 +0000
Received: by mail-wr1-x433.google.com with SMTP id ffacd0b85a97d-4a32576da88so61726f8f.3
        for <linux-arm-kernel@lists.infradead.org>; Wed, 16 Dec 2026 16:17:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797466662; x=1798071462; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=EOe8gu7iOcwsuCmRbrUSuCTA0sIrkva34b1ZvqeEEVM=;
        b=f17gbBofL9qM6BmJjue/J0Tz6UNx3nzCOgkm4fhtQjBFEGkhxFSXT+oXXZi68JfVmx
         YhUNGRrnB0ISCrtEI5UWdZni0tWkQyNhN8hHao5JFa7pFtVZ2tedN7al8rTBNylb9SXL
         byT9K6NV6x49+HW6ix/3t2FZp2nRYJQTtiZagxZNGdtwtx0Nnlmd5cnjUjPTcxQBua0A
         3ZtlHnB+QBbb2N13NtlpgThBxTaiPUflJfqjUZHh7yBAl3beKxAmGp5kfO2mkMnBoFlv
         LZLQBR+1eqWSLyIsL0F8b+toqpR6axywjbJyJ2mpoVcucp5t2Bhf3WR/z2CiW6pucC7d
         ia6w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797466662; x=1798071462;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=EOe8gu7iOcwsuCmRbrUSuCTA0sIrkva34b1ZvqeEEVM=;
        b=Edq8KKATQQZXcwydMTQ5NFxTUeZ9qk58V8XPKbMUlS9evm7BFCFT1/nYv+W75SQd/S
         uA9/uuR3foA/c8kE9aCJFM61u/2nQHJqzDisa5BDm7QPeTun6g8M9AepwLz9nBV5xH2K
         b5jVDV1VC9QgXWuuxfGbl8oh+FmFOmcpY3WfXL5r8nBtHnbjIGQfmhYUucKvzvh+ss2L
         EqUysRW14PLaHkp9cYOTanE54IPGnOCXt4+g4f2Km21VsamXbLxjVugnsuqKEeVhJj39
         VRAiJzgkmBTigyVQjcu0q8nMjL5ixrnf4QeJP67VefXb8P0FEUmF+AgwW5QI+KQ+8qn/
         7Ezg==
X-Forwarded-Encrypted: i=1; AL+hErE8GT3bDCk4qwup92oDJXt0O1cPS+6UIxY13s9xG0f5LyIEn9jmrev6N7yKyg4Ur5fwPQZSw55sn7pIWbLTZzXq@lists.infradead.org
X-Gm-Message-State: AB4q+uGnztXDfxQISjWvT/LlJHa30FLVbU6pd+2hw4sWXdbl6nvr5MpM
	gZVdrQJxnqdKh+IAhD48RZ2s2DMBJscrg+r28W2Kigf1OiJ5yakn90XY
X-Gm-Gg: AZFdTZfudEy5J6MKIb57nMd0nAuQqpGHgxvJp9nWTeYIaqUFkbbDE3Ru4c31qTeSaE9
	ENz/uZx47W/Bb+QW0W1nnpyptNq8b2B98DJlpVnj+ho75JQt/Fj5xpAB0fGsnYh0+TO+kvVvdAV
	Cv+G6UoXCwK9I4eMR6nzvQiaYZ4tRpDNBPnRsdrJmx7aExo6bcy2x0u9vCKP18HcUYQXY9sg1Hi
	5TjWn1T/cXKNDJr8NUp0vjK9J8gm8isTdlKaejsnyy18vkSOEwcUcrRqijVclYRz0a9baX135LL
	GRM/3PPaRysU1YNp6SGeNz85n6i5JDm+pOjFHmYh6lqdThHoxFxXqfJNPWcAk72HGXXrkR7sbpL
	0tDO3GKbmz6Zr0/pZm5gg5HyObpe5KgHsCM7YVDI0XUAgqmidpvyiAJfWlL0G7y0W69sOQLpKHP
	cvn8B6yIe9odUt3TkCsfUS6ZF/W9+VJYpKalGcCFBbmOL5WC2ObOnVgUCoObe6BqZ8x0QjvV8hN
	RSVB0MFfeoYygWrcVEnax8f/gzIaNwzDSznT/lF3RSkWzREFvpI4XXZHUzCasN+S2e9pAnW6fp6
	uRu7jDZ5zeLQbILS11ECPuFOaYSPSBkbFJtpZ1/f7sQhMmXsZAyID8OUYo81Wwf1151PFxU6lIP
	KbX4XgWNYr+NJOzvqJo8+sISN
X-Received: by 2002:a5d:5d82:0:b0:4e7:365e:2819 with SMTP id ffacd0b85a97d-4ec1cfe4e69mr239146f8f.26.1797466661775;
        Wed, 16 Dec 2026 16:17:41 -0800 (PST)
Received: from debian.tailb81abf.ts.net ([2a01:e0a:104a:4d80:14c0:9448:1c38:77df])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5b89e530sm9327172f8f.10.2026.12.16.16.17.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 16:17:41 -0800 (PST)
From: Midgy BALON <midgy971@gmail.com>
To: linux-kernel@vger.kernel.org,
	dri-devel@lists.freedesktop.org,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-rockchip@lists.infradead.org
Cc: Tomeu Vizoso <tomeu@tomeuvizoso.net>,
	Heiko Stuebner <heiko@sntech.de>,
	Oded Gabbay <ogabbay@kernel.org>,
	Joerg Roedel <joro@8bytes.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Chaoyi Chen <chaoyi.chen@rock-chips.com>,
	Simon Xue <xxm@rock-chips.com>,
	Jiaxing Hu <gahing@gahingwoo.com>,
	Midgy BALON <midgy971@gmail.com>
Subject: [PATCH v8 05/13] accel: rocket: Introduce per-SoC rocket_soc_data
Date: Thu, 17 Dec 2026 01:17:27 +0100
Message-Id: <20261217001735.3242899-6-midgy971@gmail.com>
X-Mailer: git-send-email 2.39.5
In-Reply-To: <20261217001735.3242899-1-midgy971@gmail.com>
References: <20261216095343.2504526-1-midgy971@gmail.com>
 <20261217001735.3242899-1-midgy971@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261216_161743_642354_D6186D30 
X-CRM114-Status: GOOD (  16.40  )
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


