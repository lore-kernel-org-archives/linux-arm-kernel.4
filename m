Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EAC3F606F0C3
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 14 Dec 2026 09:09:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=LFie+lTK;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=F4n5MAU8
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=gC6maBNKBUG8biKyTDpCqMzyGtYVSHPRMv6bgWjDp/0=; b=LFie+lTK2oxkE+dRukE7u5xwHA
	MytWoCWIWQep00VK5SKRJS2JWwh3NbAOREmqlR6GO3VUZoCMvyaXRYhQc+Lit08loMpEsL40USA8m
	PK+1j2cpY0xJBLW17KCKgDXY9NwlQo+Fa9Gx4tFDKHs5DXge34x3rnEy6SYXuFoutlswkJciks3GB
	lPJa7AU4hFtlLOyRErMUeR+jbxtKp0yU/L1OSZEYYz4GJN/lngwQ42zR4nHQkLPDfiLJSgqiVVJK2
	rS+y8RWCC2zcrSXdTkNqX77y9Qf8J0oE7X0QLJ11lmF9aVOdyk+nt8oRCHdlxEGXWdoFg/rBMQmAU
	QyoHE5hg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd23G-00000006peQ-0ihg;
	Mon, 14 Dec 2026 09:08:58 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd22S-00000006o0r-2Iz3
	for linux-arm-kernel@lists.infradead.org;
	Mon, 14 Dec 2026 09:08:08 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 9437D45317;
	Mon, 14 Dec 2026 09:08:03 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BB8A51F02838;
	Mon, 14 Dec 2026 09:08:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797239283;
	bh=gC6maBNKBUG8biKyTDpCqMzyGtYVSHPRMv6bgWjDp/0=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=F4n5MAU8t236Ed09VJvQAJ4GO7bGsimK67BWQlKhcF14SjnADm9HXPYNNuYm0q/Uy
	 8X+7ISgVZ7gWKwHbNaUxKUElyydN7KIZslSBTUuxHMpklH8Zb4CDqUFjBd0ksr8lTN
	 f5zWQ2FqMEOwWBpzf5LIWjpCE5OYmqm7mdO6CObIjgv0uc0ez541kSh7aPdryfytLt
	 DGYlPCvnICoZJjb+WnmRJ/gC3t14U/5jbClBeRyGoLEAALZCAKQ+vAYW43yxgq+s1C
	 gmWP8zkr1Bg/ALLMpdNNWS7PojJ5uY8OBUgJ2ew18dy68NrqE3s+ORuSjl+35uSiP8
	 SdMqTtcFJpwhg==
Date: Mon, 14 Dec 2026 10:08:00 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
Cc: Vinod Koul <vkoul@kernel.org>, dmaengine@vger.kernel.org, 
	stable@vger.kernel.org, Masahiro Yamada <yamada.masahiro@socionext.com>, 
	linux-arm-kernel@lists.infradead.org, Kunihiko Hayashi <hayashi.kunihiko@socionext.com>, 
	Masami Hiramatsu <mhiramat@kernel.org>, Frank Li <Frank.Li@kernel.org>
Subject: Re: [PATCH] dmaengine: uniphier-mdmac: init channel before
 requesting IRQ
Message-ID: <20261214-whimsical-marten-of-enhancement-3b7cd0@quoll>
References: <20261212044239.2937843-1-yuanfuxie@stu.pku.edu.cn>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <20261212044239.2937843-1-yuanfuxie@stu.pku.edu.cn>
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


On Sat, 12 Dec 2026 12:42:38 +0800, Yuanfu Xie wrote:
> uniphier_mdmac_chan_init() calls devm_request_irq() for the channel
> interrupt (drivers/dma/uniphier-mdmac.c:365, master 07aa4b02beee)
> before mc->reg_ch_base is assigned (:371) and before vchan_init()
> initializes mc->vc.lock (:375).  __setup_irq() puts the new action on
> the shared action chain and enables the interrupt line before it
> returns (kernel/irq/manage.c irq_startup() and *old_ptr = new), so an
> interrupt asserted on the line while devm_request_irq() is still in
> progress runs uniphier_mdmac_interrupt() with mc->vc.lock all zeros
> and mc->reg_ch_base == NULL.  The handler takes spin_lock(&mc->vc.lock)
> unconditionally (:182) and then reads mc->reg_ch_base +
> UNIPHIER_MDMAC_CH_IRQ_DET (:184), which dereferences address 0x1c.
> 
>  BUG: kernel NULL pointer dereference, address: 000000000000001c
>  Oops: Oops: 0000 [#1] SMP KASAN NOPTI
>  CPU: 1 UID: 0 PID: 83 Comm: sh Tainted: G           O        7.3.0
>  RIP: 0010:uniphier_mdmac_interrupt+0x3f/0x250 [uniphier_mdmac]
>  CR2: 000000000000001c
>  Call Trace:
>   <TASK>
>   __handle_irq_event_percpu+0x115/0x430
>   handle_irq_event+0x59/0xc0
>   handle_simple_irq+0xdf/0x100
>   ...
>   </TASK>
> 
> mc is one of the channels of mdev, which comes from
> devm_kzalloc_flex() and is zeroed, so both fields are zero during the
> window.  Some channels share a single interrupt line and every channel
> line is requested with IRQF_SHARED, so an interrupt asserted on such a
> line during probe hits the window.
> 
> uniphier_mdmac_chan_init() only depends on mdev, mdev->reg_base and
> mdev->ddev, all of which are ready before it is called, so initialize
> mc->mdev, mc->reg_ch_base, mc->chan_id, mc->vc.desc_free and call
> vchan_init() first, and request the IRQ last.  If devm_request_irq()
> fails after vchan_init(), the channel has not been registered with
> dma_async_device_register() yet, so no additional rollback is needed;
> irq and memory are released by devres as before.
> 
> Fixes: 32e74aabebc8 ("dmaengine: uniphier-mdmac: add UniPhier MIO DMAC driver")
> Cc: stable@vger.kernel.org
> Signed-off-by: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
> ---
> 
> Tested in a QEMU guest on a v7.3 kernel with KASAN and lockdep,
> CONFIG_UNIPHIER_MDMAC=m, with the driver module built from unmodified
> sources.  The natural window is only the few microseconds between
> __setup_irq() and the assignments above, so the test widens it: a test
> module arms a kretprobe that busy-waits 3 s in register_irq_proc (the
> tail of devm_request_irq()), a stub module registers a platform device
> named "uniphier-mio-dmac" backed by a reserved RAM page so the driver
> probes, and another stub raises a private virtual IRQ from process
> context on a second CPU while the probe thread is held, as an asserted
> interrupt on the shared line would.  With the unmodified driver the
> handler crashed as shown above in 6/6 runs.  With this patch applied,
> the handler ran through the same window without an oops in 1/1 run;
> the injection stub itself produces two unrelated warnings in this
> setup (kernel/irq/handle.c:214 "handler enabled interrupts" and
> entry-common.h:292 "syscall left IRQs disabled"), which are absent
> without the stub.  The order is unchanged on master
> 07aa4b02beee, where the patch applies; checkpatch --strict is clean.
> 
> A reproducer is available privately on request.
> 
>  drivers/dma/uniphier-mdmac.c | 10 ++++------
>  1 file changed, 4 insertions(+), 6 deletions(-)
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





