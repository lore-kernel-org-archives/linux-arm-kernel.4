Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 56F0D606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Fri, 11 Dec 2026 17:09:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=16jSeWtZ;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ctGGa4Uo
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:
	Content-Transfer-Encoding:MIME-Version:References:In-Reply-To:Message-ID:Date
	:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=vGm2Wjzrz/K/UvA0W+rfpGQLeuut4kdCDuYAHdJ315g=; b=16jSeWtZDWL2jRdRtLB7I6vLGU
	JV1qwIicDr4TxEj/YWB9rKEmWW5Q2Btd4mhlE9oA1SZAdzF2VZXDOSfLo0mlyUySkIpWKJZLXpTut
	EUvlk+HFYmU3+Pw9cHMVFr9qANc8KhD5kbcZsIs+5BlDA/OhLinY+dvdO+S5n24BGC5P5V1I46dPE
	+8vXcu7LpozkCRAS3vaOVAl9tfcIQjNSvvPQfrsXZcwcQz8T1jeC62vbroDUgHDQ8TohMCindAf1M
	OkaCf/bIynVCcVIRavGoWN+UUhMvPzPSeTHt5dCPAFvpZIX6rvCDwjjdpC0kcmQ2hfIzMB+drhRlp
	j/qeJtgw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xc47E-00000001PId-17Nj;
	Fri, 11 Dec 2026 17:09:04 +0000
Received: from mail-wm1-x32f.google.com ([2a00:1450:4864:20::32f])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xc47B-00000001PIH-12Rx
	for linux-arm-kernel@lists.infradead.org;
	Fri, 11 Dec 2026 17:09:02 +0000
Received: by mail-wm1-x32f.google.com with SMTP id 5b1f17b1804b1-4bbcb9bccf6so5773375e9.1
        for <linux-arm-kernel@lists.infradead.org>; Fri, 11 Dec 2026 09:09:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797008939; x=1797613739; darn=lists.infradead.org;
        h=content-type:content-transfer-encoding:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=vGm2Wjzrz/K/UvA0W+rfpGQLeuut4kdCDuYAHdJ315g=;
        b=ctGGa4Uo/8T4kJtzpfkAcdHi0c34uGFqjisfeORY4pPATqBTLP+F8Uo43EjrX1KsFQ
         hwwF7T+nY26kkXKeElailgX0xkz6/EVHDFvuyC34u0NCHaVd5SnWUoPMC2DSpEdFx5CD
         7NiwVkuPI+W9aEgY5hwdCv6HQHClp9bQSaj1cR3N+0y9MFQNVANk2AjnbRr0rP8o8DT4
         zzNj8LEoKjRNmmv9khgwO5sQxm52da26aBJU57hVuRt6Pbdwu+d0YRNEIUen2ZGCU0KD
         AugjeA+JBwFUiYGSw3pFTsLolUkgycNh9BXNSRH/VfPUsBzJM6e73vBjMBDKKJ75GAGn
         i9dQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797008939; x=1797613739;
        h=content-type:content-transfer-encoding:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=vGm2Wjzrz/K/UvA0W+rfpGQLeuut4kdCDuYAHdJ315g=;
        b=VxKbn0R/4CqctJ+QoAPp8k5IVocd0VjEVbS/rTr27JThU++6rXxDDB5oBlngw7o3EU
         ptseDENFP82FFDIxUWYMa5hT+vs8OuYy3PmpztuZM/rDmllQFIE+hu4EvVu+1geTDPVn
         rTahDWij8erVqu0kfqPyKXHWfPVC+fy04XvKVeYz5UCyeuH/zexEq0QPxvKu6cF3nM3K
         8wv277P+xHqL7gKb0RH8/ntqDrSdA0DGwic2nD+6+eoLSWyl6zkU7lF2xf0/wieShE/Y
         mN8TPCRLbOvu0BD7m2KbeXzyr1x6TJOGq93rTCETcvcxqGgspOEcAOhP9QVjhyykBIpL
         6w9Q==
X-Forwarded-Encrypted: i=1; AL+hErF4VXuQOJPxL+DRhfa9ZJWh+d6CEniSCmC3i+EG5IQ/qFgfV6sHyZB36bg5/6Ns49lLOfw7EHbzblx9tzd8/DqJ@lists.infradead.org
X-Gm-Message-State: APuU4Z+/4l4ZmYqlIOc0y/W2Ebd88mKjkkGP9tz/RJweWZS8LbMcyRXc
	cG0oyGR5wcr7d8+69KH38h5JF3vw7PXI3nX2t7vAWNOJcQsmm9ydcC9l
X-Gm-Gg: AZFdTZf55aDXv5j1rl1WQFOXKSVWYKryZQcleQuWQro6leJkXF4RPmzgBRFGyIJ8iMS
	tCwkZsazTjtmgF6dH6AZxJop9NQQ2AQE0gIDbhc+Tqk3XeB2alZgm7fByrs2wz9eixxxzgFNF5d
	DQwWwpbD36gpERn1/bBC9e56fGeYT9nH90LK2F8606msJtMGdiwICMwQOYJL4GcJfuQmsnIx4Qz
	zn1OjeC0/yksGeRiKeziRF72WhZ0CirVzCIunIqjwreO8MZogBmRzHL4oeaTTIi891Wz34yhVS/
	4zP81MexHXbyWT60CtAxTTnIF/jqSuamlf6l0uW/sJExX5AhbbVuLgwiwRpnwnkyci/UFGdMBZd
	CmCCVIi6iuSsuciJHszVhSEJsIelVDXyEFaZf12uYfqi29n6xOBO9laCnrMDl52bIlDvCxBMSHf
	j0Y6Ur37T+L+HfTjP/LVqHSV7XE9GRF3UJHdpIN1teFNEtFJD4o1uyEVBs0e4cIuCBKRO/L+kAo
	2ZFLGAbolUZnSU6z7szFAJXybfeOxulV5gaEvRqj+dw7K74CiaB/W3N2qCHsdz1xhv/mxwOhG62
	rDmVdXY9nHlmmcJNHEmpPgBKp2YSpNFjp3hiuLPw/8sD4r7+iqEYJ1bLKecGju/LHBV8GSO0dXI
	sszaQ4xqj/kyU5P/hNzZLTt6T+gexFfWoUS6k/BwUQB2AKN+UcIeA7NrOB7uP5LTQDBqkllK1ks
	J+qNcUNEsERI9r6DUkJlLSOSVn8ejkLOwU8Vxbw9Wy7bcFddIHoAMHkyr7qrqHUjCJoJtcGI0gv
	GpfsbCPOOzvxbrCSonxMhboyLLC6B7aNu1APkEKmj1vKTsdqKGP5U5WIbR89XsCyw==
X-Received: by 2002:a05:600c:a4a:b0:4bc:78e:3a81 with SMTP id 5b1f17b1804b1-4bc318b3bd6mr1377025e9.3.1797008939174;
        Fri, 11 Dec 2026 09:08:59 -0800 (PST)
Received: from jernej-laptop.localnet (213-161-4-90.dynamic.telemach.net. [213.161.4.90])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc29f65e3bsm61076475e9.0.2026.12.11.09.08.58
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 09:08:58 -0800 (PST)
From: Jernej =?UTF-8?B?xaBrcmFiZWM=?= <jernej.skrabec@gmail.com>
To: Chen-Yu Tsai <wens@kernel.org>, linux-sunxi@lists.linux.dev
Cc: Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>,
 Simona Vetter <simona@ffwll.ch>, Samuel Holland <samuel@sholland.org>,
 dri-devel@lists.freedesktop.org, linux-arm-kernel@lists.infradead.org,
 linux-sunxi@lists.linux.dev, linux-kernel@vger.kernel.org,
 Yang Siyuan <hsyysy@163.com>
Subject: Re: [PATCH RESEND v2 2/2] drm/sun4i: backend: report coverage blending for
 alpha-capable planes
Date: Fri, 11 Dec 2026 18:08:57 +0100
Message-ID: <6_kpeE71Q5WpEQ7eDUkLTQ@gmail.com>
In-Reply-To: <20261210132216.1032735-3-hsyysy@163.com>
References: <20261210132216.1032735-1-hsyysy@163.com>
 <20261210132216.1032735-3-hsyysy@163.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset="utf-8"
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261211_090901_301682_4E8D5CCE 
X-CRM114-Status: GOOD (  15.57  )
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

Dne =C4=8Detrtek, 10. december 2026 ob 14:22:16 Srednjeevropski standardni =
=C4=8Das je Yang Siyuan napisal(a):
> The DE1 backend planes expose ARGB8888, ARGB4444 and ARGB1555, but the
> driver does not create a blend mode property for them, so the new
> validate_blend_mode_for_alpha_formats() also warns on A10, A20, A31 and
> A33:
>=20
>   sun4i-drm display-engine: [drm] [PLANE:31:plane-0] pixel format with
>   alpha exposed but blend mode not setup. Please fix.
>=20
> The backend blends a layer onto the pipe below with the layer's own alpha
> channel and has no premultiply control, which is the DRM "coverage"
> equation.  Advertise DRM_MODE_BLEND_COVERAGE for these planes as well.
>=20
> Signed-off-by: Yang Siyuan <hsyysy@163.com>

Acked-by: Jernej Skrabec <jernej.skrabec@gmail.com>

Best regards,
Jernej

> ---
>  drivers/gpu/drm/sun4i/sun4i_layer.c | 7 +++++++
>  1 file changed, 7 insertions(+)
>=20
> diff --git a/drivers/gpu/drm/sun4i/sun4i_layer.c b/drivers/gpu/drm/sun4i/=
sun4i_layer.c
> index d65587d..0e6e0d1 100644
> --- a/drivers/gpu/drm/sun4i/sun4i_layer.c
> +++ b/drivers/gpu/drm/sun4i/sun4i_layer.c
> @@ -228,6 +228,13 @@ static struct sun4i_layer *sun4i_layer_init_one(stru=
ct drm_device *drm,
>  	drm_plane_create_zpos_property(&layer->plane, layer->id,
>  				       0, SUN4I_BACKEND_NUM_LAYERS - 1);
> =20
> +	ret =3D drm_plane_create_blend_mode_property(&layer->plane,
> +						   BIT(DRM_MODE_BLEND_COVERAGE));
> +	if (ret) {
> +		dev_err(drm->dev, "Couldn't add blend mode property\n");
> +		return ERR_PTR(ret);
> +	}
> +
>  	return layer;
>  }
> =20
>=20





