Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0A2DB60846CB
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 14 Dec 2026 09:08:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=BVYpYc4n;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JjHpC2oo
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=88wN70Iljdk11qgMYmtN6u9bw9HEyFmAa2V0Nti6VOE=; b=BVYpYc4nL7tjDqmfI4+kbUi/6H
	gvGhB32YXYH2jgl/jHumN/8MJyz7YAxyXohnPmP8UI9Wj2xzWkxdWek+gXBtD2d0JV9pTDKxFQeNT
	q48IjM7CBAMs04J3AppjWBQ9acPTy/pIdi2R7Pym1TybxQB7aSIMeZqReAZCMVXBl6rUbOiB/ccEI
	03hN7SC5kZcCR0jWfltfl6gMU86ev3Vg+jcKe8ZnLGXYp807bYzIR8rrVVazvJkp47R5ejxyvNX2Q
	Q4/UFc6fieykkdPbvqz+Z7qQuDx1vok9Z2vxxYubMnjt040qEc1sfiTa4aeujXqOFa2CXHQsVHImV
	cSZxoJIA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd22h-00000006oXF-2Mos;
	Mon, 14 Dec 2026 09:08:23 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd22N-00000006nuo-2xZg
	for linux-arm-kernel@lists.infradead.org;
	Mon, 14 Dec 2026 09:08:03 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id D407661F46;
	Mon, 14 Dec 2026 09:08:02 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CFB0C1F02830;
	Mon, 14 Dec 2026 09:08:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797239282;
	bh=88wN70Iljdk11qgMYmtN6u9bw9HEyFmAa2V0Nti6VOE=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=JjHpC2ooCxf+6CuxClQuD/NXDMXYU2z/leRzdU08cYWkQblmJ78wCrPvwaXaDViJ/
	 VIpBoN2AtcYp+iJj57FxAZ1htzLSo8aLxTKH1orsyQmXaLJy2/s31KzyJVcWS5DKWe
	 FmgJqkXtie2IJGEThEtYX+7mz7Wkwshl72xQJTk/Z8JvbAQk6lEhDY9FM/Pk1Kk9d+
	 WNdwoDalBKNKN4ItfRMfr1AVR7WAfZKWaEpZ0rbv2aEGEGPFnP45/FsWO5Ca3skG3y
	 dlnG4Hjz1bTHXIxwtFfcpn4+twae72iA79f+9t1eNkm6285QZ4pL6rOY7f6NUIAlzJ
	 3RDgO3nHYOtHw==
Date: Mon, 14 Dec 2026 10:07:59 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Hao Jiang <haojiang@stu.pku.edu.cn>
Cc: linux-media@vger.kernel.org, 
	Mauro Carvalho Chehab <mchehab@kernel.org>, Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>, 
	Alim Akhtar <alim.akhtar@samsung.com>, Peter Griffin <peter.griffin@linaro.org>, 
	linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
	linux-samsung-soc@vger.kernel.org
Subject: Re: [PATCH] media: exynos-gsc: disable the IRQ before releasing
 m2m_dev
Message-ID: <20261214-polite-festive-turaco-c3147a@quoll>
References: <20261212092627.2751926-1-haojiang@stu.pku.edu.cn>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <20261212092627.2751926-1-haojiang@stu.pku.edu.cn>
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


On Sat, 12 Dec 2026 17:26:27 +0800, Hao Jiang wrote:
> gsc_remove() releases the m2m device before the IRQ handler is gone.  Its
> first statement is gsc_unregister_m2m_device(), which ends in
> v4l2_m2m_release() freeing the struct v4l2_m2m_dev allocated by
> v4l2_m2m_init() in gsc_probe().  The handler registered there with
> devm_request_irq() is only released after gsc_remove() returns, when the
> driver core runs devres_release_all().  An interrupt arriving in that window
> runs gsc_irq_handler(); with ST_M2M_PEND set by gsc_m2m_device_run() it calls
> v4l2_m2m_get_curr_priv(), which takes m2m_dev->job_spinlock on the freed
> object.  The window is reachable while a stream is running and the device is
> unbound or the module is removed.
> 
> A KASAN report for this path is included below; the freed object is the
> v4l2_m2m_dev and the freeing stack is gsc_unregister_m2m_device() <-
> gsc_remove().
> 
> Stop the handler at the top of gsc_remove(): disable the IRQ before
> gsc_unregister_m2m_device().  The driver keeps using devm_request_irq(), so
> the action is still released by devres_release_all() after gsc_remove()
> returns.  disable_irq() keeps gsc_irq_handler() from being invoked in the
> meantime and, when it actually disables the line, waits for a handler that
> is already running (it calls synchronize_irq() internally), so no separate
> synchronize_irq() call is needed.  The m2m device can then no longer be used
> by the handler after v4l2_m2m_release() frees it, and no explicit free_irq()
> is needed.  The rest of the teardown order is unchanged.
> 
> Fixes: 5d71833804a1 ("[media] gscaler: Add m2m functionality for the G-Scaler driver")
> Reported-by: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
> Signed-off-by: Hao Jiang <haojiang@stu.pku.edu.cn>
> ---
> Tested in QEMU on 7.4.0-rc6 (CONFIG_KASAN=y, CONFIG_DEBUG_SHIRQ=y,
> CONFIG_DEBUG_LOCK_ALLOC=y).  The unpatched kernel reports the use-after-free
> on every run (3/3); with this version applied the same test produces no
> report (1/1), while the removal window was still widened with a kretprobe
> and a fake interrupt was still injected into it; the IRQ is disabled, so
> gsc_irq_handler() does not run.
> 
> A reproducer is available privately on request.
> 
> [   11.298277] BUG: KASAN: slab-use-after-free in _raw_spin_lock_irqsave+0x3b/0x60
> [   11.298298] Read of size 1 at addr ffff88800bf04a30 by task sh/106
> [   11.298322] CPU: 0 UID: 0 PID: 106 Comm: sh Tainted: G           O        7.4.0-rc6 #2 PREEMPT(lazy)
> [   11.298354] Call Trace:
> [   11.298360]  <IRQ>
> [   11.298587]  v4l2_m2m_get_curr_priv+0x1c/0x60 [v4l2_mem2mem]
> [   11.298630]  gsc_irq_handler+0x108/0x1d0 [exynos_gsc]
> [   11.298656]  ? __pfx_gsc_irq_handler+0x10/0x10 [exynos_gsc]
> [   11.298681]  __handle_irq_event_percpu+0x110/0x430
> [   11.298702]  handle_irq_event+0x54/0xc0
> [   11.299619] Allocated by task 83:
> [   11.299670]  v4l2_m2m_init+0x45/0x1c0 [v4l2_mem2mem]
> [   11.299708]  gsc_register_m2m_device+0x149/0x220 [exynos_gsc]
> [   11.299734]  gsc_probe+0x45d/0x500 [exynos_gsc]
> [   11.299996] Freed by task 106:
> [   11.300044]  kfree+0x31f/0x500
> [   11.300054]  gsc_unregister_m2m_device+0x25/0x40 [exynos_gsc]
> [   11.300079]  gsc_remove+0x30/0xd0 [exynos_gsc]
> [   11.300189] The buggy address is located 560 bytes inside of
> [   11.300189]  freed 1024-byte region [ffff88800bf04800, ffff88800bf04c00)
> 
>  .../media/platform/samsung/exynos-gsc/gsc-core.c   |    5 +++++
>  1 file changed, 5 insertions(+)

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





