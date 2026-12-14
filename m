Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5D375606A33F
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 14 Dec 2026 13:52:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=JqLhId+y;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=N4447fFF
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=ivlx0aPe/BqS0pPzjz0sRJDERYf+4qPQPb4Un6UQLys=; b=JqLhId+yWxxHmP
	xaRJcmGpPOCymSguXXuI4KU30IYN7OSjtLIvsIMgbIqeaFAaBwsdngSzk2rMCoJ/xDPfhwAyyESor
	XZcmmt36rv4fKmfBO9omGmw7UmfJlwEpltZ5/x9fDqYVSZvKWABdapKjvDhkufHyiS0Hz9si/x+sX
	7X+TpLwE5wU9/6t+HIb/nZpy/vEDrXbuBo2pcu8Ph29pkNxt1cvXORWgYVY1gdPVRQtNebuuR3O/S
	ZCphzsKnSsJyjF1kqD+YvelSSyRmtDYBcpBlcQe0Ma4BRMb7EsWojhzWbakHThJ5vAEQSg8tisimp
	6elw6ChGce/BVyEQmqCg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd6TM-00000007kG7-2uvj;
	Mon, 14 Dec 2026 13:52:13 +0000
Received: from foss.arm.com ([217.140.110.172])
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd6TJ-00000007kF5-3r2x
	for linux-arm-kernel@lists.infradead.org;
	Mon, 14 Dec 2026 13:52:11 +0000
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 5A452143D;
	Mon, 14 Dec 2026 05:52:06 -0800 (PST)
Received: from [10.57.34.193] (unknown [10.57.34.193])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id 25B533F9A2;
	Mon, 14 Dec 2026 05:52:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1797256329; bh=BS0qNHYhcxq5RZ4VjRybcnPdxYMvYKk1MjvNbnCHdTA=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:From;
	b=N4447fFFC0A9inZ3C8XybexY5Y/q+gZh6Yi76g/5EnUvbJBrLJBHnbHDngmhqS4X5
	 c1VaaSfBtzXrtehScSZZc3ZPSgsKPwdAYkHY8FM2EF5keiaW6E0Fi4Qo4hrpEv8/+A
	 umgBoz/lCRh6uQJ8sdbaojEE1VBdYdqDSUzmOIGI=
Message-ID: <94091fe5-5c55-463d-9746-256cc7b742ca@arm.com>
Date: Mon, 14 Dec 2026 13:52:02 +0000
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v7 11/11] KVM: arm64: CCA: Add Realm stage-2 MMU
 operations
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
 Lorenzo Pieralisi <lpieralisi@kernel.org>,
 Jonathan Cameron <jonathan.cameron@oss.qualcomm.com>
References: <20261210110722.31693-1-steven.price@arm.com>
 <20261210110722.31693-12-steven.price@arm.com>
 <ax9GfB2FzFtkRe9h@FCCLS0092175.localdomain>
From: Steven Price <steven.price@arm.com>
Content-Language: en-GB
In-Reply-To: <ax9GfB2FzFtkRe9h@FCCLS0092175.localdomain>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261214_055210_038965_5EF0ACC1 
X-CRM114-Status: GOOD (  19.31  )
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
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 14/12/2026 01:39, Kohei Enju wrote:
> On 12/10 11:07, Steven Price wrote:
>> From: Suzuki K Poulose <suzuki.poulose@arm.com>
>>
>> Register the Realm stage-2 MMU operations now that the RMM mapping
>> and unmapping helpers are available. Route unmapping through the
>> RMM, and use the Realm-specific fault handler for Realm memory faults.
>>
>> The RMM handles TLB invalidation when stage-2 mappings change, so
>> the host has no separate TLB flush to perform. Realm stage-2 does
>> not support access flags, including for shared IPAs.
>>
>> Realm teardown destroys non-root RTTs through RMI, so the Realm
>> stage-2 destruction callback frees only the root RTT pages.
>>
>> Signed-off-by: Suzuki K Poulose <suzuki.poulose@arm.com>
>> Signed-off-by: Steven Price <steven.price@arm.com>
>> Reviewed-by: Jonathan Cameron <jonathan.cameron@oss.qualcomm.com>
> 
> I have a few questions and comments below, but this looks good to me either way.
> Reviewed-by: Kohei Enju <enju.kohei@fujitsu.com>
> 
>> [...]
>> @@ -2753,6 +2786,10 @@ int kvm_handle_guest_abort(struct kvm_vcpu *vcpu)
>>  	VM_BUG_ON(ipa >= kvm_phys_size(mmu));
>>  
>>  	if (esr_fsc_is_access_flag_fault(esr)) {
>> +		if (WARN_ON_ONCE(kvm_vm_is_realm(kvm))) {
> 
> How about adding a short comment above the WARN_ON_ONCE() explaining why
> a stage-2 access flag fault is unexpected for Realms? That detail is
> already in the commit message, so this might be considered redundant, but
> it would be helpful for readers.

No that's a good idea - it's a pain having to find a commit message that
understand the code - much better to have it as a comment as well.

>> +			ret = -EINVAL;
> 
> This is very minor, but is there any particular reason to return -EINVAL
> here? If not, I think -EFAULT would be more consistent with the earlier
> unsupported FSC handling.

No specific reason. I'll change it to be more consistent.

Thanks,
Steve

>> +			goto out_unlock;
>> +		}
>>  		handle_access_fault(vcpu, fault_ipa);
>>  		ret = 1;
>>  		goto out_unlock;


