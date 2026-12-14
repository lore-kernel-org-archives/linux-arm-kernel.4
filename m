Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 54947606A329
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 14 Dec 2026 08:43:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=L1ndDQGi;
	dkim=pass (1024-bit key) header.d=samsung.com header.i=@samsung.com header.a=rsa-sha256 header.s=mail20170921 header.b=b7yQC0Gn
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:References:Content-Type:
	Content-Transfer-Encoding:In-Reply-To:From:Cc:To:Subject:MIME-Version:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=eWtcGJBPwYrkazrhI6vbX8hLe0B/EwKrC6LzZe5b9Gk=; b=L1ndDQGiBuuMNF
	N/5+O+PGRpNf/g0RlrTwN0RsCl+yWwZmiV/7Jc/h4ooz29QG6KurWoVV+gTkSbXcyXwAHUYDgDglj
	Q49RylkN7HyxKyvwy2+7hn+cYG0pOPVA0DkDLwDg5Hbf4WRYnLRynt59f6zkcRUoiCzXsnmAEkwaQ
	apKXPjY3YOvZ++PWmFAuWyzYIYmQPdbsKolOola0P2xoZCuO6v2acnp8HfIFRN2cOFQk5k5zhrlvQ
	+fH+g98MLBGosXKL+N5k3Bu4/rf2LSdCBCe/fsG2AIXgPTQLWDPhkfk0jZPL5NnZRD1kBUeG7B/CU
	Q1gcv+RtztiSDGUrFbsw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd1en-00000006kiF-0wgi;
	Mon, 14 Dec 2026 08:43:41 +0000
Received: from mailout2.w1.samsung.com ([210.118.77.12])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd1eZ-00000006kch-3Y9B
	for linux-arm-kernel@lists.infradead.org;
	Mon, 14 Dec 2026 08:43:40 +0000
Received: from eucas1p1.samsung.com (unknown [182.198.249.206])
	by mailout2.w1.samsung.com (KnoxPortal) with ESMTP id 20261214084324euoutp02257f67d39210585089b0f69229610a9e~xEkLn1Qt10932909329euoutp02C
	for <linux-arm-kernel@lists.infradead.org>; Mon, 14 Dec 2026 08:43:24 +0000 (GMT)
DKIM-Filter: OpenDKIM Filter v2.11.0 mailout2.w1.samsung.com 20261214084324euoutp02257f67d39210585089b0f69229610a9e~xEkLn1Qt10932909329euoutp02C
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=samsung.com;
	s=mail20170921; t=1797237804;
	bh=eWtcGJBPwYrkazrhI6vbX8hLe0B/EwKrC6LzZe5b9Gk=;
	h=Date:Subject:To:Cc:From:In-Reply-To:References:From;
	b=b7yQC0GnLu0h14+EBwRDbmnkIrJ19fszFGHFSOtNIU9gXOM2HDvPGoipSveEbZNiL
	 vyBDVZM1bMvdl+9oKiI0kXlhhWfrz2lX45B61HjZaXLqeG6AZVhPmgGqkChzRinmKd
	 63jg0LhBoS0cgg5slDKFmNuTWLoeAgFLuxXdQrjk=
Received: from eusmtip2.samsung.com (unknown [203.254.199.222]) by
	eucas1p1.samsung.com (KnoxPortal) with ESMTPA id
	20261214084324eucas1p1bc5b3b2bce3ab445b08ee7215bcc8ab0~xEkLVxF-02424324243eucas1p1L;
	Mon, 14 Dec 2026 08:43:24 +0000 (GMT)
Received: from [106.210.134.192] (unknown [106.210.134.192]) by
	eusmtip2.samsung.com (KnoxPortal) with ESMTPA id
	20261214084323eusmtip2214ffa76caaf92e17e9fa74d69df797b~xEkKTHR_C2944929449eusmtip2L;
	Mon, 14 Dec 2026 08:43:23 +0000 (GMT)
Message-ID: <761d8c4f-0d15-4a32-94a9-cb498d8b0737@samsung.com>
Date: Mon, 14 Dec 2026 09:43:23 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Betterbird (Windows)
Subject: Re: [PATCH] iommu/exynos: Unmap freed LV2 tables in
 lv1set_section()
To: Young-Jun Hong <nirvanahyj@gmail.com>
Cc: Young-Jun Hong <nirvanah@nirvanahyj.com>, "Joerg Roedel (AMD)"
	<joro@8bytes.org>, Will Deacon <will@kernel.org>, Robin Murphy
	<robin.murphy@arm.com>, Krzysztof Kozlowski <krzk@kernel.org>, Peter Griffin
	<peter.griffin@linaro.org>, Alim Akhtar <alim.akhtar@samsung.com>, Joerg
	Roedel <jroedel@suse.de>, iommu@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org, linux-samsung-soc@vger.kernel.org,
	linux-kernel@vger.kernel.org
Content-Language: en-US
From: Marek Szyprowski <m.szyprowski@samsung.com>
In-Reply-To: <20261212035442.4048322-1-nirvanahyj@gmail.com>
Content-Transfer-Encoding: 7bit
X-CMS-MailID: 20261214084324eucas1p1bc5b3b2bce3ab445b08ee7215bcc8ab0
X-Msg-Generator: CA
Content-Type: text/plain; charset="utf-8"
X-RootMTR: 20261212035453eucas1p17364a56ccc0bf169c4fd00cd5cc7ac80
X-EPHeader: CA
X-CMS-RootMailID: 20261212035453eucas1p17364a56ccc0bf169c4fd00cd5cc7ac80
References: <CGME20261212035453eucas1p17364a56ccc0bf169c4fd00cd5cc7ac80@eucas1p1.samsung.com>
	<20261212035442.4048322-1-nirvanahyj@gmail.com>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261214_004328_203000_3567BCE9 
X-CRM114-Status: GOOD (  24.13  )
X-Spam-Score: -4.4 (----)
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
X-Spam-Status: No, score=-17.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12.12.2026 04:54, Young-Jun Hong wrote:
> From: Young-Jun Hong <nirvanah@nirvanahyj.com>
>
> alloc_lv2entry() maps newly allocated LV2 tables with
> dma_map_single(), and exynos_iommu_domain_free() unmaps them before
> freeing the memory.
>
> However, lv1set_section() can free an empty LV2 table when replacing it
> with a 1 MiB section mapping, but does so without first calling
> dma_unmap_single(). This leaves a stale DMA mapping behind.
>
> The freed memory can later be reused for another LV2 table and mapped
> again, resulting in duplicate DMA mapping state for the same address.
> With CONFIG_DMA_API_DEBUG enabled, this shows up as warnings such as:
>
>   device driver tries to sync DMA memory it has not allocated
>
> On Exynos5422 this warning was repeatedly observed during GSC buffer
> allocation tests. Tracing showed that the same LV2 table memory was
> mapped, freed without unmapping in lv1set_section(), and then reused
> for a different IOVA.
>
> The current ARM dma-direct implementation does not perform cache
> maintenance for DMA_TO_DEVICE unmaps, so no functional corruption was
> observed. However, the missing dma_unmap_single() violates DMA API
> lifetime rules and leaks DMA mapping state.
>
> In GSC conversion tests, the warning count dropped from 240 to 0 after
> adding the missing unmap. A debug kernel with DMA_API_DEBUG enabled
> reported no DMA API errors, and the same test workload also completed
> successfully on a production-configuration kernel.
>
> Fix this by unmapping the LV2 table before freeing it.
>
> The code and this changelog were generated with Claude Code (Anthropic),
> a coding assistant; I designed the experiments, reviewed the generated
> changes, and verified the results on hardware.
>
> Fixes: 5e3435eb7e1d ("iommu/exynos: Remove ARM-specific cache flush interface")
> Signed-off-by: Young-Jun Hong <nirvanah@nirvanahyj.com>

Reviewed-by: Marek Szyprowski <m.szyprowski@samsung.com>


> ---
>  drivers/iommu/exynos-iommu.c | 2 ++
>  1 file changed, 2 insertions(+)
>
> diff --git a/drivers/iommu/exynos-iommu.c b/drivers/iommu/exynos-iommu.c
> index 0bca3662fdc2..0d2e2a7986bb 100644
> --- a/drivers/iommu/exynos-iommu.c
> +++ b/drivers/iommu/exynos-iommu.c
> @@ -1182,6 +1182,8 @@ static int lv1set_section(struct exynos_iommu_domain *domain,
>  			return -EADDRINUSE;
>  		}
>  
> +		dma_unmap_single(dma_dev, lv2table_base(sent), LV2TABLE_SIZE,
> +				 DMA_TO_DEVICE);
>  		kmem_cache_free(lv2table_kmem_cache, page_entry(sent, 0));
>  		*pgcnt = 0;
>  	}

Best regards
-- 
Marek Szyprowski, PhD
Samsung R&D Institute Poland


