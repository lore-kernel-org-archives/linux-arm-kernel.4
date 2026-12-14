Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5C2D56077674
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 14 Dec 2026 09:08:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=43UDbjA0;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dhHqTZ0G
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=IjWOPvPGV3GSVw1jN52Y13IFbxPG4YWRcvE22ioUa1Y=; b=43UDbjA09AR1zn3xdPsYYzbRt4
	yjePPbljJs+4NWEsdT5MeJFkXOHYTehCXmLKh/4+DFlB0lwGa9/5N+fXhmGZ0F6bImME3CYXoebge
	FUfEVT+JrXBEehItfAQXcsnzRz0W3T2hMoQtWPTCvHxe4MFXlLT7ub4X3UoOkuqTy9b8U48EVZrb2
	4TZLfxTDOa/HYDpsAj3Si+CTXlwBWjsHhfmXVwcd0Y2rz3ogkkPieyznifwldbEojKX5nTHdj8JoI
	o9KataMqA8zkS41YeNQmcm6x1Gz573DhNzIapmHfoBC1of+HO835KFW6t1zXzcUgIBVbiHKkw2VJF
	6i8Qo5qA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd22K-00000006nq2-359p;
	Mon, 14 Dec 2026 09:08:00 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd22D-00000006nl4-24Xz
	for linux-arm-kernel@lists.infradead.org;
	Mon, 14 Dec 2026 09:07:53 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id E3CDC4528B;
	Mon, 14 Dec 2026 09:07:52 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 23B431F01566;
	Mon, 14 Dec 2026 09:07:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797239272;
	bh=IjWOPvPGV3GSVw1jN52Y13IFbxPG4YWRcvE22ioUa1Y=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=dhHqTZ0GXIvpcUJvrhSIQrxr9lsAoZD9IwsA+/9d2d3fNw3CAFsT758Px92Y+hcLL
	 sEEBO2TKXlAUYDb/vU7Wv6ltRxsPIwrMjwKKlhZ17dsmvK9eig//0lCkjZkd1+sr/Z
	 73414ON4DexaH9CVhUW0EGe236Xc+h7YEm0TTtMXS95jf24kXftdoZT1ks75BLc8xs
	 tM1OTkL4qB9kUZMrBNHSjWc75QnBKqFpI03xjGcPSJ0c+wpbm1mOciLTzaDDIOOHfT
	 fO06rkDZTWFUwxOq396Lre4cGVyD09mwmIkN2Vm9lzO4Uod+gDINeI9kZE6pvHYi93
	 4moqnqpp6hCpQ==
Date: Mon, 14 Dec 2026 10:07:50 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
Cc: linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
	Alexey Charkov <alchark@gmail.com>, Thomas Fourier <fourier.thomas@gmail.com>, 
	stable@vger.kernel.org, dri-devel@lists.freedesktop.org, linux-fbdev@vger.kernel.org, 
	Helge Deller <deller@gmx.de>
Subject: Re: [PATCH] fbdev: vt8500lcdfb: init waitqueue before requesting the
 IRQ
Message-ID: <20261214-bold-flawless-ibis-29dbcb@quoll>
References: <20261214082856.2496859-1-yuanfuxie@stu.pku.edu.cn>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <20261214082856.2496859-1-yuanfuxie@stu.pku.edu.cn>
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


On Mon, 14 Dec 2026 16:28:56 +0800, Yuanfu Xie wrote:
> vt8500lcd_probe() requests the LCD interrupt with request_irq() before
> init_waitqueue_head() initializes fbi->wait, and probe never masks or
> clears the LCDC interrupt status, so an interrupt left pending by the
> bootloader reaches vt8500lcd_handle_irq() while the wait queue is
> still zeroed.  wake_up_interruptible() then treats head.next == NULL
> as a list entry and crashes in hard IRQ context even when no task is
> waiting.
> 
> Initialize the wait queue before the IRQ is requested; it is embedded
> and has nothing to release, so the later error paths need no changes.
> 
> Fixes: d6ff7d0fe22c ("ARM: Add support for the display controllers in VT8500 and WM8505")
> Cc: stable@vger.kernel.org
> Signed-off-by: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
> ---
> 
> Compile-tested with the ARM cross toolchain (gcc 13,
> vt8500_v6_v7_defconfig with fbdev enabled) in default and W=1
> configurations; the patched object builds without warnings, and the
> patch applies cleanly to v7.4-rc6 (292ac9b693fa).  Runtime testing on
> VT8500 hardware was not possible.  checkpatch --strict is clean.
> 
>  drivers/video/fbdev/vt8500lcdfb.c | 4 ++--
>  1 file changed, 2 insertions(+), 2 deletions(-)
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





