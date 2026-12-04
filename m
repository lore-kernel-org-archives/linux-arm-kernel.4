Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5B3C2606A33F
	for <linux-arm-kernel@archiver.kernel.org>; Fri,  4 Dec 2026 16:27:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=DP5RUW94;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=ulIgPPQK
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=i/9YEwST45KQ05CZZ+BLweR5RihfZcu2sozw+aMPwpc=; b=DP5RUW9481HU0k
	K09jVufQ98odb4CcCIKcTg3TjqceMvn2mDCwntq38gB8M8QV1Gn2d628VKqVkA73C2TXHYSHY5ro4
	GYTI8xXTiFyKcZsxGteoKE319HNSAM5HevAVPXP0XCHBz8aRnjb/PjKpFso0vyoz8/Hrxc8+bLBVg
	vAmLJj77VSPkWZwgdXhFzY2GesEdXEl8ByncLItaZLQ9i1Kb2kshMphy7DX9s0lk0tJcpZ4pRmVyU
	Z0hLHO3eD6Yiu6g2TKdgxsD9TSoT3HY+11e+I5NF8f4TWcZdhJeqBVCFJZxfdDJo5P4wjRGXwJAQk
	d1e5sJfgJivMPDK/vlUw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZW8E-00000000vPf-2yoE;
	Fri, 04 Dec 2026 16:27:34 +0000
Received: from foss.arm.com ([217.140.110.172])
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZW7z-00000000vMe-1QUj
	for linux-arm-kernel@lists.infradead.org;
	Fri, 04 Dec 2026 16:27:32 +0000
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 9A26D1655;
	Fri,  4 Dec 2026 08:27:15 -0800 (PST)
Received: from [10.0.128.193] (e122027.cambridge.arm.com [10.0.128.193])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id 054103F632;
	Fri,  4 Dec 2026 08:27:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1796401638; bh=x/WwFhKGLt9StA7BXi+eB0kzYkqBLFnTN3Gs9WJwgaU=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:From;
	b=ulIgPPQKy6IlapkdPQW6uy5A7P9xRdGga+pwhv3ZXSOp2+sujf2cWGFisEz5IQweX
	 TTJ3SwQdaAeW/9sHZ1l68zYCIzwdlnyodmRRHS+M6/jJdNRhpyEynVLwdd8LgEx5Gu
	 R8C9JIGo7wbHyI8aBOR6caWQmiO4GLVOAY9N628M=
Message-ID: <e0a8752b-fbd4-43ba-9a6e-9cb1734a6365@arm.com>
Date: Fri, 4 Dec 2026 16:27:07 +0000
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v6 07/11] KVM: arm64: CCA: Restrict Realm memslots to the
 lower IPA half
To: Kohei Enju <enju.kohei@fujitsu.com>
Cc: kvm@vger.kernel.org, kvmarm@lists.linux.dev,
 Suzuki K Poulose <suzuki.poulose@arm.com>,
 Catalin Marinas <catalin.marinas@arm.com>, Marc Zyngier <maz@kernel.org>,
 Will Deacon <will@kernel.org>, James Morse <james.morse@arm.com>,
 Oliver Upton <oliver.upton@linux.dev>, Zenghui Yu <yuzenghui@huawei.com>,
 linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org,
 Joey Gouly <joey.gouly@arm.com>, Alexandru Elisei
 <alexandru.elisei@arm.com>, Christoffer Dall <christoffer.dall@arm.com>,
 Fuad Tabba <tabba@google.com>, linux-coco@lists.linux.dev,
 Ganapatrao Kulkarni <gankulkarni@os.amperecomputing.com>,
 Gavin Shan <gshan@redhat.com>, Shanker Donthineni <sdonthineni@nvidia.com>,
 Alper Gun <alpergun@google.com>, "Aneesh Kumar K . V"
 <aneesh.kumar@kernel.org>, Emi Kisanuki <fj0570is@fujitsu.com>,
 Vishal Annapurve <vannapurve@google.com>, WeiLin.Chang@arm.com,
 Lorenzo Pieralisi <lpieralisi@kernel.org>, Fuad Tabba <fuad.tabba@linux.dev>
References: <20261204115725.45272-1-steven.price@arm.com>
 <20261204115725.45272-8-steven.price@arm.com>
 <axLf1Jx68TI9KPga@FCCLS0092175.localdomain>
From: Steven Price <steven.price@arm.com>
Content-Language: en-GB
In-Reply-To: <axLf1Jx68TI9KPga@FCCLS0092175.localdomain>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261204_082728_354273_15916436 
X-CRM114-Status: GOOD (  18.40  )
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
X-Spam-Status: No, score=-17.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 04/12/2026 15:48, Kohei Enju wrote:
> On 12/04 11:57, Steven Price wrote:
>> From: Suzuki K Poulose <suzuki.poulose@arm.com>
>>
>> The upper half of a Realm's IPA space aliases its lower, protected
>> half. Restrict memslots to the lower half so a memslot cannot be
>> created in the shared alias.
>>
>> Keep the existing post-creation move/delete restriction scoped to
>> pKVM. Protected VMs, including Realms, continue to reject dirty
>> logging and read-only memslots.
>>
>> Signed-off-by: Suzuki K Poulose <suzuki.poulose@arm.com>
>> Signed-off-by: Steven Price <steven.price@arm.com>
>> Reviewed-by: Fuad Tabba <fuad.tabba@linux.dev>
>>
>> ---
>> Changes since v4:
>> - Remove the Realm guest_memfd memslot change restriction; private
>>   Realm faults now validate guest_memfd backing and attributes.
>> - Split out private-memory support and drop the unused early
>>   memslot validation hook.
>>
>> Changes since v3:
>> - Explain the arm64-wide in-place conversion effect and keep the
>>   general IPA limit comment.
>>
>> Changes since v1:
>> - Preserve private mappings if KVM invalidates a Realm guest_memfd
>>   slot before the prepare hook rejects its deletion.
>> ---
>>  arch/arm64/kvm/mmu.c | 13 ++++++++++---
>>  1 file changed, 10 insertions(+), 3 deletions(-)
>>
>> diff --git a/arch/arm64/kvm/mmu.c b/arch/arm64/kvm/mmu.c
>> index 37adc20f0042..ce7cea447f58 100644
>> --- a/arch/arm64/kvm/mmu.c
>> +++ b/arch/arm64/kvm/mmu.c
>> @@ -2860,11 +2860,13 @@ int kvm_arch_prepare_memory_region(struct kvm *kvm,
>>  				   enum kvm_mr_change change)
>>  {
>>  	hva_t hva, reg_end;
>> +	gfn_t ipa_limit;
>>  	int ret = 0;
>>  
>>  	if (kvm_vm_is_protected(kvm)) {
>>  		/* Cannot modify memslots once a pVM has run. */
>> -		if (pkvm_hyp_vm_is_created(kvm) &&
>> +		if (kvm->arch.vm_flavor == VM_PROTECTED_PKVM &&
>> +		    pkvm_hyp_vm_is_created(kvm) &&
>>  		    (change == KVM_MR_DELETE || change == KVM_MR_MOVE)) {
>>  			return -EPERM;
>>  		}
>> @@ -2881,9 +2883,14 @@ int kvm_arch_prepare_memory_region(struct kvm *kvm,
>>  
>>  	/*
>>  	 * Prevent userspace from creating a memory region outside of the IPA
>> -	 * space addressable by the KVM guest IPA space.
>> +	 * space addressable by the KVM guest IPA space. Realm shared IPAs alias
>> +	 * the corresponding private IPAs, so Realm memslots must reside entirely
>> +	 * in the lower half of that space.
>>  	 */
>> -	if ((new->base_gfn + new->npages) > (kvm_phys_size(&kvm->arch.mmu) >> PAGE_SHIFT))
>> +	ipa_limit = kvm_phys_size(&kvm->arch.mmu) >> PAGE_SHIFT;
> 
> Not a big deal, but if you resend this series, how about renaming
> ipa_limit to gfn_limit? The current name is a bit confusing to me
> because the value is GFNs rather than bytes.

Yes sure - that makes sense.

Thanks,
Steve

> Thanks,
> Kohei
> 
>> +	if (kvm_vm_is_realm(kvm))
>> +		ipa_limit >>= 1;
>> +	if (new->base_gfn + new->npages > ipa_limit)
>>  		return -EFAULT;
>>  
>>  	/*
>> -- 
>> 2.43.0
>>


