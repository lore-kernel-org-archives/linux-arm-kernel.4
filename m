Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7AFB8606A332
	for <linux-arm-kernel@archiver.kernel.org>; Fri, 18 Dec 2026 11:04:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=fGaWbUYM;
	dkim=pass (2048-bit key, unprotected) header.d=sang-engineering.com header.i=@sang-engineering.com header.a=rsa-sha256 header.s=k1 header.b=L1JUmaLI
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=GAzTaEqSbd7Z1pu0bDJ8PgP8h1ilbZmgNcNOPtqWCWw=; b=fGaWbUYMi0aMw772gPuSyFNocw
	/L2JyeFHvIMMPYVeV+RgkjriUcqK1b2pL4FXFacCSQaGROKzudtGvkfFHBmkg/7O7TWtvPeYs80B2
	UjAV8cQ2HbgTG6U5KlgDKC/sRgOIdho/NpuO35NkBKkXHr8tdIvEsWXvuKdME5W8l642kADHekd86
	ZKbnM0xE/HxJi1hfFxN2DYXV8QNEOr+YF/gRQQKo7NXzDhilOz60jiDzE882WunGi/V456M6J4emH
	wsGmnc9bOWm/f1McAuAWvBGtNUItNtXUuk1w3Anx0LmVtZi3jKAv/16dnhH88WpxcFktQu28lYIkP
	dttjt1Ag==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeVl6-000000026nQ-01r5;
	Fri, 18 Dec 2026 11:04:20 +0000
Received: from zeus03.de ([194.117.254.33] helo=mail.zeus03.de)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeVio-000000026XZ-0vNL
	for linux-arm-kernel@lists.infradead.org;
	Fri, 18 Dec 2026 11:02:11 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	sang-engineering.com; h=date:from:to:cc:subject:message-id
	:references:mime-version:content-type:in-reply-to; s=k1; bh=GAzT
	aEqSbd7Z1pu0bDJ8PgP8h1ilbZmgNcNOPtqWCWw=; b=L1JUmaLIrmek6YM2ZF8I
	54lxr9EUjvze6CMpxEh6fmK0QhdfzOYrDrzn1G9FWR3XUzktas18oLyfg5x3EF3/
	a4Zv6Hq/VVuiCvq6MJZCwReGdRz3LvQzB/l8ENAF8Xa/bxhFGiXXZBcTsmRtX50z
	M71uI42VjFFlCk9pX5NU6s82W3kRojgqWbt1e2L5ILuGalONfIfuP5U8xkGx8rDK
	UihgPVoGplU3O38CtA7YBBPEbhUS1YlOuXswyNyB/mGlh3VafxOHNpdlAfjmaNPJ
	k3PJr4QslJXlSHuWJFsNnhWiUMcmVHdgPGWzGP8o0cCEoc26lFSopzn0HEiNTFMz
	/w==
Received: (qmail 272074 invoked from network); 18 Dec 2026 12:01:54 +0100
Received: by mail.zeus03.de with ESMTPSA (TLS_AES_256_GCM_SHA384 encrypted, authenticated); 18 Dec 2026 12:01:54 +0100
X-UD-Smtp-Session: l3s3148p1@J9CWb+ZiVKQujnuQ
Date: Fri, 18 Dec 2026 12:01:53 +0100
From: Wolfram Sang <wsa+renesas@sang-engineering.com>
To: Marcus Folkesson <marcus.folkesson@gmail.com>
Cc: Michael Hennerich <michael.hennerich@analog.com>,
	Bartosz Golaszewski <brgl@bgdev.pl>,
	Andi Shyti <andi.shyti@kernel.org>,
	Andy Shevchenko <andriy.shevchenko@intel.com>,
	Bartosz Golaszewski <brgl@kernel.org>,
	Peter Rosin <peda@lysator.liu.se>, linux-i2c@vger.kernel.org,
	linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org
Subject: Re: [PATCH v13 1/8] i2c: core: add callback to change bus frequency
Message-ID: <ayUSoTEMwQutk5xz@shikoro>
References: <20261015-i2c-mux-v13-0-778a12cfe93b@gmail.com>
 <20261015-i2c-mux-v13-1-778a12cfe93b@gmail.com>
 <ayGwnoIZA94appxy@shikoro>
 <ayUPzwC-HyvIcDFu@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <ayUPzwC-HyvIcDFu@gmail.com>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261218_030200_846692_C08145ED 
X-CRM114-Status: GOOD (  19.48  )
X-Spam-Score: -2.1 (--)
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
X-Spam-Status: No, score=-7.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, Dec 18, 2026 at 11:49:51AM +0100, Marcus Folkesson wrote:
> On Tue, Dec 15, 2026 at 10:26:54PM +0100, Wolfram Sang wrote:
> > > +	u32 clock_Hz;			/* bus clock speed */
> > 
> > If the comment needs to explain the variable, then the variable name can
> > probably be improved. I think this is the case here. 'clock' can mean a
> > lot of things, what about 'bus_speed_hz'? I know that DT uses
> > 'clock-frequency' but I was never happy with that name. It sadly was
> > already defined back then. I also understand that this rename will be
> > quite intrusive to your patches because some local variables later are
> > also named "clock". But I think it will make maintenance in the future
> > easier.
> 
> Just to be sure before I start with the renaming;
> Is bus_speed_Hz with capital H is okay for this subsystem or do you prefer
> _hz?

I personally prefer _hz but if there is a tree-wide movement to _Hz, I
will not object.

I am soon finished reviewing patch 3, and that should be all for this
series, then.


