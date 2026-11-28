Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 375B7606A31C
	for <linux-arm-kernel@archiver.kernel.org>; Sat, 28 Nov 2026 17:26:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=0rZAPcyZ;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lC+oM9TZ
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:
	Content-Transfer-Encoding:MIME-Version:References:In-Reply-To:Message-ID:Date
	:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=UIILhKy62VyJFc6RnljuS0mhwPuvuDQXc8wKotcHbgM=; b=0rZAPcyZ9TLkZcZLEEGO/IyWMI
	HIqp2QCVF876038bU0EkQ2eK5vrUZJTB8lPfsRioqqjZrbZXTuXVrKnrRynBROvg3wVaAeUkYnZ7e
	mIyybfFvnvU6GcPfyQTGwsP8WxKpDi+SnhsKIE1KG5z+Ai4GTQTHV+1uCDs0zDPpUDNjiiTewhxm/
	nRnbPAxmfwh+kxnbTqqYVW3EUjGj62yBcbbhxevGr79d/p0kdO8A+e3ZQcFtu2R++j8HQybANefpC
	9Eqb1ErvhejKtoBYNUAnD6mTHu4Oisa5XljLBZ+DbxKoU/edfzqwX+xpNr3r4Ox/xl1xvtEn3opKd
	enNgTg2w==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXMBb-000000012QY-37fo;
	Sat, 28 Nov 2026 17:26:07 +0000
Received: from mail-wm1-x32e.google.com ([2a00:1450:4864:20::32e])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXMBY-000000012Pl-3hTI
	for linux-arm-kernel@lists.infradead.org;
	Sat, 28 Nov 2026 17:26:06 +0000
Received: by mail-wm1-x32e.google.com with SMTP id 5b1f17b1804b1-4bb702a7548so83034175e9.1
        for <linux-arm-kernel@lists.infradead.org>; Sat, 28 Nov 2026 09:26:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795886763; x=1796491563; darn=lists.infradead.org;
        h=content-type:content-transfer-encoding:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=UIILhKy62VyJFc6RnljuS0mhwPuvuDQXc8wKotcHbgM=;
        b=lC+oM9TZsIG/BGgTZlsAD7fujgsTkFYXaS3vA2aTTxffSGh5Cdt4KcixVX7omQYBpK
         CBtL4tv4iKR0ZaZWPfmEDCjyHbKQCyf5p7VPG5ZFDjPvA1G+yMwJqaEF4sWLc4L2lfyO
         GFXkRx+abYFaBkUNoRdYkWSag/x/29qaDTL5uBWGKU96gHkZ47+QRn0SIH05c5+4swuq
         pLWp1K0wqpt8ag4p3vLX5xNK/z0/hCvcWz4Z2VDRQwdknGt5pM1PweI8oIesijyYO0C2
         44F+DNPz77Rj6HbvBxG6pTwA3n9p5S7QhUVUS/Yu2F3uKmHO/sQTXsHY/byJlp8i4gZM
         I3/A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795886763; x=1796491563;
        h=content-type:content-transfer-encoding:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=UIILhKy62VyJFc6RnljuS0mhwPuvuDQXc8wKotcHbgM=;
        b=NaMlGvF3uuB6c+Kpf2KIfvQnrIuJMz50NPEWT+p1p5PKOcsvARQHorNrVexmX/ngLw
         uiAgcxOSGFdGASWwTgkBa7RtdDWZrj02aSn26IEfG4VGa/wSbBf8f2kqA/RIv6cs4lOC
         rW+GkQnq8wxGdEXSWDsjdH7M8nToq5sA5oMXkebOzZtqxMxzUZ7i0MHOGntOdNJscpiK
         53tghdRkU1dwuhg5il4HSr8S/EPDoE5gLfnO2QZ5sdphZ1N0edKSSO8oltR3fUM1GWuM
         /LJgE1gaGAmhR8Ufcw9c4ysFmoYeHv48tTsZvCAUjRAu5cMYao1FMzXCr05k8esWmVIc
         cPGw==
X-Forwarded-Encrypted: i=1; AL+hErEbz7NhMVz6EJUUZvpwhYzoqOUF1XCHLUf1DZ1zLfp9g5PRUf+IZKMIzbVWUdhs/w0AwCAFL9+lkdD5nt36Chvl@lists.infradead.org
X-Gm-Message-State: APuU4Z9VMziuuiPBrKtlZJz+i63rQjTNsG+eXiV+A+QJlovpGgxEcuuy
	g2hSw9Cm5mNidXDzEFk97Jsfu3KbcngKUaCbPHEdRzdnQLvxsjEXnGW/
X-Gm-Gg: AZFdTZeIH09XP2HvrWKmG7F/b/EE2mo/ATv1DkaKVWcSuQyoVparGwSNGc2HgiwzDVt
	s2qAnLqg/MjlIeo1Q+CBaCuqfGzO7vwj8ZEPAeDcsB4DOUsjPrvyskuxP8JeeMSlHqXQhhZH92O
	bpUWRZVFBrWY6040OFFHzAAUEVY5SC8+8Kq+dw1rdUtEW9+1K+03YIbsv4OiNQnRG6koa0wSJsY
	OrTtIQMJUPL08ird4A04tCbSY3YoFn/Nbh94RfEXnSr7wMw+JtTfC99C96jUKzs2vI16fVHm2Ov
	KbnH2iryAXufj4O2YSVpmZAfo7RNc+U2ry2cylY6a7JD8IEjwIaBinzaXwfoDM2eR9HYSNJL5kT
	2Ay7eTFMYGiVZS7MdaKGDNGF2IN4RpqTpjsApyczWeLSIZeSkurfgyskRGFAbIqFabCEDQFXh8K
	xMsCaZQgpx0Czziqc++4eq+baapu49vfyBV8yq5unQUtt2wZrKb1DHzWcKp4KBA2qM5877zBr92
	mB4ARnkIcXyq73dqykYm/6KSPmBGKwT8fu7LiGlEev8k2b+flYtDIdvBIwDQIXoOeawBPKicfSH
	T1wb53N8QxrhGXM1e/Pa8VryrGaYts6/2OfHlo6BlquY+scov7DaTlhiBCfpyl8fAc3dftc9XCf
	nwWp1HtVOxlkBF6/ji/LV41qyiX7j/JjkOAqUnJj9jyWzQ/8fYNN+tqG3o9MAmEYMZvfADG+B/g
	K7E1plcYCPg1i7ouwI+Rm6KrAhQp4mreMMICwqi/DW0Zm7BaXVmnqRqrBGyM2g9KSHQdiv7+rrd
	yoRtkq42rshp7NZ924Z4twMPQ==
X-Received: by 2002:a05:600c:828e:b0:4a7:7f3f:6f8e with SMTP id 5b1f17b1804b1-4bb8878702emr606270145e9.0.1795886762883;
        Sat, 28 Nov 2026 09:26:02 -0800 (PST)
Received: from jernej-laptop.localnet ([2a00:ee2:6a02:9300:bb69:6bcf:1b11:e85b])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab6baa3882sm53160557f8f.49.2026.11.28.09.26.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 28 Nov 2026 09:26:01 -0800 (PST)
From: Jernej =?UTF-8?B?xaBrcmFiZWM=?= <jernej.skrabec@gmail.com>
To: Ulf Hansson <ulfh@kernel.org>, Chen-Yu Tsai <wens@kernel.org>,
 Samuel Holland <samuel@sholland.org>, Alastair D'Silva <alastair@d-silva.org>
Cc: linux-pm@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
 linux-sunxi@lists.linux.dev, Alastair D'Silva <alastair@d-silva.org>
Subject: Re: [PATCH] pmdomain: sunxi: pck600: Initialize pd->pck in probe
Date: Sat, 28 Nov 2026 18:25:59 +0100
Message-ID: <M_-Hi7UNTRSu4uxAGeGpEA@gmail.com>
In-Reply-To: <20261127080625.1982574-1-alastair@d-silva.org>
References: <20261127080625.1982574-1-alastair@d-silva.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset="utf-8"
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261128_092604_937380_6AAEA9C2 
X-CRM114-Status: GOOD (  11.83  )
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
X-Spam-Status: No, score=-12.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Dne petek, 27. november 2026 ob 09:06:25 Srednjeevropski standardni =C4=8Da=
s je Alastair D'Silva napisal(a):
> sunxi_pck600_pd_set_power() dereferences pd->pck->dev on timeout.
> sunxi_pck600_probe() never sets pd->pck, causing a NULL dereference.
>=20
> Assign pd->pck =3D pck during probe.
>=20
> Fixes: 76e4310115ca ("pmdomain: sunxi: add driver for Allwinner A523's PC=
K-600 power controller")
> Signed-off-by: Alastair D'Silva <alastair@d-silva.org>

Reviewed-by: Jernej Skrabec <jernej.skrabec@gmail.com>

Best regards,
Jernej

> ---
>  drivers/pmdomain/sunxi/sun55i-pck600.c | 1 +
>  1 file changed, 1 insertion(+)
>=20
> diff --git a/drivers/pmdomain/sunxi/sun55i-pck600.c b/drivers/pmdomain/su=
nxi/sun55i-pck600.c
> index 81c3b18a38a4..46632278b8f4 100644
> --- a/drivers/pmdomain/sunxi/sun55i-pck600.c
> +++ b/drivers/pmdomain/sunxi/sun55i-pck600.c
> @@ -175,6 +175,7 @@ static int sunxi_pck600_probe(struct platform_device =
*pdev)
>  		pd->genpd.power_off =3D sunxi_pck600_power_off;
>  		pd->genpd.power_on =3D sunxi_pck600_power_on;
>  		pd->genpd.flags =3D pd_desc->flags;
> +		pd->pck =3D pck;
>  		pd->base =3D base + PPU_REG_SIZE * i;
> =20
>  		sunxi_pck600_pd_setup(pd, desc);
>=20





