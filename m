Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4C7BD606A327
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 30 Nov 2026 15:41:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=d1oQGCzA;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=VqLg+oj5
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=Ri4GWoNYeQ0vMkc+iOcRLmuu94DIZAFFMxmUf3DBX8k=; b=d1oQGCzA7HwjDZ
	8cLJkJyDHZ7k9w5VewppNKEk9is1GkcrBpDz2yd+LBkqIBi/YHoDrEgm+iiWNiH4ZA/+3c35s8Ao0
	V8eRj2RbkWXDoX1WWc2EZUpJO5GaeZ8bHOQmBc4ysW4AaN8zx7WN00wJfZD+Texq22lY2DhKVy3fm
	oFWTcUraCaPCWI02ys+Swug338ZQxQkCJYI9Nzq2JP6ddWstQLF5UfJYAXvl4v/MSmLJhAXmyictM
	8CFyGJw0pV+92J5FffMKiVyZJPKbdq+/g4fJ9vJNyNFWHp1BfVSSdwMnEqOnNnrjHW/0o3g9FWJEJ
	CStH2lpSc1Fz7Jz1NGpg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xY3V2-00000005433-1Y16;
	Mon, 30 Nov 2026 15:41:04 +0000
Received: from foss.arm.com ([217.140.110.172])
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xY3V0-0000000542i-0xyl
	for linux-arm-kernel@lists.infradead.org;
	Mon, 30 Nov 2026 15:41:03 +0000
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 2AB121595;
	Mon, 30 Nov 2026 07:40:58 -0800 (PST)
Received: from [10.57.35.136] (unknown [10.57.35.136])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id CC3313F86F;
	Mon, 30 Nov 2026 07:40:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1796053261; bh=MUlhsBvW0FvccsONe3yo5FxFxsIucCLTsQFGpgzlnWk=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:From;
	b=VqLg+oj5jm07un5qv49B8ME2kPJehkuHsmxHXhv4XurqOaRWQlU/PWzaxAEDh2tZb
	 KyxEOrYaRteW7Bd6M16xLnIBoxJH9JwiZtgZ6LK+c/kihEARTBN1O32tHorB4sCTAI
	 ZmT/PIDhFdfEiHQ2J3fSVOs1z1ytDPG4IwE8oWSc=
Message-ID: <1570aaaa-87e4-4673-9cda-b2781c3b8d31@arm.com>
Date: Mon, 30 Nov 2026 15:40:55 +0000
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v5 01/11] KVM: arm64: guest_memfd: Drop mmap requirement
 for memslots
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
 Kohei Enju <enju.kohei@fujitsu.com>, Ackerley Tng <ackerleytng@google.com>
References: <20261130142534.219108-1-steven.price@arm.com>
 <20261130142534.219108-2-steven.price@arm.com>
From: Suzuki K Poulose <suzuki.poulose@arm.com>
In-Reply-To: <20261130142534.219108-2-steven.price@arm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261130_074102_355405_98C51FDA 
X-CRM114-Status: GOOD (  18.19  )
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
X-Spam-Status: No, score=-17.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Steven

On 30/11/2026 14:25, Steven Price wrote:
> Arm64 rejects guest_memfd-backed memslots unless generic KVM marks
> them KVM_MEMSLOT_GMEM_ONLY. Without in-place conversion, that flag is
> set for mmap-capable guest_memfd files, reflecting the original arm64
> requirement for userspace-mappable backing.
> 
> Realm VMs also need to bind private-only guest_memfd files, which do
> not support mmap. Their fault path obtains PFNs directly from

We don't want to support private-only guest-memfd for Realms. When we
enable inplace conversion support, all guest-memfd slots become
implicitly GMEM_ONLY, implying if a VMM creates a guest-memfd slot
with a userspace address for shared pages, KVM ignores it and
VMM would be shooting on its foot.

This is true for all architectures with in-place conversion and in
our case CCA is simply turning the switch on. So, please drop this
patch.

Cheers
Suzuki


> guest_memfd through kvm_gmem_get_pfn(), without a userspace mapping.
> Remove the memslot restriction so these files can be used by Realms.
> Userspace remains responsible for supplying backing for shared IPAs.
> 
> Suggested-by: Ackerley Tng <ackerleytng@google.com>
> Fixes: 32e200bd6e44 ("KVM: arm64: Enable support for guest_memfd backed memory")
> Signed-off-by: Steven Price <steven.price@arm.com>
> 
> ---
> Changes since v4:
> - Remove the arm64 memslot check that requires mmap-capable guest_memfd;
>    Realms can use private-only guest_memfd backing.
> ---
>   arch/arm64/kvm/mmu.c | 7 -------
>   1 file changed, 7 deletions(-)
> 
> diff --git a/arch/arm64/kvm/mmu.c b/arch/arm64/kvm/mmu.c
> index 1db10d8d6db7..40e6159f4aed 100644
> --- a/arch/arm64/kvm/mmu.c
> +++ b/arch/arm64/kvm/mmu.c
> @@ -2838,13 +2838,6 @@ int kvm_arch_prepare_memory_region(struct kvm *kvm,
>   	if ((new->base_gfn + new->npages) > (kvm_phys_size(&kvm->arch.mmu) >> PAGE_SHIFT))
>   		return -EFAULT;
>   
> -	/*
> -	 * Only support guest_memfd backed memslots with mappable memory, since
> -	 * there aren't any CoCo VMs that support only private memory on arm64.
> -	 */
> -	if (kvm_slot_has_gmem(new) && !kvm_memslot_is_gmem_only(new))
> -		return -EINVAL;
> -
>   	/* guest_memfd is incompatible with MTE. */
>   	if (kvm_slot_has_gmem(new) && kvm_has_mte(kvm))
>   		return -EINVAL;


