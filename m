Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 17E43606A322
	for <linux-arm-kernel@archiver.kernel.org>; Fri,  4 Dec 2026 14:40:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=KB67Nfhs;
	dkim=pass (2048-bit key, unprotected) header.d=arndb.de header.i=@arndb.de header.a=rsa-sha256 header.s=fm3 header.b=qM6+o1uh;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=kWP1/Jmq
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:Subject:References:In-Reply-To:Message-Id:Cc:To:From:Date:
	MIME-Version:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=thWmOKjbplA7emEtDPjuzNuiGeWDJF5h2pvVOU7U94Y=; b=KB67NfhsHJLA0c
	qQnN7LnEbDdj6jFVt6PtrflN0lklVKKjcLl9ntzqlisVN07MPf+MCElwGDZbEHW3F4tAKRuUYzn9m
	gSB+WTbYH1iqdpOEnyeKa5xNpsVhbiZap6d1Yy3SbJLhG4TnX9lOtHZF2SYykFfKPGY+rUYbDlBTI
	WafdpaZWS9/rsERQNrvVqGOgC2IZah3+iL5IuKzHnSR2eDi+4gJjORff2fgPJXtc6nKRufnfHb6t4
	EduEhCse++s0eRj7VVywn07qvlSHRHUue9BguYjsfqKm+2e5kU/ND5T942U+tMv7QrM/I1h6U+2+p
	nhMDybN9h2wUd313fkEg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZUSV-00000000e9B-2YyK;
	Fri, 04 Dec 2026 14:40:23 +0000
Received: from fout-b7-smtp.messagingengine.com ([202.12.124.150])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZUSJ-00000000e73-2Wsq
	for linux-arm-kernel@lists.infradead.org;
	Fri, 04 Dec 2026 14:40:21 +0000
Received: from ams-compute-02.internal (ams-compute-02.internal [10.64.2.62])
	by mailfout.stl.internal (Postfix) with ESMTP id 349801D000EE
	for <linux-arm-kernel@lists.infradead.org>; Fri,  4 Dec 2026 09:40:10 -0500 (EST)
Received: from ams-imap-03 ([10.64.2.23])
  by ams-compute-02.internal (MEProxy); Fri, 04 Dec 2026 09:40:10 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=arndb.de; h=cc
	:cc:content-transfer-encoding:content-type:content-type:date
	:date:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to; s=fm3; t=1796395202;
	 x=1796481602; bh=thWmOKjbplA7emEtDPjuzNuiGeWDJF5h2pvVOU7U94Y=; b=
	qM6+o1uhTBo/2ADrgg8ks1xXc1XThVe6v0CuxjouARyfx27tgZ6w4fqv4elMeIt7
	ioNtVy59W5llvPMMxyOGexxJCMYcMKQiFP2Hs3lGrFAJTGUoRjGtkFWatbXR+sTh
	4pERxZWCRTYfXxP+YKoqvQmBjCvcdT/kpzuGMwPPWXbAPuOpLCxHjoM51a0KHLZ/
	Wx+i8Axw0t2PdVzQHJCcxwvNhLxq8hgnLcZNZ1zI4IY+Drf3SRs6naUbYGKQaGbd
	ZC/kx1Vm4tkosm2bvpaNhk5eAjN21vUhovP/kMSr+4Bx8Q/jxUSZ7gavoreocxXd
	6wcaGwK8ktTEbRqUEy/6qw==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to:x-me-proxy
	:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=1796395202; x=
	1796481602; bh=thWmOKjbplA7emEtDPjuzNuiGeWDJF5h2pvVOU7U94Y=; b=k
	WP1/JmqN8SRjCXnOGPqhS+6Fb+ISzgRpQXbTXEJtSCJsaSgAA4yBKMYPx6f+Xn52
	URwlQ8fIJjaXOyeUwa1MNSMyvsYNdQok8WEuHiJ4WB70yRBjS7JzR6Fj5rHYqLQ8
	vRi+eBObAeINAFGDYHGtrIKSjZm1IPfd2wevtwMvNgQSxLakY1CnDoVAo5fiAfAc
	QwejjedqsBNJPOztPaciixIq8cwCySYQKqDzQCyIOqAmXD1KT88gNKupxYALvLz1
	Z7NCLE4my+LbjiI9RfSU1sDlR2QwBRSgBZ00e2fF05Qovf7+NWufjS+lgcT9Gw3N
	StRjKwukM40+Qgj5Gi2gw==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=arndb.de a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796395202; d=arndb.de;
	mf=PGFybmRAYXJuZGIuZGU+;
	rt=PGxpbnV4LWFybS1rZXJuZWxAbGlzdHMuaW5mcmFkZWFkLm9yZz4=;
	s=fm3:rsa-sha256:OL5m8UY7WfAKxJvNQNswrEle/V8ciyCyvQZMa5UgZ6gFQeG
	zD0cQypFmSXYiGbXRc0dJSt4ZKKvrtzGHi0iMFmlitCaHeBBki47dORQSTCIl+YF
	Ftq3NbNZmtUeYI3uyYdADjHbvsRgFU5Q46LyLAqLSaDyFcbivmKldN3ATYvxPytr
	wJTiHgIRtQ3o2wBP+1hgaZjLeBVbslOl/vbdRt+dg5vfKw2VHVJdmL99CvPTiORd
	Q1a7UIAj6glfkmmYyXZk9aNyuLkhLs68QcKZH1giEEGFc37zsQ7SLXZnRaxuibh1
	m3cNdJVWiaO++me5oE9z1LwFjp4UDH85VLQvINQ==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-transfer-encoding,content-type,date,feedback-id,
	from,in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:pjGu1AATFgNhC0RreNfKTsa8p9TfUbL0amnuMv4g5ZY=:9csFLOVxzClpHE3JGvaFbFg9StWa50aoeAMQtPMl/QA=;
X-ME-Sender: <xms:vtASa5vzMsEMQ49TRpJu_lIkkquRlbDhhh9GtVgcAr6t8eAPDxc-XA>
    <xme:vtASa9TOAeJlUFoLN787a-iiO-jLa_Poag-EaJR70T2rB_UltFELKd-Px2FrUoWA6
    BvflWDAo6OGH6gllVLhrJb47jQ6zNb2MlelQPksWAP1FxgkK10SKMjb>
X-ME-Proxy-Cause: dmFkZTGZDxB7e+/IXcsML9xsbR9b55f0YYHiVXfsZ62iFJROaOCXp5yu3XE0GEBK2HIlF0
    X9h2OkYpvDLo4ntoEi/e8SQ0XUC7Hfs8DjHCTPJfhpmDLZv1qrN+qh+HGrRgNsGLemW2vR
    JUimyZGF05tiEZ0jKbJ0jctg9a9r13lX5fHd2+tMOrrArUJEmtzBHhRykZNCIxnEW0CNX6
    XiofKfk2pm3Az5Kyd/s05CYIXLqUgoUKGOvOOP6KIxwGPePcdA+jSHcTn6cY4nTxr6An/e
    SJi9E3yc4L96D5ZpeVUwGWl5BCHvTcDvzikM42tBZapihQYnUBPeVnF1KuZpi4qMz6XgeP
    KpX7VTpyIfgR9oxm+NB2v/AbjVOm5qXvMr5H9j8w9FIoW5La5GiZgOucPJNj4O/5RJ7rWR
    83hlHGedpUA+zB6sJkLbd/zGMJfqDZuct8kFi/Qd5HPxQCsM1TnQl8bECQ+zvGgjZ3T8NI
    Oan9kCV4F5ps5xmQcp6+5hCkyIUbLi7Eu3RYjYEc1ArISurpU2AVRMq5p4VJq90+uh+1E3
    /K0mHzAnhbcT/X+wc2TmDYowoIdwODrdMh4VU6lmdtox4faZ9L1d1EsebrduZE7P7kQzFu
    Ldtupmp8MMS/uCsMS3v32yFnKZKCueL2YjHC9RLQbQy6lAZul1rGu4P7DuwQ
X-ME-Proxy: <xmx:wNASawEDfC2zRD3ElbwhSXC-EquYOjwaCzOzLWb8i1spNlipguwPLA>
    <xmx:wNASaxf_apbja7S4sIw7w_FK5EfGJ0pGxoFlgK7is8t1kRS0LcFEUw>
    <xmx:wNASa5pUihGiBtZj0oW50Ied3_Cp-hxSrTPNlJtMcQszOzphTkUDfA>
    <xmx:wNASayDgSpxw7ihRbfhxWcIPWs_1887J8AVvKkNGwNIeqKH7ARJUwA>
    <xmx:wtASa6kmiqi2tbGfH6nHeTx0xvKQRTIkns8XzMULqao0pYgsfNPUJ3tC>
Feedback-ID: i56a14606:Fastmail
Received: by mailuser.ams.internal (Postfix, from userid 501)
	id AA61F32A0099; Fri,  4 Dec 2026 09:39:58 -0500 (EST)
X-Mailer: MessagingEngine.com Webmail Interface
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-ThreadId: AjPFRoS68oYN
Date: Fri, 04 Dec 2026 15:39:38 +0100
From: "Arnd Bergmann" <arnd@arndb.de>
To: "Nick Desaulniers" <ndesaulniers@google.com>,
 "Arnd Bergmann" <arnd@kernel.org>
Cc: "Catalin Marinas" <catalin.marinas@arm.com>,
 "Will Deacon" <will@kernel.org>, "Nathan Chancellor" <nathan@kernel.org>,
 "Mark Rutland" <mark.rutland@arm.com>, "Bill Wendling" <morbo@google.com>,
 "Justin Stitt" <justinstitt@google.com>, "Mark Brown" <broonie@kernel.org>,
 "Kevin Brodsky" <kevin.brodsky@arm.com>,
 linux-arm-kernel@lists.infradead.org, llvm@lists.linux.dev
Message-Id: <727c25d5-753d-42ac-852d-d1ec5267f20f@app.fastmail.com>
In-Reply-To: <CAKwvOdmryn156ps9+kES_DrASVEdNcLJrCSBVRM6yTYjzBXcfA@mail.gmail.com>
References: <20261201090907.718820-1-arnd@kernel.org>
 <CAKwvOdmryn156ps9+kES_DrASVEdNcLJrCSBVRM6yTYjzBXcfA@mail.gmail.com>
Subject: Re: [PATCH] arm64: signal: reduce stack usage in rt_sigreturn
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261204_064018_973276_E3B9B042 
X-CRM114-Status: GOOD (  18.35  )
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
X-Spam-Status: No, score=-11.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, Dec 3, 2026, at 23:33, Nick Desaulniers wrote:
>
> Moving struct user_fpsimd_state fpsimd; in restore_sve_fpsimd_context
> below the if (fpsimd_only) return would let those two 528 B slots
> share stack space even when inlined.

Ah, good catch!

> $ make LLVM=3D1 ARCH=3Darm64 defconfig arch/arm64/kernel/signal.o
> $ llvm-objdump -dr --disassemble-symbols=3D__arm64_sys_rt_sigreturn
> arch/arm64/kernel/signal.o | grep sub | grep sp
>       20: d11303ff     sub sp, sp, #0x4c0
>
> ```
> diff --git a/arch/arm64/kernel/signal.c b/arch/arm64/kernel/signal.c
> index 6a06a4e352b1..916a8aa8bb64 100644
> --- a/arch/arm64/kernel/signal.c
> +++ b/arch/arm64/kernel/signal.c
> @@ -431,7 +431,6 @@ static int restore_sve_fpsimd_context(struct
> user_ctxs *user)
>  {
>         int err =3D 0;
>         unsigned int vl, vq;
> -       struct user_fpsimd_state fpsimd;
>         u16 user_vl, flags;
>         bool fpsimd_only;
>         bool sm;
> @@ -516,6 +515,7 @@ static int restore_sve_fpsimd_context(struct
> user_ctxs *user)
>         if (err)
>                 return -EFAULT;
>
> +       struct user_fpsimd_state fpsimd;
>         err =3D read_fpsimd_context(&fpsimd, user);
>         if (err)
>                 return err;

This looks like it is basically another copy of restore_fpsimd_context().
We could also avoid the duplication by just having one copy of
it and open-coding the rest:

--- a/arch/arm64/kernel/signal.c
+++ b/arch/arm64/kernel/signal.c
@@ -479,8 +479,13 @@ static noinline_for_stack int restore_sve_fpsimd_co=
ntext(struct user_ctxs *user)
        if (user_vl !=3D vl)
                return -EINVAL;
=20
-       if (fpsimd_only)
-               return restore_fpsimd_context(user);
+       if (fpsimd_only) {
+               clear_thread_flag(TIF_SVE);
+               current->thread.svcr &=3D ~SVCR_SM_MASK;
+               current->thread.fp_type =3D FP_STATE_FPSIMD;
+               goto restore_fpsimd;
+       }
+
=20
        vq =3D sve_vq_from_vl(vl);
=20
@@ -516,6 +521,7 @@ static noinline_for_stack int restore_sve_fpsimd_con=
text(struct user_ctxs *user)
        if (err)
                return -EFAULT;
=20
+restore_fpsimd:
        err =3D read_fpsimd_context(&fpsimd, user);
        if (err)
                return err;

> $ make LLVM=3D1 ARCH=3Darm64 defconfig arch/arm64/kernel/signal.o
> $ llvm-objdump -dr --disassemble-symbols=3D__arm64_sys_rt_sigreturn
> arch/arm64/kernel/signal.o | grep sub | grep sp
>       20: d10ac3ff     sub sp, sp, #0x2b0
>
> (scripts/checkstack.pl is _so broken_ at this point, I honestly think
> we should delete it. It is totally useless for looking at actual stack
> usage. It's also written in perl...)

That is probably a good idea, yes. I even forgot that it's still there
despite working on it originally with J=C3=B6rn.

     Arnd

