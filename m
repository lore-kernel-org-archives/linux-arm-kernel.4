Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8AADE606A31F
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 31 Dec 2026 22:33:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=nR84PXau;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=upxv6Pa0
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=hYttthIvwfkUdaxxiZ7W2CGxtS3RHOBSbJmAa1zVd7k=; b=nR84PXaucJAhiEASEb+ti2Orcb
	KDPHTCSdABd1J9rynBnCHjFP4Y9hSRVul6VLHx+FYo5Nc0aX7Jj7sk6TbqunrpFEV37qWMwL9xS+4
	UnSMVpjintFHKCC/RGBhy0t6QEeMrimAVWjt9MRzxrfQL8pt2eNSrG3EGPhi3SMF39OXf51X6vQDj
	JDVAjELCQLHC6CUfcC81Bao75DHT3laEYP4aBCxWuqpa3ykiMkfvhcGXSIKBvPS+zQ3uCBSXyhPig
	Ml2tLuLuLivbcOBR5msQcUMxJSWODuFepKLXjmvcrPeLu5vrPzQJLonCM8uzo/e+WiFktOiteP2f8
	nUPMoPAw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.3 #2 (Red Hat Linux))
	id 1xjOiW-00000000b4D-0j1Q;
	Thu, 31 Dec 2026 22:33:52 +0000
Received: from foss.arm.com ([217.140.110.172])
	by bombadil.infradead.org with esmtp (Exim 4.100.3 #2 (Red Hat Linux))
	id 1xjOiT-00000000b3o-05Jo
	for linux-arm-kernel@lists.infradead.org;
	Thu, 31 Dec 2026 22:33:50 +0000
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id A86F7497;
	Thu, 31 Dec 2026 14:33:41 -0800 (PST)
Received: from thinkpad-e142931.arm.com (usa-sjc-imap-foss1.foss.arm.com [10.121.207.14])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id 9B61F3F632;
	Thu, 31 Dec 2026 14:33:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1798756424; bh=T4NT3P+D+JzM1XI0MNwj8X3t4hgvbdNqE2je1SdxG4E=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:From;
	b=upxv6Pa04+uVvFNlJzA9f2cacDf6wE/A9BZM9wLvgfqRNFbjlRS4PY5b1v6NWdxXC
	 zuhyJHoHIEp8zNQ/OXiS/wcmPPhrBgui87N28gnNCJ+XTTg/mbFqqho6cwl403x7NS
	 dPJWqNgW5yzPoohuDrxJLo3tc03+xNij1fT6AGEo=
Date: Thu, 31 Dec 2026 22:33:25 +0000
From: Wei-Lin Chang <weilin.chang@arm.com>
To: Steven Price <steven.price@arm.com>, kvm@vger.kernel.org, 
	kvmarm@lists.linux.dev
Cc: Catalin Marinas <catalin.marinas@arm.com>, 
	Marc Zyngier <maz@kernel.org>, Will Deacon <will@kernel.org>, James Morse <james.morse@arm.com>, 
	Oliver Upton <oliver.upton@linux.dev>, Suzuki K Poulose <suzuki.poulose@arm.com>, 
	Zenghui Yu <yuzenghui@huawei.com>, linux-arm-kernel@lists.infradead.org, 
	linux-kernel@vger.kernel.org, Joey Gouly <joey.gouly@arm.com>, 
	Alexandru Elisei <alexandru.elisei@arm.com>, Christoffer Dall <christoffer.dall@arm.com>, 
	Fuad Tabba <tabba@google.com>, linux-coco@lists.linux.dev, 
	Ganapatrao Kulkarni <gankulkarni@os.amperecomputing.com>, Gavin Shan <gshan@redhat.com>, 
	Shanker Donthineni <sdonthineni@nvidia.com>, Alper Gun <alpergun@google.com>, 
	"Aneesh Kumar K . V" <aneesh.kumar@kernel.org>, Emi Kisanuki <fj0570is@fujitsu.com>, 
	Vishal Annapurve <vannapurve@google.com>, Lorenzo Pieralisi <lpieralisi@kernel.org>, 
	Kohei Enju <enju.kohei@fujitsu.com>, Jonathan Cameron <jonathan.cameron@oss.qualcomm.com>
Subject: Re: [PATCH v8 07/12] KVM: arm64: CCA: Destroy RTTs
Message-ID: <6zgryly4ky2yapmnkoj6xwlpznctwbx673ntq3rdwl4lncvarm@oa4a4zqq6fsb>
References: <20261216161749.161009-1-steven.price@arm.com>
 <20261216161749.161009-8-steven.price@arm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261216161749.161009-8-steven.price@arm.com>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261231_143349_244396_395E24C3 
X-CRM114-Status: GOOD (  32.06  )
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
X-Spam-Status: No, score=-16.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, Dec 16, 2026 at 04:17:41PM +0000, Steven Price wrote:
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
> 
> Signed-off-by: Steven Price <steven.price@arm.com>
> Reviewed-by: Jonathan Cameron <jonathan.cameron@oss.qualcomm.com>
> 
> ---
> Changes since v7:
> - Move the DYING transition and protected IPA unmap into stage-2
>   teardown. Yield during the RTT walk and retain page-table
>   accounting for root RTT pages pinned on teardown errors.
> - Define the protected IPA helper before its first use in this patch.
> 
> Changes since v6:
> - Serialize final teardown with config_lock. On teardown errors,
>   retain references to root RTT pages that may remain delegated while
>   releasing the host stage-2 bookkeeping. Correct the RTT walk at
>   the end of a partial range.
> 
> Changes since v5:
> - Place RTT teardown after the mapping helpers it calls. Use the
>   Realm unmap helper directly during destruction.
> 
> Changes since v4:
> - Clarify Realm liveness and drop the stale start-level explanation.
> - Fold the RTT destroy wrapper, use a scoped mutex guard, and unmap
>   only private mappings during teardown.
> 
> Changes since v3:
> - Match VTCR's minimum of two stage-2 levels for Realm RTTs.
> - Use explicit config_lock cleanup in Realm destruction.
> 
> Changes since v2:
> - Use the actual stage-2 start level and correct the RTT skip
>   granularity. Free SRO state on final teardown errors.
> 
> Changes since v1:
> - Tear down created Realms in both NEW and ACTIVE states. Fix the
>   RTT start level, page accounting on failed undelegation, and
>   handling of RTT granules returned by RMI.
> ---
>  arch/arm64/include/asm/kvm_rmi.h |   9 ++
>  arch/arm64/kvm/mmu.c             |  16 ++-
>  arch/arm64/kvm/rmi.c             | 171 ++++++++++++++++++++++++++++++-
>  3 files changed, 192 insertions(+), 4 deletions(-)
> 
> diff --git a/arch/arm64/include/asm/kvm_rmi.h b/arch/arm64/include/asm/kvm_rmi.h
> index 4e8d60d1cd7d..878c806a5513 100644
> --- a/arch/arm64/include/asm/kvm_rmi.h
> +++ b/arch/arm64/include/asm/kvm_rmi.h
> @@ -59,6 +59,7 @@ enum realm_state {
>   * @state: The lifetime state machine for the realm
>   * @ia_bits: Number of valid Input Address bits in the IPA
>   * @start_level: Starting level of the Realm Translation Table
> + * @stage2_unmapped: The Realm's protected stage-2 mappings have been removed
>   */
>  struct realm {
>  	phys_addr_t rd_phys;
> @@ -72,12 +73,14 @@ struct realm {
>  	enum realm_state state;
>  	unsigned int ia_bits;
>  	int start_level;
> +	bool stage2_unmapped;
>  };
>  
>  u32 kvm_rmm_ipa_limit(void);
>  
>  int kvm_init_realm(struct kvm *kvm);
>  void kvm_destroy_realm(struct kvm *kvm);
> +void kvm_realm_unmap_stage2_all(struct kvm *kvm);
>  
>  enum kvm_gfn_range_filter;
>  
> @@ -87,4 +90,10 @@ void kvm_realm_unmap_range_filter(struct kvm *kvm,
>  				  bool may_block,
>  				  enum kvm_gfn_range_filter attr_filter);
>  
> +static inline bool kvm_realm_is_private_address(struct realm *realm,
> +						unsigned long addr)
> +{
> +	return !(addr & BIT(realm->ia_bits - 1));
> +}
> +
>  #endif /* __ASM_KVM_RMI_H */
> diff --git a/arch/arm64/kvm/mmu.c b/arch/arm64/kvm/mmu.c
> index 36d21cee04a4..d1f5876fd071 100644
> --- a/arch/arm64/kvm/mmu.c
> +++ b/arch/arm64/kvm/mmu.c
> @@ -1149,9 +1149,23 @@ int kvm_init_stage2_mmu(struct kvm *kvm, struct kvm_s2_mmu *mmu, unsigned long t
>  	return err;
>  }
>  
> +static void kvm_realm_uninit_stage2(struct kvm_s2_mmu *mmu)
> +{
> +	struct kvm *kvm = kvm_s2_mmu_to_kvm(mmu);
> +
> +	guard(mutex)(&kvm->arch.config_lock);
> +	if (kvm_realm_state(kvm) == REALM_STATE_NEW ||
> +	    kvm_realm_state(kvm) == REALM_STATE_ACTIVE)
> +		kvm_set_realm_state(kvm, REALM_STATE_DYING);
> +	kvm_realm_unmap_stage2_all(kvm);
> +}

I'm not very familiar with the guest memfd code, but why is this
function unmapping gmem mappings in a MMU notifier path? Isn't
kvm_gmem_release() already responsible for that?

Now it looks like:
kvm_mmu_notifier_release()
  kvm_flush_shadow_all()
    kvm_arch_flush_shadow_all()
      kvm_uninit_stage2_mmu()
        kvm_realm_uninit_stage2()
          kvm_realm_unmap_stage2_all
            kvm_realm_unmap_range_filter(KVM_FILTER_PRIVATE)

> +
>  void kvm_uninit_stage2_mmu(struct kvm *kvm)
>  {
> -	kvm_free_stage2_pgd(&kvm->arch.mmu);
> +	if (kvm_realm_is_created(kvm))
> +		kvm_realm_uninit_stage2(&kvm->arch.mmu);
> +	else
> +		kvm_free_stage2_pgd(&kvm->arch.mmu);
>  	kvm_mmu_free_memory_cache(&kvm->arch.mmu.split_page_cache);
>  }

Side note, kvm_uninit_stage2_mmu() is recently removed :P
(69d2d6dede2d ("KVM: arm64: Do not free split_page_cache in
kvm_arch_flush_shadow_all()")

Some more observations, though I don't have any suggestions :( :

After removing kvm_uninit_stage2_mmu(), from my POV we have a pretty
clean way of thinking things which is kvm_free_stage2_pgd() (despite its
name) is the one function that destroys + frees an entire stage-2 of an
s2 mmu including the root pages.

Looking at the whole RTT destroy sequence, it seems like it's not
possible to preserve this model. The main issue being we can only
undelegate and free the root RTTs after RMI_REALM_DESTROY, and I don't
think RMI_REALM_DESTROY belongs in kvm_free_stage2_pgd().

I guess this is why realm_stage2_destroy() only frees the root RTTs
while non-root RTTs are destroyed in kvm_destroy_realm().

Thanks,
Wei-Lin Chang

[...]

