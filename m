Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B1068606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Wed, 16 Dec 2026 14:37:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=u9+pnv6Y;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ikdwkgws
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=u6I4AIjjn4nocUVQ6CTGh6FKUI1dhT/wjtO/fVLmhFI=; b=u9+pnv6Yj4ChQcH6QOwNjSH0pk
	/P7W8+/iWhWkDodeF8rTZ9dztkQCxCi3wtsYfNLtzwAlYmmTz9osl3y+st2GjIlO1xmWWvcVtEe0M
	rzHHmu+libZ1cddeEPFR8kk3TXL+YN+u5xWOApuhRzJZhaUwoNCOO0IiihfhLOdaYA9m+1qsQEJ6r
	MmpRKSa0j2LplonYE60Qv0D24pllVFmTslXcy8lFy2Tdv3upeLbDVLlleGo8IWUTNv7pqdxO6s+Ta
	GQEa1wOP17tdh1P+Dl48xzvaS19qRJwRkN+10PVfnJzM8YBiAllZUfLFodoh3LDEpyYW8vIUWcoP+
	VWYLSGog==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdq81-0000000E2zi-1dFs;
	Wed, 16 Dec 2026 14:37:13 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdq80-0000000E2zP-02Tx
	for linux-arm-kernel@lists.infradead.org;
	Wed, 16 Dec 2026 14:37:12 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with UTF8SMTP id 7D59F43E6C;
	Wed, 16 Dec 2026 14:37:11 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id 868D91F0156A;
	Wed, 16 Dec 2026 14:37:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797431831;
	bh=u6I4AIjjn4nocUVQ6CTGh6FKUI1dhT/wjtO/fVLmhFI=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=ikdwkgwsdIsUuZTW8ydz3b98ildmTv99RVnNcgA2vaf+PuYgJX3iggZgE8oyshqMr
	 jncZgITVFH3F3xK17bgZSV3ZfYiQ7cKkz/c/3ABJDBaOGk6VRK2lUIG6t93MIdieaA
	 j0Ppt55Jln/tMeUsyC/CQAZzjQTnsz0KShQwiDdoRquIqRPJmGqVE7XeSzPs4v2Brz
	 6PVUlm4imilUPiQRPoiUye199U61fslyffxREhzILWwK2562rMhNf7LXFHIKs7tAVZ
	 msAInKifGUDbPyS2fiSF1N1BS2MxmS5gVP6pIdAY8g+jUGgmUdtAT7RZNtk2qdXEJl
	 a5UQf+VyA7PMg==
Date: Wed, 16 Dec 2026 15:37:07 +0100
From: Bartosz Golaszewski <brgl@kernel.org>
To: Arnd Bergmann <arnd@arndb.de>
Cc: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>, 
	Linus Walleij <linusw@kernel.org>, Chen-Yu Tsai <wenst@chromium.org>, 
	Catalin Marinas <catalin.marinas@arm.com>, James Clark <jjc@jclark.com>, Will Deacon <will@kernel.org>, 
	Thorsten Leemhuis <regressions@leemhuis.info>, Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
	linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org, 
	"open list:GPIO SUBSYSTEM" <linux-gpio@vger.kernel.org>, stable@vger.kernel.org
Subject: Re: [PATCH] gpio: shared-proxy: make the module built-in if building
 the onboard USB hub
Message-ID: <abb3foljdga6bdhhicsixgp6jj5mh2s5dytuprjgs76whimlgj@aazyg6weu7xw>
References: <20261211-gpio-shared-proxy-kconfig-usb-onboard-v1-1-32a31f744ddf@oss.qualcomm.com>
 <35af0b6f-1c9e-4907-bc2f-717e44525490@app.fastmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <35af0b6f-1c9e-4907-bc2f-717e44525490@app.fastmail.com>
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
X-Spam-Status: No, score=-12.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, Dec 11, 2026 at 02:34:28PM +0100, Arnd Bergmann wrote:
> On Fri, Dec 11, 2026, at 14:17, Bartosz Golaszewski wrote:
> > ---
> > FWIW this could work as the alternative to reverting "arm64: enable
> > HAVE_SHARED_GPIOS for all ARM64 platforms" but that ship seems to have
> > sailed...
> 
> Right, I'm about to send the pull request for that, but I agree
> we should fix it properly for the merge window and go back to
> having it enabled unconditionally.
> 
> > --- a/drivers/gpio/Kconfig
> > +++ b/drivers/gpio/Kconfig
> > @@ -2224,6 +2224,7 @@ config GPIO_SIM
> > 
> >  config GPIO_SHARED_PROXY
> >  	tristate "Proxy driver for non-exclusive GPIOs"
> > +	default y if USB_ONBOARD_DEV
> >  	default m
> 
> I see that this only changes the default, but still leaves =m
> as a valid option regardless of GPIO_SHARED_PROXY.
> 
> What I have not been able to figure out yet is what exactly
> happens with USB_ONBOARD_DEV=m GPIO_SHARED_PROXY=m, does
> that end up working through deferred probe?
> 
> If it does, then I think this version would be more reliable:
> 
> diff --git a/drivers/usb/misc/Kconfig b/drivers/usb/misc/Kconfig
> index 91b62acb537b..ec817a1f7beb 100644
> --- a/drivers/usb/misc/Kconfig
> +++ b/drivers/usb/misc/Kconfig
> @@ -335,6 +335,7 @@ config BRCM_USB_PINMAP
>  config USB_ONBOARD_DEV
>  	tristate "Onboard USB device support"
>  	depends on OF
> +	select GPIO_SHARED_PROXY if GPIO_SHARED

I think you meant "if HAVE_SHARED_GPIOS"? In any case: I prefer the
version below.

>  	help
>  	  Say Y here if you want to support discrete onboard USB devices
>  	  that don't require an additional control bus for initialization,
> 
> Or for the same effect but avoiding the select: 
> 
> diff --git a/drivers/gpio/Kconfig b/drivers/gpio/Kconfig
> index 55e4280029d8..894349fd3286 100644
> --- a/drivers/gpio/Kconfig
> +++ b/drivers/gpio/Kconfig
> @@ -2172,7 +2172,8 @@ config GPIO_SIM
>  	  driver.
>  
>  config GPIO_SHARED_PROXY
> -	tristate "Proxy driver for non-exclusive GPIOs"
> +	tristate "Proxy driver for non-exclusive GPIOs" if !USB_ONBOARD_DEV
> +	default y if USB_ONBOARD_DEV=y
>  	default m
>  	depends on GPIO_SHARED || COMPILE_TEST
>  	select AUXILIARY_BUS
> 
>      Arnd

Yes, this looks better. Do you want to send a patch since this is your
idea?

Bart

