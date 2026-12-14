Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D4FDF606BF93
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 14 Dec 2026 09:08:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=aCEiHnjt;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RIjLC7iy
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=DIg472nG3wynBKP4ERMHPmFt/tBlsr8birYxWosKRqA=; b=aCEiHnjt524Nto90f6ZsQZtLja
	zSybji/YQ2VbsBfh61PTw71NZJUeud1/H8l4mX3TqYahs4Jhx0AlDEanMION7HGAeRNa9fHcDvkTm
	ZDBKKLFrh/NuQs8foc5f+VdErNdtnpqBaLreH+hDR7GTQ9aoTqybB9yIdJmfqHi4nQyxNQPS6k+Op
	m8mTfqV9Hh19qbYq5w7Uegfai8M/NS9/8oBmspyZEMQyeNrxJkBeo4EGeXp26f6vl2rP2WgOLgLnp
	PMmPrI5jz2C62ImNxanNr6wDHxK5MQIfULC1sYynNEAsj/kQR+Zsat4zijPxxckchxDXFYK6HqZTD
	zmeZO7qQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd22g-00000006oV5-2CYa;
	Mon, 14 Dec 2026 09:08:22 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd22N-00000006nu0-0fnp
	for linux-arm-kernel@lists.infradead.org;
	Mon, 14 Dec 2026 09:08:03 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 60B8761EE1;
	Mon, 14 Dec 2026 09:08:02 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5F0D01F01D63;
	Mon, 14 Dec 2026 09:08:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797239282;
	bh=DIg472nG3wynBKP4ERMHPmFt/tBlsr8birYxWosKRqA=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=RIjLC7iyPGeehAC7MnMAPj58JQ11IybU8/f2/7ghxT8s77PFiLkWTmhQapD4q3m4o
	 Htarns5dGSiu7DunqEiuqNlcmvdQ6+MqcMj6XSoP+SapJ59YRNyiJ8dceCMSb4Q3oY
	 rrHUfZ9Lt3xmnTM74fCUVMDyRmncQ6521Ifi8xQOf3T7KYIxlugDUZa965z8+trdHG
	 vL6UWOg4IHlJepgHPl5gDsvwsMEajaL+c5N8nhFPXwtTsF0EMJii4WXJ2O0BbL43s8
	 k4h0HEvkAkEBSsz8LOB51funLKJx4+sld56y3WmIiXvZTg6h23Rft4NB5WKS3mD2WW
	 VXN5XjAwMjr6w==
Date: Mon, 14 Dec 2026 10:07:59 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Hao Jiang <haojiang@stu.pku.edu.cn>
Cc: Samuel Holland <samuel@sholland.org>, 
	linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org, 
	Mauro Carvalho Chehab <mchehab@kernel.org>, Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>, 
	linux-media@vger.kernel.org, linux-sunxi@lists.linux.dev, Chen-Yu Tsai <wens@kernel.org>, 
	Jernej Skrabec <jernej.skrabec@gmail.com>
Subject: Re: [PATCH] media: sun8i-di: manage the m2m device lifetime with
 devres
Message-ID: <20261214-rough-sapphire-kingfisher-228b69@quoll>
References: <20261212092742.2752613-1-haojiang@stu.pku.edu.cn>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <20261212092742.2752613-1-haojiang@stu.pku.edu.cn>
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


On Sat, 12 Dec 2026 17:27:42 +0800, Hao Jiang wrote:
> deinterlace_remove() frees the m2m device before the interrupt handler is
> unregistered:
> 
> 	v4l2_m2m_release(dev->m2m_dev);
> 	video_unregister_device(&dev->vfd);
> 	v4l2_device_unregister(&dev->v4l2_dev);
> 
> v4l2_m2m_release() is a plain kfree() of struct v4l2_m2m_dev. The handler
> installed by devm_request_irq() in deinterlace_probe() stays requested
> until deinterlace_remove() returns and the driver core runs
> devres_release_all(). An interrupt delivered in that window reaches
> deinterlace_irq(), whose first statement is
> 
> 	ctx = v4l2_m2m_get_curr_priv(dev->m2m_dev);
> 
> and v4l2_m2m_get_curr_priv() takes
> spin_lock_irqsave(&m2m_dev->job_spinlock) on the freed object. The window
> does not depend on userspace using the device: the m2m device is
> dereferenced before the if (!ctx) check, so one interrupt during removal
> is enough.
> 
> The KASAN report below was captured on 7.4-rc6 in QEMU, and the same
> report reproduces on current mainline (07aa4b02beee). Without the patch
> it reproduces in 3/3 runs on 7.4-rc6; with the patch applied the same
> test produces no report in 1/1 run. The faulting address is 0x230 bytes
> into the freed kmalloc-1k object, i.e. the lockdep map of job_spinlock
> (job_spinlock is at m2m_dev+0x218), and the allocation and free stacks
> point at v4l2_m2m_init() from deinterlace_probe() and kfree() from
> deinterlace_remove().
> 
> Create the m2m device before the interrupt is requested, and release it
> through devres instead of explicitly in remove(): call v4l2_m2m_init()
> before devm_request_irq() and hand v4l2_m2m_release() to
> devm_add_action_or_reset(). Devres actions run in reverse order of
> registration, so the IRQ action installed afterwards is released first
> and v4l2_m2m_release() runs only after the interrupt handler has been
> removed. The explicit v4l2_m2m_release() in deinterlace_remove() is gone,
> and so is the err_video rollback path that only existed for a
> v4l2_m2m_init() failure: devm_add_action_or_reset() also releases the m2m
> device when probe fails after it has been created. No explicit
> free_irq()/devm_free_irq() is needed, so the IRQ stays owned by devres.
> 
> Fixes: a4260ea49547 ("media: sun4i: Add H3 deinterlace driver")
> Reported-by: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
> Signed-off-by: Hao Jiang <haojiang@stu.pku.edu.cn>
> ---
> Tested in QEMU on Linux 7.4-rc6 (292ac9b693fa) and on current mainline
> (07aa4b02beee), with CONFIG_KASAN=y, CONFIG_DEBUG_SHIRQ=y,
> CONFIG_LOCKDEP=y and CONFIG_DEBUG_SPINLOCK=y. The sun8i-di module under
> test was unmodified; only the test environment was added (a stub
> platform device supplying MMIO, IRQ, clock and reset resources). In the
> test environment only, the removal window was widened with a kretprobe.
> Without the patch the KASAN report appears in 3/3 runs on 7.4-rc6 and in
> 1/1 run on mainline. With this patch applied the same test still opens
> the window and still injects the fake interrupt after
> v4l2_m2m_release(), but no KASAN report and no warning appears and the
> unbind completes normally (1/1 run on 7.4-rc6). A run without widening
> also hit the same report once. A reproducer is available privately on
> request.
> 
> [    9.144889] BUG: KASAN: slab-use-after-free in _raw_spin_lock_irqsave+0x3b/0x60
> [    9.144907] Read of size 1 at addr ffff88800bacea30 by task repro/81
> [    9.144964] Call Trace:
> [    9.144971]  <IRQ>
> ...
> [    9.145157]  _raw_spin_lock_irqsave+0x3b/0x60
> [    9.145234]  v4l2_m2m_get_curr_priv+0x1c/0x60 [v4l2_mem2mem]
> [    9.145296]  deinterlace_irq+0x27/0x210 [sun8i_di]
> ...
> Allocated by task 82:
> [    9.145942]  v4l2_m2m_init+0x45/0x1c0 [v4l2_mem2mem]
> [    9.145983]  deinterlace_probe+0x41d/0x5e0 [sun8i_di]
> ...
> Freed by task 92:
> [    9.146238]  kfree+0x31f/0x500
> [    9.146249]  deinterlace_remove+0x3a/0x60 [sun8i_di]
> [    9.146278]  unbind_store+0xac/0xb0
> ...
> [    9.146352] The buggy address belongs to the object at ffff88800bace800
> [    9.146352]  which belongs to the cache kmalloc-1k of size 1024
> [    9.146361] The buggy address is located 560 bytes inside of
> [    9.146361]  freed 1024-byte region [ffff88800bace800, ffff88800bacec00)
> 
>  drivers/media/platform/sunxi/sun8i-di/sun8i-di.c |   27 ++++++++++++----------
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





