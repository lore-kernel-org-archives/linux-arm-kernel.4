Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 85C9F606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 14 Dec 2026 16:36:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=X+ZUlph9;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=ZeaQ8P0E
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=xKbiDp9BjN2YDygbnIk9+HWI8+W9j4XOyK0wemHSysw=; b=X+ZUlph9dC4j3abXiUncpoejUV
	gOkhSlfldPcTW98Ov2dSseSyChL4y7MyWKx8ryjl1E88jISx7VSnkXwfCvmgNX9WF+kvBgx7THktb
	36ckiBwlEH4lGHETRlF7uBx6dLRk3FNlfJatVuN1gvy9mBWO0l+NS3lbOX2z0m3zBFAF+kMzLvxqQ
	xYd/az9C/W6JJjiIi9UMWjDolrfJfTPmz+7Az4RSBXjagRIL3Cxzm9UIH3fqtKjx9rdwUCzq/Vgs5
	1GTAwoK8+yyG9USp7c4vx+WlRr7umDNITxrG3hXa6ID5w1Mh80r6Dd2wZ7J8Im2d/KF1hBxbhwNCS
	kATI5R5A==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd91v-00000008DS4-2f4j;
	Mon, 14 Dec 2026 16:36:03 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd91u-00000008DRT-0X8U;
	Mon, 14 Dec 2026 16:36:02 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id ED80E622B6;
	Mon, 14 Dec 2026 16:36:00 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F29971F00936;
	Mon, 14 Dec 2026 16:35:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797266160;
	bh=xKbiDp9BjN2YDygbnIk9+HWI8+W9j4XOyK0wemHSysw=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=ZeaQ8P0EZM9jasdlvoseSZwXCmXYYr9v7yhSq/+Cat5+m4OgfGxc9tie2OY1SDeJc
	 KTjOx2ltfkuMMKRxgtL4rUBGrkoQEI/7QkIRKFbhxHIfFsAh+gbny0xo4SZUKSbudA
	 FLiypCAf2CiQZh4PxpyzRyzV3xCaF+DiKw0jTceg=
Date: Mon, 14 Dec 2026 17:29:05 +0100
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: Igor Velkov <iav@iav.lv>
Cc: sashiko-reviews@lists.linux.dev, Jiri Slaby <jirislaby@kernel.org>,
	Neil Armstrong <neil.armstrong@linaro.org>,
	Kevin Hilman <khilman@baylibre.com>,
	Jerome Brunet <jbrunet@baylibre.com>,
	Martin Blumenstingl <martin.blumenstingl@googlemail.com>,
	linux-serial@vger.kernel.org, linux-amlogic@lists.infradead.org,
	linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH] serial: meson: Restore the port after hibernation
Message-ID: <2026121445-linguini-book-fc32@gregkh>
References: <20261213-b4-meson-uart-pm-v1-1-af88955dc669@iav.lv>
 <sashiko-outbox-267213@kernel.org>
 <20261213-re-sashiko-meson-uart-pm-v1@iav.lv>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261213-re-sashiko-meson-uart-pm-v1@iav.lv>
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
X-Spam-Status: No, score=-7.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Sun, Dec 13, 2026 at 09:46:56PM +0000, Igor Velkov wrote:
> 1 (startup() before the line settings): the serial core uses the same
> order on every open, uart_port_startup() calls startup() and then
> uart_change_line_settings(), and startup() set TX_INT_EN before this
> patch. Not changed here.
> 
> 2 (clocks): pclk, xtal and baud stay enabled, as before. The kernel that
> loads the image enables them when it probes the UART. Gating them in
> suspend is a separate change.
> 
> 3 (TX after a restore with no_console_suspend): right, the core skips
> start_tx() there; queued bytes go out with the next write. Not changed
> here.
> 
> 4 (start_rx() on a closed console): right. v2 will touch AML_UART_MISC
> and RX_INT_EN only for an initialized port, and reset the RX FIFO and
> clear the error bits before enabling the interrupt.
> 
> 5 (TX_EN): only startup() and the console setup write it, and nothing
> clears it; it read 1 after every restore here. Not changed.
> 

This email makes no sense at all to me, always use proper context and do
not let a LLM send emails on your behalf :(

