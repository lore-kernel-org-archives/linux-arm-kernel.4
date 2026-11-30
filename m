Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7BBCF606A31C
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 30 Nov 2026 18:16:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=mBDnSt8E;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jtlNBMUy
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:
	Content-Transfer-Encoding:MIME-Version:References:In-Reply-To:Message-ID:Date
	:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=gKirzpfb+bnm7sypjrZ2tdHlflN1SCtV/UoHo8bBXwI=; b=mBDnSt8EUYPazGgBs+KS6mSKxb
	Ti46n1EsF2iDnA5s9chMWMWAqKc06gPEXGtEYhapOtfZRpxct6CbbO81or8XufeIm1AkbteUko++U
	QfJ6bn7Mcvzy+J4rZ/sHFrZwwnxtjOkt9oF555PrQd644qkNkACOofxr7+CGCn+ZA7IrOg2rNSV0p
	HFD7mKSqBRfR0Ki/w+JUKE0VJvZSgUITHpon7w0lkVm18sy3ypydZgkTMLMv92r8aBlVu6U3NCfNl
	TW8JmO4QzCIel6YxFbBLZjbuCh53yr5S2T7VNvhqeR+hLFXatg7krdkt4NKwQ8HqmGbblDy0rRptR
	scLNljwA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xY5vJ-00000005a8X-0KB6;
	Mon, 30 Nov 2026 18:16:21 +0000
Received: from mail-wr1-x42d.google.com ([2a00:1450:4864:20::42d])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xY5vC-00000005a7b-2nKx
	for linux-arm-kernel@lists.infradead.org;
	Mon, 30 Nov 2026 18:16:18 +0000
Received: by mail-wr1-x42d.google.com with SMTP id ffacd0b85a97d-490c3ae81d3so6904230f8f.2
        for <linux-arm-kernel@lists.infradead.org>; Mon, 30 Nov 2026 10:16:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796062573; x=1796667373; darn=lists.infradead.org;
        h=content-type:content-transfer-encoding:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=gKirzpfb+bnm7sypjrZ2tdHlflN1SCtV/UoHo8bBXwI=;
        b=jtlNBMUyCtugBgAw+/XAb4cNXN58ScBYAKEsTXydoOFcDJwycEgKNJJZIOHAtS8w3L
         PVP/pdwOTMvhgggV8ZSkXVhgrcbXQuKt/djARnE5j+rJ+ljsAU3IERl65VaU4EyWPNDc
         UI1y4lkQd0m2fxJJVgUVTIsLPYRVLEupesyrmh4DJYeJfjoZvKOHeCDR1JHQML93ZLUP
         hGhhEXIfPZluRBwjdSymF2+F9TWu3a9+zeeo6cgORVDpbVVT0lwZ7v/Q0KOhVHKFyJhL
         7T3XcFpwhdBXKsR7Zb+8QuLVUiBB81t//KIFEGkRBiVxe4bfThV1tGvhsI/I2mtur+pk
         dkTA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796062573; x=1796667373;
        h=content-type:content-transfer-encoding:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=gKirzpfb+bnm7sypjrZ2tdHlflN1SCtV/UoHo8bBXwI=;
        b=EATP9164BP/CsfWt08L87iOOb4RjR+2B8lWHFKgAAEIR6r4LII3AA46+S5tvVbc0Jr
         b4izxgij+Ydjg9j9/tzFX7oCLjf1XFA9gKF/zDCVy1Wr2P1BpLk9LgcYgArpDuBnCj6j
         bUBwtJChYdzY5YiWFhTYrKcbwlnqwTjpu240CiNqC7PRZtcEjkPxs40WdLm3exdy4WTX
         o4wtF5ahfYrW3ORYrXFqLHWaX2EhH4AZQI77dlLFtKx0aIYw1AtreYJOBQ39cbf7dBm2
         VLY5GH+ml3y+tufG2KFItZ8uYLljQvGG2n4guwI48skYUuUKDOyKkva5DniZbHup74Jc
         EQwA==
X-Forwarded-Encrypted: i=1; AL+hErHefQ2J47UFkk0M+GHL0Rs1nj9cyjRBegtAE+ZUnlKpx1HchJ4ZV88sjafcuU0c8q7Huwy0iDBAVhL3B9C+Zr8b@lists.infradead.org
X-Gm-Message-State: APuU4Z8rTCF+UUUhNfxaV6hGjSbXrvCeCj5yXwhjPwgiaM9DxWJub37J
	5/rB/f0PeAmpcbKsCDC51qQF0ndAqQJVzya8xJwF0dY1REmNZlT6HdM0
X-Gm-Gg: AZFdTZf05nDVMxuHsgh61ETT9mkf/r4+Z91dKSjuJj9u0x9hkI0EWUgUW5bzcMMv9nY
	/iinRlg/baoasG000zvzxQxBelMGPRcWdBgQbzfxSQ51+0zVlfrHR0ahi7yNkMqD8xxBJQCyDJm
	U5wzW+oEUqSzCidgxBxX1qZxQbD8qGc3QoSI0yOopTVdecx4RR+40RMbThDkCL6hEDYa28y4UOs
	OKHdKlbScOx8aMktWKNLdy38i573sbfPEu+aQz7oyxpDV7H4fr7WA+TG3r6BgfS9noFZlq+VRrI
	myk/+hUqArmj3Tr9+ue4tObtvzCWANqssGLzuwiinM49q0u3OOHXD8s+t7ams0x5eIy10+AAFfK
	ZHfWpSF7TLsH+QidAA9LYO1MG2iKeG8GZl0/XdnyaG7+nSIE2ZMthk8SMJrhxqEQU1EYKIyivtR
	XJ+iHLi+QZwD7lSsF3U1XgBzN5VD3igXm7vDyJRQ2HCo0VsRr/ZBYjw0Vp9PtNaPje7+7KYzr/g
	cSentZXOemvIIpfErgI90tY4Dfq3HAXpEKofHunlKqqZwPm8GIsQeSICxFsSBTv044Cf2sbNVus
	xSwEvWEo/hAhVUORoQl8peo/gAPQDYTTa1RDFm7yCITqCiAO9ey7a7YWNYbesMqODkQ6+Klr2K6
	2QjN6MMQx/YrVM91ozDCa7VQBVdIZmXbYVdDtc2TmeuAYT/GIGt5g6NYBAAc+BV3ofLs8UlI6kj
	+yUWaZLGlrNW+ceHhFdcqdzfuBNZ/svjmcIwIDTWqr6L1BFP7K8hbP+Xlp6is1gPYaieQ8Ih6Vu
	y+7rw2Zr3ltv6XjGdLsNeDyUAOV6TmuHdfQw7pEeYj5DnxThKHNw2k29Y+7LQI=
X-Received: by 2002:a05:600c:19d0:b0:4bb:65ed:b55c with SMTP id 5b1f17b1804b1-4bb88824b18mr692324365e9.33.1796062572598;
        Mon, 30 Nov 2026 10:16:12 -0800 (PST)
Received: from jernej-laptop.localnet (77-38-7-250.dynamic.telemach.net. [77.38.7.250])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb884b8429sm1488645825e9.14.2026.11.30.10.16.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 10:16:12 -0800 (PST)
From: Jernej =?UTF-8?B?xaBrcmFiZWM=?= <jernej.skrabec@gmail.com>
To: Chen-Yu Tsai <wens@kernel.org>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 Samuel Holland <samuel@sholland.org>, Jiawen Liu <1298662399@qq.com>
Cc: dri-devel@lists.freedesktop.org, linux-arm-kernel@lists.infradead.org,
 linux-sunxi@lists.linux.dev, linux-kernel@vger.kernel.org
Subject: Re: [PATCH 1/2] drm/sun4i: frontend: handle runtime resume failures
Date: Mon, 30 Nov 2026 19:16:10 +0100
Message-ID: <o7QP7Z6sRwW0iBK9CTni_g@gmail.com>
In-Reply-To: <tencent_FE8075BF4F9599F5D94535907EBA2C4E6708@qq.com>
References: <tencent_FE8075BF4F9599F5D94535907EBA2C4E6708@qq.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset="utf-8"
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261130_101616_246165_EC58BD64 
X-CRM114-Status: GOOD (  19.75  )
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

Dne nedelja, 29. november 2026 ob 13:58:00 Srednjeevropski standardni =C4=
=8Das je Jiawen Liu napisal(a):
> sun4i_frontend_runtime_resume() ignores failures from all three clock
> enables. It can then touch the frontend registers and report a successful
> resume without establishing the clocks required by the hardware. A reset
> failure also returns without releasing clocks enabled during that resume.
>=20
> Check each clock enable in order, unwind only the clocks already enabled,
> and use the same unwind path for reset failure.
>=20
> Fixes: dd0421f47505 ("drm/sun4i: Add a driver for the display frontend")
> Signed-off-by: Jiawen Liu <1298662399@qq.com>

Reviewed-by: Jernej Skrabec <jernej.skrabec@gmail.com>

Unrelated to the patch content: this series isn't threaded on lore.
Your 2/2 has In-Reply-To pointing to the X-OQ-MSGID of this patch, so
it looks like QQ mail rewrites Message-ID on the way out and breaks the
chain git send-email generates. For v2, consider sending through the
b4 web submission endpoint (b4 send) or another SMTP provider, and
please include a cover letter.

Best regards,
Jernej

> ---
>  drivers/gpu/drm/sun4i/sun4i_frontend.c | 24 ++++++++++++++++++++----
>  1 file changed, 20 insertions(+), 4 deletions(-)
>=20
> diff --git a/drivers/gpu/drm/sun4i/sun4i_frontend.c b/drivers/gpu/drm/sun=
4i/sun4i_frontend.c
> index 7dc0a09bb3c54..13cad3a498b36 100644
> --- a/drivers/gpu/drm/sun4i/sun4i_frontend.c
> +++ b/drivers/gpu/drm/sun4i/sun4i_frontend.c
> @@ -647,14 +647,22 @@ static int sun4i_frontend_runtime_resume(struct dev=
ice *dev)
> =20
>  	clk_set_rate(frontend->mod_clk, 300000000);
> =20
> -	clk_prepare_enable(frontend->bus_clk);
> -	clk_prepare_enable(frontend->mod_clk);
> -	clk_prepare_enable(frontend->ram_clk);
> +	ret =3D clk_prepare_enable(frontend->bus_clk);
> +	if (ret)
> +		return ret;
> +
> +	ret =3D clk_prepare_enable(frontend->mod_clk);
> +	if (ret)
> +		goto err_bus;
> +
> +	ret =3D clk_prepare_enable(frontend->ram_clk);
> +	if (ret)
> +		goto err_mod;
> =20
>  	ret =3D reset_control_reset(frontend->reset);
>  	if (ret) {
>  		dev_err(dev, "Couldn't reset our device\n");
> -		return ret;
> +		goto err_ram;
>  	}
> =20
>  	regmap_update_bits(frontend->regs, SUN4I_FRONTEND_EN_REG,
> @@ -664,6 +672,14 @@ static int sun4i_frontend_runtime_resume(struct devi=
ce *dev)
>  	sun4i_frontend_scaler_init(frontend);
> =20
>  	return 0;
> +
> +err_ram:
> +	clk_disable_unprepare(frontend->ram_clk);
> +err_mod:
> +	clk_disable_unprepare(frontend->mod_clk);
> +err_bus:
> +	clk_disable_unprepare(frontend->bus_clk);
> +	return ret;
>  }
> =20
>  static int sun4i_frontend_runtime_suspend(struct device *dev)
>=20





