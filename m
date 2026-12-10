Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 85CA6606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 10 Dec 2026 09:08:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=uZqOY37S;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ouRXB374
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=UDzSQR7GyRXkFGDLY9/FcaXqPLELhu3UTWjTsfokcS4=; b=uZqOY37Sml31ZyXt8BsWhUoHBC
	0wp6CtBKhft/0qRa001cFyz8N0keIL4KnU+RypZCT/n3HNu7emZ/Q8AfKgeyxsPuxPU9iWzO+3gAp
	pqn+CLXKiamnQNrguim7xUGxThpy0sEWvYafJPLIqkHEHi8dWqeelIlgAswS5TsiKK7td3jVr7/Rd
	Ute6M9kM7py8deOveV5Wk9a+mgOWPa1bJgrb66jLYFeKWBTXxHPPnb6PaB4AzO42Zdo80E7+et336
	mzQCXQ1TWMfOm5QTvwi9pz5TpHYXpb+SMzHncUY+F7j82DIQcf6f8USKP/EMf/qajzbZq/LkN8d/H
	w1NN/TLw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xba8L-0000000EH2S-2FMr;
	Thu, 10 Dec 2026 09:08:13 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xba8I-0000000EH1M-1a3I
	for linux-arm-kernel@lists.infradead.org;
	Thu, 10 Dec 2026 09:08:11 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with UTF8SMTP id 9D2196138A;
	Thu, 10 Dec 2026 09:08:09 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id 724F51F0092B;
	Thu, 10 Dec 2026 09:08:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796893689;
	bh=UDzSQR7GyRXkFGDLY9/FcaXqPLELhu3UTWjTsfokcS4=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=ouRXB37420CYbmKgzF3qVazld8fLj4HekYOuODi/2vbXwQj86X44VPk1GNpQ2VcfK
	 ShTXpehighby20Yii2qnc7Wikm9uUVCpR3qlcIU+VN2onnd3TJYtOy7xiPUW8zJfOx
	 DWDgD0Bu1vfcujYvQTVavEe58hV1cF9+PyQsO4GoHBol1hLuJ+i9S+TZshqLDLpYVs
	 rufr8Rgtv7GYLyry+HAyEabUM9ohFZdOissDgPxPEzilNxXjLEfKjKtPnsbdpTsYIo
	 zv2SWowZJ9LFetwDqoecjiuzTChIzXwSdMJ2xagn5otQgFsgmjvN9DiGSjZ0qFboXA
	 RNYwslSTEWY4g==
Date: Thu, 10 Dec 2026 10:08:05 +0100
From: Bartosz Golaszewski <brgl@kernel.org>
To: Andy Shevchenko <andriy.shevchenko@linux.intel.com>
Cc: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>, 
	Linus Walleij <linusw@kernel.org>, Lee Jones <lee@kernel.org>, linux-gpio@vger.kernel.org, 
	linux-arm-kernel@lists.infradead.org, Jacky Huang <ychuang3@nuvoton.com>, 
	Shan-Chun Hung <schung@nuvoton.com>
Subject: Re: [PATCH v2 0/4] gpio: Unify the GPIO controller node check
Message-ID: <cjejuqsabb2pdv7qaxm636oeb4hc2svogm5dloygcykap6lsvv@e5l5smypg2it>
References: <20261208184412.470788-1-andriy.shevchenko@linux.intel.com>
 <s6a7nuzcqxrlw7qgfogdk5bit45nhuw2naflrmzutw6gzpit63@k4bf4rdks7id>
 <axlsdGiciYDpL2JM@ashevche-desk.local>
 <3gmbzyws2milstwis7eqjzef6ynbjnielvhmn7a25t6r5do35s@2zk4b7agffig>
 <axppidbfBJ6fZN4S@ashevche-desk.local>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <axppidbfBJ6fZN4S@ashevche-desk.local>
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

On Thu, Dec 10, 2026 at 10:57:45AM +0200, Andy Shevchenko wrote:
> On Wed, Dec 09, 2026 at 04:16:07PM +0100, Bartosz Golaszewski wrote:
> > On Wed, Dec 09, 2026 at 04:57:56PM +0200, Andy Shevchenko wrote:
> > > On Wed, Dec 09, 2026 at 03:26:43PM +0100, Bartosz Golaszewski wrote:
> > > > On Tue, Dec 08, 2026 at 07:35:09PM +0100, Andy Shevchenko wrote:
> > > > > There are handful of drivers perform the same check in different variations
> > > > > over and over with a potential to make subtle mistakes. Unify the check by
> > > > > providing a new helper and convert a few users as an example.
> > > > 
> > > > Does this series have any dependencies? Sashiko failed to apply it. It
> > > > looks good to me but I'd like the clanker to sign off anyway.
> > > 
> > > Yes, it was written in the changelog. And seems you applied that dependency
> > > already. Do you know if it's possible to restart Sashiko?
> > >
> > 
> > Arguably it wasn't written very clearly ("based on"?). I suggest using
> > b4 dependencies.
> > 
> > And no, I didn't know I can restart Sashiko. How do I do it?
> 
> It seems no button for that, need to send a new version.
>

Ah, I misread it as you knowing this can be done, not a question.

No, I don't think it can be done, even when I'm logged in, there's no
option for it. Please resend once your dependencies are in next.

Bart

