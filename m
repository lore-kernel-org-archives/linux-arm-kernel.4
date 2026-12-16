Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 19A35606A320
	for <linux-arm-kernel@archiver.kernel.org>; Wed, 16 Dec 2026 16:13:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=NFKW47Dq
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=calJTzrri0pUYM8/syHBvgCc2f88VpiOzmBybcNRxKs=; b=NFKW47Dq/2QsVo
	Vo//vB3NoCpTK98hiZ5IgN/X0FbWcvsrYNdbf3BE99xXMp/KeNjqr9bHwvnn8VqJnvYj4nXuZJe3y
	1IB81tF3cbFg7x6aYCIqCdYPhImLk4ry+D6lLYtmI8JAX7jkSF5zr5kBaYMWXn0ReS9t/CojQDDzN
	/uDGdk0H4WqSRl/4V5CUaq0WEkXiOF9gR7zQ5Q0b1Sw3uLBvE5RMbxf46q4r4caZyn5KmjziIMcfG
	4CydDBOHi0xxAb4jsZ0qWM1FAcwHcGHHBJQ30LJt96snfuEvxwr7bTvf0ZDQWbvxSKi4F3dyAq3XM
	sp5bs5ta4NUqOmVmomVQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdrcv-0000000EKFQ-2c58;
	Wed, 16 Dec 2026 16:13:13 +0000
Received: from mail-wm1-f47.google.com ([209.85.128.47])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdrcn-0000000EKAd-2cp9
	for linux-arm-kernel@lists.infradead.org;
	Wed, 16 Dec 2026 16:13:08 +0000
Received: by mail-wm1-f47.google.com with SMTP id 5b1f17b1804b1-4bc2f602ac1so16180825e9.2
        for <linux-arm-kernel@lists.infradead.org>; Wed, 16 Dec 2026 08:13:05 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797437584; x=1798042384;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=calJTzrri0pUYM8/syHBvgCc2f88VpiOzmBybcNRxKs=;
        b=Iewi67exMRfB8hDi+xuIvaYrNCGXZPh8IUnVf+ypbLSpR5pcwPnDwSZf8+bxYKC80t
         VAHDWrZg/5I1L2sWHCM6s+4sKSpgiEvmH6F986+tC0eXER+K4hcBnB2SYu595DNP6xaJ
         +UuR1lnBBVmu+GjQMn8mVG13zt3QfDyzi8QWJShWdCngcYELHYEEVqWL2tQCZ+AfkrSC
         XOzPGcrFp/sdKoEoqxw1L2/M7N+7WA45BFnLDHs51RneUNDa50mlHcjE/L+qqadHfShU
         6nrwKB4HD09CGl2Ox7gKWPP+t9JJGj/whk1w7okLPpUpqsu9fSxar6HQHwMZpG9VPkfe
         +ypA==
X-Forwarded-Encrypted: i=1; AL+hErHm3dKqaR6w4/HTreABYZZ6qP14GYYXbjb+J7Vky+aDbFtOzo7jsiH6O0j1bW2Sbq9uS7Ls2x3QBRRCAesGbPQH@lists.infradead.org
X-Gm-Message-State: AB4q+uHbYPiITUlYQWbTGd5p4PK5Bgl+38dLNk+kHWkWzaaXlQvQSPgg
	sq3PoLYOzaOHZmUJFa7gp5jMw1tqLrFYL4KaQorGJf7GmimZNe83ZJWz
X-Gm-Gg: AZFdTZecjxlpxf5ulJiCN2sobgvMLjvmV+uP7WFKfFlmnEchDg+nMHrRdOKq0xwa7S/
	Bql0CJRRsyJJIu9Zs8TZxNwvToAO628UVkbgDx4GeKMnc4IY8kMtwTANZSuFrWcVcJKxF/kczgC
	FUEW4shfyKhGkJE/U8KX/Dvz1Y8Bvl/cfGsFWAAy221UlFLxQ6T5ObOdiuI1UevkcIqy/cIOqwB
	8HbXOHmgjoLcfM4+cf1+rHGnPl4wWg+NLkEtgYVPse6WHDMOOmvvmi+ECSQFin1wgyqyL6EF1Ax
	SmtIkbLP0tg3w+Zm1qeSnnUaZHMaqA3AQEnth/IE4SugqtY7r4e8Jew7QYO/E7jkQ6qi4cqztvm
	wNbob8pK3V6aLt++Thf2i2yqofE1TbawWY3WkWUvzQ+bjap6MUG8BATtgr77SNZYfi2Dh5tfRmK
	f36ZZrYR4u6+e7BbG4LKojl7Zy+dua2ZyN3vTO4B4iVWeMiD0G64JZD5bQ9LzV5cXXboEUc2ZN0
	Rl1bAn1T/Z163zipeE5ivZBy3KBf3nOeGHAdtkHPVAxexEMjR+LU/MIV/P+jZi13NIpUM71iuWE
	/MINovZSWQRv0OhLRiYIstZHrPzB+Gc5Bel8DVTjYMAz5TJFLLZx6InuTjy1ntHlVrdrieZ+BHN
	OL6obJyz8J4wWya56hI1K3227BcoM2YP2KnhmdPnsGacFhN2+6FLFpFhMTyBuNLMHg84=
X-Received: by 2002:a05:600c:4e50:b0:4a3:59c9:a754 with SMTP id 5b1f17b1804b1-4bd936b1cf3mr54540845e9.22.1797437583673;
        Wed, 16 Dec 2026 08:13:03 -0800 (PST)
Received: from threads.localdomain ([84.68.176.78])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd8968fc11sm146677675e9.0.2026.12.16.08.13.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 08:13:02 -0800 (PST)
From: Lucas Tanure <tanure@linux.com>
To: Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Neil Armstrong <neil.armstrong@linaro.org>,
	Kevin Hilman <khilman@baylibre.com>
Cc: Jerome Brunet <jbrunet@baylibre.com>,
	Martin Blumenstingl <martin.blumenstingl@googlemail.com>,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-amlogic@lists.infradead.org
Subject: [PATCH 2/3] soc: amlogic: clk-measure: enable the bus clock
Date: Wed, 16 Dec 2026 16:12:57 +0000
Message-ID: <20261216161258.1715473-3-tanure@linux.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216161258.1715473-1-tanure@linux.com>
References: <20261216161258.1715473-1-tanure@linux.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261216_081306_198013_87F71089 
X-CRM114-Status: GOOD (  13.25  )
X-Spam-Score: -1.0 (-)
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
X-Spam-Status: No, score=-18.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On the T7, nothing enables the clock measurer bus clock, so it is
turned off at the end of boot as an unused clock. After that, every
clock in debugfs reads 0 Hz. Enable the clock when the device tree
gives one.

Signed-off-by: Lucas Tanure <tanure@linux.com>
---
 drivers/soc/amlogic/meson-clk-measure.c | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/drivers/soc/amlogic/meson-clk-measure.c b/drivers/soc/amlogic/meson-clk-measure.c
index 645da75f3675..78d73006564b 100644
--- a/drivers/soc/amlogic/meson-clk-measure.c
+++ b/drivers/soc/amlogic/meson-clk-measure.c
@@ -7,6 +7,7 @@
 #include <linux/of_address.h>
 #include <linux/platform_device.h>
 #include <linux/bitfield.h>
+#include <linux/clk.h>
 #include <linux/err.h>
 #include <linux/seq_file.h>
 #include <linux/debugfs.h>
@@ -2000,6 +2001,7 @@ static int meson_msr_probe(struct platform_device *pdev)
 	struct dentry *root, *clks;
 	struct resource *res;
 	void __iomem *base;
+	struct clk *clk;
 	int i;
 
 	priv = devm_kzalloc_obj(&pdev->dev, struct meson_msr);
@@ -2026,6 +2028,11 @@ static int meson_msr_probe(struct platform_device *pdev)
 	if (IS_ERR(base))
 		return PTR_ERR(base);
 
+	clk = devm_clk_get_optional_enabled(&pdev->dev, NULL);
+	if (IS_ERR(clk))
+		return dev_err_probe(&pdev->dev, PTR_ERR(clk),
+				     "failed to get clock\n");
+
 	meson_clk_msr_regmap_config.max_register = resource_size(res) - 4;
 	priv->regmap = devm_regmap_init_mmio(&pdev->dev, base,
 					     &meson_clk_msr_regmap_config);
-- 
2.56.1


