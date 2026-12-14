Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 07A4E606DEF2
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 14 Dec 2026 09:09:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=YCRW3v53;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Asm/73MI
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=suSpurSVVvs+sI80Fl8P3vpNEooX0td2s+rFjRM0ze8=; b=YCRW3v53Xq3I6ZqFTRozGBUFSM
	ztL3wxBmwVkNNZx9LZmlGkafUXOa5uKfrz9Ip+cZmCI0nib2VebWHvedMGnDYLhUIJGy65lJNUcQ0
	0k+97jsSQA5R1ZvWt/pf9KdOaEcD1LlYbKDTbWzeAMduKwXT02eW5d2xbQg+7lfd2X5Jo9uJ0SYLU
	SXiU2jOg/10FTvKhqWK8/LLRWuQ3ioaoScWJuuiC/5YEOJBUTYjoUGdp7FUfgDy7p9U+Pxq7pFw/J
	WsJXPplk6WC+QxNKo1qLr1ZA2PBt46lYl8pKT2jbD3tutoKyitox0YZO86Eln3UFz5MzDsmJP8LO9
	r8koTYVg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd23F-00000006pcf-1EwI;
	Mon, 14 Dec 2026 09:08:57 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd22Q-00000006o2b-3KSP
	for linux-arm-kernel@lists.infradead.org;
	Mon, 14 Dec 2026 09:08:08 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 79BC241922;
	Mon, 14 Dec 2026 09:08:02 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A99FA1F02824;
	Mon, 14 Dec 2026 09:08:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797239282;
	bh=suSpurSVVvs+sI80Fl8P3vpNEooX0td2s+rFjRM0ze8=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=Asm/73MIfaXeyqrv7T7QDNeQOmUGGZ5zD+yUlH9GZrb4CD+trrE9BH5X+SziGzQqd
	 kUL5HULMXzqzgvg+Bb4+flx+os+BcF4Y66EU31plRM/nlAAKmkx3p30ZQte97rxV0a
	 UbuSLUL7SH6tJmhwxwKfUT3M2LsdWZzxJYHLRwwFapUJoA2sUfCaCHs5ixaln/VJne
	 KhdZq4bRPv1WRkkSDh1+kH05b0f9WQ3+BWf/9/oB7aFYhw8pZXaHnWSlhUTbYfGIMl
	 IaH6hEc2LkkIy8QJUdeS38uZgZx7HB8SNnMTzii11h84JZ/4xEZkZdkZpkl0HrgpNX
	 u+LxUFN4DqjqA==
Date: Mon, 14 Dec 2026 10:07:59 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Hao Jiang <haojiang@stu.pku.edu.cn>
Cc: linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
	linux-media@vger.kernel.org, Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>, 
	Mauro Carvalho Chehab <mchehab@kernel.org>, Sylwester Nawrocki <s.nawrocki@samsung.com>, 
	Andrzej Pietrasiewicz <andrzejtp2010@gmail.com>, Jacek Anaszewski <jacek.anaszewski@gmail.com>
Subject: Re: [PATCH] media: s5p-jpeg: manage the m2m device lifetime with
 devres
Message-ID: <20261214-miraculous-grinning-junglefowl-daa4d1@quoll>
References: <20261212092640.2752140-1-haojiang@stu.pku.edu.cn>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <20261212092640.2752140-1-haojiang@stu.pku.edu.cn>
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


On Sat, 12 Dec 2026 17:26:40 +0800, Hao Jiang wrote:
> s5p_jpeg_remove() releases the mem2mem device with v4l2_m2m_release()
> while the interrupt handler registered by devm_request_irq() in
> s5p_jpeg_probe() is still installed.  The devres action that removes the
> handler runs only after ->remove() returns, so an interrupt delivered
> between the kfree() in v4l2_m2m_release() and the end of
> s5p_jpeg_remove() executes exynos3250_jpeg_irq() ->
> v4l2_m2m_get_curr_priv() -> spin_lock_irqsave(&m2m_dev->job_spinlock)
> on freed memory.  The window is only a few microseconds wide, which is
> why the race is not observed in normal operation.
> 
> The handler stays registered for the whole of ->remove(), so any
> interrupt that is taken on the device during that time will run it.  A
> KASAN report obtained on Linux 7.4-rc6 is included below.
> 
> Fix this by putting the mem2mem device lifetime under devres: initialise it
> with v4l2_m2m_init() before devm_request_irq() and register
> v4l2_m2m_release() with devm_add_action_or_reset().  Devres actions are run
> in reverse order of registration, so the interrupt handler installed
> afterwards is removed first and v4l2_m2m_release() runs only after it.  The
> manual v4l2_m2m_release() calls in s5p_jpeg_remove() and in the probe error
> paths are dropped, and the m2m_init_rollback label is no longer needed;
> devm_add_action_or_reset() also releases the mem2mem device if probe fails
> after it has been created.
> 
> Fixes: c781e4a565a6 ("[media] media/platform: convert drivers to use the new vb2_queue dev field")
> Reported-by: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
> Signed-off-by: Hao Jiang <haojiang@stu.pku.edu.cn>
> ---
> Tested in QEMU on Linux 7.4-rc6 (x86-64, CONFIG_KASAN=y,
> CONFIG_DEBUG_SHIRQ=y, CONFIG_PROVE_LOCKING=y) with this patch applied to
> the unmodified s5p-jpeg driver; only the test environment was modified.  The
> removal window is held open by a kretprobe in the test environment only, so
> that the race is deterministic.  Without the patch the KASAN report below
> appears in 4/4 runs; with this patch the window is still widened after
> v4l2_m2m_release() and 9 fake interrupts are still injected inside it, but
> no KASAN report and no warning appears.  Probe and unbind complete normally.
> A reproducer is available privately on request.
> 
> [    9.186351] ==================================================================
> [    9.186358] BUG: KASAN: slab-use-after-free in _raw_spin_lock_irqsave+0x3b/0x60
> [    9.186377] Read of size 1 at addr ffff88800c08da30 by task s5p_jpeg_env_ki/79
> [    9.186433] Call Trace:
> [    9.186439]  <IRQ>
> [    9.186565]  __kasan_check_byte+0x3a/0x50
> [    9.186580]  lock_acquire+0x106/0x2f0
> [    9.186617]  _raw_spin_lock_irqsave+0x3b/0x60
> [    9.186675]  v4l2_m2m_get_curr_priv+0x1c/0x60 [v4l2_mem2mem]
> [    9.186720]  exynos3250_jpeg_irq+0xe3/0x390 [s5p_jpeg]
> [    9.186833]  handle_simple_irq+0xda/0x100
> [    9.186861]  irq_work_single+0x94/0x110
> [    9.186920]  sysvec_irq_work+0x6b/0x80
> [    9.186933]  </IRQ>
> ...
> [    9.187361] Allocated by task 80:
> [    9.187415]  v4l2_m2m_init+0x45/0x1c0 [v4l2_mem2mem]
> [    9.187457]  s5p_jpeg_probe+0x206/0x8b0 [s5p_jpeg]
> ...
> [    9.187669] Freed by task 90:
> [    9.187720]  kfree+0x31f/0x500
> [    9.187731]  s5p_jpeg_remove+0x83/0x120 [s5p_jpeg]
> [    9.187778]  unbind_store+0xac/0xb0
> ...
> [    9.187851] The buggy address belongs to the object at ffff88800c08d800
> [    9.187851]  which belongs to the cache kmalloc-1k of size 1024
> [    9.187861] The buggy address is located 560 bytes inside of
> [    9.187861]  freed 1024-byte region [ffff88800c08d800, ffff88800c08dc00)
> 
>  drivers/media/platform/samsung/s5p-jpeg/jpeg-core.c | 32 ++++++++++++++++++--------------
>  1 file changed, 18 insertions(+), 14 deletions(-)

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





