Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5770C606A31C
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 30 Nov 2026 02:12:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=swR2b5Z4;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cOkMdy0W
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=npIUxjq1jUWwONZ2IWbIAM5DTw7cwqbCk+mqGoTy5Gw=; b=swR2b5Z4ePyLXQnQ89S9GbkBv/
	0Qk9o6yYahyPRVLMBmRl2ZnOvOGxhDT8cE4PeF8K0inRlfq9V8iwfMEkb8veCbNLkCuW6XC71KBg/
	tqba1rdwtFbftpjrzTDM3Erae9lvwvgVfBMeUN4mc7EHZCfFgPPyFGFoWrWYBb7RkaFyNuJ1xAe/R
	OieNv/2lriMZoH9EOjeqP+gtVA8ajLQpNvz6ap5NZwGkck2VnDJA7pn22OxttdgUwB6O0TN7joY5T
	65VZ3sYWJ9sMOtAp81WsCLtfmbBfeqoqhIIP0rW0fDXao7ptmajqJJri1RrC6EhMXJZJ/UyWLu9yb
	cTts5ziQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXqsh-00000002vUN-113K;
	Mon, 30 Nov 2026 02:12:39 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXqrw-00000002vAH-40qG
	for linux-arm-kernel@lists.infradead.org;
	Mon, 30 Nov 2026 02:11:53 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 8C8934442E;
	Mon, 30 Nov 2026 02:11:52 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 62F461F00919;
	Mon, 30 Nov 2026 02:11:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796004712;
	bh=npIUxjq1jUWwONZ2IWbIAM5DTw7cwqbCk+mqGoTy5Gw=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=cOkMdy0WgOHEa2q9Dtd0gTjYrbJ/s7AYJJ0VqL7Td1MwXO72jw5elPcZJ5zEin7Af
	 hx3N7bi/UrqNEMAlzvA8QvLfkCH8GfRY+9dPcJ3aCdECmUgwJ3o3oFY7Ne3AEOLppX
	 JSD6rB5EmNt0Uzb55D9vO86fJnsM3LjrMDUEOfnesm20+rH7NKtLSNGqoIrdL/pNBw
	 k8qfTO7E9lYDfLGIqM90GtbftGhkm0b3E9vtmkpCr9oDfTxGBMf1cTMjg70wbIPTyf
	 eP3aJts3f+TxPCo4tSlO//KEa8wlerLdFqJxI5M5sPeVVHpfxEx1CbvqWD/Br1HgaK
	 oH1UWJMivdNIw==
Date: Mon, 30 Nov 2026 03:11:49 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Jiawen Liu <liu1298662399@gmail.com>
Cc: Stephen Boyd <sboyd@kernel.org>, Abel Vesa <abelvesa@kernel.org>, 
	Frank Li <Frank.Li@nxp.com>, Sascha Hauer <s.hauer@pengutronix.de>, 
	Pengutronix Kernel Team <kernel@pengutronix.de>, Jerome Brunet <jbrunet+clk@baylibre.com>, 
	linux-clk@vger.kernel.org, Fabio Estevam <festevam@gmail.com>, 
	Brian Masney <bmasney+clk@redhat.com>, Peng Fan <peng.fan@nxp.com>, 
	linux-arm-kernel@lists.infradead.org, imx@lists.linux.dev
Subject: Re: [PATCH] clk: imx5: Check the IIM clock before reading the i.MX53
 revision
Message-ID: <20261130-screeching-unbiased-earthworm-d758d5@quoll>
References: <179598034195.2.4863762640537317638.pattern-ext-124.21@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <179598034195.2.4863762640537317638.pattern-ext-124.21@gmail.com>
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
> During i.MX53 device-tree boot, mx53_clocks_init() reads the silicon
> revision from the IIM after calling clk_prepare_enable(). The IIM gate
> registration can return an error pointer that clk_prepare() dereferences.
> If a valid clock fails to prepare or enable, the callback still reads
> the IIM without acquiring its clock and then attempts an unmatched
> disable and unprepare.
> 
> Use the existing registration diagnostic and skip the revision read
> when the IIM gate failed to register. Log prepare or enable failures,
> and read the revision and release the clock only after a successful
> acquisition. Continue USB and UART clock setup in all cases.
> 
> Verified the control flow by source
> inspection, cross-built clk-imx5.o with ARM imx_v6_v7_defconfig, and ran
> git diff --check and checkpatch. No runtime or hardware reproduction
> was performed.
> 
> Fixes: b8d4176fa59e ("ARM i.MX5: implement clocks using common clock framework")
> Signed-off-by: Jiawen Liu <liu1298662399@gmail.com>
> ---
>  drivers/clk/imx/clk-imx5.c | 15 ++++++++++++---
>  1 file changed, 12 insertions(+), 3 deletions(-)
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





