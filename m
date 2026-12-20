Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 99286606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Sun, 20 Dec 2026 04:44:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=PmSfVelp;
	dkim=pass (2048-bit key) header.d=flipper.net header.i=@flipper.net header.a=rsa-sha256 header.s=google header.b=NFhLiFER
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:Cc:To:Subject:Message-ID:Date:From:In-Reply-To:References:
	MIME-Version:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=SjkWPpOXyA8rECRbRnKWUyM7q0nnT4rwhFSWrYyItww=; b=PmSfVelpOqS120
	aKleJiZvFa8WhCQIJ3gTM5+VRqflMm4yB+52bbG4k366lh/Tkua+vK1LcyAzqZcZTzAUpsUEk6E4h
	Gd9DRXA42Lsz7mjaKcFpmPiNRP64TMQOeHt8BBJ23n4l6devwJ7iouDuamtA1znL/2IoVrDmb2ZbE
	b9NyGC0Uf5epcqvlrocorjPCrV66QI4pp6lNkgz/3mi1jIzrcKWruNJlnAb7p5DRlLY/rP45yjlPd
	e2cWXSTfbVnSfx9snueYAGlT9L49VSLHrYQef6ocpD0inzjAn1EWRk1jOV7u7nHNTGp/1FZg6UIXY
	eJkn01lkQ9T9dOaO0MaQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xf8mc-00000005hyA-0y0v;
	Sun, 20 Dec 2026 04:44:30 +0000
Received: from mail-ej1-x62a.google.com ([2a00:1450:4864:20::62a])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xf8mZ-00000005hxO-0oHx
	for linux-arm-kernel@lists.infradead.org;
	Sun, 20 Dec 2026 04:44:28 +0000
Received: by mail-ej1-x62a.google.com with SMTP id a640c23a62f3a-c599d98db65so99265766b.1
        for <linux-arm-kernel@lists.infradead.org>; Sat, 19 Dec 2026 20:44:26 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797741865; cv=none;
        d=google.com; s=arc-20260327;
        b=DQdBJv3GrT2Y/gPVgx7gPausrCPLcvvgJWdC7tX4FafWW1y+IQeyqhuXFZUlf/sBEr
         QZAN2f9swV8RcOZpPA5/YVq5r8WXAkZDNQ5r1QLMQoBzw+5hJiCSE2PrLMYkh+dAqbSg
         sO9q2CBBZHRm2M50oqxcAVahyysDCHwj0ijNEBg32+1Ml+okfTZ88SljOUk784TI6mCg
         st3h4NJYyz0S0fg9HbK9GC1+Pa/dY30Fm0A+IQjPYAnMHd1DTkBP9MR4svZhfh/pKo0H
         5n2jxd7Zhvmfedbpj1bHsTthHEYXWZ/ymYMjdX4soxm5jhsTI1ISj1MaYSOKK0nQBoR4
         TkPQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=SjkWPpOXyA8rECRbRnKWUyM7q0nnT4rwhFSWrYyItww=;
        fh=rwkCzcfBotstmvW4MX2M5AW07V9GS44OsFBh4cv/KHg=;
        b=MirqsPurM0Gw7xqLY5r3Afi0QodaxVwORGFiSKlzpzXmODCYyGzta8Dn+aiNnu/bfx
         YkGuysIAQAwSIKqAX4D6+fMjhMpQHgyHF9giSbPOPTFnsCT9GMiNSDK5BTlZXlIx5wZb
         afANImMq/76jUTc39UYQ17Iek3CsuOa9d2Cs5YfUc0PwyUErEocwRbG6uVEo8/nqTio/
         DHGXL3sI5xBAbkfIEvtQgp+ADBopIH7xodvPJUaGvuELvqD2eSRqaFLMJ/1O45WjSluJ
         hOxCkh+lY+Z0PJMNy/2cbH73arHHuCoh1Yt5mWQDV9GuV8RRI3ceWiD44E3KA9zBtAvR
         baLg==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=flipper.net; s=google; t=1797741865; x=1798346665; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=SjkWPpOXyA8rECRbRnKWUyM7q0nnT4rwhFSWrYyItww=;
        b=NFhLiFERnykq1AIAhSlGON9Dz/Af9S8xmmvz3pRZMjRewnFJ4eY3Ddz3/mNlwpaAac
         HEmTS1CTyI0uNs4o5/abg2C9VCke+ntW6SFTDbXo8XD7htOomO5h/mz07wH4VQaHdLsp
         cTp/MqvVKSFc2gjQkgFiDgQvZS++9AgqjQN87fjxheL7CmaBHkyXP6P6JHAdgCohq5Ai
         yF0TNIr5n5zsYj71nozzP/UjZMfXDFVewaAhKxpBJ1Hd+/Hrb4GSluIdI+SYZAwHPm6y
         wE5YEGWk0Bic5Mm2SzCLmNz5bTf7/mjC4jfz0VmeNqCmHS9ZyWyhbJ+Z4sIu9qsvL34Q
         LnDw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797741865; x=1798346665;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=SjkWPpOXyA8rECRbRnKWUyM7q0nnT4rwhFSWrYyItww=;
        b=GzBJJ5zPITXZPWBGuuGEnv/UQoWydyP3YqLGzOUPemYrDRGb7Wj8V6H6E6BB9MgW03
         u/DvzzGhuomjMajzaqv08lQ9d4E1E5p3HdiOVANf9DRHjjODtvat7HsqlgzVgem0UFsm
         VI2cSAS5H0jQoFbGMmDda/HGV1MWsoy/UxkKkI/c3a4r3Q4crEc9izJ6Gqg323H13ox6
         QuRXiO0WluVnRyfMwBGxbznWxru8IZecJH5eknJf+OnXIqWiSqief+QRrY7SeXwwqkzX
         f2htLOt/cb5cDG6TaI0/XLjMn5g1VQwE/rN0P/Nu3QVJvt/rOoS4WlBEVxaUF7x/5/3/
         ibqw==
X-Forwarded-Encrypted: i=1; AL+hErE85jjZd4aTJQuh+6Ws7qIRH3rKXNqoyTjKjCc5pT53n6OnxfcQErRHL8XzV3iwKA741g/a440Xhzw9niqfKIQP@lists.infradead.org
X-Gm-Message-State: AB4q+uEz25AIDDOCXaklTReMeC5rwE48wDrafFJ2ooesGklL3mXeZJlN
	H0L6+/Qqx7IMD6nD49fCF4Ll6rU2b6+aTx7JclNccyB2/uNB/j/4QL3V1fFNO6bSiaY8u9225Tm
	cic+75fgda2dpwOlWrCXrP31BN+oz8De3sRhObIbPyA==
X-Gm-Gg: AZFdTZcQ2PBWB7ZqMVZzA6J+lXtokztpdGoPXO01Adt8OXGlVAh9iqx1hlTiSpVS9Tj
	MPq3gvSnTQr4+BosF6lZke4CTeSpsNtACZGBGUfp0Hqh0BZCiXjnKW8Sjplradp52N1P/AEYHhl
	pZfWI3yP9Jnr6NianhWg+PqB6A60+rqcEtoUKZGexXWPeeiLGD7VPYCQAEZYGZIzlA9nCOnmRhl
	5h6aivWAkWnUY/gNjtc8jaqV4msZ0x9ULJIEda3om0dWGWVWaFZeY2amSKI7srBlf6ehuj83yRh
	ogbPsAyMaehlwJeCzz+KZlESkmS7Rq5ck4aa7Mb5gRYRhme29Xqh1MrmEeudqb7YjLyaD3j/g04
	yqqrW3edu6YBYNdU/MtGNxDfX1Fi2Hnd2BWNc8fMqQJypjl8JJ3SAGBhfjaoUjQjGWfjjhgSdGT
	uNDFA6sjpBGdX4
X-Received: by 2002:a17:907:e8e:b0:c56:61d6:f8ab with SMTP id
 a640c23a62f3a-c599c725361mr177332166b.43.1797741865101; Sat, 19 Dec 2026
 20:44:25 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261219-vop2-check-dclk-v2-0-9b60655e3cd6@rock-chips.com> <20261219-vop2-check-dclk-v2-3-9b60655e3cd6@rock-chips.com>
In-Reply-To: <20261219-vop2-check-dclk-v2-3-9b60655e3cd6@rock-chips.com>
From: Alexey Charkov <alchark@flipper.net>
Date: Sun, 20 Dec 2026 08:44:13 +0400
X-Gm-Features: Aa3M54rinowF4g49XruMOBJ6P-cRWqhdqrp2Od4U56JbnsBgICNi2WmSxJyNheY
Message-ID: <CAKTNdwFENnVV7BH7Dsnz+s3GSq-OSgXTU-_11x9pHdYY+9pJRQ@mail.gmail.com>
Subject: Re: [PATCH v2 3/3] drm/rockchip: vop2: Check dclk rate in vop2_crtc_atomic_check()
To: Chaoyi Chen <kernel@airkyi.com>
Cc: Sandy Huang <hjc@rock-chips.com>, =?UTF-8?Q?Heiko_St=C3=BCbner?= <heiko@sntech.de>, 
	Andy Yan <andyshrk@163.com>, Damon Ding <damon.ding@rock-chips.com>, 
	Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, Maxime Ripard <mripard@kernel.org>, 
	Thomas Zimmermann <tzimmermann@suse.de>, David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
	dri-devel@lists.freedesktop.org, linux-rockchip@lists.infradead.org, 
	linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org, 
	Chaoyi Chen <chaoyi.chen@rock-chips.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261219_204427_267242_8ED3378E 
X-CRM114-Status: GOOD (  23.40  )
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
X-Spam-Status: No, score=-17.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Chaoyi,

On Sat, Dec 19, 2026 at 11:34=E2=80=AFAM Chaoyi Chen <kernel@airkyi.com> wr=
ote:
>
> From: Chaoyi Chen <chaoyi.chen@rock-chips.com>
>
> HDMI and DP generally require an accurate pixel clock, otherwise it
> may cause display glitches.
>
> Let's check it in vop2_crtc_atomic_check().
>
> Signed-off-by: Chaoyi Chen <chaoyi.chen@rock-chips.com>
> ---
> Changes in v2:
> - Relax the frequency tolerance to 0.5%(Alexey).
> - Try to get real frequency of dclk(sashiko).
> - Use drm_dbg() instead of drm_warn()(sashiko).
> ---
>  drivers/gpu/drm/rockchip/rockchip_drm_vop2.c | 59 ++++++++++++++++++++++=
++++++
>  1 file changed, 59 insertions(+)
>
> diff --git a/drivers/gpu/drm/rockchip/rockchip_drm_vop2.c b/drivers/gpu/d=
rm/rockchip/rockchip_drm_vop2.c
> index c7e68981707d..75389b190af5 100644
> --- a/drivers/gpu/drm/rockchip/rockchip_drm_vop2.c
> +++ b/drivers/gpu/drm/rockchip/rockchip_drm_vop2.c
> @@ -2065,6 +2065,61 @@ static int vop2_crtc_atomic_check_gamma(struct vop=
2_video_port *vp,
>         return 0;
>  }
>
> +static int vop2_crtc_atomic_check_dclk(struct vop2_video_port *vp,
> +                                      struct drm_crtc *crtc,
> +                                      struct drm_atomic_commit *state,
> +                                      struct drm_crtc_state *crtc_state)
> +{
> +       struct vop2 *vop2 =3D vp->vop2;
> +       struct rockchip_crtc_state *vcstate =3D to_rockchip_crtc_state(cr=
tc_state);
> +       struct drm_encoder *encoder;
> +       long request_rate =3D 0, round_rate;
> +
> +       if (!crtc_state->enable || !drm_atomic_crtc_needs_modeset(crtc_st=
ate))
> +               return 0;
> +
> +       if (vcstate->output_type !=3D DRM_MODE_CONNECTOR_HDMIA &&
> +           vcstate->output_type !=3D DRM_MODE_CONNECTOR_DisplayPort)
> +               return 0;

Does the same logic apply to eDP, too, especially given that it can
drive a regular DP connector via an onboard adapter, as I believe some
Cherry carrier board does?

> +       /*
> +        * When the HDMI PLL is available, we assumed that any frequencie=
s can be obtained.
> +        * Otherwise, use the system CRU and check if the frequency is av=
ailable.
> +        */
> +       if (vop2->pll_hdmiphy0 || vop2->pll_hdmiphy1) {

Can we also check the link type, so that the logic doesn't break once
FRL is introduced, which uses the PHY PLL for the link clock instead
of the pixel clock?

> +               struct clk *pll_hdmiphy;
> +
> +               pll_hdmiphy =3D vop2_hdmi_phy_get_parent(vop2, crtc, stat=
e, crtc_state);
> +               if (pll_hdmiphy)
> +                       return 0;
> +       }
> +
> +       drm_for_each_encoder_mask(encoder, crtc->dev, crtc_state->encoder=
_mask) {
> +               struct rockchip_encoder *rkencoder =3D to_rockchip_encode=
r(encoder);
> +
> +               request_rate =3D vop2->ops->get_dclk_rate(vp, rkencoder->=
crtc_endpoint_id,
> +                                                       crtc_state);
> +       }
> +
> +       if (crtc_state->adjusted_mode.flags & DRM_MODE_FLAG_DBLCLK)
> +               request_rate *=3D 2;
> +
> +       if (!request_rate)
> +               return -EINVAL;
> +
> +       round_rate =3D clk_round_rate(vp->dclk, request_rate);
> +       if (round_rate < 0)
> +               return -EINVAL;
> +       if (abs(round_rate - request_rate) > request_rate / 200) {

Can this truncating division misfire for any non-round rates? It's
perhaps unlikely, but swapping the expression around to make the 200 a
multiplier instead of a divisor might be good regardless, given that
this only runs on AArch64 and thus won't overflow the long type.

Best regards,
Alexey

