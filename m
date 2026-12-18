Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F197A606A332
	for <linux-arm-kernel@archiver.kernel.org>; Fri, 18 Dec 2026 17:14:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Yqx/93M0;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=ar6kjYSy
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=DbgEDj6jseqEARr6047TCUY3oExfEhB+Uk5Y0yOLm2E=; b=Yqx/93M0Xa5SRlaM8FnQBdA7S+
	/cQoP301xY1gohgHk8TqbTVlBEp009t6nds9DzD6s5bGiVyTbMmx3OOv0QltIudbrhplkSEscykX1
	TMN3RFFZTDQBSWhr3WCfzFKgulnFtdRrxs529mnAXnxcD5sJ8mT8x3tn7UouP2HcfD27zNop9ydhB
	yZ0O9TY/R8foNFUIHxW+CoOg0cD9BqHmqKyN+DZbcudm0fzYYmXdPCBF1gk+2HC4i4qTrExnZFIqa
	qCRXSxs2U5NQ/bf0fm+k+lWwZzf2jZJkGrl64zm8ZxiC0/FuJvMB1NVJGYKuDV0WLyl0XM+Rel7CP
	P+uI56Qw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xebXC-00000003FhY-1Upa;
	Fri, 18 Dec 2026 17:14:22 +0000
Received: from foss.arm.com ([217.140.110.172])
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xebXA-00000003FhB-03Ft
	for linux-arm-kernel@lists.infradead.org;
	Fri, 18 Dec 2026 17:14:21 +0000
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 7000F1476;
	Fri, 18 Dec 2026 09:14:14 -0800 (PST)
Received: from localhost (unknown [10.2.196.114])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id B30733F628;
	Fri, 18 Dec 2026 09:14:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1797614057; bh=Boy65iY8QQUnHZuhGz3tWQSASwg7VppJSI17ZBdiz7A=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:From;
	b=ar6kjYSyWCiPHe0HtHAaeksPLg/gnhDse3wQoCw6hpkkVE3qU2J8ZxykEhrR6rWDX
	 wdtCVMqUuSsp0aMF5kEWkoig0jsTolJ9WqSUHrb8UX7bq+pg32IvCtuVgILt0Tg4cs
	 A7yOcuhhGashbBt88+8CzPa02/Whr8iJvAiJo/20=
Date: Fri, 18 Dec 2026 17:14:14 +0000
From: Leo Yan <leo.yan@arm.com>
To: Mark Rutland <mark.rutland@arm.com>
Cc: Andrii Nakryiko <andrii@kernel.org>, bpf@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org, catalin.marinas@arm.com,
	will@kernel.org, linux-perf-users@vger.kernel.org,
	peterz@infradead.org, jolsa@kernel.org, rostedt@goodmis.org
Subject: Re: [PATCH bpf-next v4 1/3] arm64: perf: Don't report the caller
 twice in caller-regs callchains
Message-ID: <20261218171414.GN7232@e132581.arm.com>
References: <20261214202049.2647021-1-andrii@kernel.org>
 <20261214202049.2647021-2-andrii@kernel.org>
 <ayOyoVZ84G3a5rp-@J2N7QTR9R3.cambridge.arm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <ayOyoVZ84G3a5rp-@J2N7QTR9R3.cambridge.arm.com>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261218_091420_092894_17E94258 
X-CRM114-Status: GOOD (  13.28  )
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
X-Spam-Status: No, score=-7.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, Dec 17, 2026 at 10:00:01AM +0000, Mark Rutland wrote:

[...]
 
> > +static bool kernel_callchain_trace(void *data, unsigned long pc)
> > +{
> > +	struct kernel_callchain *kc = data;
> > +
> > +	if (kc->nr++ == 1 && pc == kc->leaf)
> > +		return true;
> > +	return callchain_trace(kc->entry, pc);
> > +}
> 
> NAK. This is bodging over a bodge.
> 
> Either we can make perf_arch_fetch_caller_regs() use __builtin_frame_address(1)
> for now, or we need to fix this properly and stop creating a synthetic pt_regs.

Just a small observation. In v1, __builtin_frame_address(1) was
proposed, but Will was concerned about the compiler perform the first
unwind step [1].

In commit c607ab4f916d ("arm64: stacktrace: don't trace
arch_stack_walk()"), I saw Mark noted that GCC developers had confirmed
that __builtin_frame_address(1) is safe on arm64.

Perhaps it would be worth revisiting the v1?

Thanks,
Leo

[1] https://lore.kernel.org/bpf/avxJjTWOp250aDYC@willie-the-truck/

