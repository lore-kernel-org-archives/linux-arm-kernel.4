Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7043A606A33B
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 14 Dec 2026 17:55:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Yn+5D2YW;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Hbwaasqe
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:
	Content-Transfer-Encoding:Content-Type:MIME-Version:References:Message-ID:
	Subject:Cc:To:From:Date:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=oze8eWGU0DNCAJvJUrlbjJwqwUsJgDjrjFynIOnDFkA=; b=Yn+5D2YW/2Y4zVS0tFjIqN2uyJ
	GNy57uq9LAIz2N2XtBUGB59RAtIR2rS4KRcsYZn68hBnzZwH1YcBnX4YXn4ty4E4vruM3Ma9htSqh
	dIIVwSRhsf48mYxSgcYHcI284cg1exurRimep7ZYFkcw4tgoF8cR9llSnVpxD08ADW+xalu9wogxx
	dlwYCDPLm2pNxUSaXhsDoGxv2BbVZakR/V8yltUlrOan8+bnTbknHpfY96RwooZ8CCr61xsL1BZJD
	JMEq+k2DBSE/P5rKy7aDpr/kluQ0jzm7Uau+2IETSQFtjg5aTtXzcxhhYuIC/nWTFlMqctQ2tKjpC
	Qa9VoHDQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdAGu-00000008RPf-29pg;
	Mon, 14 Dec 2026 17:55:36 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdAGt-00000008RPV-1ZK3
	for linux-arm-kernel@lists.infradead.org;
	Mon, 14 Dec 2026 17:55:35 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id CD8D161EEA;
	Mon, 14 Dec 2026 17:55:34 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1D95F1F00936;
	Mon, 14 Dec 2026 17:55:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797270934;
	bh=oze8eWGU0DNCAJvJUrlbjJwqwUsJgDjrjFynIOnDFkA=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=HbwaasqeTJI/KNgGQecbuBsz8CPP/aA+rdl0shVm1lwOtqCcyyyfJtT0UB051lkgt
	 3CbKTw3VynGTuy/n3V8X5IyXmKFNtnYYMRpxNZxXaSRO9PtnWpHm36+WM8ZuZBGXiU
	 NkQVFYf6ydJ9ruiDjATUpdRdh2xeiNc3YqWsHmSaYkcbiSKFTvBhxkfYGUsJ+Creu+
	 VuJfP8yQ3gf6SKib02i2ovOVfDhT7+hgFMTDDUGXeg3DoF2P034gayWLHHNGyWBjmG
	 Xn9f2HGTzbv7Lhh0UlvpmRh4GCtLupohJO4+cKI6KRO/341CXI76LcyEvVgUnLAF1g
	 TSBzAb8YhJkoQ==
Date: Mon, 14 Dec 2026 17:55:28 +0000
From: Will Deacon <will@kernel.org>
To: =?iso-8859-1?Q?Pierre-Cl=E9ment?= Tosi <ptosi@google.com>
Cc: Catalin Marinas <catalin.marinas@arm.com>,
	Mark Rutland <mark.rutland@arm.com>,
	Vincenzo Frascino <vincenzo.frascino@arm.com>,
	linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org,
	Peter Collingbourne <peter@pcc.me.uk>
Subject: Re: [PATCH 1/8] arm64: Clear PSTATE.TCO when enabling user MTE
Message-ID: <ayAtkODWAwkXwpq-@willie-the-truck>
References: <20261208-mte-better-tco-v1-0-58c53f87610a@google.com>
 <20261208-mte-better-tco-v1-1-58c53f87610a@google.com>
 <ax79WYTauqjMj790@willie-the-truck>
 <ax-tl7QWIEF_1otq@google.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <ax-tl7QWIEF_1otq@google.com>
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
X-Spam-Status: No, score=-12.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, Dec 14, 2026 at 09:51:13AM +0100, Pierre-Clément Tosi wrote:
> On Sun, Dec 13, 2026 at 08:17:29PM +0000, Will Deacon wrote:
> > > Reviewed-by: Catalin Marinas <catalin.marinas@arm.com>
> > 
> > Can you link to that review please? I can't find it in my inbox.
> 
> Sure, note that I have reworked the commit message as suggested:
> 
>   https://lore.kernel.org/linux-arm-kernel/avNjcKtuQkZW0_Sr@arm.com

Thanks!

Will

