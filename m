Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ACDAB606A336
	for <linux-arm-kernel@archiver.kernel.org>; Fri, 11 Dec 2026 16:15:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=k2MUM+nl
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=cB5sH5GL2LNFaHHZpcLxhfUelW9TVtIHH9DIS+glvQY=; b=k2MUM+nle/UwVXX6MjXCT21sEl
	rCsXX9tdTAo/LGrWWmIeT89jJmjVgIjB3fuHf2K/5ZcbV7VToH/6fhMgb/WytOyl9KOXukn4cxPUM
	Kw5ehoEzw0z906vQU+lCc76bt2GJ2Td4uvKUeTynVXUjoJouv4jiWlawtUR3bQWCjytqU1JJIZDns
	r9692VQMtDkHRy7XXozF1YtVZYy/eYh92wIal9ytGowVcIwFr86XkWSHtIZ+BxiXIs7WG9lJ9VXF7
	r+zlClvblqTZCMb05QbbhbvDw9GZO/8ST1M3KY/eBjpfkh81zOYqMygWYg+YRyX5bm11WwVoQsRgd
	y+PiWuNQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xc3Gy-00000001HUM-18FQ;
	Fri, 11 Dec 2026 16:15:04 +0000
Received: from leonov.paulk.fr ([185.233.101.22])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xc3Gv-00000001HTC-0id7
	for linux-arm-kernel@lists.infradead.org;
	Fri, 11 Dec 2026 16:15:03 +0000
Received: from laika.paulk.fr (12.234.24.109.rev.sfr.net [109.24.234.12])
	by leonov.paulk.fr (Postfix) with ESMTPS id D06893700F6F
	for <linux-arm-kernel@lists.infradead.org>; Fri, 11 Dec 2026 16:14:57 +0000 (UTC)
Received: by laika.paulk.fr (Postfix, from userid 65534)
	id 78DC2B8B770; Fri, 11 Dec 2026 15:50:24 +0000 (UTC)
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Spam-Level: 
X-Spam-Status: No, score=-14.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
Received: from collins (box [192.168.1.1])
	by laika.paulk.fr (Postfix) with ESMTPSA id B9C08B8B738;
	Fri, 11 Dec 2026 15:50:21 +0000 (UTC)
Date: Fri, 11 Dec 2026 16:50:19 +0100
From: Paul Kocialkowski <paulk@sys-base.io>
To: Lee Jones <lee@kernel.org>
Cc: Jassi Brar <jassisinghbrar@gmail.com>, Chen-Yu Tsai <wens@kernel.org>,
	Jernej Skrabec <jernej.skrabec@gmail.com>,
	Samuel Holland <samuel@sholland.org>,
	Philipp Zabel <p.zabel@pengutronix.de>,
	linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
	linux-sunxi@lists.linux.dev, stable@vger.kernel.org
Subject: Re: [PATCH v2 7/9] mailbox: sun6i-msgbox: Synchronise IRQ during
 channel shutdown
Message-ID: <axwXHTn5nmJQOASj@collins>
References: <20261210142101.2525555-1-lee@kernel.org>
 <20261210142101.2525555-8-lee@kernel.org>
 <axsLDCcI4i5oijLs@shepard>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature"; boundary="N98Zn9oxbvrY3XSv"
Content-Disposition: inline
In-Reply-To: <axsLDCcI4i5oijLs@shepard>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261211_081501_555679_CA49AD68 
X-CRM114-Status: GOOD (  30.94  )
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

--N98Zn9oxbvrY3XSv
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

Hi,

Le Thu 10 Dec 26, 21:26, Paul Kocialkowski a =C3=A9crit :
> Hi Lee,
>=20
> On Thu 10 Dec 26, 14:20, Lee Jones wrote:
> > sun6i_msgbox_shutdown() disables the channel receive interrupt and
> > immediately flushes the receive FIFO and returns to mbox_free_channel()
> > without waiting for an already-executing sun6i_msgbox_irq() on another
> > CPU.  Both contexts can concurrently read MSG_DATA_REG(n) and underflow
> > the FIFO, and the ISR can invoke mbox_chan_received_data() after the
> > client is torn down.
> >=20
> > Read back LOCAL_IRQ_EN_REG to flush the posted write and call
> > synchronize_irq(mbox->irq) after disabling the channel receive
> > interrupt and before flushing the FIFO.
> >=20
> > Fixes: 25831c44b0b7 ("mailbox: sun6i-msgbox: Add a new mailbox driver")
> > Closes: https://sashiko.dev/#/bug/linux-bdac10dc-aab3-41b2-a13a-eb012e1=
fd2f9
> > Cc: stable@vger.kernel.org
> > Signed-off-by: Lee Jones <lee@kernel.org>
> > ---
> >=20
> > v1 =3D> v2:
> >  - Read back LOCAL_IRQ_EN_REG after masking interrupts to flush the pos=
ted
> >    MMIO write before calling synchronize_irq()
>=20
> Maybe this would deserve a quick comment in the code, the corner case of
> synchronize_irq being called before the write is flushed due to
> reordering seems legit but not particularly obvious.

On second thoughts, I'm not even sure the read really helps.
As far as I understand we are guaranteed that the read takes place
after the write, but there is no particular guarantee that the
"write+read" takes place before synchronize_irq, which is essentially
the same issue as the write on its own.

Unless I misunderstood what this is trying to fix? "Flushing" the write
sounds like cache management, but I don't think the mmio region is
cached-enabled.

All the best,

Paul

> >  - Drop Chen-Yu Tsai's v1 Reviewed-by tag following the code change
> >  drivers/mailbox/sun6i-msgbox.c | 4 ++++
> >  1 file changed, 4 insertions(+)
> >=20
> > diff --git a/drivers/mailbox/sun6i-msgbox.c b/drivers/mailbox/sun6i-msg=
box.c
> > index 4c5669035420..3d88b779d59f 100644
> > --- a/drivers/mailbox/sun6i-msgbox.c
> > +++ b/drivers/mailbox/sun6i-msgbox.c
> > @@ -146,8 +146,12 @@ static void sun6i_msgbox_shutdown(struct mbox_chan=
 *chan)
> >  		spin_lock(&mbox->lock);
> >  		writel(readl(mbox->regs + LOCAL_IRQ_EN_REG) & ~RX_IRQ(n),
> >  		       mbox->regs + LOCAL_IRQ_EN_REG);
> > +		readl(mbox->regs + LOCAL_IRQ_EN_REG);
> >  		spin_unlock(&mbox->lock);
> > =20
> > +		/* Wait for any in-flight ISR to finish before flushing. */
> > +		synchronize_irq(mbox->irq);
> > +
> >  		/* Attempt to flush the FIFO until the IRQ is cleared. */
> >  		do {
> >  			while (sun6i_msgbox_peek_data(chan))
> > --=20
> > 2.56.1.987.g2ec0ab4260-goog
> >=20
> >=20
>=20
> --=20
> Paul Kocialkowski,
>=20
> Independent contractor - sys-base - https://www.sys-base.io/
> Free software developer - https://www.paulk.fr/
>=20
> Expert in multimedia, graphics and embedded hardware support with Linux.



--=20
Paul Kocialkowski,

Independent contractor - sys-base - https://www.sys-base.io/
Free software developer - https://www.paulk.fr/

Expert in multimedia, graphics and embedded hardware support with Linux.

--N98Zn9oxbvrY3XSv
Content-Type: application/pgp-signature; name=signature.asc

-----BEGIN PGP SIGNATURE-----

iQIzBAEBCgAdFiEEAbcMXZQMtj1fphLChP3B6o/ulQwFAmscG7sACgkQhP3B6o/u
lQwuGg/+Iw33z3RFyJe5m2v0bemKu3TTRcTr1UJ3Kc0mvp4mFkQNxRgPKTM9RJel
/rNvEcv0Mv16NFZgRULaIof8J7BGfa2GkRaE1ASQyjtTbc7vJV9nRFDZb0gWt50G
v2ypwRBSOA9Nktq2Dto0bpcNYM1bqmnHwz7ivbN3tVtt+sJer1UnLl/6qsIdGfqG
wGEuo4x9TqniCDStG5dnLuj1BedOoJS+y4DCi2sGeP4CMnQ0cJAV4IYBg93KqCIu
zC0rWjyMwfyIuUyRV5Fw4xk22/Hd3f7VfROaaAIYWZJ1mCag4/3uxccZD2zCMlBX
ZZ9nkswmtwXA/ev+PduwZZNUFaytiOfGwnHOQsgGf7mQCtyZJyELUXzEuS5U0f1f
YkIKqCYsDwLqS1OrSTS8YlFCRvyXvJBEEHJQHkgZCK4ICZ2wGu8oGsBUwMEKQYCs
5BP9yUtX2slO9fNbhgZqXiQY4i7KjMtBp1q7GkimfvX/kNhpp7LHKq/LtxoMzdFP
l1nnfR7/xker8Y6X3N20vfhBNKhZO1HARxdbXvTTP3JaaCwDY0UKHZVZ4fsbp1Bs
htukHMj2t/YpGe8pOQUzAJvVo63WhRwHjpG12Oger1dAQTvbJflBX2Pn7dd7fM5h
sVcbZEpLknplp98zqrT5/L54DNVMoPQfbJYg2DUhpa2V1M/BkP0=
=5q02
-----END PGP SIGNATURE-----

--N98Zn9oxbvrY3XSv--

