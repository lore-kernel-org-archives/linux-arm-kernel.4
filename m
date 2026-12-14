Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7A2CD606A31F
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 14 Dec 2026 21:32:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=fxKO0/pc;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EM0xlzpU
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:Cc:To:Subject:Message-ID:Date:From:In-Reply-To:References:
	MIME-Version:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=Q9zwPd1MZ+cagm6BdwB+Aurmp6NU4gxHFDf0LHZVWEU=; b=fxKO0/pcjviO3J
	xoyc+xfcWHAVx+N4Is9DUkEVV6WvBCbpJtaDgzqz9tP/tTYWqRgUosZwQV0yUWQ5Z7x/Le/D1q6Q8
	LQ/Y/jN1XILBr9eIs3llZQbW4sKQsNMW66392pnL+xenm3UAHGGZ6Nn1jrYbaD3Bvfva45KCel9y/
	B5ClkPZABs7OlWJtYRF6FnqNaqdq1fn1aEr+c30atWr9+PUrwDiDkMp+DQQmmYkUWcZy+mDALM4Pl
	J0plekLQfgqSFAvq1o2qhwypLGPANkq0i9Vov6Tq1/t8z3MHZIiGc6w7gluVewajwWWv53fcBXTBp
	orWiU4LH35U5V2njcekA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdDeq-00000008yeJ-26cv;
	Mon, 14 Dec 2026 21:32:32 +0000
Received: from mail-wr1-x429.google.com ([2a00:1450:4864:20::429])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdDen-00000008ydt-3jgs
	for linux-arm-kernel@lists.infradead.org;
	Mon, 14 Dec 2026 21:32:31 +0000
Received: by mail-wr1-x429.google.com with SMTP id ffacd0b85a97d-4e8cea62795so32085f8f.0
        for <linux-arm-kernel@lists.infradead.org>; Mon, 14 Dec 2026 13:32:28 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797283947; cv=none;
        d=google.com; s=arc-20260327;
        b=EvjVgsN80KtsAw4tITBqY9d/G84EiXcG3gWgyVBFqXWlmvp9tfvnsQtiLWHhov2IRh
         hd+XW5nixdQHXt+K7EHWeoliD2uELYmVD6SEtrYD51AbuAGcevN+N2ULxm1P7IYc8rhp
         aoAXCyfEtqh1lUQVTl4Z2lj02vsyEcttOrwZJJL9FkYA2RwCz+3B++gxkfXd75b5cTBR
         FrTsb3s+1TQdgvQ+ZFwgSbFBy9VNg0fl/CUMCaSRWbiaiXMp+dwg6IQ+NuGR/ESdPc8O
         +f6vW4M+3V4scgVvPPMhgdaPSsPe8brCD9zRyoVWugfFi8Rfr1tqZ2bakuGwaBZyMRfl
         aENg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=Q9zwPd1MZ+cagm6BdwB+Aurmp6NU4gxHFDf0LHZVWEU=;
        fh=eM8JJNtVLYpVAVbl7yKNWdi8SpWXcZrcjon0Oy8Egek=;
        b=N2Tgs2yB/GJY/ww/4Ry1iP02y++ymocujOJ+K+/mfkFXPhVXK4P1NchWvG9AwqxxWv
         AktZLW357xGBoCcguU7A1J0oJkKDM2S/deAPR+L6WJMo4aC53noUNgqfEjFNHEUhShQ9
         Mjf6Nkxccb7QFmH4RrhjagqxjoO8+dUwI0EuafcjVHqz9/x2f0GYwV3iFMafdvQFlat6
         qJAxmqBaOe8pJmF2yy0Q/1YjndpKnCjefR3YjxfcBzCtjzMhVRcLLmUEW7Iu8Fw2XQf6
         v0GMtjxYlHgCh5TesUNbXxBD9I7nXQsQaD3GozmHi9VDNGz7zUeNjQ5UAqkhMGyjFyYR
         gI4Q==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797283947; x=1797888747; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Q9zwPd1MZ+cagm6BdwB+Aurmp6NU4gxHFDf0LHZVWEU=;
        b=EM0xlzpUHoatWfpft+lknv6SJCQl6MdfeeAke9MH+DyTjUWxS32Qjx1a+ZJeSREpK7
         zstSbXdDGYX8q/6oj7uS0zw6rgphLcTXsl8Fvj0NOfebY7WMvQQNrXxk9HCiEKPdyGwJ
         vlLA0/u1MCPvKbtEAW3KqzA6QK+mGM+PRLbPeRocqdrRSVYxgfepvwTw43g+vZgTR4+5
         ysV2UiarUC6PNP20vF7tZyzlrYj0LPR4MgL7bgC0WBeMlD1O82UflCLEK6e71XWRCYC5
         bEN6ApKaQon6Zy2f1yVEe97TAYpqpK6LTQCB5kfKUitHYtyzssNx0AN3egg600+7FQC7
         /sIA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797283947; x=1797888747;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Q9zwPd1MZ+cagm6BdwB+Aurmp6NU4gxHFDf0LHZVWEU=;
        b=scFetbW9p2pfTvvkSQrrA/zumZYAC5Aoq4JkIsGizNCWHTDphDHMcThVQPViBA6xpl
         VlmYGmoPVRAhRlees2cxASx+HIPCdPov4/FUEG8m7JsQq45hslOHPiJZpEpeZTCnzUud
         Dyim7JZr76p7zJu0oMqlvhiqx4Yg2Z03v+RAN7dccVzsdXxnT6gCENJXDy7L3mk4NjSe
         j+WnoKdjN/3xUT86cZbfAbzM+YMT5uqdDV0Zc2x2FH2EtsXYvaRGUHSnMT//53P+xGjz
         ktVYvaF+XwFV7msPqfj2PFp5TApqT20a2CzW/lJuEwmpGMyEDCeXbggJ/4gBWnHaU3Eh
         /3bg==
X-Forwarded-Encrypted: i=1; AL+hErFLDFAQBmZJE6+tkyOm77ZyO3BkaF/DH2Glvd0vdxfCiVFkN7+Kc3NGHJ2RNUeRgmaKIa7RlszAKjVGNKpiEFBJ@lists.infradead.org
X-Gm-Message-State: AB4q+uHeLJZl0tf5VnxeM8u8Rk0UO+xFLIfjpxuSNd8CVumLfefzZAyh
	6VGwg0QQuBAd+ISrTz87BI2ApnGRrOU3K/lk4CgX7ROeDTkvoASeLAOBYRlqDeDtl9AMA48XqG1
	ZOXl017yHWSIpr93j4U1PAn8HeI6R+N0=
X-Gm-Gg: AZFdTZcfjOwBsYFNpQUdXe6bMqNlLlIfHeJxWHhSQkAh3uexJEijrqO2fQBHyAeAG5y
	8L3favZz6osk0wjxecMdwM+HKmpXBoSwIXLGDAXrVRmgFA3TWSCoV3ZLNPjfFb0v5iE+YQ+mhln
	3Ia7W14+wZKIAStSBVIqw9XNLXQdHZLGDiH7+N51xKcYjZekVieasdGfYF+OZ1t70qW8fT0tGRo
	wPEz6j170ltJbCMsIDxkedqHAlWJlTVtpG+6FeltM/99md7YyBj4Ihkl0rrcM1pux3CXq7MMRIb
	uqilGSEF0W+iyKim7TXR+iccDhzXz2r5OUQCNUVgKKp3TDW3kYENN4g/pAiaGd2/xgLmWqqEpHV
	n64/Ht5mntW/LgxiIrMtqv3NojDp6tpYOSO57Kahz8LKc+TBRveY+rlYz1idxEadp/cJOqhKB/j
	YF0K3TaPT/B+bAIFTAcvcLUKJepfn6W1YuTKHg/LuuRsCBu8/cZe70BZI7MH7cMUay/tesd+X64
	RXW
X-Received: by 2002:adf:e98a:0:b0:4e9:211:4f3e with SMTP id
 ffacd0b85a97d-4e90946cde2mr287019f8f.5.1797283947169; Mon, 14 Dec 2026
 13:32:27 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261201230247.73877-1-andrii@kernel.org> <20261201230247.73877-2-andrii@kernel.org>
 <ax7K9P47YsNEPQaO@willie-the-truck>
In-Reply-To: <ax7K9P47YsNEPQaO@willie-the-truck>
From: Andrii Nakryiko <andrii.nakryiko@gmail.com>
Date: Mon, 14 Dec 2026 13:32:15 -0800
X-Gm-Features: Aa3M54qgRx3x5jxbPKH7iZA31EETa1mY7EnUPx2tsvIlu601u1-6a88zc7Zq3PQ
Message-ID: <CAEf4BzYKO7VrOWs1r5EW0qqxaaThBihhK+9-KZ9Ge_itRJyosw@mail.gmail.com>
Subject: Re: [PATCH bpf-next v3 1/3] arm64: perf: Don't report the caller
 twice in caller-regs callchains
To: Will Deacon <will@kernel.org>
Cc: Andrii Nakryiko <andrii@kernel.org>, bpf@vger.kernel.org, 
	linux-arm-kernel@lists.infradead.org, catalin.marinas@arm.com, 
	mark.rutland@arm.com, linux-perf-users@vger.kernel.org, peterz@infradead.org, 
	jolsa@kernel.org, rostedt@goodmis.org, Alexei Starovoitov <ast@kernel.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261214_133229_960836_F4BA6A61 
X-CRM114-Status: GOOD (  28.61  )
X-Spam-Score: -1.1 (-)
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
X-Spam-Status: No, score=-12.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FORGED_GMAIL_RCVD,
	FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Sun, Dec 13, 2026 at 8:42=E2=80=AFAM Will Deacon <will@kernel.org> wrote=
:
>
> On Tue, Dec 01, 2026 at 03:02:45PM -0800, Andrii Nakryiko wrote:
> > perf_arch_fetch_caller_regs() sets regs->pc to the return address of
> > the function it is used in (CALLER_ADDR0) and points regs->regs[29] at
> > that function's own frame record, whose saved LR is that same return
> > address. The arm64 unwinder reports regs->pc and then unwinds from the
> > frame record at x29, so the caller shows up twice at the top of every
> > kernel callchain built from perf_fetch_caller_regs(): tracepoint
> > events, software events emitted by __perf_sw_event_sched()
> > (context-switches, cgroup-switches, cpu-migrations), and
> > bpf_get_stack() and bpf_get_stackid() in tracepoint, raw tracepoint,
> > tp_btf and fentry/fexit programs. E.g., for a tracepoint program
> > attached to sched_process_fork:
> >
> >   __traceiter_sched_process_fork+0x44
> >   __traceiter_sched_process_fork+0x44
> >   kernel_clone+0x250
> >   ...
> >
> > x86 tells such regs apart in perf_callchain_kernel() with
> > perf_hw_regs(): perf_arch_fetch_caller_regs() sets regs->flags to 0,
> > while hardware-saved RFLAGS always has X86_EFLAGS_FIXED set, and
> > regs->ip is not reported for regs that fail the check.
> >
> > Mark these regs on arm64 by setting pstate to PSR_MODE_EL1t, which
> > exceptions taken from the kernel never have (the kernel runs in EL1h,
> > or EL2h with VHE). For regs with that mode, kunwind_stack_walk() steps
> > to the frame record at x29 before reporting anything, so the unwind
> > starts from the LR saved there and regs->pc is not reported.
> >
> > regs->pstate of software events emitted by __perf_sw_event_sched(),
> > which BPF perf_event programs see in bpf_perf_event_data::regs, changes
> > from PSR_MODE_EL1h to PSR_MODE_EL1t.
> >
> > x86 had the same duplicate entry, fixed by commit 6d08340d1e35
> > ("Revert "perf/x86: Always store regs->ip in perf_callchain_kernel()"")=
.
> >
> > Fixes: 5b09a094f2fb ("arm64: perf: Fix callchain parse error with kerne=
l tracepoint events")
> > Suggested-by: Alexei Starovoitov <ast@kernel.org>
> > Signed-off-by: Andrii Nakryiko <andrii@kernel.org>
> > ---
> >  arch/arm64/include/asm/perf_event.h | 3 ++-
> >  arch/arm64/kernel/stacktrace.c      | 6 ++++++
> >  2 files changed, 8 insertions(+), 1 deletion(-)
> >
> > diff --git a/arch/arm64/include/asm/perf_event.h b/arch/arm64/include/a=
sm/perf_event.h
> > index ee45b4e77347..7c5ab65d0590 100644
> > --- a/arch/arm64/include/asm/perf_event.h
> > +++ b/arch/arm64/include/asm/perf_event.h
> > @@ -13,11 +13,12 @@
> >  #define perf_arch_bpf_user_pt_regs(regs) &regs->user_regs
> >  #endif
> >
> > +/* PSR_MODE_EL1t marks these regs for kunwind_stack_walk() */
> >  #define perf_arch_fetch_caller_regs(regs, __ip) { \
> >       (regs)->pc =3D (__ip);    \
> >       (regs)->regs[29] =3D (unsigned long) __builtin_frame_address(0); =
\
> >       (regs)->sp =3D current_stack_pointer; \
> > -     (regs)->pstate =3D PSR_MODE_EL1h; \
> > +     (regs)->pstate =3D PSR_MODE_EL1t; \
> >  }
>
> Sorry, but I strongly oppose this hack. There is architectural significan=
ce
> to EL1h vs EL1t and it's likely to matter soon:
>
> https://lore.kernel.org/linux-arm-kernel/20260918161407.2300-21-will@kern=
el.org/
>
> As I said before [1], the unwinder is fine here. Fix perf.

ok, sent v4, let's see what perf folks think

>
> Will
>
> [1] https://lore.kernel.org/linux-arm-kernel/avxJjTWOp250aDYC@willie-the-=
truck/

