Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 12067606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 14 Dec 2026 14:52:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=RNS2yPKf;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=au/LroTV
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:
	To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=ca1RCqgUSVncSBcBJ5m0tWphmbGBMrp1T6Zq3zF9oOY=; b=RNS2yPKf4iOg2a
	cToJwJtEk6DakY40vVqlrleygt0vq5e8fCfKrdOkwW8b/PgSVSIxv3LNrQyUfA2bZa6Mca8aUJ1sE
	PplyW0x22QGgWSzh4ih9t9t5vTIgiEfCPBrBuKVkm6OvkMs9EKrQUxGDejOjRePP44wXMu3UCFTgH
	Kf4RBYGiB0a8zoZe815QLrEpgcIYBlE8cSVsDOYhe8naImSMjVCYmWjozo/E/hhlrGznTianTDHMi
	uLmzdsFOZslughDxVRQi+y6RRYJy5mFLlzBDpvvCGiwNB1HVNreogP1UWL4TRFUdEefIxobF8V0QO
	0a7YSApiQUoLN1pThUZQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd7Pn-00000007u8i-3mrg;
	Mon, 14 Dec 2026 14:52:35 +0000
Received: from foss.arm.com ([217.140.110.172])
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd7Pk-00000007u73-3h3y
	for linux-arm-kernel@lists.infradead.org;
	Mon, 14 Dec 2026 14:52:34 +0000
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 594CB1476;
	Mon, 14 Dec 2026 06:52:27 -0800 (PST)
Received: from LeoBrasDK.cambridge.arm.com (LeoBrasDK.cambridge.arm.com [10.2.212.21])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id 4F74F3F628;
	Mon, 14 Dec 2026 06:52:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1797259950; bh=u5e8QrhgimJ/RiQUMUVKNB6f+uVpSSVXnHG0HL+wtEk=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=au/LroTV6puQ3/AQqbrW+AgyeiaJ+0DK4VYJsuxTN44NrytZawx/BRhlSDjb8uycC
	 cpNIC4oogSeKo1tZapp1KzEl00diODHXrAsZUkpqRG00JU5MYMHjxZWiofP9gwiAmX
	 JZPJHtYI9Af2RSg1nh2IbcTaaU7ZzXOBSblMzYiI=
From: Leonardo Bras <leo.bras@arm.com>
To: Marc Zyngier <maz@kernel.org>,
	Oliver Upton <oupton@kernel.org>,
	Fuad Tabba <fuad.tabba@linux.dev>,
	Joey Gouly <joey.gouly@arm.com>,
	Steffen Eiden <seiden@linux.ibm.com>,
	Suzuki K Poulose <suzuki.poulose@arm.com>,
	Zenghui Yu <yuzenghui@huawei.com>,
	Catalin Marinas <catalin.marinas@arm.com>,
	Will Deacon <will@kernel.org>,
	Mark Rutland <mark.rutland@arm.com>
Cc: Leonardo Bras <leo.bras@arm.com>,
	linux-arm-kernel@lists.infradead.org,
	kvmarm@lists.linux.dev
Subject: Re: [RFC PATCH 1/1] KVM: arm64: nv: TLBI shadow stage2 after write-protection
Date: Mon, 14 Dec 2026 14:52:22 +0000
Message-ID: <ayACpmmbR8Ek_vVn@LeoBrasDK>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261209172720.3677984-2-leo.bras@arm.com>
References: <20261209172720.3677984-2-leo.bras@arm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261214_065233_238513_457F8301 
X-CRM114-Status: GOOD (  22.35  )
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
X-Spam-Status: No, score=-20.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, Dec 09, 2026 at 05:27:18PM +0000, Leonardo Bras wrote:
> When dirty-tracking is enabled for an L1 guest, write-protection routines
> call kvm_nested_s2_wp() to make every shadow Stage-2 entry read-only as
> well. That forces a nested guest to fault on writes, allowing the host
> to mark dirty the corresponding L1 page.
> 
> However, another CPU running a nested vCPU may retain a writable shadow
> Stage-2 translation in its TLB, allowing writes to L1 memory to escape
> dirty tracking.
> 
> Fix that by issuing a TLBI for each shadow Stage-2 VMID after
> write-protecting its mappings, ensuring no CPU retains stale writable TLB
> entries.
> 
> Fixes: ec14c272408a ("KVM: arm64: nv: Unmap/flush shadow stage 2 page tables")
> Signed-off-by: Leonardo Bras <leo.bras@arm.com>
> ---
>  arch/arm64/kvm/nested.c | 4 +++-
>  1 file changed, 3 insertions(+), 1 deletion(-)
> 
> diff --git a/arch/arm64/kvm/nested.c b/arch/arm64/kvm/nested.c
> index 78d5b18dbd2d..14f774075f2f 100644
> --- a/arch/arm64/kvm/nested.c
> +++ b/arch/arm64/kvm/nested.c
> @@ -1377,12 +1377,14 @@ void kvm_nested_s2_wp(struct kvm *kvm)
>  		return;
>  
>  	for (i = 0; i < kvm->arch.nested_mmus_size; i++) {
>  		struct kvm_s2_mmu *mmu = kvm->arch.nested_mmus[i];
>  
> -		if (kvm_s2_mmu_valid(mmu))
> +		if (kvm_s2_mmu_valid(mmu)) {
>  			kvm_stage2_wp_range(mmu, 0, kvm_phys_size(mmu));
> +			__kvm_tlb_flush_vmid(mmu);
> +		}
>  	}
>  
>  	kvm_invalidate_vncr_ipa_all(kvm);
>  }
>  
> -- 
> 2.56.1
> 

Update on this:
Sashiko detected that this could make a lot of tlbi when using 
manual_protect_and_init_set() when using dirty-trancking. 

While this is true, this is the simplest fix for dirty tracking an nested 
hypervisor with underlying nested guests.

I am currently working on a proper fix (that won't be terrible on above 
scenario) but AFAICS it will require some changes in core kvm code as well, 
so maybe it takes longer to get merged.

Thanks!
Leo 

