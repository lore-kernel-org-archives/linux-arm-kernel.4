Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 74A5A606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 17 Dec 2026 14:48:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=jIoC8ko1;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=eC8AxDv4
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=f9qOfzFenWR3XgvzgkjDLB8qFclxd2g8i5Me31gNhSs=; b=jIoC8ko1LtGKD69D30SpiGWlws
	7yRtslra97kJTt9oy46Ra+boPaiUsCUOYuSJTyZoGmLA3ucVcULt1WTjhWPZchX4Na4oi8zhrM5ot
	Z+AmLlrrqujqvAKK9lk9Us/3O5MDPwH6Re0ir/PEuczoYgLDImR/SjnG0gdMT1RvAmQWCmWqG2NrI
	C1GN5jHwyl9gk1Lx1HgY1dp+hwx0PS3gkCTsKs5VCol6bqx8IJBQohykfmqWLbRhVSJHZVej3hrtc
	4sIp1o7MczgUIHE7amhdMBSVBCbj3ijJr55R6DLDDVLGpN/zifZiJ4y3ejlbkteDBYhB6fMHwJ85E
	Z12nzVFQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeCmn-0000000H7SC-28zR;
	Thu, 17 Dec 2026 14:48:49 +0000
Received: from foss.arm.com ([217.140.110.172])
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeCmk-0000000H7Rd-3qtp
	for linux-arm-kernel@lists.infradead.org;
	Thu, 17 Dec 2026 14:48:48 +0000
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 091951476;
	Thu, 17 Dec 2026 06:48:43 -0800 (PST)
Received: from arm.com (usa-sjc-mx-foss1.foss.arm.com [172.31.20.19])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id 39DAF3F628;
	Thu, 17 Dec 2026 06:48:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1797518925; bh=Z8oMygz0rHKkdNBZJHwe9yQ6nMw+Yg9gOGKmQfV0gyM=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:From;
	b=eC8AxDv4o9DAFHtpbh/EJxIwgVJadfo8peoMaDaYKfSaRZu3QOyHrCc+G7gsywMfp
	 xS6aarIf53wsMnbrUQ6HlGnbiTyq4xdFTNoPonJnCRxj40Q9jKBMbWC3GC4lNwniZ/
	 MVuT2vbzqKahdhd6wwoAwMaNZD4CZnws0LbxOQHk=
Date: Thu, 17 Dec 2026 14:48:40 +0000
From: Catalin Marinas <catalin.marinas@arm.com>
To: Fuad Tabba <fuad.tabba@linux.dev>
Cc: Marc Zyngier <maz@kernel.org>, Oliver Upton <oupton@kernel.org>,
	Joey Gouly <joey.gouly@arm.com>,
	Steffen Eiden <seiden@linux.ibm.com>,
	Suzuki K Poulose <suzuki.poulose@arm.com>,
	Zenghui Yu <yuzenghui@huawei.com>, Will Deacon <will@kernel.org>,
	Mark Rutland <mark.rutland@arm.com>,
	Steven Price <steven.price@arm.com>,
	Peter Collingbourne <peter@pcc.me.uk>,
	Cornelia Huck <cohuck@redhat.com>,
	linux-arm-kernel@lists.infradead.org, kvmarm@lists.linux.dev,
	linux-kernel@vger.kernel.org, Fuad Tabba <tabba@google.com>,
	stable@vger.kernel.org
Subject: Re: [PATCH] KVM: arm64: Set PG_mte_tagged before copying MTE tags
 from userspace
Message-ID: <ayP2SLAwiqI9zdOa@arm.com>
References: <20261124110213.587871-1-fuad.tabba@linux.dev>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261124110213.587871-1-fuad.tabba@linux.dev>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261217_064846_996893_A1E19D4E 
X-CRM114-Status: GOOD (  19.65  )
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
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, Nov 24, 2026 at 11:02:13AM +0000, Fuad Tabba wrote:
> KVM_ARM_MTE_COPY_TAGS takes PG_mte_lock on a page's first tagging, and
> sets PG_mte_tagged only after copying the tags in from userspace.
> However, that copy faults on the same page if the VMM passes a PROT_MTE
> mapping of the page as the tags buffer. The fault then spins forever in
> mte_sync_tags(), waiting for PG_mte_tagged to be set.
> 
> Call sanitise_mte_tags() before the copy, so that PG_mte_tagged is
> already set if the copy faults. The ioctl calls it holding a reference
> on the page rather than kvm->mmu_lock, and either keeps the page from
> being freed. A racing vCPU fault or __set_ptes() then finds the page
> tagged and doesn't touch its tags. The guest and the VMM can read
> cleared tags from the page until the copy finishes.
> 
> Fixes: d77e59a8fccde ("arm64: mte: Lock a page for MTE tag initialisation")
> Reported-by: Catalin Marinas <catalin.marinas@arm.com>
> Closes: https://lore.kernel.org/all/auPCV6VdMEz4uZkK@arm.com/
> Cc: stable@vger.kernel.org
> Signed-off-by: Fuad Tabba <fuad.tabba@linux.dev>

Completely forgot about this.

> diff --git a/arch/arm64/kvm/mmu.c b/arch/arm64/kvm/mmu.c
> index a0d4981ebb998..9365d83a646d7 100644
> --- a/arch/arm64/kvm/mmu.c
> +++ b/arch/arm64/kvm/mmu.c
> @@ -1598,11 +1598,10 @@ static int get_vma_page_shift(struct vm_area_struct *vma)
>   * able to see the page's tags and therefore they must be initialised first. If
>   * PG_mte_tagged is set, tags have already been initialised.
>   *
> - * Must be called with kvm->mmu_lock held to ensure the memory remains mapped
> - * while the tags are zeroed.
> + * The caller must hold kvm->mmu_lock or a reference on the page, so that the
> + * page isn't freed while the tags are zeroed.
>   */
> -static void sanitise_mte_tags(struct kvm *kvm, kvm_pfn_t pfn,
> -			      unsigned long size)
> +void sanitise_mte_tags(struct kvm *kvm, kvm_pfn_t pfn, unsigned long size)

Nit: since it's no longer static, should we add some kvm_ prefix? Well,
it wouldn't be the first arm64 KVM function without a prefix. Either
way:

Reviewed-by: Catalin Marinas <catalin.marinas@arm.com>

