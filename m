Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DF930606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Wed, 16 Dec 2026 17:32:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=3h0EyaJR;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=P8OGjRGz
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:Cc:To:Subject:Message-ID:Date:From:In-Reply-To:References:
	MIME-Version:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=vLP7IizXb9tZ/38ZlTDebSZ8ckwMk5xK9Qac74OD/iU=; b=3h0EyaJRktY/6d
	T6YtNUjZiFQovN5Q+McHb+8TiXgh5xO1EU4wlQwXRcICT78igJU5s6xYnk/PWAsxsHfGdEX4dnv5P
	sLpst2RmNW/gNKS+R6OYzk3wTZ3UrNb22YbGNz9+zdb/lJST7C8RuIC9DY+pNWrNlX7fcIu1ChFec
	QSo0NncxNevIM2RB2X2gyte1VXiS05NSIvD0bu3FMlmFVauwMBBG6Qv6YS4cqUIMJfVMwGfsQfJoP
	71979Llu4EkL6F/apArIa3rkaXC7LitC0MuBO7IOkIFGq+j/rw6jq64KQDTFo0BWAbBhVDOw5f1Tw
	DlhFSgs8gJZAdl0OhlXg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdsrC-0000000Edwh-15c1;
	Wed, 16 Dec 2026 17:32:02 +0000
Received: from mail-ua1-x92c.google.com ([2607:f8b0:4864:20::92c])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdsr9-0000000Edv3-0XYc
	for linux-arm-kernel@lists.infradead.org;
	Wed, 16 Dec 2026 17:32:01 +0000
Received: by mail-ua1-x92c.google.com with SMTP id a1e0cc1a2514c-9a13fe9a76bso608932241.1
        for <linux-arm-kernel@lists.infradead.org>; Wed, 16 Dec 2026 09:31:58 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797442318; cv=none;
        d=google.com; s=arc-20260327;
        b=FMekOvvwTCfG4lHKAaWuqZi7XPa8gvlYXTVdzwMH1N327o0JWe5euu5RdFxP4JpnFp
         zcT7O8DjtVyYzQyfd3ZJxrQmBRy+rolP0qoQJ90e+DPFqptNxf2GjNQy7FkHur8DhC1o
         JptFWuaHZmI2KXsE//C+JVyFPZR5JsUR4CZZmtI1HlPqES5UfBH5O7iapymXo7mPGNss
         DME7VEswvPPHIjtrvDWrcXHk2LQWug4YDZ3WYTQLBjWwhi58wEJbiX+4ETclIoC6/arP
         ytUuEkICITj/5dFJQ/ebGiauXmniEUJJYHCjPGlJaXvyQOuvj4X5UiV5o+J4ixW3IfPi
         RqvQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=vLP7IizXb9tZ/38ZlTDebSZ8ckwMk5xK9Qac74OD/iU=;
        fh=pt7SUi9uCa26S7aqArhcyoXxkZTQp4VnCx413CLk/gM=;
        b=a5lC/3adLcDLXCkARK/c+sb1iAurhv987fkDXZ3Fvattjl6V8Yd+3AKRi6KtdKigtO
         AtbbDvIRdFyePG1SvAa5VtoQPiRVVFZrkiVqd8dj8+NSGmek7Ry+3zkIL7uJ8GwcSx+N
         scmcFlRYXOOynPy5O9IH/SDzvcfXsB84x9CWWuDVQ2900edHOhgBBZiabWKDi2+JKF/r
         zwGLUg/l5vRriyqqbHIBfsP3bjB46Nk4GxX5JYw2tuN9gcb7B+lCypYexN434Y/HYJti
         XwVQ0ujhEaCYYMTGPbUI/DS5/Sxg48HjZpvQbKIxMlTLFKBZ7uwUhEhivb8iolGilQi8
         iTkw==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797442318; x=1798047118; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=vLP7IizXb9tZ/38ZlTDebSZ8ckwMk5xK9Qac74OD/iU=;
        b=P8OGjRGzbca6XhzA487PhE2dwFM3is6uikg5ObaX01UySD9XbDZ756baAMEvyKC7V3
         D4+q2UiRFCqEILEy571HuPk6DJ3hm1+KiyxKLYlHAPp8E4l3akp9tHzLwx+ZQSM74iFd
         cziLseavT9b3vhUBZTZP2J7ggmGsugnBXnYSPylyiAyRrmJBG6W/3qYLaQBs9igekng9
         gMWao/mSAEHM/gDg7od6r759CjD1nmo4SI8r0fiaxTG4YEtrlSnuSKjZoeotyGgsatjj
         yz0fTQx0PSzaYddDTi2E/91Rcv6+h8536xp3My2zYaRvXLzmVpYYL+to0581kXsgU9iu
         Owlw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797442318; x=1798047118;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=vLP7IizXb9tZ/38ZlTDebSZ8ckwMk5xK9Qac74OD/iU=;
        b=1W2xVCSvZLEwlJRsQTXkFaV29z+0pVFbrgU4v2GUQg3VqmudnZoRd2j5ndMefBZwWc
         szQKPkwd+DbsIABjQ4ztanuwkXKsLQZJSBk3ize3ZtbYDiftEWaM0k7Pjrd1Gl5eD9xZ
         BvVfktCwPp/8UL7iKxtkeoLYaio4Qjj9ZH9hKofxvOqYyWhgtUMBQM1NGpVG3uZBlvuo
         b7uHEEW8UjpADb7qEMImwswQCZLt1xnVbtX5Wuo34UE1CGD+CG1+w6Y1+yi/UmuT9xah
         3EOeNj6XPs9iDRkf364UAdRIIwp3KviUiQDi5hJ1SpB3xn5LVtLcZ4RDaUU3e9UDfNfz
         WBbQ==
X-Forwarded-Encrypted: i=1; AL+hErGGymm1DVL77Vdx6lV1GAJ4klY7p/Ny7zw1RIhcDh+of9ZOSPmhp/9UfuKre1AnnnJGiTB2x0N6y6MRPFeM/mYW@lists.infradead.org
X-Gm-Message-State: AB4q+uG49BI6hCiZTN3Bl4ynBXZw4pE8v+DphJgEDt/nePvfkMOUMsLt
	H8Qd6pOnSaTlUnnaGSwyjj83v21kVtHBeBP45Xb6MNwpBVXpRHYTcwpS4kJbQaQd70Kt4yDBtfM
	Y6YRH6HWWyx9H8oklqmYgfPUfUo0I/Swz/sLKCeyeTg==
X-Gm-Gg: AZFdTZeiFCuYUlbFdIzrH3TP+JMiI6+C/UlWB+LxQNyxSnDqKYs4c5iduf7jYJc0O/I
	HwsLDTHO7kEpuKtd7txnx6zvQakMlD+JijM2HaLNE3d9WPqQa6lXxloLhOabOlw9Qi+AE0mRMMI
	9T0XBZUTXKHYXqGjMidrOEKio6CzTuD+CjTevsDro3iBUTLT03ryDAn1Oco+wlObj9unLzbDidt
	w7fBh3sr63+qdiU+6ug4KeEcZ/BWike6PtRJijnBSQLegsDhiRalkF/HT0IzafEci//AjX2hyuK
	bKSkhWqhpzR6mZB964MjSkEnQqTcfweaCSS+/5ClI7TAXYpQHNLcGLn5077asUzLPm9tJJxHqaJ
	PPp6U3FJwoKkrnSykwtg0rL8v8u9bvu87W33hmK49R4IZiYo2D2iaPmyUUd3bxW8vPVq16T87Dc
	RHo/gPZIKD+2w+h1SltjDePlECBvNqwyfa7NDM9jWEGNqJ+VQneU6PdV6P8vuxUkaNMKnX0j1Ie
	4fv9Bw3d68gTK9quchONad4swm6zIdrDHIwPfZCJS2tsVKfF3JbpuQmdnZAMwCvorWuyi2eZQ==
X-Received: by 2002:a05:6122:6b83:10b0:5f1:9ff7:f424 with SMTP id
 71dfb90a1353d-5f1ab6aacf1mr1555634e0c.15.1797442317542; Wed, 16 Dec 2026
 09:31:57 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261215-submit-serial-8250-fixes-v1-v2-0-db317bdfd2f9@gmail.com>
 <ayJPtwzHK0gRStfQ@ashevche-desk.local> <2026121609-stinging-audio-9594@gregkh>
 <CADvTj4qF8Wm-jCm6NQE5S_Kj2NrCja7Buik7o5_5AM2U2cwdFQ@mail.gmail.com> <2026121630-duct-subduing-f71a@gregkh>
In-Reply-To: <2026121630-duct-subduing-f71a@gregkh>
From: James Hilliard <james.hilliard1@gmail.com>
Date: Wed, 16 Dec 2026 10:31:46 -0700
X-Gm-Features: Aa3M54qr-4dQiJxILlYtCwwjsx0jhTsaIEFjwQyIDGgsAhMb5HjebEu386UXdIk
Message-ID: <CADvTj4psoN-jM0nW__A24TAQh71+m+=Kzy_mVUPUb3bSgM5ZmQ@mail.gmail.com>
Subject: Re: [PATCH v2 00/16] serial: 8250: fix port reuse, runtime PM and DMA handling
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: Andy Shevchenko <andriy.shevchenko@linux.intel.com>, Jiri Slaby <jirislaby@kernel.org>, 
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
X-CRM114-CacheID: sfid-20261216_093159_194889_8B54BE27 
X-CRM114-Status: GOOD (  33.38  )
X-Spam-Score: -1.9 (-)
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
X-Spam-Status: No, score=-3.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, Dec 16, 2026 at 9:17=E2=80=AFAM Greg Kroah-Hartman
<gregkh@linuxfoundation.org> wrote:
>
> On Wed, Dec 16, 2026 at 09:01:33AM -0700, James Hilliard wrote:
> > > Yeah, frankly I'm just ignoring these as it seems like nothing is bei=
ng
> > > tested locally and they are using us for a CI service for some reason=
.
> >
> > I have been testing with local sashiko runs as well, but it doesn't
> > seem to always match up well with the public version running on the
> > list, that could be due to different model configurations though.
>
> Perhaps, also due to not good enough testing?

There are currently a very large amount of correctness issues that
sashiko and other tools flag in this subsystem, fixing them all at the
same time is obviously not feasible.

I can easily find more bugs that need fixing, the hard part is finding
a good boundary for scoping fixes so that they are reviewable and
so that they don't trigger Sashiko for pre-existing issues that should
be addressed separately.

> > > Perhaps a LLM gone rogue?
> >
> > You asked me to combine many of the patches into a single series which
> > seems to have made the sashiko bot more prone to picking up additional
> > pre-existing issues in surrounding code. I had kept patches split up be=
fore
> > to narrow the scope of the issues sashiko picks up.
>
> Putting things in a series shouldn't have messed with sashiko, as the
> underlying issue is still there.

I looked into how Sashiko handles this. While it reviews each patch
individually, it uses the state of the tree before the entire series
as its baseline for determining whether an issue is pre-existing. So
in practice it actually does mess with sashiko in a very significant way
that's somewhat non-obvious.

Sashiko has some rules to try and prevent flagging pre-existing
issues but AFAIU when I put patches in a series Sashiko then effectively
widens the scope of the regression analysis for each individual patch to
effectively everything the entire series, even when the patches are not
particularly related. This may not seem like it should be a big difference
but in practice it is as Sashiko is so good at identifying bugs.

This widening of the scope is particularly problematic here due to there
being many pre-existing issues in this subsystem and also many existing
issues even in other subsystems(i.e DMA subsystem) that then get
flagged when the regression analysis for each patch is actually being
done against the changes in the entire series.

> The point is you are "churning" out patches faster than we can review
> them, which implies that you are not actually testing them and they are
> being created by a llm, not a person :(

Avoiding this is exactly why I was isolating patches as much as possible
and not putting many of them in a series originally. It's significantly mor=
e
difficult to avoid Sashiko related churn when unrelated bug fixes are put
into a series due to how Sashiko works. It also greatly increases the
quantity of patches on the mailing list since I'm then re-spinning an entir=
e
series even if I'm just fixing one issue in one specific patch.

I actually was the one who added support to Sashiko for b4 dependency
resolution to make it easier to keep unrelated bug fixes more narrowly
scoped while still allowing for stacking of further changes that touch code
which has pre-existing bugs on top of smaller isolated independent fixes.

I don't know why you wanted me to combine the patches here into a series
when they didn't conflict and were addressing different correctness bugs.

I had carefully designed my original fix scoping and patch splits to isolat=
e
fixes and make them easier to review, combining them all like you asked
kind of broke a lot of that.

>
> Take some time off, relax, there's no rush here.
>
> thanks,
>
> greg k-h

