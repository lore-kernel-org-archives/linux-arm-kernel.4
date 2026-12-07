Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EECCE606A31F
	for <linux-arm-kernel@archiver.kernel.org>; Mon,  7 Dec 2026 01:47:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=MydZYgzX;
	dkim=pass (1024-bit key) header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=0G0/H8NP
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:CC:To:Subject:MIME-Version:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=V3tuIeXPO5TOpTtejCyz4AuvjK82T+t3XZBYDzYeEvY=; b=MydZYgzXJwetTa
	SPTs53mFCpHTbU1K+2j4PgGDsf4XIQ5w1isXZtrZKsARXNdnz9g43i2/wZuv8gASZQplQp9Ojy2LO
	zNGyu170h5mzfIqTShwIYIRFtmk75r2WCaRRGvjkHa5EKVr8O30UFwLh7XtVV7MH7TCH3IgEiuk0C
	DEiVRmFFWMdZFrcpTBr8kxV0+c2yhAABwkXfBujeWqz0iAbqd+RnPPVIZOFRWOLC9zw6yl5XwTSsU
	C9ujbz+aIzA0ECw8jRs1YCzSNlXPUn3XQz3kyjL66RaEVu5AZHDU85bXI+N587sEVKGdDFSgdZ3LY
	eq3jHX0cthyPQLA5L7vg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaNpL-00000004MBT-1DmW;
	Mon, 07 Dec 2026 01:47:39 +0000
Received: from [113.46.200.220] (helo=canpmsgout05.his.huawei.com)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaNpF-00000004MAR-2Tp4
	for linux-arm-kernel@lists.infradead.org;
	Mon, 07 Dec 2026 01:47:36 +0000
dkim-signature: v=1; a=rsa-sha256; d=huawei.com; s=dkim;
	c=relaxed/relaxed; q=dns/txt;
	h=From;
	bh=V3tuIeXPO5TOpTtejCyz4AuvjK82T+t3XZBYDzYeEvY=;
	b=0G0/H8NPpIr6bYmpxOymh79P2++KhoA7OUMijx2LpYtW+4Cccd8ikIynUP+/gMG5TGupZOPIx
	CG48FtO/JMl4VrpXb0ImZ7fJHFKu8ntWglhBSk04BnXR1q66BWHVAUkkn60vswtNq3+iGEytMCK
	PV1nh4AeIYEjZBFNQJxcBhA=
Received: from mail.maildlp.com (unknown [172.19.163.104])
	by canpmsgout05.his.huawei.com (SkyGuard) with ESMTPS id 4jjQ1d6dlXz12LD2;
	Mon,  7 Dec 2026 09:46:29 +0800 (CST)
Received: from kwepemk300003.china.huawei.com (unknown [7.202.195.93])
	by mail.maildlp.com (Postfix) with ESMTPS id 4AC5E4057F;
	Mon,  7 Dec 2026 09:47:11 +0800 (CST)
Received: from [10.174.177.243] (10.174.177.243) by
 kwepemk300003.china.huawei.com (7.202.195.93) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Mon, 7 Dec 2026 09:47:10 +0800
Message-ID: <bc41f99b-b52f-4ce9-9448-32cfb320abd5@huawei.com>
Date: Mon, 7 Dec 2026 09:47:08 +0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v4 06/18] hugetlb: Optimize bootmem folios that were not
 pre-HVOed
To: James Houghton <jthoughton@google.com>, Will Deacon <will@kernel.org>,
	Catalin Marinas <catalin.marinas@arm.com>, Muchun Song
	<muchun.song@linux.dev>, Oscar Salvador <osalvador@suse.de>, Andrew Morton
	<akpm@linux-foundation.org>
CC: Nikos Nikoleris <nikos.nikoleris@arm.com>, Linu Cherian
	<linu.cherian@arm.com>, Mark Rutland <mark.rutland@arm.com>, David
 Hildenbrand <david@kernel.org>, Ryan Roberts <ryan.roberts@arm.com>, Nanyong
 Sun <sunnanyong@huawei.com>, Yu Zhao <yuzhao@google.com>, Frank van der
 Linden <fvdl@google.com>, David Rientjes <rientjes@google.com>,
	<linux-kernel@vger.kernel.org>, <linux-arm-kernel@lists.infradead.org>,
	<linux-mm@kvack.org>
References: <20261201150801.2239894-1-jthoughton@google.com>
 <20261201150801.2239894-7-jthoughton@google.com>
Content-Language: en-US
From: Kefeng Wang <wangkefeng.wang@huawei.com>
In-Reply-To: <20261201150801.2239894-7-jthoughton@google.com>
Content-Type: text/plain; charset="UTF-8"; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: kwepems100002.china.huawei.com (7.221.188.206) To
 kwepemk300003.china.huawei.com (7.202.195.93)
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261206_174734_362619_53D181F7 
X-CRM114-Status: GOOD (  25.62  )
X-Spam-Score: -2.0 (--)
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
X-Spam-Status: No, score=-18.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 12/1/2026 11:07 PM, James Houghton wrote:
> Boot-time gigantic folios are expected to be pre-HVOed through the
> section-based vmemmap optimization, so the bulk optimization pass for
> bootmem folios was dropped.
> 
> However, arch_supports_vmemmap_remap() may not yet
> return true when bootmem folios are allocated (e.g. on arm64, where
> support depends on a system-wide CPU capability), while it does return
> true by the time the bootmem folios are gathered. Such architectures
> disable the section-based vmemmap optimization in their vmemmap
> population path (see section_vmemmap_optimization_disable()), so the
> folios are not pre-HVOed and would never be optimized.
> 
> Optimize such folios when gathering bootmem folios. Their tail struct
> pages have all been initialized by memmap_init_compound_page(),
> as they were not pre-HVOed. Pre-HVOed folios are skipped by
> vmemmap_should_optimize_folio().
> 
> Also restore the early return in hugetlb_vmemmap_optimize_folios() when
> no folio needs to be optimized, so that systems where all bootmem
> folios were optimized through the section-based optimization (or where
> HVO is disabled) do not take vmemmap_remap_rwsem for write and flush the
> TLB twice for nothing.
> 
> Signed-off-by: James Houghton <jthoughton@google.com>
> ---
>   mm/hugetlb.c         |  7 +++++++
>   mm/hugetlb_vmemmap.c | 15 ++++++++++++++-
>   2 files changed, 21 insertions(+), 1 deletion(-)
> 
> diff --git a/mm/hugetlb.c b/mm/hugetlb.c
> index 6a4af46ddded..54c1dd955a29 100644
> --- a/mm/hugetlb.c
> +++ b/mm/hugetlb.c
> @@ -3364,6 +3364,13 @@ static void __init prep_and_add_bootmem_folios(struct hstate *h,
>   	unsigned long flags;
>   	struct folio *folio, *tmp_f;
>   
> +	/*
> +	 * Some architectures do not support section-based vmemmap optimization,
> +	 * so their bootmem folios should be optimized here with folio-based
> +	 * optimization.
> +	 */
> +	hugetlb_vmemmap_optimize_folios(h, folio_list);

This could lead to NULL pointer dereference of hstate if folio_list is
empty, eg, without hugepages= or can't alloc bootmem huge page on some
node.

diff --git a/mm/hugetlb_vmemmap.c b/mm/hugetlb_vmemmap.c
index 08e278c398b3..acd82aa7a702 100644
--- a/mm/hugetlb_vmemmap.c
+++ b/mm/hugetlb_vmemmap.c
@@ -639,10 +639,10 @@ void hugetlb_vmemmap_optimize_folios(struct hstate 
*h, struct list_head *folio_l
         if (!READ_ONCE(vmemmap_optimize_enabled))
                 return;

-       if (!hugetlb_vmemmap_optimizable(h))
+       if (list_empty(folio_list))
                 return;

-       if (list_empty(folio_list))
+       if (!hugetlb_vmemmap_optimizable(h))
                 return;

         down_write(&vmemmap_remap_rwsem);




> +
>   	list_for_each_entry_safe(folio, tmp_f, folio_list, lru) {
>   		/* Subdivide locks to achieve better parallel performance */
>   		spin_lock_irqsave(&hugetlb_lock, flags);
> diff --git a/mm/hugetlb_vmemmap.c b/mm/hugetlb_vmemmap.c
> index 8ec80f450123..df145776aa6b 100644
> --- a/mm/hugetlb_vmemmap.c
> +++ b/mm/hugetlb_vmemmap.c
> @@ -610,6 +610,7 @@ static int hugetlb_vmemmap_pteify_folio(const struct hstate *h, struct folio *fo
>   void hugetlb_vmemmap_optimize_folios(struct hstate *h, struct list_head *folio_list)
>   {
>   	struct folio *folio;
> +	unsigned long nr_to_optimize = 0;
>   	LIST_HEAD(vmemmap_pages);
>   	unsigned long flags = VMEMMAP_DEFER_TLB_FLUSH;
>   
> @@ -618,7 +619,14 @@ void hugetlb_vmemmap_optimize_folios(struct hstate *h, struct list_head *folio_l
>   
>   	down_write(&vmemmap_remap_rwsem);
>   	list_for_each_entry(folio, folio_list, lru) {
> -		int ret = hugetlb_vmemmap_pteify_folio(h, folio, flags);
> +		int ret;
> +
> +		if (!vmemmap_should_optimize_folio(h, folio))
> +			continue;
> +
> +		nr_to_optimize++;
> +
> +		ret = hugetlb_vmemmap_pteify_folio(h, folio, flags);
>   
>   		/*
>   		 * Splitting the PMD requires allocating a page, thus let's fail
> @@ -630,6 +638,11 @@ void hugetlb_vmemmap_optimize_folios(struct hstate *h, struct list_head *folio_l
>   			break;
>   	}
>   
> +	if (!nr_to_optimize) {
> +		up_write(&vmemmap_remap_rwsem);
> +		return;
> +	}
> +
>   	flush_tlb_all();
>   	downgrade_write(&vmemmap_remap_rwsem);
>   


