Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1F931606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Sun, 13 Dec 2026 23:12:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=wPKRqxnp;
	dkim=pass (1024-bit key, unprotected) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=BUJsi//I
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:
	Content-Transfer-Encoding:Content-Type:MIME-Version:References:Message-ID:
	Subject:Cc:To:From:Date:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=slVJIrhVMNcqBiREEunfYF/MQvmdcx7FLnxg9c99NyQ=; b=wPKRqxnpJ7ZtdPTPSI7U5YEJtG
	4sdYrTxXt1IyLeo/XqDo0+eEExiFKe3KwsAZq9Wfvb44x1OMN1/yqZGkvHDvDn/7CQZx64ASLDJhP
	QKgYexUHHKjgxlZrd1oddKiuzD4nBNMcx/HZAJbdABOQKrVXJETdsgyMTPXHCIK1d3WT5niLuvSQM
	FJXdgetGUlaFGNsxFF7zSb0RLjAkSiZv2vY5a+OZwUs/338FFZ5UVO9LOk9Ny+tOCCIwqEw1rddha
	/g007wJYeae+LFEb4YXiWNO2knqQhowaJPZxjWFvn1u5OLTslr8KVMjbvWEStONWCTy3uKNrWAVZP
	t6umxFMQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcsjQ-00000005pgz-0kKL;
	Sun, 13 Dec 2026 23:11:52 +0000
Received: from foss.arm.com ([217.140.110.172])
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcsjM-00000005pge-2Xva
	for linux-arm-kernel@lists.infradead.org;
	Sun, 13 Dec 2026 23:11:50 +0000
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 4EE4C143D;
	Sun, 13 Dec 2026 15:11:42 -0800 (PST)
Received: from e129823.arm.com (e129823.arm.com [10.2.213.3])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id 369593F632;
	Sun, 13 Dec 2026 15:11:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1797203505; bh=QnDTIAEowDH42FAqMXkrHH1T6gkWx+SKbdkKR5Pt0ZU=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:From;
	b=BUJsi//Iye97U7EF9KAalxIwBxHpUt/J3p/ORH5QQKWUujLGt2ASojNieCzk49H49
	 KlJn/TwPqjyPvvFrf+EgAT8VgP+5r7fcCH5ukqfkHNt1rV9noIzTJ5eyoigu9B36JR
	 JvIRU2OpFhfmqyEoGyqqujKVYbYdDjRiuVQe7YsI=
Date: Sun, 13 Dec 2026 23:11:40 +0000
From: Yeoreum Yun <yeoreum.yun@arm.com>
To: Will Deacon <will@kernel.org>
Cc: Yeoreum Yun <yeoreum.yun@arm.com>, linux-arm-kernel@lists.infradead.org,
	catalin.marinas@arm.com, mark.rutland@arm.com,
	akpm@linux-foundation.org, david@kernel.org,
	pasha.tatashin@soleen.com, ryan.roberts@arm.com,
	rmclure@linux.ibm.com, baolin.wang@linux.alibaba.com,
	kevin.brodsky@arm.com, kas@kernel.org, anshuman.khandual@arm.com
Subject: Re: [PATCH v2] arm64: mm: clarify necessity of isb() in
 emit_pte_barriers()'s comments
Message-ID: <ax8mLFtmppyYr6kE@e129823.arm.com>
References: <20261209163139.3418804-1-yeoreum.yun@arm.com>
 <ax79ZUAkFJOi4cwp@willie-the-truck>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <ax79ZUAkFJOi4cwp@willie-the-truck>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261213_151148_929344_D4FD3540 
X-CRM114-Status: GOOD (  26.26  )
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
X-Spam-Status: No, score=-16.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Sun, Dec 13, 2026 at 08:17:41PM +0000, Will Deacon wrote:
> On Wed, Dec 09, 2026 at 04:31:38PM +0000, Yeoreum Yun wrote:
> > The dsb() in emit_pte_barriers() makes the pte store visible to the
> > table walker. However, without FEAT_ETS2, address translation for a
> > subsequent data access may occur speculatively before the dsb() completes,
> > potentially observing the old invalid PTE according to
> > Arm ARM DDI0487 M.d:
> > 
> >   B2.6.9 Data Synchronization Barrier
> >   ...
> >   In addition, no instruction that appears in program order after the DSB
> >   instruction can alter any state of the system or perform any part of
> >   its functionality until the DSB completes other than:
> >   ...
> >     - If FEAT_ETS2 is not implemented, translating any virtual addresses of
> >       instructions that generate Explicit Memory Effects.
> >   ...
> > 
> > Document this behavior and reference Arm ARM DDI0487 M.d, B2.6.9 to
> > clarify why the dsb() alone is insufficient to prevent a spurious fault.
> > 
> > Signed-off-by: Yeoreum Yun <yeoreum.yun@arm.com>
> > ---
> > from v1 to v2:
> >   - rebased to v7.4-rc6
> >   - clarify that isb() are still required even with ETS2 for instruction fetch.
> >   - Link to v1: https://lore.kernel.org/all/20261125183805.1188848-1-yeoreum.yun@arm.com/
> > ---
> >  arch/arm64/include/asm/pgtable.h | 8 +++++++-
> >  1 file changed, 7 insertions(+), 1 deletion(-)
> > 
> > diff --git a/arch/arm64/include/asm/pgtable.h b/arch/arm64/include/asm/pgtable.h
> > index a474c9fb485ad..36b5d799b0692 100644
> > --- a/arch/arm64/include/asm/pgtable.h
> > +++ b/arch/arm64/include/asm/pgtable.h
> > @@ -45,7 +45,13 @@ static inline void emit_pte_barriers(void)
> >  	/*
> >  	 * These barriers are emitted under certain conditions after a pte entry
> >  	 * was modified (see e.g. __set_pte_complete()). The dsb makes the store
> > -	 * visible to the table walker. The isb ensures that any previous
> > +	 * visible to the table walker.
> > +	 * However, without FEAT_ETS2, address translation for a subsequent
> > +	 * data access and instruction fetches may occur speculatively before
> > +	 * the dsb() completes (see Arm ARM DDI0487 M.d, B2.6.9).
> > +	 * With FEAT_ETS2, this remains possible for instruction fetches,
> > +	 * but not for data access (see ARM ARM DDI0487 M.d, B2.6.7
> > +	 * ETS-ordered-before or DSB-ordered-before). The isb ensures that any previous
> >  	 * speculative "invalid translation" marker that is in the CPU's
> >  	 * pipeline gets cleared, so that any access to that address after
> >  	 * setting the pte to valid won't cause a spurious fault. If the thread
> 
> I think this makes the comment more confusing, to be honest. The section
> of text you quote in the commit message is about Explicit Memory Effects,
> whereas instruction fetches are Implicit.

Yes, the passage quoted in the commit message concerns address
translation for explicit memory accesses. I referred to B2.6.9 to
explain that, without FEAT_ETS2, such translation may occur
speculatively before the DSB completes.

For instruction fetches, the comment refers separately to the notes
under “ETS-ordered-before” and “DSB-ordered-before”.

> 
> I suggest we leave the comment alone, as I don't have much interest in
> trying to paraphrase the Arm ARM.

Okay. Thanks.

-- 
Sincerely,
Yeoreum Yun

