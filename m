Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4AA0A606A31C
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 30 Nov 2026 02:12:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=SPT4wn5w;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ihuj4GJf
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=eSPDGHYpFNwdmQ36Eq9PfVBtuUCaUFES9HKKrHdBePk=; b=SPT4wn5wBOWzWHHGhS5uaXnObG
	3ETed6JV3pAAip0+sdeZn68CIVsWHidMttZkWmdn9QA9QAEbE3+bB0hf6t2ueuqHktfuyIAZKNe43
	u4w15yYEJx25uTPUI1HsihRAHpQCROG17mBIrzE0QYQGtWS5FzhFcU4dFhLJP+8IBHevBmqbFEqEM
	6YA/eQPsKmj/nBnrsS8xLFJxmtdhfZaDB+45Ev+TeqwtYW/mjTdh6QtFXwh/N6iOI5Q5pz35c/bl5
	nKvbWSAwsTK1NXQJuT4FLVUZFjX+mqMuAtaB2qSeMzHfLO43bY9jJzmaHfOZasith7cMQkuJOWX4U
	ZzlOShtA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXqrx-00000002vBU-3Vpi;
	Mon, 30 Nov 2026 02:11:53 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXqrw-00000002vAF-2eyx
	for linux-arm-kernel@lists.infradead.org;
	Mon, 30 Nov 2026 02:11:52 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 1734E444EF;
	Mon, 30 Nov 2026 02:11:52 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 27D1E1F0089B;
	Mon, 30 Nov 2026 02:11:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796004712;
	bh=eSPDGHYpFNwdmQ36Eq9PfVBtuUCaUFES9HKKrHdBePk=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=ihuj4GJfywn0n9Jg3+48tdxBPDuh6twY4gTc2HaAT/1yfuXfBb+t3jezMaO0AiDEw
	 KlwaoMQc6+BO0VLiouF+EgABmLODbU/c9CGRnfwKICfyOhtWIKT5o81Ygfj+B5MhIz
	 qcOIfPYvmOn83hNyfH9PqQJFo7PKJNb6lN0RCHdwMKmti2q0GzUpyoONOkvAH6dqdd
	 KJk1O7Dl/kFytXOudajsnaojCfgOKqqt646YM85N6HyM76GbhKt5d8/wrhhfiP/c+n
	 FQJ+3oJGaDtGxqhGRhGJpAHBVO0h1628BcUknFYSmm5ua6/c4A5ErIvJ2cJ/l7Bnmy
	 3c5yhiVrPyGCQ==
Date: Mon, 30 Nov 2026 03:11:48 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Jiawen Liu <liu1298662399@gmail.com>
Cc: Sylwester Nawrocki <s.nawrocki@samsung.com>, linux-clk@vger.kernel.org, 
	Stephen Boyd <sboyd@kernel.org>, linux-arm-kernel@lists.infradead.org, 
	Jerome Brunet <jbrunet+clk@baylibre.com>, linux-samsung-soc@vger.kernel.org, 
	Chanwoo Choi <cw00.choi@samsung.com>, Brian Masney <bmasney+clk@redhat.com>, 
	Alim Akhtar <alim.akhtar@samsung.com>, Peter Griffin <peter.griffin@linaro.org>
Subject: Re: [PATCH] clk: samsung: exynos-arm64: Propagate CMU resume clock
 errors
Message-ID: <20261130-little-succinct-herring-73c2dc@quoll>
References: <179598033933.2.16274950563244133260.pattern-ext-106.14@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <179598033933.2.16274950563244133260.pattern-ext-106.14@gmail.com>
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
> When runtime PM resumes a suspended Exynos5433 audio CMU, enabling
> fout_aud_pll can return -ETIMEDOUT if the PLL fails to lock. The
> resume callback ignores the error and can restore registers without
> the required clock. It then reports success to runtime PM, allowing
> a later suspend to release a clock reference that resume never acquired.
> 
> Return the error from clk_prepare_enable() before enabling temporary
> parent clocks or restoring registers. The clock framework rolls back
> preparation if enable fails. On success, the callback keeps its clock
> reference until suspend.
> 
> Verification included static
> review of the clock and PM paths, ARM64 builds of the Exynos clock
> objects with and without CONFIG_PM_SLEEP, and the kernel patch style
> check. Runtime and hardware reproduction were not performed.
> 
> Fixes: 523d3de41f02 ("clk: samsung: exynos5433: Add support for runtime PM")
> Signed-off-by: Jiawen Liu <liu1298662399@gmail.com>
> ---
>  drivers/clk/samsung/clk-exynos-arm64.c | 6 ++++--
>  1 file changed, 4 insertions(+), 2 deletions(-)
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





