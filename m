Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DD5FD606A336
	for <linux-arm-kernel@archiver.kernel.org>; Fri, 18 Dec 2026 08:51:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=KAzKCZmE;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XlKHv6ei
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=6N4a45a+iSp680jCJy3F9ilCT+IhjigcGD3YNZdp4q8=; b=KAzKCZmEW0lGjL06mBBKsqw0fx
	049vaNGO+SmBxg9sWJGaViUi8bbh1zw2T2noKcia2z1UkM3t5Qqe78BkxoJ32ppMCPtDfNSgSOuHF
	hY3p3TuLOGFjp/NGIRwvJEQEmLcR5QILwf7zsOBLghs3kcqlPP6LRbqyit7d8G5gfGnA/2Qv78cs9
	6Udlek1L9wsSxgwcoooWoVgV5qzd1n0bg6Vo+G9BqnBGBWdY7lTgJjGHY1tA0D37nXWDRmtmTTEf7
	m8XypOVg0QUnY2Jlw5vPn4C6qMnVDpUrJtoa5dpQ3/2H7WlekiUD6pd3cqoUHTeNlXGG1KtTOwZv7
	GxlgHWBg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeTgS-00000001gng-2jF0;
	Fri, 18 Dec 2026 08:51:24 +0000
Received: from mail-lf1-x130.google.com ([2a00:1450:4864:20::130])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeTgP-00000001gmk-3iYs
	for linux-arm-kernel@lists.infradead.org;
	Fri, 18 Dec 2026 08:51:23 +0000
Received: by mail-lf1-x130.google.com with SMTP id 2adb3069b0e04-5c51a145899so400811e87.1
        for <linux-arm-kernel@lists.infradead.org>; Fri, 18 Dec 2026 00:51:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797583879; x=1798188679; darn=lists.infradead.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=6N4a45a+iSp680jCJy3F9ilCT+IhjigcGD3YNZdp4q8=;
        b=XlKHv6eicrCH/2humG2NTsxpnXN6e270KxsItXgxIEPpAZ6Fbl6KOZo6+cx8JdCz0B
         cI7J3+akFqjBLiZ5qCtgV8ibnQlKUQCD5dSA50r8MXbcyzzzJzBdKIhwRsW/IorTCtk4
         y1khh4C1na38Sr5lVWNAjQTSSVE+wPFiw9yw8eAy4p764kjNZo519H0c3gz+iPGRGUnz
         bzeagwVpas8zvYmHw6NRwnasFjzGE7RK23vYvuM4vT8lWIe5fadSeLN9C+Xp3JfUDEBR
         WU0YyPNsb5mDBicpK1RZsPSVQ6R+DtbyNn7PUdQNDjaWQR4rSf8bSF3Q8f3yGw35yMCe
         XLQw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797583879; x=1798188679;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=6N4a45a+iSp680jCJy3F9ilCT+IhjigcGD3YNZdp4q8=;
        b=E7KuApYCcrGsIM8a8xFxb7YrxijbpSqjZeEEl8dNR+AjPXTOeSBIwZeqbIW6vQljLz
         7VyaIiChZNfONLgv2bFwBj0MJNR7GL4VsiwtFoDp6UNvFDE0v4EdCy5n2UYC1rWI4HtT
         bkfUqbC5Qa3EJnUGDswc0h04JGUVs0iZbLJU/a/U+3wawWBWm8BkzeBVaZXoAyyHxlLA
         Dc7t0HV8BClAcp6IaFcyy/m1P3jt4XYsQh5mrrXqrsxrgrRr1S9qLp67V+rTvCo3GCLn
         m2INGu0tZN/65aBcHmrjswYBZ+m3J0Qs45nlv/c5e7/Nd5rdW9x//MVYOyHOR1ybpgdZ
         99pg==
X-Forwarded-Encrypted: i=1; AL+hErFHdc8lH+jbVLCxbHhIH1if1Zj6OU/uBuKPCWPDnKDSq2vcfX5i/S/4foMkn4s6dz3qDgCVIt9YRUiEEtjaPnJI@lists.infradead.org
X-Gm-Message-State: AB4q+uGESC9rcbxLTaw7Tt3s1pz4fZ53DbtGM+5K8tpVJpqO1By38OR2
	WzUXwH68I30OJI0rYQwg1k8ih04tR9Ar8+k+RHLRMG09tB273LQIZGDx
X-Gm-Gg: AZFdTZevwP79ctFhANdWOKe1VEpkZg3w2SbpTvVlCw3aT6WFl9dnUByiQlhUEhP7FEu
	3jzFJmUhWa0HTvgtqsPWIGRrHgDEQuPyPdyWKDYuxM8c6WUMB9Fp6fqioqFkexslONl5jgJPWLZ
	HsMCAfhQlqOAao72XW+FgL4n5sC2E8VSrVIE8hUXNu4ciJ3ioaTJdsxBOZgGtLalrebQ3Iara9R
	fNJRkjUhKjGM3XR8i8WWSPviD3ZrMR4M580ARYLVpeDxtS8zmnpVJguNDut0M8Bot2B7CbXe7L4
	ULzOsE+CzkQwryC4VKgoQgQLaIn9dFmr8bsgUPvSjO93bX6h2pcSFvQ8SLzQuP+NUm/7VL4hAXd
	IpArcGGcrHlpni/SCx4dM9nSbnXOlxaag4eaWH7q4hMBQGNErpS9xoIwgG6ne+aM+94/K3LmV3q
	J2aAIoaKUd7fw5IqYd6tBx7Zsn9Z4g88wSY4r0+PW2a/1BvA2aNQTSaaL0OJ+sBd8vbmx1QhSr2
	R9NmXz7Ow9ZQjflec1xVTMZ6nLIauFmN4kDk2V28WyU5Lvk1quqFFIlKzhgmpNdy7oDabQ1+Twq
	2GHaqsjUASbcFTndZua4D3Zr/NzASEGBQlf9aBdoYfl2c72ZyeXRS/h40CVD2MXONbctyUEPQLE
	k19JBRTQY0m9huQGDoyo=
X-Received: by 2002:a05:6512:2512:b0:5c3:9bae:199c with SMTP id 2adb3069b0e04-5c55ac90723mr985590e87.19.1797583879067;
        Fri, 18 Dec 2026 00:51:19 -0800 (PST)
Received: from gmail.com (78-71-189-157-no2450.tbcn.telia.com. [78.71.189.157])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c54040df08sm2307551e87.62.2026.12.18.00.51.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 00:51:17 -0800 (PST)
Date: Fri, 18 Dec 2026 09:51:16 +0100
From: Marcus Folkesson <marcus.folkesson@gmail.com>
To: Wolfram Sang <wsa+renesas@sang-engineering.com>
Cc: Michael Hennerich <michael.hennerich@analog.com>,
	Bartosz Golaszewski <brgl@bgdev.pl>,
	Andi Shyti <andi.shyti@kernel.org>,
	Andy Shevchenko <andriy.shevchenko@intel.com>,
	Bartosz Golaszewski <brgl@kernel.org>,
	Peter Rosin <peda@lysator.liu.se>, linux-i2c@vger.kernel.org,
	linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org
Subject: Re: [PATCH v13 0/8] I2C Mux per channel bus speed
Message-ID: <ayT0BLcnzMCeEt6T@gmail.com>
References: <20261015-i2c-mux-v13-0-778a12cfe93b@gmail.com>
 <ayTwdT_tktKzde8a@shikoro>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature"; boundary="PXx2tUkojDvVha8p"
Content-Disposition: inline
In-Reply-To: <ayTwdT_tktKzde8a@shikoro>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261218_005121_969057_A341577B 
X-CRM114-Status: GOOD (  12.47  )
X-Spam-Score: 1.2 (+)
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
X-Spam-Status: No, score=0.2 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,FSL_HELO_FAKE,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


--PXx2tUkojDvVha8p
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

On Fri, Dec 18, 2026 at 09:36:05AM +0100, Wolfram Sang wrote:
>=20
> > This patchset has been used and tested heavily the last months
> > on a custom board based on a da850 (DaVinci) platform.
>=20
> I assume the drivers you changes (ltc and pca) have also been used in
> this setup?

Yes, but with more focus on pca as we decided to go for that one.

/Marcus


--PXx2tUkojDvVha8p
Content-Type: application/pgp-signature; name=signature.asc

-----BEGIN PGP SIGNATURE-----

iQIzBAEBCgAdFiEEBVGi6LZstU1kwSxliIBOb1ldUjIFAmsk8/8ACgkQiIBOb1ld
UjJO9g//Yw2TeRRRKJcHZObpsa1krkiQEe+GdGG9Ov9j1bk9a5wE1x4bJ7NjGi5N
6c0TVedrqzKb6608rTV5GAK4dQUrmgxTGLHyvkgVJVISaUql1/AM0DZ01DvgSd2s
KyHJz+pzHcrZc1q/HOsxvqSk2hPrjin1+4SL6JH43OekUApKh4/xJSmwN/84rjtC
yYzZUSOCp2WZG2OBcqOEO+2DeH+HAW8Ns4Hh9+yPuavKuaJjLAdWPniPPojI5Hst
4KqNpc6kQFwTEXPGEYZiMJ4UrGgRNoDkG5jQVE/bfnmDQOGn9ahMU/U8m1kGobib
tlDJhyswT3/WSwbCy1X57DxRPNzj4fERl4Wg7mAE/S7WzdOm3IAxC32Krkji2Tlq
wvx5o3fyNL7KA3gd88pNM43wXesPvmYxOOPiPQHN4vBeO67QnycP0vXRIJkpwhyt
C6kAScG7sSUXArRPvENoJsi71QVs35HBru5w3uAiUXguQYFlXWUSg0oWhtwKdXz+
PG0cOVHNrB8aaUw/dR2UTEdpGoiif7e97wvqk9Czcp+FVZVRiF9Q1U++n2p5HXH6
GhsTLmVNkKSo2ZRmlICmOAR6FGXe/JIXJGTeadUQLIH9susFEiPaXvsniWv69dpq
NEkVzaGfaA/yZ7O/EBwuRpYLXUIOUrbqh3BpLRf6XZo8z4n8XzE=
=E6TI
-----END PGP SIGNATURE-----

--PXx2tUkojDvVha8p--

