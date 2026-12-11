Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AE7F1606A327
	for <linux-arm-kernel@archiver.kernel.org>; Fri, 11 Dec 2026 15:43:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=URgShXXh;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hsXftnsH
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=Wqq0zk3AeW6p9h6TkNSMEfCMCeFrmbh7U90HsA/YzCM=; b=URgShXXhpRCvCy53G1wYcrFWGI
	FzcQyZupWJcPLReAWF6pR/F3hpgCsKwdGWJY1AjTkTVBY7BeShJP1IiCNXDbcEQQuNRd/TnrUSetQ
	B0zJL3aFprwSS0TjeQpNP/oE2BRerh1OEg1uq3pE+E6kx+vPJhkoIuQSbSBqIxSOIS0hZFacLK5jA
	3WQb5rMx/DCCXCn9iB3whkT+8Mrj+DkeXIAaQpnWEef6uujAlsUpRYaxZ+vHzBalC2s4fKfkwkk0D
	febrGYch89IZ6E8/2KP69ThJSbtH+w+Rjy0ucuMvL0HhRhEctPFg1BqT3JoYga5aHR2EBAgbBADd2
	+ooV/HCQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xc2mH-00000001Cv8-3cim;
	Fri, 11 Dec 2026 15:43:21 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xc2mG-00000001Cv1-1sck
	for linux-arm-kernel@lists.infradead.org;
	Fri, 11 Dec 2026 15:43:20 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id CD3464515A;
	Fri, 11 Dec 2026 15:43:19 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AAFEA1F01562;
	Fri, 11 Dec 2026 15:43:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797003799;
	bh=Wqq0zk3AeW6p9h6TkNSMEfCMCeFrmbh7U90HsA/YzCM=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=hsXftnsH3xgVkgdapK+WAia8x7zzTfa5rWzoIsMrXr/soz+O6fA3p2DtnwrJGm1J1
	 cOSYuivy69UCoC6CLwiySdwHJjaaf4O1yeLcTyc28I2/0rWoOhb0mdGg9cOwJQ3nr5
	 knQ3nHgjeYW+r1Kgvd5RvJ+bHg6Y8CHrYqlVPpyCpbrumPD/aPVZK3kZqVipi3ZbSq
	 mh52jeRZ0gLMU697pSagOvE5aw1Bp85IWT84NF6AcOUysvovTQvw4wIbkb/sNw4sgk
	 6cOG8op4hzNM4+som51D6QUaXqDfWTTeD5BF8ugfywG/ZWi6A81KjG4ugqjF8VAIPg
	 FBF3Xyr5z+o+w==
Date: Fri, 11 Dec 2026 15:43:12 +0000
From: "Lorenzo Stoakes (ARM)" <ljs@kernel.org>
To: Fuad Tabba <fuad.tabba@linux.dev>
Cc: Marc Zyngier <maz@kernel.org>, Oliver Upton <oupton@kernel.org>, 
	kvmarm@lists.linux.dev, linux-arm-kernel@lists.infradead.org, 
	linux-kernel@vger.kernel.org, Joey Gouly <joey.gouly@arm.com>, 
	Suzuki K Poulose <suzuki.poulose@arm.com>, Zenghui Yu <yuzenghui@huawei.com>, 
	Steffen Eiden <seiden@linux.ibm.com>, Catalin Marinas <catalin.marinas@arm.com>, 
	Will Deacon <will@kernel.org>, Mark Rutland <mark.rutland@arm.com>, 
	Kajetan Puchalski <kajetan.puchalski@arm.com>, Fuad Tabba <tabba@google.com>
Subject: Re: [PATCH] KVM: arm64: nv: Return 1 for every stage-2 walk fault
 the guest causes
Message-ID: <axwaBnMxbjSTIo-7@gremlin>
References: <20261210144152.3588019-1-fuad.tabba@linux.dev>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261210144152.3588019-1-fuad.tabba@linux.dev>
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
X-Spam-Status: No, score=-16.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, Dec 10, 2026 at 02:41:52PM +0000, Fuad Tabba wrote:
> KVM's walk of an L1 guest's stage-2 tables returns 1 for a fault. An
> invalid VTCR_EL2.SL0, an out of range T0SZ and a descriptor that KVM
> can't read return -EFAULT instead. For those, KVM never retires an
> AT S12E{0,1}{R,W}, so the guest executes it forever, and on an L2 abort
> KVM injects a fault into L1 and then returns -EFAULT from KVM_RUN. KVM
> also WARNs each time check_base_s2_limits() fails, and the T0SZ range
> check leaves the syndrome at 0, an Address size fault.
>
> Return 1 for all three and drop the WARN. Set a stage-2 level 0
> Translation fault for an invalid SL0 (AArch64_S2InvalidSL(),
> AArch64_S2InconsistentSL()) and for an out of range T0SZ, which KVM
> doesn't clamp (AArch64_S2TxSZFaults()). A failed descriptor read keeps
> its external abort syndrome, as a failed descriptor update does.
>
> Fixes: 61e30b9eef7ff ("KVM: arm64: nv: Implement nested Stage-2 page table walk logic")
> Signed-off-by: Fuad Tabba <fuad.tabba@linux.dev>

LGTM thanks!

Reviewed-by: Lorenzo Stoakes (ARM) <ljs@kernel.org>

> ---
>
> Notes:
>     Lorenzo hit the WARN from an L1 guest and asked for its fix to be
>     sent ahead of the rest of the series [1]. I've squashed it with
>     the two patches that followed it, since all three fix the same
>     bug. The remaining fixes from that series will follow as their own
>     series.
>
>     Tested on QEMU: npVM and pVM boots. With kvm-arm.mode=nested,
>     AT S12E1R with an invalid VTCR_EL2.SL0 reports the fault in PAR_EL1,
>     and an L2 load through a stage-2 table that KVM can't read no longer
>     fails KVM_RUN.
>
>     Based on Linux 7.4-rc3 (aebb727447640).
>
>     [1] https://lore.kernel.org/all/axlmAlb8ILqZKDph@gremlin/
>
>  arch/arm64/kvm/nested.c | 11 ++++-------
>  1 file changed, 4 insertions(+), 7 deletions(-)
>
> diff --git a/arch/arm64/kvm/nested.c b/arch/arm64/kvm/nested.c
> index 4d83281a7a28b..5c3c9e9d19c66 100644
> --- a/arch/arm64/kvm/nested.c
> +++ b/arch/arm64/kvm/nested.c
> @@ -286,13 +286,10 @@ static int walk_nested_s2_pgd(struct kvm_vcpu *vcpu, phys_addr_t ipa,
>
>  	stride = wi->pgshift - 3;
>  	input_size = get_ia_size(wi);
> -	if (input_size > 48 || input_size < 25)
> -		return -EFAULT;
> -
> -	ret = check_base_s2_limits(vcpu, wi, level, input_size, stride);
> -	if (WARN_ON(ret)) {
> +	if (input_size > 48 || input_size < 25 ||
> +	    check_base_s2_limits(vcpu, wi, level, input_size, stride)) {
>  		out->esr = compute_fsc(0, ESR_ELx_FSC_FAULT);
> -		return ret;
> +		return 1;
>  	}
>
>  	base_lower_bound = 3 + input_size - ((3 - level) * stride +
> @@ -318,7 +315,7 @@ static int walk_nested_s2_pgd(struct kvm_vcpu *vcpu, phys_addr_t ipa,
>  		ret = read_guest_s2_desc(vcpu, paddr, &desc, wi);
>  		if (ret < 0) {
>  			out->esr = ESR_ELx_FSC_SEA_TTW(level);
> -			return ret;
> +			return 1;
>  		}
>
>  		new_desc = desc;
>
> base-commit: aebb7274476403040d582c61478df8f4a7bf9cd3
> --
> 2.47.3
>

--
Cheers, Lorenzo

