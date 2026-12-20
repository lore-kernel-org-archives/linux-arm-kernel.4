Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 92CBD606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Sun, 20 Dec 2026 23:15:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=UK/+Q/Hf;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SGRPvL71
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-Id:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=EOe8gu7iOcwsuCmRbrUSuCTA0sIrkva34b1ZvqeEEVM=; b=UK/+Q/HfZo5J6z
	r10Vm5piDpC688OPJlvNUn/dotgZNI4+XtzUcIq3+R2xw3Se89HXjVx+3cnd13ePBDzqa9zYw/LzQ
	TQfuEPjctpBTI4bpqrZOppl33GjnZISY0v8EcTJglNvZp2VSQGmjVNQDkN8d4g+dkkk7BHDFR3XoQ
	jR5bCwkcJB+O0IW20kVprbfY15etsX1IBF/gOzVyq8pza8F4UUWIi8NOO2GXON8+lbPLctwM6BAi7
	WdUu5CQxhhLMNPOLrRX1WTQ++kR5CLZrhYTGf6zIBE2lHytKaxXe4szJ7SYJjQWrwiNE4Ha7C+We9
	PeN8xtzP4hDmLGiFmNyg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfQ7w-00000006tg4-1S89;
	Sun, 20 Dec 2026 23:15:40 +0000
Received: from mail-wm1-x32b.google.com ([2a00:1450:4864:20::32b])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfQ5b-00000006sNl-39oY
	for linux-arm-kernel@lists.infradead.org;
	Sun, 20 Dec 2026 23:13:18 +0000
Received: by mail-wm1-x32b.google.com with SMTP id 5b1f17b1804b1-4bdb779be7fso5179905e9.1
        for <linux-arm-kernel@lists.infradead.org>; Sun, 20 Dec 2026 15:13:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797808394; x=1798413194; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=EOe8gu7iOcwsuCmRbrUSuCTA0sIrkva34b1ZvqeEEVM=;
        b=SGRPvL71tLVxjHxlJtnmnPGfgKkOXaYmB5y2oRzj3fs4Yr6wEAxrVQTTtPOJHnpire
         JCgrPlvaXLAKIKA/WB6cNeSCiNfMfOHGvBot5rfPHUZ5QvMPb2teLp1AkyqSKk6Rd6eu
         gbGfzhEcsuwtNqCYBN6W0sqfbyOUnbL1DuQhWNp2SokNn0weF5gzQrxJUzwgFnG2mBn7
         BJCkagd5w8HnB/sd67yQe4er4Q4nnZSJxFZgZjBb1W8HEkHN0bHtuTL18nev0H/mVm6P
         nPXkOXcdLnsVAQyZuGx0LaHDUUtnTdS2w5iBpedywgAi4lAQut8rBLqwmojZGCMgvDnZ
         fAkw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797808394; x=1798413194;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=EOe8gu7iOcwsuCmRbrUSuCTA0sIrkva34b1ZvqeEEVM=;
        b=etJDPJMXXuVZq1GSUusxDdA+QaRMpj6WampImBHEr70CQzdEBr4SWxl+kJxKS/BsuV
         lbUhQ64xuMtx9BQ/jpQsFHYh74MzetlR9GKHWpQtIaq3IHf3tlNf2hprFDu8F84gs0gv
         Uj8mOx+vxUnAktrJ1ZLBy8lFn2s0/WYxQ95sp2Qw7AldvngfWPc5TxouZx9t/mXyzSEK
         4qYJvmsHe1gFYiciR0fPvBoF72331Uicdj9Ejt7eUbwBnJrQw1L6p98mZEikWVfzXi8w
         MX3evXjN6LHv6wnkJwOMzx/2cTxEsP7X78TNcAsd9nI4sHbLHP1BEA/Nmo9qq1HBANps
         QfsQ==
X-Forwarded-Encrypted: i=1; AL+hErGReH6mjgPGEvJ1rn+ZTuyk8VU9QH7l88s1WKK1HxPf9QkD1N3Ntl1To5KBEuRn0OOBmdiF/96aparThAECIZKb@lists.infradead.org
X-Gm-Message-State: AB4q+uGvzJwfiFwkTzxIeFeZulBJ4tOGJUGfHRg5HGpmKUTEeTwfltRT
	8UZNoJ/eTOLqHXF+s5xnnjZwnyINyVYYIeqRl5x7k2ilWyByYrFgVlew
X-Gm-Gg: AZFdTZec4YSXceyIU+qSe2hCJHSk6E7dh3Dh3SQ4jmAsEnspeL9pVBQh+maqjespEz+
	YwXNGpKYLeSfMrfe7Q20epsEbesDjfYuonFGYVDzjdBkQzxCUcKTCAwNhTQxkt1PsoxGS7WMYZF
	5YuG2hI9EbLYdffcfz5WUMSJi8GzG059XW58kC5KDyM7cx3r9PwjKoP2Iq8/m43KYfH0LNctK3r
	0ZWhk070sj8GrhCGQQW5x6azedsVlg/OnCI2p3ngYB7X/lfTBmLq6U1fl9TmUGen0cGhhwS0CiH
	HO5Zg1ToAsyC0Rh4gKlk5Wt+jo0k/UY7FqOWmtC233aqAQg1VRcBBnHmmgqC3H7BCtLbtx0Q2Ob
	4ivRViMY9lXoKxx+Ao56Z4GEcFFKFgCqEN0v0479G4qMCsYjxu5r5hhDQkGT9XEf670aRMTPg7u
	KnX3OVli/wEl0fFAS6VFkAGdDglikGMghvUG32zMJngrPU9HApjS5ObWYzuEFTcjaCZpAR65rSE
	6418LimrwC8oQ4T2lHBm+4056mtnbffMI8ddKVFm2+N+/7wWhp+ZpnStC8LCp2QyjrmAF/veNOV
	aOMIiy/UmN6cdUWC+D7Ql0RPTRJgbRqTZkCWFsEVVf/t01zVgDYbiN1SzlQxBJ2VSEJu2hYAuhp
	/Q+aXMcr1LlRIBhqbYDihQ0ou
X-Received: by 2002:a05:600c:6212:b0:4bd:a1a5:ec5e with SMTP id 5b1f17b1804b1-4bdb2571d42mr82470225e9.29.1797808393720;
        Sun, 20 Dec 2026 15:13:13 -0800 (PST)
Received: from debian.tailb81abf.ts.net ([2a01:e0a:104a:4d80:14c0:9448:1c38:77df])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eee238c2f9sm13629084f8f.57.2026.12.20.15.13.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 15:13:13 -0800 (PST)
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
Subject: [PATCH v9 05/13] accel: rocket: Introduce per-SoC rocket_soc_data
Date: Mon, 21 Dec 2026 00:13:00 +0100
Message-Id: <20261220231308.40951-6-midgy971@gmail.com>
X-Mailer: git-send-email 2.39.5
In-Reply-To: <20261220231308.40951-1-midgy971@gmail.com>
References: <20261217001735.3242899-1-midgy971@gmail.com>
 <20261220231308.40951-1-midgy971@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261220_151315_817552_55BF8AA9 
X-CRM114-Status: GOOD (  16.26  )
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


