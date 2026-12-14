Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5918D60A5BD4
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 14 Dec 2026 09:08:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=mFz28zbm;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lHzCcbbS
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=oJVjElwIY7BLwBszxf+19D8P43/82DZRMOKLoEaXRXY=; b=mFz28zbmeZxZjlKvfotmwdktK0
	YqPLHuq3BkAGvO255lNaeU6tENLkurzmk98nUMKbsXEQesNXOkrjymjrppmA9izQdi0s+fx+jC/fc
	0NroBNZIiqIHUMNMSh2MsGEuBM6zrOUrD/Ev/5gK9rmZrbTzDVB960+QSj8kzKvZSk81v150kfBNX
	xrAB8x2KuM6oYYEmNFBJBUlfEKQALxTT2zk50lgcojxQ6fFaKUwOLO3ySClZ22Sn1tu94i08Xt2pU
	Xz5UZx8OTuD6WQaK+2Dbua/rRqn8Z7DxkmrCb5T/Yezt14LLdvLWPmRDlF23G3Dx+FCY4lZxsqwWt
	+6FZ2B0g==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd22L-00000006nr6-0pDS;
	Mon, 14 Dec 2026 09:08:01 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd22G-00000006nmf-1qIQ
	for linux-arm-kernel@lists.infradead.org;
	Mon, 14 Dec 2026 09:07:56 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 7AA80452E9;
	Mon, 14 Dec 2026 09:07:55 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B17D11F01577;
	Mon, 14 Dec 2026 09:07:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797239275;
	bh=oJVjElwIY7BLwBszxf+19D8P43/82DZRMOKLoEaXRXY=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=lHzCcbbSvof5SIOkHqGr3canIlDXr7K9aCT/0MSpLWQm5DhM7LT0puK7QEVVv5RBj
	 2RgrRImofnEEV3NQHy3cr3FMON9SSKHpSHALicT5P6BlobzvgKHZqYW/K4NyH2Hcze
	 KEFV7pNcWWzHj6HFfNLHX1wxyLDQZiwlQnTua7gj4qYDozphTz9o2TjNwx8Z95oFjJ
	 ubUOCWO2swPzDNxUWz4MR1pNg7Db8YE7F35UDMLjZoomVjpy/SX4vGSlRgvKN7bHZC
	 RVrF7Iay+6TeeInjfpKW2/lgWpcxFy0djYzwxCVz4RWOwwHJIKvtI83llc95jHbcWR
	 C9pbyrLzsqwMQ==
Date: Mon, 14 Dec 2026 10:07:52 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Hao Jiang <haojiang@stu.pku.edu.cn>
Cc: linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org, 
	linux-media@vger.kernel.org, Mauro Carvalho Chehab <mchehab@kernel.org>, 
	Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>, Patrice Chotard <patrice.chotard@foss.st.com>, 
	Sean Young <sean@mess.org>
Subject: Re: [PATCH] media: st-rc: disable the IRQ before removing the device
Message-ID: <20261214-masterful-khaki-tortoise-ac651c@quoll>
References: <20261212092811.2752848-1-haojiang@stu.pku.edu.cn>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <20261212092811.2752848-1-haojiang@stu.pku.edu.cn>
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


On Sat, 12 Dec 2026 17:28:11 +0800, Hao Jiang wrote:
> st_rc_remove() unregisters and frees the rc device, but the interrupt
> handler requested by devm_request_irq() in st_rc_probe() is still
> installed at that point.  The devres entry that releases the IRQ is
> only handled by devres_release_all(), which runs after st_rc_remove()
> returns, so an interrupt delivered in between runs st_rc_rx_interrupt()
> against a freed struct rc_dev: ir_raw_event_handle() reads dev->raw
> from the freed object.
> 
> The window is only a few instructions wide and the driver has nothing
> that serializes the handler against the teardown, so hitting it needs
> an interrupt arriving on another CPU at exactly that moment.
> 
> A KASAN report in ir_raw_event_handle() is included below.  It was
> reproduced on 7.4-rc6 with CONFIG_KASAN=y when the platform device is
> unbound; the freed object is the struct rc_dev allocated by
> rc_allocate_device() in st_rc_probe(), and the stale field read is
> struct rc_dev.raw at offset 0x608.
> 
> Stop the interrupt before the rc device is released: disable the IRQ at
> the beginning of st_rc_remove(), before dev_pm_clear_wake_irq() and
> before rc_unregister_device()/rc_free_device().  The IRQ remains
> devres-managed by devm_request_irq(), so devres_release_all() still
> releases it after remove() returns.  disable_irq() keeps
> st_rc_rx_interrupt() from being invoked and also waits for a handler
> that is already running, so the handler can no longer touch the freed
> struct rc_dev or the device registers.  No explicit free_irq() is
> needed.
> 
> Fixes: a2d1e1ed18db ("media: st-rc: remove misuse of IRQF_NO_SUSPEND flag")
> Reported-by: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
> Signed-off-by: Hao Jiang <haojiang@stu.pku.edu.cn>
> ---
> Tested in QEMU on Linux 7.4-rc6 (CONFIG_KASAN=y, CONFIG_DEBUG_SHIRQ=y,
> CONFIG_LOCKDEP=y): without the patch the KASAN report below appears on
> 3/3 runs; with the patch applied to the same kernel and the same steps
> the interrupt is still delivered into the teardown window and no KASAN
> report appears in 1/1 run.  The remove() window was widened with a
> kretprobe in the test environment only; the driver source and the module
> under test were not changed.
> The same report reproduces on current mainline (07aa4b02beee).
> A reproducer is available privately on request.
> 
> [    9.066364] BUG: KASAN: slab-use-after-free in ir_raw_event_handle+0x14/0x40
> [    9.066370] Read of size 8 at addr ffff88800be5d608 by task reproducer/80
> [    9.066385] Call Trace:
> [    9.066386]  <TASK>
> [    9.066426]  ir_raw_event_handle+0x14/0x40
> [    9.066430]  st_rc_rx_interrupt+0x22c/0x310 [st_rc]
> [    9.066449]  __handle_irq_event_percpu+0x110/0x430
> [    9.066466]  handle_irq_event+0x54/0xc0
> [    9.066470]  handle_simple_irq+0xda/0x100
> [    9.066474]  handle_irq_desc+0x5b/0x70
> [    9.066527] Allocated by task 82:
> [    9.066543]  rc_allocate_device+0x2c/0x200
> [    9.066546]  st_rc_probe+0xaf/0x4f0 [st_rc]
> [    9.066604] Freed by task 94:
> [    9.066618]  kfree+0x31f/0x500
> [    9.066622]  device_release+0x70/0x100
> [    9.066626]  kobject_put+0xad/0x120
> [    9.066630]  rc_free_device+0x68/0x80
> [    9.066632]  device_release_driver_internal+0x21b/0x2e0
> [    9.066636]  unbind_store+0xac/0xb0
> [    9.066660] The buggy address belongs to the object at ffff88800be5d000
> [    9.066660]  which belongs to the cache kmalloc-2k of size 2048
> [    9.066662] The buggy address is located 1544 bytes inside of
> [    9.066662]  freed 2048-byte region [ffff88800be5d000, ffff88800be5d800)
> 
>  drivers/media/rc/st_rc.c |    3 +++
>  1 file changed, 3 insertions(+)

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





