Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D77BA606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Tue,  8 Dec 2026 10:54:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=yQRiq/Wi;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=Yenv0iou
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=Cgvh1cTTiLzW7HpNBkaJBRU7BU20Eerq/kFLGCKWmzA=; b=yQRiq/WiLQeOhlleybr6U+tmim
	eFjnM3ApEcRpXV12gh/llaGd6yqjI3MXSsyA5CLKePhqnZSjMDGjkOaayfDGMUrT4XRFIvqzhcyut
	xQlN6wffVqBKmsEIIvZkmL4CIuXnvBidzhKAn5MLkxL1vppmUGeirO4u9beoEYgorJgfsmoEjVlZH
	33FH264Nm/aP6TjorqLcRNcaRaM1pmNWiZO9QwIwRCyT+YfOtbkeyWaWKuxXpaRaYpqpNEOYB0L4Z
	nqOeZpdVXtHD1j+2w54+B4yp8G1m7d7YjQkl/gQ+lX3wXh5POEju9/oBxR5mUX2xz04m+E/dtNwfs
	B02mwnwA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaspq-00000008osi-2ISO;
	Tue, 08 Dec 2026 10:54:14 +0000
Received: from foss.arm.com ([217.140.110.172])
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaspm-00000008os1-2XNe
	for linux-arm-kernel@lists.infradead.org;
	Tue, 08 Dec 2026 10:54:12 +0000
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 9D5121476;
	Tue,  8 Dec 2026 02:54:04 -0800 (PST)
Received: from thinkpad-e142931.arm.com (usa-sjc-imap-foss1.foss.arm.com [10.121.207.14])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id 3C8343F86F;
	Tue,  8 Dec 2026 02:54:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1796727247; bh=Qlh6n3koUQKl0HjHV5VE7JcNSbNSRsvseKnQGOdPynY=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:From;
	b=Yenv0iouXJ9DO5PTQJ1nBFBWtvJvNuXl9CePco6OSiaVLIor4POrgFYyWM4OY0Uf0
	 HjO1QYJ98i4VvXBgOJcAAWhgp75PDPagJaa6cmr4BHeluqDfrfVJz5iJ8AlITVl/tH
	 KGJkIaUXhrOL4cQo+/jIIClRGqNXi1DhavowWFXE=
Date: Tue, 8 Dec 2026 10:53:55 +0000
From: Wei-Lin Chang <weilin.chang@arm.com>
To: Colton Lewis <coltonlewis@google.com>, Marc Zyngier <maz@kernel.org>, 
	Oliver Upton <oupton@kernel.org>
Cc: Fuad Tabba <fuad.tabba@linux.dev>, Joey Gouly <joey.gouly@arm.com>, 
	Steffen Eiden <seiden@linux.ibm.com>, Suzuki K Poulose <suzuki.poulose@arm.com>, 
	Zenghui Yu <yuzenghui@huawei.com>, Catalin Marinas <catalin.marinas@arm.com>, 
	Will Deacon <will@kernel.org>, Mark Rutland <mark.rutland@arm.com>, kvmarm@lists.linux.dev, 
	linux-arm-kernel@lists.infradead.org, kvm@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v3 1/2] KVM: arm64: nv: Remove unmapped guest stage-2
 mapping entries
Message-ID: <bbkmswyluqtjcnmxgozbrmkz2f74vpxymfs52ouemncdgag2mo@hrehcmfew2l4>
References: <20261202001335.2306714-1-coltonlewis@google.com>
 <20261202001335.2306714-2-coltonlewis@google.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261202001335.2306714-2-coltonlewis@google.com>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261208_025410_805876_BC39F055 
X-CRM114-Status: GOOD (  27.93  )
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
X-Spam-Status: No, score=-16.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, Dec 02, 2026 at 12:13:34AM +0000, Colton Lewis wrote:
> kvm_pgtable_stage2_unmap_tracked() can be called with a size smaller than
> a tracked block mapping (for example, from a TLBI RIPAS2E1IS range or a
> TLBI IPAS2E1IS with a 4kB TTL hint on a 2MB block).
> kvm_pgtable_stage2_unmap() clears the entire block in the shadow stage-2
> page table, but kvm_remove_guest_s2_mappings() only removes tracking
> entries fully enclosed by the unmap range, leaving a stale
> kvm_guest_s2_mapping entry behind in guest_s2_mappings.
> 
> Partially overlapping entries cannot be removed unconditionally, because
> the tracked range may instead contain smaller page mappings in a child
> table (such as under dirty logging) that remain valid outside the
> unmapped range.
> 
> On a partial overlap, look up nested_start in the shadow page table with
> kvm_pgtable_get_leaf() and remove the tracking entry when no valid PTE or
> child table remains at its tracked granule size (!kvm_pte_valid(pte) &&
> kvm_granule_size(level) >= map_size). Since kvm_pgtable_stage2_unmap()
> has already unlinked any empty child tables, a single lookup at
> nested_start is enough to tell whether the entire tracked range is empty.
> 
> Fixes: 5491980c1a41 ("KVM: arm64: nv: Track guest stage-2 mapping removal")
> Signed-off-by: Colton Lewis <coltonlewis@google.com>
> ---
>  arch/arm64/kvm/nested.c | 37 ++++++++++++++++++++++++++++++++-----
>  1 file changed, 32 insertions(+), 5 deletions(-)
> 
> diff --git a/arch/arm64/kvm/nested.c b/arch/arm64/kvm/nested.c
> index 78d5b18dbd2d6..3dcf2ea54873e 100644
> --- a/arch/arm64/kvm/nested.c
> +++ b/arch/arm64/kvm/nested.c
> @@ -928,6 +928,27 @@ void kvm_record_guest_s2_mapping(struct kvm_s2_mmu *mmu, gpa_t canonical_ipa,
>  	interval_tree_insert(&mapping->canonical, &kvm->arch.mmu.guest_s2_mappings);
>  }
>  
> +/*
> + * Each tracked range [nested_start, nested_start + map_size - 1] is aligned
> + * to one host stage-2 granule. After kvm_pgtable_stage2_unmap() unlinks any
> + * empty child tables, an invalid leaf at or above that granule level means
> + * neither a block mapping nor a child table remains in the tracked range.
> + */
> +static bool guest_s2_mapping_unmapped(struct kvm_s2_mmu *mmu,
> +				      gpa_t nested_start, size_t map_size)
> +{
> +	kvm_pte_t pte;
> +	s8 level;
> +
> +	if (!mmu->pgt)
> +		return true;
> +
> +	if (kvm_pgtable_get_leaf(mmu->pgt, nested_start, &pte, &level, 0))
> +		return false;
> +
> +	return !kvm_pte_valid(pte) && kvm_granule_size(level) >= map_size;

Nice, I did not recognize we can check the level returned from the walk
while considering this method.

> +}
> +
>  void kvm_remove_guest_s2_mappings(struct kvm_s2_mmu *mmu, gpa_t nipa,
>  				  size_t size)
>  {
> @@ -944,18 +965,24 @@ void kvm_remove_guest_s2_mappings(struct kvm_s2_mmu *mmu, gpa_t nipa,
>  
>  	node = interval_tree_iter_first(&mmu->guest_s2_mappings, nipa, nipa_end);
>  	while (node) {
> -		unsigned long nested_start;
> +		unsigned long nested_start, nested_end;
> +		size_t map_size;
>  
>  		next = interval_tree_iter_next(node, nipa, nipa_end);
>  		mapping = container_of(node, struct kvm_guest_s2_mapping,
>  				       nested);
>  		/*
> -		 * Tracking must be conservative on removal, only remove
> -		 * mappings that are within the unmap range.
> +		 * Remove the tracking entry if it is fully enclosed by the
> +		 * unmap range, or if a partial unmap left no shadow mappings
> +		 * anywhere in its tracked range.
>  		 */
>  		nested_start = s2_mapping_to_nested_start(mapping);
> -		if (nipa <= nested_start && nipa_end >= mapping->nested.last) {
> -			interval_tree_remove(&mapping->nested, &mmu->guest_s2_mappings);
> +		nested_end = mapping->nested.last;
> +		map_size = nested_end - nested_start + 1;
> +		if ((nipa <= nested_start && nipa_end >= nested_end) ||
> +		    guest_s2_mapping_unmapped(mmu, nested_start, map_size)) {
> +			interval_tree_remove(&mapping->nested,
> +					     &mmu->guest_s2_mappings);
>  			interval_tree_remove(&mapping->canonical,
>  					     &kvm->arch.mmu.guest_s2_mappings);
>  			kfree(mapping);
> -- 
> 2.56.1.911.g883d8bcb20-goog
> 

Reviewed-by: Wei-Lin Chang <weilin.chang@arm.com>

Thanks,
Wei-Lin Chang


