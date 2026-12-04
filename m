Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B993F606A322
	for <linux-arm-kernel@archiver.kernel.org>; Fri,  4 Dec 2026 02:28:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=XlhCbuo7;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nPod/d05
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:
	To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=B2iw6l0hs9vi1yTgrvseq0o7b5tN3BDNrI9eraLPyww=; b=XlhCbuo7VDxi7j
	p4b36ekxNNtj6QbFn3gm47HBm75q8hSR1i/mcbY5EA02Bgz6ZUmg1iBU0n1n8XpaSP7m9Flmh7cAN
	HDcoMxav+hzi5YoE12xFkT+kBPF1t324uaqUfldzecqFKeuWwQg6d4LbMmRDGqvbHP+0IX83jaeY5
	h6+yYx9cMZ6GiYrI/Wm0hQ8Cl3iKG6JWkhWmTjaxSNXe1sz+hbXECUMQugUkEeuwlC1gyZ65sPUN0
	jtQMn/klGWDE3K9Hqrhc8ET3jcfUnu0bcnGlT+xBHXT3F4mvXrE5viUOP0NN5R+RP8VBWHrG5dc30
	gOonzmbt/TxO+zxXYI8Q==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZJ2A-0000000GQIK-0xkr;
	Fri, 04 Dec 2026 02:28:37 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZJ26-0000000GQHD-1UoW;
	Fri, 04 Dec 2026 02:28:24 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 7EBF760DB0;
	Fri,  4 Dec 2026 02:28:21 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D160F1F000C2;
	Fri,  4 Dec 2026 02:28:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796351301;
	bh=B2iw6l0hs9vi1yTgrvseq0o7b5tN3BDNrI9eraLPyww=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=nPod/d05FCZrT7yrLhtgkINU8oMPlAOD0k4/XRLIf/6SWH6FkBD7RwNSgjdBvxkTi
	 biVOKPZKNycax4WbpdH4Lnc1Jsbiry2t2jSIIewsEhuLOjGvFfldud3l4IEdwh2Nl5
	 N6t2INrDdKCpGOXcu+LukD/tkktRc9svLlTUUtl5dReIM8UB7KA705e1j0D7GvynkJ
	 JsQGEMf2nw/7+NoWyNawdM2f4+gpRK3hmR/wRcoGQQqqtlHoyuEEQxwhMy6Vq3yyPp
	 zo/5MwNUm4C09E6Hv31Y2EyIsv3We3Mx7MbbR5QBUReGnmgJLAu9Y7FZ3DJ3eybZdg
	 Znij/7YpUEAlg==
From: "Masami Hiramatsu (Google)" <mhiramat@kernel.org>
To: song@kernel.org
Cc: Steven Rostedt <rostedt@goodmis.org>, linux-kernel@vger.kernel.org, linux-trace-kernel@vger.kernel.org, live-patching@vger.kernel.org, linux-arch@vger.kernel.org, linux-arm-kernel@lists.infradead.org, linuxppc-dev@lists.ozlabs.org, linux-riscv@lists.infradead.org, bpf@vger.kernel.org, mark.rutland@arm.com, peterz@infradead.org, tglx@kernel.org, frederic@kernel.org, paulmck@kernel.org, catalin.marinas@arm.com, will@kernel.org, maddy@linux.ibm.com, mpe@ellerman.id.au, npiggin@gmail.com, chleroy@kernel.org, pjw@kernel.org, palmer@dabbelt.com, aou@eecs.berkeley.edu, alex@ghiti.fr, ast@kernel.org, daniel@iogearbox.net, andrii@kernel.org, ojeda@kernel.org, kernel-team@meta.com
Subject: Re: [PATCH v3 00/22] Move notrace from inline to __always_inline
Date: Fri, 04 Dec 2026 11:28:12 +0900
Message-ID: <undine-1796351292985256604-4bff1b4983af2813@undined.local>
X-Mailer: UndineD 0.1
In-Reply-To: <CAPhsuW44j91FSAmn99PD947Fh4EtpG3x0bH65jtxpd4aETMc8A@mail.gmail.com>
References: <20261201042201.3199928-1-song@kernel.org> <undine-1796219381766788557-2cd50063816d16a4@undined.local> <20261202121150.15e37fc8@gandalf.local.home> <undine-1796261589185057774-8ff3144da289638c@undined.local> <CAPhsuW44j91FSAmn99PD947Fh4EtpG3x0bH65jtxpd4aETMc8A@mail.gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: 8bit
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
X-Spam-Status: No, score=-6.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Song,

On Wed, 2 Dec 2026 22:49:34 -0800, Song Liu <song@kernel.org> wrote:
> On Wed, Dec 2, 2026 at 6:33 PM Masami Hiramatsu (Google)
> <mhiramat@kernel.org> wrote:
[...]
> > As David mentioned, depends on the optimization level, normal
> > "static" functions can be inlined silently. Maybe what Song need is
> > a config option to set "-fno-inline". :(
>
> Static functions being inlined silently is not an issue for livepatch.
> The binary diff algorithm will figure out which function(s) really need
> livepatching.
>
> The issue is "inline annotation" plus "not inlined" (compiler decision)
> means not livepatch-able. The proposed fix is to make inline
> annotation does NOT automatically include "notrace".
>
> Does this make sense?

Yes, I understand the livepatch issue you are describing: when a function
is marked `inline` without `__always_inline` and the compiler generates
an instance, the implicit `notrace` on `inline` prevents ftrace (and
thus ftrace-based livepatching) from patching that copy, so you have to
convert it to `__always_inline` or drop `inline` for such cases.

My concern is that modifying inline macros globally could lead to the
exclusion of inline function calls, including those within the internal
execution paths of ftrace and call-graph tracing, from tracing (via
`notrace`), thus there is a risk of the loss of protection against
recursive calls.

-----
For example, `tracing_gen_ctx()` / `tracing_gen_ctx_flags()` (called in
`function_test_events_call()` before `preempt_disable_notrace()` and the
recursion counter check) call `arch_local_save_flags()` and
`arch_irqs_disabled_flags()`, `trace_test_and_set_recursion()` reads
`current` via `current_thread_info()` before setting
`current->trace_recursion`, and `is_kernel_text()` (called by
`core_kernel_text()` in MIPS `prepare_ftrace_return()` before
`function_graph_enter()`) calls `in_gate_area_no_mm()`. Across
architectures without an objtool-like static check for `notrace`, any
remaining or future plain `static inline` helper on those paths can
break silently.
-----

Also, regarding your earlier question about `__switch_to()`:

> Hmm.. Do we really have the protection today? For example, on x86,
> __switch_to is marked with __notrace_funcgraph. But __switch_to
> calls switch_to_extra, which calls __switch_to_xtra, and __switch_to_xtra
> is actually traceable.  Is this a problem?

That is actually fine, because __notrace_funcgraph on __switch_to()
is specifically for function_graph's current->ret_stack tracking across
the current task switch, not general ftrace recursion.

In __switch_to(), raw_cpu_write(current_task, next_p) updates `current`:
if __switch_to() itself were graph-traced, entry would push the return
address onto prev_p->ret_stack while return would pop from
next_p->ret_stack. On the other hand, switch_to_extra() is called after
current_task has already switched to next_p, so `current` remains
next_p across both entry and exit of __switch_to_xtra().
This consistency is important for function graph tracer.

On the other hand, if notrace is removed from inline macro without static
verification, an un-inlined "inline" helper called from notrace or
ftrace pre-recursion paths has no such safeguard. That is why I believe
we need compile-time validation (similar to noinstr checks) before
changing inline globally.

Thanks,

-- 
Masami Hiramatsu (Google) <mhiramat@kernel.org>


