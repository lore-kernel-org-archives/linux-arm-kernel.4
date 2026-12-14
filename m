Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C8C70606A69E
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 14 Dec 2026 09:09:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=AGiZ29re;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=i5tM2D2I
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=xbrHkZoPS5ZR66WgkJ7NJkMHkHNdmauwzDnsMaq8mFI=; b=AGiZ29reXXcNFeDaVtmYsvRGJV
	DmfwNmip5lEWxDD/sZFszJ9WkpdKuNwsY18S8EfZpwWYmfybqpUWD4vh19FC21YEmi+tT9uoorgFu
	ZfbE5+UkiinyYDlexn+gK3EOHkKa/Fy2v+4Pxrp/4RkauE9A5JZ7fQ+iF4HBmleZwQf/7zHn5A6Tw
	OfXEXZzEQC5xIqz+clnd0GFs60H1RJp1EOOM2I1PeJQ1E3irFoCYhC+zsbzN2+cJZVGQlsZpmc+Gf
	/4PXoU56ZHf/h4kqDkuOX3zhRUh0Z4FSiAQZCvCp+pfCu8f8vX1IvrvpQl956CALEPaauuI/QISnl
	iuRKllHA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd23S-00000006q0w-0Cfk;
	Mon, 14 Dec 2026 09:09:10 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd22V-00000006o0r-3Leo
	for linux-arm-kernel@lists.infradead.org;
	Mon, 14 Dec 2026 09:08:11 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id D3C2645287;
	Mon, 14 Dec 2026 09:08:05 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1CAD91F01566;
	Mon, 14 Dec 2026 09:08:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797239285;
	bh=xbrHkZoPS5ZR66WgkJ7NJkMHkHNdmauwzDnsMaq8mFI=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=i5tM2D2IChjosk6CSyJ5JpuU5ex3nlf4GmOo82B1ce7wVmloZ+dvMoRjPccOWy4KB
	 D1Y5berzEU9k0ZZ5hcqCBK7K+QxpZmG051XYgz93ueFnyAsq8Jcue9QMuQNOPqQZ/y
	 XHAvg/zWIcT90CQyjgj3QGALVC4Lm4wSStuCyYarHa0m6gHtzRic6d34/3Pv0iyfaQ
	 I1M538nTvJsNOxxMtb7+ajcVsVFqfE6pVSjQTt3HQmwTQx8rnQq0AhWHSTsNYhRJnb
	 iHmS5tA3HHTM4WePE8KapUgTleLP60mMHHph1dMV1IyDl4uS9hie6CrfHApXBdjKVU
	 mHpHdDZ5b6odQ==
Date: Mon, 14 Dec 2026 10:08:03 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
Cc: linux-arm-kernel@lists.infradead.org, stable@vger.kernel.org, 
	MD Danish Anwar <danishanwar@ti.com>, Andrew Lunn <andrew+netdev@lunn.ch>, 
	linux-kernel@vger.kernel.org, "David S. Miller" <davem@davemloft.net>, 
	Eric Dumazet <edumazet@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	Jakub Kicinski <kuba@kernel.org>, Roger Quadros <rogerq@kernel.org>, netdev@vger.kernel.org
Subject: Re: [PATCH net] net: ti: icss-iep: fix NULL plat_data dereference in
 the cap_cmp IRQ
Message-ID: <20261214-rugged-primitive-crow-3fe2ae@quoll>
References: <20261211152343.1716509-1-yuanfuxie@stu.pku.edu.cn>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <20261211152343.1716509-1-yuanfuxie@stu.pku.edu.cn>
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


On Fri, 11 Dec 2026 23:23:42 +0800, Yuanfu Xie wrote:
> icss_iep_probe() requests the "iep_cap_cmp" interrupt before it sets
> iep->plat_data from device_get_match_data().  The interrupt is level
> triggered and request_irq() enables it, so if the IEP block has a pending
> compare or capture event, icss_iep_cap_cmp_irq() runs while iep->plat_data
> is still NULL and dereferences it:
> 
>     BUG: KASAN: null-ptr-deref in icss_iep_cap_cmp_irq+0x3e/0x100 [icss_iep]
>     Read of size 4 at addr 000000000000003c by task insmod/79
>     Call Trace:
>      <IRQ>
>      icss_iep_cap_cmp_irq+0x3e/0x100 [icss_iep]
>      __handle_irq_event_percpu+0x115/0x430
>      handle_irq_event+0x59/0xc0
>      handle_fasteoi_irq+0x15f/0x3d0
>      common_interrupt+0x79/0x90
>      </IRQ>
>     BUG: kernel NULL pointer dereference, address: 000000000000003c
>     Oops: Oops: 0000 [#1] SMP KASAN NOPTI
> 
> Assign iep->plat_data before requesting the interrupt.
> 
> Found by static analysis of probe() ordering and validated by injecting
> the interrupt on a QEMU guest with the unmodified driver.
> 
> Fixes: f18ad402cd8b ("net: ti: icss-iep: Enable compare events")
> Cc: stable@vger.kernel.org
> Signed-off-by: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
> ---
> Tested on v7.4-rc6 (292ac9b693fa) with KASAN + lockdep on QEMU, with
> icss_iep built as an out-of-tree module from the tree's unmodified
> source: with a pending compare event and the interrupt delivered while
> probe() runs, the unpatched driver crashes with the KASAN report above in
> 4 of 4 boots; with this change the same interrupt is delivered to the
> handler and no crash occurs in 2 of 2 runs.  Compile-tested with W=1 and
> default options on v7.3 (c03c1a14507d) and v7.4-rc6; checkpatch clean.
> Reproducer available on request.
> 
> ---
>  drivers/net/ethernet/ti/icssg/icss_iep.c | 8 ++++----
>  1 file changed, 4 insertions(+), 4 deletions(-)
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





