Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C5FB9606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 17 Dec 2026 11:12:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=yS/YrnGh;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=e5Ybvep/
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=uy36XY212D4llzTyBXs27xOIu+3tC0d6QxwpF8H9pXI=; b=yS/YrnGhms7O+8
	O3vD5GLADCpEXWcEDwcqN5UCGFHJB7w4FyYEq190OWvwuDEfuUljbPuBulHkol+6aggcDWyxBSh0p
	yDa9FlsF3C6EVsbxu0z6Z9L0P0wdF1OlO4O9dBJQ8aBTz094S12/fusP5xDsYMxANMetC3WXDvk+Z
	1lYEx9oU/2UsyxIFSslxOY0bjwz1Iny1ebN4rY8SSt5nNiuhxGnkyVoIo8q1niTovNJaMOZgRDcRH
	2vje+Kks4hG5+6uJo5aeLlwYF+Z/YsZFu1MsQ82f1EwXxK0ZJgfaH+pVy84jXXvwBCpbCq7X5NMtx
	r9WfSru9bHliAEk3iX8w==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xe9Oy-0000000GWG0-2Hc4;
	Thu, 17 Dec 2026 11:12:00 +0000
Received: from foss.arm.com ([217.140.110.172])
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xe9Ov-0000000GWDr-2go3
	for linux-arm-kernel@lists.infradead.org;
	Thu, 17 Dec 2026 11:11:58 +0000
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 8AAFD1476;
	Thu, 17 Dec 2026 03:11:53 -0800 (PST)
Received: from [10.57.34.6] (unknown [10.57.34.6])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id A3A023F86F;
	Thu, 17 Dec 2026 03:11:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1797505916; bh=bLWpXWU88BC2FaT3Zj3sN9t1AFAmzjnAPJ0Ydc2A/TY=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:From;
	b=e5Ybvep/BRGDAnqvcYGtRW2w4qm/QIUMqsDtYAD4aNPh0QWF6gpet24gl3820iynB
	 +nSSOKDtMKVWtmIYwVRwsW1CVqbMb4aLJPmu3mlpi8IvhVrg/kTwfKN/k2xI5m7iKg
	 f/lFcg0XJrZDBJINXCvAixfCQR6dy2tKJehUTmNI=
Message-ID: <b5105b8e-b122-4764-9695-1948bfdf36ef@arm.com>
Date: Thu, 17 Dec 2026 11:11:51 +0000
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
From: Suzuki K Poulose <suzuki.poulose@arm.com>
In-Reply-To: <20261216161749.161009-8-steven.price@arm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261217_031157_781089_B4DC2CF4 
X-CRM114-Status: GOOD (  18.25  )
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

Hi Steven

On 16/12/2026 16:17, Steven Price wrote:
> The RMM owns the stage 2 page tables for a realm, and KVM must request
> that the RMM creates/destroys entries as necessary. The physical pages
> to store the page tables are delegated to the realm as required, and can
> be undelegated when no longer used.
> 
> Creating new RTTs is the easy part, destroying them is a little more
> tricky. The result of realm_rtt_destroy() can be used to effectively
> walk the tree and destroy the entries (undelegating pages that were
> given to the realm).
> 
> REALM_DESTROY requires no RECs, live mappings, or non-root RTTs. During
> stage-2 teardown, mark a NEW or ACTIVE Realm DYING and unmap the protected
> IPA half. Also unmap it when failed activation has already marked the
> Realm DEAD. After the RECs have been destroyed, use REALM_TERMINATE to
> move the Realm to ZOMBIE, then destroy non-root RTTs before destroying
> the RD. Unprotected entries are not live and need no explicit unmap.
> On successful teardown, undelegate the root RTTs only after the RD has
> gone away. If teardown fails, retain references to root RTT pages that
> may still be delegated while releasing host bookkeeping.

The patch looks good to me overall. Since we have to repost this in the
next cycle, one minor nit below.


> 
> Signed-off-by: Steven Price <steven.price@arm.com>
> Reviewed-by: Jonathan Cameron <jonathan.cameron@oss.qualcomm.com>
> 

...

> +
>   void kvm_uninit_stage2_mmu(struct kvm *kvm)
>   {
> -	kvm_free_stage2_pgd(&kvm->arch.mmu);
> +	if (kvm_realm_is_created(kvm))
> +		kvm_realm_uninit_stage2(&kvm->arch.mmu);
> +	else
> +		kvm_free_stage2_pgd(&kvm->arch.mmu);


^^^ Could we free the stage2 pgd for Realm in a single place, in 
kvm_destroy_realm() ? See below.

	if (kvm_vm_is_realm(kvm))
		kvm_realm_uninit_stage2(&kvm->arch.mmu);
	else
		kvm_free_stage2_pgd(&kvm->arch.mmu);


>   	kvm_mmu_free_memory_cache(&kvm->arch.mmu.split_page_cache);
>   }
>   

...

> @@ -351,26 +484,58 @@ void kvm_destroy_realm(struct kvm *kvm)
>   {
>   	struct realm *realm = &kvm->arch.realm;
>   	size_t pgd_size = kvm_pgtable_stage2_pgd_size(kvm->arch.mmu.vtcr);
> +	phys_addr_t pgd_phys;
> +	phys_addr_t phys;
> +
> +	/*
> +	 * Serialize final Realm destruction with Realm creation and stage-2 unmapping,

minor nit: s/stage-2 unmapping/stage-2 tear down/ ?

This could be confused with stage2 unmapping triggered by other things 
(e.g., conversions)


> +	 * which also access Realm state under config_lock.
> +	 */
> +	mutex_lock(&kvm->arch.config_lock);
>   
>   	if (!kvm_realm_is_created(kvm))
>   		goto out_free_sro;

goto out_free_pgd;

...

> +out_free_pgd:
> +	/* Release host bookkeeping and any unreferenced root RTT pages. */
> +	kvm_free_stage2_pgd(&kvm->arch.mmu);
>   out_free_sro:
>   	kfree(realm->sro);
>   	realm->sro = NULL;
> +	mutex_unlock(&kvm->arch.config_lock);
>   }
>   
>   int kvm_init_realm(struct kvm *kvm)

With that

Reviewed-by: Suzuki K Poulose <suzuki.poulose@arm.com>


