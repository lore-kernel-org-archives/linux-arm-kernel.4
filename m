Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 78043606A32D
	for <linux-arm-kernel@archiver.kernel.org>; Fri, 18 Dec 2026 10:47:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=do+hnQKs;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=b5INbmwi
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=LECfFv8me8cYzEbZPe1gN3oNDFX0Yb1ILzS6DWNX3wc=; b=do+hnQKsu4SkfNACFsiR2a5XMK
	pEtZk0dnjTvAQEaBfKBaor8sssau4v9/xUCdHFLvzjD2JQ5WUS81ngg+9TiAOkfDrPi61wnKiUT3h
	IcbBlvq9RcFq15hudDfWHtGNQ+gbleDhUZfMp3VdednWRbgufC9OV+twUTom5b1H3N+4r3/df0Y+n
	6xI2ncsN6ZHa52zQQwU66EdnNVslyjlU8Ik3XrWe4GxhXJzY1yIAtOPGGiczVS07zaBvbHlxhfeNG
	MvZbLgP/Nb/pV1GDL8aitoD8PNXywSXPOJ8Avup7jIJ3uTHtHpWmvYPq+ygPmjE1qGjZCs7r0qAyg
	V7zH0DOA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeVUF-000000024pR-2qAI;
	Fri, 18 Dec 2026 10:46:55 +0000
Received: from foss.arm.com ([217.140.110.172])
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeVUC-000000024oh-0vIc
	for linux-arm-kernel@lists.infradead.org;
	Fri, 18 Dec 2026 10:46:54 +0000
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 3767C143D;
	Fri, 18 Dec 2026 02:46:48 -0800 (PST)
Received: from localhost (unknown [10.2.196.114])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id 79D673F86F;
	Fri, 18 Dec 2026 02:46:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1797590810; bh=igKKGoNeOMcC7MbcjB2ytSyyA+6yPgj4/sOxhj4HUgw=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:From;
	b=b5INbmwiyr5r3LOZsqx7tht9vuFAd7bxx8HDBUAIiXhJOBhjykE6z6Wd+jLAgUlqI
	 Bc2ntsI6D37ajrB4RIP4xGyiYfb5RPQDDtetjYutIl7C8y9/LSEkGX092oAuAf1iQV
	 auFzXjsGl6J6IAGPo9/qG8hF+WtfLBxxZIcL4QQc=
Date: Fri, 18 Dec 2026 10:46:48 +0000
From: Leo Yan <leo.yan@arm.com>
To: James Clark <james.clark@linaro.org>
Cc: Puranjay Mohan <puranjay12@gmail.com>, Will Deacon <will@kernel.org>,
	Mark Rutland <mark.rutland@arm.com>, Rob Herring <robh@kernel.org>,
	Anshuman Khandual <anshuman.khandual@arm.com>,
	Kunal Pathak <kupathak@meta.com>,
	Andrii Nakryiko <andrii@kernel.org>,
	linux-arm-kernel@lists.infradead.org,
	linux-perf-users@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH] perf: arm_brbe: Freeze on PMU overflow only when kernel
 branches are recorded
Message-ID: <20261218104648.GM7232@e132581.arm.com>
References: <20261214143216.238361-1-puranjay@kernel.org>
 <20261215160228.GI7232@e132581.arm.com>
 <d1dcd1d6-bb27-411b-b451-724f545d5cde@linaro.org>
 <CANk7y0jf4LsnJuiUMDD8A8P_vyen+Dr4TUq8xZp0PahMHqHh0Q@mail.gmail.com>
 <20261215184917.GJ7232@e132581.arm.com>
 <22c51e28-9ed4-4465-9afb-09f1918148e7@linaro.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <22c51e28-9ed4-4465-9afb-09f1918148e7@linaro.org>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261218_024652_378560_F633651A 
X-CRM114-Status: GOOD (  21.78  )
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

On Wed, Dec 16, 2026 at 10:26:38AM +0000, James Clark wrote:

[...]

> > > For v2 I can add an opt-in format bit that leaves FZP clear. Asking for
> > > it together with kernel branches would fail at event init, since the
> > > handler's own branches would then be recorded. An event with the bit
> > > would not be scheduled together with branch events without it, the same
> > > way as differing LBR filters on Intel, and a group mixing the two
> > > would be rejected at open. Without the bit nothing changes. Does that
> > > sound right?
> > 
> > My take is this patch effectively reduces the rejected samples for user
> 
> Only for this specific use case though.
> 
> > only recording. When both user and kernel branches are recorded on the
> > same CPU, this patch keeps FZP set as it is today. Would it be a
> > reasonable trade-off to avoid adding a new ABI?
> > 
> > Another reason is that CPUs with FEAT_EBEP could mitigate skid on CPUs
> > that support it, potentially reducing the mismatch cases.
> > 
> 
> It's hard to tell. I'm 50/50 whether it makes sense to make this change or
> add a new flag.

The PMU driver leaves PMCR_EL0.FZO clear, so counting can continue
after overflow. When BRBE records only userspace branches on a CPU,
the kernel is a prohibited region for BRBE. With both FZO and FZP
clear, user-only counting and branch recording can continue up to
IRQ entry from EL0, consistent with the sampled IP and FP callchain.

I'd also consider whether llvm-profgen could safely recover rejected
samples by checking callers. We'd need similar support for kernel
profiling anyway, and it might help us avoid adding a new ABI.

I lean to this patch, but I'll leave the call to the maintainers.

Thanks,
Leo

