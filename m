Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B02F8606A323
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 17 Dec 2026 22:55:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=ZSTp0VQW;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=CsTqHcNS
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=++4TmwHw1xPtx64Ol+HvwIbg1aQY+HbZBsXXjk7dYAA=; b=ZSTp0VQWLMrAEk
	c1hJ0CY+sXAl1ofLYh8lRULguJ0aEANSkR92TMbEggL7uGWtnJ2fInQ7PYC4WF4gTMKSVHB7oEbfR
	jFYHgEtOqFcdwJWQ3xYE5NdDfTJbFU1YnMZ1Sxl3KjYcTv1ieu7ZaHUiJ2cbD3RvCpsurwiTBBoLm
	P7rk1ZKtjVQmJorrztVwM9SXK9sDgBjQEYOV0EItCLH5XGemWmKXmp1X8Tk9+SQqGuzLpXRwtPPTc
	dHkGYKzvtyqLbEIdH/0KO/ehj2alhwI3UGDy7jsq+ACjFGhdxnoMLJ4fsCtOUhhZS2j61/A3Rnn2K
	k8NGArpANafUZCjZPhtg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeKNb-00000000g7f-1OeZ;
	Thu, 17 Dec 2026 22:55:19 +0000
Received: from foss.arm.com ([217.140.110.172])
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeKNX-00000000g6j-3XnX
	for linux-arm-kernel@lists.infradead.org;
	Thu, 17 Dec 2026 22:55:18 +0000
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 5FC3C143D;
	Thu, 17 Dec 2026 14:55:09 -0800 (PST)
Received: from [10.57.32.195] (unknown [10.57.32.195])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id 3B8AC3F628;
	Thu, 17 Dec 2026 14:55:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1797548112; bh=UPkBRB6PHnSyJCShk0Jz6f0r6ZyFkqEyOuwQoU52fNg=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:From;
	b=CsTqHcNSMib3fIHPuyRBYBfiHnyB72sdbCvDyTo6KxZTDPcaZKyXXfa4N2KkcyP++
	 k7bn63QNShI2EtwI2nK3y/E9mMnJpCpKtjwvLXSxrhvxGAs+i0KQAvWJDQTBccDnPz
	 UdxFaq5BbrujSLshwxc2UIJhPio2mASy37XhACFU=
Message-ID: <6bea8903-d3e9-49b3-8fa9-d1859a2dc3f0@arm.com>
Date: Thu, 17 Dec 2026 22:55:06 +0000
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v8 07/12] KVM: arm64: CCA: Destroy RTTs
Content-Language: en-GB
To: Steven Price <steven.price@arm.com>, kvm@vger.kernel.org,
 kvmarm@lists.linux.dev
Cc: Catalin Marinas <catalin.marinas@arm.com>, Marc Zyngier <maz@kernel.org>,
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
 Lorenzo Pieralisi <lpieralisi@kernel.org>,
 Kohei Enju <enju.kohei@fujitsu.com>,
 Jonathan Cameron <jonathan.cameron@oss.qualcomm.com>
References: <20261216161749.161009-1-steven.price@arm.com>
 <20261216161749.161009-8-steven.price@arm.com>
 <b5105b8e-b122-4764-9695-1948bfdf36ef@arm.com>
 <6df3a9c6-6b59-415b-8459-15d6c3546e0a@arm.com>
From: Suzuki K Poulose <suzuki.poulose@arm.com>
In-Reply-To: <6df3a9c6-6b59-415b-8459-15d6c3546e0a@arm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261217_145516_167106_4BC60106 
X-CRM114-Status: GOOD (  15.39  )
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
X-Spam-Status: No, score=-13.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1 autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 17/12/2026 16:16, Steven Price wrote:
> On 17/12/2026 11:11, Suzuki K Poulose wrote:
>> Hi Steven
>>
>> On 16/12/2026 16:17, Steven Price wrote:
>>> The RMM owns the stage 2 page tables for a realm, and KVM must request
>>> that the RMM creates/destroys entries as necessary. The physical pages
>>> to store the page tables are delegated to the realm as required, and can
>>> be undelegated when no longer used.
>>>
>>> Creating new RTTs is the easy part, destroying them is a little more
>>> tricky. The result of realm_rtt_destroy() can be used to effectively
>>> walk the tree and destroy the entries (undelegating pages that were
>>> given to the realm).
>>>
>>> REALM_DESTROY requires no RECs, live mappings, or non-root RTTs. During
>>> stage-2 teardown, mark a NEW or ACTIVE Realm DYING and unmap the
>>> protected
>>> IPA half. Also unmap it when failed activation has already marked the
>>> Realm DEAD. After the RECs have been destroyed, use REALM_TERMINATE to
>>> move the Realm to ZOMBIE, then destroy non-root RTTs before destroying
>>> the RD. Unprotected entries are not live and need no explicit unmap.
>>> On successful teardown, undelegate the root RTTs only after the RD has
>>> gone away. If teardown fails, retain references to root RTT pages that
>>> may still be delegated while releasing host bookkeeping.
>>
>> The patch looks good to me overall. Since we have to repost this in the
>> next cycle, one minor nit below.
>>
>>
>>>
>>> Signed-off-by: Steven Price <steven.price@arm.com>
>>> Reviewed-by: Jonathan Cameron <jonathan.cameron@oss.qualcomm.com>
>>>
>>
>> ...
>>
>>> +
>>>    void kvm_uninit_stage2_mmu(struct kvm *kvm)
>>>    {
>>> -    kvm_free_stage2_pgd(&kvm->arch.mmu);
>>> +    if (kvm_realm_is_created(kvm))
>>> +        kvm_realm_uninit_stage2(&kvm->arch.mmu);
>>> +    else
>>> +        kvm_free_stage2_pgd(&kvm->arch.mmu);
>>
>>
>> ^^^ Could we free the stage2 pgd for Realm in a single place, in
>> kvm_destroy_realm() ? See below.
>>
>>      if (kvm_vm_is_realm(kvm))
>>          kvm_realm_uninit_stage2(&kvm->arch.mmu);
>>      else
>>          kvm_free_stage2_pgd(&kvm->arch.mmu);
>>
> 
> That doesn't handle the cases where kvm_arch_init_vm() can fail after
> allocating the stage2 tables (but before kvm_init_realm()) - in that
> case we don't call kvm_destroy_realm() and it would seem a little odd to
> do so.
> 
> Obviously we could further special case in kvm_arch_init_vm(), but what
> I've got seems neater overall.

Oh, I see. i.e., if the kvm_arch_init_vm() fails, we don't get a 
kvm_arch_destroy_vm() call and thus no kvm_destroy_realm(). Instead
there is only kvm_uninit_stage2_mmu() from the cleanup path.

Yep, I agree, what we have is the cleaner one.

Reviewed-by: Suzuki K Poulose <suzuki.poulose@arm.com>



