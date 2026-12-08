Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ABC54606A32F
	for <linux-arm-kernel@archiver.kernel.org>; Tue,  8 Dec 2026 08:55:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=FLft/f0S;
	dkim=pass (1024-bit key) header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=SStLNpot
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:Cc:To:Subject:Message-ID:Date:From:In-Reply-To:References:
	MIME-Version:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=pYeceiPow2m15YZkAT++TjrfUVWvyknl22GHd+tV6v8=; b=FLft/f0SPrIX45
	6QuYwIwJbSW17cSx0hVXiIPEUtaVmQavuGE7UGP0XMVh9Q8/gXtD8Zq+/n2Fhyy8adlbM29h3myZE
	9U2hBDclce4EUlFben5pM3x3o3IoTDRa0NAMj4Aar17tvBdsZyhaYKxDtQ/O5t0JxqGa9KTH/RrSc
	dUucdsKZ5/oYgEODWxmjUCv4DKafYkzk/eyVi4xwEMJi4MNwhkZ8sKieHyyYIU7N8RAbYHVBRL91h
	ObNu13uCJ6lM/gKSzyUg+rHQN4cbMCxetf/gOdvMIaA8AJhW0eiNNLJm8Ytmr5WJo+5RZXZjwAo3D
	rxVBxd7SI0JJB8lAJnJQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaqzG-00000008Z1o-1Ohc;
	Tue, 08 Dec 2026 08:55:50 +0000
Received: from mail-yx1-xb129.google.com ([2607:f8b0:4864:20::b129])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaqzD-00000008Z0U-3WiZ
	for linux-arm-kernel@lists.infradead.org;
	Tue, 08 Dec 2026 08:55:49 +0000
Received: by mail-yx1-xb129.google.com with SMTP id 956f58d0204a3-67be4f2f4d4so4642732d50.2
        for <linux-arm-kernel@lists.infradead.org>; Tue, 08 Dec 2026 00:55:47 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796720146; cv=none;
        d=google.com; s=arc-20260327;
        b=HLPJQwjOoSklMnsghdFeallZSkWHSCGoxe0iii7J5djvsmcB1rphMqqCGdPG92M+gf
         UH4BqqO7SaQl58M1Dk8zLazvhJBB5WI96tDoPAiKiGqfY+RG5GdbU5PgkycNQj70LRsA
         m9MlheMhqfdo93U9QzMtFDfHnBJpykBW8lX586bTVtL3ps+kfCZ5PE7r6FivSkNEskB9
         5q2c3fNwfcWqvM4RmeKtiDFSrEsINwiNl9nQuR7FER9MXSH5lizSORd/g53SM/XBRitB
         JVMYrg8I/UxEGKbK2aVq58Nm2Ep+gNqImUqrYSnh9rEXQWqC9u1twLCPmcyh+et9ozeH
         A3jQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=pYeceiPow2m15YZkAT++TjrfUVWvyknl22GHd+tV6v8=;
        fh=jW7mpAI2NBTkzp84yWYfAVO54DRas4QQn9MF5sBhxPI=;
        b=B8bpKhEWeFu/UZe38ilmkG09xjA0hc3cjaXwp83/OqF91uKCXVnQKRsnZ4c74SnDiW
         7WpF2ebkB43aJ+jXWSKratmAJaKwKv6pZaKYi0MUP6G/5+jDkmTsjHeBo2KvwkIiSeR1
         srWuOF/mWRY5LSTIh8k09Gt63GTkF0vfoKmFVOALneCDMr8/d9990F5y2y9JnacFlbaQ
         SuKF2xS1HvJyc5cuhrwlfU6kWhrT2jh7+vPojibqOLUz6whlHSNJCAGh2tUUH8sEFr7k
         rRYfX79MsBSsaZAT9wqjMHWf6C3nM3egBCo5u8kDh1BtUQ6V3CTM+W2W60wWzdl0nhvS
         UHuw==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chromium.org; s=google; t=1796720146; x=1797324946; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=pYeceiPow2m15YZkAT++TjrfUVWvyknl22GHd+tV6v8=;
        b=SStLNpotCcPden/OQQ3x25eccUri+92Rp8egVRX0XPIdADKbh8Us1OFNufveMY2erT
         GlvBVlPWOl5UGmKPdGF/mUMaq8p8l4jYYoM9gaeurCvwMjWIhDVW+a9g5UGwpQMwFnUP
         D0lHRMqfijz7Q5RS/mW1MFZJiJMcxb3YgIY1E=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796720146; x=1797324946;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=pYeceiPow2m15YZkAT++TjrfUVWvyknl22GHd+tV6v8=;
        b=feRyr2AICWkmfpnDMk0Ud96tR8U+8o/mVH4rD7HAtkTFaaTFusckclabXqvoaT7l+K
         dS42ftxBALzzDOlU7KzCVUD7Fw/0eWiourfWN4s1Kd8ADHI+EJMHVEH6noMe0OdHVtHm
         f1rvQhM5OSER4dUPzOXb3AmBc2GRTR7pHMXy5ZIMaQ/otdg2DJOS6CAH+9j94TT5WGkq
         wss2J1wsaPgL+GVcVdy44sTZKniuSbxgyaFc2Bqr7APxtEPfpCloVkPXU6nYFYHueJHY
         n9NcMUhLDCkThWIlYWkFo3TtSaI1sg3MnBJhragyh/D6X90HCCMGcs9taO3ePyv6BN/Y
         MOIA==
X-Forwarded-Encrypted: i=1; AL+hErEm5EuRfRP32mCD854V1iicFFxhguoVw22t85s0Ij18Ll5XkTlIJgmUi0PmBqwjDUmIPwMzRVggRfu3Sq/JUf4M@lists.infradead.org
X-Gm-Message-State: AB4q+uFKm7jWwn730ZcIemkYBtyJqwW77nElci8ud2vBrcz6KTelj9QR
	4+0wkKMJ0O4RxQPQd5Zrru8TL3jNYlvB1WRypqpfUwLn+GFuerPnAj+CZMf8VnJpKTfXGYp2ITW
	+dYMS669j23ozEY/QfdYAH3W06DZtBmZZFBqX5dub
X-Gm-Gg: AZFdTZe2HSlSTeH1D2K2OLgES+TVVCHMYq7Cj6IPl9vHe3kU1pduVBg+wXbc8BDhX3C
	wRULXkzzNOzHA1xrfPa80jRrlSjNhPvx50jw+WVRdyv40ZuIqDxFiA12cwUTMZguHzNrDY+TaJZ
	mFoEJgaB33lrPXtC9WkkpU2BZ1UH8LUD+87YiGZFTYisOrYeTDt1O4KUMygMbyRK5//g+n5kHaK
	IfEw7LmfoEgseXRL0Ot7mKjHWNUTvRveK/sStsymk7EnjZ1Qz2h8ROEgcQ7Kreqn7PvQPp3eT9t
	PtzCXGMuNgNtzW418YgWIURV/L46fCB1toV7bpop8hcnPKheD2ko8APj5VXOT4C470wGFNxvmcM
	KeJW16smCBlKaBV030PSyK+simR8SrlhlUBZl7Q==
X-Received: by 2002:a05:690e:bc6:b0:679:a438:f0b1 with SMTP id
 956f58d0204a3-67f6ec8a1e6mr5498446d50.38.1796720146556; Tue, 08 Dec 2026
 00:55:46 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261123072455.2221408-1-wenst@chromium.org>
In-Reply-To: <20261123072455.2221408-1-wenst@chromium.org>
From: Chen-Yu Tsai <wenst@chromium.org>
Date: Tue, 8 Dec 2026 17:55:35 +0900
X-Gm-Features: Aa3M54onox1o4vLiXzUPiIlPbPb0BocQnjVWOCOL1lLdsoJj1kHe8yjJUQTGoHE
Message-ID: <CAGXv+5G_jAva0eAC2gJ6ggj9NR-ZWPib1oXrExq6pjOHpBm+AA@mail.gmail.com>
Subject: Re: [PATCH v2] drm/exynos: Set supported modifiers during plane init
To: Inki Dae <inki.dae@samsung.com>, Seung-Woo Kim <sw0312.kim@samsung.com>, 
	Kyungmin Park <kyungmin.park@samsung.com>, Krzysztof Kozlowski <krzk@kernel.org>, 
	Alim Akhtar <alim.akhtar@samsung.com>
Cc: David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, dri-devel@lists.freedesktop.org, 
	linux-samsung-soc@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261208_005547_912729_810A8A30 
X-CRM114-Status: GOOD (  33.56  )
X-Spam-Score: -2.9 (--)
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
X-Spam-Status: No, score=-16.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Inki,

Ping?

On Mon, Nov 23, 2026 at 4:25=E2=80=AFPM Chen-Yu Tsai <wenst@chromium.org> w=
rote:
>
> The exynos driver currently checks the modifier in a helper called by
> the plane atomic check helper callback. This check only concerns whether
> the selected plane supports the tiled format or not. This is tied to
> the plane's hardware capability.
>
> Turns out the tiled support was added around the same time modifiers
> were being plumbed through DRM planes. The latter provided a way to
> describe per-plane modifier support.
>
> Add a field to the hardware plane capability struct to allow adding
> an optional list of supported modifiers. This is passed to
> drm_universal_plane_init(). This also allows the core to generate
> and pass to userspace a list of supported modifiers for each plane.
>
> Also provide a .format_mod_supported callback to restrict
> DRM_FORMAT_MOD_SAMSUNG_64_32_TILE to DRM_FORMAT_NV12, matching
> framebuffer_check() so the mixer VP plane does not advertise the tiled
> modifier for DRM_FORMAT_NV21, and validate modifiers against the plane's
> modifier list.
>
> EXYNOS_DRM_PLANE_CAP_TILE and the existing helper are removed, as the
> check is now done by the DRM atomic check.
>
> Signed-off-by: Chen-Yu Tsai <wenst@chromium.org>
> ---
> Changes since v1:
> - Add .format_mod_supported callback to restrict
>   DRM_FORMAT_MOD_SAMSUNG_64_32_TILE to DRM_FORMAT_NV12 (Inki)
> - Fix typo in commit message ("down" -> "done")
> ---
>  drivers/gpu/drm/exynos/exynos_drm_drv.h   |  2 +-
>  drivers/gpu/drm/exynos/exynos_drm_plane.c | 49 +++++++++--------------
>  drivers/gpu/drm/exynos/exynos_mixer.c     |  8 +++-
>  3 files changed, 28 insertions(+), 31 deletions(-)
>
> diff --git a/drivers/gpu/drm/exynos/exynos_drm_drv.h b/drivers/gpu/drm/ex=
ynos/exynos_drm_drv.h
> index b126cd129944..ab0edb826261 100644
> --- a/drivers/gpu/drm/exynos/exynos_drm_drv.h
> +++ b/drivers/gpu/drm/exynos/exynos_drm_drv.h
> @@ -92,7 +92,6 @@ struct exynos_drm_plane {
>  #define EXYNOS_DRM_PLANE_CAP_DOUBLE    (1 << 0)
>  #define EXYNOS_DRM_PLANE_CAP_SCALE     (1 << 1)
>  #define EXYNOS_DRM_PLANE_CAP_ZPOS      (1 << 2)
> -#define EXYNOS_DRM_PLANE_CAP_TILE      (1 << 3)
>  #define EXYNOS_DRM_PLANE_CAP_PIX_BLEND (1 << 4)
>  #define EXYNOS_DRM_PLANE_CAP_WIN_BLEND (1 << 5)
>
> @@ -112,6 +111,7 @@ struct exynos_drm_plane_config {
>         const uint32_t *pixel_formats;
>         unsigned int num_pixel_formats;
>         unsigned int capabilities;
> +       const uint64_t *modifiers;
>  };
>
>  /*
> diff --git a/drivers/gpu/drm/exynos/exynos_drm_plane.c b/drivers/gpu/drm/=
exynos/exynos_drm_plane.c
> index 020e8c9cf7de..92ed00e2b6f9 100644
> --- a/drivers/gpu/drm/exynos/exynos_drm_plane.c
> +++ b/drivers/gpu/drm/exynos/exynos_drm_plane.c
> @@ -8,6 +8,7 @@
>  #include <drm/drm_atomic.h>
>  #include <drm/drm_atomic_helper.h>
>  #include <drm/drm_blend.h>
> +#include <drm/drm_fourcc.h>
>  #include <drm/drm_framebuffer.h>
>  #include <drm/drm_print.h>
>  #include <drm/exynos_drm.h>
> @@ -161,6 +162,23 @@ static void exynos_drm_plane_destroy_state(struct dr=
m_plane *plane,
>         kfree(old_exynos_state);
>  }
>
> +static bool exynos_plane_format_mod_supported(struct drm_plane *plane,
> +                                             u32 format, u64 modifier)
> +{
> +       unsigned int i;
> +
> +       if (modifier =3D=3D DRM_FORMAT_MOD_SAMSUNG_64_32_TILE &&
> +           format !=3D DRM_FORMAT_NV12)
> +               return false;
> +
> +       for (i =3D 0; i < plane->modifier_count; i++) {
> +               if (plane->modifiers[i] =3D=3D modifier)
> +                       return true;
> +       }
> +
> +       return false;
> +}
> +
>  static struct drm_plane_funcs exynos_plane_funcs =3D {
>         .update_plane   =3D drm_atomic_helper_update_plane,
>         .disable_plane  =3D drm_atomic_helper_disable_plane,
> @@ -168,32 +186,9 @@ static struct drm_plane_funcs exynos_plane_funcs =3D=
 {
>         .atomic_create_state =3D exynos_drm_plane_create_state,
>         .atomic_duplicate_state =3D exynos_drm_plane_duplicate_state,
>         .atomic_destroy_state =3D exynos_drm_plane_destroy_state,
> +       .format_mod_supported =3D exynos_plane_format_mod_supported,
>  };
>
> -static int
> -exynos_drm_plane_check_format(const struct exynos_drm_plane_config *conf=
ig,
> -                             struct exynos_drm_plane_state *state)
> -{
> -       struct drm_framebuffer *fb =3D state->base.fb;
> -       struct drm_device *dev =3D fb->dev;
> -
> -       switch (fb->modifier) {
> -       case DRM_FORMAT_MOD_SAMSUNG_64_32_TILE:
> -               if (!(config->capabilities & EXYNOS_DRM_PLANE_CAP_TILE))
> -                       return -ENOTSUPP;
> -               break;
> -
> -       case DRM_FORMAT_MOD_LINEAR:
> -               break;
> -
> -       default:
> -               DRM_DEV_ERROR(dev->dev, "unsupported pixel format modifie=
r");
> -               return -ENOTSUPP;
> -       }
> -
> -       return 0;
> -}
> -
>  static int
>  exynos_drm_plane_check_size(const struct exynos_drm_plane_config *config=
,
>                             struct exynos_drm_plane_state *state)
> @@ -241,10 +236,6 @@ static int exynos_plane_atomic_check(struct drm_plan=
e *plane,
>         /* translate state into exynos_state */
>         exynos_plane_mode_set(exynos_state);
>
> -       ret =3D exynos_drm_plane_check_format(exynos_plane->config, exyno=
s_state);
> -       if (ret)
> -               return ret;
> -
>         ret =3D exynos_drm_plane_check_size(exynos_plane->config, exynos_=
state);
>         return ret;
>  }
> @@ -308,7 +299,7 @@ int exynos_plane_init(struct drm_device *dev,
>                                        &exynos_plane_funcs,
>                                        config->pixel_formats,
>                                        config->num_pixel_formats,
> -                                      NULL, config->type, NULL);
> +                                      config->modifiers, config->type, N=
ULL);
>         if (err) {
>                 DRM_DEV_ERROR(dev->dev, "failed to initialize plane\n");
>                 return err;
> diff --git a/drivers/gpu/drm/exynos/exynos_mixer.c b/drivers/gpu/drm/exyn=
os/exynos_mixer.c
> index 9b210ff7449f..5da871e5ac9c 100644
> --- a/drivers/gpu/drm/exynos/exynos_mixer.c
> +++ b/drivers/gpu/drm/exynos/exynos_mixer.c
> @@ -93,6 +93,12 @@ static const uint32_t vp_formats[] =3D {
>         DRM_FORMAT_NV21,
>  };
>
> +static const uint64_t vp_modifiers[] =3D {
> +       DRM_FORMAT_MOD_LINEAR,
> +       DRM_FORMAT_MOD_SAMSUNG_64_32_TILE,
> +       DRM_FORMAT_MOD_INVALID
> +};
> +
>  struct mixer_context {
>         struct platform_device *pdev;
>         struct device           *dev;
> @@ -148,8 +154,8 @@ static const struct exynos_drm_plane_config plane_con=
figs[MIXER_WIN_NR] =3D {
>                 .num_pixel_formats =3D ARRAY_SIZE(vp_formats),
>                 .capabilities =3D EXYNOS_DRM_PLANE_CAP_SCALE |
>                                 EXYNOS_DRM_PLANE_CAP_ZPOS |
> -                               EXYNOS_DRM_PLANE_CAP_TILE |
>                                 EXYNOS_DRM_PLANE_CAP_WIN_BLEND,
> +               .modifiers =3D vp_modifiers,
>         },
>  };
>
> --
> 2.56.1.831.g720f3f5937-goog
>

