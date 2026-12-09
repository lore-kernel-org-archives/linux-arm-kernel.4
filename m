Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1551C606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Wed,  9 Dec 2026 15:16:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=r2oNbGz9;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=F38DOCkZ
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=twjlWxTwcljUpuyiPTapTICwfQfQvjvGTzdSPPrhMBo=; b=r2oNbGz9LERW7zQN/VXDDWRf9e
	XOfM75FnWaRV9oBPSwvw78J8tNweGpkQ3xTu9oco5o7m9qe2QEU75xmdjHts9auBed2iSHbGx7xAS
	KaLXcsb+lZWgY5tcUJ2RIWu+gIFyz9azyIIFgBRUswq1wb6ZA/CLjf4kEErljziZFrTMt7MUSoGdD
	6x+6vZhovzkeq5p1zSbc7LUYKPyX/kw7gmlVeXW0RdG2pTLH7a3YPJKw1Ts+i+VF9n2GHJr4ZZA8r
	N9K6P4iCeAGkF5f0YNS3xkdCjW2PiK/tN1X7KqjLX24U++fERyj5rPPTKZ5PAU7A9daAQ/u5t3Mol
	LVgr2ZdQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbJOw-0000000CPZ3-3lNf;
	Wed, 09 Dec 2026 15:16:14 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbJOv-0000000CPYX-0lxO
	for linux-arm-kernel@lists.infradead.org;
	Wed, 09 Dec 2026 15:16:13 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with UTF8SMTP id 609B3450B4;
	Wed,  9 Dec 2026 15:16:11 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id 5EFD61F00A10;
	Wed,  9 Dec 2026 15:16:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796829371;
	bh=twjlWxTwcljUpuyiPTapTICwfQfQvjvGTzdSPPrhMBo=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=F38DOCkZrxRjgdeAWnVP7yoewnY2iXAQcbwbjfbVAQgOGLvsJdQ9a4Eu90sYSBOtl
	 QQGQhfJ71adM4yv8Vayi1wmL8E03BfHpCBHuqp/cbJ3rSZtAobI7BQfVYimbSnxra5
	 zA7skAbC0gmTQ/szAmp/dRvrAhUPu001lO4i3CsHWtEZp3Sq00q6rh4loc9UB9v83n
	 GO23lSldelCxIpvBPhdrAOOF9Bl1LYXMSvPLAfpd6hKHwVOlQ5/GiKZMZqUQo2CXHl
	 ZvuTkvc6i++gL2D3QYdF8Of8WysvDcf1qI4Rx6VO1pOTNKP1QvHB7AHJOk/i0/k76f
	 Rm63hhsvF4FmA==
Date: Wed, 9 Dec 2026 16:16:07 +0100
From: Bartosz Golaszewski <brgl@kernel.org>
To: Andy Shevchenko <andriy.shevchenko@linux.intel.com>
Cc: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>, 
	Linus Walleij <linusw@kernel.org>, Lee Jones <lee@kernel.org>, linux-gpio@vger.kernel.org, 
	linux-arm-kernel@lists.infradead.org, Jacky Huang <ychuang3@nuvoton.com>, 
	Shan-Chun Hung <schung@nuvoton.com>
Subject: Re: [PATCH v2 0/4] gpio: Unify the GPIO controller node check
Message-ID: <3gmbzyws2milstwis7eqjzef6ynbjnielvhmn7a25t6r5do35s@2zk4b7agffig>
References: <20261208184412.470788-1-andriy.shevchenko@linux.intel.com>
 <s6a7nuzcqxrlw7qgfogdk5bit45nhuw2naflrmzutw6gzpit63@k4bf4rdks7id>
 <axlsdGiciYDpL2JM@ashevche-desk.local>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <axlsdGiciYDpL2JM@ashevche-desk.local>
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
X-Spam-Status: No, score=-6.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, Dec 09, 2026 at 04:57:56PM +0200, Andy Shevchenko wrote:
> On Wed, Dec 09, 2026 at 03:26:43PM +0100, Bartosz Golaszewski wrote:
> > On Tue, Dec 08, 2026 at 07:35:09PM +0100, Andy Shevchenko wrote:
> > > There are handful of drivers perform the same check in different variations
> > > over and over with a potential to make subtle mistakes. Unify the check by
> > > providing a new helper and convert a few users as an example.
> > > 
> > 
> > Does this series have any dependencies? Sashiko failed to apply it. It
> > looks good to me but I'd like the clanker to sign off anyway.
> 
> Yes, it was written in the changelog. And seems you applied that dependency
> already. Do you know if it's possible to restart Sashiko?
>

Arguably it wasn't written very clearly ("based on"?). I suggest using
b4 dependencies.

And no, I didn't know I can restart Sashiko. How do I do it?

Bart

