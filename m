Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BA52F606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Mon,  7 Dec 2026 03:43:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=n+71rVqu;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jAag1xQB
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Date:Cc:To:From:Subject:
	References:In-Reply-To:Message-Id:MIME-Version:Content-Type:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=1rZnlTftII6vIdFCF/gFLb6wOy0N+TprRmD7TXzIiw8=; b=n+71rVqu458IlqADsmAr/9Y2En
	Y9HAbeIsK6delkk5lLhEhh0tkYJGV9B2YNolsREBBVii/XzJijpAT6XeKdB7UuCS19H4ObS72xdi2
	BCgUbrYBCjgfFbY1yFsl8sHOBsNUf3a1MCJYZ+v7H2tnamgEnWmOrAR6dhHf3Nz5KgxOkRT0WJNPL
	bHz25PEHWImZljZ/UiO0glUzO2whW1lCUo2AqvPVLBn0JOUlej3VGmHGRjtDrz8y0fXFaP8FUy42W
	tuZVGM+iDCcbtAEJj4WXTJaE4odYOEQhCp3G9En+Q4zt1EEy7sxn84CBIetdHNTH26NliC76fIUcA
	BwnJlUcw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaPdH-00000004YOj-1Pjd;
	Mon, 07 Dec 2026 03:43:19 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaPdF-00000004YOb-3jXS
	for linux-arm-kernel@lists.infradead.org;
	Mon, 07 Dec 2026 03:43:18 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id D796E601D4;
	Mon,  7 Dec 2026 03:43:16 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 49DBF1F0093B;
	Mon,  7 Dec 2026 03:43:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796614996;
	bh=1rZnlTftII6vIdFCF/gFLb6wOy0N+TprRmD7TXzIiw8=;
	h=In-Reply-To:References:Subject:From:To:Cc:Date;
	b=jAag1xQBH4yXm9+SfJEss7xJoySqMJvKCX2LR0S97yS33u03Sun1Kutfv4Z4p0CSA
	 JA2+m0sSZVCAyje62T/U+HO+Ro8FCrPdZHAsUydv/yVea68lZyhvPcom/vQKs2zvF1
	 KwsyrB6Cv2TjjDLctkzI2ZoNIANO+u8U/zObrD7BIudeEas0Gs/bHCKymhUfN60yqc
	 oWsUml+hA0MGyJluPsGW8b9hE+11F9nRI4X2Bloqqy9YuOjuHOXSygDwg3pYfxWOwz
	 ecM3KhhgTYrGLH72QQcSqZ9QND6hhE4LjtAW1PcW6oXSckVr4P2k4TlTMbzmY8vRA1
	 Fq/hClU+3EijQ==
Content-Type: multipart/mixed; boundary="===============5792208403252454175=="
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <fb9a5ac4d21e992d18aa95240aba811918293cbe0c26280f6423f132f4f2f24b@mail.kernel.org>
In-Reply-To: <20261207030454.1522917-2-alexei.starovoitov@gmail.com>
References: <20261207030454.1522917-2-alexei.starovoitov@gmail.com>
Subject: Re: [PATCH bpf-next 1/7] bpf: Load the arena base once per invocation
From: bot+bpf-ci@kernel.org
To: alexei.starovoitov@gmail.com,bpf@vger.kernel.org
Cc: daniel@iogearbox.net,andrii@kernel.org,eddyz87@gmail.com,memxor@gmail.com,puranjay@kernel.org,xukuohai@huaweicloud.com,linux-arm-kernel@lists.infradead.org,ast@kernel.org,andrii@kernel.org,daniel@iogearbox.net,martin.lau@kernel.org,eddyz87@gmail.com,yonghong.song@linux.dev,mason@kernel.org,ihor.solodrai@linux.dev
Date: Mon,  7 Dec 2026 03:43:15 +0000 (UTC)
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
X-Spam-Status: No, score=-21.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============5792208403252454175==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

> bpf: Load the arena base once per invocation

TL;DR: Commit message only, plus a comment nit: the stated reason for
excluding the exception callback (kernel can call it) looks wrong, though the
exclusion is safe, and a code comment misdescribes JITs not converted.

> bpf: Load the arena base once per invocation
>
> Each function that accesses arena saves r12 on x86 or x28 on arm64,
> loads the arena base into it and restores it on exit. A program that is
> split into small functions pays for it in every call:
> [ ... ]
> Add aux->direct_calls_only for subprogs that are entered by call insns of
> their own program only. Callbacks, targets of callx and the exception
> callback are not such subprogs, since the kernel can call them. Main
> programs and the functions that are not direct_calls_only load the base
> when any function of the program accesses arena. The rest inherit it.
> [ ... ]
> Signed-off-by: Alexei Starovoitov <ast@kernel.org>

The message says the exception callback is excluded because the kernel
can call it.  Is that accurate?

bpf_throw() is never called; the verifier replaces each call with a jump
to a landing pad (kernel/bpf/pads.c), and mark_subprog_exc_cb() notes
"The landing pads of the main program call it":

kernel/bpf/fixups.c emit_pad() emits BPF_CALL_REL(0) in the pads of a main
program, and that call is retargeted to the exception callback's start.
bpf_check_attach_target() also rejects fentry/freplace attachment to it
("programs cannot attach to exception callback").

So the exception callback appears to be entered only by call insns of its
own program, from a frame that has already loaded the base.  Excluding it
via !env->subprog_info[i].is_exception_cb is safe, since it only makes the
callback save and reload r12/x28 again, but the stated reason looks wrong.

Later patches in the series build on direct_calls_only (the short prologue
without ENDBR/CFI in 7e2797cc7001, sibling calls in 85fa41e6bfed and the
short arm64 frames in 70c87d825e08).  Could the message state the real
reason for keeping the exclusion (for example, being conservative), or
drop it?

> diff --git a/kernel/bpf/core.c b/kernel/bpf/core.c
> index 4249abbf6ae4..d9d6e2b7db3b 100644
> --- a/kernel/bpf/core.c
> +++ b/kernel/bpf/core.c
> @@ -3073,7 +3073,7 @@ static bool bpf_prog_select_interpreter(struct bpf_prog *fp)
>  
>  /*
>   * Whether a function has an insn that works with the arena base, which a JIT
> - * sets up in the prologue when bpf_prog_uses_arena_insns() says so. Decided on
> + * sets up in the prologue when bpf_prog_sets_arena_base() says so. Decided on
>   * the final insns of the function: an access through an arena pointer has been
>   * rewritten to a BPF_PROBE_MEM32 form by then, a cast to the user address
>   * space keeps BPF_ADDR_SPACE_CAST, and a kfunc call with an __arena argument,

This isn't a bug, but is the new wording accurate for every JIT?

Only the x86 and arm64 JITs are converted here.  The other arena-capable
JITs still decide per function with bpf_prog_uses_arena_insns():

arch/riscv/net/bpf_jit_core.c:     if (bpf_prog_uses_arena_insns(prog)) {
arch/powerpc/net/bpf_jit_comp.c:   if (bpf_prog_uses_arena_insns(fp)) {
arch/s390/net/bpf_jit_comp.c:      if (bpf_prog_uses_arena_insns(fp)) {
arch/loongarch/net/bpf_jit.c:      if (bpf_prog_uses_arena_insns(prog)) {

For those JITs a direct_calls_only subprog with arena insns still loads
the base in its own prologue even though bpf_prog_sets_arena_base() returns
false for it, and the old wording was correct for all of them.  The new
comment on bpf_prog_sets_arena_base() in filter.h ("For JITs that keep the
base in a callee saved register") has the same problem, since riscv keeps
the base in callee-saved S7 (RV_REG_ARENA) and does not use that helper.

Could the comment name both helpers, for example "... sets up in the
prologue when bpf_prog_sets_arena_base(), or bpf_prog_uses_arena_insns()
for the JITs that load it in every function, says so"?


---
AI reviewed your patch. Please fix the bug or email reply why it's not a bug.
See: https://github.com/kernel-patches/vmtest/blob/master/ci/claude/README.md

CI run summary: https://github.com/kernel-patches/bpf/actions/runs/47741295801
--===============5792208403252454175==--

