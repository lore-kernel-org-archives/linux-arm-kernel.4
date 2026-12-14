Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CD554606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 14 Dec 2026 14:28:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=BFbRtYHn;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UcPxz2UQ
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=bQ4uy65JQ+t2cZ18rlRVibMYKH8TMJq9f9pXZKOLjV0=; b=BFbRtYHnZ+iD0eVwvgO6GAUqcD
	FA8JXZexyZm+BLDqFPk0wQ3MXv58GGmVSvioED5bQ+msjOUoM7okOmAhd/4W955rT4e5sGNbvvjKR
	glFPdgdbX+Eot8OrY65SUqyGuqGuna+GXjNt5iRb1So9kaIHsVkh1gERwai1TkU6zbMX6rw3Z03uN
	44PjrrKJuAZ4oC44hzwYfbnY8yZ9f7Z3UfwDcAavgFaGMTTfMOsIEsvS5CxW+qcmwuSC0nuZgLdHv
	1h03QZvLUfJ5Sj3ZF+XOdAam3pJDggWO5OBokMKZwu5ilWMWaOvBpPIRxXa2zc2zuXWwl5eaabDxs
	eR7AK3ow==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd72q-00000007p7o-3fA7;
	Mon, 14 Dec 2026 14:28:52 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd72q-00000007p7i-0gMh
	for linux-arm-kernel@lists.infradead.org;
	Mon, 14 Dec 2026 14:28:52 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 93FB7434F4;
	Mon, 14 Dec 2026 14:28:51 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6A3011F00936;
	Mon, 14 Dec 2026 14:28:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797258531;
	bh=bQ4uy65JQ+t2cZ18rlRVibMYKH8TMJq9f9pXZKOLjV0=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=UcPxz2UQOamDffwV149gAH1mDUJUPbtFkwbsMmMgM3aqs6j26tnpfEi8jaXkOqay8
	 ptKBXkyqpCxi2tdmX94NXR+SojwH8Kuf3vnGTf6PF3Vg6yEb8zV1dF3wka00BQRSj0
	 SPTFCU3d7DV0JBHeftCI/wjScebMwIPobqifmmcovrV6nxqav45BRaMrOTH/Cpd3mm
	 +ifuLchLSK8XIDnu2w1sMHRD+lHEvlPX8NRnuy5pZcsQP5IOXWVYqS3lMMTXfEkSWr
	 cyrMZGDtLdRue/HJZQ4D487Vl9h/ILOKVjltJf6Ovi6aowsW5euGt95SGtiki0W07J
	 dZy2oJu+0XXIQ==
Date: Mon, 14 Dec 2026 14:28:46 +0000
From: Mark Brown <broonie@kernel.org>
To: Amelie Delaunay <amelie.delaunay@foss.st.com>
Cc: Hao Jiang <haojiang@stu.pku.edu.cn>,
	Alain Volmat <alain.volmat@foss.st.com>,
	Maxime Coquelin <mcoquelin.stm32@gmail.com>,
	Alexandre Torgue <alexandre.torgue@foss.st.com>,
	Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>, linux-spi@vger.kernel.org,
	linux-stm32@st-md-mailman.stormreply.com,
	linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org
Subject: Re: [Linux-stm32] [PATCH] spi: stm32: disable the IRQ before
 releasing the DMA channels
Message-ID: <9edf4750-9178-4e66-9e7f-1b0c8f5197c8@sirena.org.uk>
References: <20261212092855.2753230-1-haojiang@stu.pku.edu.cn>
 <d86fd61d-a4d3-45a9-8253-0cf7cf7991fa@foss.st.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature"; boundary="7AMEWppPWSXIknf9"
Content-Disposition: inline
In-Reply-To: <d86fd61d-a4d3-45a9-8253-0cf7cf7991fa@foss.st.com>
X-Cookie: You buttered your bread, now lie in it.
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


--7AMEWppPWSXIknf9
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline

On Mon, Dec 14, 2026 at 10:16:17AM +0100, Amelie Delaunay wrote:
> On 12/12/26 10:28, Hao Jiang wrote:
> > stm32_spi_remove() releases the DMA channels while the threaded interrupt
> > handler registered by probe is still active: devm_request_threaded_irq() is
> > only unwound by the devres release that runs after ->remove() returns. An

Please delete unneeded context from mails when replying.  Doing this
makes it much easier to find your reply in the message, helping ensure
it won't be missed by people scrolling through the irrelevant quoted
material.

--7AMEWppPWSXIknf9
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQEzBAABCgAdFiEEreZoqmdXGLWf4p/qJNaLcl1Uh9AFAmsf/R4ACgkQJNaLcl1U
h9C0Twf/fEEacI1fJQ1cqfY4AdNZinG1IOHqrQrGEB/+hS1lKYULBA0/S6VHVO3W
ooHZS7kBV6xYwRTeTkLs6Rj8FNX5CrVXphAff9zwN8t+TxkhcsTwErDVpoEjmsWA
0iJGYilQZdKGfP72zg2KhcoFmHnSlq3mKIZroHFbyGVDu8+h2D7S5FviA9wFZ/i9
Pjq77OrgnzE7IkgFldJqYbyTYzvKAGZ1cH8WWkA4vQSWEOM02Bs37Wh5Derk5tDf
MYMswrFNWePxpO9POXy8ciroswfC9C7fU/VhUJdfraR1ppEvGMDZONnuv/Dl1LKL
YgBsPp38EaeYRe8WBK+A8AfVWdOsWw==
=6wsI
-----END PGP SIGNATURE-----

--7AMEWppPWSXIknf9--

