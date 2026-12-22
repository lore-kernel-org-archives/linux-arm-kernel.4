Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 97AD9606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Tue, 22 Dec 2026 05:08:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=odqDoJYY;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jZ5zzlw/
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=wnxGha+qENb6uHrSpLeI+Tm+bq7LzjwxhSX6lReHLUQ=; b=odqDoJYYrBe6XWt65rO5f0p89v
	UVpp/0JEbPESl7mdiUVVeF50wj3mwPQrcXRvAGHJmQ+CKvhLZoUVNE89SSVRasc93Wi/OFotn16ef
	ZYiG5vF6eRrfnBN+RLCo/wqbLKCjvOq27LkflxNd0tjuZBDIBL1eBRJZdAL9u1dJp6ilqXciTUYAe
	LAbnvrMzlfxf6LJbWl4Sfs/xL1txAtPir2IuUPmeu32S36XpYxlZ6cLiV2bmNJvY42sEQz9wVR/Vm
	vYJ2DIWhqnhTd1XLl0eL1/ltr7yOqE2ZNyek2/aRzIGIEEYl95zKPNtpnvjkKIxmCxGnxb36pmJv3
	kmJ0gh1Q==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfs6i-00000009jAw-1XV0;
	Tue, 22 Dec 2026 05:08:16 +0000
Received: from mail-pl1-x62c.google.com ([2607:f8b0:4864:20::62c])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfs6f-00000009j9k-00nc
	for linux-arm-kernel@lists.infradead.org;
	Tue, 22 Dec 2026 05:08:14 +0000
Received: by mail-pl1-x62c.google.com with SMTP id d9443c01a7336-2f59c999af7so3429295ad.2
        for <linux-arm-kernel@lists.infradead.org>; Mon, 21 Dec 2026 21:08:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797916092; x=1798520892; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=wnxGha+qENb6uHrSpLeI+Tm+bq7LzjwxhSX6lReHLUQ=;
        b=jZ5zzlw/BXxlzR4hJZJ3TPr/yOiN+4JQkjZwotYXifnVOlaUL6KLbKJPHBQsg2Cym1
         +yY0Zq3kn8CPgZoX+tQD0K+e+sXQL1CoQ0d6IFzoeAQBLrVBbShlDRmpIHgCJRBNLncB
         0QZ1CYQYyqahqsOMDVTfG9R88jtFd8bwO4Zlw5hPPbDCOEj1Fm/3mM6O7eBeK0qosBSp
         TTs8b6nEzHJAVtO/npWBxorDJj+8qGiklu75OgxYp6L2GPyjif7Jn3MFeon+WCV4WjdF
         ed3XOYlX0cC7qe2OhvH1RXzx2kOV/DyoUtk3yLtO2iTJ5UIJJoC+ZRqcVlDfQ93iDsYU
         Vs2w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797916092; x=1798520892;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=wnxGha+qENb6uHrSpLeI+Tm+bq7LzjwxhSX6lReHLUQ=;
        b=eg+1KODaBvwfxCmpFC60h8SBJvKo8GFsoHaIFpEmzyRKi7GpIafdg8qXh4KfoeCD2P
         2FanlRenC03J47nIxV0UO+RqRBZ37eh9IW94xH4gghutgUmTq/FSRGpU7MMZLeeii2By
         H9pfh0jl0WE4nEU0hnULCiEo3H8hLtBYp3U+dDU0JvmFKSS72b9nllVgD+ZRmCjhs/85
         KJ8Bt0WtARsQGPRGNuTxabsnYIUrto7qdyHu8PDbejZL0IRkSEkSQmPcu9uptMGvW01L
         Hb6/oV2kygRaFr32zsYHsiGfbqoSRTaSFOLZOAmIemaLJpcTgNBPdMxGizktG6xRbid6
         W++Q==
X-Forwarded-Encrypted: i=1; AL+hErEsRsG84ZmklaunmqVTptYj+VDxTgXONk5sPkv17nGiBRMl5Z9FQxW1RjBeDCCXJcB+QuH8z9v01oncXlYT1sEl@lists.infradead.org
X-Gm-Message-State: AB4q+uElnOegIAu1HWLSEKgT3iRjCumvu5kc9zOCNsTi3CoLBTU3Yqdp
	PWoF2nAHFf+jHR+lkyFONbRrHrHN4R0w+rzjguVOQURnx6W96dtky7MY
X-Gm-Gg: AZFdTZfLYsoRuE7nulbC7EDRPGQfaJh470I71yb1G6u8xXoavAxnmiqxvZ7w6B0K1ZL
	TjerGuNCuJ+Ei8+yByWRuG9rOf+HH/eUO+2OMKDX78OyYQ8uI3yqa4VFrn0bGdIThvTKkJi00M/
	yzK/plvGaCr/6nLM1Ttr9Qu2P+1mApX3An5nf9ruHm0T8PVMvy/7I1kYqT4YMAIfK8wb9NDY7D/
	7b6VOZwG+jdNWZp5k7f+vfj/tijl9zNbZWaM4EZ83gn5JOOxTNsz8GLHojpMstu0vKLkXPMQRUL
	zALOQBIkIdJKi6nq1PdESJOenwlpl9Tw+eoywzqUAJy3rA/947U4CNT/ezDKdFx8B0qJxs4gNhH
	nxwMst0N3Y4BHza0o+5o+BqvC9quCVT7U2bfsFpm53P1v7AgGsUmms6XGxIPSDULxS8hUbtoFry
	snPRrkCk0t988agN8HNUaggRUGx1QQFXPhA6+d3mXiw9/7Wr/LfpiFvLA78bqzw+ZSclUj9H0m3
	WaOjogrvAipdQ+R7uNg+MDLfDp5WrFa2y5gK4W03HI8iQLTmwIw/B9Cdo9Jg2ejGbSeXdb1McWi
	WlQc6ukVOixDg1+ql8ePme2IP7HK2zC10zq/066WbHttraHlI6KS29IXvIvQiLLrceoGDUbAiBb
	u9JCICtO7EHaNQWXcGDO7Ak1yqvmxRJB6McQ5Ukl470obF6Deu5xg9jP91ANh39CxEVP5FletoG
	b5A9tgqJ2n2gM=
X-Received: by 2002:a17:902:fda3:b0:2e9:5ed2:c3a3 with SMTP id d9443c01a7336-2f772334770mr7575115ad.37.1797916091665;
        Mon, 21 Dec 2026 21:08:11 -0800 (PST)
Received: from phuc-desktop.. ([183.91.15.56])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f74abc8134sm27892765ad.35.2026.12.21.21.08.09
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 21:08:11 -0800 (PST)
From: phucduc.bui@gmail.com
To: Mark Brown <broonie@kernel.org>,
	Heiko Stuebner <heiko@sntech.de>,
	linux-rockchip@lists.infradead.org
Cc: Liam Girdwood <lgirdwood@gmail.com>,
	Jaroslav Kysela <perex@perex.cz>,
	Takashi Iwai <tiwai@suse.com>,
	linux-sound@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	bui duc phuc <phucduc.bui@gmail.com>
Subject: [PATCH] ASoC: rockchip: rockchip_pdm: Gate hclk while runtime suspended
Date: Tue, 22 Dec 2026 12:07:55 +0700
Message-ID: <20261222050755.42282-1-phucduc.bui@gmail.com>
X-Mailer: git-send-email 2.43.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261221_210813_049373_777317C9 
X-CRM114-Status: GOOD (  11.74  )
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
X-Spam-Status: No, score=-16.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: bui duc phuc <phucduc.bui@gmail.com>

hclk is acquired with devm_clk_get_enabled(), so it stays enabled until
the driver is unbound, even while the device is runtime suspended. This
wastes power.

Use devm_regmap_init_mmio_clk() to enable hclk only during register
accesses, allowing runtime PM to disable it while the device is idle.

Signed-off-by: bui duc phuc <phucduc.bui@gmail.com>
---

Compile-tested only.

I also considered managing hclk entirely through runtime PM, with the
regmap in cache-only mode while suspended. That is a larger change which
I can't validate without a board, so I went with the smaller one here.

 sound/soc/rockchip/rockchip_pdm.c | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/sound/soc/rockchip/rockchip_pdm.c b/sound/soc/rockchip/rockchip_pdm.c
index e60cd99a7905..ad9fd2fa5ac6 100644
--- a/sound/soc/rockchip/rockchip_pdm.c
+++ b/sound/soc/rockchip/rockchip_pdm.c
@@ -601,8 +601,8 @@ static int rockchip_pdm_probe(struct platform_device *pdev)
 	if (IS_ERR(regs))
 		return PTR_ERR(regs);
 
-	pdm->regmap = devm_regmap_init_mmio(&pdev->dev, regs,
-					    &rockchip_pdm_regmap_config);
+	pdm->regmap = devm_regmap_init_mmio_clk(&pdev->dev, "pdm_hclk", regs,
+						&rockchip_pdm_regmap_config);
 	if (IS_ERR(pdm->regmap))
 		return PTR_ERR(pdm->regmap);
 
@@ -617,7 +617,7 @@ static int rockchip_pdm_probe(struct platform_device *pdev)
 	if (IS_ERR(pdm->clk))
 		return PTR_ERR(pdm->clk);
 
-	pdm->hclk = devm_clk_get_enabled(&pdev->dev, "pdm_hclk");
+	pdm->hclk = devm_clk_get(&pdev->dev, "pdm_hclk");
 	if (IS_ERR(pdm->hclk))
 		return PTR_ERR(pdm->hclk);
 
-- 
2.43.0


