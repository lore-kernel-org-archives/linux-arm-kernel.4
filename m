Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 563E6606A338
	for <linux-arm-kernel@archiver.kernel.org>; Wed, 16 Dec 2026 20:34:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=aOfyNF6g;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=lRGMBk9U
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=hSCsrK0ILaPRGrMwtMEKA4lAy0tDzJ/G10q7LpUu4vM=; b=aOfyNF6guDX9R2
	QHxmcZBk9SOydDEzH4dlQ/ee2xopbomZnIrYm3kz/4ZR9/JjH5qO3Zd+eOhlF0gyGQC7DDrJYqX9C
	XyvTVILQOqhYn8kiE8k/7oibrl7lnl1C94DA85AG4PxVA39LAGdW7ZnYBOCV9VdCQL216PPX2v8u0
	5w6cwkabVHyWBdE2JsC7DIXN1k4P3jG0W6+tBdemIWEacD0VFfF5Oz8Y8yzClXT5QqCozYfX2kX17
	/TKLM0dsqQOApkcov85JWjPMccrPDDZWIzL0acADASGi4VTtQecmXDFFdmPx3gy3hh+QG0IEthhyf
	xWE58e76TRMy1TErXyKw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdvhx-0000000F7AS-2RU7;
	Wed, 16 Dec 2026 20:34:41 +0000
Received: from out-214.mta0.migadu.com ([2001:41d0:1004:224b::d6] helo=mta0.migadu.com)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdvhu-0000000F79S-0z4x
	for linux-arm-kernel@lists.infradead.org;
	Wed, 16 Dec 2026 20:34:40 +0000
X-Envelope-To: linux-arm-kernel@lists.infradead.org
DKIM-Signature: a=rsa-sha256; bh=ie/yS4v95k9W10VdiZRe3QpekJmcbAfZybfNJQukEtY=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797453273; v=1; x=1798058073;
 b=lRGMBk9UpubuQL3Y3HPdRmziMi/ezF2O6lbN+Rkw30F/0Cih48h5DxKzVAIvmw8u5jd7HP4i
 Xcg/zvA7XM141PLAwTj4qT9h8irJvnNsMlaOG2YZq36WWj8SLUMJp8O4sh1RVFlLCN1OAEdPztO
 We3Fizgg0OC4uYhlO1+fFi+o=
X-Envelope-To: linux-arm-kernel@lists.infradead.org
Received: by mta11.migadu.com with ESMTPS id f9c4e35256a9da9a;
	Wed, 16 Dec 2026 20:34:32 +0000
X-Mizu-Trace-ID: f9c4e35256a9da9a
X-Migadu-Flow: FLOW_OUT
From: Usama Arif <usama.arif@linux.dev>
To: "Lorenzo Stoakes (ARM)" <ljs@kernel.org>
Cc: Usama Arif <usama.arif@linux.dev>,
	leo.bras@arm.com,
	maz@kernel.org,
	oupton@kernel.org,
	fuad.tabba@linux.dev,
	joey.gouly@arm.com,
	seiden@linux.ibm.com,
	suzuki.poulose@arm.com,
	yuzenghui@huawei.com,
	catalin.marinas@arm.com,
	will@kernel.org,
	mark.rutland@arm.com,
	kvmarm@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	riel@surriel.com,
	shakeel.butt@linux.dev,
	kernel-team@meta.com,
	rkeilty@meta.com,
	atish.patra@linux.dev,
	dgreid@meta.com
Subject: Re: [PATCH v3] KVM: arm64: Size the stage-2 memcache from kvm_mmu_cache_min_pages()
Date: Wed, 16 Dec 2026 12:34:25 -0800
Message-ID: <20261216203426.545815-1-usama.arif@linux.dev>
X-Mailer: git-send-email 2.53.1
In-Reply-To: <ax_8QQhXKr8fLYzQ@gremlin>
References: 
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261216_123438_411246_09E7EC5C 
X-CRM114-Status: GOOD (  41.77  )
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
X-Spam-Status: No, score=-20.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, 14 Dec 2026 15:05:34 +0000 "Lorenzo Stoakes (ARM)" <ljs@kernel.org> wrote:

> The subject is kinda not correct as you don't actually call
> kvm_mmu_cache_min_pages() :P

Yes, thanks for pointing that out, next version will be:
"KVM: arm64: Size the stage-2 memcaches from the IPA limit".

>
> On Mon, Dec 07, 2026 at 06:45:04AM -0800, Usama Arif wrote:
> > When fewer than kvm_mmu_cache_min_pages() pages are left, a stage-2
> > fault that may need new tables refills the vCPU's memcache to
> > KVM_ARCH_NR_OBJS_PER_MEMORY_CACHE, 40 on arm64, although one map
> > allocates at most kvm_mmu_cache_min_pages(), 3 or fewer. Only vCPU
> > destruction frees the memcache, so the rest stays allocated: up to
> > 2.5 MiB per vCPU with 64 KiB pages. On a 64 KiB host running 101 VMs
> > with 4 vCPUs and 1 GiB each, the memcaches held 986 MiB, against 25 MiB
> > of stage-2 tables in use.
> >
> > Size the memcaches at kvm_mmu_cache_min_pages() of the deepest stage-2
> > the host supports, the one for kvm_ipa_limit, so that a refill covers
> > one map on any of a VM's stage-2s. A memcache's capacity can't change
> > once it has been used, and with NV the vCPU's memcache also feeds the
> > shadow stage-2s, which are sized from kvm_ipa_limit.
> > kvm_phys_addr_ioremap()'s temporary memcache uses the same capacity.
> > The pKVM hypervisor memcache and the eager split cache are unchanged.
> >
> > With a 48-bit IPA limit, that is 3 pages with 4 KiB pages and 2 with
> > 16 KiB and 64 KiB pages, so the memcaches on the host above hold at
> > most 51 MiB instead of 986 MiB, saving at least 935 MiB. Stage-2 faults
> > took as long as with 40 on 4 KiB, 16 KiB and 64 KiB kernels, and so did
> > block splits under dirty logging with 4 KiB pages. With 16 KiB and
> > 64 KiB pages, splits were up to about 0.1 ms per VM faster with 40,
> > which allocates their tables in advance and in bigger batches.
> >
> > Suggested-by: Marc Zyngier <maz@kernel.org>
> > Suggested-by: Leonardo Bras <leo.bras@arm.com>
> > Signed-off-by: Usama Arif <usama.arif@linux.dev>
> 
> I commented over on the patch itself, but this is reliant on [0] as
> otherwise reducing the amount topped up can trigger the bug fixed there a
> lot more easily.
> 
> I think the dependency should probably be stated here also.
> 

Agreed, I will state it in v4.

> [0]:https://lore.kernel.org/kvmarm/20261203-fix-nv-cache-topup-v2-1-afc8fc1f87a2@kernel.org/
> 
> > ---
> > v2 -> v3: ttps://lore.kernel.org/all/20261130143039.867874-1-usama.arif@linux.dev/
> > - One capacity per host from kvm_ipa_limit, computed at top-up, instead
> >   of one per VM in struct kvm_arch (Leo).
> > - Cover one map instead of two. 2x and 4x were no faster than 1x [2].
> >
> > [2] https://lore.kernel.org/all/25bc8bdf-53b4-40ad-ad56-db71aedd0d23@linux.dev/
> > ---
> >  arch/arm64/kvm/mmu.c | 19 ++++++++++++++++---
> >  1 file changed, 16 insertions(+), 3 deletions(-)
> >
> > diff --git a/arch/arm64/kvm/mmu.c b/arch/arm64/kvm/mmu.c
> > index 042dc53267cb36..4491a4ce67b1ba 100644
> > --- a/arch/arm64/kvm/mmu.c
> > +++ b/arch/arm64/kvm/mmu.c
> > @@ -994,6 +994,18 @@ static int kvm_init_ipa_range(struct kvm_s2_mmu *mmu, unsigned long type)
> >  	return 0;
> >  }
> >
> > +/*
> > + * Cover the deepest stage-2 the host supports, which is the size of the shadow
> > + * stage-2s that share a vCPU's memcache with the VM's stage-2. Like
> > + * kvm_get_vtcr(), use at least 2 levels.
> 
> You're not really saying why you're using 2 levels? I guess maybe clearer
> as 'see comment in kvm_get_vtcr()'?
> 
> But actually that kind of points to a duplication here really I think.
> 
> > + */
> > +static int kvm_mmu_cache_capacity(void)
> > +{
> > +	int levels = max_t(int, stage2_pgtable_levels(get_kvm_ipa_limit()), 2);
> 
> I don't think this has to be a max_t(), could just be:
> 
> 	const int levels = max(stage2_pgtable_levels...);
> 
> > +
> > +	return levels - 1;
> > +}
> 
> Actually I think you can just fold this into stage2_pgtable_levels() in
> stage2_pgtable.h like:
> 
> #define stage2_pgtable_levels(ipa)      max(ARM64_HW_PGTABLE_LEVELS((ipa) - 4), 2)
> 
> Since the only actual user of this function is kvm_get_vtcr(), which
> already immediately applies the max(..., 2) anyway.
> 
> Then kvm_mmu_cache_capacity() becomes:
> 
> static int kvm_mmu_cache_capacity(void)
> {
>         return kvm_stage2_levels_for_ipa(get_kvm_ipa_limit()) - 1;
> }
> 
> Which is lovely and neat :)
> 
> And obviously you can then de-duplicate the max(..., 2) bit from
> kvm_get_vtcr() too.
>

That's much nicer, thanks. kvm_get_vtcr() is indeed the only user, so in
v4 stage2_pgtable_levels() (I kept that name) applies the max(), and
kvm_get_vtcr() loses its clamp. Its comment about the 2 levels moves
next to the max(), which also answers why 2. kvm_mmu_cache_capacity()
becomes:

static int kvm_mmu_cache_capacity(void)
{
        return stage2_pgtable_levels(get_kvm_ipa_limit()) - 1;
}

and the max_t() goes away. kvm_get_vtcr() returns the same VTCR as
before for every IPA size.

Thanks,
Usama

> > +
> >  /*
> >   * Assume that @pgt is valid and unlinked from the KVM MMU to free the
> >   * page-table without taking the kvm_mmu_lock and without performing any
> > @@ -1317,8 +1329,8 @@ int kvm_phys_addr_ioremap(struct kvm *kvm, phys_addr_t guest_ipa,
> >  	guest_ipa &= PAGE_MASK;
> >
> >  	for (addr = guest_ipa; addr < guest_ipa + size; addr += PAGE_SIZE) {
> > -		ret = kvm_mmu_topup_memory_cache(&cache,
> > -						 kvm_mmu_cache_min_pages(mmu));
> > +		ret = __kvm_mmu_topup_memory_cache(&cache, kvm_mmu_cache_capacity(),
> > +						   kvm_mmu_cache_min_pages(mmu));
> >  		if (ret)
> >  			break;
> >
> > @@ -1672,7 +1684,8 @@ static int topup_mmu_memcache(struct kvm_s2_mmu *mmu, void *memcache)
> >  	int min_pages = kvm_mmu_cache_min_pages(mmu);
> >
> >  	if (!is_protected_kvm_enabled())
> > -		return kvm_mmu_topup_memory_cache(memcache, min_pages);
> > +		return __kvm_mmu_topup_memory_cache(memcache, kvm_mmu_cache_capacity(),
> > +						    min_pages);
> >
> >  	return topup_hyp_memcache(memcache, min_pages);
> >  }
> > --
> > 2.53.1-Meta
> >
> 
> --
> Cheers, Lorenzo
> 

