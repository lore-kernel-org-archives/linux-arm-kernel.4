Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3EF26606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 14 Dec 2026 19:15:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=P0HbdRE4;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=seO5veTs
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=I2Qg8nbhFBe7/I72/Up/4CY+8exoZTUSK8lL40lrNBQ=; b=P0HbdRE4icIQ+g
	yDrfi10vkVew8yP3w2cUNRcbL3fXgBQkBXYISsdBH13MwJp/VLMbMkxGyQSBzfTZFcwVHIc1gzyyq
	Fx3WdOverX+2BtnzPkB0Xi94x83409pIhgrq+aeftRrgZA6um0KvmQdt/THlKUe+ROFskzIIuqwkK
	e0hgkcoreDBidbw2vFop1OXXsfiBXf7JS0bnGgHD8GmGO9CMXdDCI9WPqQwn2MSFJA7YtbvV8DoUt
	CBhlOPVs9OILzHBFIHLd3HPz/41KfQRf85MlM09qzzGuK+FFrPtofyoE/kWDILthDPbdhjtUzaqrS
	v8nn7/nSt8M1ZbUhQTfg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdBVf-00000008hPY-1Gc6;
	Mon, 14 Dec 2026 19:14:55 +0000
Received: from foss.arm.com ([217.140.110.172])
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdBVc-00000008hP0-13pL
	for linux-arm-kernel@lists.infradead.org;
	Mon, 14 Dec 2026 19:14:54 +0000
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id CCFEC1476;
	Mon, 14 Dec 2026 11:14:45 -0800 (PST)
Received: from [10.57.35.112] (unknown [10.57.35.112])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id D7F863F632;
	Mon, 14 Dec 2026 11:14:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1797275688; bh=hpzHrLE3TJtfTVu1nX3BpXtGmkYXhbPAwDWo2AA+o+w=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:From;
	b=seO5veTs3Aa3A9l9+r+4as4nB8qU/MGgDPVKaT3qpo7S7H6KWUP1zL4NU5+fwbUX4
	 FRXiwqyAMXycLIIr/4/53CwejpvIBqrlayA609/PhsZSuMzECflD7giBiowse7HIX2
	 Dgrenll2mPOBXH1kYoZqtXA7kGNxIbyJb/GK8Blc=
Message-ID: <0d775e01-43fc-412b-ad35-43a6a8267301@arm.com>
Date: Mon, 14 Dec 2026 19:14:43 +0000
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v7 11/11] KVM: arm64: CCA: Add Realm stage-2 MMU
 operations
Content-Language: en-GB
To: Steven Price <steven.price@arm.com>, Fuad Tabba <fuad.tabba@linux.dev>
Cc: kvm@vger.kernel.org, kvmarm@lists.linux.dev,
 linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org,
 linux-coco@lists.linux.dev, Catalin Marinas <catalin.marinas@arm.com>,
 Marc Zyngier <maz@kernel.org>, Will Deacon <will@kernel.org>,
 Oliver Upton <oliver.upton@linux.dev>, James Morse <james.morse@arm.com>,
 Zenghui Yu <yuzenghui@huawei.com>, Joey Gouly <joey.gouly@arm.com>,
 Alexandru Elisei <alexandru.elisei@arm.com>,
 Christoffer Dall <christoffer.dall@arm.com>, Fuad Tabba <tabba@google.com>,
 Ganapatrao Kulkarni <gankulkarni@os.amperecomputing.com>,
 Gavin Shan <gshan@redhat.com>, Shanker Donthineni <sdonthineni@nvidia.com>,
 Alper Gun <alpergun@google.com>, "Aneesh Kumar K . V"
 <aneesh.kumar@kernel.org>, Emi Kisanuki <fj0570is@fujitsu.com>,
 Vishal Annapurve <vannapurve@google.com>, WeiLin.Chang@arm.com,
 Lorenzo Pieralisi <lpieralisi@kernel.org>,
 Kohei Enju <enju.kohei@fujitsu.com>,
 Jonathan Cameron <jonathan.cameron@oss.qualcomm.com>
References: <20261210110722.31693-1-steven.price@arm.com>
 <20261210110722.31693-12-steven.price@arm.com>
 <20261214085807.3421539-1-fuad.tabba@linux.dev>
 <021eb1ea-12cd-4f55-8706-dad231bd58a0@arm.com>
From: Suzuki K Poulose <suzuki.poulose@arm.com>
In-Reply-To: <021eb1ea-12cd-4f55-8706-dad231bd58a0@arm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261214_111452_437353_95B5D7CA 
X-CRM114-Status: UNSURE (   8.85  )
X-CRM114-Notice: Please train this message.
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
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1 autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 14/12/2026 13:52, Steven Price wrote:
> On 14/12/2026 08:58, Fuad Tabba wrote:
>> Hi Steven, Suzuki,
>>
>> On Thu, 10 Dec 2026 11:07:21 +0000, Steven Price <steven.price@arm.com> wrote:
>> [...]
>>> diff --git a/arch/arm64/kvm/mmu.c b/arch/arm64/kvm/mmu.c
>> [...]
>>> @@ -2753,6 +2786,10 @@ int kvm_handle_guest_abort(struct kvm_vcpu *vcpu)
>>>   	VM_BUG_ON(ipa >= kvm_phys_size(mmu));
>>>
>>>   	if (esr_fsc_is_access_flag_fault(esr)) {
>>> +		if (WARN_ON_ONCE(kvm_vm_is_realm(kvm))) {
>>> +			ret = -EINVAL;
>>> +			goto out_unlock;
>>> +		}
>>>   		handle_access_fault(vcpu, fault_ipa);
>>>   		ret = 1;
>>>   		goto out_unlock;
>>
>> Could you check kvm_vm_is_protected(kvm) here instead? Protected guests
>> in pKVM don't take stage-2 access-flag faults either, and
>> pkvm_pgtable_stage2_mkyoung() only warns while kvm_handle_guest_abort()
>> still returns 1.
> 
> Ack. I wasn't entirely sure whether pKVM could in theory handle
> access-flag faults. But I'm happy to change it.
> 

Please could we keep this as a preparatory patch on its own ?

Cheers
Suzuki

> Thanks,
> Steve
> 


