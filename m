Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A7313606A321
	for <linux-arm-kernel@archiver.kernel.org>; Sun,  6 Dec 2026 21:47:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=ZKtLcbKw;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YcxyNlf2
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:References:In-Reply-To:Message-ID:Subject:Cc:To:
	From:Date:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=/iZfMdnecTH4HKvrCtaSwJGOte7vKL69YGIHXObYEpw=; b=ZKtLcbKwFvc8Fj
	I38LHrHpEv4yI6O10sxyx9L1RNRJTDvfD7c6GiVlslDwLgd+bZjZueMvV6L/8M0UHABKhv30ouZVI
	+2KF+VqL49cqMQ1LXkLUZiTPRycByy9L5Z9HB7GQHHzn3cesHUcOqDc1nv729oE8v73koWdcEnSG1
	3HJjtzY1x8LiHb/WkjJjGHjwynJZ1GKV4DZJQEQH0S6YcXr4F/uH3+NfSqmqbmLiYGMDslrNPia5a
	vGOVZ9JYt2SFusoKwdmjSbN2uOBiF21FAqIUFZTVt0fQ4TqfJv2GzOXLGqFc6anbUyeMMr1mkev4R
	1/tWL33o/GKHTA2uelwA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaK57-00000004870-3FYS;
	Sun, 06 Dec 2026 21:47:41 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaK56-0000000486l-2ux7
	for linux-arm-kernel@lists.infradead.org;
	Sun, 06 Dec 2026 21:47:40 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id A49D0601EE;
	Sun,  6 Dec 2026 21:47:39 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 53EA11F0092B;
	Sun,  6 Dec 2026 21:47:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796593659;
	bh=/iZfMdnecTH4HKvrCtaSwJGOte7vKL69YGIHXObYEpw=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=YcxyNlf2y6cg7Urysr91+vYcBtmIFJnxts7haUI9v9glddSCk7LgRMxKteykJ6YqJ
	 M2gzR4R4vDwHjQg+oaMi49MbggZo8uqi6DWY2YNroAMjvpCx3EGgnwyJNoNOvv1xuM
	 DRV+oqdjWlRhtHxNwTdcEH0vLbcFkR7zolvYO9HLTQMuOCM1f5yF8spkfwcbwBpUUP
	 m0izKk6YMf0/sfU9xqA5Rm8NuFGduhVMnm6Qlzy/J98Rvwdp5eOreNdfVpNmcVxSF/
	 6b2fOeP7KbBdBOHMbkc29nL/O1YVHvuWDEhrYW+oXgG/szSYRW9vP2sSyHtSrQAuyz
	 My8NVLN2eEG8w==
Date: Sun, 6 Dec 2026 21:47:31 +0000
From: Jonathan Cameron <jic23@kernel.org>
To: Abdelnasser Hussein <abdelnasserhussein11@gmail.com>
Cc: David Lechner <dlechner@baylibre.com>, Nuno =?UTF-8?B?U8Oh?=
 <nuno.sa@analog.com>, Andy Shevchenko <andy@kernel.org>, Nicolas Ferre
 <nicolas.ferre@microchip.com>, Alexandre Belloni
 <alexandre.belloni@bootlin.com>, Claudiu Beznea <claudiu.beznea@tuxon.dev>,
 Maxime Ripard <mripard@kernel.org>, Greg Kroah-Hartman
 <gregkh@linuxfoundation.org>, u.kleine-koenig@baylibre.com,
 linux-iio@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
 linux-kernel@vger.kernel.org, stable@vger.kernel.org, Joshua Crofts
 <crofts@kernel.org>, Andy Shevchenko <andriy.shevchenko@intel.com>
Subject: Re: [PATCH v6 0/8] iio: adc: at91_adc: fix NULL trigger dereference
 and convert to devm
Message-ID: <20261206214731.793486ae@jic23-hlaptop>
In-Reply-To: <20261203-at91-adc-v6-v6-0-bfa754299f54@gmail.com>
References: <20261203-at91-adc-v6-v6-0-bfa754299f54@gmail.com>
X-Mailer: Claws Mail 4.4.0 (GTK 3.24.52; x86_64-pc-linux-gnu)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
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
X-Spam-Status: No, score=-7.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_SANE_2 autolearn=no autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, 03 Dec 2026 19:30:04 +0200
Abdelnasser Hussein <abdelnasserhussein11@gmail.com> wrote:

> This series fixes a NULL pointer dereference during trigger teardown in
> at91_adc and modernizes the driver to use firmware-agnostic property
> APIs and device-managed (devm) resources.
> 
> When the "atmel,adc-use-external-triggers" property is omitted from the
> Device Tree, at91_adc_trigger_init() leaves external trigger slots in
> st->trig as NULL. Patch 1 provides a minimal fix in at91_adc for easy
> backporting to stable kernels, while the subsequent patches modernize
> the driver and convert it to devm_* APIs (removing the manual teardown
> code and the st->trig array altogether).

FWIW I took a look and had nothing to add to Andy's thorough review.
So hopefully we should be good to go for v7 with those minor changes.

thanks,

Jonathan


