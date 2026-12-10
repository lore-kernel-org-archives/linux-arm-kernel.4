Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8CE28606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 10 Dec 2026 21:21:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=QIeSPVvE;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=c3+v2FbX
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=BbEHXQtZH3pOCrwlFG8vST5T/ZO957XDzsMoDKxkmxA=; b=QIeSPVvEhIyRuF
	XXxOubxsGWnxOl5Z1dG+XzWy2aXjMgTKQXQH506JzWLR/aIgNYEHZdbWuuYP/utspQc3Gqk9Wi6vs
	2EiZC2FFhULW9kBfG211TY8ZgLXrLRHTwDant6IaKkr7sjAO5yIZ0KxXXjA9668ggsIkbmM14/b+g
	bt7Wp127Cqitbx9OgBw8Xheas8qGbRjTFhAEbfP4BqZPDov1LFB29Od3Vn6+jsIq4p/lGJ48nkSYl
	jz0d273CxmOhQkrYUZuWn2PZ8/p5dJuXc57MWRbtny4z0SDpcK7KnVVq0fnY8IVVrKYGJQWpGLg34
	aVDCuDcfGLfNlmNVlMNA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xblZj-0000000Gg8G-09nH;
	Thu, 10 Dec 2026 21:21:15 +0000
Received: from out-77.mta1.migadu.com ([2001:41d0:203:375::4d] helo=mta1.migadu.com)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xblZ6-0000000Gg1H-2TQZ
	for linux-arm-kernel@lists.infradead.org;
	Thu, 10 Dec 2026 21:21:01 +0000
X-Envelope-To: linux-arm-kernel@lists.infradead.org
DKIM-Signature: a=rsa-sha256; bh=xOM4Idol1nB+jBkfrFo5vhuP1DIqs5G7H9maX7z5B5o=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796937633; v=1; x=1797542433;
 b=c3+v2FbXzM6uFx06PVX6y6UZxxlprPYVs+y6tJVJjTqY8lEo1AW/+XqwAAmfJlsSM2R6tLwj
 8I38OFvG15awUunI8qS/XMfra1WiIocEOY4yVcHaAWwZTZ9wf+ukCOpVtu+q0TbKRj0NusYgGKV
 iBeLTegbrJ8fBQzv4x0/ESgk=
X-Envelope-To: linux-arm-kernel@lists.infradead.org
Received: by smtp.migadu.com with ESMTPS id af7960096c63dbdb;
	Thu, 10 Dec 2026 21:20:30 +0000
X-Mizu-Trace-ID: af7960096c63dbdb
X-Migadu-Flow: FLOW_OUT
Message-ID: <6ba79796-74a7-482a-bb1f-b1bf5cdf62ed@linux.dev>
Date: Thu, 10 Dec 2026 13:20:24 -0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] KVM: arm64: Skip deferred TLB invalidation for empty
 unmaps
To: Catalin Marinas <catalin.marinas@arm.com>
Cc: Marc Zyngier <maz@kernel.org>, Oliver Upton <oupton@kernel.org>,
 Fuad Tabba <fuad.tabba@linux.dev>, Joey Gouly <joey.gouly@arm.com>,
 Steffen Eiden <seiden@linux.ibm.com>,
 Suzuki K Poulose <suzuki.poulose@arm.com>, Zenghui Yu
 <yuzenghui@huawei.com>, Will Deacon <will@kernel.org>,
 Mark Rutland <mark.rutland@arm.com>,
 Raghavendra Rao Ananta <rananta@google.com>,
 Shaoqin Huang <shahuang@redhat.com>, linux-arm-kernel@lists.infradead.org,
 kvmarm@lists.linux.dev, Atish Patra <atishp@meta.com>
References: <20261210-kvm-arm64-s2-empty-unmap-tlbi-v1-1-5bc8ec92fd4e@meta.com>
 <axqInVyv9uf2RYjh@arm.com>
Content-Language: en-US
From: Atish Patra <atish.patra@linux.dev>
In-Reply-To: <axqInVyv9uf2RYjh@arm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261210_132051_972903_D3AD51A9 
X-CRM114-Status: GOOD (  30.60  )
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
X-Spam-Status: No, score=-18.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


On 12/10/26 3:10 AM, Catalin Marinas wrote:
> Hi Atish,
>
> On Thu, Dec 10, 2026 at 12:42:59AM -0800, Atish Patra wrote:
>> From: Atish Patra <atishp@meta.com>
>>
>> Since commit 7657ea920c54 ("KVM: arm64: Use TLBI range-based instructions
>> for unmap"), kvm_pgtable_stage2_unmap() on CPUs with FEAT_TLBIRANGE and
>> stage-2 FWB defers the invalidation to one range TLBI after the walk.
>> But it gets issued even if the walk did not find a valid PTE.
>> Before that commit and CPUs without the above features doesn't issue
>> a TLBI if PTE is not cleared.
>>
>> This is costly in the usecase where guest memory was never touched and
>> has no stage-2 mapping. As unmapping still pays a broadcast TLBI and DSB.
>> For example, a VMM that discards ballooned pages hits this for every page
>> the guest has not used.
>>
>> Only issue the range TLBI if the walk found a valid PTE.
>>
>> Here are some test results On NVIDIA Grace with this patch on
>> top of 7.4-rc5+(kvmarm/next). The VMs are configured with a 6GB initial
>> inflated virtio-balloon and init_on_alloc was set to zero.
>>
>>                   kvmarm/next   patched
>>    wall time       494/517 ms    345 ms
>>    VMM CPU time   1.26/1.28 s    0.76 s
>>    range TLBIs          98304        68
> I have a similar patch measuring a VM snapshot restore performance. This
> reduced the restore-to-vsock-response time by about 19% (Graviton 5).
> With heavier workloads the improvement was closer to 3%, depending on
> how much CoW the VM triggered. In our case, fault-around installed host
> PTEs in the VMM before the guest had corresponding stage-2 mappings.
> Later CoW triggered KVM unmaps that often found no stage-2 leaf to
> remove.
Thanks for testing this on Graviton and for the snapshot-restore numbers.
> In our scenario (short-lived VMs), we expect most of the savings to come
> early, around restore, when CoW triggers many of these empty stage-2
> unmaps. As the VM runs longer, those savings account for a smaller
> fraction of the total elapsed time.
Interesting. Thanks for sharing the usecase.
>> Fixes: 7657ea920c54 ("KVM: arm64: Use TLBI range-based instructions for unmap")
> Fixes I guess it's fine, maybe even cc stable if we can show some
> numbers for the regression introduced by the commit above.

Regarding regression, I ran another experiment by just forcing 
stage2_unmap_defer_tlb_flush
false always with the below diff. The commit 7657ea920c54 introduced 
this check.


--- a/arch/arm64/kvm/hyp/pgtable.c
+++ b/arch/arm64/kvm/hyp/pgtable.c
@@ -911,7 +911,8 @@ static bool stage2_unmap_defer_tlb_flush(struct 
kvm_pgtable *pgt)
          * system supporting FWB as the optimization is entirely
          * pointless when the unmap walker needs to perform CMOs.
          */
-       return system_supports_tlb_range() && 
cpus_have_final_cap(ARM64_HAS_STAGE2_FWB);
+       /* TEST ONLY: exercise the per-leaf invalidation path on Grace. */
+       return false;
  }

Here are the results (Added one more synthetic test with forcing 
MADV_DONTNEED immediately)

                kvmarm/next    no deferral    patched
   MADV_DONTNEED, never-mapped page                   1.57/1.76 us   
  0.40 us        0.41 us
   6 GiB balloon inflate       410/453 ms     307 ms        273 ms
   VMM CPU time for the inflate  1.03/1.05 s      0.60 s          0.59 s
   range TLBIs for the inflate       98304              0                
    0


I'll add Cc: stable and include the new regression data in v2.

>> Signed-off-by: Atish Patra <atishp@meta.com>
>> ---
>>   arch/arm64/kvm/hyp/pgtable.c | 22 +++++++++++++++++-----
>>   1 file changed, 17 insertions(+), 5 deletions(-)
>>
>> diff --git a/arch/arm64/kvm/hyp/pgtable.c b/arch/arm64/kvm/hyp/pgtable.c
>> index 3ae165789ba85..45bb3247312c4 100644
>> --- a/arch/arm64/kvm/hyp/pgtable.c
>> +++ b/arch/arm64/kvm/hyp/pgtable.c
>> @@ -914,11 +914,17 @@ static bool stage2_unmap_defer_tlb_flush(struct kvm_pgtable *pgt)
>>   	return system_supports_tlb_range() && cpus_have_final_cap(ARM64_HAS_STAGE2_FWB);
>>   }
>>   
>> +struct stage2_unmap_data {
>> +	struct kvm_pgtable	*pgt;
>> +	bool			flush_required;
>> +};
>> +
>>   static void stage2_unmap_put_pte(const struct kvm_pgtable_visit_ctx *ctx,
>>   				struct kvm_s2_mmu *mmu,
>>   				struct kvm_pgtable_mm_ops *mm_ops)
>>   {
>> -	struct kvm_pgtable *pgt = ctx->arg;
>> +	struct stage2_unmap_data *data = ctx->arg;
>> +	struct kvm_pgtable *pgt = data->pgt;
>>   
>>   	/*
>>   	 * Clear the existing PTE, and perform break-before-make if it was
>> @@ -931,7 +937,9 @@ static void stage2_unmap_put_pte(const struct kvm_pgtable_visit_ctx *ctx,
>>   		if (kvm_pte_table(ctx->old, ctx->level)) {
>>   			kvm_call_hyp(__kvm_tlb_flush_vmid_ipa, mmu, ctx->addr,
>>   				     TLBI_TTL_UNKNOWN);
>> -		} else if (!stage2_unmap_defer_tlb_flush(pgt)) {
>> +		} else if (stage2_unmap_defer_tlb_flush(pgt)) {
>> +			data->flush_required = true;
>> +		} else {
>>   			kvm_call_hyp(__kvm_tlb_flush_vmid_ipa, mmu, ctx->addr,
>>   				     ctx->level);
>>   		}
>> @@ -1178,7 +1186,8 @@ int kvm_pgtable_stage2_annotate(struct kvm_pgtable *pgt, u64 addr, u64 size,
>>   static int stage2_unmap_walker(const struct kvm_pgtable_visit_ctx *ctx,
>>   			       enum kvm_pgtable_walk_flags visit)
>>   {
>> -	struct kvm_pgtable *pgt = ctx->arg;
>> +	struct stage2_unmap_data *data = ctx->arg;
>> +	struct kvm_pgtable *pgt = data->pgt;
>>   	struct kvm_s2_mmu *mmu = pgt->mmu;
>>   	struct kvm_pgtable_mm_ops *mm_ops = ctx->mm_ops;
>>   	kvm_pte_t *childp = NULL;
>> @@ -1221,14 +1230,17 @@ static int stage2_unmap_walker(const struct kvm_pgtable_visit_ctx *ctx,
>>   int kvm_pgtable_stage2_unmap(struct kvm_pgtable *pgt, u64 addr, u64 size)
>>   {
>>   	int ret;
>> +	struct stage2_unmap_data data = {
>> +		.pgt = pgt,
>> +	};
>>   	struct kvm_pgtable_walker walker = {
>>   		.cb	= stage2_unmap_walker,
>> -		.arg	= pgt,
>> +		.arg	= &data,
>>   		.flags	= KVM_PGTABLE_WALK_LEAF | KVM_PGTABLE_WALK_TABLE_POST,
>>   	};
>>   
>>   	ret = kvm_pgtable_walk(pgt, addr, size, &walker);
>> -	if (stage2_unmap_defer_tlb_flush(pgt))
>> +	if (data.flush_required)
>>   		/* Perform the deferred TLB invalidations */
>>   		kvm_tlb_flush_vmid_range(pgt->mmu, addr, size);
> The patch looks good to me. It skips the deferred range TLBI when the
> walk removed no valid leaf mappings.
>
> Reviewed-by: Catalin Marinas <catalin.marinas@arm.com>

