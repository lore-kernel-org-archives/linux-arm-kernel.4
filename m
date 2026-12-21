Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F1E1D606A330
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 21 Dec 2026 21:03:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=HLb9p2ve;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=aaSnW8Y5
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:Cc:To:Subject:Message-ID:Date:From:In-Reply-To:References:
	MIME-Version:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=yuzIRbOi17hiiXNmz52sinWAXzaI57oklMIPCW4AgRo=; b=HLb9p2veEy7c2s
	umeUwxWtZEDduGtKay914I2VkO3THR+USfWsU21/C3Bx6Nd47+izEDzTNgHjg3WblqB2k1/I3SGl/
	IYY89klyXucWJQ++GO2ZIYHd/GBD7NxJsq87QC+rf/6sHk9UNXLCo5uUMmvs62GFg93wBK/w2ieDA
	fCEn6Qv2ICNqJtTn4dsh3rSr/8aJZSwiKc2Ot0n5J30Td+Xl2o0tEr29UcOfZQPgorA2xQjqk+Djg
	h+c/JG0fcrAg9QrZ9FSeg9mjuEMiL0Kh3zYxyoUeiXx42HoSHNa/uViHbFQ7/PdbxGorXSi+m3mAt
	nKH7eU4KqBCAXSAOVw+w==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfkXi-00000009DYw-1e2q;
	Mon, 21 Dec 2026 21:03:38 +0000
Received: from mail-ua1-x92b.google.com ([2607:f8b0:4864:20::92b])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfkXe-00000009DYU-3aNT
	for linux-arm-kernel@lists.infradead.org;
	Mon, 21 Dec 2026 21:03:36 +0000
Received: by mail-ua1-x92b.google.com with SMTP id a1e0cc1a2514c-9a390d301abso8656241.2
        for <linux-arm-kernel@lists.infradead.org>; Mon, 21 Dec 2026 13:03:33 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797887013; cv=none;
        d=google.com; s=arc-20260327;
        b=QJKlSS3+6wUpub/oapckmfwtq9hAHEkHqOR3k8E32w1U2Xmw/16xhL7DnSaBrw7Dfp
         dGgaZNQT5d90ho/nqwceZC1KA0fUHX0Lqsi2RC5JfcACMLxFLB7ATg7mL7I8ZbYN3e2p
         47dhK9PT7LcQAc/GkBihCTcw1FWNrBVmsyedd1gX8KcBVw9aWcUZXa+9KQCYe4x/J8hD
         vKHaEPptr/LH3ttllPhzsjXnq2iBFT0j/v3luDp2voG4hYPcpOmB8+yJiIt3vmzTh2L5
         YCMzAznOY3HnBDqiCVf09UEJISeSRvhkBdZGIneGu9E9VjAHTwMtf+KROhxJeTg72WpR
         euUg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=yuzIRbOi17hiiXNmz52sinWAXzaI57oklMIPCW4AgRo=;
        fh=dmpZ+PymtKQDR6DmNSy76OxprXwQqAb9hHfJA3mARDI=;
        b=IiowaRMGdq2L+VVaEhWKo0iZi84pahXtUIit9EYGL5BH3QrW9iSGK92Z8jH7hG7YsW
         DfqZ2rSTuXwqcnAsnemQOhTZi7wagOzD294bgMeJy/ZvzgenbXZmMQ2ojcS1JbqnCbCA
         sDiluwgRqr+fuj6EnuSxRXNA6le4eeb+0V66X3ayLpwRFZiaxzusrJuBxHzRK9quuxof
         vDu5CP+PxODqpCYdn66goxpOn/CGIjuOZXNiSP0xZcQ69Hth7BJwnGjz0O68vVJi7wOu
         aPgAbzGMlmiPk4q9hTVDhUAInfX/o4vP8luZVg5O3ZV6dfpaX5VeCBlYBaWh8zJDWao+
         37pg==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797887013; x=1798491813; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=yuzIRbOi17hiiXNmz52sinWAXzaI57oklMIPCW4AgRo=;
        b=aaSnW8Y5El98nIFXNjNaIAcNXtSPSm82JuiKUAhSrXR7qT2Jgve+XCkds4Y2HO0C6q
         /uSQxozNy1A/uQOLD41ZgK+ALxnHyVA6buvjXl//eI4/LUsmN8HSDds4eJq6r9i0yfaX
         /qf8I8T9RKdUHPwTQ6Rd/8wbQLqSgT3qXW+Zss2U+lAojalsNmGvZXtyx6QXXq0bozm2
         VioE0PjXabHOh1XuR9HmJu7/ty08dt70+RoPwMEJ5pMrznHxKmGoDAjYSucB80kZ+dGb
         cmFC6IvkNblvyeyd9+YtJcduvkvsZaBdlculqGX+RNSkcT17q42jThwcKXW6fcRK2ZuX
         5ptg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797887013; x=1798491813;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=yuzIRbOi17hiiXNmz52sinWAXzaI57oklMIPCW4AgRo=;
        b=AWd1wfBVtRMMwlaFiOczwYKlnU8eybU5dj7DowronStEsvTDds1LB4Gxygpu4ZGwMU
         FVc2AkpuZ5gRiXRv+d1seeXIJS1ScPAovgpkRs49WRbWnnnPBv4xTeJ8750ukntZwUla
         barvGVRL80m3tAROHtKXrx9XG8yOhQJh8aauo4YhI9oHtu8ZYcbLN4IlFs0j8LD4w/gr
         k6sbYHO/OEI7MP3wkFs6IHywFCVK3lI4gfesmRhIyUuvViW8IHWeHEjNXGcRGDjXX7fr
         80QddtZQtND9C7B8FSpnzmr1fx/CapExnYw6FS14uyl1pUFFYDI+e0zx2r87mfvhXvxD
         CxWQ==
X-Forwarded-Encrypted: i=1; AL+hErF0djdHJs/oH7/5LTeoDq1vw9tvegeiO0e2XBsBQWMo0CnwlmPedaDMglbOM6AyT6BBFx+7yugKADNGViBDZ0w2@lists.infradead.org
X-Gm-Message-State: AB4q+uHMGzS6b9TzofpXYvYtsAl8plm5hBurU7LrH1fR3l6Z4n1Rf/43
	TyTZnhoOQ8NponTfLbnTZNwWIWNNJZCRW538acOnGEKH5rjhQg3r7I0/QqSjwPV5X9YUvwJNR+M
	vtePUAu9/GRX+CjTjanlPIwJuGMytUJId3gk/zxELteM/8avLWlRuom5V
X-Gm-Gg: AZFdTZc7r0NoShEzV4Fz6oG1MZz/G7g5DuVLty7gehn7Fp1u1j+UfJZuQ9T7Je6Qpdo
	kuwWvDI6TZPaabxf3pAvH/I9OS9JBTdSY2yV979WGUupH5x7xyUMqBOegl79g4c2Z7aXUrANQN7
	vcmHM85Zj3m0wLmhWvihZ5Dq5q8o1xiAPJ8V4mPb+4/2YWtmAudf0/CgRWhhFPvYyxj6HpN+eKf
	t+pj7rtNNLUPEkxyMgleuu9+raJzyiaWpwZV31w//EUNFZ3fqqLqZUM4i9KOVTDS+iUAqXnbBoz
	apg6F3+m2lENVEWpH0374nNwBfvAwSpl/4QDglCWsBA+gtxv8McqMf8X41TeWTxBCDC9izIun3M
	gYxgVifqxR+22AzsDcAOuSuXsi9oesouGGFzNasxlE77edi1qAnXYvdxgsQkLMqOGpDHo03X853
	i4Q+i0QxVuXGmbRubgvN5jAXQ5AEpUgOzbF5H1
X-Received: by 2002:a05:6122:3d04:b0:5f1:9e8e:f117 with SMTP id
 71dfb90a1353d-5f1d89440c8mr2918676e0c.9.1797887011735; Mon, 21 Dec 2026
 13:03:31 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261219013417.3965790-1-kees@kernel.org>
In-Reply-To: <20261219013417.3965790-1-kees@kernel.org>
From: Justin Stitt <justinstitt@google.com>
Date: Mon, 21 Dec 2026 13:03:20 -0800
X-Gm-Features: Aa3M54pPM5XiDXUrfAor8tTPhMYJrdI0b4LhOUSOBU2WiLVjcELhp-ymtREwMog
Message-ID: <CAFhGd8pxc0-T1_g52x+wY+B5tUkCCpEkyJ2o4kubimGJtb=fOA@mail.gmail.com>
Subject: Re: [PATCH v2] ubsan: Allow individual sanitizers to trap
To: Kees Cook <kees@kernel.org>
Cc: Nathan Chancellor <nathan@kernel.org>, Catalin Marinas <catalin.marinas@arm.com>, 
	Will Deacon <will@kernel.org>, Thomas Gleixner <tglx@kernel.org>, Ingo Molnar <mingo@redhat.com>, 
	Borislav Petkov <bp@alien8.de>, Dave Hansen <dave.hansen@linux.intel.com>, x86@kernel.org, 
	Arnd Bergmann <arnd@arndb.de>, Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
	Andrew Morton <akpm@linux-foundation.org>, Nicolas Schier <nsc@kernel.org>, 
	Marco Elver <elver@google.com>, llvm@lists.linux.dev, linux-hardening@vger.kernel.org, 
	Mark Rutland <mark.rutland@arm.com>, "H. Peter Anvin" <hpa@zytor.com>, 
	Andrey Konovalov <andreyknvl@gmail.com>, Andrey Ryabinin <ryabinin.a.a@gmail.com>, 
	linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org, 
	kasan-dev@googlegroups.com, linux-kbuild@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261221_130334_971925_869D3501 
X-CRM114-Status: GOOD (  39.38  )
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
X-Spam-Status: No, score=-25.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIMWL_WL_MED,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_IN_DEF_DKIM_WL
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi,

On Fri, Dec 18, 2026 at 8:56=E2=80=AFPM Kees Cook <kees@kernel.org> wrote:
>
> Enabling sanitizers for a given workload tends to be a progressive
> effort across each kind of misbehavior, and have different coverage
> properties. In particular, I'd like to have bounds checks trap without
> losing the warnings about shifts, but the only choices are to trap on
> shifts too, or not to enforce neither.
>
> Add UBSAN_BOUNDS_TRAP, UBSAN_SHIFT_TRAP, UBSAN_DIV_ZERO_TRAP,
> UBSAN_BOOL_TRAP, and UBSAN_ENUM_TRAP, which each make one sanitizer trap
> while the others keep warning:
>
>         # CONFIG_UBSAN_TRAP is not set
>         CONFIG_UBSAN_BOUNDS=3Dy
>         CONFIG_UBSAN_BOUNDS_TRAP=3Dy
>         CONFIG_UBSAN_SHIFT=3Dy
>
> UBSAN_TRAP=3Dy still means that everything traps, and hides the new
> options, as WERROR hides DRM_WERROR. Like UBSAN_TRAP, they are
> unavailable with COMPILE_TEST, so allmodconfig is built as before. They
> need -fsanitize-trap=3D, which means Clang, or GCC 13 or later.
>
> The other sanitizers get no such option: UBSAN_UNREACHABLE already
> panics, UBSAN_ALIGNMENT is deliberately kept from trapping, and
> UBSAN_INTEGER_WRAP is still marked BROKEN.
>
> Have the new options and UBSAN_TRAP select a hidden UBSAN_ANY_TRAP,
> which enables the decoding of Clang's traps on x86 and arm64. Enable the
> trap-only UBSAN_LOCAL_BOUNDS with UBSAN_BOUNDS_TRAP too, teach LKDTM
> about that option, and keep debug.config from trapping.
>
> Tested in QEMU on x86_64 and arm64, with Clang 23 and GCC 16, using
> lib/test_ubsan.c, LKDTM's ARRAY_BOUNDS, FAM_BOUNDS, and PTR_BOUNDS, and
> a module that trips one sanitizer at a time. Each option makes only its
> own sanitizer trap. (Only Clang emitted an enum check, and
> UBSAN_DIV_ZERO needs GCC.) With UBSAN_TRAP=3Dy, vmlinux is unchanged apar=
t
> from LKDTM.
>
> Written with an LLM's help.
>
> Suggested-by: Nathan Chancellor <nathan@kernel.org>
> Link: https://lore.kernel.org/all/20261219000602.GB1622007@ax162/
> Signed-off-by: Kees Cook <kees@kernel.org>

Reviewed-by: Justin Stitt <justinstitt@google.com>

> ---
> v2:
> - Give each sanitizer an option to trap, instead of one to warn despite
>   UBSAN_TRAP (Nathan Chancellor)
> - Say who wants this (me), and why :)
> v1: https://lore.kernel.org/all/20261217110524.2799846-1-kees@kernel.org/
>
>  arch/arm64/kernel/debug-monitors.c |  2 +-
>  arch/arm64/kernel/traps.c          |  2 +-
>  arch/x86/kernel/traps.c            |  2 +-
>  drivers/misc/lkdtm/bugs.c          | 24 ++++++-----
>  include/linux/ubsan.h              |  2 +-
>  kernel/configs/debug.config        |  4 ++
>  lib/Kconfig.ubsan                  | 67 +++++++++++++++++++++++++++++-
>  lib/ubsan.c                        |  2 +-
>  scripts/Makefile.ubsan             |  7 ++++
>  9 files changed, 95 insertions(+), 17 deletions(-)
>
> diff --git a/arch/arm64/kernel/debug-monitors.c b/arch/arm64/kernel/debug=
-monitors.c
> index e271fbac5f827..e6fe7ee6645ed 100644
> --- a/arch/arm64/kernel/debug-monitors.c
> +++ b/arch/arm64/kernel/debug-monitors.c
> @@ -219,7 +219,7 @@ static int call_el1_break_hook(struct pt_regs *regs, =
unsigned long esr)
>                 (esr_brk_comment(esr) & ~KASAN_BRK_MASK) =3D=3D KASAN_BRK=
_IMM)
>                 return kasan_brk_handler(regs, esr);
>
> -       if (IS_ENABLED(CONFIG_UBSAN_TRAP) && esr_is_ubsan_brk(esr))
> +       if (IS_ENABLED(CONFIG_UBSAN_ANY_TRAP) && esr_is_ubsan_brk(esr))
>                 return ubsan_brk_handler(regs, esr);
>
>         if (IS_ENABLED(CONFIG_KGDB)) {
> diff --git a/arch/arm64/kernel/traps.c b/arch/arm64/kernel/traps.c
> index d6391ab20db38..05519f75606ee 100644
> --- a/arch/arm64/kernel/traps.c
> +++ b/arch/arm64/kernel/traps.c
> @@ -1096,7 +1096,7 @@ int kasan_brk_handler(struct pt_regs *regs, unsigne=
d long esr)
>  }
>  #endif
>
> -#ifdef CONFIG_UBSAN_TRAP
> +#ifdef CONFIG_UBSAN_ANY_TRAP
>  int ubsan_brk_handler(struct pt_regs *regs, unsigned long esr)
>  {
>         die(report_ubsan_failure(esr & UBSAN_BRK_MASK), regs, esr);
> diff --git a/arch/x86/kernel/traps.c b/arch/x86/kernel/traps.c
> index 30aa8369957e9..c25e04b71bcba 100644
> --- a/arch/x86/kernel/traps.c
> +++ b/arch/x86/kernel/traps.c
> @@ -448,7 +448,7 @@ noinstr bool handle_bug(struct pt_regs *regs)
>                 break;
>
>         case BUG_UD1_UBSAN:
> -               if (IS_ENABLED(CONFIG_UBSAN_TRAP)) {
> +               if (IS_ENABLED(CONFIG_UBSAN_ANY_TRAP)) {
>                         pr_crit("%s at %pS\n",
>                                 report_ubsan_failure(ud_imm),
>                                 (void *)regs->ip);
> diff --git a/drivers/misc/lkdtm/bugs.c b/drivers/misc/lkdtm/bugs.c
> index 7c799fef89a89..fc0d162dda1f8 100644
> --- a/drivers/misc/lkdtm/bugs.c
> +++ b/drivers/misc/lkdtm/bugs.c
> @@ -414,6 +414,17 @@ static void lkdtm_OVERFLOW_UNSIGNED(void)
>         ignored =3D value;
>  }
>
> +static void pr_expected_bounds_config(void)
> +{
> +       if (!IS_ENABLED(CONFIG_UBSAN_BOUNDS))
> +               pr_expected_config(CONFIG_UBSAN_BOUNDS);
> +       else if (IS_ENABLED(CONFIG_UBSAN_TRAP) ||
> +                !IS_ENABLED(CONFIG_CC_HAS_SANITIZE_TRAP))
> +               pr_expected_config(CONFIG_UBSAN_TRAP);
> +       else
> +               pr_expected_config(CONFIG_UBSAN_BOUNDS_TRAP);
> +}
> +
>  /* Intentionally using unannotated flex array definition. */
>  struct array_bounds_flex_array {
>         int one;
> @@ -460,10 +471,7 @@ static void lkdtm_ARRAY_BOUNDS(void)
>         kfree(not_checked);
>         kfree(checked);
>         pr_err("FAIL: survived array bounds overflow!\n");
> -       if (IS_ENABLED(CONFIG_UBSAN_BOUNDS))
> -               pr_expected_config(CONFIG_UBSAN_TRAP);
> -       else
> -               pr_expected_config(CONFIG_UBSAN_BOUNDS);
> +       pr_expected_bounds_config();
>  }
>
>  struct lkdtm_cb_fam {
> @@ -502,10 +510,8 @@ static void lkdtm_FAM_BOUNDS(void)
>         if (!IS_ENABLED(CONFIG_CC_HAS_COUNTED_BY))
>                 pr_warn("This is expected since this %s was built with a =
compiler that does not support __counted_by\n",
>                         lkdtm_kernel_info);
> -       else if (IS_ENABLED(CONFIG_UBSAN_BOUNDS))
> -               pr_expected_config(CONFIG_UBSAN_TRAP);
>         else
> -               pr_expected_config(CONFIG_UBSAN_BOUNDS);
> +               pr_expected_bounds_config();
>  }
>
>  struct lkdtm_extra {
> @@ -577,10 +583,8 @@ static void lkdtm_PTR_BOUNDS(void)
>         if (!IS_ENABLED(CONFIG_CC_HAS_COUNTED_BY_PTR))
>                 pr_warn("This is expected since this %s was built with a =
compiler that does not support __counted_by_ptr\n",
>                         lkdtm_kernel_info);
> -       else if (IS_ENABLED(CONFIG_UBSAN_BOUNDS))
> -               pr_expected_config(CONFIG_UBSAN_TRAP);
>         else
> -               pr_expected_config(CONFIG_UBSAN_BOUNDS);
> +               pr_expected_bounds_config();
>  }
>
>  static void lkdtm_CORRUPT_LIST_ADD(void)
> diff --git a/include/linux/ubsan.h b/include/linux/ubsan.h
> index 3ab8d38aedb8d..e0c787b226930 100644
> --- a/include/linux/ubsan.h
> +++ b/include/linux/ubsan.h
> @@ -2,7 +2,7 @@
>  #ifndef _LINUX_UBSAN_H
>  #define _LINUX_UBSAN_H
>
> -#if defined(CONFIG_UBSAN_TRAP) || defined(CONFIG_UBSAN_KVM_EL2)
> +#if defined(CONFIG_UBSAN_ANY_TRAP) || defined(CONFIG_UBSAN_KVM_EL2)
>  const char *report_ubsan_failure(u32 check_type);
>  #else
>  static inline const char *report_ubsan_failure(u32 check_type)
> diff --git a/kernel/configs/debug.config b/kernel/configs/debug.config
> index ac878669c1936..7ec68d2cfefed 100644
> --- a/kernel/configs/debug.config
> +++ b/kernel/configs/debug.config
> @@ -27,7 +27,11 @@ CONFIG_SECTION_MISMATCH_WARN_ONLY=3Dy
>  # Generic Kernel Debugging Instruments
>  #
>  # CONFIG_UBSAN_ALIGNMENT is not set
> +# CONFIG_UBSAN_BOOL_TRAP is not set
> +# CONFIG_UBSAN_BOUNDS_TRAP is not set
>  # CONFIG_UBSAN_DIV_ZERO is not set
> +# CONFIG_UBSAN_ENUM_TRAP is not set
> +# CONFIG_UBSAN_SHIFT_TRAP is not set
>  # CONFIG_UBSAN_TRAP is not set
>  CONFIG_DEBUG_FS=3Dy
>  CONFIG_DEBUG_FS_ALLOW_ALL=3Dy
> diff --git a/lib/Kconfig.ubsan b/lib/Kconfig.ubsan
> index 1ecaae7064d2a..d20084927943e 100644
> --- a/lib/Kconfig.ubsan
> +++ b/lib/Kconfig.ubsan
> @@ -13,9 +13,16 @@ menuconfig UBSAN
>
>  if UBSAN
>
> +config UBSAN_ANY_TRAP
> +       bool
> +       help
> +         Selected by UBSAN_TRAP and by the options that make a single
> +         Sanitizer trap, to build the code that reports which one failed=
.
> +
>  config UBSAN_TRAP
>         bool "Abort on Sanitizer warnings (smaller kernel but less verbos=
e)"
>         depends on !COMPILE_TEST
> +       select UBSAN_ANY_TRAP
>         help
>           Building kernels with Sanitizer features enabled tends to grow
>           the kernel size by around 5%, due to adding all the debugging
> @@ -35,6 +42,16 @@ config UBSAN_TRAP
>           out the details of a UBSAN violation. It makes the kernel log
>           output less useful for bug reports.
>
> +         This option makes every enabled Sanitizer trap. To have only so=
me
> +         of them trap, say N here and enable their own options, such as
> +         UBSAN_BOUNDS_TRAP. Those need Clang, or GCC 13 or later.
> +
> +config CC_HAS_SANITIZE_TRAP
> +       def_bool $(cc-option,-fsanitize-trap=3Dundefined)
> +       help
> +         The -fsanitize-trap=3D option chooses which Sanitizers trap. GC=
C
> +         before version 13 can only make all of them trap, or none.
> +
>  config CC_HAS_UBSAN_BOUNDS_STRICT
>         def_bool $(cc-option,-fsanitize=3Dbounds-strict)
>         help
> @@ -78,13 +95,14 @@ config UBSAN_ARRAY_BOUNDS
>           the correct options in Makefile.ubsan.
>
>  config UBSAN_LOCAL_BOUNDS
> -       def_bool UBSAN_ARRAY_BOUNDS && UBSAN_TRAP
> +       def_bool UBSAN_ARRAY_BOUNDS && (UBSAN_TRAP || UBSAN_BOUNDS_TRAP)
>         help
>           This option enables Clang's -fsanitize=3Dlocal-bounds which tra=
ps
>           when an access through a pointer that is derived from an object
>           of a statically-known size, where an added offset (which may no=
t
>           be known statically) is out-of-bounds. Since this option is
> -         trap-only, it depends on CONFIG_UBSAN_TRAP.
> +         trap-only, it depends on CONFIG_UBSAN_TRAP or
> +         CONFIG_UBSAN_BOUNDS_TRAP.
>
>  config UBSAN_SHIFT
>         bool "Perform checking for bit-shift overflows"
> @@ -160,6 +178,51 @@ config UBSAN_ALIGNMENT
>           Enabling this option on architectures that support unaligned
>           accesses may produce a lot of false positives.
>
> +if CC_HAS_SANITIZE_TRAP && !UBSAN_TRAP && !COMPILE_TEST
> +
> +config UBSAN_BOUNDS_TRAP
> +       bool "Abort on out of bounds array indexes"
> +       depends on UBSAN_BOUNDS
> +       select UBSAN_ANY_TRAP
> +       help
> +         Trap on an out of bounds array index, instead of warning and th=
en
> +         performing the access. With Clang, this also enables
> +         UBSAN_LOCAL_BOUNDS. See UBSAN_TRAP for the trade-offs.
> +
> +config UBSAN_SHIFT_TRAP
> +       bool "Abort on bit-shift overflows"
> +       depends on UBSAN_SHIFT
> +       select UBSAN_ANY_TRAP
> +       help
> +         Trap on a bit-shift overflow, instead of warning. See UBSAN_TRA=
P
> +         for the trade-offs.
> +
> +config UBSAN_DIV_ZERO_TRAP
> +       bool "Abort on integer divide-by-zero"
> +       depends on UBSAN_DIV_ZERO
> +       select UBSAN_ANY_TRAP
> +       help
> +         Trap on an integer division by zero, instead of warning. See
> +         UBSAN_TRAP for the trade-offs.
> +
> +config UBSAN_BOOL_TRAP
> +       bool "Abort on non-boolean values used as boolean"
> +       depends on UBSAN_BOOL
> +       select UBSAN_ANY_TRAP
> +       help
> +         Trap on loading a boolean that is neither 0 nor 1, instead of
> +         warning. See UBSAN_TRAP for the trade-offs.
> +
> +config UBSAN_ENUM_TRAP
> +       bool "Abort on out of bounds enum values"
> +       depends on UBSAN_ENUM
> +       select UBSAN_ANY_TRAP
> +       help
> +         Trap on loading a value outside the range of its enum, instead =
of
> +         warning. See UBSAN_TRAP for the trade-offs.
> +
> +endif  # if CC_HAS_SANITIZE_TRAP && !UBSAN_TRAP && !COMPILE_TEST
> +
>  config TEST_UBSAN
>         tristate "Module for testing for undefined behavior detection"
>         depends on m
> diff --git a/lib/ubsan.c b/lib/ubsan.c
> index 456e3dd8f4ea8..05bbc0ad795dc 100644
> --- a/lib/ubsan.c
> +++ b/lib/ubsan.c
> @@ -19,7 +19,7 @@
>
>  #include "ubsan.h"
>
> -#if defined(CONFIG_UBSAN_TRAP) || defined(CONFIG_UBSAN_KVM_EL2)
> +#if defined(CONFIG_UBSAN_ANY_TRAP) || defined(CONFIG_UBSAN_KVM_EL2)
>  /*
>   * Only include matches for UBSAN checks that are actually compiled in.
>   * The mappings of struct SanitizerKind (the -fsanitize=3Dxxx args) to
> diff --git a/scripts/Makefile.ubsan b/scripts/Makefile.ubsan
> index 734a102e6b561..de8cdd69920ac 100644
> --- a/scripts/Makefile.ubsan
> +++ b/scripts/Makefile.ubsan
> @@ -15,6 +15,13 @@ ubsan-cflags-$(CONFIG_UBSAN_BOOL)            +=3D -fsa=
nitize=3Dbool
>  ubsan-cflags-$(CONFIG_UBSAN_ENUM)              +=3D -fsanitize=3Denum
>  ubsan-cflags-$(CONFIG_UBSAN_TRAP)              +=3D $(CFLAGS_UBSAN_TRAP)
>
> +# Without UBSAN_TRAP, each sanitizer can be made to trap on its own.
> +ubsan-cflags-$(CONFIG_UBSAN_BOUNDS_TRAP)       +=3D -fsanitize-trap=3Dbo=
unds
> +ubsan-cflags-$(CONFIG_UBSAN_SHIFT_TRAP)                +=3D -fsanitize-t=
rap=3Dshift
> +ubsan-cflags-$(CONFIG_UBSAN_DIV_ZERO_TRAP)     +=3D -fsanitize-trap=3Din=
teger-divide-by-zero
> +ubsan-cflags-$(CONFIG_UBSAN_BOOL_TRAP)         +=3D -fsanitize-trap=3Dbo=
ol
> +ubsan-cflags-$(CONFIG_UBSAN_ENUM_TRAP)         +=3D -fsanitize-trap=3Den=
um
> +
>  export CFLAGS_UBSAN :=3D $(ubsan-cflags-y)
>
>  ubsan-integer-wrap-cflags-$(CONFIG_UBSAN_INTEGER_WRAP)     +=3D  \
>
> base-commit: f9a8dc781b306222ea9e46d9128d067befdded7b

Thanks
Justin

