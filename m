Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 79550606A335
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 30 Nov 2026 18:30:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=rWIfTeDw;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=R+T9WQMI
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:
	To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=TzraQdW/D4wUYHP0l3BdHGNdMrzcOkRpDKi09QGbTv4=; b=rWIfTeDw5lufwt
	adSqioqqXMcTnlXTbMNNaCsxeYi3zE34HRfRvnCJniSUfFrblfMFsK8Zcc1/pBxs+plKCQ/t331Tt
	Htlrg/9c8l6gwz3TRAjIOd6xSpkA+tPLe2qZaDZqRBZPkiEpud/jMJw9pOxRp+m0xnQG5fV3Hh4N3
	wbqH7ByS0e9JncUoOQPoId5ksVXH1FgjVFKRBw48JWTZ9pF+nTugw4vZLFgyABOGmfAB255dxBVrf
	SvclmkVsQY0rIn80S8scXwRKzlFD57VU6SIMY6be06ISE6p0tEFatdxL/08pO8WyyBnq2RDt63nGE
	rzOBGZkhL5QvzvS2BJKg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xY68Z-00000005cBU-0oRU;
	Mon, 30 Nov 2026 18:30:03 +0000
Received: from foss.arm.com ([217.140.110.172])
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xY68W-00000005c9p-363j
	for linux-arm-kernel@lists.infradead.org;
	Mon, 30 Nov 2026 18:30:02 +0000
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 3EC031595;
	Mon, 30 Nov 2026 10:29:57 -0800 (PST)
Received: from LeoBrasDK.cambridge.arm.com (LeoBrasDK.cambridge.arm.com [10.2.212.21])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id C93683F86F;
	Mon, 30 Nov 2026 10:29:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1796063400; bh=csxIz7e+JVyFTWjKR1n4x1WQ6+39aWC9exaqHRPW7y0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=R+T9WQMIqYip3+4maOLMBIil8cl9lr7nM8GnynsTrG+UJM0Z4m3fcNUGJD/0Srrlk
	 o5MD+q5fPxyjE/HeLKbFI13+g9k9THfdMnz4UnkThAs311HRssA+wjccTPgsGsV+Jd
	 d5t2P+k2OTIqZ75rvc6kfm7Acdk1s3BURLD8VlfQ=
From: Leonardo Bras <leo.bras@arm.com>
To: Usama Arif <usama.arif@linux.dev>
Cc: Leonardo Bras <leo.bras@arm.com>,
	ljs@kernel.org,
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
Subject: Re: [PATCH v2] KVM: arm64: Size the stage-2 memcache from kvm_mmu_cache_min_pages()
Date: Mon, 30 Nov 2026 18:29:48 +0000
Message-ID: <aw3AnC5-mg-do28R@LeoBrasDK>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <73b7f0a4-9cee-4fad-ae61-667dafd035f9@linux.dev>
References: <20261130143039.867874-1-usama.arif@linux.dev> <aw2VqAAs4yhdeqY7@LeoBrasDK> <73b7f0a4-9cee-4fad-ae61-667dafd035f9@linux.dev>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261130_103000_861731_1B742FDA 
X-CRM114-Status: GOOD (  50.00  )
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
X-Spam-Status: No, score=-18.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, Nov 30, 2026 at 05:31:19PM +0000, Usama Arif wrote:
> 
> 
> On 30/11/2026 07:26, Leonardo Bras wrote:
> > On Mon, Nov 30, 2026 at 06:30:39AM -0800, Usama Arif wrote:
> >> When fewer than kvm_mmu_cache_min_pages() pages are left, a stage-2
> >> fault that may need new tables refills the vCPU's memcache to
> >> KVM_ARCH_NR_OBJS_PER_MEMORY_CACHE, 40 on arm64. A map allocates at most
> >> one table per level below the preallocated root, which is
> >> kvm_mmu_cache_min_pages() and at most 3 pages. Only vCPU destruction
> >> frees the memcache, so whatever a refill leaves unused stays allocated:
> >> up to 2.5 MiB per vCPU with 64 KiB pages. On a 64 KiB host running 101
> >> VMs with 4 vCPUs and 1 GiB each, the memcaches held 986 MiB, against
> >> 25 MiB of stage-2 tables in use.
> >>
> >> Size the memcache at twice the largest kvm_mmu_cache_min_pages() of the
> >> VM's stage-2s instead,
> > 
> > Why 2? New heuristic to replace the current one? :P
> > 
> > But really, do you have any performance numbers for 1, 2 and 4+ worst-case 
> > block split maps? That would be good to have as a reason for picking a 
> > multiplier.
> > 
> 
> 2 is the smallest multiple that does what Marc asked for on v1, a
> capacity that covers more than one mapping per top-up [1].
> 
> I put numbers in the commit message below and in [2] for using 
> a fixed value of 40 vs 2 x kvm_mmu_cache_min_pages() and didnt see a
> regression so didnt see a reason to test other multipliers, as that would
> just be wasting memory without any performance benefits?

You tested for 2x, I asked if you also tested 1x, 2x, 4x, and so on.

I am not 100% sure Marc asked for a multiple like that, but even if it was, 
he seems to be worried about performance on block splitting and re-faulting 
(as you tested). Having 1x, 2x and 4x at least would help us better 
understand the kind of impact that would have.

> 
> >> so that each refill covers at least two
> >> worst-case maps. With NV, the vCPU's memcache also feeds the shadow
> >> stage-2s, and a memcache's capacity can't change once used, so record
> >> the largest value as each stage-2 is initialised. The VM's stage-2 is
> >> set up at VM creation and the first shadow stage-2s by the first
> >> KVM_ARM_VCPU_INIT, before any vCPU can fault, and later shadow stage-2s
> >> have the same size. kvm_phys_addr_ioremap()'s temporary memcache uses
> >> the same capacity, so arm64 no longer uses the value of
> >> KVM_ARCH_NR_OBJS_PER_MEMORY_CACHE.
> >>
> >> With a 48-bit IPA, the capacity is 4 pages with 16 KiB and 64 KiB pages
> >> and 6 with 4 KiB pages; with the default 40-bit IPA, 2 and 4. On the
> >> host above and on a production host also running 101 VMs with 4 vCPUs
> >> each, both with 64 KiB pages and 48-bit IPA VMs:
> >>
> >>                      memcaches                saved
> >>                      before      after
> >>   host above         986 MiB     81 MiB       905 MiB
> >>   production host    869 MiB     <= 101 MiB   >= 768 MiB
> >>
> >> A memcache now refills at most once every two tables, as a capacity of
> >> 4 does with 4 KiB pages and a 48-bit IPA. Measured that way, per fault
> >> for the median vCPU, one VM at a time:	
> >>
> >>                                         40           4
> >>   2M blocks split under dirty logging   4.9-5.1 us   4.9-5.0 us
> >>   1G block split, then refaulted        2.7-2.8 us   2.8 us
> >>   every fault allocating a table        4.0-4.1 us   3.7-4.1 us
> >>
> > 
> > Would be nice to have numbers for 16k and 64k as well, as longer tables 
> > may just in case longer tables have different impact. If you run them, 
> > please share the numbers for the whole operation, instead of a per-fault 
> > version, as well as which code you used to test this, so people can 
> > reproduce if they want. 
> > 
> 
> I tested above with 4K, 16K and 64K base pages and the numbers are
> similar, i.e. no regression found.
> 
> Full disclosure, the benchmark was generated by LLM and I didn't
> want to put LLM crap in reply, but I can share the raw results and
> benchmark if you would like.

I think it's now even more important that we see the tests, as the 
LLM-generated one could be measuring stuff wrong.

Also, the results are important, mainly if they are composed with the 
multiplier in the previous comment.  

> 
> >> Suggested-by: Marc Zyngier <maz@kernel.org>
> >> Signed-off-by: Usama Arif <usama.arif@linux.dev>
> >> ---
> >>  arch/arm64/include/asm/kvm_host.h |  2 ++
> >>  arch/arm64/kvm/mmu.c              | 19 +++++++++++++++----
> >>  2 files changed, 17 insertions(+), 4 deletions(-)
> >>
> >> diff --git a/arch/arm64/include/asm/kvm_host.h b/arch/arm64/include/asm/kvm_host.h
> >> index 97332ffcb1300e..e96c6208686240 100644
> >> --- a/arch/arm64/include/asm/kvm_host.h
> >> +++ b/arch/arm64/include/asm/kvm_host.h
> >> @@ -413,6 +413,8 @@ enum kvm_arm_vm_flavor {
> >>  
> >>  struct kvm_arch {
> >>  	struct kvm_s2_mmu mmu;
> >> +	/* Capacity of the vCPU stage-2 memcaches */
> >> +	int mmu_page_cache_capacity;
> > 
> > Why add a new struct member here, if you could instead use your 
> > (MULTIPLIER * kvm_mmu_cache_min_pages(mmu) when you need it?
> > 
> > You are already calculating kvm_mmu_cache_min_pages() anyway, so it's just 
> > one extra operation, see below...
> 
> Because a memcache has to be topped up with the same capacity every
> time, and with NV the vCPU's memcache is topped up for more than one
> stage-2.

Ah, I see, the cache is the same based on a vcpu, and the S2_mmu depend on 
it being either the canonical mmu or a nested one. I had previously misread 
and thought that you were saving the capacity at the s2_mmu instead of 
kvm_arch.

I still think there is a better way of doing this, maybe calculating the 
maximum levels a current pagesize could have.

Somethink like:
	capacity = VTCR_EL2_SL0_TO_LVLS(0b10);

Since a guest never have a smaller pagesize, this could be safe, and ends 
up being compile-time as well.

[...]
> 
> I tried your MULTIPLIER * min_pages version under QEMU with
> kvm-arm.mode=nested: 4K pages, an IPA limit of 52 bits, and a 40-bit
> IPA VM whose L1 runs an L2. In all six runs, across two tests, L2's
> first fault that needs a refill hits that WARN_ON_ONCE() and KVM_RUN
> fails with EIO.

Out of curiosity, is it fully KVM, or are you using QEMU to emulate a 
4k-pagesize host?

Is it hitting with which value for MULTIPLIER?
Ah, you mean based in the version that multiplies  
kvm_mmu_cache_min_pages(), yeah, as I mentioned above, you were right in 
not using the min for that.

Thanks!
Leo



