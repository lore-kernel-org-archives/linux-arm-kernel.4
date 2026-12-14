Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7C6A160A5BC3
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 14 Dec 2026 09:08:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=xyRAVgAc;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VmiqhxI8
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=lO3saGrSKt7PFyLVNfgfVPYJReCcJeRjp9qis1Eqbk0=; b=xyRAVgAcPXpUvsFbWbKmYbLBXK
	p9v82GWjdlmgl94vpOuLlJ3m51/Gp4k5HSEuazHeUGf7z+1QcxjM7G0dMEbXndbxJiyTTT6QWcLYW
	hX8dd5+SyaNn0qIXiBHL/bKypnrEfTbzjc8VKO4SFjLDXHEiWBBsLv/VCahrAgnkm3DUdWM7uoqbu
	wYd1Ao/KEuLo4kmpYiYYc8H0lqBUKoRL+SfmssYDm6piz6DQwYbzAHTpU+g/DbyLqAjiTfViOMyLt
	LwlSJjRLdTWOuLHJ2XI/VW/9eXooewcKyh3YrbIoCcGFLk9tBhEJSi9+SKBZrs3zOiCDVz4XBN1KS
	J1Kxlv/Q==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd22K-00000006npa-2K08;
	Mon, 14 Dec 2026 09:08:00 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd22D-00000006nkj-14yY
	for linux-arm-kernel@lists.infradead.org;
	Mon, 14 Dec 2026 09:07:53 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id C6C1A45283;
	Mon, 14 Dec 2026 09:07:52 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EA8131F01571;
	Mon, 14 Dec 2026 09:07:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797239272;
	bh=lO3saGrSKt7PFyLVNfgfVPYJReCcJeRjp9qis1Eqbk0=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=VmiqhxI8T/wRRgq5nZe9fNlaS5g8W4OeiMfwTWESQhBkQcYZRrxDPE8XGIvMNV3NP
	 TxwjxWvsMtOInTpMAHwbapU08lOkjw6x3uya95xkvDhc4Bbr7q0hmPmeTlS0f1qydP
	 P3wGwsWaJF9AkSJbTlhi9MBXdlaEvL6ANcswgXi/FOCNVsNYW/fpWDqYblAqpffymW
	 /ZrOsHY8aSIjhJN12DAEb7RL+F+EbJC8fQFzFLaPWLFcs7KvJe+wFIiJCQe1n2PQ5d
	 KS5bIsqYFyNWI0bMGHTYpVmYI8+QuFOBeQl/vdf8vGS3UM2ZWTyurg23IE2gi1fH1N
	 SvZR2xAikSR8g==
Date: Mon, 14 Dec 2026 10:07:49 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
Cc: linux-samsung-soc@vger.kernel.org, Lukasz Luba <lukasz.luba@arm.com>, 
	Alim Akhtar <alim.akhtar@samsung.com>, linux-kernel@vger.kernel.org, stable@vger.kernel.org, 
	linux-pm@vger.kernel.org, Peter Griffin <peter.griffin@linaro.org>, 
	linux-arm-kernel@lists.infradead.org
Subject: Re: [PATCH] memory: exynos5422-dmc: set up devfreq before requesting
 IRQs
Message-ID: <20261214-modest-ancient-echidna-ea6130@quoll>
References: <20261214082906.2496971-1-yuanfuxie@stu.pku.edu.cn>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <20261214082906.2496971-1-yuanfuxie@stu.pku.edu.cn>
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
X-Spam-Status: No, score=-17.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


On Mon, 14 Dec 2026 16:29:06 +0800, Yuanfu Xie wrote:
> In the interrupt mode enabled by the irqmode module parameter,
> exynos5_dmc_probe() registers dmc_irq_thread() with
> devm_request_threaded_irq() before devm_devfreq_add_device() assigns
> dmc->df, and probe neither masks DREX_INTENC_PPC nor clears
> DREX_FLAG_PPC first.  A DREX interrupt left pending by the bootloader
> or a kexec boot wakes the thread, which takes &dmc->df->lock on a
> NULL pointer and crashes.
> 
> Register the IRQs after the devfreq device has been set up.
> 
> Fixes: bbf918863e18 ("memory: samsung: exynos5422-dmc: Add support for interrupt from performance counters")
> Cc: stable@vger.kernel.org
> Signed-off-by: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
> ---
> 
> Compile-tested on x86_64 (v7.3 tree with PM_DEVFREQ enabled, gcc 11.4)
> in default and W=1 configurations; the patched object builds without
> warnings, and the patch applies cleanly to v7.4-rc6 (292ac9b693fa).
> Runtime testing on Exynos5422 hardware was not possible.  checkpatch
> --strict is clean.
> 
>  drivers/memory/samsung/exynos5422-dmc.c | 34 +++++++++++++------------
>  1 file changed, 18 insertions(+), 16 deletions(-)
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

It looks like you are doing the same approach as infamous last try from vulab.
To remind: some maintainers marked everything from vulab as spam. Lesson to
learn for you (my expectation was that you should NOT repeat known and obvious
mistakes, but clearly doing any homework before posting thousands of emails is
too much to ask).

Best regards,
Krzysztof





