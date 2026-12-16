Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 79772606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Wed, 16 Dec 2026 15:13:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Qc6pFyMY;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ejQb/uNH
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:
	Content-Transfer-Encoding:Content-Type:MIME-Version:References:Message-ID:
	Subject:Cc:To:From:Date:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=eIOVC+H5HgYL/u3mEw4cpYwATwk9belNN+m2YYuJRes=; b=Qc6pFyMYJ5k1G18bEX+FJxxfxa
	rBfKLBE+4RVxIkC5Nbnr1pmoycd+0ui+MeebeEuk/6v/1RIvbbHHGLQVEYF+sV1pGRGECpaGlkRzP
	ySbTJMRAB/BafPJgpzfg/5d7PAaPFvYLkTWMZfYDOZ5s27WkknyodpVzqlJ74J4wWvgu7w4/3kiJM
	msyElG9qtr45oOoowfD6as0yy+A/+HNj0zqo0x4FFu4ynpVUgydfjavoDHrow99+j2BAbB7+O25xE
	zHOguVEUcaJ6FVKHp7mFcrjy6ItRHtcE/lzAGmBvSvQ2hmXNRuuY7XVglrjjscI/FZuH9SrYryz49
	UNQYm7Ow==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdqhE-0000000E9kf-18vY;
	Wed, 16 Dec 2026 15:13:36 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdqhC-0000000E9kW-0OU2
	for linux-arm-kernel@lists.infradead.org;
	Wed, 16 Dec 2026 15:13:34 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id D3006405E0;
	Wed, 16 Dec 2026 15:13:33 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D898C1F01567;
	Wed, 16 Dec 2026 15:13:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797434013;
	bh=eIOVC+H5HgYL/u3mEw4cpYwATwk9belNN+m2YYuJRes=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=ejQb/uNH2FZURB8G94J7OpxqkKxUeG+AHZ9ooc1Fi2TQNzoFv9JyFgcDaV83Fjs+4
	 FV1uuQZcILt9sarQZuRMQAKLifKS4k2eehy5SCAwIXoarqUoezzBDvdDYb5EZ+JdRp
	 rsPQVBwViNv2liO5msrwg0upzBg+leUakMVUq6n6pVOluMkY94SulEyMWHjvGqugLo
	 WwRCtfWxhTNbiBPQml52wt8wY/sCrG/BEZUvHcn6fcwRgTwbGe6sHVYjw7z3VEwkN4
	 U98dYTeIrwhqI1MYYipbZqIG+Kdzyq8vK6RlQKuFKM999VQRT1KXZ6J5TcKcCWK4eT
	 8E/9MGA+hogRQ==
Date: Wed, 16 Dec 2026 15:13:26 +0000
From: Lee Jones <lee@kernel.org>
To: Ulf Hansson <ulf.hansson@oss.qualcomm.com>
Cc: Linus Walleij <linusw@kernel.org>, Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	William Zhang <william.zhang@broadcom.com>,
	Anand Gore <anand.gore@broadcom.com>,
	Kursad Oney <kursad.oney@broadcom.com>,
	Florian Fainelli <florian.fainelli@broadcom.com>,
	Rafal Milecki <rafal@milecki.pl>,
	Broadcom internal kernel review list <bcm-kernel-feedback-list@broadcom.com>,
	Stephen Boyd <sboyd@kernel.org>,
	Brian Masney <bmasney+clk@redhat.com>,
	Jerome Brunet <jbrunet+clk@baylibre.com>,
	Guenter Roeck <linux@roeck-us.net>,
	Philipp Zabel <p.zabel@pengutronix.de>,
	Jonathan Corbet <corbet@lwn.net>,
	Randy Dunlap <rdunlap@infradead.org>, Ulf Hansson <ulfh@kernel.org>,
	Benjamin Larsson <benjamin.larsson@genexis.eu>, mfd@lists.linux.dev,
	devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
	linux-clk@vger.kernel.org, linux-hwmon@vger.kernel.org,
	linux-pm@vger.kernel.org, Brian Masney <masneyb@kernel.org>
Subject: Re: [GIT PULL] Immutable branch between MFD, Clk, HWMON, PM Domain
 and Reset due for the v7.5 merge window
Message-ID: <20261216151326.GR87716@kernel.org>
References: <20261122-xg6846b-bcmbca-xrdp-reset-v6-0-bf2104a25095@kernel.org>
 <20261211090722.GH49569@kernel.org>
 <CAPx+jO_QBusehuKJ8WJHxBZwHLW-ev+41SQkUTToF-UsbfTBgQ@mail.gmail.com>
 <CAD++jLkAAPt5Zjc8FjaFrKwVXmo-GfsK_5gJpT0PeUPwMqs5DA@mail.gmail.com>
 <CAPx+jO8yNPnn3CHRj-+_FeSivOk44Vd-DEzgTE9P98vAKRaxMw@mail.gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <CAPx+jO8yNPnn3CHRj-+_FeSivOk44Vd-DEzgTE9P98vAKRaxMw@mail.gmail.com>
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
X-Spam-Status: No, score=-7.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, 11 Dec 2026, Ulf Hansson wrote:

> On Fri, Dec 11, 2026 at 2:16 PM Linus Walleij <linusw@kernel.org> wrote:
> >
> > On Fri, Dec 11, 2026 at 12:29 PM Ulf Hansson
> > <ulf.hansson@oss.qualcomm.com> wrote:
> >
> > > Alright, so it looks like you decided to pick up the bcm pmdomain
> > > changes as well. I still don't have anything queued for that, so this
> > > should be fine as is.

What's what happens when I see Acked/Reviewed tags in MFD sets. :)
> > >
> > > Rather than pulling this, I will just defer to queue anything for the
> > > bcm pmdomain until the next release cycle, to make sure we prevent
> > > conflicts.
> >
> > The driver is pretty simplistic so I don't foresee any urgent fixes
> > for it this year.
> 
> With AI, I'm sure one can find something. :-)
> 
> >
> > Maybe this was the first MFD driver with a power domain cell?
> 
> We have more I think, but usually it's better suited to use an
> auxiliary device/bus, at least if it's the same device node that is
> being shared.
> 
> >
> > I'm kind of used to Lee's large-ish immutable branches since there
> > are often GPIO and pin control in the MFDs. If I see conflicts or
> > new development I just take a deep breath and pull it all in and
> > put some fixes on top.
> 
> To me it is case by case, depending on how much there is going on for
> the driver in question. If much, it's better to get an immutable
> branch with only the minimal dependent parts.
> 
> >
> > The only problem is that all the other commits from that branch
> > end up in my shortlog in the pull request to Torvalds, but I usually
> > just write that in my pull request letter and that's fine.

Thanks chaps.  Let me know if you need anything else.

-- 
Lee Jones

