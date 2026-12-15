Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4A913606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Tue, 15 Dec 2026 05:44:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=xGqyUUrx;
	dkim=pass (2048-bit key, unprotected) header.d=fujitsu.com header.i=@fujitsu.com header.a=rsa-sha256 header.s=fj2 header.b=rdfO8wx3
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=VK17cJML/7MbOH91G6oS7JDMrx8bhM580YK09VVTm2E=; b=xGqyUUrxREHTau3sMMDJuHb3id
	M6krYQ+z5PJhGasHAwSAMVDQqE283MlpCSqujf2saAypMJaulQ+vHxCLafEks0UckEXricNw8avuR
	1gYPauEqXJZysyUqXFAsIq4oDzwiwpVLF7BgLkKUkEfY37TRwJTbKgZKTlYxFPtLxSagNwLRne/zH
	nm98vlymq0OabXly+jrDlXES0WjJE+qdAddgsvJ8VnFTx6ZsnAmK4kdH9noyscaVxe3zHHcRjLONC
	7A+Uix8Vn08c+3X18p/Tj6OYwQ+eQv7P6eMZ3zQR82dp2fRvsQDpGGVZ2ki0A3PZvjT6Uk27Y6RAU
	rymv6fag==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdLKv-00000009gu6-0ArE;
	Tue, 15 Dec 2026 05:44:29 +0000
Received: from esa12.hc1455-7.c3s2.iphmx.com ([139.138.37.100])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdLKs-00000009gti-1PYn
	for linux-arm-kernel@lists.infradead.org;
	Tue, 15 Dec 2026 05:44:28 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple;
  d=fujitsu.com; i=@fujitsu.com; q=dns/txt; s=fj2;
  t=1797313466; x=1828849466;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=/ot+R/yZ7ytp5C+EHh1+EX9pPBmuLyRRngCmiicws88=;
  b=rdfO8wx3FqXdoznApowPSRB4cgkgw3GDJh2IWNsF1wIQJdJw7nLRXjXx
   SiR3PHq1sTLd1xA6hHOQfHgPPWdvtGpU2RH8SzwSDGq+PnR1eqjIUevBX
   BQd37KMjs2v0S/j6cJbUYw+XM3QtFcoMoXqG0R1cPAlGVh1mJazrvr013
   D5O2XcyCaXnLOAV+125DlBMLsqjQal0BKymIXGrHlIqkL64sfz7v2IcQv
   vK1g/FFf9tGGgVA5CvWqsQYIyS5heHqREXQVqz750fx4rQ3/hjtrlbNWW
   XmTHvj8RvStPhcYQU8LV1qGCnlb5W1bEamou/X+u64zr8jGVguo6bJy5c
   w==;
X-CSE-ConnectionGUID: JEkDZkaISv6atnMhwip0jQ==
X-CSE-MsgGUID: y/yppvapQIWrXUYVIewZ7g==
X-IronPort-AV: E=McAfee;i="6800,10657,11996"; a="243200056"
X-IronPort-AV: E=Sophos;i="6.29,102,1794841200"; 
   d="scan'208";a="243200056"
Received: from gmgwnl01.global.fujitsu.com ([52.143.17.124])
  by esa12.hc1455-7.c3s2.iphmx.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 15 Dec 2026 14:44:23 +0900
Received: from az2nlsmgm3.fujitsu.com (unknown [10.150.26.205])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by gmgwnl01.global.fujitsu.com (Postfix) with ESMTPS id 197B71000341
	for <linux-arm-kernel@lists.infradead.org>; Tue, 15 Dec 2026 05:44:23 +0000 (UTC)
Received: from az2uksmom4.o.css.fujitsu.com (unknown [10.151.22.204])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by az2nlsmgm3.fujitsu.com (Postfix) with ESMTPS id C6ED61800085
	for <linux-arm-kernel@lists.infradead.org>; Tue, 15 Dec 2026 05:44:22 +0000 (UTC)
Received: from FCCLS0092175.localdomain (unknown [10.9.238.150])
	by az2uksmom4.o.css.fujitsu.com (Postfix) with SMTP id 5E38B404337;
	Tue, 15 Dec 2026 05:44:20 +0000 (UTC)
Date: Tue, 15 Dec 2026 14:44:18 +0900
From: Kohei Enju <enju.kohei@fujitsu.com>
To: Will Deacon <will@kernel.org>
Cc: Catalin Marinas <catalin.marinas@arm.com>, 
	Mark Rutland <mark.rutland@arm.com>, linux-arm-kernel@lists.infradead.org
Subject: Re: [PATCH] arm64: mm: Display faulting address for EL1 SEA
Message-ID: <ayDKDkpBSCb16Ofp@FCCLS0092175.localdomain>
References: <20261203-sea-print-far-v1-1-cbf7aa007d36@fujitsu.com>
 <ax79FbzD6Uelc5Iv@willie-the-truck>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <ax79FbzD6Uelc5Iv@willie-the-truck>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261214_214426_774677_F65500F8 
X-CRM114-Status: GOOD (  29.89  )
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
X-Spam-Status: No, score=-17.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/13 20:16, Will Deacon wrote:
> On Thu, Dec 03, 2026 at 08:25:41PM +0900, Kohei Enju wrote:
> > Commit 1049c3087170 ("arm64: Pass user fault info to arm64_notify_die
> > instead of printing it") moved user fault reporting into
> > arm64_notify_die() and removed the address log from do_sea(). As a
> > result, the Oops for an SEA taken at EL1 no longer reports the faulting
> > virtual address.
> > 
> > Log the faulting virtual address for EL1 SEA when ESR.FnV is clear.
> > 
> > Fixes: 1049c3087170 ("arm64: Pass user fault info to arm64_notify_die instead of printing it")
> > Signed-off-by: Kohei Enju <enju.kohei@fujitsu.com>
> > ---
> >  arch/arm64/mm/fault.c | 4 ++++
> >  1 file changed, 4 insertions(+)
> > 
> > diff --git a/arch/arm64/mm/fault.c b/arch/arm64/mm/fault.c
> > index b22736853fcd..fb057f88b26e 100644
> > --- a/arch/arm64/mm/fault.c
> > +++ b/arch/arm64/mm/fault.c
> > @@ -898,6 +898,10 @@ static int do_sea(unsigned long far, unsigned long esr, struct pt_regs *regs)
> >  		 * so that userspace doesn't see them.
> >  		 */
> >  		siaddr  = untagged_addr(far);
> > +
> > +		if (!user_mode(regs))
> > +			pr_alert("SEA at virtual address %016lx\n",
> > +				 __untagged_addr(far));
> 
> Why add an arbitrary print for SEA but not for any of other unhandled
> kernel exceptions? 

I limited the change to SEA to restore the address that do_sea() used to
report before 1049c3087170.

> Would it be better if do_sea() called die_kernel_fault() if
> !user_mode(regs) instead of arm64_notify_die()?

My concern with calling die_kernel_fault() for an EL1 SEA is that it
calls show_pte(). If the original SEA occurred during a translation
table walk, could show_pte() fault again while reading the same
page-table entry?

> 
> If it's always dispatched by do_mem_abort, then just having do_sea()
> return 1 at the end and removing the call to arm64_notify_die() might do
> it...

Returning 1 would lose the FnV check because do_mem_abort() uses
untagged_addr(far) regardless of FnV. When FnV is set, the EL1 path
would print an invalid FAR as the fault address, and the EL0 path could
pass that value to userspace in si_addr instead of 0.

Given those points, would you prefer to keep the address print in
do_sea(), or should I rework the patch to use die_kernel_fault() for EL1
SEAs?

Thanks,
Kohei

> 
> Will
> 
> --->8
> 
> diff --git a/arch/arm64/mm/fault.c b/arch/arm64/mm/fault.c
> index b22736853fcd..705ce84df5d5 100644
> --- a/arch/arm64/mm/fault.c
> +++ b/arch/arm64/mm/fault.c
> @@ -900,9 +900,7 @@ static int do_sea(unsigned long far, unsigned long esr, struct pt_regs *regs)
>                 siaddr  = untagged_addr(far);
>         }
>         add_taint(TAINT_MACHINE_CHECK, LOCKDEP_STILL_OK);
> -       arm64_notify_die(inf->name, regs, inf->sig, inf->code, siaddr, esr);
> -
> -       return 0;
> +       return 1;
>  }
>  
>  static int do_tag_check_fault(unsigned long far, unsigned long esr,
> 
> 

