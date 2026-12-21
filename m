Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 361BD606A698
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 21 Dec 2026 11:57:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=LZyRqqWm;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YFXTpwDX
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-Id:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=EOe8gu7iOcwsuCmRbrUSuCTA0sIrkva34b1ZvqeEEVM=; b=LZyRqqWmywaNn9
	6O5XbFAODl1QDKkJfbyiH8GoCqRPLKV6hIwcr/ygfrMH/xtAx4nJcQ9ITA8x3A/mIixeUBltQFroJ
	21CyOOczRRUoGuqzCsuiUtFJqeIxnQn2TwqA10c0v+txJJe2094E6gosVaarRrWeDrFkOnM73XFmb
	g17s5ozGPhNy5ZshyqaBxDEncwkYqN7uPQuDCD4kKai0pM7UKqVAqZ/WmSi2cKHS9tgR2vKL4Q5o9
	qP73vk2MwFCFOxqQfEnuYk8WsjH45haQWSqyVrI9pwZGShJfKuikRW4bMJ9C0u/u6hu7QnQ4NZYEy
	omUb4N6SsHk5uLzXcPhQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfc0r-00000007srq-3icO;
	Mon, 21 Dec 2026 11:57:09 +0000
Received: from mail-wr1-x429.google.com ([2a00:1450:4864:20::429])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfc0o-00000007smj-2PEs
	for linux-arm-kernel@lists.infradead.org;
	Mon, 21 Dec 2026 11:57:08 +0000
Received: by mail-wr1-x429.google.com with SMTP id ffacd0b85a97d-4ef523ef9aeso1403551f8f.1
        for <linux-arm-kernel@lists.infradead.org>; Mon, 21 Dec 2026 03:57:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797854224; x=1798459024; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=EOe8gu7iOcwsuCmRbrUSuCTA0sIrkva34b1ZvqeEEVM=;
        b=YFXTpwDXrnsP+pBFzkxcJdOzfDgFC73K6HxwiJMsm0nws856AuUseLk98iNbBDb2/D
         xC6KFykdJz5rESB9l9orjYOSnFJwEPOPzfHtOQbqVWUUdpS3wxxSHfzGBf+mz6DyA/W6
         NcDecZElKed0woYxkS138yEm/RKAa30T2mrw0ZxITHrICJt2ynkpANmUWorOKjeW2sHC
         1+bQmuM48/udxMW6U+wAnkSBe043gryC6qTLKbs3av97S8Y7gggdlVVixQgLyLRL2yNr
         dCYOQG5y2P5zj4P2chL/iXf/QpValBa/pHBIILddhdCFF2HJ46sUDANHjvqmpZ83C5ZM
         xV4g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797854224; x=1798459024;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=EOe8gu7iOcwsuCmRbrUSuCTA0sIrkva34b1ZvqeEEVM=;
        b=AqCtrGDgOc0FCLhMjct1WF9icugOmsubct1ndpV3/c6otqE1fbJ5AyKxse0qM90mA+
         hvKcEpRFTAeq/UWckeVh7Wqjml1SQxNTjR0b5682dMVGol2y/wzMabANLFK31lXLSg38
         lRXpzNdUmRlHNnZWCNLdmlfXsw5JNj1tppHtj0lK2EjQQWSP89+ij2i1hWYD4G/gArpu
         7p1DYNDlXQGqUSbvYGSM80cbzzBcZ8H0dK/EUZ4+VXDLzwlwP68wYrFnsUaNdedZ2zxM
         NOPQLN5InW+qbMd0JFyhD+8TSAhLqhhvmjPmcT+NeBtyNcs2fOP5DTpb2fyNDsX8M+Fq
         PI2A==
X-Forwarded-Encrypted: i=1; AL+hErEwDVpes3R9aKlYQ1FMGwiw1/ZsRcu2uUq84kmrYCDFQ+ivI/vGYOdJFgYEgw7BP5V/GitvuP5v0ILfFM+XqX+O@lists.infradead.org
X-Gm-Message-State: AB4q+uF97sFVNB0r5MRJGfM66fgj/gz84a3ElCSgebchDLQXZM3dgbgU
	fsCx6Fo2vIb2c/pvDQp8U8mCNtq1/3O7NWHCc8eXn7Q6iiuzMnWcPD7g
X-Gm-Gg: AZFdTZcPpw6dvhCNnb+ogu6mVTPeLbctOGqSmJbmD18LoS8+mogqSsOqn56iI6J1e1/
	NRGJbUwd6B6Nx4oVZOxXiDvYr/y4S6fpu8CM0qt7oUwW7JmyLENzczsqILL8QpZ6jJo2xvEXVir
	B/TVaBmdl6G2tS9w2nuKm0ltapu1AhclIveGVCCRC0GmNWkRIK/CZwVMz3/eN8D5n8H9+oPH5sN
	LbDUC2U/HmsTb3e7/wUkPHW0wD7pFte7GZABP77fO0Ckdg0moAgS7aN38FxuzirreSoOnBXtvQX
	IqGKLk6cD1cxoDK2GkvDsBFrKjt7aWpNWcMbe/wQf0iD1bG8Jo0cDD3QgY3EJQu/dFT8HzR0r0F
	9m2DBTF5829OulfXf3A4YIj7k40w0lRZXiMIaoP0h7ZsRLiw+u5jsAEyresjzpQZyrFbGRa/nkD
	pucrf8uk2VoOHMaBDskGFrVCchmh2jiEXRbcLfSBLqMAJl+IXcPBZlT9ACaayAuFMZhmwcMA56S
	A75zT+yMbgiUJ4CKFjbikWkqIwCD0Dpwt3UNEoNbgbXzYtTKnX4zfRd0QAvNgGO3+FJ6GZ6wrix
	7CvJttGd6TAxhkP7DOb/uowAqbtXkI5i8mUZPYY+7PgYn+SvDqp3r0/wmEJgfSAEQnzM40opS7S
	taK7/bp0kIG6p7t4iw1GHZ23hFUwtqiM4jdsi/NHlOQ==
X-Received: by 2002:a05:600c:3b8e:b0:4bd:c0fe:61e4 with SMTP id 5b1f17b1804b1-4bdc0fe6621mr52462975e9.17.1797854224589;
        Mon, 21 Dec 2026 03:57:04 -0800 (PST)
Received: from debian.tailb81abf.ts.net ([213.152.28.84])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb101cc59sm181775315e9.4.2026.12.21.03.57.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 03:57:04 -0800 (PST)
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
Subject: [PATCH v11 01/09] accel: rocket: Introduce per-SoC rocket_soc_data
Date: Mon, 21 Dec 2026 12:56:54 +0100
Message-Id: <20261221115702.99742-2-midgy971@gmail.com>
X-Mailer: git-send-email 2.39.5
In-Reply-To: <20261221115702.99742-1-midgy971@gmail.com>
References: <20261221115702.99742-1-midgy971@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261221_035706_682196_2E035A5F 
X-CRM114-Status: GOOD (  16.41  )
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


