Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1460C606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Tue, 22 Dec 2026 19:04:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=YKLGriCd;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Ma7AdZKp
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:Cc:To:Subject:Message-ID:Date:From:In-Reply-To:References:
	MIME-Version:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=IA00mvt5AAJupn4s8Wvrr/HwBt7hC/JSqOtMd7XA4T4=; b=YKLGriCdpoZPt1
	pVw55w/fJX5Z7Mv33yUZ5lS9G+KRheFKrkKyhTO2NYiz/Yj1N3uTbSec+dSRmmMcRgdM+sjSFT7kf
	4cBIzkRAfCEXftUiYAIeQH2ag/g8nY36s0j2m4pd0piEgHRgHlxSP44eva7c3wRDxHo2ebO5ZxOdS
	qDoWsWjVC+4Zz9ebXmEUbyriowr5jpon0uz9LeP08nigG0eu8W18+YDx7C1vipa5sJaKGwZMIsUJC
	0H85Kptj+d8Ra1Sqaer5oEEwABq+QtZzI/GksnKOVfcREMT5+nUt98dFW/am5mt7ov+uroMmK/Led
	I4HruRWp4HxnndkjiNcg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xg59n-0000000BKdI-1Bm6;
	Tue, 22 Dec 2026 19:04:19 +0000
Received: from mail-wm1-x330.google.com ([2a00:1450:4864:20::330])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xg59l-0000000BKcm-1FRV
	for linux-arm-kernel@lists.infradead.org;
	Tue, 22 Dec 2026 19:04:18 +0000
Received: by mail-wm1-x330.google.com with SMTP id 5b1f17b1804b1-4bba5e17cbeso9972875e9.1
        for <linux-arm-kernel@lists.infradead.org>; Tue, 22 Dec 2026 11:04:16 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797966255; cv=none;
        d=google.com; s=arc-20260327;
        b=K3FUfMgBRx82Om6abJe3hTUmWWxzOs9ENx7aI/McppezBVOCbXGG3gZzqZkIvt2lz+
         zmwMsZGvZuCa+REcinsBoZ+MxU5/B6XNsBGplO8HfiK75Z2/iyjFtvwO4BtLJHj5ppkM
         Ce1NkPPddYAcRxMCIQ2vygtyqlrJjbNRVZwqK+RS0QJONx2seRUUEAV6TBD7tLhT9DRh
         eqi/m2r4ddlZQWnYQbbE+nUyHgajfYkx/GLmkAc8IGTwtSLuDKilUjcAn1TONxQQOQIF
         zVyZLLizZ/6T/8In+MfbEpxhPygGN7hGFtaAmD/igNqtlP9Voxaw8qQZOYoN5SjLsYQF
         vPjA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=IA00mvt5AAJupn4s8Wvrr/HwBt7hC/JSqOtMd7XA4T4=;
        fh=bUSkI3RojuyZ1yGv9cQeocc4AO3xW9X0yTdJziAYZyU=;
        b=U8Ksn2/B/ru87b+Onrvixk+oMjNlS1TDARJl19zel0eQIM7DcczSUZTcnxrjcUIQn6
         usakfv2LRMR+SM0YNspgjQLrM1ZiWd1FhfILh3Kx/sE6fRPdUtKwtB+i12m3S0C78xSO
         jFJx6p7/MnI07XvnUQTmIKPn4BzqZVZgA2u4yi1R8W3Fn1f8E+IXiNxx9TzAGLZKZm25
         hKAsOD3DbR0JD4mQvv7dkVtL2ZXARo6OZQAP3ewJe71PkeYETVsOhujEVKZ/prTrncvG
         6Ped40opdEKVbYKXypVUKD/iJGzCqQr+kkdzYV1cZE/70yE0Ha/x7sn3FDQrGqcaggDb
         y01g==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797966255; x=1798571055; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=IA00mvt5AAJupn4s8Wvrr/HwBt7hC/JSqOtMd7XA4T4=;
        b=Ma7AdZKpXKUa1dg5tdOETXvurlG7F7VivUfz+rNuMY+82KEr9c1bIUe1zpvs36oqTQ
         9E8iBs72uIe2kcnsc1Eqsk+f7RBJX+raFRE+bvp7lGm4Mc1Zd/ntvWo65nozAjt2uLjg
         ad9M/P4JzVqj0g4HwpQWJ3GgVWU7cxbG+15BFJuojrXM/Yzoa0z6xiktVdh1V7z0PUZe
         TX6C4TR/i3r8JrpCkgXJOJ1x02A4inQeRAEJw+Icp4b1n/R8i1H+6H+uZFSODZ9YFh64
         ojPUiWWC6mD0nQkov+wUCnbz+UpydxhQzGZUqWIas1CQGYK+9DxdK5RhzoXN1DGK0sXs
         H5QQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797966255; x=1798571055;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=IA00mvt5AAJupn4s8Wvrr/HwBt7hC/JSqOtMd7XA4T4=;
        b=gY7NhR4d/YHHVaINXGAb/4dVS1JtG9YhlOGba1qk0k5YU8THLfwrilumoWCQYeJdWq
         wf9IVn7/2xBaoWqXu0myy2MclHlvqFi4TmVquY/Ngw3ZLoO97SGL66isuoBI7913YM41
         DfUzkQbnX6kKCSzniIoCLqB24ClBDt3nwnx86WJAcKvRbl7aPT6bDJc1dtipizyRX5B9
         BP+caxAVr9C6CMs2efBjs0y++GONm3IMR5vb7cyz+UWcUgej+2CfP8qPNavy5L8/dHY5
         R0Kmj0KGqqZ23M2pij+W7CdLzYSYgwZVuytfc4245t+C8TqjqA7/WJilaEsBwPQhG5ew
         wQPg==
X-Forwarded-Encrypted: i=1; AL+hErFO5b+THn47JxqQ7yc3NKMDFKeey+Qsa9OkijCWavFxs3Y8yELUSgRE6HTbqCfETSC8pc8drS88+zw7DIfvmvbP@lists.infradead.org
X-Gm-Message-State: AB4q+uGyx57BVcZw1Km8czls4EBjQ1OJJ2JyoIEEkO6zJGWVIdXhKaxi
	pd2ICazY5GCIbvjukHJO4rNEG6Em00Kbj5NcisvDq94QAHgUt9/MTruBJ9YbwHc9rSzPIIOqP+q
	Wq8RQukUOUBFlbhugGLf0au8/9Akk0+I=
X-Gm-Gg: AZFdTZensn20oPPksIZvuG1cqZEKPJM7+yLkv6Zdskw3SlL3HPhTVCN4SqCuNM2mmSi
	xIBKQdYhf0zkSBV9ctvNCCAFd7hsufXWu2UlWekNoJnCIbwtIlZ04Wc2em70jh9sl8Nxn+A+KK2
	tAEHdKSi6NmfbVXEuexEsW31o0JilV3Lx+zPJhS0S54+1UDC86npZ4/WHjZ4i4EOVzNHGqiOOY9
	0vesJqIKfnM/dp6HMrxIiBmb5kDpVlDQgRg04maK0rBfLWrE9hspPzEtUVJkJZYTe/SY0E1F1yx
	C04LL7RHBg9KkEqrPA7CJdlw1yAadcv9+6KyZwtwGxF5ULhfzeADOkJTVOha1ykC7drlapm6fpZ
	eD4VBgBrErd92IXN4MMrHHCmBJmTQHsG1mNKN44Qh2XQNrA9ErxOrMffct9YwWBtr9uxrfhqIlt
	uvXvFEa8Zxz2luHAPG9WsLzyQcE/QAMuQceN/1458=
X-Received: by 2002:a05:600c:4e0b:b0:4bd:9a29:3cee with SMTP id
 5b1f17b1804b1-4bdcf8f1f22mr56813355e9.34.1797966254954; Tue, 22 Dec 2026
 11:04:14 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261214202049.2647021-1-andrii@kernel.org> <20261214202049.2647021-2-andrii@kernel.org>
 <ayOyoVZ84G3a5rp-@J2N7QTR9R3.cambridge.arm.com> <ayO9Omtev599-DMo@J2N7QTR9R3.cambridge.arm.com>
In-Reply-To: <ayO9Omtev599-DMo@J2N7QTR9R3.cambridge.arm.com>
From: Andrii Nakryiko <andrii.nakryiko@gmail.com>
Date: Tue, 22 Dec 2026 11:04:02 -0800
X-Gm-Features: Aa3M54qYCsXyC-Uphmy3Wk5i0_zdebrq4lMV_5wTKUxqLBQj7otX438EirFmmSY
Message-ID: <CAEf4BzZxmRTkQE3q66vLqueJ04cc+1702LgLoYgD5cgG8FYcjw@mail.gmail.com>
Subject: Re: [PATCH bpf-next v4 1/3] arm64: perf: Don't report the caller
 twice in caller-regs callchains
To: Mark Rutland <mark.rutland@arm.com>
Cc: Andrii Nakryiko <andrii@kernel.org>, bpf@vger.kernel.org, 
	linux-arm-kernel@lists.infradead.org, catalin.marinas@arm.com, 
	will@kernel.org, linux-perf-users@vger.kernel.org, peterz@infradead.org, 
	jolsa@kernel.org, rostedt@goodmis.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261222_110417_366454_D09D6312 
X-CRM114-Status: GOOD (  33.99  )
X-Spam-Score: -2.1 (--)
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
X-Spam-Status: No, score=-3.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, Dec 17, 2026 at 2:45=E2=80=AFAM Mark Rutland <mark.rutland@arm.com>=
 wrote:
>
> On Thu, Dec 17, 2026 at 10:00:05AM +0000, Mark Rutland wrote:
> > On Mon, Dec 14, 2026 at 12:20:47PM -0800, Andrii Nakryiko wrote:
> > > perf_arch_fetch_caller_regs() sets regs->pc to the return address of
> > > the function it is used in (CALLER_ADDR0) and points regs->regs[29] a=
t
> > > that function's own frame record, whose saved LR is that same return
> > > address.
> >
> > Why does perf_arch_fetch_caller_regs() do that?
> >
> > Compare with kunwind_init_from_caller(), which does:
> >
> > | /*
> > |  * Start an unwind from a caller.
> > |  *
> > |  * The unwind will begin at the caller of whichever function this is =
inlined
> > |  * into.
> > |  *
> > |  * The function which invokes this must be noinline.
> > |  */
> > | static __always_inline void
> > | kunwind_init_from_caller(struct kunwind_state *state)
> > | {
> > |         kunwind_init(state, current);
> > |
> > |         state->common.fp =3D (unsigned long)__builtin_frame_address(1=
);
> > |         state->common.pc =3D (unsigned long)__builtin_return_address(=
0);
> > |         state->source =3D KUNWIND_SOURCE_CALLER;
> > | }
> >
> > Note the use of __builtin_frame_address(1) to get the function's caller=
. Note
> > also that doesn't create a synthetic pt_regs. We spent quite a while
> > deliberately removing synthetic instances of struct pt_regs (e.g. remov=
ing the
> > kretprobes trampoline), so adding a new instance with
> > perf_arch_fetch_caller_regs() was a mistake.
> >
> > From a scan I see that perf_arch_fetch_caller_regs() doesn't set regs->=
lr at
> > all, and it's relying on the current unwind behaviour where we skip the=
 LR.
> >
> > > The arm64 unwinder reports regs->pc and then unwinds from the
> > > frame record at x29, so the caller shows up twice at the top of every
> > > kernel callchain built from perf_fetch_caller_regs(): tracepoint
> > > events, software events emitted by __perf_sw_event_sched()
> > > (context-switches, cgroup-switches, cpu-migrations), and
> > > bpf_get_stack() and bpf_get_stackid() in tracepoint, raw tracepoint,
> > > tp_btf and fentry/fexit programs. E.g., for a tracepoint program
> > > attached to sched_process_fork:
> > >
> > >   __traceiter_sched_process_fork+0x44
> > >   __traceiter_sched_process_fork+0x44
> > >   kernel_clone+0x250
>
> Looking at this again, given that arm64's unwinder skips the LR (and
> given that perf_arch_fetch_caller_regs() doesn't even sample an LR), the
> only way this can happen is if the caller of
> perf_arch_fetch_caller_regs() is passing an inconsistent value for the
> 'ip' argument.
>
> Looking around, I see one callchain:
>
>         __perf_sw_event_sched() {
>                 ...
>                 perf_fetch_caller_regs(regs) {
>                         ...
>                         perf_arch_fetch_caller_regs(regs, CALLER_ADDR0);
>                         ...
>                 }
>                 ...
>         }
>
> In that chain, perf_fetch_caller_regs() is just 'inline' rather that
> '__always_inline' or 'noinline', so there's no guarantee as to whether
> the compiler will inline or outline that function. Consequently there's
> no guarantee which function CALLER_ADDR0 will point into, etc.
>
> To give this any chance of working, I think we have to make
> perf_fetch_caller_regs() __always_inline, do the same for
> perf_arch_fetch_caller_regs(), and leave it to
> perf_arch_fetch_caller_regs() to sample the caller IP.
>
> That's what we do for kunwind_init_from_caller() already.
>
> Can you give that a go, and see if you get a consistent trace?

That made no difference because everything was already inlined
properly. I'll still add that __always_inline in the next revision,
but note that Will didn't initially like the
__builtin_frame_address(1) approach on v1, but given all other
alternatives are not very well liked, perhaps we can agree to move
forward with that.

Re: getting rid of synthetic pt_regs in perf and bpf subsystem,
though.. I don't know, that's a much bigger effort and I haven't
studied all the implications, so I'd rather not block on that (if
that's at all possible).

>
> Mark.

