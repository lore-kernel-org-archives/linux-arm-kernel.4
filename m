Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4BE2C606AF28
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 14 Dec 2026 09:09:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=JE8qjO4j;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lOSQxSr2
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=4asDsSNHTf6N736m4fREK09UJESSB05RNUOZCZmgUQc=; b=JE8qjO4jJuzqlU7odWu5gv/txO
	tN3G8q5xSqqHWEZLIHRzJG0dZSFmEDuc/xNtHs/mqjst7HHYXTnXchA5YN4RCgorRcjMFaJVMRMY5
	MkoaVksuk9Zv0kCJ/xJV9YSym6okqJTm/ndyE8Fe9tKh6VS5RXyK+ttOywgLoF5GJ2PH++2/8RQ9x
	dC3fL05Wme/H2CoO3QdZgukdCpBxx+fuvxt/wmCVWqRzrVb1ox8V4owcnWr+VSgbbeqjq1N+SzAJl
	X1uTNGzq1aP4Liw1ToZ3r7MbZ60NN9dk+3mf54DjLPNYzmusGVk4PznH/2MNn16h/YvQkMMIRnP6d
	JleO8JEw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd23R-00000006pz5-1Yk3;
	Mon, 14 Dec 2026 09:09:09 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd22W-00000006o0r-1Mxz
	for linux-arm-kernel@lists.infradead.org;
	Mon, 14 Dec 2026 09:08:12 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 3DCA940600;
	Mon, 14 Dec 2026 09:08:06 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7BCEE1F02803;
	Mon, 14 Dec 2026 09:08:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797239286;
	bh=4asDsSNHTf6N736m4fREK09UJESSB05RNUOZCZmgUQc=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=lOSQxSr2izTA62USA3iqUBSrunx57nch9BpxsXSA3RhmNQ/BTWC8qw+Wb3U19bt+j
	 kK/Go7D9T1plRosMnUtj+TpQBgtB2KOOFVXyxo0T80wI8IYjYauLLRzac22S5Cd4OJ
	 IB1vCPpeNsolmwBxAmbTaI8h9+2V2Ol2bsP5oHf9RtUNwepWHgArYQMYeT+AWQ0H12
	 kCiLIlo9PySwwLN8X/S0UnnZT0K+saymhXbgUv3D9+ebV7QytgaoG1vDyuURRttIku
	 bxNVKFj7OwZmTltZLpfvtPERtJTGiBxDJH2e4UwJhe0y0hQs1MWReQSY4lNcdVOflZ
	 KP6/AMiZb8BiQ==
Date: Mon, 14 Dec 2026 10:08:03 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
Cc: linux-kernel@vger.kernel.org, stable@vger.kernel.org, 
	Srinivas Neeli <srinivas.neeli@amd.com>, Marek Vasut <marex@nabladev.com>, 
	Michal Simek <michal.simek@amd.com>, Vinod Koul <vkoul@kernel.org>, 
	Suraj Gupta <suraj.gupta2@amd.com>, dmaengine@vger.kernel.org, Alex Bereza <alex@bereza.email>, 
	Frank Li <Frank.Li@kernel.org>, Tomi Valkeinen <tomi.valkeinen@ideasonboard.com>, 
	linux-arm-kernel@lists.infradead.org, Radhey Shyam Pandey <radhey.shyam.pandey@amd.com>
Subject: Re: [PATCH] dmaengine: xilinx_dma: request channel IRQ after channel
 setup
Message-ID: <20261214-nippy-aggressive-porcupine-07d6d3@quoll>
References: <20261211150211.1670341-1-yuanfuxie@stu.pku.edu.cn>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <20261211150211.1670341-1-yuanfuxie@stu.pku.edu.cn>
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


On Fri, 11 Dec 2026 23:02:07 +0800, Yuanfu Xie wrote:
> xilinx_dma_chan_probe() registers the channel interrupt handler with
> request_irq() before chan->start_transfer is assigned and before the
> channel tasklet is set up: request_irq() is at
> drivers/dma/xilinx/xilinx_dma.c:3133, the start_transfer assignments
> at :3141-3150 and tasklet_setup() at :3165 (master b83b037f934e).
> From the moment request_irq() returns, xilinx_dma_irq_handler() can
> run concurrently with the rest of the probe. If the DMA status
> register reports a pending interrupt, for example leftover status
> bits on a device after reset, the handler takes the FRM_CNT/DLY_CNT
> branch and calls chan->start_transfer(chan) (:2036). That pointer is
> still NULL at this point, because the channel is allocated with
> devm_kzalloc(), so this is a NULL function pointer call in hard
> interrupt context and it crashes the kernel.
> 
> Trace from a v7.3 KASAN test kernel with an unmodified xilinx_dma
> module, on a synthesized platform device; the test environment
> preloaded the channel status register with a pending IRQ bit, held
> the probe thread for 3 s right after request_irq() with a kretprobe
> and raised the interrupt in that window, as a device with leftover
> status bits would:
> 
>  BUG: kernel NULL pointer dereference, address: 0000000000000000
>  #PF: supervisor instruction fetch in kernel mode
>  Oops: Oops: 0010 [#1] SMP KASAN NOPTI
>  CPU: 1 UID: 0 PID: 87 Comm: repro Tainted: G           O        7.3.0 #1 PREEMPT(lazy)
>  RIP: 0010:0x0
>  Call Trace:
>   <IRQ>
>   xilinx_dma_irq_handler+0x25c/0x270 [xilinx_dma]
>   __handle_irq_event_percpu+0x115/0x430
>   handle_irq_event+0x59/0xc0
>   handle_level_irq+0x120/0x250
>   </IRQ>
> 
> On a real device the same crash happens whenever the interrupt fires
> in this window while the status register carries an IRQ bit.
> 
> Move the request_irq() block after the start_transfer assignments and
> tasklet_setup(), so the handler is registered only once the state it
> uses is ready. The code between the old and the new position has no
> failure exits, so the resource state at every existing failure path
> is unchanged.
> 
> Fixes: c0bba3a99f07 ("dmaengine: vdma: Add Support for Xilinx AXI Direct Memory Access Engine")
> Cc: stable@vger.kernel.org
> Signed-off-by: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
> ---
>  drivers/dma/xilinx/xilinx_dma.c | 22 +++++++++++-----------
>  1 file changed, 11 insertions(+), 11 deletions(-)
> 
> Tested in a QEMU guest on a v7.3 kernel with KASAN and lockdep, with the
> xilinx_dma module built from an unmodified v7.3 source: a test environment
> synthesized the platform device, preloaded the channel status register with
> a pending IRQ bit, held the probe thread for 3 s right after request_irq()
> with a kretprobe and raised the interrupt in that window, producing the
> crash above in 3/3 runs.  With this patch applied the same test gave no
> oops in 1/1 run and the probe ran to completion; there are no new compiler
> warnings with W=1, and checkpatch --strict is clean on master b83b037f934e.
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





