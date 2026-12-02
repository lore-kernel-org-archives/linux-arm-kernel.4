Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D76F4606A327
	for <linux-arm-kernel@archiver.kernel.org>; Wed,  2 Dec 2026 16:46:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=QQNcS26z;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=k22TcdAf
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=pW1TQ0du7AsMpuCUkEhySSqer5G2fK69q/6ZF5JzEWE=; b=QQNcS26zs9Gbyl0CPKUu5lUgR7
	sY4TD/iCwjNeWIBHnehEv5Go8Y0fvInD0ornKUJH7YBINcck9J3imQ2T2dYnRaHk3pm2xc9ELTTne
	5bXBAv4QuOXZ44S3pO8TUfKB7n+z53dhDcXpt+aRj2v3YcXWyN7biFytC1/d32667aWobe+vENleZ
	qLZnYekN4BTiWV6eg7Ow3/1TArGmraLCa2A0YIeQtiZvk4paR6NK2EMUIv2Q8lhoTuiVp0I5qFQ22
	i8F/8UUBTk8ZnWA9MzCd8T5dAoEtClFKRWlDSH8oObgKKUFQbcN6Np78OTh7NJyM/5OnRi6Y/YhZL
	kzbKOC8g==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYlxM-0000000Bqti-0PX2;
	Wed, 02 Dec 2026 15:09:16 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYlxK-0000000BqtA-1rP0
	for linux-arm-kernel@lists.infradead.org;
	Wed, 02 Dec 2026 15:09:14 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 6DF3B605DF;
	Wed,  2 Dec 2026 15:09:13 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 421B31F00896;
	Wed,  2 Dec 2026 15:09:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796224152;
	bh=pW1TQ0du7AsMpuCUkEhySSqer5G2fK69q/6ZF5JzEWE=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=k22TcdAfEwxTyWKVIHVGi0w6VCqAUd9yxE6duaZvO9oP4d49Kbwfel7HBStiF6OLt
	 cD0lsd830yXc99SZ/3mbEYUSp5+ozqI37kzERW/7s0nLd2cQlUiSvuAaBIu40GXnJV
	 96mTljw9RDGxzMv2dyPOAplgRCrkUayIk/JJq5fKIKGd9doBdFNeY+Dg3pY2P2feeM
	 AQ6w/YJnJEUM98MRGsFsmpN3IoDN1LjG1eibhEin2T5vXz5Rzb1BygSMaftUNmAJ38
	 vJ680EYst7nyper1bS9i+/DnB1bdJfnnLaL7gO7d7DVZBzDTGjKNMIc/pDPzBsJxsJ
	 InPDov9sZjrxA==
Date: Wed, 2 Dec 2026 15:09:07 +0000
From: Mark Brown <broonie@kernel.org>
To: Nguyen Minh Tien <tien.nguyenminh@embeddedlinux.blog>
Cc: Ban Tao <fengzheng923@gmail.com>, Liam Girdwood <lgirdwood@gmail.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>, Chen-Yu Tsai <wens@kernel.org>,
	Jernej Skrabec <jernej.skrabec@gmail.com>,
	Samuel Holland <samuel@sholland.org>, linux-sound@vger.kernel.org,
	devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
	linux-sunxi@lists.linux.dev
Subject: Re: [PATCH] dt-bindings: sound: sun50i-h6-dmic: Add Allwinner A733
 compatible
Message-ID: <90876a6a-824d-4f21-beb3-3d77ccd47e63@sirena.org.uk>
References: <20261202150446.174811-1-tien.nguyenminh@embeddedlinux.blog>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature"; boundary="TOvRdbNimT/NI6wd"
Content-Disposition: inline
In-Reply-To: <20261202150446.174811-1-tien.nguyenminh@embeddedlinux.blog>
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


--TOvRdbNimT/NI6wd
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline

On Wed, Dec 02, 2026 at 10:04:46PM +0700, Nguyen Minh Tien wrote:
> The A733 DMIC uses the register interface supported by the H6 driver.
> Add its compatible with the H6 fallback. The documented FIFO-status
> reset value differs from D1, but the H6 driver does not access that
> status register.

Please submit patches using subject lines reflecting the style for the
subsystem, this makes it easier for people to identify relevant patches.
Look at what existing commits in the area you're changing are doing and
make sure your subject lines visually resemble what they're doing.
There's no need to resubmit to fix this alone.

--TOvRdbNimT/NI6wd
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQEzBAABCgAdFiEEreZoqmdXGLWf4p/qJNaLcl1Uh9AFAmsQNJMACgkQJNaLcl1U
h9DEugf9H+CKVPB0i3We1sFJfclrWdEbS0OhNp1RPDbap+XuugfSN/TfoIfKexKp
Ov5NIpoUuziot5KrYqAime08NwkBX3rLSJb/SRtzy4pAHBiaar0f9MWSFB22BD2G
sRQpW9sy4tjbCI5DeTGdC3C4RjV5wnycqV8iHSGAZvApoI9fVCgNMiwcVTFtZl58
c/Mra+TmPstV7Xe+dN+ol5KJCSUzuTv6mVA570MLWifjwjEmoBwuoHLW4kdZ5U0e
enCFQmLJi0vUWuLcvTjhQTF9mJs6wthhFKhxwP1KM/4vDxSus9RxesL+R6y0bc6b
iikp0InVQF3XbCeKvBHzWratS1LMYw==
=QUt5
-----END PGP SIGNATURE-----

--TOvRdbNimT/NI6wd--

