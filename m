Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 316B2606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 14 Dec 2026 15:38:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=WlknsAnO;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=O1Bf+Nao
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=vdTCPKdXzNAjY1ZQOM6k07StqYvkMe9WbZGMQtxcVH8=; b=WlknsAnOMpBaT2RHn8GubOgY2b
	dei69ScGhn7Ldy6sCNOvOHUOBK3CgFawXY2pNcezKyLJVSDSHR+RGmcyy/E1iIrDr6cxJ5SYnkgee
	l2I8cDbHjOQR7e1nE2ev+L3dnApn1YUo7+Xz1mlAp7aSk8gO5g2HmAC7r77Pwp+7F0um38qxMDhLa
	brZ4sgWgnlOB2oTs3hgYFF/4oxB/hPhqDrH7/JdKT9HUHrF3DmAITsqV3d1vsnlNcQTu1rbz8djd/
	mGoLat5EsRvblWCE4KPhpq0bJxBSHJh2fMvHqr7b2Fis/4IUk8XjtNMW5jndHARu1On1gaxZnPrTn
	bos1z5GA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd88H-000000085VV-0fCw;
	Mon, 14 Dec 2026 15:38:33 +0000
Received: from foss.arm.com ([217.140.110.172])
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd88E-000000085UL-3WRx
	for linux-arm-kernel@lists.infradead.org;
	Mon, 14 Dec 2026 15:38:32 +0000
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 53C81143D;
	Mon, 14 Dec 2026 07:38:24 -0800 (PST)
Received: from J2N7QTR9R3.cambridge.arm.com (usa-sjc-imap-foss1.foss.arm.com [10.121.207.14])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id EB5123F632;
	Mon, 14 Dec 2026 07:38:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1797262707; bh=X7G9hnUlYfEHBN4EsnvveZyQm4i7mD3VGEzvCGIOgZY=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:From;
	b=O1Bf+Naoe7t+f/8hHOl30jU44Xlg5pn3hdmHEYPEH2JEurknO86EgycSvEoI8cWnE
	 KBbXm8AZyEMBrDHZSGcwW91aL4wLrZeNdYke4DMFlzxcQ84RdcCoaLP8vK0hErPPsx
	 Z0y88Vb0wNE27wE2jS+M017rh8hXRdMdTqxR0Ufw=
Date: Mon, 14 Dec 2026 15:38:19 +0000
From: Mark Rutland <mark.rutland@arm.com>
To: Bradley Morgan <bradley.morgan@linux.dev>
Cc: Catalin Marinas <catalin.marinas@arm.com>,
	Will Deacon <will@kernel.org>, Mark Brown <broonie@kernel.org>,
	linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: Re: [PATCH 1/2] arm64/fpsimd: signal: Require ZA context when
 restoring ZT context
Message-ID: <ayANa90hDjj1yJTa@J2N7QTR9R3.cambridge.arm.com>
References: <20261110221836.3265929-1-bradley.morgan@linux.dev>
 <20261110221836.3265929-2-bradley.morgan@linux.dev>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261110221836.3265929-2-bradley.morgan@linux.dev>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261214_073830_959166_8E5E9001 
X-CRM114-Status: GOOD (  22.32  )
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

At a high-level, I don't think we should take this patch. Rationale
below.

On Tue, Nov 10, 2026 at 10:18:35PM +0000, Bradley Morgan wrote:
> When restoring the signal frame, restore_zt_context() checks whether ZA
> is enabled via thread_za_enabled(&current->thread). However, if user.za
> is omitted from the signal frame, restore_za_context() is skipped entirely.

That's a common pattern for signal frames.

Per restore_sigframe(), when resetoring signal frames, we don't mandate
the presence of:

* The GCS frame (GCS_MAGIC)
* The TPIDR2 sigframe (TPIDR2_MAGIC)
* The FPMR frame (FPMR_MAGIC)
* The ZA frame (ZA_MAGIC)
* The ZT frame (ZT_MAGIC)
* The POE frame (POE_MAGIC)

For all of those, if the signal frame doesn't exist, the current state
(before the sigreturn) will be inherited.

However, per setup_sigframe(), we create the following:

* FPSIMD_MAGIC, if system_supports_fpsimd()
* ESR_MAGIC, always
* GCS_MAGIC, if system_supports_gcs()
* SVE_MAGIC, if (system_supports_sve() || system_supports_sme())
* TPIDR2_MAGIC, if system_supports_tpidr2()
* FPMR_MAGIC, if system_supports_fpmr()
* POE_MAGIC, if system_supports_poe()
* ZA_MAGIC, if system_supports_sme()
* ZT_MAGIC, if system_supports_sme2()

In order to have a ZT_MAGIC frame without a ZA_MAGIC frame, userspace
would have to remove or corrupt the ZA_MAGIC frame, which it can equally
do for any of the other signal frames above.

Why do we care about that specifically, and not all the other cases
above?

> If the signal handler touched SME prior to rt_sigreturn(), ZA remains
> enabled in current->thread.svcr from the handler context, causing
> thread_za_enabled() to succeed and restore_zt_context() to write userspace
> ZT data without restoring ZA state.

For this to happen, userspace must have corrupted the signal frames. The
live ZA state will be inherited across the sigreturn, which can equally
happen *without* a ZT signal frame.

> Require user->za to be present in the signal frame before restoring ZT.
> 
> Fixes: ee072cf70804 ("arm64/sme: Implement signal handling for ZT")

What functional bug is this fixing?

AFAICT, the only potential concerns here are:

* When userspace corrupts the ZA signal frame, userspace will inherit
  its own live ZA state across a sigreturn. This is not a security
  concern.

* When userspace corrupts the ZA signal frame, the restore of the ZT
  signal frame might fail non-deterministically depending on whether the
  signal handler set PSTATE.ZA. Again, this is not a security concern.

Am I missing something?

While I'm not against being stricter on signal return generally, as-is
this is not a functional fix (and doesn't need to be CC'd to stable),
and I don't see a reason to do this specifically in isolation.

Mark.

> Cc: stable@vger.kernel.org
> Signed-off-by: Bradley Morgan <bradley.morgan@linux.dev>
> ---
>  arch/arm64/kernel/signal.c | 2 +-
>  1 file changed, 1 insertion(+), 1 deletion(-)
> 
> diff --git a/arch/arm64/kernel/signal.c b/arch/arm64/kernel/signal.c
> index 6a06a4e352b1d..20d5f19921e0d 100644
> --- a/arch/arm64/kernel/signal.c
> +++ b/arch/arm64/kernel/signal.c
> @@ -678,7 +678,7 @@ static int restore_zt_context(struct user_ctxs *user)
>  	u16 nregs;
>  
>  	/* ZA must be restored first for this check to be valid */
> -	if (!thread_za_enabled(&current->thread))
> +	if (!user->za || !thread_za_enabled(&current->thread))
>  		return -EINVAL;
>  
>  	if (user->zt_size != ZT_SIG_CONTEXT_SIZE(1))
> -- 
> 2.53.0
> 

