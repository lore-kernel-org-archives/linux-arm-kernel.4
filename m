Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CB143606BF6C
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 14 Dec 2026 09:08:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=uQFQRqHQ;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=H86KJo2s
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=SkCdbeAMRFpS7r252pHrj7w33lyUrnePdOvRJEtljPQ=; b=uQFQRqHQtYER+9lwbVO+rsXm99
	EdhHLJv8Cl5gHLa0q0PkheVbLBsqIcAnJSRBxYmNAhDzCYLdCcua/C0IqyFCJ65N9CVMCu8YCiYd5
	BTjclY5OKZ6Gtcu/jWwy57OZJ1n4WvZq5FcnYrAXYGaGrwMecFMShpTFgGsRdEkO8BT29ODgWyDGy
	dnx39xdKvTFFpTVu8H4y0yuh4cddAgg573dSRs3VR6x6cm9knNaIf+X+u1mYk9F4WVpinrX4AdIJL
	N9on3vYOUFyyumJc55fiQWKvWCOCVlMYO3UIoHQwdubH/UJGDCgxDmPZAzByLxu3Y4uLeFajNTTvh
	6xgecoqA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd22j-00000006oat-1xeB;
	Mon, 14 Dec 2026 09:08:25 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd22Q-00000006o11-0IVM
	for linux-arm-kernel@lists.infradead.org;
	Mon, 14 Dec 2026 09:08:06 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 56922442DB;
	Mon, 14 Dec 2026 09:08:01 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C55971F02812;
	Mon, 14 Dec 2026 09:08:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797239281;
	bh=SkCdbeAMRFpS7r252pHrj7w33lyUrnePdOvRJEtljPQ=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=H86KJo2sLe3pw/J37sNZ0hSyv+0V7glCz2H1pRpuNq+ljLB88sCVAAUDH0yxTq0VY
	 HaA/k1tT/H+H8ypihPL2YUlpTsvA+IcYnWhPgNRdTbCzKFip5krfJzV/LH1UR0diwx
	 6/BPDIH04cI029B0rlaA1wrMmQXRWc3s2EXZgY+3Tn+CXMTobEf994jS9JgFv2PykG
	 2GEFmGkEs6/2/b6kWagpWLBduOK+X+Ya6KQWccRnWV5seV3Hdu3xeYYl9qeCn4t1+p
	 e7+BHEZ4e38lZcR9V1ScUWblfEf4sWoZ0Bb/j9yUqfINuwggDo0tY+0kxndNIW0dg4
	 I6GMUUzpVtdHw==
Date: Mon, 14 Dec 2026 10:07:58 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Hao Jiang <haojiang@stu.pku.edu.cn>
Cc: Mark Brown <broonie@kernel.org>, linux-kernel@vger.kernel.org, 
	linux-arm-kernel@lists.infradead.org, Alain Volmat <alain.volmat@foss.st.com>, 
	Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>, linux-spi@vger.kernel.org, 
	linux-stm32@st-md-mailman.stormreply.com, Maxime Coquelin <mcoquelin.stm32@gmail.com>, 
	Alexandre Torgue <alexandre.torgue@foss.st.com>
Subject: Re: [PATCH] spi: stm32: disable the IRQ before releasing the DMA
 channels
Message-ID: <20261214-industrious-red-bear-9bbeef@quoll>
References: <20261212092855.2753230-1-haojiang@stu.pku.edu.cn>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <20261212092855.2753230-1-haojiang@stu.pku.edu.cn>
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


On Sat, 12 Dec 2026 17:28:55 +0800, Hao Jiang wrote:
> stm32_spi_remove() releases the DMA channels while the threaded interrupt
> handler registered by probe is still active: devm_request_threaded_irq() is
> only unwound by the devres release that runs after ->remove() returns. An
> interrupt that arrives between dma_release_channel(ctrl->dma_tx) and that
> release still reaches stm32h7_spi_irq_thread() -> stm32h7_spi_disable(), which
> calls dmaengine_terminate_async(spi->dma_tx) and dereferences the released
> struct dma_chan. On a provider that drops its per-channel resources or the
> channel object in device_free_chan_resources(), this is a slab-use-after-free.
> 
> Reproduced on Linux 7.4-rc6 built with CONFIG_KASAN=y: the threaded handler
> runs after dma_release_channel() has returned, with the IRQ still registered.
> 
> Stop the interrupt before the DMA channels are released: in
> stm32_spi_remove(), after spi_unregister_controller() has returned, after
> spi->cfg->disable() and the runtime PM calls, and immediately before the
> dma_release_channel() calls, disable the IRQ on spi->irq.  The disable is
> deliberately after spi_unregister_controller(): that call unregisters the
> child SPI devices, and their ->remove() callbacks may still perform SPI
> transfers which wait for completion from this threaded handler
> (spi_transfer_wait() waits up to len * 8 / speed_hz * 2 + 200 ms);
> disabling the IRQ earlier would make such transfers time out.  The DMA
> channels are still valid between spi_unregister_controller() and the
> first dma_release_channel(), so the handler can run safely there.  The
> handler stays registered with devm_request_threaded_irq(), so
> devres_release_all() still releases it after remove() returns;
> disable_irq() keeps stm32h7_spi_irq_thread() from being invoked while the
> DMA channels are going away and waits for a hardirq or threaded handler
> that is already running.  No explicit free_irq() is needed.
> 
> 
> Fixes: 6f486556abe3 ("spi: stm32: renaming of spi_master into spi_controller")
> Reported-by: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
> Signed-off-by: Hao Jiang <haojiang@stu.pku.edu.cn>
> ---
> Tested in QEMU on Linux 7.4-rc6 (CONFIG_KASAN=y, CONFIG_KASAN_INLINE unset,
> CONFIG_DEBUG_SHIRQ=y, SMP). The DMA channel and its provider are modelled
> by a test module because QEMU has no STM32 DMA controller; the spi-stm32
> driver itself is unmodified. Without the patch the KASAN report appears in
> 5/5 runs; with disable_irq() placed after spi_unregister_controller() and
> before the first dma_release_channel() the same test shows no KASAN report
> in 1/1 run and completes normally, while the remove() window is still
> widened and the fake interrupt is still raised every 150 ms inside it (the
> interrupts are discarded because the IRQ is disabled); the handler is still
> entered during remove before the disable point. Builds with zero new
> warnings and checkpatch.pl --no-tree --terse is clean. A reproducer is
> available privately on request.
> 
> 
> Default model, the freed per-channel resource is touched from the driver's
> threaded handler (the report function is the test DMA provider callback):
> 
> Frames marked [test_env] in the reports below are from the test helper
> module that models the missing hardware; they are not part of the driver
> under test.
> 
> [    9.920091] BUG: KASAN: slab-use-after-free in terminate_all+0x47/0x60 [test_env]
> [    9.920114] Write of size 4 at addr ffff88800beaca00 by task irq/26-spi_stm3/81
> [    9.920332]  stm32h7_spi_disable+0xc0/0x1a0 [spi_stm32]
> [    9.920360]  stm32h7_spi_irq_thread+0x1ae/0x430 [spi_stm32]
> [    9.920909]  dma_chan_put+0x196/0x210
> [    9.920924]  dma_release_channel+0x60/0x150
> [    9.920940]  stm32_spi_remove+0xdf/0x180 [spi_stm32]
> 
> When the provider frees the struct dma_chan itself, the report is in the
> driver:
> [   10.279893] BUG: KASAN: slab-use-after-free in stm32h7_spi_disable+0x95/0x1a0 [spi_stm32]
> [   10.279922] Read of size 8 at addr ffff888007d40840 by task irq/26-spi_stm3/81
> [   10.280134]  stm32h7_spi_disable+0x95/0x1a0 [spi_stm32]
> [   10.280161]  stm32h7_spi_irq_thread+0x1ae/0x430 [spi_stm32]
> 
>  drivers/spi/spi-stm32.c |    3 +++
>  1 file changed, 3 insertions(+)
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





