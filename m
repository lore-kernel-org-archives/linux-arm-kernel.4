Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D8B57606A32C
	for <linux-arm-kernel@archiver.kernel.org>; Fri,  4 Dec 2026 04:45:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=RcDNOEyy;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SK/WBn38
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:Cc:To:Subject:Message-ID:Date:From:In-Reply-To:References:
	MIME-Version:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=5PRs/i2tuPWnrnMo0DYTg62LfLn1rKNH28GRhrP+5Ck=; b=RcDNOEyyMp3Zml
	AK178q1mSGPLX/J+31rBFN495rV2NjjLusLQfgXaOedycltMdOdR/YkPSSg94dmmRNozDT8KsA8+4
	qN8nH6/ywzFv3pp3NU2yruVUroBKNXRkZ4NLX0jwwrYjZThjnosl5UvvPqCS1BJEaar9EIYrIKogJ
	IGkAkfp50f3vPB/2Xsr4TEh6if/qlfYLwjDoj3qpuWlnPYhMjhN155uFMuqkf5BGZE/QdF07EBqxd
	XZkL0NHznH8yGkqejHnSLS3h26J6mwWiEANBQYPOb/qB5YmFlm/uHvsrQA9WQPUcXkj7ok/HMf+kq
	9mwHaq+hZ0QsYVL11D+g==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZLA5-0000000GehF-1ciO;
	Fri, 04 Dec 2026 04:44:45 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZL9q-0000000Geg3-3frB
	for linux-arm-kernel@lists.infradead.org;
	Fri, 04 Dec 2026 04:44:43 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 4C1A1457D7
	for <linux-arm-kernel@lists.infradead.org>; Fri,  4 Dec 2026 04:44:30 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 26FA91F0093A
	for <linux-arm-kernel@lists.infradead.org>; Fri,  4 Dec 2026 04:44:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796359470;
	bh=5PRs/i2tuPWnrnMo0DYTg62LfLn1rKNH28GRhrP+5Ck=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=SK/WBn38dqB7gOr46EKn7y1HJRBWilffH/lT7NZ6YGP4nwe7icJAX3aGFLKe7uD/M
	 BLEKztI+UrIRojKEIGjVDHAj+HkSOyAaJ3sorHF3mZOujwbeEV1TnBNaIs/CuD0a/j
	 64AcKp63wN7BdgRYuGtMbnj/09wWCrV+7GBWCbVT5lsKQPHlIl+6JCWywalsMtzHle
	 SSSKcmdkyYhIzoOsEgnfqH3HBzRGZr6mYaMUfjPgqeWRBT8e4dqG8lhXm3eJ1w1JG/
	 F4jqCvfgSYrpTmupN/l4Zq5L/AOpt64c1cf1Z+RW0yca2G3XVC2Ot2OD5Zvd2E8HRu
	 2qFI4oOzDGMvw==
Received: by mail-qv1-f54.google.com with SMTP id 6a1803df08f44-921df7e7f36so7687166d6.3
        for <linux-arm-kernel@lists.infradead.org>; Thu, 03 Dec 2026 20:44:30 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErHcpkg34hYfsTAB7ErdNW3P6ivFjhxMLI+xXDFaQaoPL1XMRMDL6EUD/KfObM+txoNpo2t81I9TIaLsSq9jDjMS@lists.infradead.org
X-Gm-Message-State: APuU4Z/tXxzi1h4iEMK8LMi5eZZPbNWFwm4H4E3eVc7PlLAtEBF73+oC
	uPl7shCaailoJ/NRKfejAvvdqVR2x4Kcns++0lF5d1eFTuEZ5TIyj1Dfm5KIfx1/e56TrmfCChV
	VaXtt0YvoXjtv8sqCQ7Zof8x3s1UylaM=
X-Received: by 2002:a05:620a:468f:b0:949:6d95:f63a with SMTP id
 af79cd13be357-94a82f179e3mr137129485a.78.1796359469233; Thu, 03 Dec 2026
 20:44:29 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261201042201.3199928-1-song@kernel.org> <undine-1796219381766788557-2cd50063816d16a4@undined.local>
 <20261202121150.15e37fc8@gandalf.local.home> <undine-1796261589185057774-8ff3144da289638c@undined.local>
 <CAPhsuW44j91FSAmn99PD947Fh4EtpG3x0bH65jtxpd4aETMc8A@mail.gmail.com> <undine-1796351292985256604-4bff1b4983af2813@undined.local>
In-Reply-To: <undine-1796351292985256604-4bff1b4983af2813@undined.local>
From: Song Liu <song@kernel.org>
Date: Thu, 3 Dec 2026 20:44:17 -0800
X-Gmail-Original-Message-ID: <CAPhsuW5koAvvdkf7PYhos1FD3skOXUX0UMM4yeMBqwy+myWsKw@mail.gmail.com>
X-Gm-Features: Aa3M54qzHdML2ey9EJpKWSmcRDb7YjeeKZ4J0JhPJ36NEj4bYZhLLWKkE5YU6NM
Message-ID: <CAPhsuW5koAvvdkf7PYhos1FD3skOXUX0UMM4yeMBqwy+myWsKw@mail.gmail.com>
Subject: Re: [PATCH v3 00/22] Move notrace from inline to __always_inline
To: "Masami Hiramatsu (Google)" <mhiramat@kernel.org>
Cc: Steven Rostedt <rostedt@goodmis.org>, linux-kernel@vger.kernel.org, 
	linux-trace-kernel@vger.kernel.org, live-patching@vger.kernel.org, 
	linux-arch@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
	linuxppc-dev@lists.ozlabs.org, linux-riscv@lists.infradead.org, 
	bpf@vger.kernel.org, mark.rutland@arm.com, peterz@infradead.org, 
	tglx@kernel.org, frederic@kernel.org, paulmck@kernel.org, 
	catalin.marinas@arm.com, will@kernel.org, maddy@linux.ibm.com, 
	mpe@ellerman.id.au, npiggin@gmail.com, chleroy@kernel.org, pjw@kernel.org, 
	palmer@dabbelt.com, aou@eecs.berkeley.edu, alex@ghiti.fr, ast@kernel.org, 
	daniel@iogearbox.net, andrii@kernel.org, ojeda@kernel.org, 
	kernel-team@meta.com
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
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

Hi Masami,

On Thu, Dec 3, 2026 at 6:28=E2=80=AFPM Masami Hiramatsu (Google)
<mhiramat@kernel.org> wrote:
[...]
> >
> > Does this make sense?
>
> Yes, I understand the livepatch issue you are describing: when a function
> is marked `inline` without `__always_inline` and the compiler generates
> an instance, the implicit `notrace` on `inline` prevents ftrace (and
> thus ftrace-based livepatching) from patching that copy, so you have to
> convert it to `__always_inline` or drop `inline` for such cases.
>
> My concern is that modifying inline macros globally could lead to the
> exclusion of inline function calls, including those within the internal
> execution paths of ftrace and call-graph tracing, from tracing (via
> `notrace`), thus there is a risk of the loss of protection against
> recursive calls.
>
> -----
> For example, `tracing_gen_ctx()` / `tracing_gen_ctx_flags()` (called in
> `function_test_events_call()` before `preempt_disable_notrace()` and the
> recursion counter check) call `arch_local_save_flags()` and
> `arch_irqs_disabled_flags()`, `trace_test_and_set_recursion()` reads
> `current` via `current_thread_info()` before setting
> `current->trace_recursion`, and `is_kernel_text()` (called by
> `core_kernel_text()` in MIPS `prepare_ftrace_return()` before
> `function_graph_enter()`) calls `in_gate_area_no_mm()`. Across
> architectures without an objtool-like static check for `notrace`, any
> remaining or future plain `static inline` helper on those paths can
> break silently.
> -----
>
> Also, regarding your earlier question about `__switch_to()`:
>
> > Hmm.. Do we really have the protection today? For example, on x86,
> > __switch_to is marked with __notrace_funcgraph. But __switch_to
> > calls switch_to_extra, which calls __switch_to_xtra, and __switch_to_xt=
ra
> > is actually traceable.  Is this a problem?
>
> That is actually fine, because __notrace_funcgraph on __switch_to()
> is specifically for function_graph's current->ret_stack tracking across
> the current task switch, not general ftrace recursion.
>
> In __switch_to(), raw_cpu_write(current_task, next_p) updates `current`:
> if __switch_to() itself were graph-traced, entry would push the return
> address onto prev_p->ret_stack while return would pop from
> next_p->ret_stack. On the other hand, switch_to_extra() is called after
> current_task has already switched to next_p, so `current` remains
> next_p across both entry and exit of __switch_to_xtra().
> This consistency is important for function graph tracer.

Thanks for the explanation! I can understand the concern here.

> On the other hand, if notrace is removed from inline macro without static
> verification, an un-inlined "inline" helper called from notrace or
> ftrace pre-recursion paths has no such safeguard. That is why I believe
> we need compile-time validation (similar to noinstr checks) before
> changing inline globally.

However, it appears that we are using "inline" as "notrace", which
seems wrong. IIUC, recursion avoidance is the requirement for the
tracing subsystem, but "inline means notrace" applies to the whole
kernel.

Shall we review all the "inline" uses in the tracing subsystem, and
add "notrace" to functions that cannot be traced. Then, we can
remove notrace from "inline". Would this work? AFAICT, we may
or may not need a static analysis tool for this.

Thanks,
Song

