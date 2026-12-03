Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9CC56606A33A
	for <linux-arm-kernel@archiver.kernel.org>; Thu,  3 Dec 2026 09:49:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=geWQNCg0;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=XWrUD07N
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=zYy3rSV+KJxrh5rPrsg4hBedEYN4htVuFpm6DVwmvss=; b=geWQNCg05jeYhY
	koXloj+ErBZIaaue7jYRALjyYv//e9HuZcbken8EKJN4de/8A3au1d6tLktj7EhSlBH7bkgRf1YKD
	Ay0rM7Y8X62gXWeEb0+XjinyqQPyvjaBbmBsL4badJjcgN27bOsO/2VQuU/AvSHK2CTdCkl9PApgE
	zdi+f0u+sGInBoHALFhCqBcl2kRB59iqwSTzNGQ47u2piJzsuUmhZAOO4T3WZKsGDDrLSohVEYF5t
	Plw2v0nnORLt07fQ4wj3pvO//9D/sDFFZ7+17EapTxSEXH0Ai/zSYFmKXf9/qlWHVxxo1OeiZh5hz
	I6EvWb0/8gO9lct/xPbQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZ3RY-0000000E3dl-1ta4;
	Thu, 03 Dec 2026 09:49:47 +0000
Received: from foss.arm.com ([217.140.110.172])
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZ3RS-0000000E3a4-1qwW
	for linux-arm-kernel@lists.infradead.org;
	Thu, 03 Dec 2026 09:49:34 +0000
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 5A0C21516;
	Thu,  3 Dec 2026 01:49:26 -0800 (PST)
Received: from [10.0.128.193] (e122027.cambridge.arm.com [10.0.128.193])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id D19F83F7D8;
	Thu,  3 Dec 2026 01:49:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1796291369; bh=+bUy5swivJxY4t2IRUbjE8jXg2u6Maop3gMOIfvC44E=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:From;
	b=XWrUD07NEJ4YgJkHFvG3YV+KZQEvMWqJXcl9OHGRdWCxxg2hJtouKiBoAdquzeAZR
	 cVfWNDP1UNLN1Pff5i7Bi6xlKN5VJ8Tvfoz7lCirIkfsyuMc68AnTY/BzwI2Gfsn6R
	 B9fqdlQaAtSU/JT6FGoZudqF+dlX4zkjtXt/CiBE=
Message-ID: <a1662f0b-0b64-4d0d-9c2a-ede86d246be6@arm.com>
Date: Thu, 3 Dec 2026 09:49:19 +0000
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v5 10/11] KVM: arm64: CCA: Support runtime faulting of
 memory
To: Fuad Tabba <tabba@google.com>
Cc: kvm@vger.kernel.org, kvmarm@lists.linux.dev,
 Catalin Marinas <catalin.marinas@arm.com>, Marc Zyngier <maz@kernel.org>,
 Will Deacon <will@kernel.org>, James Morse <james.morse@arm.com>,
 Oliver Upton <oliver.upton@linux.dev>,
 Suzuki K Poulose <suzuki.poulose@arm.com>, Zenghui Yu
 <yuzenghui@huawei.com>, linux-arm-kernel@lists.infradead.org,
 linux-kernel@vger.kernel.org, Joey Gouly <joey.gouly@arm.com>,
 Alexandru Elisei <alexandru.elisei@arm.com>,
 Christoffer Dall <christoffer.dall@arm.com>, linux-coco@lists.linux.dev,
 Ganapatrao Kulkarni <gankulkarni@os.amperecomputing.com>,
 Gavin Shan <gshan@redhat.com>, Shanker Donthineni <sdonthineni@nvidia.com>,
 Alper Gun <alpergun@google.com>, "Aneesh Kumar K . V"
 <aneesh.kumar@kernel.org>, Emi Kisanuki <fj0570is@fujitsu.com>,
 Vishal Annapurve <vannapurve@google.com>, WeiLin.Chang@arm.com,
 Lorenzo Pieralisi <lpieralisi@kernel.org>,
 Kohei Enju <enju.kohei@fujitsu.com>
References: <20261130142534.219108-1-steven.price@arm.com>
 <20261130142534.219108-11-steven.price@arm.com>
 <CA+EHjTyCzJigqUuQ2HQ1DEPjFKS1AW3JgRrxXP+u+DHfxueTrg@mail.gmail.com>
Content-Language: en-GB
From: Steven Price <steven.price@arm.com>
In-Reply-To: <CA+EHjTyCzJigqUuQ2HQ1DEPjFKS1AW3JgRrxXP+u+DHfxueTrg@mail.gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261203_014933_265261_EDD86544 
X-CRM114-Status: GOOD (  10.63  )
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
X-Spam-Status: No, score=-12.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1 autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 01/12/2026 19:55, Fuad Tabba wrote:
> Hi Steven,
> 
> On Mon, 30 Nov 2026 14:25:31 +0000, Steven Price <steven.price@arm.com> wrote:
> [...]
>> diff --git a/arch/arm64/include/asm/kvm_mmu.h b/arch/arm64/include/asm/kvm_mmu.h
> [...]
>>  static inline void kvm_fault_lock(struct kvm *kvm)
>>  {
>> -        if (is_protected_kvm_enabled())
>> +        if (kvm_vm_hyp_is_distrusting(kvm))
> 
> Could you move the conversions from is_protected_kvm_enabled() to
> kvm_vm_hyp_is_distrusting() into their own patch, with the ptdump one
> from patch 11? That would make it easier to see that they don't change
> anything for pKVM VMs.

Good idea, yes that looks much nicer.

Thanks,
Steve


