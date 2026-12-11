Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 380AD60A3804
	for <linux-arm-kernel@archiver.kernel.org>; Fri, 11 Dec 2026 12:36:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Hw/augdJ;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FQKKhhdB
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=N0lVp+ll8kwKyVHZPwlMiHlzHahlW9jn/SyHMnerQb4=; b=Hw/augdJQTgzr7qGKpdrfBzbC5
	ADiOjPV4hBo3T8dfGM8HrP+P6r/UJCBzPZuT8Akxh2NYhnbws935up53EyfwNKGEEV5KE1QRRLAwH
	cjTgqnbk7cKQSJGffP9MZhbe3+nVu0hwn58XKwU18QvWx7eTyb4IjvsGbbD1elldoZ5fS76vEdzlj
	qYNCOhv6V/63wefmNjfzk1efUDYa1OoRuRzbh+6wFoSmfpIHahzS3DoAsvXF6xVuL3iHkWAnhKSTS
	QV2V8Ltu/wlsmdV/9PZVk1q5LFJQk9Xyq6wPjcZWaBsD/5sayhaFoLG9q3ElXF/4n4vCD1twC6hbL
	T0H89nZQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbzrO-00000000her-033C;
	Fri, 11 Dec 2026 12:36:26 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbzrL-00000000heU-3xnt
	for linux-arm-kernel@lists.infradead.org;
	Fri, 11 Dec 2026 12:36:24 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 0427761EC4;
	Fri, 11 Dec 2026 12:36:23 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E84791F0092B;
	Fri, 11 Dec 2026 12:36:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796992582;
	bh=N0lVp+ll8kwKyVHZPwlMiHlzHahlW9jn/SyHMnerQb4=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=FQKKhhdBu6BVxbMmYRQucdWpj1eZaEbrb13GfE5rDw66yg53PEvwH6GcgicpcJz6N
	 3HbJYAivk7wbGEOGpHa5kfzubNB+3QU0KO7SYx9txAQOnDIaWLaKCHk0hZ0Zlq2gPA
	 QSjkxYF+gwp66mzoMQKSgAPNXS1/GEPxLtVYPJwP6cGCfo23btB/1CQgA4ozSv20ii
	 LXrTlddg4vJsFhFQV57QKz1391YdW2s1mh183/xXB1t1eOT9o/lXNKuG4n4Ipnt8CO
	 ZvpDYbFGHgHMqSUtV1mY1YvSkLSQEZnubIZ+cQaDpSeR8G6hYbjxsU9mnm3vCvx489
	 D5fJsns8qr+nQ==
Date: Fri, 11 Dec 2026 12:36:18 +0000
From: Mark Brown <broonie@kernel.org>
To: Jacky Huang <ychuang570808@gmail.com>
Cc: Miquel Raynal <miquel.raynal@bootlin.com>,
	Shan-Chun Hung <schung@nuvoton.com>,
	Thomas Petazzoni <thomas.petazzoni@bootlin.com>,
	Steam Lin <stlin2@winbond.com>, linux-spi@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH 2/3] spi: ma35d1-qspi: reschedule during long PIO
 transfers
Message-ID: <8e654b1f-061d-413a-8c75-267687cbda63@sirena.org.uk>
References: <20261118-winbond-upstreaming-ma35d1-qspi-cont-read-fix-v1-0-e5066ad2efe3@bootlin.com>
 <20261118-winbond-upstreaming-ma35d1-qspi-cont-read-fix-v1-2-e5066ad2efe3@bootlin.com>
 <179692142444.176092.15328537165369399840.b4-review@b4>
 <e04176cd-7539-4cf6-b4a3-081c37304c80@nuvoton.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature"; boundary="tjqUm7CertCjl9j8"
Content-Disposition: inline
In-Reply-To: <e04176cd-7539-4cf6-b4a3-081c37304c80@nuvoton.com>
X-Cookie: Never trust an operating system.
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


--tjqUm7CertCjl9j8
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline

On Fri, Dec 11, 2026 at 01:19:51PM +0800, Jacky Huang wrote:

> > > +             if (i && !(i % NUVOTON_QSPI_MAX_TRANSFER_SIZE))
> > > +                     cond_resched();

> > This won't trigger for NUVOTON_QSPI_MAX_TRANSFER_SIZE or smaller
> > transfers but the driver asks the core to split the message into chunks
> > of that size so it should never trigger.

> Thanks for taking a look. I agree that the condition won't be reached on the
> regular SPI message path, where the core splits transfers into chunks of
> at most 4 KiB.

> For supported SPI-mem operations with native CS, spi_mem_exec_op()
> calls the controller's ->exec_op() directly, bypassing that splitting.
> With patch 1/3 applied, the driver passes the entire data phase to
> nuvoton_qspi_txrx(),
> so a data phase larger than 4 KiB can reach i == 4096 and call
> cond_resched().

> Since that's the path this patch is meant to cover, I think the code can
> stay as is.

You just need to pick a slightly different number (say subtract 1) here.

--tjqUm7CertCjl9j8
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQEzBAABCgAdFiEEreZoqmdXGLWf4p/qJNaLcl1Uh9AFAmsb7kEACgkQJNaLcl1U
h9Da4gf/eGSnkQhFWCeH8UgiqUznSvAXzgNLmVapqNiESOpjnn98AY2qRsM5KfxQ
C1+LplP2wXeC0eOEDFOR1pU7wVj4P3+IixNJI7ScAv5r7EV7JshlCDjNT34Yi4ew
ksSTNoPV9BdB+4Djpd4Do/uDr4qwOlm+5xFLAlUNtgA6ylLaoVdOaF+eQyw2jDil
8XM4NvD+ENXTQv3FiUPWg7+PtgXsjaVGRf/4pnga+Sm0Ms3CqYgJbdj5ec5mvDqp
D9jNmsiherljox2rjn4tl9FoN7npeodJIk5VcAztrbuVkqbSgioz+vUpVV8zw206
D2YSyNASJzi0QmrY0aUDrB+WmWF0+g==
=O012
-----END PGP SIGNATURE-----

--tjqUm7CertCjl9j8--

