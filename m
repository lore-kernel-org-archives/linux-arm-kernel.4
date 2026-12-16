Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7CB76606A321
	for <linux-arm-kernel@archiver.kernel.org>; Wed, 16 Dec 2026 09:04:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=MB0gTwJi;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VJhnAZeb
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:Cc:To:Subject:Message-ID:Date:From:In-Reply-To:References:
	MIME-Version:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=hR91UODAx/Wq46Oqvker2+0oOGfN/938YgVkttuCpCs=; b=MB0gTwJibwYETo
	JBQYCt6PY+BoyJF/cdH1G1tQ5kAcaCpQzN3r73bnkNTWDVzzNl3LofeNUOCzCbAZAg21iA3MlcSSb
	eM/4z7fZTq07O3Zn9tlUIImEEauZmyPxMYdF7oeF7AI6ihoY6YjsoOrM1CmrqQhCiGA68uIAIk7B8
	0ZIuh0VIwlNzYOgjhNfv/hPEq9Q9YXDrjzburyJClxFIt3psjSpFtudWCckQVvF8GYXrGgrfB8m7s
	DmUuvYqdhnXjwNyJtHrHLcSGt1Y0/volHQet0fP2Zm2yQCyACFdg8do/zF64TByIqNns3H8okGRZT
	DvWqTPvtDJfoo7aGU9hw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdkvv-0000000D48W-2HRc;
	Wed, 16 Dec 2026 09:04:23 +0000
Received: from mail-ej1-x62c.google.com ([2a00:1450:4864:20::62c])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdkvt-0000000D47W-0hSd
	for linux-arm-kernel@lists.infradead.org;
	Wed, 16 Dec 2026 09:04:22 +0000
Received: by mail-ej1-x62c.google.com with SMTP id a640c23a62f3a-c516a574bffso321739166b.3
        for <linux-arm-kernel@lists.infradead.org>; Wed, 16 Dec 2026 01:04:20 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797411859; cv=none;
        d=google.com; s=arc-20260327;
        b=BZnlxsPtqS2uEhCXwBzqEPHaSOIR+TCRp02NdMyNrfgyTZl7lv71oDusm93vnIPBAK
         /eInfX4MP9xlJKbR+7vRqrdkJsGV4DEhNveh7qfxcWflISJs6DIZhAt097vjnJuID2HW
         B7dFDZJVc6L1Hjz1nN0YFpvE1GW6wkbfrWDEydvMK8vfql9negkt+0YDV9p/RMBZZnKm
         uXEylPWINZqDqdNwylmlWyKv/igAod9Q1hUyPAIXhlXTjvvpPQaovH1QP10vui2zVLhX
         1vLjm7HCV8CqB7DNTBtiJ/0lMHb/JQIAy7RkKXh8Fau0ooC13ykcP8WVrKD+MyLlJgEV
         utNA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=hR91UODAx/Wq46Oqvker2+0oOGfN/938YgVkttuCpCs=;
        fh=PSLRfcrOZeOVySfhHvSxarmdyAWE/KV5Vpt/KKQpbBg=;
        b=oCacNkG64EVNl8bfSdGdHK276ohlynihJ3BEZJjobmHLNOIYhzS8QILANphQMhlcfB
         vWqmbwRIqLRv5XnOxS3qszPoY2PPedP14fE9v/yNw+wlkmxEHCG6YaFY7ISitDqke5AC
         x3UEx4PZge5BE6A5xyMp0obIkMoqZ3yRVM/N2MAWtCduBnZSTzfvghjQHSTnXTW9XWQ4
         6bJoBWrKmZpO6J/G4CAdLOQMi+X/YInKnhzzfyFs8uZIP26s8ZSN7CYz8MkOaBZFxScc
         ifQQdN1aAP5hcJIvvIeLF4Ob54nrTqUQ3plh181T3ORh3yA1jL3HVzk4+chGeVKMA1xx
         sLZg==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797411859; x=1798016659; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=hR91UODAx/Wq46Oqvker2+0oOGfN/938YgVkttuCpCs=;
        b=VJhnAZeboCO5UnMn5yoM7U+ec4ZNPXbkfLj4RFSPfDavT+q6bR5PRRoBxEwaZ+jXi2
         cqSf+qEDhJzIvO58qThXBRMCeFqkMHc6EWh0igsu6GT60JGroaLo84rW/orJg1rVsg7w
         XZ+CCwEaPtLE0oSVG+2LYpBDce59q3K1kH+d5Wfg7cXY7bWg0oEG/kq3b/zZoCMihZ8u
         gdYvTVnm91WX82HIjmpa+ymkYsSxcVzEhgvpBi72iwY30/91n0z1e8W3DggmsWxcDEjz
         kLomvUKVGeaP68W32UjEhh1zOnBvy+RlHIWtfO5gHhfD7tWX9wdXllWZWapbqLn6EOni
         mOQw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797411859; x=1798016659;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=hR91UODAx/Wq46Oqvker2+0oOGfN/938YgVkttuCpCs=;
        b=ApJ5Xq53ueLWu9fwhWivAdgOLoU6rXN6FL/ADbi9u9hFZ3P2MSDRgOOVius8Q61UNz
         qLq5VBVblYTKbG/H6dTvhHj0RiBM9MR11Pl4QhTqtZJ+1Db9ASG7DvXDtudHvsou1CoT
         QNx9LeHtee/T+eZjvOpCdbUxTWu0lgzy+zwRVwFbsX5yiZwfbcMM1BQfbAWV73HIQnC+
         H5JWBfdxxtfgZFwkspFeprVNauFGn4f4zinWvz/ZpF6UWKTGHn/eXFNot4Tc7lBS74g5
         FLjRTCg6UBE5mb/s1LtU1cuwD4vr1rgSJCWMy3lz7x+sogtfPBv5G7+Sg5dnxblNMQYK
         2Lsw==
X-Forwarded-Encrypted: i=1; AL+hErHsUZUbiMZ+tumYRPGg+ZEwfjMWzZG/p8ngiWjxsSejlqNUxX1BrCrofBNH+dzArwIwv8ETw+3DzhVg7Ht+AjtX@lists.infradead.org
X-Gm-Message-State: AB4q+uFDJC8Lm9O7HUQoTBCkZdMkfW7eqaXafx6BC0ljG09nXS0Qr5c2
	V4IEoNv84y0zVgctx9GBH3qPsRR7zuAUlkZ50EcDwvzinFldkw+Ry1ca27UPL/tMHPnF6Gx+zbY
	M3kwV/ghpNxMdZcx5wZIB1/1Vj0oixgE=
X-Gm-Gg: AZFdTZeF/gYBDst0RD6MYxICnXcyhlJf41lL61e1qZ/92IQBwy/dz5D2//JNSjlySBa
	xcnt7lLiRyiSDsdns6svmaO+qS6wLKZG+teRjtLV9HyNY8cgFz/AVwnKETRbIaWf6DEx6NfzfCl
	jnmNY5oO88lBfM/yMUJD2giTnB5dMSj4u0T9b3B9EkDe3YAkcDQ/4fDKG4jzLNtwMldFoUpMD+v
	3eB2/N//YJzG9+4CrZrT3ZyRLT8k1n6IAiPxIharG++zjWd+aDmccEId838Zi+WoCQ6jQUqHruf
	jv48UBK/kuB8beMXQ1psfpXX7Jqz93tADXLA8dJEI0N+80ML+hxw/fuxFjncYrxd6S9cUIZ6dr2
	y1Hr1Sfxtnljxwy9/+PeiLAm3je7wuBTd0YPG1LQn25OIq2NmfP+JZx0Tj4pKYBbRdyomJBze1U
	Mqkrel4r9i/ZMh
X-Received: by 2002:a17:906:d554:b0:c55:a2bc:f868 with SMTP id
 a640c23a62f3a-c56751cf158mr106730466b.48.1797411858872; Wed, 16 Dec 2026
 01:04:18 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261216084621.861491-1-wenst@chromium.org> <20261216084621.861491-2-wenst@chromium.org>
In-Reply-To: <20261216084621.861491-2-wenst@chromium.org>
From: Inki Dae <daeinki@gmail.com>
Date: Wed, 16 Dec 2026 18:03:40 +0900
X-Gm-Features: Aa3M54o00qqeQ4fB5-VA6OoZ2CwUjPQbXCUJRfD_zwR4ezisUcy927loAdlItQk
Message-ID: <CAAQKjZM5ESUQ_BcxA1dox4i8mYNp=n=ywoMiV6fYiD0=iK2D9w@mail.gmail.com>
Subject: Re: [PATCH v2 1/3] drm/exynos: hdmi: Move mode_valid to encoder and
 replace mode_fixup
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
X-CRM114-CacheID: sfid-20261216_010421_243211_6DCA4401 
X-CRM114-Status: GOOD (  27.51  )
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

Hi,

Moving mode_valid to the encoder and dropping the fallback logic
resolves the issues I raised in v1. This looks good to me.
You can ignore my review comment on v1.

Thanks,
Inki Dae

2026=EB=85=84 12=EC=9B=94 16=EC=9D=BC (=EC=88=98) =EC=98=A4=ED=9B=84 5:46, =
Chen-Yu Tsai <wenst@chromium.org>=EB=8B=98=EC=9D=B4 =EC=9E=91=EC=84=B1:
>
> hdmi_mode_fixup() currently scans all connectors looking for one whose
> legacy connector->encoder matches the HDMI encoder, and falls back to
> copying the first valid mode from connector->modes into adjusted_mode
> whenever the requested pixel clock is unsupported.
>
> This causes several issues under atomic modesetting:
> - On an initial enable from a disabled CRTC, legacy connector->encoder
>   is still NULL during atomic check, so hdmi_mode_fixup() skips mode
>   validation on the first modeset.
> - drm_atomic_helper_check_modeset()'s mode_fixup() invokes encoder
>   ->mode_fixup() even when neither mode_changed nor connectors_changed
>   is set. On a subsequent non-modeset commit that includes the
>   connector, connector->encoder now matches and hdmi_mode_fixup() can
>   silently replace crtc_state->adjusted_mode without triggering a
>   modeset, leaving hardware state (such as Mixer's MXR_BIT_INTERLACE)
>   out of sync with adjusted_mode and skipping
>   drm_atomic_add_affected_planes().
> - Even on a real modeset, substituting a fallback mode into
>   adjusted_mode leaves the HDMI PHY and timing generator programmed for
>   the unadjusted crtc->state->mode (failing the PHY configuration
>   lookup) while Mixer uses the fallback adjusted_mode, and traverses
>   connector->modes without holding dev->mode_config.mutex.
>
> Move hdmi_mode_valid() from hdmi_connector_helper_funcs to
> exynos_hdmi_encoder_helper_funcs so both mode probing (via
> drm_mode_validate_pipeline()) and atomic modesets (via
> drm_atomic_helper_check_modeset()) validate the HDMI PHY pixel clock and
> reject unsupported modes cleanly. Replace hdmi_mode_fixup() with a
> minimal hdmi_atomic_check() that drops the broken fallback loop and only
> calls drm_mode_set_crtcinfo() when mode_changed or connectors_changed is
> set.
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
>  drivers/gpu/drm/exynos/exynos_hdmi.c | 65 +++++-----------------------
>  1 file changed, 11 insertions(+), 54 deletions(-)
>
> diff --git a/drivers/gpu/drm/exynos/exynos_hdmi.c b/drivers/gpu/drm/exyno=
s/exynos_hdmi.c
> index ad36446c6bbb..149dcd9492df 100644
> --- a/drivers/gpu/drm/exynos/exynos_hdmi.c
> +++ b/drivers/gpu/drm/exynos/exynos_hdmi.c
> @@ -930,10 +930,10 @@ static int hdmi_find_phy_conf(struct hdmi_context *=
hdata, u32 pixel_clock)
>         return -EINVAL;
>  }
>
> -static enum drm_mode_status hdmi_mode_valid(struct drm_connector *connec=
tor,
> +static enum drm_mode_status hdmi_mode_valid(struct drm_encoder *encoder,
>                                             const struct drm_display_mode=
 *mode)
>  {
> -       struct hdmi_context *hdata =3D connector_to_hdmi(connector);
> +       struct hdmi_context *hdata =3D encoder_to_hdmi(encoder);
>         int ret;
>
>         DRM_DEV_DEBUG_KMS(hdata->dev,
> @@ -952,7 +952,6 @@ static enum drm_mode_status hdmi_mode_valid(struct dr=
m_connector *connector,
>
>  static const struct drm_connector_helper_funcs hdmi_connector_helper_fun=
cs =3D {
>         .get_modes =3D hdmi_get_modes,
> -       .mode_valid =3D hdmi_mode_valid,
>  };
>
>  static int hdmi_create_connector(struct drm_encoder *encoder)
> @@ -993,59 +992,16 @@ static int hdmi_create_connector(struct drm_encoder=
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
> -       struct drm_display_mode *m;
> -       struct drm_connector_list_iter conn_iter;
> -       int mode_ok;
> -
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
> -
> -       if (!connector)
> -               return true;
> -
> -       mode_ok =3D hdmi_mode_valid(connector, adjusted_mode);
> -
> -       if (mode_ok =3D=3D MODE_OK)
> -               goto cleanup;
> -
> -       /*
> -        * Find the most suitable mode and copy it to adjusted_mode.
> -        */
> -       list_for_each_entry(m, &connector->modes, head) {
> -               mode_ok =3D hdmi_mode_valid(connector, m);
> -
> -               if (mode_ok =3D=3D MODE_OK) {
> -                       DRM_INFO("desired mode doesn't exist so\n");
> -                       DRM_INFO("use the most suitable mode among modes.=
\n");
> -
> -                       DRM_DEV_DEBUG_KMS(dev->dev,
> -                                         "Adjusted Mode: [%d]x[%d] [%d]H=
z\n",
> -                                         m->hdisplay, m->vdisplay,
> -                                         drm_mode_vrefresh(m));
> -
> -                       drm_mode_copy(adjusted_mode, m);
> -                       break;
> -               }
> -       }
> +       if (!crtc_state->mode_changed && !crtc_state->connectors_changed)
> +               return 0;
>
> -cleanup:
> -       drm_connector_put(connector);
> +       drm_mode_set_crtcinfo(&crtc_state->adjusted_mode, 0);
>
> -       return true;
> +       return 0;
>  }
>
>  static void hdmi_reg_acr(struct hdmi_context *hdata, u32 freq)
> @@ -1580,7 +1536,8 @@ static const struct drm_encoder_funcs exynos_hdmi_e=
ncoder_funcs =3D {
>  };
>
>  static const struct drm_encoder_helper_funcs exynos_hdmi_encoder_helper_=
funcs =3D {
> -       .mode_fixup     =3D hdmi_mode_fixup,
> +       .mode_valid     =3D hdmi_mode_valid,
> +       .atomic_check   =3D hdmi_atomic_check,
>         .enable         =3D hdmi_enable,
>         .disable        =3D hdmi_disable,
>  };
> --
> 2.56.1.987.g2ec0ab4260-goog
>
>

