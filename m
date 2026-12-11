Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C6FED606A331
	for <linux-arm-kernel@archiver.kernel.org>; Fri, 11 Dec 2026 13:16:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=jSLdXw2H;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gsUIJDZr
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:Cc:To:Subject:Message-ID:Date:From:In-Reply-To:References:
	MIME-Version:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=iqcQducD5lnwxJYXS+m1SrPqpC2sNdQXaq6PKmTK3xA=; b=jSLdXw2HNHyo95
	GCVowz8JW4cMVETEsGKj3VpBjNilmisPoOMICkHkgvKEvKbfZ/KwnEyvWuDdA74pUuoOWUZEAMpdo
	vkT3i34GJdHgktAYUmu+OVBy+BcAxCHh3EE+xV/MZlm82LZ9VdB6+m26h65q7inX/Q2zXDAY/ohvb
	Qrh/LwP3EMuPKhFJ4IfmovloFxmp0B5Rt56Mi5yGSw/r5d2pDZnWRLCsgOOF/oMk9C7cvsOeEZwOc
	LwpJTdvdVZsl+VxcjcuPZfRq1lTaY6eXwvY2cNTbIKJblyqhSFzZclcR83nUsxuyp5z6LwSfq4e2w
	oFqgUT9i1ccWFNzDYmdw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xc0U0-00000000mXR-3EXz;
	Fri, 11 Dec 2026 13:16:20 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xc0Tz-00000000mXF-1vXl
	for linux-arm-kernel@lists.infradead.org;
	Fri, 11 Dec 2026 13:16:19 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 215BB44756
	for <linux-arm-kernel@lists.infradead.org>; Fri, 11 Dec 2026 13:16:19 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F3E431F00A1E
	for <linux-arm-kernel@lists.infradead.org>; Fri, 11 Dec 2026 13:16:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796994979;
	bh=iqcQducD5lnwxJYXS+m1SrPqpC2sNdQXaq6PKmTK3xA=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=gsUIJDZrH+QOR0UsSbAB6f6IFOtQyM0yCGHYa1ZiIW8MHgFSx6CpXXJBodK7sNBBb
	 fsIy3k+mYxiDksmnj5u+Vp2jKMFhnomF+2b1TGu+oWvNKSIbgHBjgAOrAtjS7YW2OU
	 xe+vDjwMIh+PMuaIZYb2rnqHjvxjKnmqzK2rd1ff8dm6PwVy/yrhJ1AMYJaW7SKaeo
	 6DKDwhF+9lSYxMuxYt4UdLK0Ve/2PsXdcjqCOJ8SdPSgxx92xH1ZI/CK1e/sEAM6tq
	 SyURYLvD3gOx/XBgsm4GRjSeAX97QFlm747y1SE27YiAlkJvA95L8+JPKm6HUOGeYc
	 IMa9xRuBJiJKw==
Received: by mail-lj1-f174.google.com with SMTP id 38308e7fff4ca-3b03fc6c85aso5350321fa.3
        for <linux-arm-kernel@lists.infradead.org>; Fri, 11 Dec 2026 05:16:18 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErFK3ijMEFMlSqlMcLu9QIXWnnfsjSmm17WG0iTseZ47y1G2G7v4xNHZtwy7xUIOjUFe5QKPTh4MgC7vWHMdEO5/@lists.infradead.org
X-Gm-Message-State: AB4q+uE98oiXsP4snIxHf368IrXHmigDFXn9Znbw3au24HJPLYO7Q6lU
	0xmlfwtNAkCqZkv4dN8NUG05WvFT85pgu6M7WltAl9Sf1TT5/ppXrcy42GzrkwAteaXle2Kk1xr
	I4OoKDh3/MH8cv/7lReKXl3FxKHeaXwM=
X-Received: by 2002:a05:6512:b94:b0:5c3:99f8:fb6d with SMTP id
 2adb3069b0e04-5c50552ac61mr614256e87.22.1796994977707; Fri, 11 Dec 2026
 05:16:17 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261122-xg6846b-bcmbca-xrdp-reset-v6-0-bf2104a25095@kernel.org>
 <20261211090722.GH49569@kernel.org> <CAPx+jO_QBusehuKJ8WJHxBZwHLW-ev+41SQkUTToF-UsbfTBgQ@mail.gmail.com>
In-Reply-To: <CAPx+jO_QBusehuKJ8WJHxBZwHLW-ev+41SQkUTToF-UsbfTBgQ@mail.gmail.com>
From: Linus Walleij <linusw@kernel.org>
Date: Fri, 11 Dec 2026 14:16:04 +0100
X-Gmail-Original-Message-ID: <CAD++jLkAAPt5Zjc8FjaFrKwVXmo-GfsK_5gJpT0PeUPwMqs5DA@mail.gmail.com>
X-Gm-Features: Aa3M54qLbrNjaDvMPBa0nmDK9QxNSyGb3gx6oOv3nIPKmMgGdqQMVXgKNBSMvVg
Message-ID: <CAD++jLkAAPt5Zjc8FjaFrKwVXmo-GfsK_5gJpT0PeUPwMqs5DA@mail.gmail.com>
Subject: Re: [GIT PULL] Immutable branch between MFD, Clk, HWMON, PM Domain
 and Reset due for the v7.5 merge window
To: Ulf Hansson <ulf.hansson@oss.qualcomm.com>
Cc: Lee Jones <lee@kernel.org>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	William Zhang <william.zhang@broadcom.com>, Anand Gore <anand.gore@broadcom.com>, 
	Kursad Oney <kursad.oney@broadcom.com>, Florian Fainelli <florian.fainelli@broadcom.com>, 
	Rafal Milecki <rafal@milecki.pl>, 
	Broadcom internal kernel review list <bcm-kernel-feedback-list@broadcom.com>, Stephen Boyd <sboyd@kernel.org>, 
	Brian Masney <bmasney+clk@redhat.com>, Jerome Brunet <jbrunet+clk@baylibre.com>, 
	Guenter Roeck <linux@roeck-us.net>, Philipp Zabel <p.zabel@pengutronix.de>, 
	Jonathan Corbet <corbet@lwn.net>, Randy Dunlap <rdunlap@infradead.org>, Ulf Hansson <ulfh@kernel.org>, 
	Benjamin Larsson <benjamin.larsson@genexis.eu>, mfd@lists.linux.dev, 
	devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
	linux-clk@vger.kernel.org, linux-hwmon@vger.kernel.org, 
	linux-pm@vger.kernel.org, Brian Masney <masneyb@kernel.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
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

On Fri, Dec 11, 2026 at 12:29=E2=80=AFPM Ulf Hansson
<ulf.hansson@oss.qualcomm.com> wrote:

> Alright, so it looks like you decided to pick up the bcm pmdomain
> changes as well. I still don't have anything queued for that, so this
> should be fine as is.
>
> Rather than pulling this, I will just defer to queue anything for the
> bcm pmdomain until the next release cycle, to make sure we prevent
> conflicts.

The driver is pretty simplistic so I don't foresee any urgent fixes
for it this year.

Maybe this was the first MFD driver with a power domain cell?

I'm kind of used to Lee's large-ish immutable branches since there
are often GPIO and pin control in the MFDs. If I see conflicts or
new development I just take a deep breath and pull it all in and
put some fixes on top.

The only problem is that all the other commits from that branch
end up in my shortlog in the pull request to Torvalds, but I usually
just write that in my pull request letter and that's fine.

Yours,
Linus Walleij

