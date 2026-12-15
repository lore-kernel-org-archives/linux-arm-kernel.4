Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B9C33606A68C
	for <linux-arm-kernel@archiver.kernel.org>; Tue, 15 Dec 2026 18:49:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=NL0vk3hm;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=TXGFh4BG
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=Ta1+ULfpo6eSEsvLzdeHTRMjcIqk+UQWGi3TCTz+nhE=; b=NL0vk3hmLggDpG4h3M0AvwSNKD
	YyZVWt8bZsmY+64urirjY6dNFxCeKsYv4P/k9o+Qx7/GEFMswH3fOYOfAHT/s/sDF7JIkFeBVtaJN
	NLZ9x5LQAYtKGFjgkdnTPka9oH4cp/0sTg2pI9ri/mbJrmsFdl/D0oCbCbW7kx00SCCwHAh9IT51V
	oUEo9c1SREaysUhPgbsJ7o9J86HEXpK9dcQpHt2jphxlh92hFKPpmzzN0ljohADYrcq9y73h7ZzdO
	VGNboKshjO6SgzgYu8oHl/PvsH59tBgdztxG/UqN0s3IeaCGhpo45K5tCdwz7cGFmLLl4semWDN8A
	UchfraTQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdXaW-0000000BP24-1DGG;
	Tue, 15 Dec 2026 18:49:24 +0000
Received: from foss.arm.com ([217.140.110.172])
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdXaT-0000000BP1b-0xqt
	for linux-arm-kernel@lists.infradead.org;
	Tue, 15 Dec 2026 18:49:22 +0000
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 2046A497;
	Tue, 15 Dec 2026 10:49:17 -0800 (PST)
Received: from localhost (unknown [10.2.196.114])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id 61FA93F632;
	Tue, 15 Dec 2026 10:49:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1797360559; bh=h7VVH88maQkjBX/v2qxobuZ5nX2HbQXZElSfcLpdG2Y=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:From;
	b=TXGFh4BGmCcnOadUVlMRKZX8EuKNgY58NJaLeeL+RayPoj/ts56Ok4/N/Xghbp9zq
	 4qs7U6J8/CxzbwC5sMlt4IBWz481aNzoAZd5dgujNsqIVfHgleU5mSAIUFxbeR3PXP
	 QpaBegbMtoRKbM/4uu6ga0IOj2I2dd+kL1eAcFh0=
Date: Tue, 15 Dec 2026 18:49:17 +0000
From: Leo Yan <leo.yan@arm.com>
To: Puranjay Mohan <puranjay12@gmail.com>
Cc: James Clark <james.clark@linaro.org>, Will Deacon <will@kernel.org>,
	Mark Rutland <mark.rutland@arm.com>, Rob Herring <robh@kernel.org>,
	Anshuman Khandual <anshuman.khandual@arm.com>,
	Kunal Pathak <kupathak@meta.com>,
	Andrii Nakryiko <andrii@kernel.org>,
	linux-arm-kernel@lists.infradead.org,
	linux-perf-users@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH] perf: arm_brbe: Freeze on PMU overflow only when kernel
 branches are recorded
Message-ID: <20261215184917.GJ7232@e132581.arm.com>
References: <20261214143216.238361-1-puranjay@kernel.org>
 <20261215160228.GI7232@e132581.arm.com>
 <d1dcd1d6-bb27-411b-b451-724f545d5cde@linaro.org>
 <CANk7y0jf4LsnJuiUMDD8A8P_vyen+Dr4TUq8xZp0PahMHqHh0Q@mail.gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <CANk7y0jf4LsnJuiUMDD8A8P_vyen+Dr4TUq8xZp0PahMHqHh0Q@mail.gmail.com>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261215_104921_377710_0B3D4B06 
X-CRM114-Status: GOOD (  27.02  )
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
X-Spam-Status: No, score=-7.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, Dec 15, 2026 at 04:33:53PM +0000, Puranjay Mohan wrote:

> > I'm not sure if we can remove this unconditionally. It also makes the
> > results inconsistent because sometimes its set if someone else is
> > running a kernel event, and sometimes not, but with no transparency
> > about which version you are getting.
> >
> > Should we not have some kind of opt in option, which then causes other
> > incompatible events to be rejected?
> 
> That makes sense. Intel has something similar: it clears
> FREEZE_LBRS_ON_PMI in call-stack mode (to avoid LBR_TOS corruption
> rather than for consistency), and events with different LBR filters
> can't be scheduled together.
> 
> For v2 I can add an opt-in format bit that leaves FZP clear. Asking for
> it together with kernel branches would fail at event init, since the
> handler's own branches would then be recorded. An event with the bit
> would not be scheduled together with branch events without it, the same
> way as differing LBR filters on Intel, and a group mixing the two
> would be rejected at open. Without the bit nothing changes. Does that
> sound right?

My take is this patch effectively reduces the rejected samples for user
only recording. When both user and kernel branches are recorded on the
same CPU, this patch keeps FZP set as it is today. Would it be a
reasonable trade-off to avoid adding a new ABI?

Another reason is that CPUs with FEAT_EBEP could mitigate skid on CPUs
that support it, potentially reducing the mismatch cases.

> > >> With FZP clear, BRBE is no longer
> > >> already paused when the interrupt handler calls brbe_disable(), but the
> > >> ISB in the PMCR write that follows it still orders the pause before the
> > >> records are read, so only the comment needs updating.
> > >>
> > >> On a Neoverse V3AE system, with system-wide perf record -e br_retired:u
> > >> -j any,u --call-graph fp, llvm-profgen rejects 76% of the samples as
> > >> bogus traces with the freeze, and none without it.
> > >
> > > A side topic, could llvm-profgen also check the callers if the leaf
> > > doesn't match? This might help with kernel profiling, where FZP
> > > stays set.
> 
> I think walking the callers would recover the samples where the program
> made calls after the overflow, but not the ones where it returned from
> the function the branch stack ends in. Kunal can say more about the
> llvm-profgen side.

Yeah, walking the callers can't recover a frame that has already been
popped. Just curious if it is still recoverable for most cases.

Thanks,
Leo

