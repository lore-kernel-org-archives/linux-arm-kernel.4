Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 876FB6078EC6
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 14 Dec 2026 09:08:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=1Qvz7oWQ;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ss4i7tbW
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=bhz+q47RvPA/WYf+xwWvpm4D5D85Z+X/6MQH8/eGLd4=; b=1Qvz7oWQIW0LRVWOBkJKgmDJrQ
	ehuXT8dfdbsI6NqCj0LUy2xbxfJTl2Jtxrprm/9XsF3PHKQlGVrw03qqfEpzYr+6yTr3/Umcb6c1A
	evPMDfc96GB8g7XJMvxJvoFyLzyFxA6jHbgREY9MIX0xkZnswthn0A1wCnMhFFl25cCbkw6qZ9M8l
	mSCLEsfg72OJZ3JWPr4BxDfg0ZT04Ny/vqd2212KHeAEk+4+MQSSl+WaC62WQD8Wr6rMJe0wNY1Wu
	LB3WEGgfH/VMZt69+MwAhRUOa04jFkPgJD9pb/m+2G8dgm259hLKXvxRrdjC/P4ts9p5sUzGuc3dY
	TfEsqO2A==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd22L-00000006nsX-3qWf;
	Mon, 14 Dec 2026 09:08:01 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd22I-00000006nnu-1ZGD;
	Mon, 14 Dec 2026 09:07:58 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id EA45A4011E;
	Mon, 14 Dec 2026 09:07:56 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 257081F01812;
	Mon, 14 Dec 2026 09:07:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797239276;
	bh=bhz+q47RvPA/WYf+xwWvpm4D5D85Z+X/6MQH8/eGLd4=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=Ss4i7tbW1DXolZSzJ9jZoGO3SmFdJMKhp8TfWs2oDy9x32UszBxdWR43G7QtVl8yJ
	 gxdPmhpNyZI45sd7dlLDQwPaqilBpr8cHXWT83XIhEPTWJXnz2g4nDBViPUtdohFCx
	 D5363PUnC/NPdtjhSSftms4TDumK4LJO8GcKiXqdlRFcCZtTLdX2MLdCcMCyUqmX99
	 zqg0kMusK41yoFyp48UFWhS78NkkN39b1xvtgbzIJYeTcU9ljvchOXnrP+3b6kalTk
	 8HGi8nCuzojzHF9k/lMHQGAGVawjVb9pyXWy+B/PhMBtSgU0Y3zvr0QC4MVwQ/o9rl
	 j9hVABvpQyeow==
Date: Mon, 14 Dec 2026 10:07:54 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Hao Jiang <haojiang@stu.pku.edu.cn>
Cc: Ezequiel Garcia <ezequiel@vanguardiasur.com.ar>, 
	Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>, linux-rockchip@lists.infradead.org, 
	Heiko Stuebner <heiko@sntech.de>, linux-kernel@vger.kernel.org, 
	linux-arm-kernel@lists.infradead.org, linux-media@vger.kernel.org, 
	Mauro Carvalho Chehab <mchehab@kernel.org>, Detlev Casanova <detlev.casanova@collabora.com>
Subject: Re: [PATCH] media: rkvdec: disable the IRQ before releasing m2m_dev
Message-ID: <20261214-kickass-independent-earthworm-d5eae9@quoll>
References: <20261212092614.2751849-1-haojiang@stu.pku.edu.cn>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <20261212092614.2751849-1-haojiang@stu.pku.edu.cn>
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


On Sat, 12 Dec 2026 17:26:14 +0800, Hao Jiang wrote:
> rkvdec_remove() releases the m2m device while the interrupt handler that
> rkvdec_probe() registered is still installed.  rkvdec_v4l2_cleanup() calls
> v4l2_m2m_release(), which kfree()s rkvdec->m2m_dev, but the IRQ requested
> by probe with devm_request_threaded_irq() is only released by
> devres_release_all() after rkvdec_remove() returns.  rkvdec_irq_handler()
> calls v4l2_m2m_get_curr_priv(rkvdec->m2m_dev) unconditionally on entry, so
> an interrupt delivered in that window locks the job_spinlock of an already
> freed struct v4l2_m2m_dev.  With KASAN enabled this is reported as a
> slab-use-after-free; without it the access can go unnoticed.
> 
> A KASAN report of the use-after-free is included below.  The allocation
> comes from v4l2_m2m_init() in rkvdec_probe(), the free from
> rkvdec_v4l2_cleanup() in rkvdec_remove(), and the access from the threaded
> interrupt handler.  The same report reproduces on Linux 7.4-rc6
> (292ac9b693fa) and on current mainline (07aa4b02beee) with the unmodified
> rockchip-vdec module.
> 
> Stop the handler before the m2m device it uses is released: disable the
> IRQ at the beginning of rkvdec_remove(), before cancel_delayed_work_sync()
> and rkvdec_v4l2_cleanup().  The driver keeps using
> devm_request_threaded_irq(), so the action is still released by
> devres_release_all() when the device is detached.  disable_irq() keeps
> rkvdec_irq_handler() from being invoked in the meantime, and when it
> actually disables the line it synchronizes with a hardirq and threaded
> handler that are already running (synchronize_irq() is built in), so no
> separate synchronize_irq() call is needed.  v4l2_m2m_release() can then
> no longer race with the handler, and no explicit free_irq() is needed.
> 
> Fixes: cd33c830448b ("media: rkvdec: Add the rkvdec driver")
> Reported-by: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
> Signed-off-by: Hao Jiang <haojiang@stu.pku.edu.cn>
> ---
> Tested in QEMU on Linux 7.4-rc6 (292ac9b693fa) and on current mainline
> (07aa4b02beee), with CONFIG_KASAN=y, CONFIG_DEBUG_SHIRQ=y,
> CONFIG_DEBUG_SPINLOCK=y and CONFIG_PROVE_LOCKING=y.  Without the patch the
> KASAN report reproduces in 3/3 runs on 7.4-rc6 and in 2/2 runs on mainline;
> with this version applied the same unbind produces no KASAN report in 1/1
> run, while the removal window was still widened with a kretprobe and a fake
> interrupt was still injected into it; the IRQ is disabled, so the handler
> does not run.  A reproducer is available privately on request.
> 
> [   10.907527] BUG: KASAN: slab-use-after-free in _raw_spin_lock_irqsave+0x3b/0x60
> [   10.907549] Read of size 1 at addr ffff88800bdf6a30 by task irq/26-rkvdec/85
> [   10.907575] CPU: 1 UID: 0 PID: 85 Comm: irq/26-rkvdec Tainted: G           O        7.4.0-rc6 #2 PREEMPT(lazy)
> [   10.907609] Call Trace:
> [   10.907615]  <TASK>
> [   10.907787]  _raw_spin_lock_irqsave+0x3b/0x60
> [   10.907853]  v4l2_m2m_get_curr_priv+0x1c/0x60 [v4l2_mem2mem]
> [   10.907934]  rkvdec_irq_handler+0x21/0x60 [rockchip_vdec]
> [   10.907972]  irq_thread_fn+0x40/0xb0
> [   10.908000]  irq_thread+0x28a/0x4b0
> [   10.908086]  kthread+0x1d7/0x220
> [   10.908219]  </TASK>
> [   10.908227] Allocated by task 83:
> [   10.908282]  v4l2_m2m_init+0x45/0x1c0 [v4l2_mem2mem]
> [   10.908323]  rkvdec_probe+0x47b/0x960 [rockchip_vdec]
> [   10.908608] Freed by task 97:
> [   10.908659]  kfree+0x31f/0x500
> [   10.908670]  rkvdec_remove+0x82/0xd0 [rockchip_vdec]
> [   10.908793] The buggy address belongs to the object at ffff88800bdf6800
> [   10.908793]  which belongs to the cache kmalloc-1k of size 1024
> [   10.908803] The buggy address is located 560 bytes inside of
> [   10.908803]  freed 1024-byte region [ffff88800bdf6800, ffff88800bdf6c00)
> 
>  drivers/media/platform/rockchip/rkvdec/rkvdec.c |    5 +++++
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





