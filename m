Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A2D44606A334
	for <linux-arm-kernel@archiver.kernel.org>; Tue,  1 Dec 2026 16:54:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=s5+dHqWf;
	dkim=pass (1024-bit key, unprotected) header.d=goodmis.org header.i=@goodmis.org header.a=rsa-sha256 header.s=dkim1 header.b=JAAJnWSJ
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:References:In-Reply-To:Message-ID:Subject:Cc:To:
	From:Date:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=ZXqp9sNf2x4njRDrSiU4aN0j6KA1bCCIzKeJmTobHXA=; b=s5+dHqWfiBgN15
	ixh7k6QYJrx/AkjCyDklZVkv1K+BN2z1KFPwUfevfTn/CpWxTT9Hs1KQZCVOPQKmmUyZB44LeDHQY
	WsfNTiETiZp0sAFHXb/BSFixtus+U6Q2p8hKq4KMblijn4u+f5PjP4ni1PDd2hL5ZxVNgfzM1JMCE
	16k6UOX3qe3zWYi++e4DG6zgwRljZKmNzcR1fW1azraMpd0VxxEge3mxUo+KWN4QP7ooRTWp+W42J
	iwssGytvmC6kIPz1ae6hT5SF8K0R7yYm2/zLJ5LGIJk4MCYns23/rATitcwQ7Xpc+qApEx/RHlaTj
	41JMMaUawqVQ/wuPAllQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYOyY-00000008Orm-13Tw;
	Tue, 01 Dec 2026 14:36:58 +0000
Received: from smtprelay0015.hostedemail.com ([216.40.44.15] helo=relay.hostedemail.com)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYOyV-00000008OrA-3mTo;
	Tue, 01 Dec 2026 14:36:57 +0000
Received: from omf03.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay04.hostedemail.com (Postfix) with ESMTP id 6347C1A0D98;
	Tue,  1 Dec 2026 14:36:50 +0000 (UTC)
Received: from [HIDDEN] (Authenticated sender: rostedt@goodmis.org) by omf03.hostedemail.com (Postfix) with ESMTPA id 57B756000A;
	Tue,  1 Dec 2026 14:36:44 +0000 (UTC)
Date: Tue, 1 Dec 2026 09:36:42 -0500
From: Steven Rostedt <rostedt@goodmis.org>
To: Peter Zijlstra <peterz@infradead.org>
Cc: Song Liu <song@kernel.org>, linux-kernel@vger.kernel.org,
 linux-trace-kernel@vger.kernel.org, live-patching@vger.kernel.org,
 linux-arch@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
 linuxppc-dev@lists.ozlabs.org, linux-riscv@lists.infradead.org,
 bpf@vger.kernel.org, mhiramat@kernel.org, mark.rutland@arm.com,
 tglx@kernel.org, frederic@kernel.org, paulmck@kernel.org,
 catalin.marinas@arm.com, will@kernel.org, maddy@linux.ibm.com,
 mpe@ellerman.id.au, npiggin@gmail.com, chleroy@kernel.org, pjw@kernel.org,
 palmer@dabbelt.com, aou@eecs.berkeley.edu, alex@ghiti.fr, ast@kernel.org,
 daniel@iogearbox.net, andrii@kernel.org, ojeda@kernel.org,
 kernel-team@meta.com
Subject: Re: [PATCH v3 01/22] x86/paravirt: Mark native pv_ops helpers
 notrace
Message-ID: <20261201093642.57ab2300@gandalf.local.home>
In-Reply-To: <20261201074353.GB2883950@noisy.programming.kicks-ass.net>
References: <20261201042201.3199928-1-song@kernel.org>
	<20261201042201.3199928-2-song@kernel.org>
	<20261201074353.GB2883950@noisy.programming.kicks-ass.net>
X-Mailer: Claws Mail 3.20.0git84 (GTK+ 2.24.33; x86_64-pc-linux-gnu)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
X-Rspamd-Server: rspamout04
X-Rspamd-Queue-Id: 57B756000A
X-Stat-Signature: mgx3umkf1nrgddix9cboaanju3er4bfc
X-Spam-Status: No, score=-7.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,UNPARSEABLE_RELAY,USER_AGENT_SANE_2 autolearn=no
	autolearn_force=no version=4.0.1
X-Session-Marker: 726F737465647440676F6F646D69732E6F7267
X-Session-ID: U2FsdGVkX1/Xe4ggDKc0MEGE5DQpL6cn5NrBI9bZ1UQ=
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=goodmis.org; h=date:from:to:cc:subject:message-id:in-reply-to:references:mime-version:content-type:content-transfer-encoding; s=dkim1; bh=ZXqp9sNf2x4njRDrSiU4aN0j6KA1bCCIzKeJmTobHXA=; b=JAAJnWSJBrtEZjNpF9+VZlomvvVzOtYsQ+r0OKGVLsKYnMK5kMEsp/MrZyyo3K+/gZDH7NCDqAqvwwUlFNAzvsmBysWOu5/SRltS1VtV8egpk6Sg68Wk9rCwTijhxwKENn15kJcEeKrcaY2jxD8Wx9gZvXaz2QNVIHilNFsTS9Y=
X-HE-Tag: 1796135804-15097
X-HE-Meta: U2FsdGVkX19q3ScQl3wkURluAlNr7xzycvc2TiJKdmlng4ghv4NcoRoNMSEYCo6W2ELrnRs+BPe2P709ajuwAkv1xLSWwGii4qCsX3R4Tn81UkwiwAtQvgX5jJ5LySmT1Cf6JfRiOTbhsuvKCMuoBprChkXos3Du8DeSNjrL8pdk84Az86SrNRT6xryWd3qJfkw19KQDNxa7pnKmWaC6dns8DG6sDKEBu803Hk+jRejWaTYMbu5uFMRt/YhA5lxMVyy1EihOSlGFSDQ+ihqGVY2pFhN7TTl28QQetgYn2WCWISERjlu6aaloD/FJjezRTVunh//EQnbJmdA9fC3MoboyQo6lWgqJ7lI5rZjHjuICNw9kbtoWDQfxWuw9l4iU
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261201_063656_015571_D9C9CE70 
X-CRM114-Status: GOOD (  15.32  )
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

On Tue, 1 Dec 2026 08:43:53 +0100
Peter Zijlstra <peterz@infradead.org> wrote:

> On Mon, Nov 30, 2026 at 08:21:40PM -0800, Song Liu wrote:
> > The native implementations of several pv_ops are static inline functions
> > in headers. pv_ops stores their address, so with CONFIG_PARAVIRT_XXL the
> > compiler emits an out-of-line copy of each one, and pv_ops calls go to
> > that copy. Today these copies are not traced only because the inline
> > macro implies notrace.
> > 
> > Some callers of these helpers must not be traced:
> > restore_processor_state() is notrace and runs during resume,
> > __switch_to() is __notrace_funcgraph, and arch/x86/kernel/cpu/common.c
> > and arch/x86/kernel/tsc.c, which call several of them, are built
> > without -pg.
> > 
> > Mark these helpers notrace explicitly, like native_write_msr() and
> > native_write_msr_safe() already are, so they stay untraced if inline no
> > longer implies notrace. No functional change.  
> 
> I must say.. I hate this with a passion. This is unmaintainable garbage.

Can you elaborate more? What exactly do you hate? It's not much different
than the noinstr code. That is, basically everything that should be noinstr
should also be notrace. notrace may have a little bigger scope than noinstr
but not by much.

Note, if you really want something inlined, use "__always_inline" which
will never be traced. But "inline" itself is leaving it up to the compiler
to decide. Like noinstr, this means if you really do not want something
traced, you need to use __always_inline or explicitly state notrace.

-- Steve

