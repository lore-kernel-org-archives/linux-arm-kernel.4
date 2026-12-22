Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 56DF960A2628
	for <linux-arm-kernel@archiver.kernel.org>; Tue, 22 Dec 2026 13:44:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=MCv/VuN2;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QnivjMhB
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-Id:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=EOe8gu7iOcwsuCmRbrUSuCTA0sIrkva34b1ZvqeEEVM=; b=MCv/VuN2HBqPeF
	jG1itdg47LNmtkaFIq6gMnMpmi32zFstWylQonijYKkh8VAW5Y29locMmP5PfVUN5+go5NDxgvDAK
	w5uWGTq4V3lFfjL2h87bq7WXApUxZqBstHuZ2P8CIBgXqtCyFpEvNsRrqO/kFaYdjicFlZlsD6SOr
	/wl7RCyHfN/0yBYViZFNptqjXd/d5pxScFcF58EsRsNle80hQQNy9P3490c30kXKrZNtsR9pdcC0h
	GWi7hEuFzuqwyHOWA8JP4czi1MGeVJd1r40zjVPSGHUPh4nMyYOzsxEQeM1T2TGFhVIL3LimZMkb4
	fRo+T2HZ4TQGLe1PUjVA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xg0AS-0000000AmXM-0j2Q;
	Tue, 22 Dec 2026 13:44:40 +0000
Received: from mail-wm1-x332.google.com ([2a00:1450:4864:20::332])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xg0AP-0000000AmUV-2GiF
	for linux-arm-kernel@lists.infradead.org;
	Tue, 22 Dec 2026 13:44:39 +0000
Received: by mail-wm1-x332.google.com with SMTP id 5b1f17b1804b1-4bdb10988eeso7010355e9.1
        for <linux-arm-kernel@lists.infradead.org>; Tue, 22 Dec 2026 05:44:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797947075; x=1798551875; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=EOe8gu7iOcwsuCmRbrUSuCTA0sIrkva34b1ZvqeEEVM=;
        b=QnivjMhB1sXaNYdd+k5fQOhtCNXYaWWigWlh4TmDpTeBKN0tpjgXDXEQhcg6d4F1Vo
         GDBbJLvYdBtt68yN9bAeUMtkWcoWHvAyZLzAk/XxdReec6OHm9EDcxsvTpXbS8XKlOi6
         dXrJbzHIAkoLU4eNFvj1coHGvcbZKpxrQyxnBZDvmQZ33R44vyNwPkFZMO5QJdvuCkJL
         65U3FLNUnUruXHxmVdpaJ9kVZnqU6QjKTRU/PMUhzVYwa4EAiPJP6E1Xl446zLEosOTG
         LBJ7KWhVE31Bmkn6Tkub/y8P2stmqZcBTxXXkhK+6CulYctQumlzN1zeabRRCTCGSX48
         SIQg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797947075; x=1798551875;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=EOe8gu7iOcwsuCmRbrUSuCTA0sIrkva34b1ZvqeEEVM=;
        b=gGT1Vf3/tC4jmbrFxVqPSXCaC+mOXSK64Og8drtjCmz5xhG6BXJMUlLrjwtzYlj5m0
         5reX9Go1ywhByFJBs1Qc7bviwicastnaJJ6RLnW2BM2KtlI8HFDbocvZGOtGwAbwgXht
         ldJk9D4l+pWC8g3eDQDWCBwdpOsFnnSng+LIg0OuIrDYbGDHkBAibwL4uxjOmv0twH1d
         g1VnXjZaOT/K/wU4iPAWOACdc9u5qWzg3MHskp4T6pW34FKE2q32VDrkYvqXpCy0g4we
         hl9V3iRp4yPXNsxusorV8myq6SyPiC84ZgC6GCSORHwZlcpHxDnb5uZqwoGxtvP8ZwDj
         Cfcg==
X-Forwarded-Encrypted: i=1; AL+hErFdA1VBkvqEUUg4SQc1YkVK+QULP1rNU3y7cDW7dR0paw6WHbrpxSZilIywWZRcWzIjyJGZF3KCRwFZD5HMC5rE@lists.infradead.org
X-Gm-Message-State: AB4q+uHF2vxPBrzJ6BYgmwOJbhevKA6iINh7Rm2UaUenNyg2CpcUpnT7
	JeozHOh7G84z/EfOGDPnGILnM8kCvISvxzjuGKeja7278HkI/Km5pAoR
X-Gm-Gg: AZFdTZdyL9XmkMx1RAKhl7LseJWwLV6aq5upY3EvBmYDuB1In07n5Cit5DGyD+CA8+q
	apwprz2vtBHt5Fbg9xy1u3qA5gs6syae8cXlqj8kzn5Uy+ZZS6I1EHPz4XizzOwm7ndKUXGxYdM
	YHoweGOStiQZsjUfnfMLxKnihGmHd2HQXCOxLJTuWCnjxw3ayX3vMzjgOFo4IhfdQd5FcIIYHA9
	fufAM4HeG/ZC4RR3HfGLfbrPqKEGgqm3Xetge1t/QVq/NATLrRGG3r97Qof9dRdgoZopOo9l9JH
	U49FDrLBV5p7U0oWlx71MJ6M1sbkmRMYYGkHlhSJDXCxcrDUG37aw36uv4qXDOOr2+zvx8cOas6
	cVazpSCa+OCQa6jQstXf39eMr3vfDtsRQF9mGjf2Qp/gP2d5Pr4F9qXZJ8akmeUTx3hEkeLxpbX
	SNMqazUDli9FS6VwIxKuhQbILoaiMrNJE65TI563dQiV8Jd0i9e2WEquVdSFbl15t/LYy+FY8AJ
	8s3P2Tqpn5oGkGvs8HIXsDCw5hMOqtZ+rn7nhR6JQdVQHEdCcbAJ2nlf2hQxa3euFwP27HNy1YR
	Qw1RcN0yiv9LJGuxe2KrAe+XsBxFU+zUBAJQhr9lxZEkirPAKexpRQ+4jBeVDtWjVcSqTbjUdnt
	xOW7gcuDZ0TmoQQ2bo21q
X-Received: by 2002:a05:600c:1d29:b0:4bd:cc48:2506 with SMTP id 5b1f17b1804b1-4bdcf8cc1f5mr35984535e9.15.1797947075522;
        Tue, 22 Dec 2026 05:44:35 -0800 (PST)
Received: from debian.tailb81abf.ts.net ([213.152.28.84])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4effa7a9f11sm4957654f8f.15.2026.12.22.05.44.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 05:44:35 -0800 (PST)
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
Subject: [PATCH v13 01/08] accel: rocket: Introduce per-SoC rocket_soc_data
Date: Tue, 22 Dec 2026 14:44:26 +0100
Message-Id: <20261222134433.120031-2-midgy971@gmail.com>
X-Mailer: git-send-email 2.39.5
In-Reply-To: <20261222134433.120031-1-midgy971@gmail.com>
References: <20261222134433.120031-1-midgy971@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261222_054437_634321_10BCC29D 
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


