Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 51064606A320
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 30 Nov 2026 17:31:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=OaKeO0oi;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=k667wT58
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=HgukFep9iqgpIFp/75TnpPOmKNQ/cwY2kS+sqv5YI2M=; b=OaKeO0oimutms5
	s1YbWMmCNJmcgbhPaKVsYOD/FeXl/lpV3dYRJJxkAyomhHKtSwnHt2R+MLDchO3hcMMl1PPF87slb
	MWsntr8bcA1+4hjZLuJRHotLDdM7M7K9YbmV/ZlTLSruXpz3k8gyAHcSbDrcxODajeBEb4z9c34k5
	t0++MbQB+r9kW73waA1G0yk4pG8t9FQndtRlPOjxfagpQaFuWLOthWqAPiQN+k8keAHah2PMwyw9L
	RhrfjtxrrrshTambHlKyfwkXzKPjmgN9rlU6TRncssyxkQoU8BpmmTvNRuRI8yOc/NS/n/8wt/c5l
	cXTc7maZZWtye4GVqBbQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xY5Dw-00000005TG6-3xxb;
	Mon, 30 Nov 2026 17:31:32 +0000
Received: from out-54.mta0.migadu.com ([2001:41d0:1004:224b::36] helo=mta0.migadu.com)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xY5Dn-00000005TF6-196P
	for linux-arm-kernel@lists.infradead.org;
	Mon, 30 Nov 2026 17:31:31 +0000
X-Envelope-To: linux-arm-kernel@lists.infradead.org
DKIM-Signature: a=rsa-sha256; bh=KvuqK2Sd3oGN7UTHNqjI3UkZceyfvFMXxXYhXK1E1sU=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796059880; v=1; x=1796664680;
 b=k667wT58iTTMlD78RAiAJsBYjDRoYTlPY0zDTwr+0Xtrh3ggod2VI2aBVBthE8HH+ktYZHol
 eG5bZd/Dsiy9s7OnBligufDqnEjjIPth3PyzCc2JVbsL7h96JYJxZ2mOhNluXM6M2whsXu/x0tj
 glEqepqgezcOF9PxpquZYYNA=
X-Envelope-To: linux-arm-kernel@lists.infradead.org
Received: by smtp.migadu.com with ESMTPS id 5dc68f804406d772;
	Mon, 30 Nov 2026 17:31:20 +0000
X-Mizu-Trace-ID: 5dc68f804406d772
X-Migadu-Flow: FLOW_OUT
Message-ID: <73b7f0a4-9cee-4fad-ae61-667dafd035f9@linux.dev>
Date: Mon, 30 Nov 2026 17:31:19 +0000
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2] KVM: arm64: Size the stage-2 memcache from
 kvm_mmu_cache_min_pages()
To: Leonardo Bras <leo.bras@arm.com>
Cc: ljs@kernel.org, maz@kernel.org, oupton@kernel.org, fuad.tabba@linux.dev,
 joey.gouly@arm.com, seiden@linux.ibm.com, suzuki.poulose@arm.com,
 yuzenghui@huawei.com, catalin.marinas@arm.com, will@kernel.org,
 mark.rutland@arm.com, kvmarm@lists.linux.dev,
 linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org,
 riel@surriel.com, shakeel.butt@linux.dev, kernel-team@meta.com,
 rkeilty@meta.com, atish.patra@linux.dev, dgreid@meta.com
References: <20261130143039.867874-1-usama.arif@linux.dev>
 <aw2VqAAs4yhdeqY7@LeoBrasDK>
Content-Language: en-US
From: Usama Arif <usama.arif@linux.dev>
In-Reply-To: <aw2VqAAs4yhdeqY7@LeoBrasDK>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261130_093123_570051_1C8D111A 
X-CRM114-Status: GOOD (  39.51  )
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
X-Spam-Status: No, score=-17.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 30/11/2026 07:26, Leonardo Bras wrote:
> On Mon, Nov 30, 2026 at 06:30:39AM -0800, Usama Arif wrote:
>> When fewer than kvm_mmu_cache_min_pages() pages are left, a stage-2
>> fault that may need new tables refills the vCPU's memcache to
>> KVM_ARCH_NR_OBJS_PER_MEMORY_CACHE, 40 on arm64. A map allocates at most
>> one table per level below the preallocated root, which is
>> kvm_mmu_cache_min_pages() and at most 3 pages. Only vCPU destruction
>> frees the memcache, so whatever a refill leaves unused stays allocated:
>> up to 2.5 MiB per vCPU with 64 KiB pages. On a 64 KiB host running 101
>> VMs with 4 vCPUs and 1 GiB each, the memcaches held 986 MiB, against
>> 25 MiB of stage-2 tables in use.
>>
>> Size the memcache at twice the largest kvm_mmu_cache_min_pages() of the
>> VM's stage-2s instead,
> 
> Why 2? New heuristic to replace the current one? :P
> 
> But really, do you have any performance numbers for 1, 2 and 4+ worst-case 
> block split maps? That would be good to have as a reason for picking a 
> multiplier.
> 

2 is the smallest multiple that does what Marc asked for on v1, a
capacity that covers more than one mapping per top-up [1].

I put numbers in the commit message below and in [2] for using 
a fixed value of 40 vs 2 x kvm_mmu_cache_min_pages() and didnt see a
regression so didnt see a reason to test other multipliers, as that would
just be wasting memory without any performance benefits?

>> so that each refill covers at least two
>> worst-case maps. With NV, the vCPU's memcache also feeds the shadow
>> stage-2s, and a memcache's capacity can't change once used, so record
>> the largest value as each stage-2 is initialised. The VM's stage-2 is
>> set up at VM creation and the first shadow stage-2s by the first
>> KVM_ARM_VCPU_INIT, before any vCPU can fault, and later shadow stage-2s
>> have the same size. kvm_phys_addr_ioremap()'s temporary memcache uses
>> the same capacity, so arm64 no longer uses the value of
>> KVM_ARCH_NR_OBJS_PER_MEMORY_CACHE.
>>
>> With a 48-bit IPA, the capacity is 4 pages with 16 KiB and 64 KiB pages
>> and 6 with 4 KiB pages; with the default 40-bit IPA, 2 and 4. On the
>> host above and on a production host also running 101 VMs with 4 vCPUs
>> each, both with 64 KiB pages and 48-bit IPA VMs:
>>
>>                      memcaches                saved
>>                      before      after
>>   host above         986 MiB     81 MiB       905 MiB
>>   production host    869 MiB     <= 101 MiB   >= 768 MiB
>>
>> A memcache now refills at most once every two tables, as a capacity of
>> 4 does with 4 KiB pages and a 48-bit IPA. Measured that way, per fault
>> for the median vCPU, one VM at a time:	
>>
>>                                         40           4
>>   2M blocks split under dirty logging   4.9-5.1 us   4.9-5.0 us
>>   1G block split, then refaulted        2.7-2.8 us   2.8 us
>>   every fault allocating a table        4.0-4.1 us   3.7-4.1 us
>>
> 
> Would be nice to have numbers for 16k and 64k as well, as longer tables 
> may just in case longer tables have different impact. If you run them, 
> please share the numbers for the whole operation, instead of a per-fault 
> version, as well as which code you used to test this, so people can 
> reproduce if they want. 
> 

I tested above with 4K, 16K and 64K base pages and the numbers are
similar, i.e. no regression found.

Full disclosure, the benchmark was generated by LLM and I didn't
want to put LLM crap in reply, but I can share the raw results and
benchmark if you would like.

>> Suggested-by: Marc Zyngier <maz@kernel.org>
>> Signed-off-by: Usama Arif <usama.arif@linux.dev>
>> ---
>>  arch/arm64/include/asm/kvm_host.h |  2 ++
>>  arch/arm64/kvm/mmu.c              | 19 +++++++++++++++----
>>  2 files changed, 17 insertions(+), 4 deletions(-)
>>
>> diff --git a/arch/arm64/include/asm/kvm_host.h b/arch/arm64/include/asm/kvm_host.h
>> index 97332ffcb1300e..e96c6208686240 100644
>> --- a/arch/arm64/include/asm/kvm_host.h
>> +++ b/arch/arm64/include/asm/kvm_host.h
>> @@ -413,6 +413,8 @@ enum kvm_arm_vm_flavor {
>>  
>>  struct kvm_arch {
>>  	struct kvm_s2_mmu mmu;
>> +	/* Capacity of the vCPU stage-2 memcaches */
>> +	int mmu_page_cache_capacity;
> 
> Why add a new struct member here, if you could instead use your 
> (MULTIPLIER * kvm_mmu_cache_min_pages(mmu) when you need it?
> 
> You are already calculating kvm_mmu_cache_min_pages() anyway, so it's just 
> one extra operation, see below...

Because a memcache has to be topped up with the same capacity every
time, and with NV the vCPU's memcache is topped up for more than one
stage-2. __kvm_mmu_topup_memory_cache() has:

	/* It is illegal to request a different capacity across topups. */
	if (WARN_ON_ONCE(mc->capacity != capacity))
		return -EIO;

topup_mmu_memcache() gets the stage-2 that faulted: the VM's own for
L1, a shadow one for L2. The shadow stage-2s are sized from
kvm_get_pa_bits(), which is kvm_ipa_limit, so they can have more levels
than the VM's stage-2. With 4K pages, a VM with the default 40-bit IPA
has a 3-level stage-2 and its shadow stage-2s on a 48-bit host have 4,
so 2 * kvm_mmu_cache_min_pages(mmu) would be 4 for L1's faults and 6
for L2's.

I tried your MULTIPLIER * min_pages version under QEMU with
kvm-arm.mode=nested: 4K pages, an IPA limit of 52 bits, and a 40-bit
IPA VM whose L1 runs an L2. In all six runs, across two tests, L2's
first fault that needs a refill hits that WARN_ON_ONCE() and KVM_RUN
fails with EIO.

> 
>>  	const struct kvm_vm_s2_ops *vm_s2_ops;
>>  
>>  	enum kvm_arm_vm_flavor vm_flavor;
>> diff --git a/arch/arm64/kvm/mmu.c b/arch/arm64/kvm/mmu.c
>> index 042dc53267cb36..cd0605cce45d2a 100644
>> --- a/arch/arm64/kvm/mmu.c
>> +++ b/arch/arm64/kvm/mmu.c
>> @@ -1045,7 +1045,7 @@ static void kvm_stage2_destroy(struct kvm_pgtable *pgt)
>>   */
>>  int kvm_init_stage2_mmu(struct kvm *kvm, struct kvm_s2_mmu *mmu, unsigned long type)
>>  {
>> -	int cpu, err;
>> +	int cpu, err, capacity;
>>  	struct kvm_pgtable *pgt;
>>  
>>  	/* Initialize the VM ops for the VM instance for the first time */
>> @@ -1086,6 +1086,15 @@ int kvm_init_stage2_mmu(struct kvm *kvm, struct kvm_s2_mmu *mmu, unsigned long t
>>  		goto out_free_pgtable;
>>  
>>  	mmu->pgt = pgt;
>> +
>> +	/*
>> +	 * The vCPU memcaches serve all of the VM's stage-2s and can't be
>> +	 * resized once used, so make them cover two maps on the deepest one.
>> +	 */
>> +	capacity = 2 * kvm_mmu_cache_min_pages(mmu);
>> +	if (capacity > kvm->arch.mmu_page_cache_capacity)
>> +		kvm->arch.mmu_page_cache_capacity = capacity;
>> +
> 
> This would not be needed
> 
>>  	if (is_protected_kvm_enabled())
>>  		return 0;
>>  
>> @@ -1317,8 +1326,9 @@ int kvm_phys_addr_ioremap(struct kvm *kvm, phys_addr_t guest_ipa,
>>  	guest_ipa &= PAGE_MASK;
>>  
>>  	for (addr = guest_ipa; addr < guest_ipa + size; addr += PAGE_SIZE) {
>> -		ret = kvm_mmu_topup_memory_cache(&cache,
>> -						 kvm_mmu_cache_min_pages(mmu));
>> +		ret = __kvm_mmu_topup_memory_cache(&cache,
>> +						   kvm->arch.mmu_page_cache_capacity,
>> +						   kvm_mmu_cache_min_pages(mmu));
> 
> This neither
> 
>>  		if (ret)
>>  			break;
>>  
>> @@ -1669,10 +1679,11 @@ static void *get_mmu_memcache(struct kvm_vcpu *vcpu)
>>  
>>  static int topup_mmu_memcache(struct kvm_s2_mmu *mmu, void *memcache)
>>  {
>> +	int capacity = kvm_s2_mmu_to_kvm(mmu)->arch.mmu_page_cache_capacity;
> 
> You could have, instead:
> 
>   	int min_pages = kvm_mmu_cache_min_pages(mmu);
> +	int capacity = MULTIPLIER * min_pages;
> 
> Which would even make it more clear to the reader that you are using a 
> multiple instead.
> 
>>  
>>  	if (!is_protected_kvm_enabled())
>> -		return kvm_mmu_topup_memory_cache(memcache, min_pages);
>> +		return __kvm_mmu_topup_memory_cache(memcache, capacity, min_pages);
>>  
>>  	return topup_hyp_memcache(memcache, min_pages);
> 
> 
> It could even be an one-line change if you want :)
> 
> Thanks!
> Leo


[1] https://lore.kernel.org/all/86v75jy48c.wl-maz@kernel.org/
[2] https://lore.kernel.org/all/d2b6e735-a685-4e79-bb39-2fb75ebecd09@linux.dev/#t


