Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B8A9E606F0CF
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 14 Dec 2026 09:09:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=bPnHXsMu;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FUjrG/x+
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=lcXjGRU/Q/XOMH2S6aBqg87wPWskvWDR0/54UwfVlnk=; b=bPnHXsMuPwME63j/BuH+HXPLN4
	aPHlr4YE+JLabcJYy6X02zaWQ5kdacoq6YMeUmpTEahgfjUW1YYWa9R6grqgqZKIs6T2lmLjEz/+J
	OcYET0h1Hrbih++dxqRViEFggrnknOzVuLvBVJ1iJVMuArRv0xbUU+IU8obhqHS2yFnL4To/OYU+k
	i1YYq8J8noao14WEw6vgmT1ST0yvu4LKTAO59HLMoaTZ3FeG++0HA9igKaB1KcgAgy6bU/rk9aeFr
	JR04wukEPTo51kwBXKi8obdkfa1zJHHX72Wi/9pugyt8dBr8V5wlAWLQlRMMeuBHwJeYSuWcQvNcL
	3EcuRgQQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd23K-00000006pkz-3smv;
	Mon, 14 Dec 2026 09:09:02 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd22Q-00000006o11-1UPJ
	for linux-arm-kernel@lists.infradead.org;
	Mon, 14 Dec 2026 09:08:08 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 4A62944250;
	Mon, 14 Dec 2026 09:08:02 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B32681F0282C;
	Mon, 14 Dec 2026 09:08:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797239282;
	bh=lcXjGRU/Q/XOMH2S6aBqg87wPWskvWDR0/54UwfVlnk=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=FUjrG/x+nDfnAfIeFeAoTlCj3K0B6WCCwSGAwcWcdTf7TaheSMXp80W9QCQ3R8g8b
	 hBekAE6mei+xGN+rmaAV3Qi3OrkwSKb4lV65Qu5cZPUKl6qlKAqHK2YRJ30TR5W3rd
	 eY8vT/AHUDHrNocKZDAXv/Zl3ZDDXkZ9sogZxJqPTWmp9+3OavvRsOaIaHm+p7UzLZ
	 mAwNApjKDcX0UYMcbVal97DizhzOg0dBTFpzyXV3L5SGfacz+uqiynU5fnkxkvUJ5y
	 Ek89u/mvHZCoNBV9Lnf0qklNSYQihMyj6Gw/kC69quScasyWf9o8O1rTlN13EGSNV6
	 4/mqi0Cy0M3fA==
Date: Mon, 14 Dec 2026 10:07:59 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Hao Jiang <haojiang@stu.pku.edu.cn>
Cc: linux-arm-kernel@lists.infradead.org, 
	=?utf-8?Q?=C5=81ukasz?= Stelmach <l.stelmach@samsung.com>, linux-media@vger.kernel.org, linux-kernel@vger.kernel.org, 
	Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>, Mauro Carvalho Chehab <mchehab@kernel.org>
Subject: Re: [PATCH] media: s5p-g2d: unregister video device before releasing
 m2m_dev
Message-ID: <20261214-amphibian-puzzling-slug-a3f4ca@quoll>
References: <20261212092635.2752070-1-haojiang@stu.pku.edu.cn>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <20261212092635.2752070-1-haojiang@stu.pku.edu.cn>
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


On Sat, 12 Dec 2026 17:26:35 +0800, Hao Jiang wrote:
> g2d_remove() releases the memory-to-memory device while the video device
> is still registered.  v4l2_m2m_release(dev->m2m_dev) just kfree()s the
> struct v4l2_m2m_dev, so the window before video_unregister_device() is
> the bug: /dev/videoN stays openable because V4L2_FL_REGISTERED is
> cleared only by video_unregister_device().  A g2d_open() in that window
> stores the freed m2m_dev pointer in a new m2m context, and
> g2d_release() later dereferences it through v4l2_m2m_ctx_release() ->
> v4l2_m2m_cancel_job() -> spin_lock_irqsave(&m2m_dev->job_spinlock).
> 
> The same window also leaves the interrupt handler installed: probe()
> uses devm_request_irq() and remove() never calls free_irq(), so the
> handler is released only by devres_release_all() after remove()
> returns.  An interrupt delivered in the window enters g2d_isr(), which
> passes the freed m2m_dev to v4l2_m2m_job_finish().  A KASAN report from
> Linux 7.4-rc6 is included below; the same report reproduces on current
> mainline (07aa4b02beee) with the unmodified s5p_g2d module.
> 
> Fix this by tying the m2m device lifetime to the device lifetime instead
> of releasing it by hand in the middle of teardown.  Create the m2m device
> before requesting the interrupt and register v4l2_m2m_release() as a
> devres action with devm_add_action_or_reset().  Devres actions are
> released in reverse order of registration, so the interrupt is freed
> before the m2m device, while video_unregister_device() in g2d_remove()
> runs even earlier and removes the video node before either is released;
> v4l2_open() therefore rejects new opens with -ENODEV and no context can
> reference the freed m2m_dev.  Delete the manual v4l2_m2m_release() from
> g2d_remove() and from the probe error paths.  An interrupt delivered
> while the video device is being unregistered still sees a valid m2m_dev,
> so no new race window is introduced.
> 
> Fixes: 918847341af0 ("[media] v4l: add G2D driver for s5p device family")
> Reported-by: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
> Signed-off-by: Hao Jiang <haojiang@stu.pku.edu.cn>
> ---
> Tested in QEMU on Linux 7.4-rc6 (292ac9b693fa) and on current mainline
> (07aa4b02beee), with CONFIG_KASAN=y, CONFIG_DEBUG_SHIRQ=y and
> CONFIG_PROVE_LOCKING=y, using a stub platform device that supplies MMIO,
> IRQ, OF and clock resources; only the test environment was modified and
> the s5p_g2d module under test was unmodified.  In the test environment
> only, the removal window was widened with a kretprobe.  Without the
> patch the KASAN report reproduces in 4/4 runs on 7.4-rc6 and in 1/1 run
> on mainline.  With this patch applied the same unbind still reaches the
> widened window, but the racing open() is rejected because the video
> device is already unregistered and no KASAN report appears (1/1).  The
> unpatched module was re-run with the same harness to confirm the trigger
> reproduces.  A reproducer is available privately on request.
> 
> [   12.505346] BUG: KASAN: slab-use-after-free in _raw_spin_lock_irqsave+0x3b/0x60
> [   12.505356] Read of size 1 at addr ffff88800c1ed230 by task sh/73
> [   12.505368] CPU: 1 UID: 0 PID: 73 Comm: sh Tainted: G           O        7.4.0-rc6 #2 PREEMPT(lazy)
> [   12.505384] Call Trace:
> [   12.505488]  _raw_spin_lock_irqsave+0x3b/0x60
> [   12.505517]  v4l2_m2m_cancel_job+0x97/0x320 [v4l2_mem2mem]
> [   12.505591]  v4l2_m2m_ctx_release+0xd/0x30 [v4l2_mem2mem]
> [   12.505612]  g2d_release+0x60/0xb0 [s5p_g2d]
> [   12.505623]  v4l2_release+0x12b/0x1a0
> [   12.505661]  __x64_sys_close+0x50/0x90
> [   12.505727] Allocated by task 83:
> [   12.505752]  v4l2_m2m_init+0x45/0x1c0 [v4l2_mem2mem]
> [   12.505771]  g2d_probe+0x381/0x610 [s5p_g2d]
> [   12.505864] Freed by task 91:
> [   12.505888]  kfree+0x31f/0x500
> [   12.505893]  g2d_remove+0x4b/0xd0 [s5p_g2d]
> [   12.505942]  which belongs to the cache kmalloc-1k of size 1024
> [   12.505946]  freed 1024-byte region [ffff88800c1ed000, ffff88800c1ed400)
> 
>  drivers/media/platform/samsung/s5p-g2d/g2d.c | 30 ++++++++++++++++++----------
>  1 file changed, 19 insertions(+), 11 deletions(-)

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





