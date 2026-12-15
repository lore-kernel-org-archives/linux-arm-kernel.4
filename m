Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A46E4606A322
	for <linux-arm-kernel@archiver.kernel.org>; Tue, 15 Dec 2026 12:17:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=kcP9A3nF;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=QmahzzLU
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=kDYqX0grEwV+mzaJHybJxWtd1zmrzb5+zR7GeEC6ryg=; b=kcP9A3nFCqk9IN
	V6vMbk1bmnNwC55MnSE5J95RE7Qez+yOd9vHLZhKIx4W6TqqKiYYwpDR9sW7hWeavg7OX3L2Pe1ua
	p1F5E5T0gpBI2cyspg3eIs3c165wdb4w8b1EqThsdj564ipDl64WcnPOX60/f0g83cVEB55vk9UaE
	OTWJ7Frr3F7unL+e8mhTGyDGL9QJcR2UqnWvn373F4JRJU0fZ/024h8SW/bKCBOXdSJdHhdr9Cljk
	gIaT+PWez7Isrvr7/1UHKxBr+gOxlC7nr24JfWkixvPVnDNOqz2NQJ9gATMbrJdErT8Lj+9c1KDkF
	fn9CkrYDDLuj7duoKgNg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdRTD-0000000AS0w-2VNt;
	Tue, 15 Dec 2026 12:17:27 +0000
Received: from foss.arm.com ([217.140.110.172])
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdRTC-0000000AS00-0BMC
	for linux-arm-kernel@lists.infradead.org;
	Tue, 15 Dec 2026 12:17:27 +0000
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id AE550497;
	Tue, 15 Dec 2026 04:17:22 -0800 (PST)
Received: from [10.164.19.72] (unknown [10.164.19.72])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id 83F0D3F86F;
	Tue, 15 Dec 2026 04:17:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1797337045; bh=RhVbq/AH2vIsTV7mkhy1Qu9OSVztljBBEt8ky5w0a7g=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:From;
	b=QmahzzLUnSGInfFFPOdcvIm6A30QVVtKWPfINM6bFuniFm316XhY3u1EPeX0YlIey
	 b1TKvEII0bFWKlv2xyaHko8gawDx+igALf1ocrt7A9R6UZxhrDisWEa9L7+904idcc
	 AGvimoVNJNu+RbQMDzHgUuaiUBJC9wMMzWEC/4lQ=
Message-ID: <1a52cbcb-38db-4776-aa15-2ed8db3c61d3@arm.com>
Date: Tue, 15 Dec 2026 17:47:17 +0530
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 1/2] mm/memory: Use a level-agnostic TLB flush for arm64
 CoW faults
To: "David Hildenbrand (Arm)" <david@kernel.org>,
 Ryan Roberts <ryan.roberts@arm.com>, Linu Cherian <linu.cherian@arm.com>,
 Andrew Morton <akpm@linux-foundation.org>
Cc: Catalin Marinas <catalin.marinas@arm.com>, Will Deacon <will@kernel.org>,
 Mark Rutland <mark.rutland@arm.com>, Kevin Brodsky <kevin.brodsky@arm.com>,
 Vlastimil Babka <vbabka@kernel.org>, "Liam R. Howlett" <liam@infradead.org>,
 Mike Rapoport <rppt@kernel.org>, Michal Hocko <mhocko@suse.com>,
 "Jose A. Perez de Azpillaga" <azpijr@gmail.com>, Zi Yan <ziy@nvidia.com>,
 =?UTF-8?Q?Cenk_Y=C4=B1lmaz?= <cenk@deepfinresearch.com>, linux-mm@kvack.org,
 linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org,
 stable@vger.kernel.org
References: <20261215065636.3559103-1-linu.cherian@arm.com>
 <20261215065636.3559103-2-linu.cherian@arm.com>
 <44a3bfde-8269-4479-9789-78a4754e180d@arm.com>
 <eb7e1ff8-c9e1-44c7-87e3-976ecbe333f1@arm.com>
 <0e35f308-31e0-47fc-b2d2-45601d46209f@kernel.org>
Content-Language: en-US
From: Dev Jain <dev.jain@arm.com>
In-Reply-To: <0e35f308-31e0-47fc-b2d2-45601d46209f@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261215_041726_166997_DF0EE7C7 
X-CRM114-Status: GOOD (  18.15  )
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
X-Spam-Status: No, score=-9.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 15/12/26 5:41 pm, David Hildenbrand (Arm) wrote:
> On 12/15/26 11:07, Dev Jain wrote:
>>
>>
>> On 15/12/26 1:42 pm, Ryan Roberts wrote:
>>> On 15/12/2026 06:56, Linu Cherian wrote:
>>>> Commit a643a82e27ee ("mm: flush stale TLB entries before installing a CoW'ed folio")
>>>> flushes pending TLB invalidations before installing a CoW folio, but
>>>> uses flush_tlb_page. On arm64, that issues an invalidation with
>>>> a level 3 TTL hint. This can go wrong if the old entry was at the L2
>>>> level (block mapped).
>>>>
>>>> Use flush_tlb_page_any_level for this fault path, which defaults to
>>>> flush_tlb_page for other architectures and flush_tlb_range for arm64.
>>>
>>> No; either flush_tlb_page() is correctly spec'ed for this job and arm64's
>>> implementation is wrong, or it is incorrectly spec'ed for this job and we must
>>> use flush_tlb_range() for all arches.
>>>
>>> I was the one who added the optimisation to the arm64 implementation. From the
>>> generic docs at Documentation/core-api/cachetlb.rst:
>>>
>>>   4) ``void flush_tlb_page(struct vm_area_struct *vma, unsigned long addr)``
>>>
>>>         This time we need to remove the PAGE_SIZE sized translation from the
>>>         TLB...
>>>
>>> So my interpretation is that we can only use flush_tlb_page() when we know the
>>> TLB translation is PAGE_SIZE. In this case we have no idea what might have been
>>> there previously because we dropped the PTL before flushing, so we have to use
>>> flush_tlb_range().
>>>
>>> I vote for changing this to flush_tlb_range(). Alternatively, if others think
>>> I've misinterpreted the spec, then we should improve the spec and fix
>>> flush_tlb_page() to conform.
>>
>> A PMD-sized pagecache folio can be mapped with a PMD-leaf when we read from a
>> private-file mapping. A concurrent zap can come, then we write on this mapping,
>> CoW will install a PTE mapped page.
>>
>> So we should use flush_tlb_range().
> 
> That's not a scalable approach. What if we had PUD-sized folios, should we zap a
> PUD range?
> 
> Simply because of a corner case scenario?
> 
> There must be a better way ;)

We will still flush on a single page range. But without a TTL hint. I am not
sure what is the overhead of that.


> 


