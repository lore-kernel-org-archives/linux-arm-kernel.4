Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8FEF1606A31C
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 30 Nov 2026 02:12:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=uKFTyM4Q;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aYghqT6Q
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=Ib2lTFi4LUSEevGjw/TS1u+yBADd1kSAdqk10rllzys=; b=uKFTyM4Q1rWl7MWMGQMrGLxSfh
	Bo7bBPoL0u4vXuQndKmcUQ1+aUYo1ggfQxDevTFIsC6K3StA/4MIx3t7jtgsLgcUCG10aLEyjgWQt
	p5x9XEzWGnpmeKb287QVTW9T52BSPGz1iy77IEjvo+csZ+i7Bqw7qTacWNloO+vGwI2PnY8daCkQt
	hW0cw5cR3K1C8jHKftwKJ0Hyjxq/Z4DoNZBM3s6nzyOhjm1hBDtO/miiRzUBmnhdkyW5U5JQKHMNp
	a627kUYzowsZYy5P/VUNZoxll5NO5iTmrqGeKxxd5fhxJg4whF52V3PHTlADPp9bE1OHcqiBJoLtl
	PFDf2uMw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXqrx-00000002vBe-3sMa;
	Mon, 30 Nov 2026 02:11:53 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXqrw-00000002vAI-3LDM
	for linux-arm-kernel@lists.infradead.org;
	Mon, 30 Nov 2026 02:11:52 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 8DF42444B7;
	Mon, 30 Nov 2026 02:11:52 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8C9ED1F008A0;
	Mon, 30 Nov 2026 02:11:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796004712;
	bh=Ib2lTFi4LUSEevGjw/TS1u+yBADd1kSAdqk10rllzys=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=aYghqT6QFLG2VOHGbf0JSDt3OnF6jC5YvAaEdn7e/oibQt0pPSfVOHbWKel2+csqM
	 IVjvoRoRwW6sYuMean6air9nZQEIi6/ieFWeSJVm9T3UdKzbnN+p+CUyR09S7Ilp2D
	 G0QDcvgj8fV9AypPbwAJjX9Vaq8vQEi7s9t5q4DgOR3CD+1NQDpoeBdnfZnVywXJAX
	 GrvfyzDpdja6DYF3vfqv5jtTZddGuGpGMHtgdzUOOgwmSuZDXT7YRfiRlrUoDe1YaD
	 k15tV2F5zaKqOnC0dmMcSaWSbaTckQFdlTqj9V+x08kAs5KQPdrGBetzz2Lx0q3Z/D
	 Sd3FQuFW0v/IQ==
Date: Mon, 30 Nov 2026 03:11:49 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Jiawen Liu <liu1298662399@gmail.com>
Cc: linux-clk@vger.kernel.org, Jerome Brunet <jbrunet+clk@baylibre.com>, 
	linux-arm-kernel@lists.infradead.org, Stephen Boyd <sboyd@kernel.org>, 
	Michal Simek <michal.simek@amd.com>, Brian Masney <bmasney+clk@redhat.com>
Subject: Re: [PATCH] clk: zynq: Check CPU_2X gate registration before
 enabling it
Message-ID: <20261130-crafty-alpaca-of-storm-ae052e@quoll>
References: <179598033627.2.16472253499057832801.pattern-ext-064.6@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <179598033627.2.16472253499057832801.pattern-ext-064.6@gmail.com>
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
> During early Zynq boot, of_clk_init() invokes zynq_clk_setup() for the
> enabled xlnx,ps7-clkc node. If CPU_2X gate registration fails, for
> example on allocation failure, clk_register_gate() returns an error
> pointer. clk_prepare_enable() passes it to clk_prepare(), which
> dereferences it before the driver's registration check can report the
> failure.
> 
> Check the CPU_2X registration result before enabling the gate. Keep
> the early enable for a valid gate and let the existing registration
> check report a failed gate before the clock provider is published.
> 
> Static control-flow review, an
> ARM multi_v7_defconfig build of drivers/clk/zynq/, git diff --check,
> and checkpatch.pl passed. Runtime and hardware reproduction were not
> performed.
> 
> Fixes: 3dccfecdb867 ("clk: zynq: Force CPU_2X clock to be ungated")
> Signed-off-by: Jiawen Liu <liu1298662399@gmail.com>
> ---
>  drivers/clk/zynq/clkc.c | 3 ++-
>  1 file changed, 2 insertions(+), 1 deletion(-)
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





