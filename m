Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6A7CD606A32D
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 17 Dec 2026 10:45:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=u5bSr6YY;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=a+TQgcXo
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=WcoVsNNYNE3l69VQk657dlUgBLSWf45R7quiVkoNfKs=; b=u5bSr6YYZykm7x1aE2tC0LDu1d
	QIUh59Z7xVN8H+p26fpuadIkp8vqfETxVRwj/G317GDiJ+RI2oaM+tHuLqyyL19Jyd4tnJodbpdSo
	GjnOGrvGMovxkh6B9bhJ+/pnVptfEZHzUv43eCum52IbYeOLn7n3MyxuAaJ2FHHrEfomNZqLqlQ+u
	rfsUzNkAT27xqIT2xFCCxWLRnsVDuHxkbyaKvzsvixAMH3+ukbzmEYY3RaUFozPav43s/AX62+ozI
	DkvVY+S0FLTTnPqkz5xTJwG1Db6RoRErkKKFB6AmXDOIQjOcMvh/jYFg90yBiVRgaeWpvzfK08Zfk
	GjWm5q3A==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xe8zJ-0000000GSZ5-13zx;
	Thu, 17 Dec 2026 10:45:29 +0000
Received: from foss.arm.com ([217.140.110.172])
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xe8zA-0000000GSY6-0frH
	for linux-arm-kernel@lists.infradead.org;
	Thu, 17 Dec 2026 10:45:28 +0000
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id BFF7E1476;
	Thu, 17 Dec 2026 02:45:15 -0800 (PST)
Received: from J2N7QTR9R3.cambridge.arm.com (usa-sjc-imap-foss1.foss.arm.com [10.121.207.14])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id 09F0B3F628;
	Thu, 17 Dec 2026 02:45:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1797504318; bh=EYrzFhwfU7hKD6DTbrYAr8B+7se6m/E74fCNmGZfUZs=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:From;
	b=a+TQgcXoFtEUdJBFuNlETfaXymIf4btTiXl8OO/grdkKfIrydjp8LJEDZQo88+3dC
	 qCHgGr487sCejGqjjhff9NVPEXSB+rdWoRSDwXay7E5Rraubtl0aLG3z0xxL+3Fl/p
	 8SqYmVWio5Yld1K1jKLI2HL3C3PDwYNDbIIm+INg=
Date: Thu, 17 Dec 2026 10:45:14 +0000
From: Mark Rutland <mark.rutland@arm.com>
To: Andrii Nakryiko <andrii@kernel.org>
Cc: bpf@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
	catalin.marinas@arm.com, will@kernel.org,
	linux-perf-users@vger.kernel.org, peterz@infradead.org,
	jolsa@kernel.org, rostedt@goodmis.org
Subject: Re: [PATCH bpf-next v4 1/3] arm64: perf: Don't report the caller
 twice in caller-regs callchains
Message-ID: <ayO9Omtev599-DMo@J2N7QTR9R3.cambridge.arm.com>
References: <20261214202049.2647021-1-andrii@kernel.org>
 <20261214202049.2647021-2-andrii@kernel.org>
 <ayOyoVZ84G3a5rp-@J2N7QTR9R3.cambridge.arm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <ayOyoVZ84G3a5rp-@J2N7QTR9R3.cambridge.arm.com>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261217_024520_279130_31D45EB7 
X-CRM114-Status: GOOD (  24.46  )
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
X-Spam-Status: No, score=-7.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, Dec 17, 2026 at 10:00:05AM +0000, Mark Rutland wrote:
> On Mon, Dec 14, 2026 at 12:20:47PM -0800, Andrii Nakryiko wrote:
> > perf_arch_fetch_caller_regs() sets regs->pc to the return address of
> > the function it is used in (CALLER_ADDR0) and points regs->regs[29] at
> > that function's own frame record, whose saved LR is that same return
> > address.
> 
> Why does perf_arch_fetch_caller_regs() do that?
> 
> Compare with kunwind_init_from_caller(), which does:
> 
> | /*
> |  * Start an unwind from a caller.
> |  *
> |  * The unwind will begin at the caller of whichever function this is inlined
> |  * into.
> |  *
> |  * The function which invokes this must be noinline.
> |  */
> | static __always_inline void
> | kunwind_init_from_caller(struct kunwind_state *state)
> | {
> |         kunwind_init(state, current);
> | 
> |         state->common.fp = (unsigned long)__builtin_frame_address(1);
> |         state->common.pc = (unsigned long)__builtin_return_address(0);
> |         state->source = KUNWIND_SOURCE_CALLER;
> | }
> 
> Note the use of __builtin_frame_address(1) to get the function's caller. Note
> also that doesn't create a synthetic pt_regs. We spent quite a while
> deliberately removing synthetic instances of struct pt_regs (e.g. removing the
> kretprobes trampoline), so adding a new instance with
> perf_arch_fetch_caller_regs() was a mistake.
> 
> From a scan I see that perf_arch_fetch_caller_regs() doesn't set regs->lr at
> all, and it's relying on the current unwind behaviour where we skip the LR.
> 
> > The arm64 unwinder reports regs->pc and then unwinds from the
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

Looking at this again, given that arm64's unwinder skips the LR (and
given that perf_arch_fetch_caller_regs() doesn't even sample an LR), the
only way this can happen is if the caller of
perf_arch_fetch_caller_regs() is passing an inconsistent value for the
'ip' argument.

Looking around, I see one callchain:

	__perf_sw_event_sched() {
		...
		perf_fetch_caller_regs(regs) {
			...
			perf_arch_fetch_caller_regs(regs, CALLER_ADDR0);
			...
		}
		...
	}

In that chain, perf_fetch_caller_regs() is just 'inline' rather that
'__always_inline' or 'noinline', so there's no guarantee as to whether
the compiler will inline or outline that function. Consequently there's
no guarantee which function CALLER_ADDR0 will point into, etc.

To give this any chance of working, I think we have to make
perf_fetch_caller_regs() __always_inline, do the same for
perf_arch_fetch_caller_regs(), and leave it to
perf_arch_fetch_caller_regs() to sample the caller IP.

That's what we do for kunwind_init_from_caller() already.

Can you give that a go, and see if you get a consistent trace?

Mark.

