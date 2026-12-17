Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4976C606A333
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 17 Dec 2026 07:44:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=cUgXPqeV;
	dkim=pass (1024-bit key) header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=hD2BoaUn
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:Cc:To:Subject:Message-ID:Date:From:In-Reply-To:References:
	MIME-Version:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=g0GB3g+4rhjRUNVMyf5sM8JTJ+Tza7amhNelTerQHZA=; b=cUgXPqeV3FkiGl
	QJzV5isOGZtXqQhpz1SoBzrEzvnttI2LsQqjytWJXUSU+YkT5m7tamsxNd5FI+/KUo5miX5duNhqE
	6mPgi0KS3t33AyO36YO5/DslECMADPgE46Fh7XouGSdhMiW9jtYtngPc9HE5Nubdr1hQ5Qq6KT47C
	iexyyZe5R0fVdDE39MjJzqcQ8XxpAXpR3tkCDT3m52ZNHN9Fz1ld6rV+TmArsMMKuEbJ5HppdOheM
	f3lpRVpfI86ltjCKlpqSzPh7pLrcRNUcsjLn3YzsfFQthi2hmtu6VQv+Ro0D9DlOZQNg1m3SI8+ol
	BDr5Fpv1CbUDTr1KdHZQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xe6AT-0000000G00M-0h4a;
	Thu, 17 Dec 2026 07:44:49 +0000
Received: from mail-pf1-x434.google.com ([2607:f8b0:4864:20::434])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xe6AQ-0000000Fzy7-1tJm
	for linux-arm-kernel@lists.infradead.org;
	Thu, 17 Dec 2026 07:44:48 +0000
Received: by mail-pf1-x434.google.com with SMTP id d2e1a72fcca58-8f0bb67c65eso381402b3a.3
        for <linux-arm-kernel@lists.infradead.org>; Wed, 16 Dec 2026 23:44:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chromium.org; s=google; t=1797493485; x=1798098285; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=g0GB3g+4rhjRUNVMyf5sM8JTJ+Tza7amhNelTerQHZA=;
        b=hD2BoaUnwKCUJlZ7thg0eVheeH/6ALDvSjFDCtFmsHOihVNtaUXMGEm6fCKiCfeH4o
         pFjVt5WBDFo/bF9pWHfMaw2wP+kZ6yUazKbuldESS7prPSm3pAeQkcXa/8mRiiwDIpJx
         3DXyq0d1qxuXRpNVFsOkWyLgnFkgeit5dCevA=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797493485; x=1798098285;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=g0GB3g+4rhjRUNVMyf5sM8JTJ+Tza7amhNelTerQHZA=;
        b=Q82dg5dlsGzscOLeoCewGygf6wDrbsQbzeU7T6v6KXbOQWqCpnuanBziGEvTH0aVYC
         i26dDANYQ1BwfCs+mcxrDrmDBlZU2xUZltYaXUpcy+HvdfCILJRM8aCDXEdOk22UIM1l
         XU9139mZYh1ZZspa0hAgb75XxjW9YDT+hMrZu2VYekbbmJxGgSPgmPIl3Bkx2uTgLIab
         3o0uWd8zJTuzg2CDj0Tqm5hxDSITxd8LmkYuqC3ugwZdnsjnWhihcLfiBorxyMIE4faP
         uCkcmIYEUeErNemVPsKYPALmZ7fvKm/3/am6VQLwDaDLQUR+YvsP+/zD6L/oO9Q5ktyy
         387w==
X-Forwarded-Encrypted: i=1; AL+hErGw0HRzRb4qk+TdN0mA75Qvri1apaTPpjg8h3MO5yen5EAf8vYf9bDW1zrKIdSqpCK9xwhYcBEjIgkDaH1hbDtN@lists.infradead.org
X-Gm-Message-State: AB4q+uEgmm707k+jCu1DeZ1Ja0c51cuaKZws2LlGRoIT1/7caqY3TqEo
	prT+Z/ljSp9WlUPIxG9AzSxtZd3mqSP5rhxhKDKF1XE4rUzpbDAV/G1WAWoljOSFwmNaGjGpMz9
	jl3Y=
X-Gm-Gg: AZFdTZf4qkreyBeCy5QfXZeY9M7a0j8HYk9t2ryZDPiC65c+IH6U+g7NaEZTXkuK0Mf
	ApA7G/hz8fhyqiE9TnSOkELuv0rPRVyVI7z4vzOnqdp4pOtaiKxfd5S1qmFZ4xPzBdqYSbQeiBK
	CsdVmKrr1H4akLAndru9e4jNyzEqCPb70Mg+DlFrYAPkK4Q88THt3zCM9bHFDNsTpgcFpdiyhlg
	PZgi4BWFNiJTWyzvzYPx3qsnEvHGI9aAJbdFwtkuXDFlIpVinmoMG0hBRAQxTnmPfOL3n/eWpuP
	WaZ6f9h6VIRFe4oH8ar8wNjWBxc/PPUu95W+n8WQL2zNgxcmyoPaALaqrHu+Bz5wY5YX9+eHV60
	yKalI/OQAQNtRFe1NFEFQh/V+NdNn3Imj9D8zgd6ik93d/H/7LQm00K43l/FFfw3WGfSYjlLNT3
	lB0QPLGnszivYVGoK+iHHqjuY0hU7DKj0q53u/EhHoz55vp40BqjXXTJp0OmDjBtvcBKIz6RbYb
	BI4jM11ehrls5W5jrmnqKV1BHSsjBiFvA92CdQtD5G7U3n63rzPnfe7PreRXpo23Lip9vtYqUxi
	S6x8nNpEwI+ZpPVozzOZ//3vaKmeJXcVzsOmBcCaGjg0QTojMY5ioQB3nGla5ET0hIsWpXFsrba
	M0GdrGwlLXk3S
X-Received: by 2002:a17:90a:1c0f:b0:3b9:7042:74bd with SMTP id 98e67ed59e1d1-3b970427553mr543661a91.33.1797493485038;
        Wed, 16 Dec 2026 23:44:45 -0800 (PST)
Received: from mail-dy1-f172.google.com (mail-dy1-f172.google.com. [74.125.82.172])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b934dbbe5esm14723114a91.16.2026.12.16.23.44.43
        for <linux-arm-kernel@lists.infradead.org>
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 16 Dec 2026 23:44:43 -0800 (PST)
Received: by mail-dy1-f172.google.com with SMTP id 5a478bee46e88-33fb4680717so1219185eec.1
        for <linux-arm-kernel@lists.infradead.org>; Wed, 16 Dec 2026 23:44:43 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErH+dhHvntGfW+uqvk2umw2fWjgSsUdDQrtr4fKpnzlqxvEYHsDaH/0kGmrdrhGNY8Fe67tnIcPm1K6SXNsrpzAF@lists.infradead.org
X-Received: by 2002:a05:7301:5781:b0:38a:5166:88f5 with SMTP id
 5a478bee46e88-38a72632852mr1229517eec.28.1797493482450; Wed, 16 Dec 2026
 23:44:42 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261215-submit-serial-8250-fixes-v1-v2-0-db317bdfd2f9@gmail.com>
 <ayJPtwzHK0gRStfQ@ashevche-desk.local> <2026121609-stinging-audio-9594@gregkh>
 <CADvTj4qF8Wm-jCm6NQE5S_Kj2NrCja7Buik7o5_5AM2U2cwdFQ@mail.gmail.com>
 <2026121630-duct-subduing-f71a@gregkh> <CADvTj4psoN-jM0nW__A24TAQh71+m+=Kzy_mVUPUb3bSgM5ZmQ@mail.gmail.com>
In-Reply-To: <CADvTj4psoN-jM0nW__A24TAQh71+m+=Kzy_mVUPUb3bSgM5ZmQ@mail.gmail.com>
From: Fei Shao <fshao@chromium.org>
Date: Thu, 17 Dec 2026 15:44:02 +0800
X-Gmail-Original-Message-ID: <CAC=S1niTm833gO1aq84Orf7fv2z9-EN1q12=i+EdShNe_6bemA@mail.gmail.com>
X-Gm-Features: Aa3M54qSn26bqxpa9OVXhV6EhLF__TqSiQJW7LhDDdY3EJK99m3dIXllA4ODfco
Message-ID: <CAC=S1niTm833gO1aq84Orf7fv2z9-EN1q12=i+EdShNe_6bemA@mail.gmail.com>
Subject: Re: [PATCH v2 00/16] serial: 8250: fix port reuse, runtime PM and DMA handling
To: James Hilliard <james.hilliard1@gmail.com>
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
	Andy Shevchenko <andriy.shevchenko@linux.intel.com>, Jiri Slaby <jirislaby@kernel.org>, 
	linux-serial@vger.kernel.org, linux-kernel@vger.kernel.org, 
	Jisheng Zhang <jszhang@kernel.org>, =?UTF-8?Q?Ilpo_J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>, 
	stable@vger.kernel.org, Leo Yu-Chi Liang <leo.liang@sifive.com>, 
	Raul E Rangel <rrangel@chromium.org>, Heikki Krogerus <heikki.krogerus@linux.intel.com>, 
	Crescent Hsieh <crescentcy.hsieh@moxa.com>, "Chuah, Kim Tatt" <kim.tatt.chuah@intel.com>, 
	Vinod Koul <vkoul@kernel.org>, Miquel Raynal <miquel.raynal@bootlin.com>, 
	Ferry Toth <ftoth@exalondelft.nl>, Matthias Brugger <matthias.bgg@gmail.com>, 
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, 
	linux-arm-kernel@lists.infradead.org, linux-mediatek@lists.infradead.org, 
	Tony Lindgren <tony@atomide.com>, "Matwey V. Kornilov" <matwey@sai.msu.ru>, 
	Sebastian Andrzej Siewior <bigeasy@linutronix.de>, John Keeping <jkeeping@inmusicbrands.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261216_234446_526683_40065600 
X-CRM114-Status: GOOD (  45.11  )
X-Spam-Score: -3.4 (---)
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

On Thu, Dec 17, 2026 at 1:32=E2=80=AFAM James Hilliard
<james.hilliard1@gmail.com> wrote:
>
> On Wed, Dec 16, 2026 at 9:17=E2=80=AFAM Greg Kroah-Hartman
> <gregkh@linuxfoundation.org> wrote:
> >
> > On Wed, Dec 16, 2026 at 09:01:33AM -0700, James Hilliard wrote:
> > > > Yeah, frankly I'm just ignoring these as it seems like nothing is b=
eing
> > > > tested locally and they are using us for a CI service for some reas=
on.
> > >
> > > I have been testing with local sashiko runs as well, but it doesn't
> > > seem to always match up well with the public version running on the
> > > list, that could be due to different model configurations though.
> >
> > Perhaps, also due to not good enough testing?
>
> There are currently a very large amount of correctness issues that
> sashiko and other tools flag in this subsystem, fixing them all at the
> same time is obviously not feasible.
>
> I can easily find more bugs that need fixing, the hard part is finding
> a good boundary for scoping fixes so that they are reviewable and
> so that they don't trigger Sashiko for pre-existing issues that should
> be addressed separately.
>
> > > > Perhaps a LLM gone rogue?
> > >
> > > You asked me to combine many of the patches into a single series whic=
h
> > > seems to have made the sashiko bot more prone to picking up additiona=
l
> > > pre-existing issues in surrounding code. I had kept patches split up =
before
> > > to narrow the scope of the issues sashiko picks up.
> >
> > Putting things in a series shouldn't have messed with sashiko, as the
> > underlying issue is still there.
>
> I looked into how Sashiko handles this. While it reviews each patch
> individually, it uses the state of the tree before the entire series
> as its baseline for determining whether an issue is pre-existing. So
> in practice it actually does mess with sashiko in a very significant way
> that's somewhat non-obvious.
>
> Sashiko has some rules to try and prevent flagging pre-existing
> issues but AFAIU when I put patches in a series Sashiko then effectively
> widens the scope of the regression analysis for each individual patch to
> effectively everything the entire series, even when the patches are not
> particularly related. This may not seem like it should be a big differenc=
e
> but in practice it is as Sashiko is so good at identifying bugs.
>
> This widening of the scope is particularly problematic here due to there
> being many pre-existing issues in this subsystem and also many existing
> issues even in other subsystems(i.e DMA subsystem) that then get
> flagged when the regression analysis for each patch is actually being
> done against the changes in the entire series.
>
> > The point is you are "churning" out patches faster than we can review
> > them, which implies that you are not actually testing them and they are
> > being created by a llm, not a person :(
>
> Avoiding this is exactly why I was isolating patches as much as possible
> and not putting many of them in a series originally. It's significantly m=
ore
> difficult to avoid Sashiko related churn when unrelated bug fixes are put
> into a series due to how Sashiko works. It also greatly increases the
> quantity of patches on the mailing list since I'm then re-spinning an ent=
ire
> series even if I'm just fixing one issue in one specific patch.
>
> I actually was the one who added support to Sashiko for b4 dependency
> resolution to make it easier to keep unrelated bug fixes more narrowly
> scoped while still allowing for stacking of further changes that touch co=
de
> which has pre-existing bugs on top of smaller isolated independent fixes.
>
> I don't know why you wanted me to combine the patches here into a series
> when they didn't conflict and were addressing different correctness bugs.
>
> I had carefully designed my original fix scoping and patch splits to isol=
ate
> fixes and make them easier to review, combining them all like you asked
> kind of broke a lot of that.

Just my 2 cents.

I don't think it's a binary choice between "sending 10+ individual
patches" and "grouping them all into a single series". Scattered small
patches are harder to track, while larger series are harder to review.
There can be a balance, for example by grouping them into 3-4 smaller
series where the patches are more closely related, and sending one
series every few days (or even once a week) to avoid flooding people's
inboxes. That also gives some time to fully test each series on real
hardware in between, so maintainers can be more confident the changes
won't break existing devices.

Humans are not LLMs and have smaller context windows and less time.
What we can do is help maintainers review and apply patches more
efficiently. Making their lives easier also means your patches are
more likely to be accepted sooner, which is a win-win.

Regards,
Fei

