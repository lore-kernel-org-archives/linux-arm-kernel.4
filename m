Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C3566606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Tue,  1 Dec 2026 21:43:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=jCzhsS+W;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=D5CEVysq
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:Cc:To:Subject:Message-ID:Date:From:In-Reply-To:References:
	MIME-Version:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=KuG+BP83L/93Udx335IPqDB4YiY7ckbLqFUbJS1rueY=; b=jCzhsS+WpKIWb2
	IdHze5Cpzo8c9tgQc8LjfQlWLN8zfDybNNxoH0gHvMBqnJQV/3eErSDrG25SQ5Amos+ylJvRxwNwg
	LBf1oLYFTSeECloERpU9Kb8XeqDDpbXmz01SaAIswO8k74Fcm5JQ85xndNNERhNK8gQslXhI9Lkwm
	k19MdaUS/5TWXxGrGdPTS9CN6OuYQv5EhVNvWaCsgalbcCO5hjcrESbdZ/tdMTqxeyEXLAqSW8Z48
	Bc3OySrgcI4TiYhSVIicQOCS6Zl9bAyYLvONWMSFpkR4w2FFcq/xm1RO+pDeT5vF77wWgqpXgvxmL
	TocuJmSuQEUEVijCIRwQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYVdd-00000009UJv-1wk0;
	Tue, 01 Dec 2026 21:43:49 +0000
Received: from mail-wm1-x32e.google.com ([2a00:1450:4864:20::32e])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYVdY-00000009UJa-3b1t
	for linux-arm-kernel@lists.infradead.org;
	Tue, 01 Dec 2026 21:43:47 +0000
Received: by mail-wm1-x32e.google.com with SMTP id 5b1f17b1804b1-4b467581b98so114827535e9.0
        for <linux-arm-kernel@lists.infradead.org>; Tue, 01 Dec 2026 13:43:43 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796161422; cv=none;
        d=google.com; s=arc-20260327;
        b=GsIdfpCYtB72fC5m9+ykQPevF1z9SbiqDrLXVxOeztOmsQeYexe2xX8vU/QvhjDMqT
         bloRcMdRbyiMSQEUnLayIKWNc44G2VPn0Yys/I2aEjCrrPpHDAaITaCwQz422UZ04c5Q
         8//4X6ST3L5DZi9Dkw4WL+eb7lVQV/AmE9Kp3IPaHjo9b+8ARzEVlzrQgbIJy2GqPrc3
         ordvVoHlEGx4mly4O2ZW9SsUael+2c44yrI3ZWFctTtZHYHIPJp99WTy7QIALgHnYTgX
         NWg9AAfI65P1G4s9darCI4GanaYrHAmML+zifPRrLYC9bq1A4UL0Rk6IZNDIx/mZ/9g9
         24SQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=KuG+BP83L/93Udx335IPqDB4YiY7ckbLqFUbJS1rueY=;
        fh=Z3zxtmcRBDc1OShubxXVO/0B3B7EosxTMmvLgOYMR20=;
        b=s9sM2QsXtFSOsuK4LwXvsUInAL1ze/hohL7nwWHbWE/54QvRqEINLbhlUkJyrBmTOY
         Io7Owd8WrL9fyNGVdAZzSBWIjAO6+w89OOIftvbtRrRV5ioQAw5dcEx81qPjgv9qDNAT
         URAoET4nrmXl/xXTpO54ZR6HRuge1ttpc0IuyyiTFsN0VT3RajG2ou6SndeSXkpBYM0u
         Cz78i2gwRucx2TbP0dwpBXO+1rEwPn2gSxIOoIlmz17GbCShAMtTL0G5GlPRl3IpeNUh
         YS3/BmiuGl4ZKvt1lKclmesNKIwUg1qywxXKWLsgf0yx7fqctY3Npg1QXsB/DLfrDzsf
         LVpA==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796161422; x=1796766222; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=KuG+BP83L/93Udx335IPqDB4YiY7ckbLqFUbJS1rueY=;
        b=D5CEVysqHNDOzKX734KEjVU4D75n88Vkyu0gjf+GK2als66OdKkJ+8EUZwJ/1b43oP
         of9S5r1yWHt9paqJb/z1BcQPTI6RUap4gPqHnsGcN2HCmVIIgmPrdj2y0ALYlphPqYpa
         dDkvupyam1SX4osHDEX9pTQlS3jpYnre+T4P6guu5xY+7FYH3/1JK4kL6/n6iDnsaHbH
         sDJQE1SxntCwF8h0j5U7En06yakuiTejjyfIRjDF6vx4nAm1w1icBjt78F95lvLASNVR
         Z2emvs4dZbNizFFGcLOhJDat766OemxXYNrLJuZFMeiLDjvDb/mfatFOjjE4JPWEwAob
         Wx1g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796161422; x=1796766222;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=KuG+BP83L/93Udx335IPqDB4YiY7ckbLqFUbJS1rueY=;
        b=rnsuLGUv/Zh3b6gL8Tt1dUWGgPyfEKC9pH1Ki/wHQUmurnpW9pCPJP4aU6EAoYtkr7
         7WIjL1OU68F5Au+Tlv5n8WeUBUnGKnH9xPPLzfJaEzaPid7X+iILzQLbjq/OPIJKhohn
         MD1VumA2KFYOSvcHFDKtQ/EpibrGW/6Xh9cpqdn9v6oNDwOTRkQNKIQe1q+I3YDOocrx
         nu4nOQLcUMxSVVe4sqIQyUzQwkga6ZtYDVvo5bxIf5sb0qzETXcXsNYT+nnFJ2spb93c
         ia1CyzyoparP2Q2PXJIlTsycoRN9kQC9WEYnEpBuk/nbjxB5h9wTRKnGPZ5oNv2mIH3c
         wIyw==
X-Forwarded-Encrypted: i=1; AL+hErE/aohkfNZ5muCYH+usOUjhp1AiPDYgoSdg9SinaxHFzaDwBKagMnV+JfSUBpUpJSP/9Lx3wJDzuTGiYV/Q7xiw@lists.infradead.org
X-Gm-Message-State: APuU4Z8ghSqrn0YP8/DAeeYDfl9hJ9il/PPKiFGUbkRjNCfT2unhl8WA
	jMmVZG6Ba0oLSUCKrKbI97hRwbVamMGNGgF8YRkEfZ6HbpZLzGrT7SHE4WGoAsclBC0B0BCXIEi
	rvVk/y3DEYn2FbfSEkVJCgRNMena9OT8cGf8nxJ5v
X-Gm-Gg: AZFdTZcwcWLFQVq/YrFf1/TITKhSDtqHckFQSL0zFRIWZhcdu+qhLi8x4TGWfcxgcP7
	fBM4MNtE/jhF/spquipCbYaAFALPuyw9kBDqg+FqZZCQPr1k96K0ZOa8aaMoXdm3lbImuUx3mMx
	gGUAqORr08IDNcjM3EL0MUVCrtClNVd1AIQFMkKqmiLr9XAjd4ArADOTOyGjODrjFiF6ZFrrdu5
	MWvZimHPiJuq/GsTeuM80ivvbpjfAvV6Y8wSTDtOmhHwqieSpT/eG6T6eb3ozGsOrv1sz92EbtO
	NToSGOcNf4ufley8ffYFR6NiQHE/2bPICvcLQtbELMpLUtMzwuSBG/RwTgeIpRfYQj2eg0o0W3E
	Omno6VBo+isjq030HqWiwQQsuJUJ67us+vmhJkGA1VY4vtrm9gx+cO631e0kwfvwXCwF9CHLCD3
	WVG9cnjd44KEWuPgxRB/+0Y4UKipuxv8quGJ2KxATVHgMoFeQ6yRaZ2MbyQZMD3W8n6+UxG6sBV
	jb5EjwDIiFoFH08829dstCFwcPoUmVdmGNZbA==
X-Received: by 2002:a05:600c:c0c6:b0:4bb:b0d8:333c with SMTP id
 5b1f17b1804b1-4bbb0d8335emr251595075e9.31.1796161421279; Tue, 01 Dec 2026
 13:43:41 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261130232454.176395-1-weihsu@google.com>
In-Reply-To: <20261130232454.176395-1-weihsu@google.com>
From: Nick Desaulniers <ndesaulniers@google.com>
Date: Tue, 1 Dec 2026 13:43:30 -0800
X-Gm-Features: Aa3M54o3sxJxAFEwQlhC3aymaA1HxtvAUgLRZn48zT_WN4Z8-BlBkPT4IShABaM
Message-ID: <CAKwvOdmTr2ySKyoXorwQeObcjw_35w12tXy69XYz3ZxrY4eriA@mail.gmail.com>
Subject: Re: [PATCH] ARM: stacktrace: Fix Clang frame pointer upper bound and
 alignment check
To: Wei-chung Hsu <weihsu@google.com>
Cc: Russell King <linux@armlinux.org.uk>, Nathan Chancellor <nathan@kernel.org>, 
	Bill Wendling <morbo@google.com>, Justin Stitt <justinstitt@google.com>, 
	linux-arm-kernel@lists.infradead.org, llvm@lists.linux.dev, 
	linux-kernel@vger.kernel.org, ptsm@linux.microsoft.com, 
	Ard Biesheuvel <ardb@kernel.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261201_134344_947645_F536D2E7 
X-CRM114-Status: GOOD (  27.04  )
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

On Mon, Nov 30, 2026 at 3:25=E2=80=AFPM Wei-chung Hsu <weihsu@google.com> w=
rote:
>
> When built with Clang (CONFIG_CC_IS_CLANG) and frame pointers
> (CONFIG_FRAME_POINTER), unwind_frame() reads two 32-bit words starting
> at fp: *(unsigned long *)(fp) and *(unsigned long *)(fp + 4), i.e. 8
> bytes [fp, fp + 7].
>
> However, frame_pointer_check() copied the GCC upper-bound check
> (fp > high - 4), which assumes accesses stay below fp (fp - 12 .. fp - 4)=
.
> It also does not verify 4-byte alignment of fp.
>
> With CONFIG_VMAP_STACK=3Dy, if an interrupt or lockdep trace_hardirqs_on(=
)
> unwinds through hand-written assembly that uses r11 (fp) as a scratch
> pointer (such as __aes_arm_encrypt / __aes_arm_decrypt), an unaligned or
> top-of-stack fp value in (high - 8, high - 4] (e.g. 0xf554bffb or
> 0xf6733ff9, 5-7 bytes below high) passes frame_pointer_check(), and the
> subsequent read of *(unsigned long *)(fp + 4) faults into the unmapped
> VMAP_STACK guard page:
>
>   Unable to handle kernel paging request at virtual address f554c000
>   Internal error: Oops: 207 [#1] SMP ARM
>   PC is at walk_stackframe+0x11c/0x17c
>    walk_stackframe from return_address+0x6c/0xa8
>    return_address from trace_hardirqs_on+0x158/0x1e8
>    trace_hardirqs_on from __aes_arm_encrypt+0x4b8/0x500
>
> Reject unaligned frame pointers via !IS_ALIGNED(fp, 4) and tighten the
> Clang upper bound to fp > high - 8 so both *(fp) and *(fp + 4) stay
> strictly within [low, high).
>
> Fixes: b4d5ec9b39f8 ("ARM: 8992/1: Fix unwind_frame for clang-built kerne=
ls")

One of these days we'll get all these unwinders right.

Until then this needs

Cc: stable@vger.kernel.org

I assume you're also familiar with https://www.arm.linux.org.uk/developer/ =
?

> Signed-off-by: Wei-chung Hsu <weihsu@google.com>
> ---
>  arch/arm/kernel/stacktrace.c | 4 +++-
>  1 file changed, 3 insertions(+), 1 deletion(-)
>
> diff --git a/arch/arm/kernel/stacktrace.c b/arch/arm/kernel/stacktrace.c
> index 620aa82e3bdd..3cbab5286f10 100644
> --- a/arch/arm/kernel/stacktrace.c
> +++ b/arch/arm/kernel/stacktrace.c
> @@ -64,8 +64,10 @@ static int frame_pointer_check(struct stackframe *fram=
e)
>         high =3D ALIGN(low, THREAD_SIZE);
>
>         /* check current frame pointer is within bounds */
> +       if (!IS_ALIGNED(fp, 4))
> +               return -EINVAL;

It's probably worthwhile to add this check, but I think you should do
so BEFORE the comparison of `pc` above for a few reasons:
1. the comment above (L66) is more about the bounds check than
alignment; you didn't update the comment.
2. the caller of frame_pointer_check, unwind_frame, will end up
dereferencing pc if frame_pointer_check fails the pc bounds check; it
probably should not if the fp is not 4B aligned. Having
frame_pointer_check return -EINVAL BEFORE the pc bounds check I think
would help avoid that.

>  #ifdef CONFIG_CC_IS_CLANG
> -       if (fp < low + 4 || fp > high - 4)
> +       if (fp < low + 4 || fp > high - 8)
>                 return -EINVAL;
>  #else
>         if (fp < low + 12 || fp > high - 4)
> --
> 2.56.1.839.g22a8290db9-goog
>


--=20
Thanks,
~Nick Desaulniers

