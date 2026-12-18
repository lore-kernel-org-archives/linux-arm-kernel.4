Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4A5A5606A339
	for <linux-arm-kernel@archiver.kernel.org>; Fri, 18 Dec 2026 16:47:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=nDbylEkw;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=rS5xUOqL
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:
	Content-Transfer-Encoding:Content-Type:MIME-Version:References:Message-ID:
	Subject:Cc:To:From:Date:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=8tc4+7SyEao1zpv4SeJhT2+qsndy5bf6BiOrk6hAfJA=; b=nDbylEkwkEApWY0ZZ2/i9uhlYF
	dE2YZwYnp/JULB9q0H1xXOwwX8YGS2AVqxv60YQS87BDJMHltBWTdx2i1Dy5NJZp8twroUFVpPAPQ
	qW9UGCuvcq2WSvQG3fGV30F72Gcl9x1JkyI4HT2M1XDrSuj8VeWkn9ToJlUu0YugplASOAWrQSxjj
	nDiNh6O5Ynih/bandS1iLEeICbQw/a5MiJoenoMNjdDpXxE83Ze9jtiI7meOnUtNJLqkvM8dSUa61
	iQKYlW8m6OHXs6hVeRUDLAuTiQe0C0bjB+AUxIgxynUT5y4qXXUH7MQzdK2zAdUnlh/0xPLA8IehC
	OAMENUaw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeb7G-00000003D8h-1L5N;
	Fri, 18 Dec 2026 16:47:34 +0000
Received: from foss.arm.com ([217.140.110.172])
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeb7D-00000003D76-2d40
	for linux-arm-kernel@lists.infradead.org;
	Fri, 18 Dec 2026 16:47:33 +0000
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id A515D1476;
	Fri, 18 Dec 2026 08:47:25 -0800 (PST)
Received: from arm.com (usa-sjc-mx-foss1.foss.arm.com [172.31.20.19])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id 22DF33F86F;
	Fri, 18 Dec 2026 08:47:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1797612448; bh=F8LmJ2s4MMdO/GIvQYeo6uCAcpfu3y3ABTo4lg8vG1s=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:From;
	b=rS5xUOqLb4JmlpzN1kA2pgkntt5dneGzFhDKE/plbr1OF+SQaRaenA8tWdXLJjdk3
	 2BWl4ndcTm3DNLogrO8uFvVBgLhf8LD224Q7wSIS2+0bVaWdP8Q7/TLEz44fm6dncv
	 q9IMuRyvvAaA7kq7NHiOCr+hXu5cdTsLYdCq2liw=
Date: Fri, 18 Dec 2026 16:47:20 +0000
From: Catalin Marinas <catalin.marinas@arm.com>
To: "Aneesh Kumar K.V" <aneesh.kumar@kernel.org>
Cc: Borislav Petkov <bp@alien8.de>, Jason Gunthorpe <jgg@nvidia.com>,
	linux-coco@lists.linux.dev,
	Andrew Morton <akpm@linux-foundation.org>,
	Christian =?iso-8859-1?Q?K=F6nig?= <christian.koenig@amd.com>,
	Jason Gunthorpe <jgg@ziepe.ca>, Joerg Roedel <joro@8bytes.org>,
	Marc Zyngier <maz@kernel.org>,
	Marek Szyprowski <m.szyprowski@samsung.com>,
	Robin Murphy <robin.murphy@arm.com>,
	Steven Price <steven.price@arm.com>,
	Sumit Semwal <sumit.semwal@linaro.org>,
	Suzuki K Poulose <suzuki.poulose@arm.com>,
	Will Deacon <will@kernel.org>,
	"T.J. Mercier" <tjmercier@google.com>,
	Madhavan Srinivasan <maddy@linux.ibm.com>,
	Heiko Carstens <hca@linux.ibm.com>,
	Christian Borntraeger <borntraeger@linux.ibm.com>,
	Sven Schnelle <svens@linux.ibm.com>,
	Dave Hansen <dave.hansen@linux.intel.com>,
	Kiryl Shutsemau <kas@kernel.org>,
	Rick Edgecombe <rick.p.edgecombe@intel.com>,
	Paolo Bonzini <pbonzini@redhat.com>,
	Thomas Gleixner <tglx@kernel.org>, Ingo Molnar <mingo@redhat.com>,
	Haiyang Zhang <haiyangz@microsoft.com>,
	Wei Liu <wei.liu@kernel.org>, Dexuan Cui <decui@microsoft.com>,
	Andy Lutomirski <luto@kernel.org>,
	Peter Zijlstra <peterz@infradead.org>,
	Alexander Gordeev <agordeev@linux.ibm.com>,
	Gerald Schaefer <gerald.schaefer@linux.ibm.com>,
	Vasily Gorbik <gor@linux.ibm.com>, x86@kernel.org,
	dri-devel@lists.freedesktop.org, iommu@lists.linux.dev,
	linaro-mm-sig@lists.linaro.org,
	linux-arm-kernel@lists.infradead.org, linux-media@vger.kernel.org,
	linux-mm@kvack.org, kvmarm@lists.linux.dev, patches@lists.linux.dev
Subject: Re: [PATCH v12 09/37] x86/mm: Clear memory after successful
 decryption transitions
Message-ID: <ayVjmAWKF-Bcgvnz@arm.com>
References: <20261216053807.127524-1-aneesh.kumar@kernel.org>
 <20261216053807.127524-10-aneesh.kumar@kernel.org>
 <20261216071955.GBayI7m4XXa4-E-SsL@fat_crate.local>
 <yq5aecbhk4hk.fsf@kernel.org>
 <20261217024238.GDayNMHjH8Um-igPVF@fat_crate.local>
 <yq5a4iccjt8z.fsf@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <yq5a4iccjt8z.fsf@kernel.org>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261218_084731_757355_34B21AA3 
X-CRM114-Status: GOOD (  23.19  )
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
X-Spam-Status: No, score=-7.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, Dec 17, 2026 at 12:20:20PM +0530, Aneesh Kumar K.V wrote:
> Borislav Petkov <bp@alien8.de> writes:
> > On Wed, Dec 16, 2026 at 02:05:19PM +0530, Aneesh Kumar K.V wrote:
> >> I meant the CoCo firmware stack. As you can see from the existing x86
> >> callers that need zeroed memory, they do memset() after a
> >> private-to-shared conversion because the conversion can modify the
> >> contents.
> >
> > What CoCo firmware stack and what does that have to do with zeroed memory?
> 
> By “CoCo firmware stack”, I meant the entity that assists with the
> private-to-shared conversion. The connection to zeroing is that the
> contents seen through the shared mapping need not match what the guest
> wrote through the private mapping. I guess for both SEV-SNP and TDX, if
> the allocator needs to return zero-filled memory, we need an explicit
> memset() after conversion to shared, right? Clearing the private page
> before conversion doesn't guarantee that the resulting shared mapping
> contains zeros.

Correct, we can't guarantee it universally. The approach here was to
ensure this happens in the arch backend but I agree with the others that
it overcomplicates the series with a premature optimisation.

> BTW, I am reworking the series to leave set_memory_decrypted() unchanged
> and split the series into two parts:
> 
> 1. Add the shared-memory allocator and convert its direct users,
>    including ITS and dma-buf. Zeroing follows __GFP_ZERO.
> 
> 2. Convert DMA and SWIOTLB allocations, including shared CMA handling,
>    pool allocation sizes, and sharing-granule alignment.
> 
> Optimizing away multiple clears can be handled in a future series.

Indeed. I think the split goes in the right direction.

As you already mentioned, on pKVM and s390, sharing preserves the
contents, so the memory must be cleared before the host can access it.
These should, however, be fixed separately as per your patch 4 for s390
and Fuad's pKVM (which needs cache maintenance as well):

https://lore.kernel.org/r/20261116110549.1863653-1-fuad.tabba@linux.dev/

Current callers can't rely on __GFP_ZERO for this anyway. DMA direct
masks the flag before sharing, so we already expose stale data to the
host on pKVM and s390.

With those fixes in place, the allocator does not need to pass
__GFP_ZERO to alloc_pages() when memory encryption is active. It can
mask the flag and clear the shared mapping after the conversion as per
Boris' email.

If we want to optimise the double clearing later, a backend can tell the
allocator whether sharing preserves the zeros. But that's for another
series.

-- 
Catalin

