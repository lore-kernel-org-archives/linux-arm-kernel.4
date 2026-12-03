Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7661A606A32D
	for <linux-arm-kernel@archiver.kernel.org>; Thu,  3 Dec 2026 01:33:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=XpIWQzHm;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SsDpx0DQ
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:
	To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=3BNco6Qnyt4W/anFSVkM6M4KuD70BsN+mivmzavT2Ww=; b=XpIWQzHmntAENp
	kTDD4mME5D3sDPpF6nl1ZzBdvg/xBF0OJuRh3UfOH2hGoKozV3VtrVSXHV+K/Epev4w93TOvTJTXo
	AD4BYm3XOr+YJbUFOVd4ucqRr+MXjGSTjgZ5jIIh54kkpmPJ7GNbii/LArxHztrub1vQGcdOpBpnf
	X7bPrO1GawPN8ixjNZjEOW17jWiP0KlwRd3CzaQms4EXAlM4lbhxNV06fqoMYvsYkpKKQiAsusIui
	36sFs0dyXTf0+SAIg+dTP3VYMUDZ08XQaYL5KrpUJLibnpigYAAYuYVQa6BJR/6PgpiOyShtNqJnZ
	3YmTZ4tD2fIFdHU9z3LA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYvhH-0000000D88y-0apF;
	Thu, 03 Dec 2026 01:33:19 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYvhF-0000000D88h-3k5n;
	Thu, 03 Dec 2026 01:33:17 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 0185E60D4D;
	Thu,  3 Dec 2026 01:33:17 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 182381F000C1;
	Thu,  3 Dec 2026 01:33:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796261596;
	bh=3BNco6Qnyt4W/anFSVkM6M4KuD70BsN+mivmzavT2Ww=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=SsDpx0DQN8Hh15jUWp6HJXwYZxwGO/J0jJN49rDnawYxNM6zb+SsRoITOWFT6mhWh
	 OXQICs2WMfjqjRSVCPkWXL3/UjY+s1hwxcTcw7FlVAZPsDDMN8YeoKJdrCIjdnKRnW
	 EUoe/G5ngYJaXwFr1izPBpsxZuhpUI7vc0xrKmti67DwXaIuxgYQMZJImgUuyLsMIO
	 6k5UWxofSdFpWWmP9fLj0KNqGENgLp8NRs6hDQxPrFWQz/jKJiWFB3oDd1fBP8L1ZZ
	 Qv7zvAv4EroCOeAn2O5MNhTDR45FwzOZHmSN7LdeJie26Fv4WIauTvt+eIti9C7zZr
	 RCk+f7aS1jcCA==
From: "Masami Hiramatsu (Google)" <mhiramat@kernel.org>
To: Steven Rostedt <rostedt@goodmis.org>
Cc: song@kernel.org, linux-kernel@vger.kernel.org, linux-trace-kernel@vger.kernel.org, live-patching@vger.kernel.org, linux-arch@vger.kernel.org, linux-arm-kernel@lists.infradead.org, linuxppc-dev@lists.ozlabs.org, linux-riscv@lists.infradead.org, bpf@vger.kernel.org, mark.rutland@arm.com, peterz@infradead.org, tglx@kernel.org, frederic@kernel.org, paulmck@kernel.org, catalin.marinas@arm.com, will@kernel.org, maddy@linux.ibm.com, mpe@ellerman.id.au, npiggin@gmail.com, chleroy@kernel.org, pjw@kernel.org, palmer@dabbelt.com, aou@eecs.berkeley.edu, alex@ghiti.fr, ast@kernel.org, daniel@iogearbox.net, andrii@kernel.org, ojeda@kernel.org, kernel-team@meta.com
Subject: Re: [PATCH v3 00/22] Move notrace from inline to __always_inline
Date: Thu, 03 Dec 2026 10:33:09 +0900
Message-ID: <undine-1796261589185057774-8ff3144da289638c@undined.local>
X-Mailer: UndineD 0.1
In-Reply-To: <20261202121150.15e37fc8@gandalf.local.home>
References: <20261201042201.3199928-1-song@kernel.org> <undine-1796219381766788557-2cd50063816d16a4@undined.local> <20261202121150.15e37fc8@gandalf.local.home>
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
X-Spam-Status: No, score=-5.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, 2 Dec 2026 12:11:50 -0500, Steven Rostedt <rostedt@goodmis.org> wrote:
> On Wed, 02 Dec 2026 22:49:41 +0900
> "Masami Hiramatsu (Google)" <mhiramat@kernel.org> wrote:
> 
> > More importantly, there is a structural maintainability problem.
> > It is impossible to know in advance whether a `static inline` helper
> > function will actually be inlined or generated as standalone code.
> > Unlike `noinstr` on x86, there is no compile-time check tool
> > (such as objtool) detecting - across different architectures -
> > calls from a function marked `notrace` to a function that is
> > traceable.
> > 
> > So, I am opposed to making global semantic changes before such tools
> > are in place.
> 
> Could simply add a config to make all inline nops. If you really need
> something inlined, you use __always_inline.

As David mentioned, depends on the optimization level, normal
"static" functions can be inlined silently. Maybe what Song need is
a config option to set "-fno-inline". :( 

Thank you,

-- 
Masami Hiramatsu (Google) <mhiramat@kernel.org>

