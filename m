Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4328D606A320
	for <linux-arm-kernel@archiver.kernel.org>; Wed, 16 Dec 2026 19:46:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=k9xWsW7C;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jfZSv5X2
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:Cc:To:Subject:Message-ID:Date:From:In-Reply-To:References:
	MIME-Version:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=lQnT7si6xDX6OowiCiTe9Xm+ik1KTXJzvxugmEZ/G7Y=; b=k9xWsW7CtMO4TD
	CGPRapolBbiL/WHbN70xoKD/N4VBylfkfcgo1EUuhHjfcOFJq09AdqX2eH/L3em6YUv9LV0v0ZLMs
	z7xrR24AJYDEt754yx4qnH6AHUTGjDrjzxC1igosjzYmV02pvT5sej0BFmu8Y2cfF7x1QKtaah8RV
	C87CEz7PueRDoXqemgmPFDHyvkgb2YdpGHpEm6Pf9sAY4KYxRwW0MMjp72dtwulxbQxvqgvHIVPbY
	4XseJ8IDZTNhHSL7VgSoIJl/FKV4xYTExq46Pjaso21ZJiCLTs3kYEUFI8gZgEYFPvyXgRu76byKV
	dPvamsqTLecDIrWDI2Rw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xduwn-0000000EywJ-0dTY;
	Wed, 16 Dec 2026 19:45:57 +0000
Received: from mail-vk1-xa2c.google.com ([2607:f8b0:4864:20::a2c])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xduwk-0000000EyvN-0KtM
	for linux-arm-kernel@lists.infradead.org;
	Wed, 16 Dec 2026 19:45:55 +0000
Received: by mail-vk1-xa2c.google.com with SMTP id 71dfb90a1353d-5c9e7731b34so1447157e0c.2
        for <linux-arm-kernel@lists.infradead.org>; Wed, 16 Dec 2026 11:45:53 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797450353; cv=none;
        d=google.com; s=arc-20260327;
        b=E80orbQagfQOCZ73/ch51vr0WHe+kUR5e/5SXEyY5+R+qUinPyiYZw6FpqWMvqiH5M
         nOXU+00POItjv0VwUvy4MgTs0w3ZwHAwE0t549A50GHoNZ+YQ38KDhd8XAoFWWMnWmaH
         62dR81fst++MPUnYOmG36NRglX+kfLRG5UAri8JsUXM/hDcCYNOcEz5RqSBGjl/dMW14
         GDSj+cWu1BBtIavGV+GLaV+4vv7+MjlHOMcoLcuJ2bwY1E6Hp9I2nh367kNpZje66+5y
         /2DMjcmysZOKo+UzfXr0XVJ00RcZeOjb6eHaXdSlY7YqkvvMVaMSPYUKcCFl2MJf0KaY
         4iKQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=lQnT7si6xDX6OowiCiTe9Xm+ik1KTXJzvxugmEZ/G7Y=;
        fh=CQSErIjXStVUBAInQuOuZCZREoV+kWQ0zB+4BD9EHdM=;
        b=KA8G75zHA45OClk/vUv/n8VF/knyI7O96l0x1AZ7+MEAQ7PEB1lvCg0bnH6iikVgw4
         9zu3B069jDFwJTJq/6MH6f4gVjhy5RDsehTtrvnR5aukVJkzzXcTW8cpoz5fdgT96WnR
         T1JH2BvYmNJOgZvKYdF6lm9IaBwU+zNBnoHDDuKQ3g3r81oL+wAleqXTFPhM4uoc+KYt
         Q0F3S6jSCAvSIin64ASNxzPg8Tu25PjtEunCAztNflRza0vF/S8abU/jN6x8GesQmIgn
         1XKeLnLsuOkxIFyi9EPDQKPn3fTG/awIXdkgmvHcTnCOaEYB/HTHidFURc2Gdf1dQbIb
         Rw5Q==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797450353; x=1798055153; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=lQnT7si6xDX6OowiCiTe9Xm+ik1KTXJzvxugmEZ/G7Y=;
        b=jfZSv5X2QkxGZQGfVvAxPM4kY8G36F/1OUi+kOYR6wEQMdQTyvB0sCb+vAYZNGGRp8
         W3iycZ/GOoD555TLApH2hJjBGH2q6QdkneNWyke995uLcwXbVNajSQbB4/XuzV1cpKi9
         h+pG0WFFtdgZaaEGdtCjaK3XiR7eeWYSPWHVJQLszYCytAV7B2uJkV0rVYIS8s1YLeU8
         XSyQ9s478RKIsNdIUJxMMgic9DSPXy68YAlJJcxY6VQHTJXk6Uw/bb0j4ZHv5OlzZv0h
         u8Q8wJ6YaAAzReBYcJ80BDzsVhmRzrCKTTGb/kUba2xSuy6h5CXf1GhvGrPHojnuYD4p
         sjbQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797450353; x=1798055153;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=lQnT7si6xDX6OowiCiTe9Xm+ik1KTXJzvxugmEZ/G7Y=;
        b=aR3qVZhLcugUqGPJDHed5P343qdE+fQCo3c3nAtBaabJeZAvZ8KPYN/YHuxSqF6mu1
         yDlxahYrCctBMb+KMeH0vE1uKPL1q3Ezpr9enTgPsYYsolhJjSMolIeEjyCA1tlk9dhX
         /pukY8/0PGHt5edt49gMBoo467p+JvQCqZFBgVSivRdqJ1yiVjw495fXYddGBVf1QWnx
         L1dOb6gUKc0o/76vOsaUG3LjVIQdZj90rSOaAume5UqhEmkk14zLT8/DCAecftlW4ZCs
         iLJy+2jSmHCM/awag8kclgOISfzrClUycjnawxMZVPaayhhQ3+SqjmZJhGcUg5Ypgxgw
         /Zig==
X-Forwarded-Encrypted: i=1; AL+hErEsMncLWiGDwHfFV0kBC+Y0abxcQJXH43fXbOgoVoXbN/WBVEANPkD6zxC+qX7OrZWblnwtO+Jna0EX3uB6ap1C@lists.infradead.org
X-Gm-Message-State: AB4q+uEdJJKoyFgj7cRYdTmJmF1U8edKvJlf8l885mcEGcB+Jgfs+yVn
	rMAl1xnuDeJk6+hS1VerSCxDb3LoguAZysVX5YQgAyYpZBZ4oyXDR7kMGqGGpYj0RbxIIDQttY2
	Kd9WyXeFxM/YF3eHRlk6YDCLOkwemn3M=
X-Gm-Gg: AZFdTZeMtqGXLfcMWlfuZqnjQTBUUZUFznpY9Ucdu6eSAgEBmyc4UEbtqd4ipYDnm59
	T8/H94p2x7mPDjxc6+upSbqmi986X7cDZM+y0BCeb+5fnV9UVsJEqrY3NUtAJJVkt4yatWvoa4V
	WKnLkL9xHh3DGzPEOc3P2gFX6imFhskrzCZNWJEpQmbFgFP4okw0T/hnOXrFhfRYdL+qWEMrVIg
	UFP3Mxtz1l/WpiwkEPm04VTRm4VJQsw3UVn7yexvpcxW9kmep+vNBmWdhGFm0DrcFCCscQU6y0H
	1VhDJXAiOuQ00ygrsU2kNl5GQCZnapDgvWe3P8ihYH6kWr7eDpo7I799tGUyQ1c8GaCgFPiyjIG
	h4XKdyFyHQU6CwVSItDqRBVtWQTctLuO5Zicin9hVMbR4F4fSkS2SkR1Mpfl/1xT8g4ebN7a/vz
	knh+fXoTwzKAYC2ZAbyZtK0ZW4ppEq57uJyYzc9Yq9FaSdZthNhNfUAiqi9msR6cd8F7+q/VM0v
	iyxCs6PgFxh+oAwe3yu+pZD569dBe29S7TSCrM7hgKvW7kD6CVh
X-Received: by 2002:a05:6122:488d:b0:5f0:42af:3378 with SMTP id
 71dfb90a1353d-5f1adcd2059mr1822718e0c.18.1797450352656; Wed, 16 Dec 2026
 11:45:52 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261215-submit-sun6i-dma-lifetime-next-v1-v5-0-71b695390a7b@gmail.com>
 <20261215-submit-sun6i-dma-lifetime-next-v1-v5-16-71b695390a7b@gmail.com> <ayLot2aaYbwy5kYF@SMW015318>
In-Reply-To: <ayLot2aaYbwy5kYF@SMW015318>
From: James Hilliard <james.hilliard1@gmail.com>
Date: Wed, 16 Dec 2026 12:45:41 -0700
X-Gm-Features: Aa3M54rT84e6sWL896tyPsMEiryobyzRTUOglm3o--DeP1ZngafJdXdAe4u5AtY
Message-ID: <CADvTj4qx1jdrUbRXdgyqAEbqbWTagT9vQ7WEL9=g27XxhCsRFg@mail.gmail.com>
Subject: Re: [PATCH v5 16/16] dmaengine: sun6i: keep transfer status queries
 local to the channel
To: Frank Li <Frank.li@oss.nxp.com>
Cc: Vinod Koul <vkoul@kernel.org>, Frank Li <Frank.Li@kernel.org>, 
	Chen-Yu Tsai <wens@kernel.org>, Jernej Skrabec <jernej.skrabec@gmail.com>, 
	Samuel Holland <samuel@sholland.org>, Arnd Bergmann <arnd@arndb.de>, Maxime Ripard <mripard@kernel.org>, 
	Jens Kuske <jenskuske@gmail.com>, Jean-Francois Moine <moinejf@free.fr>, 
	Robert Jarzmik <robert.jarzmik@free.fr>, Hongling Zeng <zenghongling@kylinos.cn>, 
	Chengfeng Ye <cyeaa@connect.ust.hk>, 
	Nguyen Minh Tien <tien.nguyenminh@embeddedlinux.blog>, dmaengine@vger.kernel.org, 
	linux-arm-kernel@lists.infradead.org, linux-sunxi@lists.linux.dev, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261216_114554_140745_4E6406A2 
X-CRM114-Status: GOOD (  25.98  )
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
X-Spam-Status: No, score=-13.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, Dec 16, 2026 at 12:38=E2=80=AFPM Frank Li <Frank.li@oss.nxp.com> wr=
ote:
>
> On Tue, Dec 15, 2026 at 05:03:15PM -0700, James Hilliard wrote:
> > Polling a long scatterlist can delay interrupt handling and starts
> > on unrelated physical channels while the driver retries the register
> > snapshot or walks the link chain under the controller lock.
> >
> > Assignment, completion and termination already take both the device
> > and virtual channel locks. Take the virtual channel lock when pausing
> > as well, in the same order as resume. Holding that lock alone then
> > keeps the physical channel and descriptor stable throughout a status
> > query and serializes the query with pause and resume.
> >
> > Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
> > ---
> >  drivers/dma/sun6i-dma.c | 13 +++++++------
> >  1 file changed, 7 insertions(+), 6 deletions(-)
> >
> > diff --git a/drivers/dma/sun6i-dma.c b/drivers/dma/sun6i-dma.c
> > index 0f71bba0cc4a..bac82b2bc527 100644
> > --- a/drivers/dma/sun6i-dma.c
> > +++ b/drivers/dma/sun6i-dma.c
> > @@ -219,7 +219,9 @@ struct sun6i_dma_dev {
> >       struct clk              *clk_mbus;
> >       int                     irq;
> >       /*
> > -      * Physical channels, pending list and registers; nests outside v=
c.lock.
> > +      * Physical channel assignment, pending list and shared registers=
.
> > +      * Nest outside vc.lock when changing ownership or pause state so
> > +      * tx_status can sample its own channel under vc.lock alone.
> >        * virt-dma also takes vc.lock independently for its lists and co=
okies.
> >        */
> >       spinlock_t              lock;
> > @@ -957,6 +959,7 @@ static int sun6i_dma_pause(struct dma_chan *chan)
> >       dev_dbg(dmaengine_chan_dev(chan), "vchan %p: pause\n", &vchan->vc=
);
> >
> >       spin_lock_irqsave(&sdev->lock, flags);
> > +     spin_lock(&vchan->vc.lock);
> >       vchan->paused =3D true;
> >       pchan =3D vchan->phy;
> >       if (pchan) {
> > @@ -967,6 +970,7 @@ static int sun6i_dma_pause(struct dma_chan *chan)
> >       } else {
> >               list_del_init(&vchan->node);
> >       }
> > +     spin_unlock(&vchan->vc.lock);
> >       spin_unlock_irqrestore(&sdev->lock, flags);
> >
> >       return 0;
> > @@ -1078,15 +1082,13 @@ static enum dma_status sun6i_dma_tx_status(stru=
ct dma_chan *chan,
> >                                          dma_cookie_t cookie,
> >                                          struct dma_tx_state *state)
> >  {
> > -     struct sun6i_dma_dev *sdev =3D to_sun6i_dma_dev(chan->device);
> >       struct sun6i_vchan *vchan =3D to_sun6i_vchan(chan);
> >       struct sun6i_pchan *pchan;
> >       enum dma_status ret;
> >       unsigned long flags;
> >       size_t bytes;
> >
> > -     spin_lock_irqsave(&sdev->lock, flags);
>
> why it is safe to drop this lock?

sun6i_dma_tx_status() takes vchan->vc.lock before reading vchan->phy
and holds it until it finishes calculating the residue. Before it can
reassign that physical channel, sun6i_dma_service_pchan() has to take
the current owner's vc.lock to clear vchan->phy.

Starting a transfer, completing it in the IRQ handler and terminating
it all update pchan->desc under the same lock. The IRQ handler clears
pchan->desc before calling vchan_cookie_complete().

The one exception was sun6i_dma_pause(), which set vchan->paused under
sdev->lock alone. That's why this patch takes vc.lock there too, in the
same order as resume.

The cookies and descriptor lists are already protected by vc.lock, and
the only registers the query reads are per-channel. It doesn't need
sdev->lock to walk the descriptor chain.

>
> Frank
>
> > -     spin_lock(&vchan->vc.lock);
> > +     spin_lock_irqsave(&vchan->vc.lock, flags);
> >       ret =3D dma_cookie_status(chan, cookie, state);
> >       if (ret =3D=3D DMA_IN_PROGRESS && vchan->paused)
> >               ret =3D DMA_PAUSED;
> > @@ -1101,8 +1103,7 @@ static enum dma_status sun6i_dma_tx_status(struct=
 dma_chan *chan,
> >
> >       dma_set_residue(state, bytes);
> >  out:
> > -     spin_unlock(&vchan->vc.lock);
> > -     spin_unlock_irqrestore(&sdev->lock, flags);
> > +     spin_unlock_irqrestore(&vchan->vc.lock, flags);
> >
> >       return ret;
> >  }
> >
> > --
> > 2.53.0
> >

