Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D7102606A327
	for <linux-arm-kernel@archiver.kernel.org>; Sat, 12 Dec 2026 03:54:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=DNzxULcq;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Sv1dSPxd
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=nWX7L/vfq2Rytf3WSE6YN/dbqkwF6VmwKsZCDPEzGug=; b=DNzxULcqY6Obb/P3RupoGR3gfy
	Go6IU4K3QWfnhaBIrKwN2KrkIf4+vMi2mmrr0NfQK96wkmAPsqaeeoo7Heu9ZIFkGIYN0CcppQrJJ
	rul/F0vt9YnSs7OLt/eDi+s+Td2ucKlBVaaJqtWONT7nXxEeg78/OJt0h0WGODIn2jI6grbmdxjHC
	5CZYiugUMHnctTvqpuJMuyv6gxKbz5tLW0bCa2Mv2olueXUGemJ1httENcVMMYrLFR43m5DoTwcr5
	TVqmPuAOUdZsTP2TVBaOynha265EFJZGT6afg5pUFIZLU+Vk3hPaOwLqVpAIswimjxU89lDSb+Cbw
	tGg2TOzA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcECA-00000002RJy-2API;
	Sat, 12 Dec 2026 03:54:50 +0000
Received: from mail-pl1-x636.google.com ([2607:f8b0:4864:20::636])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcEC7-00000002RJ2-2AYY
	for linux-arm-kernel@lists.infradead.org;
	Sat, 12 Dec 2026 03:54:48 +0000
Received: by mail-pl1-x636.google.com with SMTP id d9443c01a7336-2f066274caeso10678375ad.2
        for <linux-arm-kernel@lists.infradead.org>; Fri, 11 Dec 2026 19:54:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797047687; x=1797652487; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=nWX7L/vfq2Rytf3WSE6YN/dbqkwF6VmwKsZCDPEzGug=;
        b=Sv1dSPxdN9tmH+p5ma8cnwQtTXQJRXPvy4haFvZp7NnYnGnPlKtCxQgx+sl6QrbrMh
         EqNEXVEYffeNCK8UQXTrn1yPN/7LBxIt3COFcA1uV0RkYkI5S7K9HG+YLQJa8Iy9q7ey
         qtz3BD5oKfnOV3nwWRpcTyTyKx5P1K/oDtqMdu5gBPsQ9YjAnfmAmbZyeKWswPwu9kcg
         JCpWe7fmD59pdHjTtQPAYzfx+pIKODMlAF+nAm7UF7UPLpXPIzSxxSQ2jmDNy2Rh3o0t
         hFogJ9mBLInJOTqR72gZvvG682OcWQNLFFfcukSF/ZewpkumY+SQAyBj7R34UfJw/8uj
         uE6w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797047687; x=1797652487;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=nWX7L/vfq2Rytf3WSE6YN/dbqkwF6VmwKsZCDPEzGug=;
        b=sXb8hPSknOg62ZJXM8cEQlQAerN7v2NkpQVjwFSIspcFR1B+/lspI4gy2ll1DjCH1h
         ETPMWWjJuLPaZ9FuC6/z91sNMppvQDWA8xH+1POF3t1mD69bdJollKTy22vEd7Cm7MgK
         iyPNbuH6oRxD4kbrzbpUYEVjOri6dyQolcqUcwzbIQFwNXs1xz6Dcb9OQ1j2HRWs/X9I
         boS/JoPOlZzao9DRsxODIvtPml42aIynvU53cEmusRcTUbTeDCogrZ0aYX0rdmid9Pq7
         KJ04Lr8zA4nOKoRwM+X5vDkj5L+Ca++GGNWHiczUMQdjws3k+taOZPIWjO21gO4iuFjy
         RG+Q==
X-Forwarded-Encrypted: i=1; AL+hErGp9HpuKGPEb+FJfxmPcRmgJVJIslmx9KSkF2REzA68z4CQ52ooXpVANr+VLPIW67TC37LQfg4VlKECux17sVWK@lists.infradead.org
X-Gm-Message-State: AB4q+uHBBSvpgTNhH9QN490SHUup5i690pvUxnu9K2OPo3R+i39eIZdg
	5cVbHtrjKmg43f2HvsAX/xLvr85yBwg18fG/5WY6Uc5/nP1TJScdBVLR
X-Gm-Gg: AZFdTZcNOH3IrlOmAkIdvGVGBi9/Y9g6LlzsLIS3mqyfmchr1C6tt4HBa3GRkjErsCr
	I52FhHNLQdkdl5jywIJQ27o7ainhO6G/lzU4JnS+Us7cMYqQlWpYbd0HLPkZGS+0QLMbTbbqr1/
	1OuBIk5ED17JqS9r5vJZUmE4HY1J0eI30R6PNGD1agH0c7lGGzq4B4DvWdNJjz5Cdys6BnxsXZs
	jFoC5MPFPxwbqlb9kwQr8+Bo8kdXPgWSnpmsPcjxd99SLuY2WoCQP6qKfHZ//n+oo93CZtetd5j
	c5xqjMNkEph8XZ5VvwKlyeaDZRLrW6Xz+In0fqNybat4ICiKihNB09fxEolgUQzAjqLchKjK9u5
	qrSSmGEhm7jYjM7Uo2j1bHkJqCwbYpCeZGeG/Sk6YXk2qKnszPhGpFTL0yj6P1gZzc7GoXi3Zvl
	8W9M3Fh//qG1ghnb8rNQv0nTPjmEN4eRv8KDL9KHwOpRgT8Pau/4RjM+CYL2DPEMKvQVqeBKjEm
	gtR1xgham24prIo6Y8AAnbyUFq1MMDQkUEp3I6O2rC2r12WwvLUaczPNWYLXF3FKdO8BxDEkOSW
	Xt53+aCZJprnZXdRQk0YcB796G181lxGYZH9zTtSA0w=
X-Received: by 2002:a17:902:7890:b0:2f3:fee2:53dc with SMTP id d9443c01a7336-2f47b7e94famr32008735ad.13.1797047686778;
        Fri, 11 Dec 2026 19:54:46 -0800 (PST)
Received: from localhost.localdomain ([114.203.237.180])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f47d9760e5sm30209655ad.12.2026.12.11.19.54.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 19:54:46 -0800 (PST)
From: Young-Jun Hong <nirvanahyj@gmail.com>
To: 
Cc: Young-Jun Hong <nirvanah@nirvanahyj.com>,
	Marek Szyprowski <m.szyprowski@samsung.com>,
	"Joerg Roedel (AMD)" <joro@8bytes.org>,
	Will Deacon <will@kernel.org>,
	Robin Murphy <robin.murphy@arm.com>,
	Krzysztof Kozlowski <krzk@kernel.org>,
	Peter Griffin <peter.griffin@linaro.org>,
	Alim Akhtar <alim.akhtar@samsung.com>,
	Joerg Roedel <jroedel@suse.de>,
	iommu@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org,
	linux-samsung-soc@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] iommu/exynos: Unmap freed LV2 tables in lv1set_section()
Date: Sat, 12 Dec 2026 12:54:35 +0900
Message-ID: <20261212035442.4048322-1-nirvanahyj@gmail.com>
X-Mailer: git-send-email 2.47.3
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261211_195447_560704_D1DABEC7 
X-CRM114-Status: GOOD (  13.92  )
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

From: Young-Jun Hong <nirvanah@nirvanahyj.com>

alloc_lv2entry() maps newly allocated LV2 tables with
dma_map_single(), and exynos_iommu_domain_free() unmaps them before
freeing the memory.

However, lv1set_section() can free an empty LV2 table when replacing it
with a 1 MiB section mapping, but does so without first calling
dma_unmap_single(). This leaves a stale DMA mapping behind.

The freed memory can later be reused for another LV2 table and mapped
again, resulting in duplicate DMA mapping state for the same address.
With CONFIG_DMA_API_DEBUG enabled, this shows up as warnings such as:

  device driver tries to sync DMA memory it has not allocated

On Exynos5422 this warning was repeatedly observed during GSC buffer
allocation tests. Tracing showed that the same LV2 table memory was
mapped, freed without unmapping in lv1set_section(), and then reused
for a different IOVA.

The current ARM dma-direct implementation does not perform cache
maintenance for DMA_TO_DEVICE unmaps, so no functional corruption was
observed. However, the missing dma_unmap_single() violates DMA API
lifetime rules and leaks DMA mapping state.

In GSC conversion tests, the warning count dropped from 240 to 0 after
adding the missing unmap. A debug kernel with DMA_API_DEBUG enabled
reported no DMA API errors, and the same test workload also completed
successfully on a production-configuration kernel.

Fix this by unmapping the LV2 table before freeing it.

The code and this changelog were generated with Claude Code (Anthropic),
a coding assistant; I designed the experiments, reviewed the generated
changes, and verified the results on hardware.

Fixes: 5e3435eb7e1d ("iommu/exynos: Remove ARM-specific cache flush interface")
Signed-off-by: Young-Jun Hong <nirvanah@nirvanahyj.com>
---
 drivers/iommu/exynos-iommu.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/drivers/iommu/exynos-iommu.c b/drivers/iommu/exynos-iommu.c
index 0bca3662fdc2..0d2e2a7986bb 100644
--- a/drivers/iommu/exynos-iommu.c
+++ b/drivers/iommu/exynos-iommu.c
@@ -1182,6 +1182,8 @@ static int lv1set_section(struct exynos_iommu_domain *domain,
 			return -EADDRINUSE;
 		}
 
+		dma_unmap_single(dma_dev, lv2table_base(sent), LV2TABLE_SIZE,
+				 DMA_TO_DEVICE);
 		kmem_cache_free(lv2table_kmem_cache, page_entry(sent, 0));
 		*pgcnt = 0;
 	}
-- 
2.47.3


