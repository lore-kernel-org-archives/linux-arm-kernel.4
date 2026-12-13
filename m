Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9B238606A329
	for <linux-arm-kernel@archiver.kernel.org>; Sun, 13 Dec 2026 20:17:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=rZXpJ9ah;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FglFolV2
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=mSeiPVtyyA/dVRNrkv/Xibp3ljddoYnmSKhN258pA8s=; b=rZXpJ9aho5yU9V1z79HHhPz82q
	qpA0gdPB/G6B6YuPHZ8meU1u8HHnRclhV+gJrI7G2QDSufFfvUsQrwEIKkJVa/0olV30eS9CRUIl6
	/o/QGeGaOS5bJmqP2PlowSTo4VXwFTIEKWHLB3pu9/3cKb0GWYHCxm5dGoMWQi6ZbxFwofmusesEg
	zGZmrmZUsPtXLb7dnYFWpwXqiauJDCLSk0lb1u3swtyAdwvtAutxwN/O1SY18Zc6F2znIAWaPzYE5
	TjCF87PsGz8i9PXTfoU5vO1M9doC9wSwSWNXFZvIhI07cEJUe7ObOMrCJ6WE+rWU+thp1BL7SQU+F
	yheGIp3Q==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcq0L-00000005eKn-47tH;
	Sun, 13 Dec 2026 20:17:09 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcpze-00000005dy6-36vt
	for linux-arm-kernel@lists.infradead.org;
	Sun, 13 Dec 2026 20:16:26 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 1B4B560F16;
	Sun, 13 Dec 2026 20:16:26 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D3E421F01562;
	Sun, 13 Dec 2026 20:16:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797192985;
	bh=mSeiPVtyyA/dVRNrkv/Xibp3ljddoYnmSKhN258pA8s=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=FglFolV2NgJhk2MAAZKBljicUFl5s0l3BNgauMvgWpfSKSUBj1x/kdoKehdUZlgKy
	 FckH/in4HXJ2htOcvWsl0Ebd/reCM2DFHE0XadK3he763l4bfKetssDjRP5EROSd9y
	 X19yqX2u4Vo6HCwHtpSorU54OydhfoDNj38+AC9Vs1FrUkPmI0seBeBRHSW3Zemq1Y
	 pc1DVN0eKxyL1WxS9vBjMwyyTQQfe7YG8/yGwbBhSPK5IkfH56tYOzgmjQ+nn2E8BY
	 SEBjghSZPEN6KOG+QpMrmGDy2BdJhWlN2l/C2BMrMYc1kF2bOJZC/aaeKPsAvs/Osb
	 JXjWZJiqRb6yw==
Date: Sun, 13 Dec 2026 20:16:21 +0000
From: Will Deacon <will@kernel.org>
To: Kohei Enju <enju.kohei@fujitsu.com>
Cc: Catalin Marinas <catalin.marinas@arm.com>,
	Mark Rutland <mark.rutland@arm.com>,
	linux-arm-kernel@lists.infradead.org
Subject: Re: [PATCH] arm64: mm: Display faulting address for EL1 SEA
Message-ID: <ax79FbzD6Uelc5Iv@willie-the-truck>
References: <20261203-sea-print-far-v1-1-cbf7aa007d36@fujitsu.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261203-sea-print-far-v1-1-cbf7aa007d36@fujitsu.com>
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

On Thu, Dec 03, 2026 at 08:25:41PM +0900, Kohei Enju wrote:
> Commit 1049c3087170 ("arm64: Pass user fault info to arm64_notify_die
> instead of printing it") moved user fault reporting into
> arm64_notify_die() and removed the address log from do_sea(). As a
> result, the Oops for an SEA taken at EL1 no longer reports the faulting
> virtual address.
> 
> Log the faulting virtual address for EL1 SEA when ESR.FnV is clear.
> 
> Fixes: 1049c3087170 ("arm64: Pass user fault info to arm64_notify_die instead of printing it")
> Signed-off-by: Kohei Enju <enju.kohei@fujitsu.com>
> ---
>  arch/arm64/mm/fault.c | 4 ++++
>  1 file changed, 4 insertions(+)
> 
> diff --git a/arch/arm64/mm/fault.c b/arch/arm64/mm/fault.c
> index b22736853fcd..fb057f88b26e 100644
> --- a/arch/arm64/mm/fault.c
> +++ b/arch/arm64/mm/fault.c
> @@ -898,6 +898,10 @@ static int do_sea(unsigned long far, unsigned long esr, struct pt_regs *regs)
>  		 * so that userspace doesn't see them.
>  		 */
>  		siaddr  = untagged_addr(far);
> +
> +		if (!user_mode(regs))
> +			pr_alert("SEA at virtual address %016lx\n",
> +				 __untagged_addr(far));

Why add an arbitrary print for SEA but not for any of other unhandled
kernel exceptions? Would it be better if do_sea() called
die_kernel_fault() if !user_mode(regs) instead of arm64_notify_die()?

If it's always dispatched by do_mem_abort, then just having do_sea()
return 1 at the end and removing the call to arm64_notify_die() might do
it...

Will

--->8

diff --git a/arch/arm64/mm/fault.c b/arch/arm64/mm/fault.c
index b22736853fcd..705ce84df5d5 100644
--- a/arch/arm64/mm/fault.c
+++ b/arch/arm64/mm/fault.c
@@ -900,9 +900,7 @@ static int do_sea(unsigned long far, unsigned long esr, struct pt_regs *regs)
                siaddr  = untagged_addr(far);
        }
        add_taint(TAINT_MACHINE_CHECK, LOCKDEP_STILL_OK);
-       arm64_notify_die(inf->name, regs, inf->sig, inf->code, siaddr, esr);
-
-       return 0;
+       return 1;
 }
 
 static int do_tag_check_fault(unsigned long far, unsigned long esr,


