Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 71B66606A31F
	for <linux-arm-kernel@archiver.kernel.org>; Wed, 16 Dec 2026 08:50:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=uuv5X1Zh;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kBRtwoKb
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:Cc:To:Subject:Message-ID:Date:From:In-Reply-To:References:
	MIME-Version:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=pnE4DwrYR6UMzzI4NXflYASHJ2Lx8+yCfc6oYUqAMlA=; b=uuv5X1ZhyCPJnv
	go6uVFtz/y88s9VgBL5xuY8uC1vk/LqWw+6XhAwEWd0JTbhGZOk31Z2V1CLHsUe4TPZ1BfPrawUa7
	xQxeMNs1OY7c+oMPFSkkM0ZuLgFZudsIRy6Xd7AYrd9dAPDyzRzGKcioivUPWH/Kvvy6Ac5PxblEw
	+ofsfRIGEJCVEhnuFL8goxMLIMCpHdFy+sLDr3GywRvaEJr1D2HTD96qO9+EsbmGJ5nkIY9bMO1eX
	kgxIO6w7IQTy9C4kAVhkqFnVUiQIiLUWkJa7B5p3KZrg3mV1FOGBgqJmiRhIJ2+JZfQmSUYQB/lpL
	nLJyXKylO/dyfsElsWUQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdkiB-0000000D0U9-0CkT;
	Wed, 16 Dec 2026 08:50:11 +0000
Received: from mail-ej1-x634.google.com ([2a00:1450:4864:20::634])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdki8-0000000D0Tk-3EE6
	for linux-arm-kernel@lists.infradead.org;
	Wed, 16 Dec 2026 08:50:10 +0000
Received: by mail-ej1-x634.google.com with SMTP id a640c23a62f3a-c55ceef2408so250171466b.3
        for <linux-arm-kernel@lists.infradead.org>; Wed, 16 Dec 2026 00:50:07 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797411006; cv=none;
        d=google.com; s=arc-20260327;
        b=d0e2EeisDp/cbew1g6XnQ1ySrOyvzHKawDEkcSQu2cbgtMn3QNUGIx7oo1jrTubBu2
         IkYr2mB2x/2831HVsZZIvQOmfsw746e8Fm5Yxjsa//4g+qN10qEis5y0jiSwPxUVInLx
         VfPJblm05Qx/ZosI/kZhBLVb5KNwddv3O5lcn3Qbnuvd469yG3dWaazsarZ/UrJbuAVJ
         hfIrj3HXlVpLwrh9w39+79OJ38W5I2H9FqpoAla00MOyvdwAZssInNjPMrzpapr+4/Po
         ut6CHRKCABiMtsHDfw5QVDBNGWbk4UgmjhCKJ7R8L6CxROYHmLHK+0G6kHhWrHxISmIN
         oODw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=pnE4DwrYR6UMzzI4NXflYASHJ2Lx8+yCfc6oYUqAMlA=;
        fh=hAPT+78I4ROFrJB2bOamHMD4C+3Pt3hdXFP9msHHvaQ=;
        b=BzXk9+3sWbuoZD+vcP+BO1SIe5HvvsYGSRzUGeUCeQi7a774khboEKxpbbtHaVW/s7
         D7D86FE09zWxc4UBY4OPLkOSNNTyZRxYpwlLV0wmRKqyAcR21Er562crtN5izrDVCt+s
         gNwCKsU4qoQ19MYjWDvBGW9VF61lrB31fV936kRSO1JHwp0EY0jqY+yLOIukkWt1zCVC
         YSDveCG1X2P1mwusm8iCkh12t2GGUD69R2qlBxThFTiTFemDxSMiZmXMx9fS7qDMTHeD
         qpujrseq2U+Gk5jUwWGIzKBt/JPLBq/trn6wjOLFCKm7c13Mjp+C1082vFqIUuixx+9d
         2yPQ==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797411006; x=1798015806; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=pnE4DwrYR6UMzzI4NXflYASHJ2Lx8+yCfc6oYUqAMlA=;
        b=kBRtwoKb4S/VLmEJILrKz2m5sp14aQgd+E+AxD9DoXBdb3i6+nHVVNtAqTSMkBAgsZ
         NTFcvM7QCPjXeJdbkn64jd95RCWAWU6uZIJ5cNHL/c+euJKiRGnMDsEgFjTDCT3g8T07
         nGptHu7qsJpsPzXx8un3FwrGfSDqYspv3eYAmS73IU5fzyLIP3mkqlZenObX8LRuBPi1
         wzL/yrz90u6DwuT6wegzRhXqVxPzPvqPWNGOrdtc0oV98V7q2i5LJPQ+XrrpalqvelzN
         Ud1WpTM+kFd80UPuIglz++YGGx8n8iwshthHf0ooYCJ1IrAzD7GBm5NUsVqKH6NIDkrh
         VGIQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797411006; x=1798015806;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=pnE4DwrYR6UMzzI4NXflYASHJ2Lx8+yCfc6oYUqAMlA=;
        b=B0OECIMh6/s7pNX9VH78lhPO3hzFaM+nv2Z1vIt0302MbN/nKS8X42Cx3TLz3lv0Fr
         ORUODeWLFchcUsKIahGiaL1No3cYYuZal5AwNKrY3UsJHGoGV4erZUSs+7rxF3Whd/hp
         AirnBHOyTCB7vehTeNTKDHinA4dOBlt9/I7VxsGBHJaDDJsH2fTann6Q0REb85uxT6wz
         1IVhGG8niqS3C2K4VnfarK7pG99l1vyRP9kvV6hkTuc0vCV2iEpMZxA31fabxDnbIPFi
         fO+nc5tcjaL/bFDNIvbJ0RROjsGc2ysZpCNvglvThaKKYGnyEBjaqLPMiVBoUGBiSke6
         TY+w==
X-Forwarded-Encrypted: i=1; AL+hErHrcDoIuMFl2PPEsb4HC8t7vVNEjO8O9fs0k2zp5lLIGu3W6Wtj8c36v6pTgoa6b3uEHWFCjSSYVa2XLKzeYZ1s@lists.infradead.org
X-Gm-Message-State: AB4q+uH4mB5Q6LmMiBtJ9/J7pcaZGf/mArJallgnUGTv3BYlI4spMBo5
	7zdyHwOUWqDW5I/cIUWjHqO0Qj++OHL1PEMNA86+7zvOe3ddFfIEiL/vxYG35g/Tx7cquVU4dB0
	x5NsR/W0ZFCFGj0YHmoQfBF2RXOjKZwY=
X-Gm-Gg: AZFdTZeIB0Us3Kh9p8m6leWHhyfMRAroKrbrGcOE6st7Pv6N3eifUampfue2FczY24m
	+6zylyo800hKGpoDzwxuVrHG3BljWIPxCHYc1T94NfxVEWPw5NEGVbqpTE1a6S2kvULnZyxzNkK
	M+48VaEePXoVlh3rjHDHd7ytYBrKhhZGC6nZG4TeCPuWkhq+5ZWTcQyrDe9+gUxmLXwCWabveBo
	FZu4AAfCTFUqbrwUBf+VgfIjc0r79i7ZvE7d/P7lJzIYiNGuhlqaEyXuzxzGAsT3emat+bzGOUa
	DSnBu6Xj4aqARG7vpwmJOJamzYFBjm1XFMn4G7+MZcJcEESx8v4/dytSGpCZNKiSPaicPQ6Z3AN
	+GIX/j6xMvf5Qju0AKkbd+emkbyToKH/N7KNA2CThaaetCd58XmVtf9TQ15LCKaJ/vD0EO7S9i1
	RE1+gbdIuNax8zQA==
X-Received: by 2002:a17:907:e98b:b0:c55:678c:5cf0 with SMTP id
 a640c23a62f3a-c5674ff9e4cmr97096466b.13.1797411006317; Wed, 16 Dec 2026
 00:50:06 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261215072415.2975393-1-wenst@chromium.org> <20261215072415.2975393-2-wenst@chromium.org>
In-Reply-To: <20261215072415.2975393-2-wenst@chromium.org>
From: Inki Dae <daeinki@gmail.com>
Date: Wed, 16 Dec 2026 17:49:26 +0900
X-Gm-Features: Aa3M54ouXAvwPUDbZECSchlSMxyoj1B7N_CCXT3R-EJiNJ9CXpT-8Hy5cCSBXfo
Message-ID: <CAAQKjZOwYXDZBnDju9D_kdqJEdaFfH5ARbfTuPOtL5MWvx-bSg@mail.gmail.com>
Subject: Re: [PATCH 1/3] drm/exynos: hdmi: Convert hdmi_mode_fixup() to atomic_check
To: Chen-Yu Tsai <wenst@chromium.org>
Cc: Seung-Woo Kim <sw0312.kim@samsung.com>, Kyungmin Park <kyungmin.park@samsung.com>, 
	Krzysztof Kozlowski <krzk@kernel.org>, Peter Griffin <peter.griffin@linaro.org>, 
	Alim Akhtar <alim.akhtar@samsung.com>, Andrzej Hajda <andrzej.hajda@intel.com>, 
	David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, dri-devel@lists.freedesktop.org, 
	linux-samsung-soc@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
	linux-kernel@vger.kernel.org, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261216_005008_857849_D677628C 
X-CRM114-Status: GOOD (  28.48  )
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

Hi Chen-Yu Tsai,

2026=EB=85=84 12=EC=9B=94 15=EC=9D=BC (=ED=99=94) =EC=98=A4=ED=9B=84 4:24, =
Chen-Yu Tsai <wenst@chromium.org>=EB=8B=98=EC=9D=B4 =EC=9E=91=EC=84=B1:
>
> hdmi_mode_fixup() currently scans all connectors looking for one whose
> legacy connector->encoder matches the HDMI encoder, and runs on every
> atomic commit that includes the connector.
>
> This causes two issues under atomic modesetting:
> - On an initial enable from a disabled CRTC, legacy connector->encoder
>   is still NULL during atomic check, so hdmi_mode_fixup() skips mode
>   adjustment on the first modeset.
> - drm_atomic_helper_check_modeset()'s mode_fixup() invokes encoder
>   ->mode_fixup() even when neither mode_changed nor connectors_changed
>   is set. On a subsequent non-modeset commit that includes the
>   connector, connector->encoder now matches and hdmi_mode_fixup() can
>   silently replace crtc_state->adjusted_mode with a fallback mode from
>   connector->modes without triggering a modeset, leaving hardware state
>   (such as Mixer's MXR_BIT_INTERLACE) out of sync with adjusted_mode and
>   skipping drm_atomic_add_affected_planes().
>
> Convert hdmi_mode_fixup() to .atomic_check(), use &hdata->connector
> directly instead of scanning legacy connector->encoder pointers, and
> return early when neither mode_changed nor connectors_changed is set so
> adjusted_mode is only modified during actual modesets. Also call
> drm_mode_set_crtcinfo() after copying a fallback mode into
> adjusted_mode.
>
> This bug was identified and the fix and commit message were drafted with
> an AI coding assistant (Antigravity / Gemini 4 Neon). Compile-tested for
> arm64 with LLVM=3D1 W=3D1; not runtime-tested on Exynos hardware.
>
> Fixes: 47a7deff3606 ("drm/exynos: atomic phase 3: use atomic .set_config =
helper")
> Cc: stable@vger.kernel.org
> Signed-off-by: Chen-Yu Tsai <wenst@chromium.org>
> ---
>  drivers/gpu/drm/exynos/exynos_hdmi.c | 40 ++++++++++------------------
>  1 file changed, 14 insertions(+), 26 deletions(-)
>
> diff --git a/drivers/gpu/drm/exynos/exynos_hdmi.c b/drivers/gpu/drm/exyno=
s/exynos_hdmi.c
> index ad36446c6bbb..a961bf3718e3 100644
> --- a/drivers/gpu/drm/exynos/exynos_hdmi.c
> +++ b/drivers/gpu/drm/exynos/exynos_hdmi.c
> @@ -993,34 +993,24 @@ static int hdmi_create_connector(struct drm_encoder=
 *encoder)
>         return ret;
>  }
>
> -static bool hdmi_mode_fixup(struct drm_encoder *encoder,
> -                           const struct drm_display_mode *mode,
> -                           struct drm_display_mode *adjusted_mode)
> +static int hdmi_atomic_check(struct drm_encoder *encoder,
> +                            struct drm_crtc_state *crtc_state,
> +                            struct drm_connector_state *conn_state)
>  {
> -       struct drm_device *dev =3D encoder->dev;
> -       struct drm_connector *connector;
> +       struct hdmi_context *hdata =3D encoder_to_hdmi(encoder);
> +       struct drm_display_mode *adjusted_mode =3D &crtc_state->adjusted_=
mode;
> +       struct drm_connector *connector =3D &hdata->connector;

Using the HDMI connector directly fixes the first enable, when the
legacy connector->encoder pointer may still be NULL.

>         struct drm_display_mode *m;
> -       struct drm_connector_list_iter conn_iter;
>         int mode_ok;
>
> -       drm_mode_set_crtcinfo(adjusted_mode, 0);
> -
> -       drm_connector_list_iter_begin(dev, &conn_iter);
> -       drm_for_each_connector_iter(connector, &conn_iter) {
> -               if (connector->encoder =3D=3D encoder)
> -                       break;
> -       }
> -       if (connector)
> -               drm_connector_get(connector);
> -       drm_connector_list_iter_end(&conn_iter);
> +       if (!crtc_state->mode_changed && !crtc_state->connectors_changed)
> +               return 0;

This early return preserves adjusted_mode on commits that leave the
mode and connector configuration unchanged.

>
> -       if (!connector)
> -               return true;
> +       drm_mode_set_crtcinfo(adjusted_mode, 0);
>
>         mode_ok =3D hdmi_mode_valid(connector, adjusted_mode);
> -
>         if (mode_ok =3D=3D MODE_OK)
> -               goto cleanup;
> +               return 0;
>
>         /*
>          * Find the most suitable mode and copy it to adjusted_mode.

The fallback below walks connector->modes. That list is protected by
mode_config.mutex, which the encoder atomic check need not hold.
Connector probing can sort the list after dropping the connection
lock. If we keep the fallback, how do we protect this walk against
reprobe?

> @@ -1032,20 +1022,18 @@ static bool hdmi_mode_fixup(struct drm_encoder *e=
ncoder,
>                         DRM_INFO("desired mode doesn't exist so\n");
>                         DRM_INFO("use the most suitable mode among modes.=
\n");
>
> -                       DRM_DEV_DEBUG_KMS(dev->dev,
> +                       DRM_DEV_DEBUG_KMS(hdata->dev,
>                                           "Adjusted Mode: [%d]x[%d] [%d]H=
z\n",
>                                           m->hdisplay, m->vdisplay,
>                                           drm_mode_vrefresh(m));
>
>                         drm_mode_copy(adjusted_mode, m);
> +                       drm_mode_set_crtcinfo(adjusted_mode, 0);

This updates adjusted_mode, but hdmiphy_conf_apply() still looks up
state->mode.clock. The check can therefore pass with a fallback mode
and fail to find a PHY configuration at enable time. Could v2 validate
the clock the PHY will use and return -EINVAL if it is unsupported?

That would also let us drop the fallback walk. If we keep it, the PHY
and HDMI timings both need to use the selected mode.

>                         break;
>                 }
>         }
>
> -cleanup:
> -       drm_connector_put(connector);
> -
> -       return true;
> +       return 0;

If the fallback stays, please return an error when the loop finds no
usable mode. This return currently reports success in that case too.

>  }
>
>  static void hdmi_reg_acr(struct hdmi_context *hdata, u32 freq)
> @@ -1580,7 +1568,7 @@ static const struct drm_encoder_funcs exynos_hdmi_e=
ncoder_funcs =3D {
>  };
>
>  static const struct drm_encoder_helper_funcs exynos_hdmi_encoder_helper_=
funcs =3D {
> -       .mode_fixup     =3D hdmi_mode_fixup,
> +       .atomic_check   =3D hdmi_atomic_check,
>         .enable         =3D hdmi_enable,
>         .disable        =3D hdmi_disable,
>  };
> --
> 2.56.1.987.g2ec0ab4260-goog
>
>

