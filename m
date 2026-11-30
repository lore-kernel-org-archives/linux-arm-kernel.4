Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 27A77606A33B
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 30 Nov 2026 02:12:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=2FLhNJe1;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Nkzk2jez
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=kWMknUWfl1plmf6q31/O/DY0f0jatTQSS5eoMrBBw1E=; b=2FLhNJe113pF7oI3g6ya3cU9hm
	kaTimQRkTxXjGTDlVX2HUI0sDxVeMaK/3nKOhUl1gpJJOZeT4Vw4RUn1CTCxnyoSMWV3eEzy8NuYt
	mrdLPl9hA/twEbTupP0qSlaUCoJsWfRQybD5Igb0aAoS6wAHZQVyqmjZGm46B+46nhPhFodbiIpVz
	D/wZP6R2rTI5EQKpgOuzW23EmcT29Yk4zYjA5x44oX1YZeUl4wSggKGduuEO2nBfLYh09v9R72Iwa
	rVx9/p6m2QhpO+ocuQsY7HRsF5/GiD8Gnp4VWp8G5NJiPfxMm8hwI1H4qWnDqiuhb6F7U8S+Gu/Qy
	NYgzNR9w==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXqsh-00000002vU6-081d;
	Mon, 30 Nov 2026 02:12:39 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXqrx-00000002vAQ-02Wi;
	Mon, 30 Nov 2026 02:11:53 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id C17724494E;
	Mon, 30 Nov 2026 02:11:52 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BC6B81F00924;
	Mon, 30 Nov 2026 02:11:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796004712;
	bh=kWMknUWfl1plmf6q31/O/DY0f0jatTQSS5eoMrBBw1E=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=Nkzk2jezQRyjziLp9cOmDQCq1JiFt01OCZR9sW7g0joQiR0fC+pqYCmX71ypCJTwa
	 snhpi8QzRXD2ubbmBe0GB16EfwBJYy8GA/D4m8HhbADdqhJHk33EcmGxFt0GvwY7RR
	 H2FSeOC1CSISTksuNe68Rose0d9386jETWiLsxxgapU8o50s5L7P0iCsbZli5qFAKF
	 hTN9Dt6Xu0xvNef1ZA2yUhiSEcoLvlASMk0soLpIvSZvuMvITyPqr8D8bJLO8PQUHL
	 F5FqIzei1T4hz0MR/BxUniETd/ypchJbbVCpSSkOUlovJmn/V7yl9cIkQ3Je1rVl1F
	 Bjh7mGyNuaRTw==
Date: Mon, 30 Nov 2026 03:11:49 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Jiawen Liu <liu1298662399@gmail.com>
Cc: Andreas =?utf-8?Q?F=C3=A4rber?= <afaerber@suse.de>, 
	Manivannan Sadhasivam <mani@kernel.org>, linux-arm-kernel@lists.infradead.org, 
	Frank Li <Frank.Li@kernel.org>, linux-actions@lists.infradead.org, dmaengine@vger.kernel.org, 
	Vinod Koul <vkoul@kernel.org>
Subject: Re: [PATCH] dmaengine: owl-dma: Handle clock enable failure in probe
Message-ID: <20261130-purple-woodlouse-of-freedom-cbecca@quoll>
References: <179598034012.2.15395740333230434940.pattern-ext-109.16@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <179598034012.2.15395740333230434940.pattern-ext-109.16@gmail.com>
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
X-Spam-Status: No, score=-15.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


On Sun, 29 Nov 2026 19:25:33 +0000, Jiawen Liu wrote:
> On S900, with firmware device links disabled, the CMU driver can unbind
> after owl_dma_probe() gets the DMA clock and before it prepares it. The
> clock framework can then return -ENXIO when preparing the retained clock.
> 
> Ignoring that error can expose DMA channels without the required clock.
> A later registration failure or device removal can also attempt an
> unmatched clock disable and unprepare, which can trigger clock warnings.
> 
> Check clk_prepare_enable() and return its error after freeing the
> descriptor pool. Keep clock teardown on the registration error paths,
> where clock setup has succeeded.
> 
> Verification covered
> the probe and remove paths by source inspection, git diff --check,
> checkpatch, and an arm64 defconfig build of drivers/dma/owl-dma.o with
> CONFIG_OWL_DMA=y. Runtime and hardware reproduction were not performed.
> 
> Fixes: 47e20577c24d ("dmaengine: Add Actions Semi Owl family S900 DMA driver")
> Signed-off-by: Jiawen Liu <liu1298662399@gmail.com>
> ---
>  drivers/dma/owl-dma.c | 9 ++++++---
>  1 file changed, 6 insertions(+), 3 deletions(-)
> 

You sent multiple independent patches, to multiple independent
subsystems. The amount of these patches clearly suggest this was
AI generated and most likely not tested.

More importantly, you sent all this work without properly organizing
relevant patches into patchsets. This makes reviewing difficult
and might cause multiple reviewers to address the same issue.
Replying to the entire set is impossible and requires handling each
patch independently, instead of applying or discarding the set.
Maintainers also won't see the bigger picture of your work. Quite
worrying.

Please read kernel documentation BEFORE posting more work. It will
explain you how to identify subsystems, how to organize your work per
subsystem (so a patchset grouping multiple patches with a short cover
letter), how to document the issue discovery method and what was
or was not tested.

Best regards,
Krzysztof





