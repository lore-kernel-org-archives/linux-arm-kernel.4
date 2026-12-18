Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 71C55606A32D
	for <linux-arm-kernel@archiver.kernel.org>; Fri, 18 Dec 2026 09:02:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=1o49wIY0;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Am5nbW4y
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=fvjnjm48GnTOjh0KtSf61Gof+/q7oSuKjtappVqmHXw=; b=1o49wIY0JgGqY2seTtNDPxnzoc
	ZSxkob4PBUme9/zEJfv300tD92BFrpNseUpFlClqNvuiY3/FtwexuFzeGk20uTMTWF3mkzfXtFhgW
	CZ8oryRmImlgjBhIjGh3J3SV8xg1COxozSfnu2KCgMZxG1cTRuWkEDLectqR+RzpjSeR70YqA1ERV
	IdoTgeveD2G/1VF9HUdliqLITN6FGpLpOBG5v/yoTM4BBzsgzuWLbUu6n5IW2iPdXtkGKeq7+VqBv
	s8Mn+UO5Ily41nf5cT3hofK8G7nRf568ipCrdZ80qHD3QdHW/AmdEJBrbbI1ys40s7McDtoFRAkpg
	oY+k7ikg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeTrF-00000001ifw-3dRK;
	Fri, 18 Dec 2026 09:02:33 +0000
Received: from mail-lj1-x233.google.com ([2a00:1450:4864:20::233])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeTpH-00000001iOw-0c8J
	for linux-arm-kernel@lists.infradead.org;
	Fri, 18 Dec 2026 09:02:31 +0000
Received: by mail-lj1-x233.google.com with SMTP id 38308e7fff4ca-3bc37829faeso10187311fa.3
        for <linux-arm-kernel@lists.infradead.org>; Fri, 18 Dec 2026 01:00:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797584429; x=1798189229; darn=lists.infradead.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=fvjnjm48GnTOjh0KtSf61Gof+/q7oSuKjtappVqmHXw=;
        b=Am5nbW4yR+T5cZhsrhCIR3R3bC/wROoDJnO5RATY87RGqaW604xUaGSrwEFTjtY/S7
         Do39ubgUpQDN1XbS2T/HvKK79xsYEjR8yAl+HOjNDjwpKHhi4aznM0IR7bNjrcBc4lYt
         4/anpTVW9fW2nO7x8dYXlC0X2BDfgLlVoX6WrajGv8rsN5oZFfv1kgbnCYd5SGQiLPYX
         q3AdfKE3U7DXUIyrFAa+OeoG5FJI67yNIA0rRoniA8DGtDOMsYEp9a75b1UVo5/awo3R
         M5x88NQhLLs5kZN4Ur+0582zfr1XXTkaS62sLuF0P4PLXNjUGGexLwZdcKpmIkpFlDaR
         668g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797584429; x=1798189229;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=fvjnjm48GnTOjh0KtSf61Gof+/q7oSuKjtappVqmHXw=;
        b=rm1KOzUOH1ZETClHu6tKqgAcwABrKX6ymClBLJdhregY7Q3MyXw0/e4Pyd/HuSJReW
         hZsRGp/TUjkeIXAbJlql1DRVVHtLttSLgJPZSNJCzk7/gG4AHBYJhTIiMyw5qvkN5iK6
         43JF7Uz6LNeaJVPooGqp7gDQdeVDn24ZM7/D1AGcDisRVNkG8MQPXyGNBJE/f1t1ruZa
         Rn2VXG2KfM8QD5zwHuSQCAZobrm2khbQp2UaEeoPT/lPDkUIrBHBDsEXNq21p7JvqfEv
         3BzMk4/UwHCVQWeBqcPDT0g0nQyt3FcGINPfq+KAp8xi1QwOPDBJKsOCdGcVrXaoL3Ox
         +yhA==
X-Forwarded-Encrypted: i=1; AL+hErESjxLVlzWYWtE3V3Z2xtNcQnaUBYRQUQ6Fg4zQdCYOoBTmiYtNP6Hi+fZ8P/Db+WcBCFSyGuyw9ckRpCS1FzsY@lists.infradead.org
X-Gm-Message-State: AB4q+uHpml/J/t5gZLRt9frd+SwjS4wtfo+LVmY9/z82YQZzu2tM2aWh
	f7ezMYAE+wJHa6ua2BBaB8FFQgd3W8KV/2PLybfjub13XEOlrCIs/m5i
X-Gm-Gg: AZFdTZckSaGbcPwzk8MqfZi4uLpqutZGiW4Cj/E2HaUtatPpvFhvjWeLUftld7GGe3o
	Y6MpBeV91Z5R6N1Ou3o1raFKdi+LbZ9WfGIkBHkdwdJPiPzASK96aguBQ4uaCPYVdEzfuJ8vGep
	O4TRjNqa0XsK8OBBl9Hc+cTEtwASQgXsyYfoL55atWYdTOFba2s/t3x7TSM0/P6jnIKY1SkN+Pk
	LfnIpbxx5FvSEUhK8owN43nJtncgG8nZJqK9p1ZxLDpyltBS4oHF2in/cSag2Tfq1RG1IuXZYL6
	Se6I3b8NBzUTwUxomTKzrZOOmc7vPS7sax5R8NSaQ7gyEojx9pI7NkpVJ2HwfwqPxpOAepGsvgi
	Lq7A5AQI2MkRmMwpMMEY4f4md4dOJ3FlQskvimhJlQEKZ/3PH3cQb0vL3xz6E01b0rbRitI3XI8
	kVhmoGXBYYgryNqIkjZxKrbk15sYA6HfuZ7LhdepZhtMz85mIa0qdCe6N8HiXGW//NOGCddpV1h
	dXR/rcMwYzJqFm1w1BG3AVkDHQSuEiLTbcnNxueu6j+eXesbZox5aNCN0HFapAPEr37WlfReY6L
	qNMf/uILqET2LodFACFBEIxJzaAXplg98xQ7r176COq8DwAb6k428S56pJp8Z2bsplH5h5vDRss
	EUW/K03bVsJ4nrSwU7mA=
X-Received: by 2002:a05:6512:86c9:10b0:5c3:9d33:248c with SMTP id 2adb3069b0e04-5c55aec2a21mr824346e87.58.1797584428621;
        Fri, 18 Dec 2026 01:00:28 -0800 (PST)
Received: from gmail.com (78-71-189-157-no2450.tbcn.telia.com. [78.71.189.157])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c5403f25b3sm2275402e87.24.2026.12.18.01.00.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 01:00:27 -0800 (PST)
Date: Fri, 18 Dec 2026 10:00:26 +0100
From: Marcus Folkesson <marcus.folkesson@gmail.com>
To: Wolfram Sang <wsa+renesas@sang-engineering.com>
Cc: Michael Hennerich <michael.hennerich@analog.com>,
	Bartosz Golaszewski <brgl@bgdev.pl>,
	Andi Shyti <andi.shyti@kernel.org>,
	Andy Shevchenko <andriy.shevchenko@intel.com>,
	Bartosz Golaszewski <brgl@kernel.org>,
	Peter Rosin <peda@lysator.liu.se>, linux-i2c@vger.kernel.org,
	linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org
Subject: Re: [PATCH v13 7/8] docs: i2c: i2c-topology: add section about bus
 speed
Message-ID: <ayT2Knoi_g-toZdv@gmail.com>
References: <20261015-i2c-mux-v13-0-778a12cfe93b@gmail.com>
 <20261015-i2c-mux-v13-7-778a12cfe93b@gmail.com>
 <ayTySL3sl_u8J5Cj@shikoro>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature"; boundary="rW0dazBtfr30Kvk1"
Content-Disposition: inline
In-Reply-To: <ayTySL3sl_u8J5Cj@shikoro>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261218_010032_919469_C900F526 
X-CRM114-Status: GOOD (  14.87  )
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


--rW0dazBtfr30Kvk1
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

On Fri, Dec 18, 2026 at 09:43:52AM +0100, Wolfram Sang wrote:
>=20
> > +This is probably a bad topology ::
>=20
> Can't we remove 'probably'?

Sure
>=20
> > +
> > +                     .----------. 400kHz .----------. 100kHz .--------.
> > +    .--------.400kHz |   mux-   |--------|   mux-   |--------| dev D1 |
> > +    |  root  |--+----|  locked  | 400kHz |  locked  |        '--------'
> > +    '--------'  |    |  mux M1  |--.     |  mux M2  |
> > +                |    '----------'  |     '----------'
> > +                |  .--------.      |  .--------.
> > +                '--| dev D3 |      '--| dev D2 |
> > +                   '--------'         '--------'
> > +
>=20
> ...
>=20
> > +Supported controllers
> > +---------------------
> > +
> > +Not all I2C controllers support setting the bus speed dynamically.
> > +At the time of writing, the following controllers have support:
> > +
> > +=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D   =3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D
> > +i2c-davinci                    Supports dynamic bus speed
> > +=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D   =3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D
>=20
> This list will be outdated soon. I'd rather add I2C_FUNC_DYNAMIC_SPEED
> so it can be even checked at runtime.
>=20

I will remove the list and look into I2C_FUNC_DYNAMIC_SPEED instead.

Thanks!
/Marcus

--rW0dazBtfr30Kvk1
Content-Type: application/pgp-signature; name=signature.asc

-----BEGIN PGP SIGNATURE-----

iQIzBAEBCgAdFiEEBVGi6LZstU1kwSxliIBOb1ldUjIFAmsk9iUACgkQiIBOb1ld
UjKzzg//VMCuIMqbkcK0WtJ5iEDllMPjMJ+k4KAsTSy5emdvw024gsBJb/1RZUGS
88nJvLVGkckL84BVGA9iCEi1m13SJSCg87m1ujFRev8RLk6+b+SkaYr4pxl+ngx3
LVMufSACSvlu24d699iwQSQJ7D7fCHxj8oOH6G3ccyPRj1+3179MKCLBcLb6NZSc
s1EGmu0ciFGSQJI3iPDrAQ5o+MX3kYvGV68M4W0eRchdiwnZdestqaMIEHSTSiWK
HxT7beboMNf306yKGNBM5qRx6E36gsYjOeJPuczJilU65ONwxNMZ5Ghr0YeEKjzA
n4dtFHI+msvYdVYZkPeg09CTlYJ46r5LpV6ChlwRc5K33uDJVcZL/34ad2zu09zR
bCILz5RlAc24vtJeJB6QwvINmV/uxDdevIO2hyMDWLj04i3ZHO5oRgUEfwhSd3Ka
i0OYDlsONXMEa5vjFnF2mXthyQ/+draLp5jHSDl+95UKsk/SdavOlsLyYyq1O7Ly
MVdBgAvI0LbXBYnxVj2hs0mLHVhjThTHYWl+DWsT3T/6oT8zBzGwYRDNJiOiSisW
iHJ5zhZWoyv9v1FpAxCIk+oZDZxVKbujKUVHdPggGxqOIMn+sgQ0mz0PTnso0d5Q
S8xoCkaOJ+MwUodWC7gcWoOrTyupG0g+AKthjKmlR4NtUmO6Zvw=
=GeZF
-----END PGP SIGNATURE-----

--rW0dazBtfr30Kvk1--

