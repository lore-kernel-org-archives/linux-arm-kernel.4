Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D17C7606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Sun, 13 Dec 2026 20:18:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=wFoFKEiL;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QfpgaAje
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=pRGP/R+BCKtYrO4BQcWC3o2L8ghgfuakcoKq+HGzQNY=; b=wFoFKEiL06JjyI6b2FRibsLzCu
	IP5aJLfRY3jFD52HXyF9EhCrAZrpQuDMUFSUBe+0zH5Ob5S1LL5Xaf0+PK9AKdjvjlDCcXMwC2nLN
	CFf+3dhavtdDyt2kbDbub0ucxKKyNOCn9xMLhJPdCkOH5+XKxHU50Lmo3rM30oyXqtP0fuq6gmbSX
	MSN0b8DeQAD2+m7zoH60KYWp0WPUfwRjwPXx2rFtDO12qxgRqu9K2qwB3cK/Go6SU00Y1nTBoW/ds
	tV01OV5Kqkb+qnpD9FiEFYcbQILAd3Vbo2nRtIVWOPyNBdwjgdwiHYrPpaErXizCELCvADiFBCwOJ
	YND0oIfA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcq1d-00000005gKu-38mx;
	Sun, 13 Dec 2026 20:18:29 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcq0x-00000005ffq-2hop
	for linux-arm-kernel@lists.infradead.org;
	Sun, 13 Dec 2026 20:17:47 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 64E5643445;
	Sun, 13 Dec 2026 20:17:47 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DA4981F01562;
	Sun, 13 Dec 2026 20:17:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797193067;
	bh=pRGP/R+BCKtYrO4BQcWC3o2L8ghgfuakcoKq+HGzQNY=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=QfpgaAjeKA42gE/5hTGCKdBpCyH+uZdkAn7Dezc835Bc9gCmmZKLCY/iS9cs/EUWU
	 NY4MDYmXymy5VoIcOCwsystev53g8j/VH5lncFQg2jnpXTd0QXGwkOuy89NhVmUnD8
	 n1UPwyCppuXYmCzkHqkKUCAwuOmPj6OEi1+G7i5pNpUZ3x5IhERF9zMarxSHSgMKg9
	 ogVvRNxtdZP24Bekmr70GfRq1hHPYtwPulmsKT61sZEzqA0Ol0W08yHQ/5YFF0XB4W
	 KYIZe3p6Nz55WX4T3prem8eec4UMrvPe/67TffjKhA1A9nw2+JtH937IC53iCz0JNe
	 s0/usLIZ88qjQ==
Date: Sun, 13 Dec 2026 20:17:41 +0000
From: Will Deacon <will@kernel.org>
To: Yeoreum Yun <yeoreum.yun@arm.com>
Cc: linux-arm-kernel@lists.infradead.org, catalin.marinas@arm.com,
	mark.rutland@arm.com, akpm@linux-foundation.org, david@kernel.org,
	pasha.tatashin@soleen.com, ryan.roberts@arm.com,
	rmclure@linux.ibm.com, baolin.wang@linux.alibaba.com,
	kevin.brodsky@arm.com, kas@kernel.org, anshuman.khandual@arm.com
Subject: Re: [PATCH v2] arm64: mm: clarify necessity of isb() in
 emit_pte_barriers()'s comments
Message-ID: <ax79ZUAkFJOi4cwp@willie-the-truck>
References: <20261209163139.3418804-1-yeoreum.yun@arm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261209163139.3418804-1-yeoreum.yun@arm.com>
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

On Wed, Dec 09, 2026 at 04:31:38PM +0000, Yeoreum Yun wrote:
> The dsb() in emit_pte_barriers() makes the pte store visible to the
> table walker. However, without FEAT_ETS2, address translation for a
> subsequent data access may occur speculatively before the dsb() completes,
> potentially observing the old invalid PTE according to
> Arm ARM DDI0487 M.d:
> 
>   B2.6.9 Data Synchronization Barrier
>   ...
>   In addition, no instruction that appears in program order after the DSB
>   instruction can alter any state of the system or perform any part of
>   its functionality until the DSB completes other than:
>   ...
>     - If FEAT_ETS2 is not implemented, translating any virtual addresses of
>       instructions that generate Explicit Memory Effects.
>   ...
> 
> Document this behavior and reference Arm ARM DDI0487 M.d, B2.6.9 to
> clarify why the dsb() alone is insufficient to prevent a spurious fault.
> 
> Signed-off-by: Yeoreum Yun <yeoreum.yun@arm.com>
> ---
> from v1 to v2:
>   - rebased to v7.4-rc6
>   - clarify that isb() are still required even with ETS2 for instruction fetch.
>   - Link to v1: https://lore.kernel.org/all/20261125183805.1188848-1-yeoreum.yun@arm.com/
> ---
>  arch/arm64/include/asm/pgtable.h | 8 +++++++-
>  1 file changed, 7 insertions(+), 1 deletion(-)
> 
> diff --git a/arch/arm64/include/asm/pgtable.h b/arch/arm64/include/asm/pgtable.h
> index a474c9fb485ad..36b5d799b0692 100644
> --- a/arch/arm64/include/asm/pgtable.h
> +++ b/arch/arm64/include/asm/pgtable.h
> @@ -45,7 +45,13 @@ static inline void emit_pte_barriers(void)
>  	/*
>  	 * These barriers are emitted under certain conditions after a pte entry
>  	 * was modified (see e.g. __set_pte_complete()). The dsb makes the store
> -	 * visible to the table walker. The isb ensures that any previous
> +	 * visible to the table walker.
> +	 * However, without FEAT_ETS2, address translation for a subsequent
> +	 * data access and instruction fetches may occur speculatively before
> +	 * the dsb() completes (see Arm ARM DDI0487 M.d, B2.6.9).
> +	 * With FEAT_ETS2, this remains possible for instruction fetches,
> +	 * but not for data access (see ARM ARM DDI0487 M.d, B2.6.7
> +	 * ETS-ordered-before or DSB-ordered-before). The isb ensures that any previous
>  	 * speculative "invalid translation" marker that is in the CPU's
>  	 * pipeline gets cleared, so that any access to that address after
>  	 * setting the pte to valid won't cause a spurious fault. If the thread

I think this makes the comment more confusing, to be honest. The section
of text you quote in the commit message is about Explicit Memory Effects,
whereas instruction fetches are Implicit.

I suggest we leave the comment alone, as I don't have much interest in
trying to paraphrase the Arm ARM.

Will

