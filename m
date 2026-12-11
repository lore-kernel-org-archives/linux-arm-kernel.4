Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 352DA606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Fri, 11 Dec 2026 17:08:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=LUzIiEP3;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CjOGzyHT
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:
	Content-Transfer-Encoding:MIME-Version:References:In-Reply-To:Message-ID:Date
	:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=RlZDWnDN30PnvyGHZVM9jFt+OjryI2TAOsPETrCEnig=; b=LUzIiEP3fpKT5lScRhms+9CdEY
	g8v6mV+AbRm869L2gZozEy+Gd9vorN5FPvsVS6tbFBMm0LA5D+bn0F5esBc+q/x171a+ZwoN6NlpI
	uI/8+rriF3bi4LhmZrSnc+F1F0/D1cqgt8eCnmTHzab3064jlVFVI0fZeWQQfYkPxkVZLyS/pduPQ
	B91zagJD7J70vOq9YYGX9iY1X3OHPL3/KxCP26fTg/GwPMQz64F67xehwnBk1tlm0ZkHo+2GtALMk
	eoARl7NzRIxzyzlqJM0Q4k4ftYENdEAjMSMYj7tIVzrHgx7fPSfdv1l0nNsM3cdb3Ln7vzxXvVjws
	sYaa+S9A==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xc46Y-00000001PDr-0XAm;
	Fri, 11 Dec 2026 17:08:22 +0000
Received: from mail-wr1-x432.google.com ([2a00:1450:4864:20::432])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xc46V-00000001PCv-10ip
	for linux-arm-kernel@lists.infradead.org;
	Fri, 11 Dec 2026 17:08:20 +0000
Received: by mail-wr1-x432.google.com with SMTP id ffacd0b85a97d-4acb44dcd7bso904370f8f.0
        for <linux-arm-kernel@lists.infradead.org>; Fri, 11 Dec 2026 09:08:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797008897; x=1797613697; darn=lists.infradead.org;
        h=content-type:content-transfer-encoding:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=RlZDWnDN30PnvyGHZVM9jFt+OjryI2TAOsPETrCEnig=;
        b=CjOGzyHTaIm43T8XTJaaZNFfM7Mln52FRTKCwANHlmZvt6MTwMAV7TceKvopnJZXE7
         8Mgzn2ExNAjsSQK3uynYh4dTpR/kKS6UajWCK1npiTdLq6i7ZwDSSJJP1f8j7r6h/IMb
         CuTpvx9FtJSgcX688hXozCJA/nUhAuR9ywo4olfO6eQrjBgqq6KJlO0CcLkFQNtaSdPu
         ajyYx3N2E78EWTck/WJmt1FCR+SgxDvZiw4YJd1Oiy0d2nOF/cchSfxrbA4uOPwQkign
         39j2u+3u3353Wc922BunHPFYQQhaXXYSxRsUsd5aJu03s1cK/G/flH7WLPGtGtNmGL/y
         YeEQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797008897; x=1797613697;
        h=content-type:content-transfer-encoding:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=RlZDWnDN30PnvyGHZVM9jFt+OjryI2TAOsPETrCEnig=;
        b=KxStK5936R8GE9LQAvONttvr59yl0aOCSsTG0Eh4D4t8QG49/GVuLm91WaGQ4HgqLs
         FB2cdJMMSvt2aKnDOsOmmo/CkV4n1ePtFT/DhZx9sB2TX98tUb0WEJ0i7BlJy+CGxKVB
         G4Ck/xWcEDrqtLi0ZtrQV23DtbCsGfrYQnD3eBdGIZ4zkiTy99Dm7gJxIwbWipxiiRWp
         aJuRkgS1P+5Y46JJZ6ACCbXxn38lm37gAYl7ywfyEaDHlePaqAP+DBdsHBqRjSg8In4b
         57vZ14YV9tbt8zGKi6nv/KM/Weud4cP+QAENyQ0JcvQ+FbgTyR2sSGw7fypvSKg/Nqd4
         rz4w==
X-Forwarded-Encrypted: i=1; AL+hErEZNM9DGNrTkT6OlZzkQ0QKODzOnkSA8kCWB3tWnY8ZQhd/UizMZukfuXoFxFOumSrcQ33HwX6wJZhuQQC6fwhp@lists.infradead.org
X-Gm-Message-State: AB4q+uGr9aDr8P2r+UzIYgfHT0ijGxkVaz/YY2vNFR9tF8Gc1FHz81h4
	ZToTfT1v7NtY8/XshFC0Eypmgy8dW7DKLUdId/KaVjipoJD4t1qtgqi4
X-Gm-Gg: AZFdTZf2fLEFwqwKO/SUeP2WYcLjX6Kun/MmxdWqTQi5KQk6VLHOR7qflMVihuTMTI1
	yXoNuAGGcxddsqshWwVkKu9BC0tWeonEkcVroBdYEbjQxqbkdH3NyQKLwEp6nzZ3oWzLFpbE9kq
	SNAjQu8Tc74SE/e7+Y5nVZGuCtJXUJzPHYa/THZw0IUlJeW+1YhAVrs3HGRcexB62RDAkSVuCv7
	4G2qXTBedXeoycZTJU/eVYnEwrfidj/cCsK3UeOdYiPLi2hdpHmFZQ/Nyi1tLn4GdCE2O5UtrpZ
	vQcufC58u2sxql0zbKLRFkHTma3enmv2JLfNDosGDZMIOWqGuiAcqYEEjcQi4sLS6EO+7N16WGT
	26gBk/pbt/ZymWAt6GMbHZo6krW5ufW9hLNNBMBmtpBIzdn36pw5TssXluWcrVQZwA0mHRRrFy0
	dlmHJjT3ocUVk+S5RcoNtZMC7nf2dv6aKElVTSMjqTPQKNQsFXLXgihdsOGbjHgmiMulok8HZ18
	5GOjk23h2YgOLV6mpB2VMyYlLs40GMovuFs9GwDtWYNq7WorE7d41mWiRQEzk6OIto/2TSdR2gs
	FyNVjUt3ONcoo/Ytelv99Lyg8PiuZZgagFza5bOjCEoV2xdaBHden9i/m+sfE9W3WqWL6256mfe
	oAita17INXK5IK3ON2athdd1p2P5qoDo8u6UjobBUgj8xoHyecMoDw9MjRjtWOxWEVCnvsd5N1V
	afW9R3JgMmXyizhHNyDEcjaNKKoHQF3xusfSXno9jOTKiTIvcZLWd6jCDPWaEu6RUbEWvdMEYiP
	tvH+xRxwq/9iZ7zsopvDORgU5Vst/7SvcDZ05Agi5mrrWgqjjShuK497f9bV42ZwFtJUzdLzE9K
	Yg==
X-Received: by 2002:a05:6000:2483:b0:4a6:4ac6:d950 with SMTP id ffacd0b85a97d-4e33f40c2b7mr5680096f8f.39.1797008897066;
        Fri, 11 Dec 2026 09:08:17 -0800 (PST)
Received: from jernej-laptop.localnet (213-161-4-90.dynamic.telemach.net. [213.161.4.90])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e34243cae4sm8021533f8f.36.2026.12.11.09.08.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 09:08:16 -0800 (PST)
From: Jernej =?UTF-8?B?xaBrcmFiZWM=?= <jernej.skrabec@gmail.com>
To: Chen-Yu Tsai <wens@kernel.org>, Yang Siyuan <hsyysy@163.com>
Cc: Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>,
 Simona Vetter <simona@ffwll.ch>, Samuel Holland <samuel@sholland.org>,
 dri-devel@lists.freedesktop.org, linux-arm-kernel@lists.infradead.org,
 linux-sunxi@lists.linux.dev, linux-kernel@vger.kernel.org
Subject: Re: [PATCH RESEND v2 1/2] drm/sun4i: mixer: report coverage blending for
 alpha-capable planes
Date: Fri, 11 Dec 2026 18:08:15 +0100
Message-ID: <9CfTnV8tQoyAUuo1t3o_cg@gmail.com>
In-Reply-To: <20261210132216.1032735-2-hsyysy@163.com>
References: <20261210132216.1032735-1-hsyysy@163.com>
 <20261210132216.1032735-2-hsyysy@163.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset="utf-8"
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261211_090819_316651_94A2C563 
X-CRM114-Status: GOOD (  15.97  )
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

Dne =C4=8Detrtek, 10. december 2026 ob 14:22:15 Srednjeevropski standardni =
=C4=8Das je Yang Siyuan napisal(a):
> Linux 7.3 added validate_blend_mode_for_alpha_formats(), which warns once
> per plane that exposes a pixel format with an alpha channel but has no
> blend mode property:
>=20
>   sun4i-drm display-engine: [drm] [PLANE:35:plane-0] pixel format with
>   alpha exposed but blend mode not setup. Please fix.
>=20
> The mixer blends a layer using its own alpha channel: ALPHA_MODE is set
> to PIXEL when plane alpha is opaque and to COMBINED otherwise, while
> BLEND_PREMULTIPLY keeps its reset value.  That is straight alpha, i.e. the
> DRM "coverage" blending equation.
>=20
> Advertise exactly DRM_MODE_BLEND_COVERAGE on every mixer layer that can
> expose an alpha format (UI always, VI on DE3 and later).  This matches the
> existing register programming, keeps userspace behaviour unchanged and
> satisfies the validation.  Premultiplied blending would require driving
> BLEND_PREMULTIPLY and is left as a follow-up.
>=20
> The DE1 backend planes are handled by the next patch.
>=20
> Signed-off-by: Yang Siyuan <hsyysy@163.com>

Acked-by: Jernej Skrabec <jernej.skrabec@gmail.com>

Best regards,
Jernej

> ---
>  drivers/gpu/drm/sun4i/sun8i_ui_layer.c | 7 +++++++
>  drivers/gpu/drm/sun4i/sun8i_vi_layer.c | 9 +++++++++
>  2 files changed, 16 insertions(+)
>=20
> diff --git a/drivers/gpu/drm/sun4i/sun8i_ui_layer.c b/drivers/gpu/drm/sun=
4i/sun8i_ui_layer.c
> index 00756ab..57bc603 100644
> --- a/drivers/gpu/drm/sun4i/sun8i_ui_layer.c
> +++ b/drivers/gpu/drm/sun4i/sun8i_ui_layer.c
> @@ -283,6 +283,13 @@ struct sun8i_layer *sun8i_ui_layer_init_one(struct d=
rm_device *drm,
>  		return ERR_PTR(ret);
>  	}
> =20
> +	ret =3D drm_plane_create_blend_mode_property(&layer->plane,
> +						   BIT(DRM_MODE_BLEND_COVERAGE));
> +	if (ret) {
> +		dev_err(drm->dev, "Couldn't add blend mode property\n");
> +		return ERR_PTR(ret);
> +	}
> +
>  	ret =3D drm_plane_create_zpos_property(&layer->plane, index,
>  					     0, plane_cnt - 1);
>  	if (ret) {
> diff --git a/drivers/gpu/drm/sun4i/sun8i_vi_layer.c b/drivers/gpu/drm/sun=
4i/sun8i_vi_layer.c
> index 09f668c..ab95c55 100644
> --- a/drivers/gpu/drm/sun4i/sun8i_vi_layer.c
> +++ b/drivers/gpu/drm/sun4i/sun8i_vi_layer.c
> @@ -436,6 +436,15 @@ struct sun8i_layer *sun8i_vi_layer_init_one(struct d=
rm_device *drm,
>  		}
>  	}
> =20
> +	if (layer->cfg->de_type >=3D SUN8I_MIXER_DE3) {
> +		ret =3D drm_plane_create_blend_mode_property(&layer->plane,
> +							   BIT(DRM_MODE_BLEND_COVERAGE));
> +		if (ret) {
> +			dev_err(drm->dev, "Couldn't add blend mode property\n");
> +			return ERR_PTR(ret);
> +		}
> +	}
> +
>  	ret =3D drm_plane_create_zpos_property(&layer->plane, index,
>  					     0, plane_cnt - 1);
>  	if (ret) {
>=20





