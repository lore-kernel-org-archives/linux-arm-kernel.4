Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E45AB606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Tue, 15 Dec 2026 16:45:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=LQLpRm7z;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=jMqPMaK3
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=mJ0mzm0tsMqBLCD5XJYR6LYFmDwA5GA9Rv7upGrLmWg=; b=LQLpRm7zfjBrWvn8hwC2c0isY1
	xvb3qs8zTRmJxaMcAikx+E3IKZBgPj6WjZFS5+ecJNlMt7Rsl/5jnKaj5cPsru8CWSHnapyPvTO3O
	oZdFbGCpi5erMOTQjSrByhBmSGJAiYYyuLTmPa+WiVrpurTk8zdcx9MLoGb2N3dF3J3dKfMe2HbvO
	Tv7T2v524hK/p/CzqM5017YOhY7zwYg/n0rp+34C0kbA9FAkZG8AumGyPGcU0fXScMI3X5GLvEUBa
	q2Fv18HaPtsz3QdnBIwl/ZQWW3IcbUSUc+7W4VP2kKtaAeUtTkfAkpWfBA7SbwJoJa0TbJuICiM0c
	+iaAtMRQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdVe4-0000000BCdh-38Hg;
	Tue, 15 Dec 2026 16:44:56 +0000
Received: from foss.arm.com ([217.140.110.172])
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdVe2-0000000BCcS-09Ll
	for linux-arm-kernel@lists.infradead.org;
	Tue, 15 Dec 2026 16:44:55 +0000
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 73B1A497;
	Tue, 15 Dec 2026 08:44:50 -0800 (PST)
Received: from arm.com (usa-sjc-mx-foss1.foss.arm.com [172.31.20.19])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id 3DF063F632;
	Tue, 15 Dec 2026 08:44:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1797353093; bh=s+xWZOHsJTo8N1mToC5e+sEJRx2BHxZboI/Gw/UypAg=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:From;
	b=jMqPMaK3K02WU4C/6JFcBnj4U8zjAG6ysThGIUDczC2+40CnBLexBskvQE3Kppant
	 htIuHKF5RWnn4P6xPD2J4kYrBkuuuttnIUi1xDcbWfX1KRZgCau5t429BvRyG4UVjR
	 t0R7Gh7ZXDxFUXhT7+N5SsfBqNpkkeX45WIv5x0k=
Date: Tue, 15 Dec 2026 16:44:49 +0000
From: Catalin Marinas <catalin.marinas@arm.com>
To: charjenkins@tesla.com
Cc: Will Deacon <will@kernel.org>, Mark Rutland <mark.rutland@arm.com>,
	Qiao Zhou <qiaozhou@asrmicro.com>,
	linux-arm-kernel@lists.infradead.org
Subject: Re: [PATCH] arm64: traps: release die_lock before oops_exit()
Message-ID: <ayFugStZolegSapD@arm.com>
References: <20261214-die_locks-v1-1-c73dc4f83c0c@tesla.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261214-die_locks-v1-1-c73dc4f83c0c@tesla.com>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261215_084454_147285_D2E26EBA 
X-CRM114-Status: GOOD (  20.88  )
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

On Mon, Dec 14, 2026 at 07:44:09PM -0800, Charlie Jenkins via B4 Relay wrote:
> From: Charlie Jenkins <charjenkins@tesla.com>
> 
> die_lock serializes oops reporting so that concurrent oopses on
> different CPUs do not interleave their __die() output. Commit
> 6f44a0bacb79 ("arm64: traps: disable irq in die()") extended the locked,
> IRQs-off region to cover the panic() calls, which also moved oops_exit()
> under die_lock.
> 
> oops_exit() runs the kmsg dumpers. If one of them takes a synchronous
> exception, die() is re-entered on the same CPU and deadlocks on the
> die_lock it already holds, with IRQs disabled. The original oops is
> never dumped in this case.
> 
> Nothing in oops_exit() needs die_lock.
> 
> Drop die_lock after add_taint() and before oops_exit(), but keep IRQs
> disabled until the end of die() so that panic() is still called with
> IRQs off.
> 
> Fixes: 6f44a0bacb79 ("arm64: traps: disable irq in die()")
> Signed-off-by: Charlie Jenkins <charjenkins@tesla.com>
> ---
>  arch/arm64/kernel/traps.c | 3 ++-
>  1 file changed, 2 insertions(+), 1 deletion(-)
> 
> diff --git a/arch/arm64/kernel/traps.c b/arch/arm64/kernel/traps.c
> index d6391ab20db38..409c99331e9c0 100644
> --- a/arch/arm64/kernel/traps.c
> +++ b/arch/arm64/kernel/traps.c
> @@ -221,6 +221,7 @@ void die(const char *str, struct pt_regs *regs, long err)
>  
>  	bust_spinlocks(0);
>  	add_taint(TAINT_DIE, LOCKDEP_NOW_UNRELIABLE);
> +	raw_spin_unlock(&die_lock);
>  	oops_exit();
>  
>  	if (in_interrupt())
> @@ -228,7 +229,7 @@ void die(const char *str, struct pt_regs *regs, long err)
>  	if (panic_on_oops)
>  		panic("%s: Fatal exception", str);
>  
> -	raw_spin_unlock_irqrestore(&die_lock, flags);
> +	local_irq_restore(flags);

It looks correct and matches what x86 does (releasing die_lock before
oops_exit()), so:

Reviewed-by: Catalin Marinas <catalin.marinas@arm.com>

However, I think there is pstore_dump() that can deadlock down the line
with such recursion. Other dumpers like mtdoops_do_dump() have some
recursion check. Which dumper did you use to test this?

-- 
Catalin

