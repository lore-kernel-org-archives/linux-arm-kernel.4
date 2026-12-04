Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C189E606A32C
	for <linux-arm-kernel@archiver.kernel.org>; Fri,  4 Dec 2026 15:43:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=nVW6tJ3p;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Jf2pWH9k
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:
	To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=Ju4RNZqBtpACv8P+jAiHJx+xECSlns6LMVoqOff0Ikc=; b=nVW6tJ3pgzDClk
	p/GAQYpOtRLsicb8u34JnS0hb0Wt4VrbtLsf+WvO7B/ibbzb0+hcd4nGcUOVgzj6IkUCOjqkaHlTt
	G8pEv7pKYoOU3oCNISrtoDbPKbgTKcBXg8rklBybMoFRXBjpu+tTLKxmp/CK9x0hfYBcvYOrtDo59
	zTmWkoBx6CKTuJkKmHgQ4tlNFIwzTonQTaoHSpaIBl935olsomftgPfhFG3W1E976efjGCQ/u2ko2
	UgoFQi9Iebtdl3ebTiCXvqp5Q2iohJYzUrv6EeWBc7Ztnq7KngSgzTI96YGC8DelByQvdKARRtqDY
	AyhmOw0H6c+vYDrvQEAQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZVR0-00000000o6e-3tji;
	Fri, 04 Dec 2026 15:42:54 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZVQB-00000000o3h-1HOa;
	Fri, 04 Dec 2026 15:42:32 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id A8D9140A13;
	Fri,  4 Dec 2026 15:42:02 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 427951F00897;
	Fri,  4 Dec 2026 15:41:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796398922;
	bh=Ju4RNZqBtpACv8P+jAiHJx+xECSlns6LMVoqOff0Ikc=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Jf2pWH9kNaoW0rVGOFBwu/oJwDiAsjusp/p45IUUQtIW8JmyUKP+KEoSkOcOQw0vZ
	 QH3jzU4DEA1A8rnxRmSFikhrOxXfXCbTGiN1CkqYc8RHw9S1TFfyahPCuWAU+4tZPz
	 dRWeFhQpeoPO3yTYjg7Z+3rFtLHiJHYy/gLNceW9MYJaxH/1QufhJH/lBrsALBJyv1
	 P73mKGKbVGjOWuTiODbyn8K5F0EipbBlL91H07nqmuMZkGRAg6JpPeNC5h+3TGBhVx
	 t0fy4BrMgHdW9nNlZf+JIGVuiZihyorMUZjLbN23qAg6eGlDP7a/qjA3nyGzLRhAtM
	 5M7wrI+m0XmLg==
From: "Masami Hiramatsu (Google)" <mhiramat@kernel.org>
To: Song Liu <song@kernel.org>
Cc: Steven Rostedt <rostedt@goodmis.org>, linux-kernel@vger.kernel.org, linux-trace-kernel@vger.kernel.org, live-patching@vger.kernel.org, linux-arch@vger.kernel.org, linux-arm-kernel@lists.infradead.org, linuxppc-dev@lists.ozlabs.org, linux-riscv@lists.infradead.org, bpf@vger.kernel.org, mark.rutland@arm.com, peterz@infradead.org, tglx@kernel.org, frederic@kernel.org, paulmck@kernel.org, catalin.marinas@arm.com, will@kernel.org, maddy@linux.ibm.com, mpe@ellerman.id.au, npiggin@gmail.com, chleroy@kernel.org, pjw@kernel.org, palmer@dabbelt.com, aou@eecs.berkeley.edu, alex@ghiti.fr, ast@kernel.org, daniel@iogearbox.net, andrii@kernel.org, ojeda@kernel.org, kernel-team@meta.com
Subject: Re: [PATCH v3 00/22] Move notrace from inline to __always_inline
Date: Sat, 05 Dec 2026 00:41:54 +0900
Message-ID: <undine-1796398914565982910-3410a3bada702b0f@undined.local>
X-Mailer: UndineD 0.1
In-Reply-To: <CAPhsuW5koAvvdkf7PYhos1FD3skOXUX0UMM4yeMBqwy+myWsKw@mail.gmail.com>
References: <20261201042201.3199928-1-song@kernel.org> <undine-1796219381766788557-2cd50063816d16a4@undined.local> <20261202121150.15e37fc8@gandalf.local.home> <undine-1796261589185057774-8ff3144da289638c@undined.local> <CAPhsuW44j91FSAmn99PD947Fh4EtpG3x0bH65jtxpd4aETMc8A@mail.gmail.com> <undine-1796351292985256604-4bff1b4983af2813@undined.local> <CAPhsuW5koAvvdkf7PYhos1FD3skOXUX0UMM4yeMBqwy+myWsKw@mail.gmail.com>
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

On Thu, 3 Dec 2026 20:44:17 -0800, Song Liu <song@kernel.org> wrote:
> Hi Masami,
> 
> On Thu, Dec 3, 2026 at 6:28 PM Masami Hiramatsu (Google)
> <mhiramat@kernel.org> wrote:
[...]
> > On the other hand, if notrace is removed from inline macro without static
> > verification, an un-inlined "inline" helper called from notrace or
> > ftrace pre-recursion paths has no such safeguard. That is why I believe
> > we need compile-time validation (similar to noinstr checks) before
> > changing inline globally.
> 
> However, it appears that we are using "inline" as "notrace", which
> seems wrong. IIUC, recursion avoidance is the requirement for the
> tracing subsystem, but "inline means notrace" applies to the whole
> kernel.
> 
> Shall we review all the "inline" uses in the tracing subsystem, and
> add "notrace" to functions that cannot be traced. Then, we can
> remove notrace from "inline". Would this work? AFAICT, we may
> or may not need a static analysis tool for this.

Yes, I think that approach should work. In any case, I believe it would
be better to introduce a post-build tool that performs static analysis.
Steve, what do you think?

Thank you,

-- 
Masami Hiramatsu (Google) <mhiramat@kernel.org>

