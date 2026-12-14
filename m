Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B1AF86078ED4
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 14 Dec 2026 09:08:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=EoUah7R2;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Lxw6/tPA
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=wLjjp0Lfw6cP67fANM9/WMA+DHvKmv51SqH30yOBrQ8=; b=EoUah7R2mWRuqUMZxJY6nBwqcX
	KQnl8beajTkrZ2Pe+7QEFYYkDVTzphQGqMkfl+n2CpgNHI1XsptjRj7ruKZwV0npvZB1rYNi11vEp
	/Wz10gOKXsnJz8qZy/TZBl1npede9QPLKiaTRBnt9myJXb/fBlR+6sRgEo4+7c7QBIWuJZgEiQmsL
	KutZjLYxpkQZ10TzMJhWrQpfAehlV8UOIrehCRv/qQsbI4ZqEFgWus8oHt9QISPsg2B38GwCfRowY
	iro2znHW8glcndhHshaHVMtXa7gNzj7q8N3gjJxBuyODZN7sBPo+YskyOYXTqjPyvrxpNvxJqsVTh
	4fIJLyQQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd22L-00000006nsD-37Pq;
	Mon, 14 Dec 2026 09:08:01 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd22H-00000006nn4-182e
	for linux-arm-kernel@lists.infradead.org;
	Mon, 14 Dec 2026 09:07:57 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 7826E4233B;
	Mon, 14 Dec 2026 09:07:56 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B14051F01577;
	Mon, 14 Dec 2026 09:07:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797239276;
	bh=wLjjp0Lfw6cP67fANM9/WMA+DHvKmv51SqH30yOBrQ8=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=Lxw6/tPAhQrymh1PDs0GDjSYjzHKIN/igMBpQ99HjF//PgmgYpeB++gDIPXSYq8e5
	 cSGZFwqKFvUtZufk0b4iTFZONCOkzaisLaULg3a7sMZwK9ej7fwdSjBowkLQHb9xPj
	 QVe4Gl5Kmh6218DP8ACqRTmnqhR5yYhKeS1AMVn0Mn6iX6NKBz5w124b0imSW2mJ2E
	 pmOGb3K5WZV1WrFpghkI5hcUtS7Yf6BDt0gVRQKPMf9bI1Tqh+XadQOCzkWWKpLa3C
	 YzuWLU7mwS3r/gWyXH3UMfvqfr6+IklaVUWyMRouuhUFtn+AN/rA8XzloNW8pceeib
	 pDINgv1SIwp2Q==
Date: Mon, 14 Dec 2026 10:07:53 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
Cc: netdev@vger.kernel.org, Steen.Hegelund@microchip.com, 
	quentin@q-lab.dev, edumazet@kernel.org, UNGLinuxDriver@microchip.com, 
	linux-arm-kernel@lists.infradead.org, pabeni@redhat.com, stable@vger.kernel.org, andrew+netdev@lunn.ch, 
	kuba@kernel.org, davem@davemloft.net, daniel.machon@microchip.com, 
	horms@kernel.org, richardcochran@gmail.com
Subject: Re: [PATCH net] net: sparx5: init PHC state before registering clocks
Message-ID: <20261214-amusing-resourceful-hippogriff-c036ee@quoll>
References: <20261212073921.3135573-1-yuanfuxie@stu.pku.edu.cn>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <20261212073921.3135573-1-yuanfuxie@stu.pku.edu.cn>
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


On Sat, 12 Dec 2026 15:39:20 +0800, Yuanfu Xie wrote:
> sparx5_ptp_phc_init() publishes the PTP hardware clock to user space
> with ptp_clock_register() before the per-PHC state is set up:
> phc->index and phc->sparx5 are only assigned after registration
> returns, and the container is zero-initialised, so phc->sparx5 is NULL
> while the clock is already reachable. The three PTP locks
> (ptp_clock_lock, ptp_ts_id_lock, ptp_lock) are likewise initialised
> only in sparx5_ptp_init() after all PHCs have been registered.
> 
> ptp_clock_register() exposes /dev/ptpN to user space during
> registration, before it returns, so a clock_gettime() on the new clock
> within that window reaches sparx5_ptp_gettime64(), which dereferences
> the NULL phc->sparx5 (read at offsetof(struct sparx5, data)) and
> crashes the kernel.
> 
> KASAN report on Linux 7.3.0:
> 
>   BUG: KASAN: user-memory-access in sparx5_ptp_gettime64+0x45/0x370 [sparx5_switch]
>   Read of size 8 at addr 0000000000014940 by task trigger/89
>   Call Trace:
>    <TASK>
>    sparx5_ptp_gettime64+0x45/0x370 [sparx5_switch]
>    pc_clock_gettime+0x99/0xf0
>    __x64_sys_clock_gettime+0xda/0x160
>    do_syscall_64+0x116/0x5f0
>    entry_SYSCALL_64_after_hwframe+0x77/0x7f
>    </TASK>
> 
> Assign phc->index and phc->sparx5 before registering the clock, and
> move the three lock initialisations ahead of the PHC loop. Both only
> depend on the sparx5 pointer and the loop index, and no failure path
> needs additional rollback.
> 
> Fixes: 0933bd04047c ("net: sparx5: Add support for ptp clocks")
> Cc: stable@vger.kernel.org
> Signed-off-by: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
> ---
>  drivers/net/ethernet/microchip/sparx5/sparx5_ptp.c | 13 ++++++-------
>  1 file changed, 6 insertions(+), 7 deletions(-)
> 
> Found by a static analysis of probe ordering in network drivers.
> Tested on Linux v7.3 (KASAN) in an out-of-tree stub environment; the window
> after ptp_clock_register() was widened to make the race deterministic, i.e.
> the kernel under test was modified for reproduction. Without the patch the
> crash reproduced in 3/3 runs; with only this change applied it did not occur.
> The patched driver builds with W=1 and no new warnings; on master this change
> was only git am'd and run through checkpatch. A reproducer is available on
> request.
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





