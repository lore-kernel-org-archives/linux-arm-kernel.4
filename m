Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 36707606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Mon,  7 Dec 2026 19:21:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=U7dma0F5;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=GcYCD8nQ
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:Cc:To:Subject:
	Message-ID:Date:From:In-Reply-To:References:MIME-Version:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=+KZatyN4yNtBqMz3DPCjlxHjikmzigwEehfmXiNR5ow=; b=U7dma0F5W/ZsbAQe14euVa0Rgy
	kdJ4Je+UAjXxL1mKKki+eBNPetCqLgX8WSm7WokP1ciA+1hExQzWkVttBf8LbMloIh3eLeijH6zom
	V7diW5htUS8K34YrQlzL38vM6hK8fUk57UWWxSANL1Qr/aAiG2urgGe2wUO+BeoRA9vk66K9te11k
	ikOU6E6yEzS9o/s3JG2DPgM5ZukLiYc34F7yA3i/wElwavtT79rWFuWX4mPkYLIurB/+zJ+2sffPU
	d/q3PckwbY+NPh1adleSxtmcEkQeeY5TprbjouXlqfDD2Apgu+GUt+MbZMyaccQMMFMURA2pxuN/S
	4Nvw5jTQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaeH2-0000000734G-358J;
	Mon, 07 Dec 2026 19:21:20 +0000
Received: from mail-qt1-x836.google.com ([2607:f8b0:4864:20::836])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaeH0-0000000732q-0qBC
	for linux-arm-kernel@lists.infradead.org;
	Mon, 07 Dec 2026 19:21:19 +0000
Received: by mail-qt1-x836.google.com with SMTP id d75a77b69052e-55be673e029so37941cf.1
        for <linux-arm-kernel@lists.infradead.org>; Mon, 07 Dec 2026 11:21:15 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796671274; cv=none;
        d=google.com; s=arc-20260327;
        b=pq2FwfRVsFcX7HTAZtjQIhyBQ+koIol0HgbJ9jxqydXdx1soZn08uqzIQah/gv9EXr
         Uli6aMgDc4/iEtk+OQOG8q8m0vXT3ylw9G2IyCCs0nCN9EUgg+YPS44YtxmoDxqDbamY
         K/CO4jvzBmHUsCS2lakPMwqo0ootlAOKc7eoUJ8s87saG0MLcRlKbITmc8mwMg+Q0hF2
         vm6jNC1vP8E6F9Tp6jS2t2g1/UQSK4naJ/6fnSVABcgrDGyIwxEheop7CQkimzj0D/M6
         X5iXvbeHaSR+/sJeJRK67Y2dWOqqQsO28Di5AUVttLe6Ni8SeiI+pnObZslh2p2romLH
         yjQA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=+KZatyN4yNtBqMz3DPCjlxHjikmzigwEehfmXiNR5ow=;
        fh=yHiBqqirVLYheCc5JDskdFRAyNBNJTe8e7V46BOfaDo=;
        b=nSlyOFf9k3kMd09m4IewIXWJtlSRIXnpR3GH/iccWI/YYcyBA/e//k3HXpFnK9DdKY
         8gOMs5d/LsoJPlFz4KUeS9joKWO+DlPIW/Vqm2oY7qQ91OTxDw8G0bhUoqkN3aIAjL6V
         EWB0nyGd5+VDH+syF31Y4wi02RtopagDGcOtObOWI6wn5L69Xyg0kUdz1jjd59bffilE
         dVqnQdBQliqPDabm8onmZxddiVMdZtcaCqvkUT+o3Pju+L5ACHtcg7hpXBNtVzHRH6RI
         PQF15xAQ7kRvCj2y1w9lpAcTD7riwSajmZbKZQbDBxOxccF/CUXuSw4vJ01FnmUME9TU
         YJ0w==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796671274; x=1797276074; darn=lists.infradead.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=+KZatyN4yNtBqMz3DPCjlxHjikmzigwEehfmXiNR5ow=;
        b=GcYCD8nQ+n/bsdQJ9kzbCTlaBAO8ZueYKy8CQmXYRGjGmHOdVWLmdAVFynJZKMXr7f
         Ct4pAcFwiVmFLXdVOjgK5Y0PS1d+6P4Rr1zTfyIr3UmrcO8A22rtHJHL6cpTwTqTYHH9
         Wbua6jyvTw/b1jvAIN2gNuQd/DrX8Yq4Vd7p8H30WE1mMo1TK33SK8VQTqkvUtgbMzT2
         zDntLhAJ/T4YP/p3+2Ce4pYUVWL08RDk4kduB0ZBehrY7BI7xw4OwkX59hHHU++xeGWc
         KKmFskp7PtjX6237kuTVBnVsqdb/ccm5zrsRqKsvYOtY7oxTze8lK4/jCNqYDM0K2BPp
         z6nw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796671274; x=1797276074;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=+KZatyN4yNtBqMz3DPCjlxHjikmzigwEehfmXiNR5ow=;
        b=DHENk2vOP9FzQ7eUFbnlbRcOWExq5zKddUaICDQdp2Ke5JSCHegB8gcI9RXjczZNjn
         vfim8LBcJ3KTCmxoSS0zMuPLYKVi+DZ/nfoLzWYXw09vMNW9gq2nWFprOFLCk3EhGqRL
         zC5cm1WRybzanu0mN12AtodAicFbGPxZt2hVdEEM4PLmwK4EkMVrfA1EFzYzY6isCFfT
         QVVoKGA9xfNDuopDWE7uifI5y65xeW6hMnW18BeUL5kUrW5lzYMh5m28uG8E7GkcN3zG
         neNmOg0PGrrMbuv93Tq7EpnJIcS7smNZlEGZ9+GiQKTfAz4WnO1CtJKiWFYoxLAijIcO
         6dBg==
X-Forwarded-Encrypted: i=1; AL+hErF3T3Nl1SF88GGvOwShxQOHLDutMwm0k2davi3sJScqjRGNXW3mAXQ+N95h+sDEB8k/hVNr+JjMP+YHC8xB09i2@lists.infradead.org
X-Gm-Message-State: APuU4Z8qhFupVwKk5FL+PJWOlNYcIZOSViprRkLP6RGlLMa7fJ9DTtKy
	x+Ux9QVR5tk8g5L+j8GMlT2xlu24Y698D9Rd7fm/kdkBSJbS4TigvWwWimCt4D6yYkY7egB+XVV
	T0a8Q70OyQxXRmjNeQt6KVmIdP51MvK63KhC3PoW6
X-Gm-Gg: AZFdTZdTYrYkhJBK1WwBPpCWEquPKnzs8dBvwwkWJ6pS31uXMi9XiwJDnSarZot0a0y
	C8RW+2hTB3pig+KY2qKtYdlRjj9RxG4jjT0h32HJEtA4rP+W33zxj/k17XZDR+Ul5j4znhON2v0
	RtOOVe5eaGcEqg4ZTs2NMoUgKY68OU8w36ydt7h3/NMxNVrO0NilWcVghsjf83nA37kfTK82Iwy
	R89E0YtzUTIG3q5BL0whdV1N6fhdHEwyDrYRje2orqnqxTB6zdus7JLw+++sJW1Oe+COCvpx6XY
	9cX3VGTsKZibrKQHcjJoA1TKU29rKBdKQzUI9F5J3t9rtRmB6m40qA/JD5yQ6Th4BkSHEZ5r7mw
	SsLtIZhc4RpmGigkHPvqAtl+tb5v+uzFFXIYpn+IA68l/5qjDaNiStsFS8OM08yZvxEA=
X-Received: by 2002:a05:622a:191b:b0:55b:d494:187f with SMTP id
 d75a77b69052e-55e6847295amr908901cf.5.1796671273721; Mon, 07 Dec 2026
 11:21:13 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261125061523.1540234-1-irogers@google.com> <20261202133835.GJ2883950@noisy.programming.kicks-ass.net>
In-Reply-To: <20261202133835.GJ2883950@noisy.programming.kicks-ass.net>
From: Ian Rogers <irogers@google.com>
Date: Mon, 7 Dec 2026 11:21:02 -0800
X-Gm-Features: Aa3M54qdfq3-mpCDCMAzaTXzMznYtZWpAMsizzE1eIwL9kUTqFNrbbwponGaphQ
Message-ID: <CAP-5=fVW6A-UGYWTUH_DMfHrxs4M_iXXkJnwLuKVDyw6iT9pAA@mail.gmail.com>
Subject: Re: [RFC PATCH v2 00/30] unwind: Minimal DWARF CFI unwinding for user
 and kernel space
To: Peter Zijlstra <peterz@infradead.org>
Cc: linux-kernel@vger.kernel.org, linux-trace-kernel@vger.kernel.org, 
	linux-arch@vger.kernel.org, jpoimboe@kernel.org, rostedt@goodmis.org, 
	mingo@redhat.com, tglx@kernel.org, bp@alien8.de, dave.hansen@linux.intel.com, 
	x86@kernel.org, catalin.marinas@arm.com, will@kernel.org, 
	mark.rutland@arm.com, linux-arm-kernel@lists.infradead.org, pjw@kernel.org, 
	palmer@dabbelt.com, aou@eecs.berkeley.edu, alex@ghiti.fr, 
	linux-riscv@lists.infradead.org, acme@kernel.org, namhyung@kernel.org, 
	linux-perf-users@vger.kernel.org, mhiramat@kernel.org, ast@kernel.org, 
	daniel@iogearbox.net, andrii@kernel.org, bpf@vger.kernel.org, 
	nathan@kernel.org, llvm@lists.linux.dev, nsc@kernel.org, 
	linux-kbuild@vger.kernel.org, ojeda@kernel.org, 
	rust-for-linux@vger.kernel.org, ardb@kernel.org, linux-efi@vger.kernel.org, 
	maz@kernel.org, oupton@kernel.org, kvmarm@lists.linux.dev, shuah@kernel.org, 
	linux-kselftest@vger.kernel.org, indu.bhagat@oracle.com, jremus@linux.ibm.com, 
	wnliu@google.com, dylanbhatch@google.com
Content-Type: text/plain; charset="UTF-8"
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261207_112118_297316_A0BEB496 
X-CRM114-Status: GOOD (  15.73  )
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
X-Spam-Status: No, score=-14.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIMWL_WL_MED,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_IN_DEF_DKIM_WL autolearn=no autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, Dec 2, 2026 at 5:38 AM Peter Zijlstra <peterz@infradead.org> wrote:
>
> On Tue, Nov 24, 2026 at 10:14:53PM -0800, Ian Rogers wrote:
> >  - x86-64 (arch/x86/kernel/unwind_dwarf.c & stacktrace.c): Unwinds
> >    vmlinux and RCU module .eh_frame tables, recovers CFA-keyed
> >    ftrace_graph and rethook return addresses, sets state->error on any
> >    missing or invalid FDE, and rejects stacks containing in-kernel
> >    pt_regs boundaries in arch_stack_walk_reliable() (matching
> >    CONFIG_FRAME_POINTER because inline asm such as pushf; pop adjusts
> >    %rsp without .cfi_adjust_cfa_offset across preemption).
>
> I'm thinking we very much to not want .eh_frame unwinding for kernel
> space on x86_64. There is no interest in adding .cfi annotations to the
> asm files and even less interest in chasing toolchain bugs in this area.
>
> ORC works and is fully under our own control.

Hi Peter,

Thanks for the feedback. Minified .eh_frame does produce smaller unwind
tables than ORC in my measurements, so I think optional kernel-space
CFI is still worth revisiting once the toolchain issues are addressed,
but I understand the reluctance to touch x86 assembly files or chase
toolchain bugs right now.

To avoid blocking the user-space work on x86 kernel unwinding, I am
restructuring RFC v3 into smaller, focused series:

1. RFC v3 (8 patches): User-space deferred unwinding (unwind_user /
   PERF_RECORD_CALLCHAIN_DEFERRED) only -- the core Minimal DWARF CFI
   interpreter, KUnit tests, generic unwind_user CFI support, x86/arm64/
   riscv unwind_user hooks, and the perf_events kselftest. All kernel
   unwinders, x86 .cfi_* assembly annotations, kbuild changes, and the
   build-time minifier are deferred out of this series.

2. Companion RFC (9 patches): The optional standalone libLLVM static
   verifier under tools/unwind/, renamed from verify_cfi to
   verify_unwind and extended with standalone x86-64 ORC verification so
   it can verify stock CONFIG_UNWINDER_ORC=y vmlinux binaries directly
   without .eh_frame, as well as user-space ELF .eh_frame tables. Your
   point about toolchain bugs is well taken -- verify_unwind has already
   caught real CFI bugs in LLD 21 (--eh-frame-hdr unsigned sorting),
   Clang 21 (AArch64 post-RA prologue CFI scheduling), and GCC 15.2
   (AArch64 epilogue CFI scheduling), so having an optional static
   verifier helps surface and fix toolchain/assembly issues for both
   user-space CFI and ORC before revisiting optional kernel-space CFI
   support down the road.

Sending out RFC v3 for unwind_user shortly.

Thanks,
Ian

