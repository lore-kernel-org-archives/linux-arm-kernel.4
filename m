Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9FCF1606F0C7
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 14 Dec 2026 09:09:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=qbfCVAYy;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=l/ALTBec
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=7kiVqeNxfnosXpy7sr5BkQHtNTc6HY84T8llMwydg9g=; b=qbfCVAYyR1BngjZffsQyCTl3Ij
	jcELon+0p8IGCThwztpYIJzi+FHsIRpJqIloLtuU0Nl9McgwUm8sUIs4OcYma/zQFfbmi9pkLjEVs
	bdaY44zCcBUK78wb3dSm36y6cxY9sarNWuMSErLl9z0avn/uBjxyTGiQNvjAH+LgUcFSQ26yWYkg8
	e9RhrvREUGo029T06huK3e/cUg+hbN4jwqIpt3zdPT9h1U9wy9laxz9CGFT5XLwXsySoG2syg9qti
	JTxtcwboIanJTEXRN2q6bJRjeY/51npDD+3wbFVeZNFePGRngI3BYZ0wIpgUETP50VwqTfgtl+T1F
	SRBKj3LA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd23H-00000006pgH-36Vu;
	Mon, 14 Dec 2026 09:08:59 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd22Q-00000006o0r-0tgX
	for linux-arm-kernel@lists.infradead.org;
	Mon, 14 Dec 2026 09:08:06 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 0E2E745362;
	Mon, 14 Dec 2026 09:08:02 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4174B1F02822;
	Mon, 14 Dec 2026 09:08:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797239281;
	bh=7kiVqeNxfnosXpy7sr5BkQHtNTc6HY84T8llMwydg9g=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=l/ALTBecyZLc+Szq0EBbfp3Rl/INH/H0t2fEtVyb5pXQu/Vx8DPF5oybWHU2NyvbD
	 o35Qc1RO9CIWLOTE1WDQzE+AFVI3TICt8NXRWf8M6g5udBjf715b208nGzrgoTBYxy
	 pJykiqKAxU3S5TZy3eRvYvNEiTzMD/cmXuT3VvR5VYuGVqX2/8CvhzKfT64Sn37tue
	 DR8y57tCatpmDtSrJbcMxqjHTHfSJhjQZbGXvbag8en/KUUAEi29SXD31AXJBRpAhj
	 vvpGFj4ZtfvfeoKBfrmSO+mvmbnQSJ7qllepbjLQM3wYtJSFvyA1eeFn44pSz0XLBj
	 C5QTIrFXacsKg==
Date: Mon, 14 Dec 2026 10:07:59 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Hao Jiang <haojiang@stu.pku.edu.cn>
Cc: linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
	Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>, linux-media@vger.kernel.org, linux-sunxi@lists.linux.dev, 
	Samuel Holland <samuel@sholland.org>, Chen-Yu Tsai <wens@kernel.org>, 
	Mauro Carvalho Chehab <mchehab@kernel.org>, Jernej Skrabec <jernej.skrabec@gmail.com>
Subject: Re: [PATCH] media: sun8i-rotate: manage the m2m device lifetime with
 devres
Message-ID: <20261214-thoughtful-axolotl-of-realization-dbbe1b@quoll>
References: <20261212092749.2752630-1-haojiang@stu.pku.edu.cn>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <20261212092749.2752630-1-haojiang@stu.pku.edu.cn>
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


On Sat, 12 Dec 2026 17:27:49 +0800, Hao Jiang wrote:
> rotate_remove() frees dev->m2m_dev with v4l2_m2m_release() while the
> interrupt handler is still installed.  v4l2_m2m_release() is only a
> kfree() of the struct v4l2_m2m_dev, but the rotate_irq handler registered
> by devm_request_irq() in rotate_probe() stays in the genirq action chain
> until devres_release_all() runs after rotate_remove() returns.  If an
> interrupt arrives in that window, rotate_irq() calls
> v4l2_m2m_get_curr_priv(dev->m2m_dev) and takes m2m_dev->job_spinlock, so
> it reads the freed m2m device structure.  The video device is
> unregistered after the same free as well.
> 
> KASAN reports a slab-use-after-free in rotate_irq() when the driver is
> unbound; an excerpt is included below the --- line.  It was reproduced on
> 7.4-rc6 with CONFIG_KASAN=y and CONFIG_DEBUG_SHIRQ=y, using a stub
> platform device that supplies the clocks, reset controller, MMIO page and
> interrupt, and raises one interrupt during the teardown window.  The
> unbind produces the report 3 of 3 times without this patch; with the
> patch applied the same interrupt does not reach rotate_irq() and no
> report appears (1 of 1 boot).
> 
> Create the m2m device before the interrupt is requested, and release it
> through devres instead of explicitly in remove(): call v4l2_m2m_init()
> before devm_request_irq() and hand v4l2_m2m_release() to
> devm_add_action_or_reset().  Devres actions run in reverse order of
> registration, so the IRQ action installed afterwards is released first
> and v4l2_m2m_release() runs only after the interrupt handler has been
> removed.  The explicit v4l2_m2m_release() in rotate_remove() is gone, and
> so is the err_video rollback path that only existed for a
> v4l2_m2m_init() failure: devm_add_action_or_reset() also releases the m2m
> device when probe fails after it has been created.  No explicit
> free_irq()/devm_free_irq() is needed, so the IRQ stays owned by devres.
> 
> Fixes: d77182ada3d4 ("media: sun8i: Add Allwinner A83T Rotate driver")
> Reported-by: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
> Signed-off-by: Hao Jiang <haojiang@stu.pku.edu.cn>
> ---
> Tested in QEMU on 7.4-rc6 (CONFIG_KASAN=y, CONFIG_DEBUG_SHIRQ=y,
> CONFIG_DEBUG_LOCK_ALLOC=y, CONFIG_LOCKDEP=y) with sun8i-rotate built
> from the 7.4-rc6 source and a stub platform device that provides the
> OF node, clocks, reset controller, MMIO page and interrupt.  Unbinding
> the driver gives the report below 3 of 3 times without this patch.
> With this patch applied the same test still reaches the injection point
> after v4l2_m2m_release() and still injects the fake interrupt, but the
> handler never runs and no report appears in 1 of 1 boot.
> 
> A reproducer is available privately on request.
> 
> [   10.813951] BUG: KASAN: slab-use-after-free in _raw_spin_lock_irqsave+0x3b/0x60
> [   10.813961] Read of size 1 at addr ffff88800c07d230 by task swapper/1/0
> [   10.813970] CPU: 1 UID: 0 PID: 0 Comm: swapper/1 Tainted: G           O        7.4.0-rc6 #2 PREEMPT(lazy)
> [   10.813982] Call Trace:
> [   10.813984]  <IRQ>
> [   10.814066]  _raw_spin_lock_irqsave+0x3b/0x60
> [   10.814070]  ? v4l2_m2m_get_curr_priv+0x1c/0x60 [v4l2_mem2mem]
> [   10.814092]  v4l2_m2m_get_curr_priv+0x1c/0x60 [v4l2_mem2mem]
> [   10.814112]  rotate_irq+0x25/0x140 [sun8i_rotate]
> [   10.814289] Allocated by task 80:
> [   10.814306]  v4l2_m2m_init+0x45/0x1c0 [v4l2_mem2mem]
> [   10.814320]  rotate_probe+0x3d8/0x570 [sun8i_rotate]
> [   10.814411] Freed by task 89:
> [   10.814428]  kfree+0x31f/0x500
> [   10.814432]  rotate_remove+0x3a/0x60 [sun8i_rotate]
> [   10.814442]  unbind_store+0xac/0xb0
> [   10.814535] sun8i-rotate sun8i-rotate: Instance released before the end of transaction
> 
>  .../platform/sunxi/sun8i-rotate/sun8i_rotate.c     |   27 +++++++++++---------
>  1 file changed, 15 insertions(+), 12 deletions(-)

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





