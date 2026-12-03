Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9A2FA606A322
	for <linux-arm-kernel@archiver.kernel.org>; Thu,  3 Dec 2026 22:33:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=XNXskf3i;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=OD2DhJG3
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:Cc:To:Subject:Message-ID:Date:From:In-Reply-To:References:
	MIME-Version:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=NPa7pMeJAcJzH0Iha9p8V92+q06xMqPqvrv6roUfEQ8=; b=XNXskf3iDA+1fh
	t1fXEiatIvjwSttYGY3BCEPHfoYR+OcyOKTn80Di422xS+tT/cpm7/JpH+RZfomltpsrPYFMoJ8wc
	Pvgg8IPZkzXpGUzJbMk69GA2Q4hiUZN3avznFCZyV8tIc74XG/p5ZiRxfUhsVf503bTxbb8ikMpEj
	lCUZ8wKCKGE2zPb9cFvVp5JI3GKBvIJCuJGcSE867WmSo64qLre+QL+CCw/86G4Hdy7KudZdmpz04
	pAEJ9owXaC3sOd231RsFfmi3zFAzPC470YuUjzBkFzbu+jOYcNYLswzb4JpaKDktm04Ai8/48qReC
	/waovlueEJsBWW+npppQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZFMr-0000000G7Zm-2PT2;
	Thu, 03 Dec 2026 22:33:33 +0000
Received: from mail-dl1-x1231.google.com ([2607:f8b0:4864:20::1231])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZFMo-0000000G7ZM-46eO
	for linux-arm-kernel@lists.infradead.org;
	Thu, 03 Dec 2026 22:33:32 +0000
Received: by mail-dl1-x1231.google.com with SMTP id a92af1059eb24-1b5d5f12565so29498c88.1
        for <linux-arm-kernel@lists.infradead.org>; Thu, 03 Dec 2026 14:33:29 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796337209; cv=none;
        d=google.com; s=arc-20260327;
        b=GVHOIuOQwUX6LQ2bRR+08qjlts/ZIPvhSRhtnMQd6OsYDacohrQ+EB02PoyvxLUf5s
         5PukDSPNPmT3oPaHWQVqXZbJc+ZG5YiARM/I/k5mMojTvTf2WydJimob/QsUFyOXq52h
         DVLWotcRUYTsvUxlYX8Thjy5DFsVbl/ai5HKPMdlzGq9qgXl2NsnXEsncthXwbuVhRWx
         0pPOKDGkcWvsOtcTyzlh3+tPEEAPQlHzF98AM7rnlWOCRhEMFBo1RkKhMDkPnjxIsIfP
         Qwi7u+CfvI1uqZiNwoe5UiJPzx1gFOtY8CBs7opRCry3phWFts4EoE38W0n7kM+tVTLp
         JZUg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=NPa7pMeJAcJzH0Iha9p8V92+q06xMqPqvrv6roUfEQ8=;
        fh=AHFJbBPOCoyM4Ll9g6BNtKSL/mEIod4Ld81tiRosjes=;
        b=QTbn/aQUEzDeLmu5XNOerSIjhxDd52rCp8570mALVnfC7C3NPW1N2GBEraE6TCPPHw
         w873y9guGy02dDPCpTR9M+2wawjrH+vUigzw8bX7+rlOgUT2bzEc83VldhrWM1xUa24W
         EnkThfyxMS3+K8EBUmWP+wdyBfnt4yUv8XEqVMyVhv3AbKxh901zrkDda2f3UtyQXpX0
         Oyl93pRzGsaAohs6E8/Zr/fKa/qX8tXrBWtfWCm6ZftsjtTe9rAyMwbHFAP/huras/Yx
         Mt9bFRgZgm4BMYhDVH4q/X//S7HSchKimFh0KxqUXV4tqzN5cGd+KdsoZXy1txsBh83x
         v66w==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796337209; x=1796942009; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=NPa7pMeJAcJzH0Iha9p8V92+q06xMqPqvrv6roUfEQ8=;
        b=OD2DhJG3ztWhChRgAKluW7j4iQWgsp9kNF6meo+8bJYYxOJ4bEBzhRs9dbX2cGNuNn
         ShiqoHEEhriZhMZVVhfNKcciIqSv6IWsd0G5u+a/SOHMXDL/16296aZ55WJYP58HvMJT
         fR6E6BBbnjsH9/5KPw1BHitalI1bsI9g3nnT4gc7AHp89k+MQZhzA8nnTHSuiSAG1JUx
         Oc4Cvc354YSFOswVSgteqsKJTaEoPGhonPKLgwn19pQospfV8RG3k/rLx3paR/mMpduj
         X1a4xIzUyTfzraWfTzGR3h25Ev9ezt6O64GNQgy4KbLpeGcESgciXmsdhJMDKDM4iGzR
         xG8Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796337209; x=1796942009;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=NPa7pMeJAcJzH0Iha9p8V92+q06xMqPqvrv6roUfEQ8=;
        b=IZIhLG63WDHuLpPCjmKHmtlDwHteMxTigJ6bKMex6ednXYWssB9RPT1K3MhSO1klaH
         odGWybRrGBq40rbXJzXPsAPVnQV5VYHhuot1RmYDEcWqxTzgucoPEAJNS+QyMLytEZr+
         msoke7Z5Ot1vccm+tjsqtVvhZdUFxOXXfdo4olBdLbfJqsvEZkQx4ybGKLxfC8ZQxUwE
         nMRYHz9vMoQZuXx+mflkCAD8MylGipA5RG5hYx6ka9BODMkZo8ltHDT2JTLed7HJSRK+
         oIvGuSvhmqPt5xwhXJOzsXnwjsvVo44uGa+P6Uz/kAqzT7xcydBh+5J6flBiRVMCWUzk
         wbDg==
X-Forwarded-Encrypted: i=1; AL+hErH0beNh+Zx2153vRRatPKBDMXBnNe4YkN/vVwo+EOj2F0sm+h/i+3Ke1JeIZxvyGNQuazkhorkC4sLx6IO2DpfF@lists.infradead.org
X-Gm-Message-State: APuU4Z+2Ywr9UBfaTMt0wcYk7noSXkOQnb4vpbmANoY+1BQ3iDtTHrB0
	Sh5N4TNWgThz/kk4rVl8qp1Sumo7/jRA7rN67nOKjiBCokxxIjtlolwai+X77ORXoTia3XBG1LX
	6yKcnDjJbdO3El7lUDpdxwVacO01L9KZRQGRjOvP9
X-Gm-Gg: AZFdTZdAgK9Og4NSjMCoMb1+7APRpOrTOmSuspW8Ff2ULXG+EKK1z4//23m2jo6ntCe
	aoiUMqNpN/iVNzcg1wibxH4Q/VaEp4ULanTewD5B9Kkh0IdaVt4Kf2IB3p7V9koPuGNzM+HDC/J
	9yaiYYfSNMRb7VAHeJW5TSphnvrpXHChCtg1t7duR4X4k5NbbgdNWwSpI0DtI2fFp+/QIAZKyaN
	C1DMmk8xPt4prCMxYbB4AxzqSB3Udhrz5DBNtKMvBP7pdVATaHVXbNsF1jW0qbDW/sm5bjCA8Vt
	zbNNohK4pDTG5IL/bnYf01rGjNZlbcOMqhDc2kiae8xXniSDKmQITdWfa8NJdhTCSuuHdXag/52
	C03DWsJXt7hgJMo7olbDW6euCi2ydLcuqKSvHYolmzfqOVjQ4688SZQ+j65AGPJfjKg14JhFJ45
	X5FNc7Bmo/3lauOmHMInHHsh/O/9nUkBqk+umPAUB/qFopgkKr7wjMYOd6KHawidduqhkNozJxe
	xTsrKf99BrJrBmlNl9ZINIGZ5tI3e7oP5gjbw==
X-Received: by 2002:a05:7022:4189:b0:1b2:529c:5b6c with SMTP id
 a92af1059eb24-1b5d71132ebmr402881c88.14.1796337208470; Thu, 03 Dec 2026
 14:33:28 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261201090907.718820-1-arnd@kernel.org>
In-Reply-To: <20261201090907.718820-1-arnd@kernel.org>
From: Nick Desaulniers <ndesaulniers@google.com>
Date: Thu, 3 Dec 2026 14:33:12 -0800
X-Gm-Features: Aa3M54presTPZnOD3-wlxWXpumbXXbnQvt29AhaWiNckC792hVLFDLMvxqX4Kko
Message-ID: <CAKwvOdmryn156ps9+kES_DrASVEdNcLJrCSBVRM6yTYjzBXcfA@mail.gmail.com>
Subject: Re: [PATCH] arm64: signal: reduce stack usage in rt_sigreturn
To: Arnd Bergmann <arnd@kernel.org>
Cc: Catalin Marinas <catalin.marinas@arm.com>, Will Deacon <will@kernel.org>, 
	Nathan Chancellor <nathan@kernel.org>, Arnd Bergmann <arnd@arndb.de>, Mark Rutland <mark.rutland@arm.com>, 
	Bill Wendling <morbo@google.com>, Justin Stitt <justinstitt@google.com>, 
	Mark Brown <broonie@kernel.org>, Kevin Brodsky <kevin.brodsky@arm.com>, 
	linux-arm-kernel@lists.infradead.org, llvm@lists.linux.dev
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261203_143331_150554_617918B8 
X-CRM114-Status: GOOD (  26.12  )
X-Spam-Score: -17.6 (-----------------)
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
X-Spam-Status: No, score=-23.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIMWL_WL_MED,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_IN_DEF_DKIM_WL
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, Dec 1, 2026 at 1:09=E2=80=AFAM Arnd Bergmann <arnd@kernel.org> wrot=
e:
>
> From: Arnd Bergmann <arnd@arndb.de>
>
> The floating point register state is rather large, and clang may end up
> putting both the fpsimd and sve version on the same stack, which ends
> up larger than most functions:
>
> arch/arm64/kernel/signal.c:1112:1: error: stack frame size (1376) exceeds=
 limit (1280) in '__arm64_sys_rt_sigreturn' [-Werror,-Wframe-larger-than]
>  1112 | SYSCALL_DEFINE0(rt_sigreturn)
>       | ^
>
> Since only ever one of the two functions is called here, mark them
> both noinline to ensure that the stack usage stays as low as possible.
> There is no risk of actually overflowing the kernel stack here, but
> addressing the warning helps find real bugs elsewhere if we can reduce
> the warning limit.
>
> Signed-off-by: Arnd Bergmann <arnd@arndb.de>

Ah! I've been poking at kernel stack usage issues in clang recently
(old white whale I can't let go of), and I literally hit this exact
case.  `__arm64_sys_rt_sigreturn` is the largest delta between GCC and
clang for stack usage for ARCH=3Darm64.

i.e. a `struct user_fpsimd_state` (528B) in `restore_fpsimd_context`
which can be inlined into `restore_sve_fpsimd_context` which has it's
own additional `struct user_fpsimd_state` .

This -Wdeclaration-after-statement style of gnu89 C programming is
problematic IMO from a "I also claim to care about minimizing stack
usage" perspective.  We ripped that out of the kernel when you moved
us to C11, IIRC?

Moving struct user_fpsimd_state fpsimd; in restore_sve_fpsimd_context
below the if (fpsimd_only) return would let those two 528 B slots
share stack space even when inlined.

$ make LLVM=3D1 ARCH=3Darm64 defconfig arch/arm64/kernel/signal.o
$ llvm-objdump -dr --disassemble-symbols=3D__arm64_sys_rt_sigreturn
arch/arm64/kernel/signal.o | grep sub | grep sp
      20: d11303ff     sub sp, sp, #0x4c0

```
diff --git a/arch/arm64/kernel/signal.c b/arch/arm64/kernel/signal.c
index 6a06a4e352b1..916a8aa8bb64 100644
--- a/arch/arm64/kernel/signal.c
+++ b/arch/arm64/kernel/signal.c
@@ -431,7 +431,6 @@ static int restore_sve_fpsimd_context(struct
user_ctxs *user)
 {
        int err =3D 0;
        unsigned int vl, vq;
-       struct user_fpsimd_state fpsimd;
        u16 user_vl, flags;
        bool fpsimd_only;
        bool sm;
@@ -516,6 +515,7 @@ static int restore_sve_fpsimd_context(struct
user_ctxs *user)
        if (err)
                return -EFAULT;

+       struct user_fpsimd_state fpsimd;
        err =3D read_fpsimd_context(&fpsimd, user);
        if (err)
                return err;
```
$ make LLVM=3D1 ARCH=3Darm64 defconfig arch/arm64/kernel/signal.o
$ llvm-objdump -dr --disassemble-symbols=3D__arm64_sys_rt_sigreturn
arch/arm64/kernel/signal.o | grep sub | grep sp
      20: d10ac3ff     sub sp, sp, #0x2b0

(scripts/checkstack.pl is _so broken_ at this point, I honestly think
we should delete it. It is totally useless for looking at actual stack
usage. It's also written in perl...)

> ---
>  arch/arm64/kernel/signal.c | 4 ++--
>  1 file changed, 2 insertions(+), 2 deletions(-)
>
> diff --git a/arch/arm64/kernel/signal.c b/arch/arm64/kernel/signal.c
> index 80398ac83c3b..38774fcd0033 100644
> --- a/arch/arm64/kernel/signal.c
> +++ b/arch/arm64/kernel/signal.c
> @@ -313,7 +313,7 @@ static int read_fpsimd_context(struct user_fpsimd_sta=
te *fpsimd,
>         return err ? -EFAULT : 0;
>  }
>
> -static int restore_fpsimd_context(struct user_ctxs *user)
> +static noinline_for_stack int restore_fpsimd_context(struct user_ctxs *u=
ser)
>  {
>         struct user_fpsimd_state fpsimd;
>         int err;
> @@ -427,7 +427,7 @@ static int preserve_sve_context(struct sve_context __=
user *ctx)
>         return err ? -EFAULT : 0;
>  }
>
> -static int restore_sve_fpsimd_context(struct user_ctxs *user)
> +static noinline_for_stack int restore_sve_fpsimd_context(struct user_ctx=
s *user)
>  {
>         int err =3D 0;
>         unsigned int vl, vq;
> --
> 2.53.0
>


--=20
Thanks,
~Nick Desaulniers

