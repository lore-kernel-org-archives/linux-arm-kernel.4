Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3F430606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 17 Dec 2026 16:35:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=p1RjeUxu;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=e6Vc8wGl
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=wC3mGXyoTtotB+REyjAGGYkJQdG7YIZx+j6+XAtBTE4=; b=p1RjeUxuQL4cDC7IezYSWXdTYJ
	Uzp1TRO8FhP44l8PeLXvNPRmLr6T1bC/OSBhqAnxOXNq5UZp8nBS6gpT3xA1XdsSKprlCgWtUH+Qx
	/sARRQM2KxfKUL6gmos8Y2x3DhlfEmoRRyMd9cy3iejHogUzEtqRycj3q5ZFHtzd6CpS7hlbxaCPs
	S65Smx6W0LYfC9DR8oiAQ/5hbDp2T5RX+LVUFgYIZgwDFmtrWWBcNo7Un271qzQzzQh4+1HT0OIy9
	C1huoaEPc8znY5bqwQGX7107vjA0R+3igRLUdGRefNakvuz8wJFHCzFpHEXjeh7Pw/+nTqe7vdfMS
	wSaLwcsA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeERy-0000000HOYw-2MLi;
	Thu, 17 Dec 2026 16:35:26 +0000
Received: from foss.arm.com ([217.140.110.172])
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeERv-0000000HOYN-1dbN
	for linux-arm-kernel@lists.infradead.org;
	Thu, 17 Dec 2026 16:35:24 +0000
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id E624F143D;
	Thu, 17 Dec 2026 08:35:19 -0800 (PST)
Received: from arm.com (usa-sjc-mx-foss1.foss.arm.com [172.31.20.19])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id CFFF63F628;
	Thu, 17 Dec 2026 08:35:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1797525322; bh=i6c4uM4pgInUl3AHSFjyg5j4kqkOLUjsOmAktaJW1UM=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:From;
	b=e6Vc8wGlxNih1xjCbYQ4rh4KR+n3rIvOmyGi1sxM+A/eAnta48lJtPHVoIkdjv0Uu
	 Bby4lQn7BChDjUjYwVeDJ1JTcMwlz4zIwmgED1dvMacjaIBXMD4CDAQDhlO3KmlRfo
	 dUFhYr7QCE9XZFEBd+WyqdTifSP6koNZsFbDLvPo=
Date: Thu, 17 Dec 2026 16:35:19 +0000
From: Catalin Marinas <catalin.marinas@arm.com>
To: Charlie Jenkins <charjenkins@tesla.com>
Cc: Will Deacon <will@kernel.org>, Mark Rutland <mark.rutland@arm.com>,
	Qiao Zhou <qiaozhou@asrmicro.com>,
	"linux-arm-kernel@lists.infradead.org" <linux-arm-kernel@lists.infradead.org>
Subject: Re: [PATCH] arm64: traps: release die_lock before oops_exit()
Message-ID: <ayQPR3GXuduYiAIf@arm.com>
References: <20261214-die_locks-v1-1-c73dc4f83c0c@tesla.com>
 <ayFugStZolegSapD@arm.com>
 <ayJUZQRCmVFr2zho@LUSHFWLN903JX.teslamotors.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <ayJUZQRCmVFr2zho@LUSHFWLN903JX.teslamotors.com>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261217_083523_515119_2CCE5AA7 
X-CRM114-Status: GOOD (  29.83  )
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

On Wed, Dec 16, 2026 at 09:05:42AM +0000, Charlie Jenkins wrote:
> On Tue, Dec 15, 2026 at 04:44:49PM +0000, Catalin Marinas wrote:
> > On Mon, Dec 14, 2026 at 07:44:09PM -0800, Charlie Jenkins via B4 Relay wrote:
> > > From: Charlie Jenkins <charjenkins@tesla.com>
> > > 
> > > die_lock serializes oops reporting so that concurrent oopses on
> > > different CPUs do not interleave their __die() output. Commit
> > > 6f44a0bacb79 ("arm64: traps: disable irq in die()") extended the locked,
> > > IRQs-off region to cover the panic() calls, which also moved oops_exit()
> > > under die_lock.
> > > 
> > > oops_exit() runs the kmsg dumpers. If one of them takes a synchronous
> > > exception, die() is re-entered on the same CPU and deadlocks on the
> > > die_lock it already holds, with IRQs disabled. The original oops is
> > > never dumped in this case.
> > > 
> > > Nothing in oops_exit() needs die_lock.
> > > 
> > > Drop die_lock after add_taint() and before oops_exit(), but keep IRQs
> > > disabled until the end of die() so that panic() is still called with
> > > IRQs off.
> > > 
> > > Fixes: 6f44a0bacb79 ("arm64: traps: disable irq in die()")
> > > Signed-off-by: Charlie Jenkins <charjenkins@tesla.com>
> > > ---
> > >  arch/arm64/kernel/traps.c | 3 ++-
> > >  1 file changed, 2 insertions(+), 1 deletion(-)
> > > 
> > > diff --git a/arch/arm64/kernel/traps.c b/arch/arm64/kernel/traps.c
> > > index d6391ab20db38..409c99331e9c0 100644
> > > --- a/arch/arm64/kernel/traps.c
> > > +++ b/arch/arm64/kernel/traps.c
> > > @@ -221,6 +221,7 @@ void die(const char *str, struct pt_regs *regs, long err)
> > >  
> > >  	bust_spinlocks(0);
> > >  	add_taint(TAINT_DIE, LOCKDEP_NOW_UNRELIABLE);
> > > +	raw_spin_unlock(&die_lock);
> > >  	oops_exit();
> > >  
> > >  	if (in_interrupt())
> > > @@ -228,7 +229,7 @@ void die(const char *str, struct pt_regs *regs, long err)
> > >  	if (panic_on_oops)
> > >  		panic("%s: Fatal exception", str);
> > >  
> > > -	raw_spin_unlock_irqrestore(&die_lock, flags);
> > > +	local_irq_restore(flags);
> > 
> > It looks correct and matches what x86 does (releasing die_lock before
> > oops_exit()), so:
> > 
> > Reviewed-by: Catalin Marinas <catalin.marinas@arm.com>
> > 
> > However, I think there is pstore_dump() that can deadlock down the line
> > with such recursion. Other dumpers like mtdoops_do_dump() have some
> > recursion check. Which dumper did you use to test this?
> 
> Yeah, pstore_dump() can deadlock and this change does not fix that. I did
> actually hit this with pstore_dump() faulting during deflate, but because of
> the die_lock spinning, the oops from that fault was never printed.
> 
> To test this change in isolation, I used this little toy dumper that oopses:

If you have time, you can try to fix the pstore_dump() deadlock as well,
maybe something similar to mtdoops_do_dump() or just a trylock and bail
out.

-- 
Catalin

