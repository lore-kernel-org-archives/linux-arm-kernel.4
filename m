Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BA101606A69B
	for <linux-arm-kernel@archiver.kernel.org>; Wed,  2 Dec 2026 18:34:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=GgNii9e9;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MGxMdDRm
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=ap7y2wT3h0411qOALVicoSflj462aC3l2ittbBgwo2s=; b=GgNii9e9q5t2PmwoilpcNf8pY9
	5bxaXXILbCGAHHnR3zVOsvL/1WV8QGF5lxcLe61dqp5bg3bxtiGzZWFP6G46h0atYLzeC6v0m5hjE
	pRSzJSFzcvQ3JidlCt4wgQ43IRZbbj6pkCD8ngKedpf6/twi0IH2MUsqCSThH2oj1fr0fDkRSPEPi
	yCztPYeA3Rlzc0R/naG5QorDqw1ni7yB120DJpnQHnhL+w9zcVhc20X1kApJ1Eq9eDxwBrzalEqsm
	N8X+3Az695GgI2wJZlxn3dINBbjY6zNAZRuA2pPAOVDlruQ6Pd4XRv/cb8KYzjojt4Zt8hVnydWN8
	CZxSbDcg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYlws-0000000Bqrw-41qS;
	Wed, 02 Dec 2026 15:08:46 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYlwr-0000000Bqra-2yLF
	for linux-arm-kernel@lists.infradead.org;
	Wed, 02 Dec 2026 15:08:45 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id BE5E2626DE;
	Wed,  2 Dec 2026 15:08:44 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AF6871F00924;
	Wed,  2 Dec 2026 15:08:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796224124;
	bh=ap7y2wT3h0411qOALVicoSflj462aC3l2ittbBgwo2s=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=MGxMdDRmg5pR+f54orJUvjJXoPL7dsv9jzN+qrVgCgzhKrluoTMWZK1wHxjAABg0T
	 kMqUdDTBfP5US/vin4JUoF2tW25osWjQXDsLSxqX4K249yF4GC7kOo8v+PqOuorYVL
	 lDo1Z4WXX4loEnNz/4MgpaeicrDPw1EMyLnZY51cLhDGZfp9WaYwXrG5BuAKq6SIG8
	 euxDBV6c4Y52egbSbb8MV4n/jsqgaJeYqY2DhtFOL+8zuynNDXwRjn8iSvw+eJSZzS
	 OGWhWz6i6urbmhp/T3lGwTknFg+QVWnf3mtHiW535kQoNfW1XMj6sJpsPWQfK+VIYQ
	 H9vFzT8KCeHnQ==
Date: Wed, 2 Dec 2026 15:08:39 +0000
From: Mark Brown <broonie@kernel.org>
To: Nguyen Minh Tien <tien.nguyenminh@embeddedlinux.blog>
Cc: Liam Girdwood <lgirdwood@gmail.com>, Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>, Chen-Yu Tsai <wens@kernel.org>,
	Jernej Skrabec <jernej.skrabec@gmail.com>,
	Samuel Holland <samuel@sholland.org>,
	Maxime Ripard <mripard@kernel.org>, linux-sound@vger.kernel.org,
	devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
	linux-sunxi@lists.linux.dev
Subject: Re: [PATCH] dt-bindings: sound: sun4i-i2s: Add Allwinner A733
 compatible
Message-ID: <a691651b-3bb0-49f3-bc4b-5506b9104df9@sirena.org.uk>
References: <20261202150416.174091-1-tien.nguyenminh@embeddedlinux.blog>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature"; boundary="k+K44IxWwv68uwJV"
Content-Disposition: inline
In-Reply-To: <20261202150416.174091-1-tien.nguyenminh@embeddedlinux.blog>
X-Cookie: Everything you know is wrong!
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
X-Spam-Status: No, score=-5.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


--k+K44IxWwv68uwJV
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline

On Wed, Dec 02, 2026 at 10:04:16PM +0700, Nguyen Minh Tien wrote:
> The A733 I2S controller shares the D1 register interface supported by
> the R329 variant. Add its compatible with the R329 fallback, retaining
> the existing clock, DMA and reset requirements.

Please submit patches using subject lines reflecting the style for the
subsystem, this makes it easier for people to identify relevant patches.
Look at what existing commits in the area you're changing are doing and
make sure your subject lines visually resemble what they're doing.
There's no need to resubmit to fix this alone.

--k+K44IxWwv68uwJV
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQEzBAABCgAdFiEEreZoqmdXGLWf4p/qJNaLcl1Uh9AFAmsQNHYACgkQJNaLcl1U
h9A3igf9E4c7LdzF+wCyLT//FSmUUKZwUV7rl6Y2zXR/mOpbRjRygzd+A0aQPUXB
OBRucDA7cWgg/RXZwZgHvEhSEs//bAOUM1Yo/k12f8pPrzny71dkM0nT23SNWp0E
1OMj6duZAwEiVTdoxgvHHE//K21qD0duMp5BUJIJrh+OxFeFIPVZ1/kdVoblFJdy
ypUDM/6n5ZZgy9IcInB9Axv4z0CsjpDELGJF1yN1ccXKAiYoybZ/PHB+oVKEUfT0
cgitTf3QwdrZDaANjWOpRegA+PFACC+9h4b6olaHfksQjLLkEJPKa8JEmO1LaWXR
m8kc8p4A6BrNBPNjwx0I+tLCIRPtTA==
=Bp65
-----END PGP SIGNATURE-----

--k+K44IxWwv68uwJV--

