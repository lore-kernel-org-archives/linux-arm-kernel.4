Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 903F8606A338
	for <linux-arm-kernel@archiver.kernel.org>; Wed,  9 Dec 2026 16:32:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=acJheD6r;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aY1FurPh
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=p3m4N7tIWEQBjeMv0+PbAIf+kgshHOGZL2U/wUcyC6M=; b=acJheD6rzd33O6RTS1Qw7uDFmL
	Vsc8m4d93d/lA5dPDlGxa/2nvr6UsRC1YYfPWaU+yEq5QH4+npLJlnI2cbM1ljfgebqLqdYJE0azD
	WfIRmS1s7wbwmzSlEZ2DaZjVHy+/4Lr3Dv+gFDMOf4fph6LRcS5Y/rM7PE47bP170ERTBmrkguheJ
	6xdnY6C7ImDJisAIiBBjxoooLqHM/Je+vuPnieLPxi/iKPDv4UyX1obamgnsE3fKPD8gueB1rWtT4
	iHEvW6cl/9nE239uA+AkPhCeCt4siZ/ku0rbQs6xFq3Uh3Ai559ndEGqQVaREe+V0dQgePNDPI5Z0
	s8bgSpiw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbKb1-0000000Cdky-2wkJ;
	Wed, 09 Dec 2026 16:32:47 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbKb0-0000000Cdkh-1EQX
	for linux-arm-kernel@lists.infradead.org;
	Wed, 09 Dec 2026 16:32:46 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id CBB0440368;
	Wed,  9 Dec 2026 16:32:45 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0857E1F00936;
	Wed,  9 Dec 2026 16:32:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796833965;
	bh=p3m4N7tIWEQBjeMv0+PbAIf+kgshHOGZL2U/wUcyC6M=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=aY1FurPhPmNfTE/crK0GUZiqWaIF8cXdcNqIaNeaBZRC2223wJBvbEXkcDXStVdTv
	 aWWa+IPOFthTQNwoW2yRQk4pdSQfOY0vJfL6eSV/4Nc7NhI88V/CaRSMjCDjJ9xK0I
	 aUh4YE4wa34vkVH48Ap6AY2nIGb+19JXC+7uYzu9Tef+YRg6QfyAmtV3RkZL/aGyiN
	 UI8wOA6K58fMEWR3BGBfvPlLr9QHQE2FFER5jEafwpN51i4lHpkLWoGh4ziCVan8/E
	 OkcYWqYSj4K3dzm2VeHzkuuCo0HNARPD2mXvvh+l/zwYgt7G6y1HYfYCE0W1Z7UL4a
	 a9LbcS83qOYBQ==
Date: Wed, 9 Dec 2026 16:32:41 +0000
From: Lee Jones <lee@kernel.org>
To: Linus Walleij <linusw@kernel.org>
Cc: Ulf Hansson <ulfh@kernel.org>, Stephen Boyd <sboyd@kernel.org>,
	Brian Masney <bmasney+clk@redhat.com>,
	Jerome Brunet <jbrunet+clk@baylibre.com>, linux-clk@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org, mfd@lists.linux.dev
Subject: Re: [PATCH 0/6] Move DB8500 PRCMU clock policy into the clock
 subsystem
Message-ID: <20261209163241.GR12361@kernel.org>
References: <20261128-ux500-prcmu-clock-move-v1-0-77c49daad1d2@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261128-ux500-prcmu-clock-move-v1-0-77c49daad1d2@kernel.org>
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
X-Spam-Status: No, score=-6.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Sat, 28 Nov 2026, Linus Walleij wrote:

> The U8500 clocks will need some extended features going forward
> and I don't want to force Lee to review clock patches just
> because there is half a clock driver in the MFD PRCMU
> driver.
> 
> Move ARMSS rate selection and CLKOUT, peripheral, PLL and DSI clock
> register programming into the Ux500 clock drivers.
> 
> The MFD driver continues to own the shared register mapping,
> SoC PLL/SYSCLK firmware commands and mailbox synchronization.
> 
> Drop the unused partial-25% APE mode, which was emulated by
> changing clock dividers in MFD.
> 
> The final patch removes a bit of policy from the PRCMU
> driver, it will be managed by the clock subsystem.
> 
> An LLM helped with the mechanics in this patch series.
> 
> This series requires the following prerequisite patch:
> "mfd/regulator: db8500-prcmu: Remove EPOD regulators, v2"
> https://lore.kernel.org/mfd/20261127-ux500-epod-regulator-removal-v2-1-0ccab0f430fd@kernel.org/
> 
> ---
> Linus Walleij (6):
>       clk: ux500: Select ARMSS firmware operating points in the clock driver
>       clk: ux500: Move CLKOUT programming to the clock driver
>       mfd: db8500-prcmu: Drop unused partial APE clock divider mode
>       clk: ux500: Move PRCMU clock register handling out of MFD
>       clk: ux500: Separate the PRCMU DSI clock implementation
>       mfd: db8500-prcmu: Always submit an explicit APE OPP request

MFD patches look okay to me.

I guess you'll need clk Acks before it can be taken?

-- 
Lee Jones

