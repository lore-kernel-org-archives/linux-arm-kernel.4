Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 496FB606A32F
	for <linux-arm-kernel@archiver.kernel.org>; Tue,  8 Dec 2026 17:14:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=YRvCatNk;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=YSOh6fD8
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:Cc:To:Subject:Message-ID:Date:From:In-Reply-To:References:
	MIME-Version:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=UMYKYYxmnG3PDVrgTVRowziHxp6X7oEE/kMNqWmRLZk=; b=YRvCatNkH4Gzd3
	yWSmd5GypP5bLlxyJb3bx35b4B6mQyiJ7VIVjFr8XOiy7Ca4WW0tDPkKBgyaUBSUMbo1jxCB0lvIB
	MUImMGJXpFxQOpUNWrY+YwlJg8dWxU3oRdQ1HhVsBRfTzYlwOgWMO/ApWcry/qi5Q1oMFvEgTyI2g
	9B3crrrWxbcMI7sgmC7bJIQ5TQxb5wT/4HstNuyaaC4Hsh+VfsFCJ5IjCQZxs0072VITN+HWIZUBf
	SHB+4BmCtopVcc1Hyihkrs3Oe1nFMx3oOwtQoBumbkUJNwysIWZhghITN4+pvUBO572LEPJItR4VF
	y1Y9u0XPc0Ky83NHIW5A==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaylc-00000009n42-0Kt5;
	Tue, 08 Dec 2026 17:14:16 +0000
Received: from mail-dl1-x122b.google.com ([2607:f8b0:4864:20::122b])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xayks-00000009mvB-3UMt
	for linux-arm-kernel@lists.infradead.org;
	Tue, 08 Dec 2026 17:13:32 +0000
Received: by mail-dl1-x122b.google.com with SMTP id a92af1059eb24-1b5d5df1f13so3646c88.0
        for <linux-arm-kernel@lists.infradead.org>; Tue, 08 Dec 2026 09:13:30 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796750010; cv=none;
        d=google.com; s=arc-20260327;
        b=qKLNUX8ERTA85D3OTfP2Y5r3sSA+YC168HigJbBDC7MWVTt3ea5KRoFgA/LtSh+M8g
         yVkPF8QDGEDO95H4ymtxxM7PTMkw19hUY5gVAh8W4tjX2g8422mTCKvwh1AggeQntlnk
         8Zu2xiXgBcAaOAM+M3ITifZZ7bF07kzFFqkGdVp8G0lM0IIAT7aYvuAOiwpoo/aXSOXW
         DiriJzanriYhfX+yhTs8XD+LTazIEQO0QX89cc4wcMFlxN0cGhOcM9nzyt+Xqg9adjm8
         Z5R/hMSqLhe31R3igBw/LtUpe73sd8UOO/2an2iZbGDwzb08UWu5utVgxSvQzvkqOXpr
         mmtg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=UMYKYYxmnG3PDVrgTVRowziHxp6X7oEE/kMNqWmRLZk=;
        fh=J02Jpk0b2oCr3FISIblE3NepaBepvPspOx77vJRDzrc=;
        b=szK99t1xfTuwPqsivLURfDVJ9rVS4FNrwKaXFCQrE7nCfqtHs2ndoKewTEc8WycvOx
         AsSdS/3LD8p6azcGb9oPo64az1p7iLKWyEhQnKQ7gyTQrOu3E7onOfggSwSKrHmPmFm1
         VZ0zgLEd6TjiQRuRGh2qTOzFyrgU3JdEmhtHhKr+74aO4o0Isus+QUMez6XRQSwOu6aA
         nhgDhkHltGGn31nhHK+T++hMl6oHE5roWSdl1L/m788PC7eRMwezatxZQSyTC9x9bRd7
         ychuOUJohCB2qoGdJp2HTrfcZepHBxFk4ZZVQYhuJYijXEQjFu1Tx0/JwnEpv3eXVJSU
         a7QA==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796750010; x=1797354810; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=UMYKYYxmnG3PDVrgTVRowziHxp6X7oEE/kMNqWmRLZk=;
        b=YSOh6fD8OMumn8t0SxtAXM2GQBUzy5huLpAkMIjSDve0xXkHPF+C8AhCZoorCu1SiT
         RlRD80Fiqd981SSItLUAJMqMRI6cAeV73Axt22j/cinEspz040mbVjkD7CenCtPsgFro
         B+WHD+21ukZsymJMoeSUTMGgCDuV3h0L6P7vTxgnUR4ARnY2E+2YuudNE4KstZDQdsnS
         NLGR9t1Q+pBdG8ylHt9KXx7KpkJ8lNtN8GK2+ZiF9rhKqoRIqlpxzYuygHLlHw0RPk5P
         nVB9WGSwNClsPKZpzxfcnGAI5E56yid5A+aGScOKyULT6w08TcTg+BbSzv6WjuJ0X8/b
         qtyg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796750010; x=1797354810;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=UMYKYYxmnG3PDVrgTVRowziHxp6X7oEE/kMNqWmRLZk=;
        b=b9j/LIYdrwCkjSyrxnRlqeCZAI/JdS3JKr3MX7d4JIkBxYEyRLEOEFN4VxEOGV/R17
         h096DINfmhVFESFr5xetKQVqtmFd+DPet20dYZ+lfwrN6xGl1wfeybAhw7kVDW8BXMer
         qj0ZtVPFNk7BZsJSe6DKXCTYcXXfwTFy5wNI/hZa3smkdt4TP6zRTe+eG4fZGBrmF6UI
         wnzb/243hYEyUAEimMNI8FwDZV+LeztkE+WmjrdVJ0IzHnFuqxp4SeMbPG6AA6+BlReC
         n4S0eXJB7daloI041zkl4/NN1Hmb1q0SOboUnjVkUbqaAKbXCUosxn4+mVPKQT7MC8iK
         t87A==
X-Forwarded-Encrypted: i=1; AL+hErE47pKqmRaNyhAojVtLgLoo1N9ghIPQ76N8ViZxPsoipuFxzVCCP9PMrfNBhZu5O530t9JYkvaKz85qE2Gil1mD@lists.infradead.org
X-Gm-Message-State: APuU4Z/G/m5K6AO9Qmdg9xPAX52+Kssc7j4m+kp1NXXR0PA3cHF1v9AI
	c1x3EG68ugTVpMgOoV3p9Q3j5W9NkRrpo/BIN8KMiV5v4fn9yPLgegKVw1M+4ae0COkmZjZJsW5
	PGCqoLP+ptpDeWDGeibLkPmOaf/ZpXfGeMMo3wLjhi8D1WWZy0CwvoC7S
X-Gm-Gg: AZFdTZcQoxP+PZ99deZymq2SoVyE3Mka/F7hq/avwPAa/l/8Y6uMM7eZ+7KSuYP3SGq
	mdjwMSSj5FKzHByJPXSIYW/SHSlSF/Yz8eX1WtuZduHp4sNs0G9pUY+RGjPeHKB9FfMJt2fMda8
	UsGG3zns15QMYs+LwnRxmSH0IVguB6J+17ISjwzjxSH9ptNbQYIoES/umCfB9oQ/Lr0Cli24KFO
	pZopRTTyVKZnx5OQVCLDtSdpJyIJ7go/kVqPlJZ66FEkS4F9AD96pZ7pksx4u+joIntT0Vs0fnj
	zh67vnn05wC/E7lOpMV8YI0Keex+vSyMioaVdh5dr8FdwAYaSGFD02XwIzMiMSa7TZzg+IHDk5b
	LHAlDuj5el6dlbH78bmNvaSa4f7p5ruo32ovZkVu9cigxjJDxStPUmMgpkYDTysSKr0WG9edmKn
	FkdTl71rr5ZkLqaqkSVVLUAZLS2bIJIjtwp+wi02qpKc7G5INDTdatlqkX+AoSFeqOEViloCXOQ
	egieWi/SOnckjoMejc7FZE+tOoDCEnDOSrt7Tnd2ltd3Z2QSnEyQnJNDg==
X-Received: by 2002:a05:7022:ea4b:b0:1b5:f642:c9a8 with SMTP id
 a92af1059eb24-1b5f642cbd0mr2294081c88.24.1796750008730; Tue, 08 Dec 2026
 09:13:28 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261202193116.982004-1-weihsu@google.com>
In-Reply-To: <20261202193116.982004-1-weihsu@google.com>
From: Nick Desaulniers <ndesaulniers@google.com>
Date: Tue, 8 Dec 2026 09:13:14 -0800
X-Gm-Features: Aa3M54rlOL6peGnAMq_12DK-34Qh3WHWg5FyyZGuzfUbuWeiuSJ_dlnVK5df-Mg
Message-ID: <CAKwvOdnmPU-gsyD88N0TQE7gSVNFtAgitSSkghRLKn5opY=vhg@mail.gmail.com>
Subject: Re: [PATCH v2] ARM: stacktrace: Fix Clang frame pointer upper bound
 and alignment check
To: Wei-chung Hsu <weihsu@google.com>
Cc: Russell King <linux@armlinux.org.uk>, Nathan Chancellor <nathan@kernel.org>, 
	Bill Wendling <morbo@google.com>, Justin Stitt <justinstitt@google.com>, 
	Ard Biesheuvel <ardb@kernel.org>, Prasanna Kumar T S M <ptsm@linux.microsoft.com>, 
	linux-arm-kernel@lists.infradead.org, llvm@lists.linux.dev, 
	linux-kernel@vger.kernel.org, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261208_091330_919509_EB520B54 
X-CRM114-Status: GOOD (  26.31  )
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
X-Spam-Status: No, score=-24.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIMWL_WL_MED,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_IN_DEF_DKIM_WL
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, Dec 2, 2026 at 11:31=E2=80=AFAM Wei-chung Hsu <weihsu@google.com> w=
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
> Reject unaligned frame pointers via !IS_ALIGNED(fp, 4) before the
> call_with_stack() pc check (call_with_stack() always keeps fp 4-byte
> aligned on both Clang and GCC), and tighten the Clang upper bound to
> fp > high - 8 so both *(fp) and *(fp + 4) stay strictly within
> [low, high).
>
> Fixes: b4d5ec9b39f8 ("ARM: 8992/1: Fix unwind_frame for clang-built kerne=
ls")
> Cc: stable@vger.kernel.org
> Signed-off-by: Wei-chung Hsu <weihsu@google.com>

Reviewed-by: Nick Desaulniers <ndesaulniers@google.com>

> ---
> Changes in v2:
> - Move the !IS_ALIGNED(fp, 4) check before the call_with_stack() pc check
>   with its own comment (per Nick Desaulniers). Dropped Prasanna's v1
>   Reviewed-by due to the control-flow reorder.
> - Add Cc: stable@vger.kernel.org (per Nick Desaulniers).
> - Verified call_with_stack() in arch/arm/lib/call_with_stack.S maintains
>   4-byte fp alignment on both Clang and GCC.
> - Will submit to Russell King's ARM patch tracker after list review.
>
> Link to v1: https://lore.kernel.org/all/20261130232454.176395-1-weihsu@go=
ogle.com/
>
>  arch/arm/kernel/stacktrace.c | 6 +++++-
>  1 file changed, 5 insertions(+), 1 deletion(-)
>
> diff --git a/arch/arm/kernel/stacktrace.c b/arch/arm/kernel/stacktrace.c
> index 620aa82e3..dae8ac614 100644
> --- a/arch/arm/kernel/stacktrace.c
> +++ b/arch/arm/kernel/stacktrace.c
> @@ -50,6 +50,10 @@ static int frame_pointer_check(struct stackframe *fram=
e)
>         unsigned long fp =3D frame->fp;
>         unsigned long pc =3D frame->pc;
>
> +       /* check current frame pointer is 4-byte aligned */
> +       if (!IS_ALIGNED(fp, 4))
> +               return -EINVAL;
> +
>         /*
>          * call_with_stack() is the only place we allow SP to jump from o=
ne
>          * stack to another, with FP and SP pointing to different stacks,
> @@ -65,7 +69,7 @@ static int frame_pointer_check(struct stackframe *frame=
)
>
>         /* check current frame pointer is within bounds */
>  #ifdef CONFIG_CC_IS_CLANG
> -       if (fp < low + 4 || fp > high - 4)
> +       if (fp < low + 4 || fp > high - 8)
>                 return -EINVAL;
>  #else
>         if (fp < low + 12 || fp > high - 4)
> --
> 2.56.1.915.g69d5ec7298-goog
>


--=20
Thanks,
~Nick Desaulniers

