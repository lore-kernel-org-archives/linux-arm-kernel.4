Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6E3F2606A331
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 10 Dec 2026 20:11:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=dXIsn2p7
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=27KIFN8UEQAKwZZb7nxa9zWu7zt23dHwTp42qgEI0mM=; b=dXIsn2p7HCUHhc15td52bhGpzv
	bEIlocbf4IQ3gV0cmr4tY3wBTtkvzf7J2hGH3ztF2NVXM3X8kEgk6EihmqMBVSHVdYUkiWHXHhTBf
	EX9XM+EwhtVaN8mVMiY2lkXL0uyHJ0Zm7EgUtPa/klgwAKLxZ8xat2nTS8ERdQv1nDNGJfV9uAZP6
	l1vv13NsvT9IFCzqhsQmryxTHdofD8IRoaOro70pRD5BZje7eNRbNu26MkrnEyPFYPtPSN0dPjbTB
	+74eGgGf1xcm0Bnf8Kz1Sc4Dm6Eo/LXPCXS9TYiw5l5vT/VeYDt/+Ls76oKO9/E1k6UkhklyASPGD
	230hDHiQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbkTv-0000000GUEe-0kjo;
	Thu, 10 Dec 2026 20:11:11 +0000
Received: from leonov.paulk.fr ([185.233.101.22])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbkTq-0000000GUDU-4BmS
	for linux-arm-kernel@lists.infradead.org;
	Thu, 10 Dec 2026 20:11:09 +0000
Received: from laika.paulk.fr (12.234.24.109.rev.sfr.net [109.24.234.12])
	by leonov.paulk.fr (Postfix) with ESMTPS id D6CC23700F70
	for <linux-arm-kernel@lists.infradead.org>; Thu, 10 Dec 2026 20:11:01 +0000 (UTC)
Received: by laika.paulk.fr (Postfix, from userid 65534)
	id E06DFB8ADE7; Thu, 10 Dec 2026 20:11:00 +0000 (UTC)
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Spam-Level: 
X-Spam-Status: No, score=-14.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
Received: from shepard (unknown [192.168.1.1])
	by laika.paulk.fr (Postfix) with ESMTPSA id E327DB8ADDE;
	Thu, 10 Dec 2026 20:10:59 +0000 (UTC)
Date: Thu, 10 Dec 2026 21:10:58 +0100
From: Paul Kocialkowski <paulk@sys-base.io>
To: Jonathan Cameron <jonathan.cameron@oss.qualcomm.com>
Cc: Lee Jones <lee@kernel.org>, Jassi Brar <jassisinghbrar@gmail.com>,
	Chen-Yu Tsai <wens@kernel.org>,
	Jernej Skrabec <jernej.skrabec@gmail.com>,
	Samuel Holland <samuel@sholland.org>,
	Philipp Zabel <p.zabel@pengutronix.de>,
	linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
	linux-sunxi@lists.linux.dev, stable@vger.kernel.org
Subject: Re: [PATCH v2 6/9] mailbox: sun6i-msgbox: Free IRQ before disabling
 clock on teardown
Message-ID: <axsHUntGUb1wAaKL@shepard>
References: <20261210142101.2525555-1-lee@kernel.org>
 <20261210142101.2525555-7-lee@kernel.org>
 <20261210104636.00007e4e@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature"; boundary="XvJGZeS8Uj2v7g1u"
Content-Disposition: inline
In-Reply-To: <20261210104636.00007e4e@oss.qualcomm.com>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261210_121107_475004_C18F513C 
X-CRM114-Status: GOOD (  36.83  )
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

--XvJGZeS8Uj2v7g1u
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

Hi Jonathan,

On Thu 10 Dec 26, 10:46, Jonathan Cameron wrote:
> On Thu, 10 Dec 2026 14:20:28 +0000
> Lee Jones <lee@kernel.org> wrote:
>=20
> > sun6i_msgbox_probe() requests the interrupt using devm_request_irq()
> > before initialising mbox->controller and mbox->lock, while
> > sun6i_msgbox_remove() manually calls mbox_controller_unregister() and
> > clk_disable_unprepare() before devres frees the IRQ.  An interrupt
> > arriving during probe failure or device removal can access unclocked
> > MMIO registers or freed controller data in sun6i_msgbox_irq().
> >=20
> > Retrieve the IRQ via platform_get_irq() and register it with
> > request_irq() after initialising mbox->controller and mbox->lock, then
> > explicitly call free_irq() before disabling the clock in both the probe
> > error path and sun6i_msgbox_remove().
> >=20
> > Fixes: 25831c44b0b7 ("mailbox: sun6i-msgbox: Add a new mailbox driver")
> > Closes: https://sashiko.dev/#/bug/linux-b10c9846-995f-40c3-a18c-97b9cb0=
d0611
> > Cc: stable@vger.kernel.org
> > Reviewed-by: Chen-Yu Tsai <wens@kernel.org>
> > Signed-off-by: Lee Jones <lee@kernel.org>
>=20
> Dumb question from a drive by review... (waiting for an LLM :)
>=20
> Is the mbox->clk used outside of probe and remove?  Doesn't look like
> it and if so why not devm_clk_get_enabled() instead of manual enable.

No it's not used, we really just need to have it always on.
We might need to disable/enable in the suspend/resume path in the future,
but it looks like it would still play well with devm_clk_get_enabled.

> Fairly sure that resolves the same ordering issue as what you have
> here and is simpler.  An not particularly adventurous follow up
> would also use devm_mbox_controller_register().

Yes I think converting both clk and mbox to devm would solve the
ordering issue in a much nicer way (which is using more of devm, not
less of it). Then the remove op can go entirely.

All the best,

Paul

>=20
> If not, this is fine.
>=20
>=20
>=20
> > ---
> >=20
> > v1 =3D> v2:
> >  - Collect Reviewed-by tag from Chen-Yu Tsai
> >  drivers/mailbox/sun6i-msgbox.c | 22 +++++++++++++++-------
> >  1 file changed, 15 insertions(+), 7 deletions(-)
> >=20
> > diff --git a/drivers/mailbox/sun6i-msgbox.c b/drivers/mailbox/sun6i-msg=
box.c
> > index 1cbc4d478beb..4c5669035420 100644
> > --- a/drivers/mailbox/sun6i-msgbox.c
> > +++ b/drivers/mailbox/sun6i-msgbox.c
> > @@ -12,7 +12,6 @@
> >  #include <linux/mailbox_controller.h>
> >  #include <linux/module.h>
> >  #include <linux/of.h>
> > -#include <linux/of_irq.h>
> >  #include <linux/platform_device.h>
> >  #include <linux/reset.h>
> >  #include <linux/spinlock.h>
> > @@ -48,6 +47,7 @@ struct sun6i_msgbox {
> >  	struct clk *clk;
> >  	spinlock_t lock;
> >  	void __iomem *regs;
> > +	int irq;
> >  };
> > =20
> >  static bool sun6i_msgbox_last_tx_done(struct mbox_chan *chan);
> > @@ -255,11 +255,6 @@ static int sun6i_msgbox_probe(struct platform_devi=
ce *pdev)
> >  	/* Disable all IRQs for this end of the msgbox. */
> >  	writel(0, mbox->regs + LOCAL_IRQ_EN_REG);
> > =20
> > -	ret =3D devm_request_irq(dev, irq_of_parse_and_map(dev->of_node, 0),
> > -			       sun6i_msgbox_irq, 0, dev_name(dev), mbox);
> > -	if (ret)
> > -		goto err_disable_unprepare;
> > -
> >  	mbox->controller.dev           =3D dev;
> >  	mbox->controller.ops           =3D &sun6i_msgbox_chan_ops;
> >  	mbox->controller.chans         =3D chans;
> > @@ -271,14 +266,26 @@ static int sun6i_msgbox_probe(struct platform_dev=
ice *pdev)
> >  	spin_lock_init(&mbox->lock);
> >  	platform_set_drvdata(pdev, mbox);
> > =20
> > +	mbox->irq =3D platform_get_irq(pdev, 0);
> > +	if (mbox->irq < 0) {
> > +		ret =3D mbox->irq;
> > +		goto err_disable_unprepare;
> > +	}
> > +
> > +	ret =3D request_irq(mbox->irq, sun6i_msgbox_irq, 0, dev_name(dev), mb=
ox);
> > +	if (ret)
> > +		goto err_disable_unprepare;
> > +
> >  	ret =3D mbox_controller_register(&mbox->controller);
> >  	if (ret) {
> >  		dev_err(dev, "Failed to register controller: %d\n", ret);
> > -		goto err_disable_unprepare;
> > +		goto err_free_irq;
> >  	}
> > =20
> >  	return 0;
> > =20
> > +err_free_irq:
> > +	free_irq(mbox->irq, mbox);
> >  err_disable_unprepare:
> >  	clk_disable_unprepare(mbox->clk);
> > =20
> > @@ -290,6 +297,7 @@ static void sun6i_msgbox_remove(struct platform_dev=
ice *pdev)
> >  	struct sun6i_msgbox *mbox =3D platform_get_drvdata(pdev);
> > =20
> >  	mbox_controller_unregister(&mbox->controller);
> > +	free_irq(mbox->irq, mbox);
> >  	/* See the comment in sun6i_msgbox_probe about the reset line. */
> >  	clk_disable_unprepare(mbox->clk);
> >  }
>=20
>=20

--=20
Paul Kocialkowski,

Independent contractor - sys-base - https://www.sys-base.io/
Free software developer - https://www.paulk.fr/

Expert in multimedia, graphics and embedded hardware support with Linux.

--XvJGZeS8Uj2v7g1u
Content-Type: application/pgp-signature; name=signature.asc

-----BEGIN PGP SIGNATURE-----

iQIzBAEBCgAdFiEEAbcMXZQMtj1fphLChP3B6o/ulQwFAmsbB1IACgkQhP3B6o/u
lQytHBAAmP1gJS7ECByqVsfHXWv1FgQsyLgGParLbaLpS1S7NqDkXakFS3UM4l0f
rjq9VwpZ+y87MFmrtsNK0IubKTAC5JQpQwXl3VQdDRdFhTIwDk6UVcKxTiVvFUCz
kgorYb4E+6DeZxkjteUVdD0oXyQuwguLEtvmqPjzgjzIPf2yER8vb8LAUKiVjlCZ
RATzfj59UAzJuNmulu49hinrGWTFUEAcbgShnw28JQUYjofhZsTKSGSe+aCwtr8g
Lpya9SRFh5JmBdlsmtJvmuPnnBqsgeqUFi16zAl/H2MYJmv9rSXClx9IcXRRPJvK
hx6IBhxRaVrZYd8EO4OiFVyOZ6ZNCK9rf+BAGg/2AyRD5Ih6PS3lCF0l+/E+jyMW
TKAoxCeWKdSvbZzmGh3xUSRbzhwQub0JzZuWuyhGH0PzHayvSadjZGyC8OlScTYB
XgQYK9j50C8pqHZijleDCwK9vqPkUK3SX0n/B02GKpbx8Ig7HFDyvAbLtwhJpMNs
SkQppKrGX5sQaHd97+Wacaf0VIHHVg4PqdzRkWBWh9529IArae6ftXRU3Tujmsjj
CrGXgCTs0rrwc+yQ98rbX0B44zgp8oq/mmf73HmquM8RS2gi+iOA5MnF5W/5U8HI
0ffhwns+YmHemZknWXpu1GekPbgZ50QtYlzhEawsLq3u/L3RS0c=
=yc0s
-----END PGP SIGNATURE-----

--XvJGZeS8Uj2v7g1u--

