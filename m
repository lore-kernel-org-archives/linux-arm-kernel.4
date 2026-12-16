Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 068F4606A31F
	for <linux-arm-kernel@archiver.kernel.org>; Wed, 16 Dec 2026 07:48:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=ZvDpFYJI;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YMjtelWH
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=6zZbp7QejoGS2swqA2Rw1lZjvcUOk/TOLn9xL+5Fj6o=; b=ZvDpFYJIxOxBEqna75qfHcrORk
	SvVhtI/4bK0nHlJmBNnSXAY8LAcEIH+l+lH9HBbmDmihRjAfpb4OI5cn4BzTy+FiFRUZcnrBEkS32
	RqdtD5ZHR/yKmvoWyY+9KRDEzBWz59rki1wKkv421XOOuAex2jH2hyTw4/YXpX6MeJ9gXtJVzKinj
	LvWsbAqRXgxJYOpsi1fMUp3lwa0BCcZxAdXruSckwC0ts2XJPpfI7V2tvUt1abgerohFzmCbO0x3q
	aqXn93ra8YAFlpPHEwx4qLZDthWPia4hdRS8EzK1y9B6MMT+bc/7DZ4pFDmX16kGHb/v5Dre+lrAs
	ejkJVQeA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdjkG-0000000CrML-2h1R;
	Wed, 16 Dec 2026 07:48:16 +0000
Received: from mail-lf1-x12d.google.com ([2a00:1450:4864:20::12d])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdjkD-0000000CrLi-3Mcf
	for linux-arm-kernel@lists.infradead.org;
	Wed, 16 Dec 2026 07:48:15 +0000
Received: by mail-lf1-x12d.google.com with SMTP id 2adb3069b0e04-5c39c3bb0d3so1188676e87.2
        for <linux-arm-kernel@lists.infradead.org>; Tue, 15 Dec 2026 23:48:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797407292; x=1798012092; darn=lists.infradead.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=6zZbp7QejoGS2swqA2Rw1lZjvcUOk/TOLn9xL+5Fj6o=;
        b=YMjtelWHniFIEipU2CO5e/8YPq0tncwUGn9eMxfCOZQYTAjAHcR6+cCMr0NQlQ7Pso
         sGNpS4NRMK66ZdscZiqD8X/bdrW6f/qEHG7KnhKOYMzWEBNtDYjjJWF2nqBI5r+yl4cX
         WkD3KNiyuu4kDS54C38St6YaKrhPjNHWhNRIbJwzfvZ2zxJxuLSERGfIi/64gCWuJq9g
         b/n/Jkok6qzdPWdg7iV/nOcsNHpTDE4oPeNvj+zMikbGpX5eEjod1qg4FxmRQAh9R/uK
         N+X8aUHEbPMdpRsu0eWSRAbC9KUPT+EVnvMKAmqaa+UAc9sO1ReoUFgwG3llb+q0hCYU
         +K0g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797407292; x=1798012092;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=6zZbp7QejoGS2swqA2Rw1lZjvcUOk/TOLn9xL+5Fj6o=;
        b=sOV1LjUivX22V2KfABeLJtfTMn4YDZFDrTPeJQrfx2jEv+lmEvCFA5+dFqp6+V1kqO
         QJmuslVjzc3VkjqZHAGXLDDGXluLqn4c3x+97Rirf9rTu+0HPXPY6mmn8IbePiF1piC4
         XIqh7xvBXxDG9bfgBm5O08cNnmydDnfl7bgsDUBI6/6HqR6nanh/xPnRuPTu7NGpuaok
         bfiXzoaLmRAFcZiUqNCPIMfEdAU3SOz8BSaT4IaFFNsCXCLurqFlE7EDN3UOxzv9otgY
         MHsb/z5PB8TiyCcWwsquczZhe65F921BAh2kEcZYROOFRUcxHI1QmGeaNHB0sxzBGzJ+
         9YtA==
X-Forwarded-Encrypted: i=1; AL+hErHEqDiZDykoaC1CtisdYAZi6EyD+bSDJ0Ip0EA0ReJOSZjc9/vcFSJDbT/meoGMNMcnB2TE6nr13qBHb+8uCxmT@lists.infradead.org
X-Gm-Message-State: AB4q+uHkBsIKBDXrVfQIHEZEnHjuCgMg8UqZl28DmFWIIARY6FmVmWUx
	VMJZmyBRTtgvjK/vbU9Gg6MNllw34fUpgtmcGByNc3q6ibINcJiAiIhY
X-Gm-Gg: AZFdTZcDAOPcVQ0i/9F2Yz59ROt9DOJAaOpUb5D/3+xowa6qxN3IpKSsznO/FTwuY23
	bZsQc0N7A/RCr8Qf3fDeRn3u5avhohYobxJW6gLfsBa34nUTOcc3Ggzg2kZOun2RSSKOwlUITHY
	Rw693YDy8sxN4RX+/S4gnFI4VG5sey6gR7mLq6KQ1tVW0sJnowMP9axtUJxUw9IWbvR3aw7Uzmb
	NMYx+/iFTS9tNm418AhHIM/d7KPmwuc6AElmn1XxKOmUWRRSnTxTUGvj5L6Rr4FcyvcxYVBiDub
	KYEZi8xrLMFIBw/XvWv2mflFra8OhX6xTtZWojlWQaNbiaktbb8LFJw1jh1+ZaeECBiFMTdxuCY
	Y1lvuhSzxSt20ql02QEkKq+CMXS5cdR3uojRRTSG7VfxF14FNX+XbzR/WllC1YAgxwk8HQcIt0X
	nAaEwajZUW4yhywFLpD48eN00Yred15zqwAfkCYR1K7pgwDeulZfx/tt7Z4j8qBc7vHOaIGkeC+
	VqBSUnxizGIN+cSlLqGyX/BsfuR0omfU65qgdKTTspdMBYorss3BNlNWU6FhagxIQOcgLKCZSsu
	DHu0wCuJbZn2tP0AJ8vCxrJYy2LzOYXKPEH/eIsDLNDDhNMe9h7zHOG3ExUhQAd8UbbZL1SYtaK
	CxpnhkKFh244zZFHx6C0=
X-Received: by 2002:a05:6512:ba4:b0:5c3:b245:7ac9 with SMTP id 2adb3069b0e04-5c54dbc6bf8mr318429e87.3.1797407291370;
        Tue, 15 Dec 2026 23:48:11 -0800 (PST)
Received: from gmail.com (78-71-189-157-no2450.tbcn.telia.com. [78.71.189.157])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c54040c9d9sm1048053e87.52.2026.12.15.23.48.09
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 23:48:10 -0800 (PST)
Date: Wed, 16 Dec 2026 08:48:07 +0100
From: Marcus Folkesson <marcus.folkesson@gmail.com>
To: Wolfram Sang <wsa+renesas@sang-engineering.com>
Cc: Michael Hennerich <michael.hennerich@analog.com>,
	Bartosz Golaszewski <brgl@bgdev.pl>,
	Andi Shyti <andi.shyti@kernel.org>,
	Andy Shevchenko <andriy.shevchenko@intel.com>,
	Bartosz Golaszewski <brgl@kernel.org>,
	Peter Rosin <peda@lysator.liu.se>, linux-i2c@vger.kernel.org,
	linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org
Subject: Re: [PATCH v13 1/8] i2c: core: add callback to change bus frequency
Message-ID: <ayJCNz6ZHousoYrX@gmail.com>
References: <20261015-i2c-mux-v13-0-778a12cfe93b@gmail.com>
 <20261015-i2c-mux-v13-1-778a12cfe93b@gmail.com>
 <ayGwnoIZA94appxy@shikoro>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature"; boundary="FMkG7A0M7nwqaVx7"
Content-Disposition: inline
In-Reply-To: <ayGwnoIZA94appxy@shikoro>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261215_234813_867881_4F64B1C2 
X-CRM114-Status: GOOD (  25.62  )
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
X-Spam-Status: No, score=-4.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,FSL_HELO_FAKE,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


--FMkG7A0M7nwqaVx7
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

On Tue, Dec 15, 2026 at 10:26:54PM +0100, Wolfram Sang wrote:
>=20
> > +struct i2c_bus_ops {
> > +	int (*set_clk_freq)(struct i2c_adapter *adap, u32 clock_Hz);
> > +};
>=20
> I was wondering about the seperate struct but thanks to your excellent
> cover-letter, I understand now. We can keep it. Maybe it can be
> reafctored away in the future, but for now it is okay.


:-)

>=20
> >  /**
> >   * struct i2c_bus_recovery_info - I2C bus recovery information
> >   * @recover_bus: Recover routine. Either pass driver's recover_bus() r=
outine, or
> > @@ -744,6 +753,7 @@ struct i2c_adapter_quirks {
> >  /*
> >   * i2c_adapter is the structure used to identify a physical i2c bus al=
ong
> >   * with the access algorithms necessary to access it.
> > + *
>=20
> Unrelated and unneeded change?

Yep

>=20
> >   */
> >  struct i2c_adapter {
> >  	struct module *owner;
> > @@ -760,6 +770,7 @@ struct i2c_adapter {
> >  #ifdef CONFIG_I2C_DYNAMIC_TIMEOUT
> >  	int user_timeout;		/* I2C_TIMEOUT ioctl value in jiffies */
> >  #endif
> > +	u32 clock_Hz;			/* bus clock speed */
>=20
> If the comment needs to explain the variable, then the variable name can
> probably be improved. I think this is the case here. 'clock' can mean a
> lot of things, what about 'bus_speed_hz'? I know that DT uses
> 'clock-frequency' but I was never happy with that name. It sadly was
> already defined back then. I also understand that this rename will be
> quite intrusive to your patches because some local variables later are
> also named "clock". But I think it will make maintenance in the future
> easier.

I have no strong opinion here, but the fact that I did put a comment to make
it clear speakes for itself.

I will go through the patches and change to bus_speed_Hz where
appropriate.

Thanks!


--FMkG7A0M7nwqaVx7
Content-Type: application/pgp-signature; name=signature.asc

-----BEGIN PGP SIGNATURE-----

iQIzBAEBCgAdFiEEBVGi6LZstU1kwSxliIBOb1ldUjIFAmsiQjIACgkQiIBOb1ld
UjINKQ/+OD6bDimyRGHEcq496EJl9hDsoHx5TnGbhxY5VPKo4qFGv9z5Ub9Y1i7a
WdZlbeKmB1N+IvL6zjb6IDY12isBjrhtVjCkdzX8Z1yi2QVtmUIXjl+vJcsBjPSa
P1rkG4NY0hNz9w9wPrKgnubdcFGWDI/O4BmuDu/t2KpUE4yc75ydnyKM8aqzH6Mg
O8DK0dzaS6ZnUUaIolhSnCarfulzeypUmSKUnAg5imDwBQCWIRRzunf7LAsnQK/m
Ix7X2CbAtsP8MIa+G8bhVzkhkujiGJpvLILpzgTvAkb8J3GtuCLRYnp9+BCHiG1G
gUOD6ETn8uLKspu8VVGeF1D5y1Ln3GWnkMLujN+D/0RSQhrO3t+BhB/VJQxK4C9+
NugjfemwOZxryiM9eoraJYmU0DVlLcO0M44CShskH5smX2IREJdebm9c3xC5oLkH
q496grYVEeshOepnUr7xtjcIRuYmoQD9q2vWYRpKm+X7nDyd1Q+9KVnx/OZqXRIo
WxLxkJjhEjrKoAexRshNnEAHMCH3WPg/JvwoepPOydIu6snymT9vVyH4ghFgfnlS
PjOutj0p5KlfOIWujazV1a6YmZsPPDhqt9BUG7WVZzGyx/e7neWCmaCf97hPko1y
ciBZmy7mPrs1maQkFByycbYUAng66fGNk5QoFRfZcPIdFtHffx4=
=xvpi
-----END PGP SIGNATURE-----

--FMkG7A0M7nwqaVx7--

