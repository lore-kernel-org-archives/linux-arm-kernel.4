Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C3A85606A32E
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 17 Dec 2026 10:00:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=J5snrJcy;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=Ovtnf3eM
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=M/QjhDpF+XDzVnYB26Up86RcUtaZUYoXGS1nMBD6oio=; b=J5snrJcy+Wp+r8PTP0iF/d/c7c
	AT8UH+hY0HOWI6bVkXKZHhXEab3VRuhLJi7rYcKG0Rf3NKYN6exARFT8b3VEKgP3AUrS84dHhVLXg
	ygcqK/+WFRxqWWr2u4hOQH4e+njtyOW3PFcP0OTq4ZNg1z5G1mwOlQjoru5fRRCjYCg/M46W/vyZv
	4x+0kl7RGDozfGFojLYk/YUYJ6Ujpoab8870Uja0cLcz+HW+px/FWvgh987OdU1BsEDhZbaPWUfI6
	1MLBoCSeVW5kSN5ouFE6CtA7ZWG7dtcXii0JZac7UiKsEL/7taz4ODNIKx1XAL6UniTEJC62vq//e
	Cdb0oa8Q==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xe8HR-0000000GLEH-1jrX;
	Thu, 17 Dec 2026 10:00:09 +0000
Received: from foss.arm.com ([217.140.110.172])
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xe8HN-0000000GLDu-3p4Z
	for linux-arm-kernel@lists.infradead.org;
	Thu, 17 Dec 2026 10:00:07 +0000
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 3E1411476;
	Thu, 17 Dec 2026 02:00:02 -0800 (PST)
Received: from J2N7QTR9R3.cambridge.arm.com (usa-sjc-imap-foss1.foss.arm.com [10.121.207.14])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id 6E3553F86F;
	Thu, 17 Dec 2026 02:00:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1797501604; bh=ziIOt0WcWyA8Iz7L4ZkU1FffkRpb6IjJWg8c0w98Kzk=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:From;
	b=Ovtnf3eMvcw4v0Rz6c0fCc87uTd0owPIuDGxiE7RYKfsF6dmMOVYCAhyBPk4emQi8
	 uq0+UjrYUSC4gh20KhzJGG0HhQXz7mqaVhhXllSwv1u4NWDxLCyG6m5H4NdS4628lZ
	 E1yYanuiuAv4YG33KzhTlUtv6LpTnYnq4hOs4jVQ=
Date: Thu, 17 Dec 2026 10:00:01 +0000
From: Mark Rutland <mark.rutland@arm.com>
To: Andrii Nakryiko <andrii@kernel.org>
Cc: bpf@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
	catalin.marinas@arm.com, will@kernel.org,
	linux-perf-users@vger.kernel.org, peterz@infradead.org,
	jolsa@kernel.org, rostedt@goodmis.org
Subject: Re: [PATCH bpf-next v4 1/3] arm64: perf: Don't report the caller
 twice in caller-regs callchains
Message-ID: <ayOyoVZ84G3a5rp-@J2N7QTR9R3.cambridge.arm.com>
References: <20261214202049.2647021-1-andrii@kernel.org>
 <20261214202049.2647021-2-andrii@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261214202049.2647021-2-andrii@kernel.org>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261217_020006_150891_27ED7652 
X-CRM114-Status: GOOD (  34.14  )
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

On Mon, Dec 14, 2026 at 12:20:47PM -0800, Andrii Nakryiko wrote:
> perf_arch_fetch_caller_regs() sets regs->pc to the return address of
> the function it is used in (CALLER_ADDR0) and points regs->regs[29] at
> that function's own frame record, whose saved LR is that same return
> address.

Why does perf_arch_fetch_caller_regs() do that?

Compare with kunwind_init_from_caller(), which does:

| /*
|  * Start an unwind from a caller.
|  *
|  * The unwind will begin at the caller of whichever function this is inlined
|  * into.
|  *
|  * The function which invokes this must be noinline.
|  */
| static __always_inline void
| kunwind_init_from_caller(struct kunwind_state *state)
| {
|         kunwind_init(state, current);
| 
|         state->common.fp = (unsigned long)__builtin_frame_address(1);
|         state->common.pc = (unsigned long)__builtin_return_address(0);
|         state->source = KUNWIND_SOURCE_CALLER;
| }

Note the use of __builtin_frame_address(1) to get the function's caller. Note
also that doesn't create a synthetic pt_regs. We spent quite a while
deliberately removing synthetic instances of struct pt_regs (e.g. removing the
kretprobes trampoline), so adding a new instance with
perf_arch_fetch_caller_regs() was a mistake.

From a scan I see that perf_arch_fetch_caller_regs() doesn't set regs->lr at
all, and it's relying on the current unwind behaviour where we skip the LR.

> The arm64 unwinder reports regs->pc and then unwinds from the
> frame record at x29, so the caller shows up twice at the top of every
> kernel callchain built from perf_fetch_caller_regs(): tracepoint
> events, software events emitted by __perf_sw_event_sched()
> (context-switches, cgroup-switches, cpu-migrations), and
> bpf_get_stack() and bpf_get_stackid() in tracepoint, raw tracepoint,
> tp_btf and fentry/fexit programs. E.g., for a tracepoint program
> attached to sched_process_fork:
> 
>   __traceiter_sched_process_fork+0x44
>   __traceiter_sched_process_fork+0x44
>   kernel_clone+0x250
>   ...
> 
> Drop the second entry reported by the unwinder in
> perf_callchain_kernel() if it is the same as regs->pc.
> perf_arch_fetch_caller_regs() and the unwinder are not changed.
> 
> v3 [0] marked these regs with PSR_MODE_EL1t and skipped regs->pc in
> kunwind_stack_walk(). PSR_MODE_EL1t has architectural significance and
> can't be used as a marker, so the suggestion [1] was to filter out the
> duplicate in perf-specific code instead.
> 
>   [0] https://lore.kernel.org/bpf/20261201230247.73877-2-andrii@kernel.org/
>   [1] https://lore.kernel.org/bpf/ax7K9P47YsNEPQaO@willie-the-truck/
> 
> For regs saved on an exception, the first two entries are only the
> same if the interrupted instruction is the return address saved in the
> frame record at x29: a function that called itself from the same call
> site, interrupted at that return address. Such a sample loses one of
> the two identical entries.

For regs taken from an exception, we skip reporting the LR, which is a distinct
bug that's unsolvable without metadata from the compiler.

> 
> x86 had the same duplicate entry, fixed by commit 6d08340d1e35
> ("Revert "perf/x86: Always store regs->ip in perf_callchain_kernel()"").
> 
> Fixes: 5b09a094f2fb ("arm64: perf: Fix callchain parse error with kernel tracepoint events")
> Signed-off-by: Andrii Nakryiko <andrii@kernel.org>
> ---
>  arch/arm64/kernel/perf_callchain.c | 19 ++++++++++++++++++-
>  1 file changed, 18 insertions(+), 1 deletion(-)
> 
> diff --git a/arch/arm64/kernel/perf_callchain.c b/arch/arm64/kernel/perf_callchain.c
> index 9b7f26b128b5..ddcf6830b132 100644
> --- a/arch/arm64/kernel/perf_callchain.c
> +++ b/arch/arm64/kernel/perf_callchain.c
> @@ -28,13 +28,30 @@ void perf_callchain_user(struct perf_callchain_entry_ctx *entry,
>  	arch_stack_walk_user(callchain_trace, entry, regs);
>  }
>  
> +struct kernel_callchain {
> +	struct perf_callchain_entry_ctx *entry;
> +	unsigned long leaf;
> +	unsigned int nr;
> +};
> +
> +static bool kernel_callchain_trace(void *data, unsigned long pc)
> +{
> +	struct kernel_callchain *kc = data;
> +
> +	if (kc->nr++ == 1 && pc == kc->leaf)
> +		return true;
> +	return callchain_trace(kc->entry, pc);
> +}

NAK. This is bodging over a bodge.

Either we can make perf_arch_fetch_caller_regs() use __builtin_frame_address(1)
for now, or we need to fix this properly and stop creating a synthetic pt_regs.

Mark.

> +
>  void perf_callchain_kernel(struct perf_callchain_entry_ctx *entry,
>  			   struct pt_regs *regs)
>  {
> +	struct kernel_callchain kc = { .entry = entry, .leaf = regs->pc };
> +
>  	if (perf_guest_state()) {
>  		/* We don't support guest os callchain now */
>  		return;
>  	}
>  
> -	arch_stack_walk(callchain_trace, entry, current, regs);
> +	arch_stack_walk(kernel_callchain_trace, &kc, current, regs);
>  }
> -- 
> 2.53.1-Meta
> 

