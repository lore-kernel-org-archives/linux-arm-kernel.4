Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 181DB606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Tue,  8 Dec 2026 01:15:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=f9zQmg7a;
	dkim=pass (1024-bit key) header.d=goodmis.org header.i=@goodmis.org header.a=rsa-sha256 header.s=dkim1 header.b=Flhjmwh1
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:References:In-Reply-To:Message-ID:Subject:Cc:To:
	From:Date:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=jtgWlcO6gHTYTriwnFEkMFnOdwe8zuDpbeHKHWSLliY=; b=f9zQmg7a6/h0v1
	5+nv2W/yQDyleHFf5/g5cQ6rTZwTw/UU2rfviYijFIeq1EcbZNws9MkAqCooRlvMXKJgcrZuz2Q/7
	w5oMBsuHNLTlWDDwXjsloZKW5h1YF3IkcQV9rWqo/jgAQ9qw83PRlmJ+EB9ujOxsSZ+VHDAGPVBDm
	cuViGk0AGGlLXUYv+A4GV5nHDGjuXDcx07lklpCo1mJTk2C/F/P6pT+b8aWqCLulg91ZPe4OBLHby
	0CmiXnvozE3StHcgmbCKwDZZ8uLMHRBRfkyD5jh1YkCfYuiry1VXtmztbMsgtuWZGSMXtIPUA7VTl
	DRjonBGygbq+rocv5z5Q==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xajnw-00000007tvV-1L3w;
	Tue, 08 Dec 2026 01:15:41 +0000
Received: from smtprelay0013.hostedemail.com ([216.40.44.13] helo=relay.hostedemail.com)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xajnt-00000007tv5-0DoQ;
	Tue, 08 Dec 2026 01:15:38 +0000
Received: from omf20.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id 5244D120B11;
	Tue,  8 Dec 2026 01:15:31 +0000 (UTC)
Received: from [HIDDEN] (Authenticated sender: rostedt@goodmis.org) by omf20.hostedemail.com (Postfix) with ESMTPA id A13E820025;
	Tue,  8 Dec 2026 01:15:24 +0000 (UTC)
Date: Mon, 7 Dec 2026 20:15:21 -0500
From: Steven Rostedt <rostedt@goodmis.org>
To: "Masami Hiramatsu (Google)" <mhiramat@kernel.org>
Cc: song@kernel.org, linux-kernel@vger.kernel.org,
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
Subject: Re: [PATCH v3 00/22] Move notrace from inline to __always_inline
Message-ID: <20261207201521.7db95063@robin>
In-Reply-To: <undine-1796691122241716059-d89128f96377d57d@undined.local>
References: <20261201042201.3199928-1-song@kernel.org>
	<undine-1796219381766788557-2cd50063816d16a4@undined.local>
	<20261202121150.15e37fc8@gandalf.local.home>
	<undine-1796261589185057774-8ff3144da289638c@undined.local>
	<CAPhsuW44j91FSAmn99PD947Fh4EtpG3x0bH65jtxpd4aETMc8A@mail.gmail.com>
	<undine-1796351292985256604-4bff1b4983af2813@undined.local>
	<CAPhsuW5koAvvdkf7PYhos1FD3skOXUX0UMM4yeMBqwy+myWsKw@mail.gmail.com>
	<undine-1796398914565982910-3410a3bada702b0f@undined.local>
	<CAPhsuW6HLXijy2kkfmVeQwzfJ8KLc9h+VJ=TnqgEndMHiUmEQg@mail.gmail.com>
	<20261207150759.0c42485d@gandalf.local.home>
	<CAPhsuW4C2LuYhgx49xxc8simnX9tU8H_khE8c77rjEDQ5KEP0w@mail.gmail.com>
	<undine-1796691122241716059-d89128f96377d57d@undined.local>
X-Mailer: Claws Mail 4.4.0 (GTK 3.24.52; x86_64-redhat-linux-gnu)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
X-Rspamd-Server: rspamout05
X-Rspamd-Queue-Id: A13E820025
X-Stat-Signature: tbnswgaqyeu5oaranqgab3n9fp54ck8x
X-Spam-Status: No, score=-8.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,UNPARSEABLE_RELAY,USER_AGENT_SANE_2 autolearn=ham
	autolearn_force=no version=4.0.1
X-Session-Marker: 726F737465647440676F6F646D69732E6F7267
X-Session-ID: U2FsdGVkX1+wfrVGg3UrlcO1MF1hxxBusd9elSRLBcM=
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=goodmis.org; h=date:from:to:cc:subject:message-id:in-reply-to:references:mime-version:content-type:content-transfer-encoding; s=dkim1; bh=jtgWlcO6gHTYTriwnFEkMFnOdwe8zuDpbeHKHWSLliY=; b=Flhjmwh1WNL7mp/dpOWo22QVkLd5l387t7Pjd8jgwB2R/Ho4hddTYkJC84N/gssv20gwhKLR595mibf9GNgxwjk7Qk+jr0viC8CzedfDVJhLozekSBekYTYD2W9DXdtOSI5WTpQjCVoZCJCXBrwOFNOstnVtLNJ/XZYffAwsUp8=
X-HE-Tag: 1796692524-353732
X-HE-Meta: U2FsdGVkX19HBpSp1tGrcpip3U/tG7QzRiskHiHxPrqEOWatRlVctsuHWrr2Z6XgmALsmLonZbLSYfVvfdKdeaXs1YJK/sJ/2eYGIcqaWHF1pM9xJqCBoncYan/93Y2pLbTRWl9xx3aoET+8/mPgd1QDYIxrHox2GPPaIu//g3rHU6IcnoSj78s5BmoW60peyosjOaPMD6wUU1L9ElGl/9wbRvkkCIyl6nJVtdFd6y4E9GsB8+Jqtu6U1CKlYv6ZMsSgfvBxx4a00102Xcy40lm2vTGyOd6hZh8PxtJsAJQFkWPI8NegY7vBLgd/0ICMcv39B4F6ReueN7NWl0dKDdNU7AboDuoA
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261207_171537_341592_2769FDF5 
X-CRM114-Status: GOOD (  20.73  )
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
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, 08 Dec 2026 09:52:02 +0900
"Masami Hiramatsu (Google)" <mhiramat@kernel.org> wrote:

> Hi Song,
> 
> On Mon, 7 Dec 2026 14:56:45 -0800
> Song Liu <song@kernel.org> wrote:
> 
> > > You shouldn't need to look at the kernel/trace directory, as that's
> > > something that shouldn't be bothered with it.  
> > 
> > To confirm, we mostly need to look at ftrace.h and trace functions in
> > arch/*. Is this correct?  
> 
> Not only ftrace.h and arch/* trace functions: we also need to cover the
> inline helpers in non-tracing headers that are called from notrace code
> or before ftrace's recursion protection is acquired.
> 
> For example:
> - tracing_gen_ctx() / tracing_gen_ctx_flags() (used before
>   preempt_disable_notrace() and recursion checks) call
>   arch_local_save_flags() and arch_irqs_disabled_flags() in
>   arch/*/include/asm/irqflags.h.
> - trace_test_and_set_recursion() uses current / current_thread_info()
>   before setting current->trace_recursion.
> - is_kernel_text() (called via core_kernel_text() in MIPS
>   prepare_ftrace_return()) calls in_gate_area_no_mm().

Probably best to convert them all to __always_inline as they are
usually done in very hot paths anyway and this would be a performance
improvement.

> 
> > > Well, notrace shouldn't need to be part of __always_inline as an inlined
> > > function is never traced ;-)  
> > 
> > It appears to me that __always_inline doesn't guarantee there is no
> > out-of-line version of the function. There are multiple reasons for this:
> > 1. An __always_inline function can be called via a function pointer, for
> >    example, tcp6_gro_receive.
> > 2. An __always_inline function defined in .c file can be called from another
> >    file, for example, current_obj_cgroup.
> > 
> > Therefore, I think we still need notrace in __always_inline. 22/22 of v2 here
> > actually includes this change. WDYT?  
> 
> Agreed. If that happens, keeping notrace on __always_inline preserves the
> existing guarantee that those helpers stay untraced.

Sure, I have no qualms with adding notrace to __always_inline. Most of
the time it's a nop anyway.

-- Steve

