Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6A09C60A6F76
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 14 Dec 2026 09:08:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Btte7AqW;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Zjwd+dI4
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=ySx54Xxm8HnYqghIC1FDHaSO7pgDdGiCog5jRHTv/lU=; b=Btte7AqWI3r5NaiAbNcXYLDiqd
	cdy/+a703OYEZMKiqXGCZahW8Z4PCoFIMUBuu+RD8SLWLBV7EcqC2yvIvcUfxe7NNl0Bv2yflasSe
	c27CV/AOVWJx8lPGyb9iAlYZul7bN8YdOiJ1ucdzDzI37R1+FQ/vo9I6BJmvINgwK7cO1OM3zIqNi
	8mdDULuK0I2T6UpylIZHFE5Fo3a2rUnl5PBntnOKsWVrYdEk3Gg2BMscDqAwwYrWdgxn7G57rcNtE
	qAdvd2UDtl9aMkfMHRmK1+AeRcUTC/8g7LZs2iSWmMFVDAqzSoO+epwAL7V+w+2CSqikG5fUO+ixC
	sLn9b3tQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd22L-00000006nrg-2N0H;
	Mon, 14 Dec 2026 09:08:01 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd22H-00000006nmm-0u2j
	for linux-arm-kernel@lists.infradead.org;
	Mon, 14 Dec 2026 09:07:57 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 9929560D05;
	Mon, 14 Dec 2026 09:07:55 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A755F1F01824;
	Mon, 14 Dec 2026 09:07:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797239275;
	bh=ySx54Xxm8HnYqghIC1FDHaSO7pgDdGiCog5jRHTv/lU=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=Zjwd+dI4TxC82myKtQQuJvnyPkF2U39z1thxzUtFJvPGikhzGpMtTVtqkK6HAFzp6
	 9IRqqUoFF1EUTMX/TLL9fjWHO70lKxUILutc735pBhwFFRKeB7kU7JsTtJH7u0lr66
	 YTlGkqutfhM23n7RYgZEjJ5D0eWbdKyg1Kt4plsvzadJ7+vDB6rCBVHts9UASqFiTG
	 L+Mm0KGJydvXx3pHGUOFVncNoTu1mV38pocLvGetKOflE2j3FGNJK3w53Cf/hIYIO4
	 +kQt7cb40f/oTsysj/hSaCrXWnPvVhmuZhyXJ5xNDqLv/fTTiXNdzz3oRR4h8MFqii
	 pk3vSEWohX0kw==
Date: Mon, 14 Dec 2026 10:07:52 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
Cc: jakub.turek@elsta.tech, stable@vger.kernel.org, 
	kees+treewide@kernel.org, linux-serial@vger.kernel.org, gregkh@linuxfoundation.org, 
	soren.brinkmann@xilinx.com, jirislaby@kernel.org, linux-kernel@vger.kernel.org, 
	andriy.shevchenko@linux.intel.com, linux-arm-kernel@lists.infradead.org, michal.simek@amd.com
Subject: Re: [PATCH v2] serial: xilinx_uartps: register clk notifier after
 port setup
Message-ID: <20261214-cherubic-rousing-rook-4317a7@quoll>
References: <20261213-b118-v2-v2-1-d9883f7f5d4b@stu.pku.edu.cn>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <20261213-b118-v2-v2-1-d9883f7f5d4b@stu.pku.edu.cn>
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


On Sun, 13 Dec 2026 16:21:17 +0800, Yuanfu Xie wrote:
> clk_notifier_register() can run the rate-change callback before
> cdns_uart->port is assigned, so a clock change in that window
> dereferences NULL in cdns_uart_clk_notifier_cb().  Register the notifier
> after the port is set up.
> 
> Fixes: c4b0510cc157 ("tty: xuartps: Dynamically adjust to input frequency changes")
> Cc: stable@vger.kernel.org
> Signed-off-by: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
> ---
> Register the clock notifier only after the uart_port is set up.
> ---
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





