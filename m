Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B4302606A333
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 30 Nov 2026 02:12:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=z4mgeMHf;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ONhVwUEp
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=Oe42gaI5QGTfgbdVeMa4g0d5zxUPdWOmaHHBNx6ok1A=; b=z4mgeMHfbqa/oClR/D3trvc6Ku
	htGmhTk/fVeCVw6dg4nWw/Jrz2ePmz0JtfwHYusHaiOC/EkkPhAAig3xfDkDuOQxbROdQ5fHHV99T
	yjC6bwhUgXA7oPPns76kWjS+Rep+RDgEYwj813QSwbz5+YnzdLET/LUc4rRDmyzAs3j6AxxucfgaI
	kzfbBorNJRfs4UuSNypRao/3Ympx/nlP1f3kdlNE77gw373CH3pX45cUgDDBeBuvD1pV5pXGS6oyC
	6s4cJDJz3auczWMHoA3yJc8HewiOvr5N6HqdnDk7sZENhZaJkX6agi7r6O2nJLowqMSrjgnFIolG+
	UObU+QMQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXqsh-00000002vUf-1Q3t;
	Mon, 30 Nov 2026 02:12:39 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXqrx-00000002vAY-1GGz
	for linux-arm-kernel@lists.infradead.org;
	Mon, 30 Nov 2026 02:11:53 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id BA48461934;
	Mon, 30 Nov 2026 02:11:52 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7CD021F000C1;
	Mon, 30 Nov 2026 02:11:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796004712;
	bh=Oe42gaI5QGTfgbdVeMa4g0d5zxUPdWOmaHHBNx6ok1A=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=ONhVwUEpVzt1ym+FKsTCTrtZn/cYu2zYb8n3b44FLRP0W+q72F4OivIC9qIDPSTaO
	 aOAgLPjpi+cir00Fn5xyqhjNTuNYdBvHkIU2YAaMV377xq0RIAvadAJGO/TWCc1vIA
	 dacuzn33pCR7ffJCoZRg7jXP8RZ8MZw9Ne14S5qe4b/PKvDCY7yb+FyBFM3nKAJbyj
	 EI+d6gHR3HTjVtJyli2goloK2QBbSIR3migZ8tKu9K32tjuYOFx57U3LEfv4A3jZN9
	 qXe857DBKPSm7coZ0fibJ0KWMWGdayR3ywUkUo7jdoQhpI6pmv/Vg3GwpWtiszuj7q
	 /+Yur19bR1TVw==
Date: Mon, 30 Nov 2026 03:11:49 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Jiawen Liu <liu1298662399@gmail.com>
Cc: Abel Vesa <abelvesa@kernel.org>, 
	Jerome Brunet <jbrunet+clk@baylibre.com>, Brian Masney <bmasney+clk@redhat.com>, 
	Sascha Hauer <s.hauer@pengutronix.de>, Pengutronix Kernel Team <kernel@pengutronix.de>, 
	Stephen Boyd <sboyd@kernel.org>, linux-clk@vger.kernel.org, Fabio Estevam <festevam@gmail.com>, 
	linux-arm-kernel@lists.infradead.org, Frank Li <Frank.Li@nxp.com>, imx@lists.linux.dev, 
	Peng Fan <peng.fan@nxp.com>
Subject: Re: [PATCH] clk: imx: Drop unnecessary i.MX50 IIM clock toggling
Message-ID: <20261130-positive-complex-kraken-3f195f@quoll>
References: <179598034157.2.12985192856369003609.pattern-ext-123.20@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <179598034157.2.12985192856369003609.pattern-ext-123.20@gmail.com>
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
> During early boot, mx50_clocks_init() prepares and enables the IIM gate
> to print a fixed silicon revision. If IIM gate registration fails,
> imx_check_clocks() logs the error and initialization continues.
> clk_prepare() then dereferences the error pointer. If preparation of a
> valid gate fails, clk_disable_unprepare() still runs and can warn about
> missing enable and prepare references.
> 
> Drop both IIM clock calls. The revision helper only prints its
> arguments, so it can log the fixed revision without the IIM clock.
> 
> Verified by source and diff review,
> checkpatch, and an ARM imx_v6_v7_defconfig build of clk-imx5.o.
> Runtime or hardware reproduction was not performed.
> 
> Fixes: 7a9cc1ad213d ("ARM: imx: add clocking support code for the IMX50 SoC")
> Signed-off-by: Jiawen Liu <liu1298662399@gmail.com>
> ---
>  drivers/clk/imx/clk-imx5.c | 2 --
>  1 file changed, 2 deletions(-)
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





