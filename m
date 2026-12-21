Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 15970606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 21 Dec 2026 08:08:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=GKp2kdto;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=UubdPdnJ
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=TDefRzcp0V3Iyp2HXAvjvEILR7kTNL8iTFkQ8To4eSk=; b=GKp2kdtolrih9pkBc39R4wxJVe
	c64UPwab0DFSjCHEhuSSpqBEHJAra4EzLoC+02G873PSsn6IR++pBaTi8IYjCpFOgkiDzkfcivBSN
	uZB8YydS+FkKSmbPsSGb+P+G42UU6j2cPjb7BgI0cmWnWcMWgydCojvaiZyNbkxaubsdTJd8p1scR
	NPX8fT0YAhSOPSZEkeDZYPQv9ShVnMzfN7VRXKw0iuHUfo7cJhl1qTH2+MuDpTggW8oUAftBRoaOy
	UCpvmP1d3RK3u+B/WkaMLHRbsioEvtdDFv9IJtfzWHU1A1XxyLS3iYMDkMdehq7s1YvkIGKcrJ7Q0
	ZKeity3w==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfYR1-00000007Q4m-0Kke;
	Mon, 21 Dec 2026 08:07:55 +0000
Received: from mail-wr1-x433.google.com ([2a00:1450:4864:20::433])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfYQx-00000007Q4L-47F6
	for linux-arm-kernel@lists.infradead.org;
	Mon, 21 Dec 2026 08:07:53 +0000
Received: by mail-wr1-x433.google.com with SMTP id ffacd0b85a97d-4ed5ab3b0bfso2272462f8f.2
        for <linux-arm-kernel@lists.infradead.org>; Mon, 21 Dec 2026 00:07:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1797840469; x=1798445269; darn=lists.infradead.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=TDefRzcp0V3Iyp2HXAvjvEILR7kTNL8iTFkQ8To4eSk=;
        b=UubdPdnJPzENRJPYP1UUyqwwgpDOC19U6kOC4SESFTy14RypMUW+ggPMXdZE5fX+M3
         wjHjCpGGivTJrHFWIrshZXvCf6HSZPdyvtCbtpLR+XSgicjYfhttXQF/8OGsNnWnBxLG
         Du0/JqMAuj+smY2dPSWgXZ/Q3eGf5ZE11+msDynd10buCEwbHA4M8QouukXfasNhSmAs
         2LSHXb2fk5lFg4dd5u+LvmX326OGYunSSxhRfKj25sTmUgTn0z3lakeo9E/ubInSEtpm
         YxfzHDKySXMCvmAiBAe8w3vJ/ZUrHDCi+0hmg6XVwAWATFokifu/Aoj56WwHf69Znn1W
         yFwA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797840469; x=1798445269;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=TDefRzcp0V3Iyp2HXAvjvEILR7kTNL8iTFkQ8To4eSk=;
        b=KXEWcC8l9+aeWpGS5OfQlTtBorwEVeuleAVY5tm3AsgvF+qb2v3MbiCzF+eqjtwKen
         8ivj+vZN/BrzG1+VP7i4QtgqyluDK+oNjIWz52/2StvKO/q6c317moewWM9yyuDJ1X1z
         hcvMuTXQHDcVbQzrMWosDRbjr1o5lq1C1pddFcwEDrMrP29RnxUZ9YvKRezVH9hXwd00
         XVARaN7/GnVLcgt7dFNLUc21Nl78I5S+GJcdSfWGE25O91Q/CrBC4E6mW+tB4ArCfJl2
         k+AQzwW6gzOOW1bhrdrPEFA2NL8rgyLcmXLItzh/5Fm8EFynvKJ1TubUDnDHMcAC6E0l
         j+Ag==
X-Forwarded-Encrypted: i=1; AL+hErGDsf/vPC+KTjZOMe/9n/AOJh6QLxS9WhRSRsbt5iX+6VXZnlKysxwK/h0ycv5Aesdar5KIJ1XYgKvN8jI7weKN@lists.infradead.org
X-Gm-Message-State: AB4q+uEvsZ+gDjSadhxsg8XffSECYZOgBUq6pTkSWNabBgEcAqwvKPsX
	cG3xxIgBJ5F9jEKKnPbwVaWEvVQ9rewthq2PltojRpz8a8xWU4uVA5S7EfbNXnQltO0=
X-Gm-Gg: AZFdTZdntIb615nZQmdAQ6R/1i/3Jbxx6tnoCEQwj4f01CoAtn9iY/9DvLJ82tNiI5W
	Yrnta51y9MPJZ4Pawswp+jyBx3YMdFoqMGOyAU+Wl53gRDVNDlsPnxOrNt4CjcH4g7B/vr5xPV6
	ZUcoX4v7AEkrIfriRyewwJPbHSOG5Ux4/qzaZBvozBdnwJ5K3JGC3FQ1pPDaiXV6BUiWsbA8mJJ
	IoZvzeP7Ek3UQqHcmlCxzEdqZ1+7UeNC03TKM3pEJCcy5Z3zNGGQvDRsjkuJ729F68/DscHnpQA
	Xs5WIF/YhqkQcMj5ijxxl2JFQ6/Iy9qQ4zgQL2oTK8msY1GWLKZK+r/QOZukLDDIyGApqHMFwBZ
	IFAlWhGYjnb/IleNdS52jfZgwGSczpP+hUA0ihjxl/PzNlmeR8NMHAJEm/UIYMAl+kftpCcPO4S
	NhDE/w29WuL7fA9ScqVyAJo7gICt+zjk5V0Jdn3kzHwP53UBG7GK8HCDQTy0yqvE4zYafGLP//0
	dwtvsq4+x+3M/q7bOpEpV1e89d32KEb+IqRCG7I/97OmI/56ENtx0jJLw2o3R2f058bQTV6PcOo
	HllVEMtmfgoXBI2x5Tdk+EWs8tXJXiRQ4AqHBRrP6Wlp9X00M5cNk9dYahtAkYbtynljdgQHoEq
	jxBWrywCt/Y4qmMZh5GgfRl19UFlznIpQhtBX2A==
X-Received: by 2002:a05:600c:64c6:b0:4bc:319b:358 with SMTP id 5b1f17b1804b1-4bdb2545b3fmr95419715e9.6.1797840469545;
        Mon, 21 Dec 2026 00:07:49 -0800 (PST)
Received: from localhost (p200300f65f125a08249dda7ed5574628.dip0.t-ipconnect.de. [2003:f6:5f12:5a08:249d:da7e:d557:4628])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdae4ed232sm178985785e9.10.2026.12.21.00.07.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 00:07:48 -0800 (PST)
Date: Mon, 21 Dec 2026 09:07:47 +0100
From: Uwe =?utf-8?Q?Kleine-K=C3=B6nig?= <u.kleine-koenig@baylibre.com>
To: Alexander Sverdlin <alexander.sverdlin@gmail.com>
Cc: Mark Brown <broonie@kernel.org>, Liam Girdwood <lgirdwood@gmail.com>, 
	Jaroslav Kysela <perex@perex.cz>, Takashi Iwai <tiwai@suse.com>, Chen-Yu Tsai <wens@kernel.org>, 
	Jernej Skrabec <jernej.skrabec@gmail.com>, Samuel Holland <samuel@sholland.org>, 
	linux-sound@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
	linux-sunxi@lists.linux.dev, linux-kernel@vger.kernel.org
Subject: Re: [PATCH 3/6] ASoC: sunxi: Add Allwinner A100 audio codec driver
Message-ID: <ayjdmI9xzTT74get@monoceros>
References: <20261219203215.343285-1-alexander.sverdlin@gmail.com>
 <20261219203215.343285-4-alexander.sverdlin@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature"; boundary="b4ix2ag7p6mmg3n2"
Content-Disposition: inline
In-Reply-To: <20261219203215.343285-4-alexander.sverdlin@gmail.com>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261221_000752_040781_5C9F4BAB 
X-CRM114-Status: GOOD (  14.76  )
X-Spam-Score: -2.1 (--)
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
X-Spam-Status: No, score=-7.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


--b4ix2ag7p6mmg3n2
Content-Type: text/plain; protected-headers=v1; charset=us-ascii
Content-Disposition: inline
Subject: Re: [PATCH 3/6] ASoC: sunxi: Add Allwinner A100 audio codec driver
MIME-Version: 1.0

On Sat, Dec 19, 2026 at 09:32:06PM +0100, Alexander Sverdlin wrote:
> +#include <linux/mod_devicetable.h>
> [...]
> +#include <linux/platform_device.h>

Please don't include <linux/mod_devicetable.h> which gives you more
build dependencies that you need. Just <linux/platform_device.h> for
of_device_id is good enough.

> [...]
> +static struct platform_driver sun50i_a100_codec_driver = {
> +	.driver = {
> +		.name		= "sun50i-a100-codec",
> +		.of_match_table	= sun50i_a100_codec_of_match,
> +		.pm		= pm_ptr(&sun50i_a100_codec_pm_ops),
> +	},
> +	.probe = sun50i_a100_codec_probe,

You're aligning the = for .driver, but not those of
sun50i_a100_codec_driver. I'm not a fan. In my subjective opinion, just
use a single space before a = because that's the only way to prevent
diverging over time without patches that touch more context than
semantically necessary.

Best regards
Uwe

--b4ix2ag7p6mmg3n2
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQEzBAABCgAdFiEEP4GsaTp6HlmJrf7Tj4D7WH0S/k4FAmso3k8ACgkQj4D7WH0S
/k6xUAgAji4HKK6YKToWhU5roYJWOa6mCnHSRliuKpeECIw9t/aq+NZvVKUvWnM6
Pjh0hRLlDlIftHaKRf0wIM+0+g2Fl2vQ6cEu6F9a7OPEKvrA/ku2+qgD5qN4L/xs
kpD1rbE1FdrfQltu35IkQl+jy027NTTEdqkuenaaaGWxO0hVgKG+X+4b/XmIAEm6
nKs8POBw7OB351QBf4QKRZy946OB7qonoAxrZp1IBHbZ9NzpMTBBIwado/CHUA4o
vyWF9k7RvyIjdaExjVKtLadXa8mY+KpG1a6kstUO+ed0P8ejGVZQMxXlV7QertNl
hclarTiIc7CzwDmcDb1nVWUPsIRgHQ==
=kY6u
-----END PGP SIGNATURE-----

--b4ix2ag7p6mmg3n2--

