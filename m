Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 775E7606DF27
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 14 Dec 2026 09:09:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=aBmTxxuB;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BbfazFNi
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=+HcOzHWKAXD29XFIKx7JP8fyqTjKyu5Em8d8mPggAqU=; b=aBmTxxuBZ6pGK2Pa4W4z210z4H
	1bBYL4RGALGvo1kmSq9LdiiaGCWjijRy9/nhKxtK2pUcPKD5c2HtG4KSMqDIJAqkRz9ZlXTqhas4P
	Voq/rcugBnNrW2yRGMTUOg900yLpXojYeOAK9KlXo+2omyigMmeQQiaXxAfAQQYcsENDNzVffBJJJ
	0tr+H2xhNocpsIiqVEoBIhfN6v4q8wh7FgfXIqbBplPrulfT3kDrSkzYtlvlrKtGJ1VihG1kozLCI
	+K2E/XY707OytpjGUrHEaR9BvjJaVIR9HhAtT4YAw95DxSq/Cfb88515gcm3Zac/av8m2gCoSblmB
	axtMC1hw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd23G-00000006pfA-3J6D;
	Mon, 14 Dec 2026 09:08:59 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd22S-00000006o2E-2g27
	for linux-arm-kernel@lists.infradead.org;
	Mon, 14 Dec 2026 09:08:08 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 94BC645353;
	Mon, 14 Dec 2026 09:08:03 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C409D1F02839;
	Mon, 14 Dec 2026 09:08:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797239283;
	bh=+HcOzHWKAXD29XFIKx7JP8fyqTjKyu5Em8d8mPggAqU=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=BbfazFNi70K/NGg3lkLfN40B62PrZPN+/5wqEAtCfFSKxUkxcR/v5jqklGRGPZLB1
	 /i/PfzDRW+8xQ3jmZhn+5/jNFFCw1mAVEHOQKOS8AdhVuLjfPbDKxJ+7fOFycEeC1O
	 sdCjlsIC2GkXeZqpTQKbRgyFF8TWbQfpovLfyHieIbEeuZStVp4nfNQAdQ8Aa+qAeV
	 2iXu5qlLwxpf8njKiX32wQznoDp3HnKRwoz8fDdUlKJFfCde0giJBR3qV3KAe4hPwx
	 a10nkIeL4vDiZ9ibd6kc3C8oHO8CBbTAb4meZnD83ioQvfp5MGM7DETnBppH5whXKb
	 pcXLewS0Bt8Eg==
Date: Mon, 14 Dec 2026 10:08:00 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
Cc: Paolo Abeni <pabeni@redhat.com>, 
	Steen Hegelund <Steen.Hegelund@microchip.com>, netdev@vger.kernel.org, 
	Daniel Machon <daniel.machon@microchip.com>, linux-kernel@vger.kernel.org, Simon Horman <horms@kernel.org>, 
	Andrew Lunn <andrew+netdev@lunn.ch>, UNGLinuxDriver@microchip.com, 
	Quentin Freimanis <quentin@q-lab.dev>, linux-arm-kernel@lists.infradead.org, 
	Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, stable@vger.kernel.org, 
	"David S . Miller" <davem@davemloft.net>
Subject: Re: [PATCH net] net: sparx5: set up the injection timer before
 register_netdev()
Message-ID: <20261214-groovy-bumblebee-of-bloom-0e4861@quoll>
References: <20261212044129.2936026-1-yuanfuxie@stu.pku.edu.cn>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <20261212044129.2936026-1-yuanfuxie@stu.pku.edu.cn>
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


On Sat, 12 Dec 2026 12:41:29 +0800, Yuanfu Xie wrote:
> sparx5_register_netdevs() publishes each port netdev with
> register_netdev() and only then calls sparx5_port_inj_timer_setup(),
> which runs hrtimer_setup() on port->inj_timer.  register_netdev()
> releases the rtnl mutex before returning, so once it has returned the
> netdev is visible and the port can be brought up and used from
> userspace while the hrtimer is still all zero: port->inj_timer comes
> from the zeroed netdev private area and nothing else initializes it.
> 
> In that window, a transmit that fills the injection queue hits the
> QS_INJ_STATUS watermark in sparx5_inject() and calls
> hrtimer_start() on the uninitialized timer
> (drivers/net/ethernet/microchip/sparx5/sparx5_packet.c:223).  On a
> kernel without CONFIG_DEBUG_OBJECTS_TIMERS this dereferences the NULL
> timer->base in hrtimer_start_range_ns() and oopses; with debugobjects
> enabled it reports "ODEBUG: assert_init not available ... object type:
> hrtimer hint: 0x0" and fixes the object up with a stub timer.  The
> watermark path is only taken with manual injection (fdma_irq <= 0,
> e.g. no "fdma" interrupt in the device tree).
> 
> Trace from a v7.3 QEMU guest with CONFIG_DEBUG_OBJECTS_TIMERS=y,
> running the unmodified sparx5 driver as an out-of-tree module: a
> kretprobe held the probe for 2 s right after register_netdev() while
> a packet generator drove the xmit path during the hold, and the
> following appeared in 3/3 runs:
> 
>  ODEBUG: assert_init not available (active state 0) object: ...
>  WARNING: lib/debugobjects.c:629 at debug_print_object+0xd1/0x120, CPU#1: kworker/1:2/58
>  Call Trace:
>   <TASK>
>   debug_object_assert_init+0x1c2/0x250
>   hrtimer_start_range_ns+0x34/0x110
>   sparx5_port_xmit_impl+0x681/0x6e0 [sparx5_switch]
>   dev_hard_start_xmit+0xd5/0x3a0
>   sch_direct_xmit+0x182/0x420
>   </TASK>
> 
> Move sparx5_port_inj_timer_setup() in front of register_netdev().  The
> setup only takes the timer address and a static callback, so it does
> not depend on anything register_netdev() does; the failure path is
> unchanged because a timer that has not been started needs no
> cancellation.
> 
> Found by a static analysis of probe() ordering in network drivers.
> 
> Fixes: f3cad2611a77 ("net: sparx5: add hostmode with phylink support")
> Cc: stable@vger.kernel.org
> Signed-off-by: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
> ---
>  drivers/net/ethernet/microchip/sparx5/sparx5_netdev.c | 2 +-
>  1 file changed, 1 insertion(+), 1 deletion(-)
> 
> Tested in a QEMU guest on a v7.3 kernel with KASAN, lockdep and
> CONFIG_DEBUG_OBJECTS_TIMERS=y, with the sparx5 driver built from the
> unmodified source as an out-of-tree module, bound to a test platform
> device with a hand-built device node and stubbed memory-mapped
> registers.  A kretprobe held the probe for 2 s right after
> register_netdev() and a packet generator drove the xmit path during
> the hold: the ODEBUG report and the WARNING above appeared in 3/3
> runs.  With this patch applied the same test gave no report in 1/1 run
> and the injection timer was only started after being set up.  The
> natural window without the kretprobe hold was not attempted.
> checkpatch --strict is clean apart from a false-positive unknown
> commit id warning for the Fixes: tag.  The order is the same on master
> b3b75d4f18c4, where the patch applies.
> 
> A reproducer is available privately on request.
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





