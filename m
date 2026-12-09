Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 56B66606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Wed,  9 Dec 2026 16:30:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=feXrz2ri;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Ia1XVXMQ
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:
	Content-Transfer-Encoding:MIME-Version:References:In-Reply-To:Message-ID:Date
	:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=l1fCzgeakUxWPnEghfjJyAKAl9VrVSDgwik//VjoIjo=; b=feXrz2rioMuEEHYXpKTySecJ5x
	2gNCuovWB4mk0ny7GQSW3XkEfjf4JvW2l9XVVqTAA1xWGZnm6DA6mdQmWrjNamzscEYe+UUX2rrJs
	HsVelhVvr0ZiVBBElgQ7d5ZMMyDVMgMd4SesWF3bz/wKiLWSmSfACUFjBZ4ggmWNs6RhI44klixzy
	joHrndBENOFxm3flj58QlHlM3VWReq5ZfXDiw24sGKxY6Aiset5LMZM6lgmeaSV/3X2/F8eEV9OMF
	iuip//y2/XA7J6mDH6xOH7PrMtj64SMYCdmPxijSGo4cPhb7zQaoqvK2muBLRAia/bNqpQGMQaNVj
	AFlz2yZQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbKZ2-0000000CdQu-1PTo;
	Wed, 09 Dec 2026 16:30:44 +0000
Received: from mail-wr1-x42f.google.com ([2a00:1450:4864:20::42f])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbKZ0-0000000CdQD-2e7G
	for linux-arm-kernel@lists.infradead.org;
	Wed, 09 Dec 2026 16:30:43 +0000
Received: by mail-wr1-x42f.google.com with SMTP id ffacd0b85a97d-4c4b8e58c9aso663411f8f.0
        for <linux-arm-kernel@lists.infradead.org>; Wed, 09 Dec 2026 08:30:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796833839; x=1797438639; darn=lists.infradead.org;
        h=content-type:content-transfer-encoding:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=l1fCzgeakUxWPnEghfjJyAKAl9VrVSDgwik//VjoIjo=;
        b=Ia1XVXMQMDmhltekQqNU9OaEtp/prE7k5LyFY3wDtfnprVAtbxbSWNKyMK1d/yjGdO
         sanFcs5zO0n2gFzbz9Ms1z1/r82TIK5aZjer4En+Ei5MTne77+QHef/ej1KESaMKRXWP
         hmVBRJ4l6opEV7FHS25DBKkNxRG7SCLU+fOuSSnr9VJrOyJwz1Odj5yGrz0323RYkXtr
         TZdzao3Zxf8X/x244b7LiTk0Ukh4Crv9SYTY7w4pBE2p0pZV3QsW2wRQXIpSk6HMlpaE
         Kk5YA2Zx8WCMC00CVsjN1ekOGKb5qWc7THoUazQbLYY0WqG8mJGJwKXM6mEIBKQEX5ai
         E4IQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796833839; x=1797438639;
        h=content-type:content-transfer-encoding:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=l1fCzgeakUxWPnEghfjJyAKAl9VrVSDgwik//VjoIjo=;
        b=MZrUB8zslrXagyCoD9AgqDdDmLg4XqWnWYDnKNRrMtrKkZ+GO4s2Q7zAaMg0inaWMX
         BB8Li1z94+MzbwH4yOH2I2jzT07/s08I43Rfx0bl5WGcBQde7D/z2UE4jmhVBmTIe+fz
         /DsBcpHd2/FWV9TQoREqY3zb0warobiyFjG4YOrAnJO0c/jA6qXMCDYgkU260NCWq59K
         2Vl8V1oFIwcsgILXPyzIa3Ik3w2cp8xussOSSZcXTgrZlHUDRKsz3XQpAomq+dXiuFSV
         IJoZ+th1Ja1geRyetSVBlp0DabSu7+sHTLX4J+3eoCJnXOthAnGGSpku4fuEz8qQvsj7
         jhJQ==
X-Forwarded-Encrypted: i=1; AL+hErE7yt50+VRgZqJnWAkH6rcoNSaVlO98/BuN8py0FnaVgUbsZU+Nb6yKMdoVaMcZm7BJW8qrGP+djjXcfq3Hlzvh@lists.infradead.org
X-Gm-Message-State: AB4q+uHlPSB1XCnvchd5jAtpUpfDFEjpRiAovJpaLqhtSTJsLfwq+b/x
	gDr3eJd06HEhLQju9QbZfKR/CJELLkb8aTk30tbA7GJNcIejCNofaDFH
X-Gm-Gg: AZFdTZetJinrwScdTKukR5LE/Grs6DW/VDrqrfJtIOsESlb/h1QsOmx2i9iNk7eyQRI
	8dQKF9YOB6ufFuZgMuxpkjXCMe+7TtdR1rsW9RE5IRD3pQl07NQ34CuXIagTUcFwCIIxklSWzdC
	JJAHDGug531n/ty1aNhwn28ulT3tecpQOsa5B4n1XFDlaS1jPjvQk4KHWkWzGWe5+1OWGrhxZbb
	qzdxwxNxgvydTYjWZ+r2ZEpKRFPGYZeHuxg+4HRAqug3Djpi8ruzI5QzHn97RKSw2DWWQ66dZMZ
	CoCjCoHJthR2opdXbUkQ3geOxwTnC3JyFEjGDmKfRNsJB7VSo5cjQU9lexWpc2uFiKcXtmwEk97
	a0JQWYKGh3C99ix+N3/S7dUIfwIcq7cu9oIbSCMiQ4DJ0qMor++jntiEmBJicbst7vJaBmX+zay
	zSkUWV3bcgeUm/5hM5ekCLDv1kJ2TIZRaD4KbEnMNfu9OYfm7gir2OR+Dg/so/NVKwAnHN7TtZG
	5bZbK95UTJr5/nv+b8+diVlI54yj1C2jfZzEuC5aPPJ2ECvZF6s5OiGQsgjjYXngiDB7uYF+/dU
	/G7ec8YEVYrdm6vPzVa4xhd99Bk+lckoPxDxsXTJ/HvGjU1fAtFxR8+ntAg2Y3p7GVKO3g5kC5f
	BXk78QUtp0gb9+V55ZB01IcQRc6axie5oHcz53mvrHubvbPe2uNjYcm1OGduRdMZkZoXSEABaDY
	Zm5aT05nAoyuRoBC+iMPjMPET6AGm1wrwtVGf3uCGMARZHDDmCR7fmsxHJMntJ9qcuSpRk8cEbo
	e1V99KRBUlLvhu7uXILj41k1Lw54QyOpNJdJkfcar4eXg+RIFkBJyQS
X-Received: by 2002:a05:6000:4411:b0:4d3:8d53:3309 with SMTP id ffacd0b85a97d-4e0483c315bmr4323498f8f.31.1796833839247;
        Wed, 09 Dec 2026 08:30:39 -0800 (PST)
Received: from jernej-laptop.localnet (213-161-4-90.dynamic.telemach.net. [213.161.4.90])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e027be5dc3sm6422699f8f.14.2026.12.09.08.30.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 08:30:38 -0800 (PST)
From: Jernej =?UTF-8?B?xaBrcmFiZWM=?= <jernej.skrabec@gmail.com>
To: Chen-Yu Tsai <wens@kernel.org>, Jernej Skrabec <jernej@kernel.org>,
 Samuel Holland <samuel@sholland.org>, Chen-Yu Tsai <wens@kernel.org>
Cc: Andre Przywara <andre.przywara@arm.com>, linux-sunxi@lists.linux.dev,
 devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
 Cristian Filipescu <filipescu.cristian@gmail.com>,
 =?UTF-8?B?T25kxZllag==?= Jirman <megi@xff.cz>,
 =?UTF-8?B?Q2zDqW1lbnQgUMOpcm9u?= <peron.clem@gmail.com>,
 Jagan Teki <jagan@edgeble.ai>
Subject: Re: [PATCH 3/9] arm64: dts: allwinner: h6: orangepi: Fix VCC-PG supply in
 common dtsi
Date: Wed, 09 Dec 2026 17:30:37 +0100
Message-ID: <2ZP4UpZsRt-e3Z_Y_3EjxA@gmail.com>
In-Reply-To: <20261204171319.745792-4-wens@kernel.org>
References: <20261204171319.745792-1-wens@kernel.org>
 <20261204171319.745792-4-wens@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset="utf-8"
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261209_083042_707434_FC8F7E2F 
X-CRM114-Status: GOOD (  15.12  )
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
X-Spam-Status: No, score=-13.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Dne petek, 4. december 2026 ob 18:12:53 Srednjeevropski standardni =C4=8Das=
 je Chen-Yu Tsai napisal(a):
> According to the schematics, the Orange Pi One Plus, Lite 2, and 3 LTS
> all power VCC-PG (alongside VCC-PM) from AXP805 BLDO3 (1.8 V) rather
> than ALDO1 (3.3 V), while the Orange Pi 3 overrides it to its own 1.8 V
> vcc-wifi-io regulator.
>=20
> Point pio vcc-pg-supply in sun50i-h6-orangepi.dtsi to BLDO3 so Lite 2
> and One Plus configure Port G for the correct 1.8 V bias, and drop the
> now redundant override from sun50i-h6-orangepi-3-lts.dts.
>=20
> Verified by comparing compiled DTBs for all four Orange Pi H6 boards:
> Orange Pi 3 and 3 LTS DTBs are identical, and One Plus and Lite 2 only
> change pio vcc-pg-supply from aldo1 to bldo3.
>=20
> This patch and commit message were drafted by Antigravity (AI coding
> assistant) based on the board schematics and user direction.

AI attribution should be only in cover letter.

>=20
> Signed-off-by: Chen-Yu Tsai <wens@kernel.org>

Patch is correct otherwise:
Reviewed-by: Jernej Skrabec <jernej.skrabec@gmail.com>

Best regards,
Jernej

> ---
>  arch/arm64/boot/dts/allwinner/sun50i-h6-orangepi-3-lts.dts | 4 ----
>  arch/arm64/boot/dts/allwinner/sun50i-h6-orangepi.dtsi      | 2 +-
>  2 files changed, 1 insertion(+), 5 deletions(-)
>=20
> diff --git a/arch/arm64/boot/dts/allwinner/sun50i-h6-orangepi-3-lts.dts b=
/arch/arm64/boot/dts/allwinner/sun50i-h6-orangepi-3-lts.dts
> index 06d872a78ee5..4c500ccc34ba 100644
> --- a/arch/arm64/boot/dts/allwinner/sun50i-h6-orangepi-3-lts.dts
> +++ b/arch/arm64/boot/dts/allwinner/sun50i-h6-orangepi-3-lts.dts
> @@ -125,10 +125,6 @@ &mmc2 {
>  	status =3D "okay";
>  };
> =20
> -&pio {
> -	vcc-pg-supply =3D <&reg_bldo3>;
> -};
> -
>  &r_pio {
>  	led_green_pin: led-green-pin {
>  		pins =3D "PL7";
> diff --git a/arch/arm64/boot/dts/allwinner/sun50i-h6-orangepi.dtsi b/arch=
/arm64/boot/dts/allwinner/sun50i-h6-orangepi.dtsi
> index a6e9731b4e2b..0fe3e417f134 100644
> --- a/arch/arm64/boot/dts/allwinner/sun50i-h6-orangepi.dtsi
> +++ b/arch/arm64/boot/dts/allwinner/sun50i-h6-orangepi.dtsi
> @@ -116,7 +116,7 @@ &ohci3 {
>  &pio {
>  	vcc-pc-supply =3D <&reg_bldo2>;
>  	vcc-pd-supply =3D <&reg_cldo1>;
> -	vcc-pg-supply =3D <&reg_aldo1>;
> +	vcc-pg-supply =3D <&reg_bldo3>;
>  };
> =20
>  &r_i2c {
>=20





