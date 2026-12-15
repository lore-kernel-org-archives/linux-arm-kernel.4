Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 58D8F606A326
	for <linux-arm-kernel@archiver.kernel.org>; Tue, 15 Dec 2026 10:18:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=v4b+ZBfN;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=K4lGMg6L
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=z/5jGgShL1hDR415Nd8wecSn//qkqwdNqwqhCt82W3k=; b=v4b+ZBfN+caYEJe+cx7LU29QT9
	rg/PWdxq/IV2p1ukV/BBrATKvoInFTq+KcXjMDlqXoEAnzx4wJAvOaiRuyL7jFsN5l0vweWPXpma4
	hmfecnLAGdMgLxrXKqQxhK2TJE5czOgz+mFqoDL0Ep/p78C0zxPROzIJknFCfsb9Nxe1HiBmY/YJh
	wbdtSY1uo7hBB/fMkA8K4jXEZyGIRskcoE4Tn2NcEG72pObJEDLWWUCcCyt7heQgK9UweEyvtnqos
	KIMWuhtpEY6jzOZqSxq93YpQkLV+lI+QldYSxllrbziE7n2iCufPAAbtymMWanXnd9h78PxmSI62+
	I45mYPHA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdPbv-0000000A7qL-1GPi;
	Tue, 15 Dec 2026 10:18:19 +0000
Received: from foss.arm.com ([217.140.110.172])
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdPbr-0000000A7pK-0XzB
	for linux-arm-kernel@lists.infradead.org;
	Tue, 15 Dec 2026 10:18:16 +0000
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 8EF23143D;
	Tue, 15 Dec 2026 02:18:11 -0800 (PST)
Received: from J2N7QTR9R3.cambridge.arm.com (usa-sjc-imap-foss1.foss.arm.com [10.121.207.14])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id 2D6653F86F;
	Tue, 15 Dec 2026 02:18:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1797329894; bh=5JXpnbcDzH1bVmlHI5doeXjuTY0VeQz51hNEPOJ6Mi0=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:From;
	b=K4lGMg6LzfWdmoJ2M5uMLgUn4wMdigSDvnH+J7PLpPh3FYVJKfxpxF+KQVursYM72
	 yeV5GOTz8VWXSABb+fo3LOr3y39Kg25PbGXCQNX8SnYgLr0y1mXrT43vT5+jsk+Mu2
	 ELNQajZSKKTOPcxPolmwQgHJmmKtpcMh4Hj8FhTQ=
Date: Tue, 15 Dec 2026 10:18:07 +0000
From: Mark Rutland <mark.rutland@arm.com>
To: Bradley Morgan <bradley.morgan@linux.dev>
Cc: Catalin Marinas <catalin.marinas@arm.com>,
	Will Deacon <will@kernel.org>, Mark Brown <broonie@kernel.org>,
	linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH 2/2] arm64: signal: drop redundant bounds check in
 parse_user_sigframe()
Message-ID: <ayET3_DQvKMBdD48@J2N7QTR9R3.cambridge.arm.com>
References: <20261110221836.3265929-1-bradley.morgan@linux.dev>
 <20261110221836.3265929-3-bradley.morgan@linux.dev>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261110221836.3265929-3-bradley.morgan@linux.dev>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261215_021815_254840_A8AA2044 
X-CRM114-Status: GOOD (  27.69  )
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

On Tue, Nov 10, 2026 at 10:18:36PM +0000, Bradley Morgan wrote:
> We already check limit - offset < size right after reading head->size
> before the magic switch. Then once the switch finishes, we turn around
> and check the exact same thing again.
> 
> None of the switch cases touch offset, limit, or size before reaching
> the bottom, and extra context branches off with continue anyway. So the
> second check is completely dead. It has been sitting here since the 2017
> frame layout rework.

When you say "the 1027 frame layout rework", I assume you're referring
to commit:

  bb4891a6c3551f27 ("arm64: signal: factor frame layout and population into separate passes")

... right?

That's the commit which added the 'if (limit - offset < size)' check at
the start of the loop body.

It'd be helpful to say so explicitly, as it removes the need for
reviewers to go digging to find the context.

I agree this seems to be a vestigal check that we could have removed
back then.

> 
> Drop the duplicate check.
> 
> Signed-off-by: Bradley Morgan <bradley.morgan@linux.dev>
> ---
>  arch/arm64/kernel/signal.c | 3 ---
>  1 file changed, 3 deletions(-)
> 
> diff --git a/arch/arm64/kernel/signal.c b/arch/arm64/kernel/signal.c
> index 20d5f19921e0d..d152735d632e5 100644
> --- a/arch/arm64/kernel/signal.c
> +++ b/arch/arm64/kernel/signal.c
> @@ -1003,9 +1003,6 @@ static int parse_user_sigframe(struct user_ctxs *user,
>  		if (size < sizeof(*head))
>  			goto invalid;
>  
> -		if (limit - offset < size)
> -			goto invalid;
> -
>  		offset += size;

Looking at this, it's also odd that we check "size < sizeof(*head)"
right at the very end, but it looks like we have to do that for the
final terminator, which has size == 0.

How about we rework that, e.g. 

---->8----
diff --git a/arch/arm64/kernel/signal.c b/arch/arm64/kernel/signal.c
index 80398ac83c3b1..066ed712b0f2c 100644
--- a/arch/arm64/kernel/signal.c
+++ b/arch/arm64/kernel/signal.c
@@ -813,16 +813,17 @@ static int parse_user_sigframe(struct user_ctxs *user,
                if (err)
                        return err;
 
+               /* The size of the final ctx is always zero */
+               if (!magic && !size)
+                       return 0;
+
                if (limit - offset < size)
                        goto invalid;
 
-               switch (magic) {
-               case 0:
-                       if (size)
-                               goto invalid;
-
-                       goto done;
+               if (size < sizeof(*head))
+                       goto invalid;
 
+               switch (magic) {
                case FPSIMD_MAGIC:
                        if (!system_supports_fpsimd())
                                goto invalid;
@@ -980,18 +981,9 @@ static int parse_user_sigframe(struct user_ctxs *user,
                        goto invalid;
                }
 
-               if (size < sizeof(*head))
-                       goto invalid;
-
-               if (limit - offset < size)
-                       goto invalid;
-
                offset += size;
        }
 
-done:
-       return 0;
-
 invalid:
        return -EINVAL;
 }
----8<----

That way we do all the size checks up front, in one place, so there's
one obvious place to add new checks in future. That's simpler and
clearer, and as a bonus we get rid of the needless 'goto done', which
hasn't been necessary since commit:

  8cd969d28fd2848d ("arm64/sve: Signal handling support")

As a follow-up cleanup, we could apply the same treatment to all the
'goto invalid' cases, replacing each of them with 'return -EINVAL'. We
can remove the redundant line spacing for the common checks so each case
would consistently have:

	case FOO_MAGIC:
		if (!system_supports_foo())
			return -EINVAL;
		if (user->foo)
			return -EINVAL;

... which would bring all the cases into line with the style we have for
FPSIMD_MAGIC, and would remove a few lines.

AFAICT, the 'invalid' label has never been necesssary. Ever since its
introduction, we've only ever returned -EINVAL.

Mark.

