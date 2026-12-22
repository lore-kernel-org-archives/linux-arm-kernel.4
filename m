Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E94CD606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Tue, 22 Dec 2026 18:45:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=egPgxB5o;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=idGuGKc7
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:Cc:To:Subject:Message-ID:Date:From:In-Reply-To:References:
	MIME-Version:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=DP3J2JuBU3T9MAWwBf4HRTTnujfrOzorngfqBIqN4YY=; b=egPgxB5oj7jr72
	2OwBHmXUSTUYPNfh4OeZKBmmOY4up7DLOzyyynQISgQx+7fHMhqW0Hl0LezeOyAdTnVydEtrgaebJ
	yprDtoIaug7/ewqprp1aERxPePUJtlCp7l7KqSnVcGMZwanK0Fwtf7bG2Kcz/5e2zKGqT0YR132df
	JBbdhhaSxjlm+bjKVWMEN/rSvYt6tbr9Q3jk039U6tdOFdIkuk8Md1N6huHCKZJrSufqvzBFnCQ+d
	zk1nF8Gvfrboyh6xIz+ZT1JPIMdkijaxt9JvEcHsnPxqaSUdD2/nyIAeHxwzeYXAjgV/iNhJxO8Ft
	nCb7wyyweVkFRbNdkRBA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xg4ru-0000000BJQU-2YeA;
	Tue, 22 Dec 2026 18:45:50 +0000
Received: from mail-wr1-x434.google.com ([2a00:1450:4864:20::434])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xg4rr-0000000BJQ9-2tG0
	for linux-arm-kernel@lists.infradead.org;
	Tue, 22 Dec 2026 18:45:49 +0000
Received: by mail-wr1-x434.google.com with SMTP id ffacd0b85a97d-4efee1d20d1so592133f8f.2
        for <linux-arm-kernel@lists.infradead.org>; Tue, 22 Dec 2026 10:45:47 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797965146; cv=none;
        d=google.com; s=arc-20260327;
        b=HzlJJqjsTcuVAczYK3GD7wfgoRpHZp7+Mv1sNQjiYjjzOdHdNiERGIUrwbVBiBuuHn
         3gNPfIHz7PcpPOTstKtaodcmAHSLQVBkRplF8jkCBtyNrx0L6mRi+CVMI7BBB4c0mC/8
         H0Nzsw7UwWKRvbj+ZWJeCURbbuRuhxosSNmT4gNgcYXm1jbBJ7OcZDsB5vsmzD83ycSM
         YXFPhGSMu/LDyE8crfTUcHust2reCG6S0L2S9LLgUDn2+MoDxUm7SF2qiztjxxy+hiav
         sZZElRLrw+zgCrWYtS8TIJPSQX41wZkimDzmarAryIYzmVy3YmHs5jrdKojEeBmMZg9r
         t9uQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=DP3J2JuBU3T9MAWwBf4HRTTnujfrOzorngfqBIqN4YY=;
        fh=fdgayftThNT0RIn5lBrVL+zz7drv24Ybl1w8n5IYVmU=;
        b=aRbuBvVNUbpBfGZo3jmpXVytpRzKEPOIYK1W9jCvSidUQmpXabmo6FeON+0muoAJF0
         O1U8HB+aOij0jEMY5Hc3EN27rWrLJRhB82DuCcRatD6stKVnXqp1Dk00Qf0HLV8CK0I1
         nGHeddVNatfzqey/ZrY48zwcf4Y17Rx/CHHwL8bqJ9wfoUmwfDXWzQmGBg7YOIAMQYMy
         SDcPb05Kn9UlfBCwZVCRl8h+QYd9yCmOsCI0ZzGbVxjcZBqwQoWqaosBbyxmAkcTT/rk
         E6+tGHYEfWeQ2IhwHbntUPNrtsCdWVveZybjsg8eseGQJVrKbYxpuXpnQcWbssig611w
         uGeg==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797965146; x=1798569946; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=DP3J2JuBU3T9MAWwBf4HRTTnujfrOzorngfqBIqN4YY=;
        b=idGuGKc7m/027LLFrNv09qQg3L14XZ/WzB+I+V6z4mfJm8iqEgl4jPaTqK/wmIwn8t
         okIyyfvugremk50ArAA+5MmQOU+cdt0/sAp65rHQwlxQx0MDZqjPWLhT9Bx0GHAEjy+X
         cabDxiUZNg8FCTJvlANIw/amKigvmAZnRwq+3Q8oC9dR5akqwCMl2O3cyrk4u0iWoviM
         rFKkVJ80ZZMPlLKa5f2UACFFosAnMuPJkZn+/6uF1DefKcVI0KgAV57voCZzuwGrsgO7
         CN7DifDJhSyt5PnW85wD8rCTdyx/xSm9bR5civWVhJj9NjDWIybL93uzCRG9JI8DAR+k
         UUYg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797965146; x=1798569946;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=DP3J2JuBU3T9MAWwBf4HRTTnujfrOzorngfqBIqN4YY=;
        b=0OzX82aoCisIfF/rvo1Z/ifd/tsInfpP2Q3l5umtIHQLkR+srBsGlDT3nyxu418ElO
         v0tbosI1V+S2ASsoNzKvOmzcFJJg4FAFSRKc8pjf3/ldcRniXUj8Y50K0Dqkhxy90K/E
         taTcUEEYaqsTUD92OJmhvFdeWxu30E8IkgnlRwM7AOQiUOd1NSMZiIJFFx54SQK5i6jq
         MUdEKjtfg6HVucjwRW7Lz+1fHXR5+UYkRMX4hjZ5SL4tUzJyPg+x0FKSsOWY34AlItZe
         cJpo7oivOLLTvuDmspHuYCdQYNlQwoKFosdoowgqOK4vCri0C5ppaU0RIQhcJmJlG6xM
         t5wg==
X-Forwarded-Encrypted: i=1; AL+hErEz79U3x3HWzrd5Ft6PZPAI+2Bs8a54JERsgpuk9zpZUMsjsZRVlpqx4tYzryyqCrVGkwdSq1QRBKjpGFPnJVrO@lists.infradead.org
X-Gm-Message-State: AB4q+uEW8lYkFkkKONw1K4IpGXok2lo08rswN4FifipNdga3Kx7A9AVj
	I6F0nn50BMFeG8rKC2M9ofzvYpv/TRhPw/r/87Qf6PJpfJJLrWwYB2nRmSrF5Q/SNaW2hVcdSt/
	sf6ImqBGKfQiH41Q3sDRkhB+1FSeY9oEEcg2aH1dr
X-Gm-Gg: AZFdTZe97KCRmz1INNojDSepIfraYxNJhySi/hWE13TwTSz/mz7difz4ou/mrcFHSR4
	2IujHR++RhrYp7UTNAE3H85HfBXRZXQHq56E1y0FH2H8RrWAXA+RtL4Q2OLQWCAcAUWGPC7GZjG
	8TF0dgLJiSqDi/dW69pPYmxDfkqfwcxnJm+flxcYuC+RiLQvAsfc5Xr5wF+W5wMJ8AJ3IulqPca
	enr4JVtQ+OBZEA2QzmRRCT1wOZg28XygtcLIZMB1q1t908fTBwRgxHSF8L8yaeWRbaq3wp8vuu1
	eudaePQY9VsAGosDlGWJyrlmpj/u8338jiorc68N9Yp6a+MTHvH/XQr7xRrb0cvqy5mgaL6eC5Q
	eVNt5pLnMORrJVvYZBPonUpCckbe52T8DNCbLo4KwpPz0Ph+02M2Tfk1M4D7iM8pJUnjpEBWGsJ
	kyYJ5mtSK+43wV3hPU6cUkx2fXoxSCsWiT0GTtJQNmnqwPvpO5
X-Received: by 2002:a05:6000:4555:b0:4ce:4963:cbe3 with SMTP id
 ffacd0b85a97d-4effbcc8e12mr4230579f8f.17.1797965144909; Tue, 22 Dec 2026
 10:45:44 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261222001432.2966576-1-weihsu@google.com> <aynQ0gwcyI9qBzrD@google.com>
In-Reply-To: <aynQ0gwcyI9qBzrD@google.com>
From: Wei-chung Hsu <weihsu@google.com>
Date: Tue, 22 Dec 2026 10:45:32 -0800
X-Gm-Features: Aa3M54rKRitjS-pzfuyibAyKIyXeg5f1bEP8hLB3RcnJehEBBbOVOG2Y8bQtUEI
Message-ID: <CAAaw+0W9d4mU3iOVZYCCqcX9-8+3VTNGPLWygC0nrnWES8n6-A@mail.gmail.com>
Subject: Re: [PATCH bpf-next] bpf, arm32: Implement 32- and 64-bit BPF_ATOMIC JIT
To: Kuan-Wei Chiu <visitorckw@gmail.com>
Cc: Alexei Starovoitov <ast@kernel.org>, Daniel Borkmann <daniel@iogearbox.net>, 
	Andrii Nakryiko <andrii@kernel.org>, Russell King <linux@armlinux.org.uk>, 
	Puranjay Mohan <puranjay@kernel.org>, Eduard Zingerman <eddyz87@gmail.com>, 
	Kumar Kartikeya Dwivedi <memxor@gmail.com>, Martin KaFai Lau <martin.lau@linux.dev>, Song Liu <song@kernel.org>, 
	Yonghong Song <yonghong.song@linux.dev>, Jiri Olsa <jolsa@kernel.org>, 
	Emil Tsalapatis <emil@etsalapatis.com>, Ihor Solodrai <ihor.solodrai@linux.dev>, bpf@vger.kernel.org, 
	linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261222_104547_895823_690331F8 
X-CRM114-Status: GOOD (  29.55  )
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
X-Spam-Status: No, score=-25.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIMWL_WL_MED,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_IN_DEF_DKIM_WL
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, Dec 21, 2026 at 5:22=E2=80=AFPM Kuan-Wei Chiu <visitorckw@gmail.com=
> wrote:
>
> Hi Wei-chung,
>
> On Tue, Dec 22, 2026 at 12:14:31AM +0000, Wei-chung Hsu wrote:
> > Implement BPF_STX | BPF_ATOMIC | BPF_W and BPF_STX | BPF_ATOMIC | BPF_D=
W
> > (BPF_ADD, BPF_AND, BPF_OR, BPF_XOR with and without BPF_FETCH, BPF_XCHG=
,
> > and BPF_CMPXCHG) in arch/arm/net/bpf_jit_32.c. Unhandled atomic opcodes
> > (such as BPF_LOAD_ACQ / BPF_STORE_REL) continue to fall through to
> > notyet.
> >
> > Use C atomic32/atomic64 wrapper helpers matching the existing
> > jit_udiv64 / jit_mod64 helper pattern in arch/arm/net/bpf_jit_32.c (and
> > similar to MIPS32's emit_atomic_r64() helper calls). Dispatching via C
> > helpers covers all 32-bit ARM sub-architectures uniformly (ARMv5/ARMv6
> > with CONFIG_GENERIC_ATOMIC64, ARMv6K/ARMv7-A ldrex/strex and
> > ldrexd/strexd, SMP/UP barriers, OABI/EABI, and Thumb-2 interworking)
> > without duplicating sub-arch assembly loops in the JIT.
>
> Hmm, I'm curious how much divergence there would actually be across
> sub-arches if we emitted native instructions directly. IIUC, jit_udiv64
> and MIPS32's emit_atomic_r64() use helpers because those 32 bit
> platforms don't have straightforward native 64 bit instructions for
> those operations.
>
> Regards,
> Kuan-Wei
>
> >
> > Non-fetching atomics (BPF_ADD/AND/OR/XOR without BPF_FETCH) dispatch to
> > atomic_*() / atomic64_*() instead of atomic*_fetch_*() to avoid
> > unnecessary full memory barriers (dmb ish) on counter updates.
> > jit_atomic64_cmpxchg() takes (u64 old, u64 new_val, atomic64_t *ptr) so
> > both 64-bit arguments occupy r0:r1 and r2:r3 and ptr sits at [sp+0]
> > identically under EABI and OABI while keeping sp 8-byte aligned.
> >
> > Tested on ARMv7 (QEMU virt cortex-a15, 4 CPUs) with
> > CONFIG_BPF_JIT_ALWAYS_ON=3Dy:
> > - Verified all 20 32-bit and 64-bit BPF_ATOMIC operations, positive and
> >   negative imm8m offsets (+16, -8), non-imm8m offset (+1032), R0
> >   aliasing, and stacked registers on bpf-next via BPF_PROG_TEST_RUN
> >   (29/29 passed).
> > - Also verified all 148 BPF_ATOMIC vectors in Linux 7.3's test_bpf.ko
> >   (basic ops, side effects, 32-bit src zext preservation, all register
> >   combinations, and all operand magnitudes): 148/148 jited:1 PASS.
> > - Compile-tested arch/arm/net/bpf_jit_32.o with W=3D1 across ARMv7 (ARM=
,
> >   Thumb-2, UP, CONFIG_FRAME_POINTER) and ARMv5 (multi_v5_defconfig with
> >   CONFIG_GENERIC_ATOMIC64=3Dy).
> >
> > Signed-off-by: Wei-chung Hsu <weihsu@google.com>
> > ---
> >  arch/arm/net/bpf_jit_32.c | 245 +++++++++++++++++++++++++++++++++++++-
> >  1 file changed, 244 insertions(+), 1 deletion(-)
> >
> > diff --git a/arch/arm/net/bpf_jit_32.c b/arch/arm/net/bpf_jit_32.c
> > index 16ae9c435..b728cf41c 100644
> > --- a/arch/arm/net/bpf_jit_32.c
> > +++ b/arch/arm/net/bpf_jit_32.c
> > @@ -7,6 +7,7 @@
> >   * Copyright (c) 2011 Mircea Gherzan <mgherzan@gmail.com>
> >   */
> >
> > +#include <linux/atomic.h>
> >  #include <linux/bpf.h>
> >  #include <linux/bitops.h>
> >  #include <linux/compiler.h>
> > @@ -256,6 +257,111 @@ static s64 jit_smod64(s64 dividend, s64 divisor)
> >       return dividend - q * divisor;
> >  }
> >
> > +/* Wrappers for 32-bit and 64-bit eBPF atomic operations */
> > +static void jit_atomic32_add(u32 val, atomic_t *ptr)
> > +{
> > +     atomic_add(val, ptr);
> > +}
> > +
> > +static void jit_atomic32_and(u32 val, atomic_t *ptr)
> > +{
> > +     atomic_and(val, ptr);
> > +}
> > +
> > +static void jit_atomic32_or(u32 val, atomic_t *ptr)
> > +{
> > +     atomic_or(val, ptr);
> > +}
> > +
> > +static void jit_atomic32_xor(u32 val, atomic_t *ptr)
> > +{
> > +     atomic_xor(val, ptr);
> > +}
> > +
> > +static u32 jit_atomic32_fetch_add(u32 val, atomic_t *ptr)
> > +{
> > +     return (u32)atomic_fetch_add(val, ptr);
> > +}
> > +
> > +static u32 jit_atomic32_fetch_and(u32 val, atomic_t *ptr)
> > +{
> > +     return (u32)atomic_fetch_and(val, ptr);
> > +}
> > +
> > +static u32 jit_atomic32_fetch_or(u32 val, atomic_t *ptr)
> > +{
> > +     return (u32)atomic_fetch_or(val, ptr);
> > +}
> > +
> > +static u32 jit_atomic32_fetch_xor(u32 val, atomic_t *ptr)
> > +{
> > +     return (u32)atomic_fetch_xor(val, ptr);
> > +}
> > +
> > +static u32 jit_atomic32_xchg(u32 val, atomic_t *ptr)
> > +{
> > +     return (u32)atomic_xchg(ptr, val);
> > +}
> > +
> > +static u32 jit_atomic32_cmpxchg(u32 old, u32 new_val, atomic_t *ptr)
> > +{
> > +     return (u32)atomic_cmpxchg(ptr, old, new_val);
> > +}
> > +
> > +static void jit_atomic64_add(u64 val, atomic64_t *ptr)
> > +{
> > +     atomic64_add(val, ptr);
> > +}
> > +
> > +static void jit_atomic64_and(u64 val, atomic64_t *ptr)
> > +{
> > +     atomic64_and(val, ptr);
> > +}
> > +
> > +static void jit_atomic64_or(u64 val, atomic64_t *ptr)
> > +{
> > +     atomic64_or(val, ptr);
> > +}
> > +
> > +static void jit_atomic64_xor(u64 val, atomic64_t *ptr)
> > +{
> > +     atomic64_xor(val, ptr);
> > +}
> > +
> > +static u64 jit_atomic64_fetch_add(u64 val, atomic64_t *ptr)
> > +{
> > +     return (u64)atomic64_fetch_add(val, ptr);
> > +}
> > +
> > +static u64 jit_atomic64_fetch_and(u64 val, atomic64_t *ptr)
> > +{
> > +     return (u64)atomic64_fetch_and(val, ptr);
> > +}
> > +
> > +static u64 jit_atomic64_fetch_or(u64 val, atomic64_t *ptr)
> > +{
> > +     return (u64)atomic64_fetch_or(val, ptr);
> > +}
> > +
> > +static u64 jit_atomic64_fetch_xor(u64 val, atomic64_t *ptr)
> > +{
> > +     return (u64)atomic64_fetch_xor(val, ptr);
> > +}
> > +
> > +static u64 jit_atomic64_xchg(u64 val, atomic64_t *ptr)
> > +{
> > +     return (u64)atomic64_xchg(ptr, val);
> > +}
> > +
> > +/*
> > + * Keep both u64 arguments first so old sits in r0:r1, new_val sits in
> > + * r2:r3, and ptr is passed at [sp+0] identically under both EABI and =
OABI.
> > + */
> > +static u64 jit_atomic64_cmpxchg(u64 old, u64 new_val, atomic64_t *ptr)
> > +{
> > +     return (u64)atomic64_cmpxchg(ptr, old, new_val);
> > +}
> > +
> >  static inline void _emit(int cond, u32 inst, struct jit_ctx *ctx)
> >  {
> >       inst |=3D (cond << 28);
> > @@ -1490,6 +1596,140 @@ static inline void emit_push_r64(const s8 src[]=
, struct jit_ctx *ctx)
> >       emit(ARM_PUSH(reg_set), ctx);
> >  }
> >
> > +static int emit_a32_atomic(const s8 dst[], const s8 src[], s16 off, s3=
2 imm,
> > +                        bool is_dw, struct jit_ctx *ctx)
> > +{
> > +     const s8 *tmp =3D bpf2a32[TMP_REG_1];
> > +     const s8 *tmp2 =3D bpf2a32[TMP_REG_2];
> > +     const s8 *rs;
> > +     s8 rd32;
> > +     u32 fn;
> > +
> > +     switch (imm) {
> > +     case BPF_ADD:
> > +             fn =3D is_dw ? (u32)jit_atomic64_add : (u32)jit_atomic32_=
add;
> > +             break;
> > +     case BPF_ADD | BPF_FETCH:
> > +             fn =3D is_dw ? (u32)jit_atomic64_fetch_add :
> > +                          (u32)jit_atomic32_fetch_add;
> > +             break;
> > +     case BPF_AND:
> > +             fn =3D is_dw ? (u32)jit_atomic64_and : (u32)jit_atomic32_=
and;
> > +             break;
> > +     case BPF_AND | BPF_FETCH:
> > +             fn =3D is_dw ? (u32)jit_atomic64_fetch_and :
> > +                          (u32)jit_atomic32_fetch_and;
> > +             break;
> > +     case BPF_OR:
> > +             fn =3D is_dw ? (u32)jit_atomic64_or : (u32)jit_atomic32_o=
r;
> > +             break;
> > +     case BPF_OR | BPF_FETCH:
> > +             fn =3D is_dw ? (u32)jit_atomic64_fetch_or :
> > +                          (u32)jit_atomic32_fetch_or;
> > +             break;
> > +     case BPF_XOR:
> > +             fn =3D is_dw ? (u32)jit_atomic64_xor : (u32)jit_atomic32_=
xor;
> > +             break;
> > +     case BPF_XOR | BPF_FETCH:
> > +             fn =3D is_dw ? (u32)jit_atomic64_fetch_xor :
> > +                          (u32)jit_atomic32_fetch_xor;
> > +             break;
> > +     case BPF_XCHG:
> > +             fn =3D is_dw ? (u32)jit_atomic64_xchg : (u32)jit_atomic32=
_xchg;
> > +             break;
> > +     case BPF_CMPXCHG:
> > +             fn =3D is_dw ? (u32)jit_atomic64_cmpxchg :
> > +                          (u32)jit_atomic32_cmpxchg;
> > +             break;
> > +     default:
> > +             return -EFAULT;
> > +     }
> > +
> > +     rd32 =3D arm_bpf_get_reg32(dst_lo, tmp[1], ctx);
> > +     if (off !=3D 0) {
> > +             int off_imm =3D off > 0 ? imm8m(off) : imm8m(-(s32)off);
> > +
> > +             if (off_imm >=3D 0) {
> > +                     emit(off > 0 ? ARM_ADD_I(tmp[1], rd32, off_imm) :
> > +                                    ARM_SUB_I(tmp[1], rd32, off_imm), =
ctx);
> > +             } else {
> > +                     emit_a32_mov_i(tmp[0], off, ctx);
> > +                     emit(ARM_ADD_R(tmp[1], rd32, tmp[0]), ctx);
> > +             }
> > +     } else if (rd32 !=3D tmp[1]) {
> > +             emit(ARM_MOV_R(tmp[1], rd32), ctx);
> > +     }
> > +
> > +     if (is_dw) {
> > +             rs =3D arm_bpf_get_reg64(src, tmp2, ctx);
> > +             if (rs !=3D tmp2) {
> > +                     emit(ARM_MOV_R(tmp2[1], rs[1]), ctx);
> > +                     emit(ARM_MOV_R(tmp2[0], rs[0]), ctx);
> > +             }
> > +     } else {
> > +             s8 rs32 =3D arm_bpf_get_reg32(src_lo, tmp2[1], ctx);
> > +
> > +             if (rs32 !=3D tmp2[1])
> > +                     emit(ARM_MOV_R(tmp2[1], rs32), ctx);
> > +     }
> > +
> > +     emit(ARM_PUSH(CALLER_MASK), ctx);
> > +
> > +     if (imm =3D=3D BPF_CMPXCHG) {
> > +             if (is_dw) {
> > +                     emit(ARM_MOV_R(ARM_R2, tmp2[1]), ctx);
> > +                     emit(ARM_MOV_R(ARM_R3, tmp2[0]), ctx);
> > +                     /*
> > +                      * tmp[1] (r6) < tmp[0] (r7), so pushing both pla=
ces
> > +                      * ptr at [sp+0] and keeps sp 8-byte aligned acro=
ss
> > +                      * EABI and OABI.
> > +                      */
> > +                     emit(ARM_PUSH(BIT(tmp[1]) | BIT(tmp[0])), ctx);
> > +             } else {
> > +                     emit(ARM_MOV_R(ARM_R1, tmp2[1]), ctx);
> > +                     emit(ARM_MOV_R(ARM_R2, tmp[1]), ctx);
> > +             }
> > +     } else {
> > +             if (is_dw) {
> > +                     emit(ARM_MOV_R(ARM_R0, tmp2[1]), ctx);
> > +                     emit(ARM_MOV_R(ARM_R1, tmp2[0]), ctx);
> > +                     emit(ARM_MOV_R(ARM_R2, tmp[1]), ctx);
> > +             } else {
> > +                     emit(ARM_MOV_R(ARM_R0, tmp2[1]), ctx);
> > +                     emit(ARM_MOV_R(ARM_R1, tmp[1]), ctx);
> > +             }
> > +     }
> > +
> > +     emit_mov_i(ARM_IP, fn, ctx);
> > +     emit_blx_r(ARM_IP, ctx);
> > +     if (is_dw && imm =3D=3D BPF_CMPXCHG)
> > +             emit(ARM_ADD_I(ARM_SP, ARM_SP, 8), ctx);
> > +
> > +     if (imm & BPF_FETCH) {
> > +             emit(ARM_MOV_R(tmp2[1], ARM_R0), ctx);
> > +             if (is_dw)
> > +                     emit(ARM_MOV_R(tmp2[0], ARM_R1), ctx);
> > +             else if (!ctx->prog->aux->verifier_zext)
> > +                     emit(ARM_MOV_I(tmp2[0], 0), ctx);
> > +     }
> > +
> > +     emit(ARM_POP(CALLER_MASK), ctx);
> > +
> > +     if (imm & BPF_FETCH) {
> > +             const s8 *ret_reg =3D (imm =3D=3D BPF_CMPXCHG) ?
> > +                                 bpf2a32[BPF_REG_0] : src;
> > +             if (is_dw) {
> > +                     arm_bpf_put_reg64(ret_reg, tmp2, ctx);
> > +             } else {
> > +                     arm_bpf_put_reg32(ret_reg[1], tmp2[1], ctx);
> > +                     if (!ctx->prog->aux->verifier_zext)
> > +                             arm_bpf_put_reg32(ret_reg[0], tmp2[0], ct=
x);
> > +             }
> > +     }
> > +
> > +     return 0;
> > +}
> > +
> >  static void build_prologue(struct jit_ctx *ctx)
> >  {
> >       const s8 arm_r0 =3D bpf2a32[BPF_REG_0][1];
> > @@ -1866,7 +2106,10 @@ static int build_insn(const struct bpf_insn *ins=
n, struct jit_ctx *ctx)
> >       /* Atomic ops */
> >       case BPF_STX | BPF_ATOMIC | BPF_W:
> >       case BPF_STX | BPF_ATOMIC | BPF_DW:
> > -             goto notyet;
> > +             if (emit_a32_atomic(dst, src, off, imm,
> > +                                 BPF_SIZE(code) =3D=3D BPF_DW, ctx))
> > +                     goto notyet;
> > +             break;
> >       /* STX: *(size *)(dst + off) =3D src */
> >       case BPF_STX | BPF_MEM | BPF_W:
> >       case BPF_STX | BPF_MEM | BPF_H:
> > --
> > 2.98.0.rc2.307.g244b56dba8-goog
> >
> >

Hi Kuan-Wei,

On Mon, Dec 21, 2026 at 5:22 PM Kuan-Wei Chiu <visitorckw@gmail.com> wrote:
> Hmm, I'm curious how much divergence there would actually be across
> sub-arches if we emitted native instructions directly. IIUC, jit_udiv64
> and MIPS32's emit_atomic_r64() use helpers because those 32 bit
> platforms don't have straightforward native 64 bit instructions for
> those operations.

Good question. On 32-bit ARM there are three distinct sub-arch atomic
implementations in arch/arm/include/asm/atomic.h:

- ARMv5 (< v6): no ldrex/strex at all (uses raw_local_irq_save/restore
  for 32-bit and CONFIG_GENERIC_ATOMIC64 hashed spinlocks for 64-bit,
  similar to MIPS32's non-ll/sc fallback emit_atomic_r32()).
- Base ARMv6 (CPU_V6): 32-bit ldrex/strex with mcr p15 barriers, but no
  64-bit ldrexd/strexd (still CONFIG_GENERIC_ATOMIC64).
- ARMv6K / ARMv7+: 32-bit ldrex/strex and 64-bit ldrexd/strexd with
  dmb ish under CONFIG_SMP (or no barrier on UP / SMP_ON_UP).

In addition, arch/arm/net/bpf_jit_32.h currently has no ldrex/strex/
ldrexd/strexd/dmb/mcr encoders, and native 64-bit BPF_CMPXCHG needs
three 64-bit even/odd register pairs live simultaneously (old, new,
loaded) plus the address and strexd status register (8 GPRs), which
exceeds the two scratch pairs (TMP_REG_1/TMP_REG_2) without spilling
registers anyway.

That said, emitting native ldrex/strex inline for 32-bit BPF_W atomics
on ARMv7+ (keeping the C helpers as the fallback for ARMv5, ARMv6, and
64-bit ops, similar to MIPS32's cpu_has_llsc split) is definitely
feasible as a follow-up optimization if profiling warrants it. Starting
with uniform C helpers keeps initial BPF_ATOMIC support compact across
all ARM sub-architectures.

(I will also address the sashiko-bot finding on bpf_insn_maybe_misaligned()
for PTR_TO_MEM atomics in v2.)

Thanks,
Wei-chung

