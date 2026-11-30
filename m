Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 532D6606A31C
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 30 Nov 2026 15:41:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=pbHnlYj8;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=fXBW7OLV
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=+XygoXZvTCElu5fOjksYLlx1X5iuAHGiLpxEupkxd7s=; b=pbHnlYj8+YMBYh
	Q3wu15GaEtYAbNUeQP0n/7mtsqnCHkJ19hDSFzU/auapA1jEvZ4YqnNWZnGOb1d+5Rf64nvVR/GtO
	2TSAuSPYMR2T0sa+1JJ9gxsbC/CHFSS0qCSsvqek2FGY17jvpEc38W1uqwnnMnNewuq0HFB2bqgRF
	nnJERYw37bN4kw0k+paZYD9WZcii/m6/9oHaZ7bJiyWqhco5oG8//jcockZm2It4MMy6lsbRlgDGX
	z87A/xlzvGzjx8cud4YkbrFvkjzR58n8OGtOqneT0FRRUVesfcwaT4Ry7xtt9yS01ov6+MiHNn+S+
	1Ww6UCSPn+28dRkCqrBQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xY3VK-0000000545r-24CB;
	Mon, 30 Nov 2026 15:41:22 +0000
Received: from foss.arm.com ([217.140.110.172])
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xY3VI-0000000544z-0A3Y
	for linux-arm-kernel@lists.infradead.org;
	Mon, 30 Nov 2026 15:41:21 +0000
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 8A05D1595;
	Mon, 30 Nov 2026 07:41:16 -0800 (PST)
Received: from [10.57.63.145] (unknown [10.57.63.145])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id 84EF33F86F;
	Mon, 30 Nov 2026 07:41:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1796053279; bh=cpm+dFgip6gRnCRtC/TRNyU6YMq5jJ9WU08QsPSQA9s=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:From;
	b=fXBW7OLV/O2j0wMXo7l9DZsKkFmPI1NRUmh8FTeFJnJzEgFpRUYjdReQcx/vPEM+6
	 +CpR773SuFoHnIryvMvoSq1h/tmVGLgLso1ce+7NqF1zHkH8CcJaFy3HgoycsrHzMI
	 jozFOE11PF63eCld/A0fLiWlQxI8A+9TF3OsdHg0=
Message-ID: <3baa0985-6e66-4c3f-ac7c-fbc313a6a584@arm.com>
Date: Mon, 30 Nov 2026 15:41:10 +0000
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v5 01/11] KVM: arm64: guest_memfd: Drop mmap requirement
 for memslots
To: kvm@vger.kernel.org, kvmarm@lists.linux.dev
Cc: Catalin Marinas <catalin.marinas@arm.com>, Marc Zyngier <maz@kernel.org>,
 Will Deacon <will@kernel.org>, James Morse <james.morse@arm.com>,
 Oliver Upton <oliver.upton@linux.dev>,
 Suzuki K Poulose <suzuki.poulose@arm.com>, Zenghui Yu
 <yuzenghui@huawei.com>, linux-arm-kernel@lists.infradead.org,
 linux-kernel@vger.kernel.org, Joey Gouly <joey.gouly@arm.com>,
 Alexandru Elisei <alexandru.elisei@arm.com>,
 Christoffer Dall <christoffer.dall@arm.com>, Fuad Tabba <tabba@google.com>,
 linux-coco@lists.linux.dev,
 Ganapatrao Kulkarni <gankulkarni@os.amperecomputing.com>,
 Gavin Shan <gshan@redhat.com>, Shanker Donthineni <sdonthineni@nvidia.com>,
 Alper Gun <alpergun@google.com>, "Aneesh Kumar K . V"
 <aneesh.kumar@kernel.org>, Emi Kisanuki <fj0570is@fujitsu.com>,
 Vishal Annapurve <vannapurve@google.com>, WeiLin.Chang@arm.com,
 Lorenzo Pieralisi <lpieralisi@kernel.org>,
 Kohei Enju <enju.kohei@fujitsu.com>, Ackerley Tng <ackerleytng@google.com>
References: <20261130142534.219108-1-steven.price@arm.com>
 <20261130142534.219108-2-steven.price@arm.com>
From: Steven Price <steven.price@arm.com>
Content-Language: en-GB
In-Reply-To: <20261130142534.219108-2-steven.price@arm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261130_074120_165642_153D4246 
X-CRM114-Status: GOOD (  19.75  )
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

On 30/11/2026 14:25, Steven Price wrote:
> Arm64 rejects guest_memfd-backed memslots unless generic KVM marks
> them KVM_MEMSLOT_GMEM_ONLY. Without in-place conversion, that flag is
> set for mmap-capable guest_memfd files, reflecting the original arm64
> requirement for userspace-mappable backing.
> 
> Realm VMs also need to bind private-only guest_memfd files, which do
> not support mmap. Their fault path obtains PFNs directly from
> guest_memfd through kvm_gmem_get_pfn(), without a userspace mapping.
> Remove the memslot restriction so these files can be used by Realms.
> Userspace remains responsible for supplying backing for shared IPAs.
> 
> Suggested-by: Ackerley Tng <ackerleytng@google.com>
> Fixes: 32e200bd6e44 ("KVM: arm64: Enable support for guest_memfd backed memory")
> Signed-off-by: Steven Price <steven.price@arm.com>

Suzuki and I just had a chat, and I think I might have got the wrong end
of the stick with this patch. I think actually this patch can be dropped
altogether. It's not needed for CCA, and I'm now not convinced it's the
right change. But if other's disagree then please chime in!

Thanks,
Steve

> 
> ---
> Changes since v4:
> - Remove the arm64 memslot check that requires mmap-capable guest_memfd;
>   Realms can use private-only guest_memfd backing.
> ---
>  arch/arm64/kvm/mmu.c | 7 -------
>  1 file changed, 7 deletions(-)
> 
> diff --git a/arch/arm64/kvm/mmu.c b/arch/arm64/kvm/mmu.c
> index 1db10d8d6db7..40e6159f4aed 100644
> --- a/arch/arm64/kvm/mmu.c
> +++ b/arch/arm64/kvm/mmu.c
> @@ -2838,13 +2838,6 @@ int kvm_arch_prepare_memory_region(struct kvm *kvm,
>  	if ((new->base_gfn + new->npages) > (kvm_phys_size(&kvm->arch.mmu) >> PAGE_SHIFT))
>  		return -EFAULT;
>  
> -	/*
> -	 * Only support guest_memfd backed memslots with mappable memory, since
> -	 * there aren't any CoCo VMs that support only private memory on arm64.
> -	 */
> -	if (kvm_slot_has_gmem(new) && !kvm_memslot_is_gmem_only(new))
> -		return -EINVAL;
> -
>  	/* guest_memfd is incompatible with MTE. */
>  	if (kvm_slot_has_gmem(new) && kvm_has_mte(kvm))
>  		return -EINVAL;


