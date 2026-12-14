Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E150B606A69E
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 14 Dec 2026 09:09:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=yWsTH6RE;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KLw/02XN
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=22NgxZ/ZPkZRBB6Kp+KkAi3CrycQml0wVEgV2NR9bVg=; b=yWsTH6RELrpbrRfjoZGMo+pt3E
	Pk0gCxfAqKe8ZTG1nBF7rVKk3odJe9GRrwhEf3kU449ED3p6ow8oKYRZ5m0mv7GgMWGvCjeWCGQ8b
	wQ+PZgXQqFAlnCxzGplm4Fe8Ulxwrn+iu5XeisKjCcrIOFFuD84CijR3UBLUkFh7517dZBKzRiuoS
	+j6382EKeQqw2CbX8kVwyn++pMuFEeLxtwBEM/MpwW91k5Z7juexyy0x607OLmgFWUJOFjCLDO5C7
	E/74NF//ez5d6iGCDWmdBxpf92P/JKxhsmEVvEYWHVd9701pgc6JcWwW75YLb/YNWypD/od9JNjnq
	vkshjw2Q==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd23Q-00000006pvy-0L8j;
	Mon, 14 Dec 2026 09:09:08 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd22W-00000006o9q-19FS
	for linux-arm-kernel@lists.infradead.org;
	Mon, 14 Dec 2026 09:08:12 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 32E54402A7;
	Mon, 14 Dec 2026 09:08:06 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 704B71F01D68;
	Mon, 14 Dec 2026 09:08:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797239286;
	bh=22NgxZ/ZPkZRBB6Kp+KkAi3CrycQml0wVEgV2NR9bVg=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=KLw/02XNwZ9IC5Y6hhmIIuVhlA02JEcK/VP4W3uzNA+0weWpQPcQo52QfhFjH+mHd
	 hl2uiJOovXGoBJROCsqACU7vIqWCajeNzE3VtQJLCmtjqO6y7gYkkXjF+JwHgz+TN5
	 +UMPzl4AkfsaWDdBPkdFOnbM4KN844KOwifoio//9GlzZ/49kM1QFDV+5fJNGkYQus
	 hY4B5YO0dU8BIn2+NghLNCCm/UPvxV5a6EGnqkT/qqCE77yRolQ0BkDVuXvTxmFYIS
	 dd/Apt02juY6Uj6Csp7RHcaS7vOrdnaFJBLeC1djqroDp8Di8hB8BSId55t3UTDgsS
	 uieKDfvxSj6ag==
Date: Mon, 14 Dec 2026 10:08:03 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
Cc: linux-kernel@vger.kernel.org, andriy.shevchenko@linux.intel.com, 
	stable@vger.kernel.org, jakub.turek@elsta.tech, soren.brinkmann@xilinx.com, 
	kees+treewide@kernel.org, jirislaby@kernel.org, michal.simek@amd.com, 
	linux-serial@vger.kernel.org, linux-arm-kernel@lists.infradead.org, gregkh@linuxfoundation.org
Subject: Re: [PATCH] serial: xilinx_uartps: register clk notifier after port
 setup
Message-ID: <20261214-bird-of-strange-imagination-0a7f2b@quoll>
References: <20261211145343.1637616-1-yuanfuxie@stu.pku.edu.cn>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <20261211145343.1637616-1-yuanfuxie@stu.pku.edu.cn>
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


On Fri, 11 Dec 2026 22:53:42 +0800, Yuanfu Xie wrote:
> cdns_uart_probe() publishes the clock rate-change callback before the
> port pointer it uses exists: clk_notifier_register() is called at
> drivers/tty/serial/xilinx_uartps.c:1754, while
> 	cdns_uart_data->port = port;
> only happens at :1784 (master 07aa4b02beee).  The callback resolves the
> driver data with to_cdns_uart(nb) and dereferences the port at once, so
> a rate change on uartclk delivered in that window runs with
> cdns_uart->port == NULL.
> 
> cdns_uart_clk_notifier_cb() reads port->suspended before it handles the
> event; that load faults as a NULL pointer dereference at offset 0x1c4
> (offsetof(struct uart_port, suspended)) and kills the task running the
> notifier chain.
> 
> Observed on a v7.4-rc6 test kernel with KASAN, with the driver bound to a
> stub clock whose rate is changed in that window:
> 
>  BUG: KASAN: null-ptr-deref in cdns_uart_clk_notifier_cb+0x97/0x760 [xilinx_uartps]
>  Read of size 1 at addr 00000000000001c4 by task repro/83
>  CPU: 1 UID: 0 PID: 83 Comm: repro Tainted: G           O        7.4.0-rc6 #2 PREEMPT(lazy)
>  Call Trace:
>   <TASK>
>   cdns_uart_clk_notifier_cb+0x97/0x760 [xilinx_uartps]
>   notifier_call_chain+0x5d/0x1e0
>   __clk_notify+0xe4/0x140
>   clk_propagate_rate_change+0xf9/0x110
>   clk_set_rate+0x48/0xa0
>   kthread+0x1dc/0x220
>   ret_from_fork+0x3ca/0x530
>   </TASK>
>  BUG: kernel NULL pointer dereference, address: 00000000000001c4
>  Oops: Oops: 0000 [#1] SMP KASAN NOPTI
> 
> Move the clk_notifier_register() call after uart_add_one_port() has
> succeeded, so the callback cannot run before cdns_uart->port is set.
> The registration only warns and continues on failure, so no later
> failure path needs to unregister; the err_out_clk_notifier label and
> its clk_notifier_unregister() are removed, and the two failure exits
> that previously jumped there now go straight to err_out_clk_disable.
> 
> Fixes: c4b0510cc157 ("tty: xuartps: Dynamically adjust to input frequency changes")
> Cc: stable@vger.kernel.org
> Signed-off-by: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
> ---
> Tested in a QEMU guest on a v7.4-rc6 kernel with KASAN and lockdep
> (CONFIG_COMMON_CLK=y), with the xilinx_uartps module built from the
> unmodified source bound to a stub clock and platform device from a
> test module; a kretprobe test module holds the probe thread after
> clk_notifier_register() and the stub module's thread calls
> clk_set_rate() on the stub clock inside that window: the NULL
> dereference in cdns_uart_clk_notifier_cb() reproduced in 3/3 runs;
> with this patch applied, no NULL dereference in 1/1 run (that run
> still hits a separate bug introduced by the same commit, a division
> by zero in cdns_uart_calc_baud_divs() with cdns_uart->baud == 0,
> left for a separate fix).  checkpatch --strict: no errors or
> warnings, one CHECK on the alignment of the moved block, left
> unchanged.  The patch applies to master 07aa4b02beee.
> 
> A reproducer is available privately on request.
> 
>  drivers/tty/serial/xilinx_uartps.c | 24 ++++++++++--------------
>  1 file changed, 10 insertions(+), 14 deletions(-)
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





