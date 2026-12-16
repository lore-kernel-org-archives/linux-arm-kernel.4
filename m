Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 19C67606A31F
	for <linux-arm-kernel@archiver.kernel.org>; Wed, 16 Dec 2026 09:08:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=hRkJZuK4;
	dkim=pass (1024-bit key) header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=lVUVerEy
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:Cc:To:Subject:Message-ID:Date:From:In-Reply-To:References:
	MIME-Version:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=0q8l+HCXjxy2RnUHQF5qmaRxe04MLXeNSY6u8rU/e0Y=; b=hRkJZuK4MEslri
	m4TxGYJ6/NaWkRNcLSyT863wy9/pQEjvELwgHRh2iyaVIgVmtHNg6pmydzpa8FegYvhs7y9oEZk9w
	ndynViOnjY3LKN4lZlqs/jSmJR+//ZwTglGzVTNezl5wzw4AfLg6OBfPpNvBnIBHAClqcQgv9eeNp
	/CeuihxpIJeGgTOLhk4cF07+l1ifQyiiyFCxjvWnmg2D60sgyInaSqtfyYjA7coNtC3TQYFc/Y/w3
	cAIttxhyYSUZ828Ked/R/YgGDhYdVOJJsc6Is5gxKlDeiTBjZIxCphSkpv38K6AYavPqAnzoeWMSa
	um8p59VEHSWT+fy3SQ1A==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdkzJ-0000000D5KT-3SjJ;
	Wed, 16 Dec 2026 09:07:53 +0000
Received: from mail-yx1-xb12b.google.com ([2607:f8b0:4864:20::b12b])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdkzH-0000000D5K4-0ZkK
	for linux-arm-kernel@lists.infradead.org;
	Wed, 16 Dec 2026 09:07:52 +0000
Received: by mail-yx1-xb12b.google.com with SMTP id 956f58d0204a3-67db23d8892so1659598d50.2
        for <linux-arm-kernel@lists.infradead.org>; Wed, 16 Dec 2026 01:07:50 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797412069; cv=none;
        d=google.com; s=arc-20260327;
        b=ihPUU5ObaXRMKlwTOC8DGD8JpO1vWg7wbtpKsHKyLJTbdLUE05B28s3xGQEDP55arR
         gz6Twx6ySSgsyp/DBukPw7e6tZHmBj9dW9X/idai46MSnZfvZhGBP3WejJMoIzbT4qcy
         hQ81vAhCdpVHC3nf4inVkl8Rm2WXwyidh+DP1SMwgX8YFsdYs+KUnrgZMj/tV8StelVC
         W01Wmv6IwjvF/RjkvzC3uw06oIQcrxuDyPA3o4TACdpcMg9Za0MHQ+IsHEzPiuWri5Mu
         6rP+rWzLi5XguAF7mfWYuPOmUmGf8qXwz3GmLqa8NmQHgaYql7uGoUbX4+CZ8I61MUg6
         l4bw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=0q8l+HCXjxy2RnUHQF5qmaRxe04MLXeNSY6u8rU/e0Y=;
        fh=uk2kwqc6QKhMDEnPmA35qgqUT1VdfqYy1cOAnltI3Xo=;
        b=L0Q2jbbIgiNqEg3g2B1KjkGv6OeOtgXELZqkEllhFPVlErM7BLdu2zmrVal28dkbiP
         bCsYh9KKc3E2k6A7Oim21x8+JI8alDGy1b7kCBL2RPevw3PW1pGtkg+BRK07A56otFuk
         Pwk+cPQGHLs8bwv/yDNWRMH2W8SBINNEHjg47AUdd8b4tE3rckA0pKxFN1b3pICo+KcU
         5mJVoJzylzS4j4tFsBJlTSq7uvoxJbsZahaVKoN/BJYCTYhacdpYT0S+1mcU6eXrvjtY
         Dzd1HHZYV1yi35SXFVThlgdv1DvbeK/zY90f2cWLEKpK550SG4lvSfkyuaMQUYnGOC9P
         rYiw==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chromium.org; s=google; t=1797412069; x=1798016869; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=0q8l+HCXjxy2RnUHQF5qmaRxe04MLXeNSY6u8rU/e0Y=;
        b=lVUVerEygGlebTyr8zMQO50lFpQgqmIXGYtQCfcWw0eQZpKjN8i04yRr0KK34VnxbW
         yqajPAb1YjkKFhzZPNFKrnpk8e1y7lVJhnyfPc12YgrqbfzRuqcvie3BDArq0gpB6JdV
         PdeifgB0dHoYTF35d5WQdmukQFCLR9PEg8h2w=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797412069; x=1798016869;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=0q8l+HCXjxy2RnUHQF5qmaRxe04MLXeNSY6u8rU/e0Y=;
        b=z6I968jYM3oWKXFehWyhuiEoaHYIODhGh99XUiDH9KL8uUbC0rNdy2NYnj7j4ig3TE
         pHOXA4D4AElQT9uNCcHecbmu0ttqiHxiESfcw30K0Oy6xn/RPr/1MlhMB8xp+Lrf3XMh
         G08JBl6e9953CgzYc9v8yllCHzxuS54EbLjTZL5leBe3L7ZtXl1gIPByr6kkww6BSJYh
         docdGTtLfojZrukswDmt8mB1gcSRbfs1b5TA8IsM6u06UAh4enFL3N2es/J1K5f7DfzY
         jKAKlR5LffP+tJBWPXWRgXr3AqrZTU1biEdltOjOcvPRyFfHjZOSPet7vL1kismfCVVZ
         E9WA==
X-Forwarded-Encrypted: i=1; AL+hErFvhsclz6ySlGY8iZ0JFOZmt/s2yRV+AudiLpYHxvzEsM1plE3X2IIBt+VtxaXfEm+khmnFfQGn3v22MLBtr2I6@lists.infradead.org
X-Gm-Message-State: AB4q+uFowSS6vM9EoXV0O2VuLJRBj9g6ao5K9wN0UWgpYm4G2PusMJFC
	Vw2ZmqZAh6l2w2ZDn3s9SAZxZipWi97vxXspvZDu6kcqrZvPsmZj9f93oFO0kB5svOB1YVweYYg
	yP7u2izk6NDElFiGOzqSCD4F1TK44fBn9kEv9m2yP
X-Gm-Gg: AZFdTZc3sqSa5+6KvwE8QOY1b3QBZOjdwyFOG6mOPWUQfo/XPALgP357v9zF2Plk2yp
	jO4L7uNLVfxpW5xpMaC7TanVIXXXsk4uwEpZq/pELA+jUFtStML/e6zlUHlrDEVneDtT/1k4MY+
	3f83mJ54XN++fWmpgiDrVGaiSDcutZKJwMibFtxxJUDua9JFN9usCx/JpazTq1nGVMYpfeCvsbh
	tsn18XbOUKfAXoqKzDmokxC59gDuHcV2jon9Sf3B4GQP+JozLKDj7RauX2NXEDfqX6w5kQu824a
	Pj5w6uN8NyNgm1VABaji0k9KJa+hyTKBA+8/yQn5g2vPnIlibTpN/VybPN/fVcYqPTJjCKxaFJ2
	JzdBa0u4wVsFzqUoQe44LsQYbZLAYkMfPVbl5GCLR9/SECA80m2ra2KPdY/9Rt7vx+neuFh9yC5
	m5yOmcGdfYi5VM
X-Received: by 2002:a05:690e:4193:b0:67d:c29e:944e with SMTP id
 956f58d0204a3-680a445da40mr591527d50.48.1797412069508; Wed, 16 Dec 2026
 01:07:49 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261215072415.2975393-1-wenst@chromium.org> <20261215072415.2975393-2-wenst@chromium.org>
 <CAAQKjZOwYXDZBnDju9D_kdqJEdaFfH5ARbfTuPOtL5MWvx-bSg@mail.gmail.com>
In-Reply-To: <CAAQKjZOwYXDZBnDju9D_kdqJEdaFfH5ARbfTuPOtL5MWvx-bSg@mail.gmail.com>
From: Chen-Yu Tsai <wenst@chromium.org>
Date: Wed, 16 Dec 2026 17:07:37 +0800
X-Gm-Features: Aa3M54q0eIKBDOvUiU3Da--5W26GtUy7paIfuPiaUthegwYcBFZs8qWDulUsXe4
Message-ID: <CAGXv+5EfD8Cyze3Pzqx36NtgSHyf_3=FooCSVFhDYYg-89Ti4A@mail.gmail.com>
Subject: Re: [PATCH 1/3] drm/exynos: hdmi: Convert hdmi_mode_fixup() to atomic_check
To: Inki Dae <daeinki@gmail.com>
Cc: Seung-Woo Kim <sw0312.kim@samsung.com>, Kyungmin Park <kyungmin.park@samsung.com>, 
	Krzysztof Kozlowski <krzk@kernel.org>, Peter Griffin <peter.griffin@linaro.org>, 
	Alim Akhtar <alim.akhtar@samsung.com>, Andrzej Hajda <andrzej.hajda@intel.com>, 
	David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, dri-devel@lists.freedesktop.org, 
	linux-samsung-soc@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
	linux-kernel@vger.kernel.org, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261216_010751_253610_A8A6BBCB 
X-CRM114-Status: GOOD (  35.60  )
X-Spam-Score: -3.4 (---)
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
X-Spam-Status: No, score=-17.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, Dec 16, 2026 at 4:50=E2=80=AFPM Inki Dae <daeinki@gmail.com> wrote:
>
> Hi Chen-Yu Tsai,
>
> 2026=EB=85=84 12=EC=9B=94 15=EC=9D=BC (=ED=99=94) =EC=98=A4=ED=9B=84 4:24=
, Chen-Yu Tsai <wenst@chromium.org>=EB=8B=98=EC=9D=B4 =EC=9E=91=EC=84=B1:
> >
> > hdmi_mode_fixup() currently scans all connectors looking for one whose
> > legacy connector->encoder matches the HDMI encoder, and runs on every
> > atomic commit that includes the connector.
> >
> > This causes two issues under atomic modesetting:
> > - On an initial enable from a disabled CRTC, legacy connector->encoder
> >   is still NULL during atomic check, so hdmi_mode_fixup() skips mode
> >   adjustment on the first modeset.
> > - drm_atomic_helper_check_modeset()'s mode_fixup() invokes encoder
> >   ->mode_fixup() even when neither mode_changed nor connectors_changed
> >   is set. On a subsequent non-modeset commit that includes the
> >   connector, connector->encoder now matches and hdmi_mode_fixup() can
> >   silently replace crtc_state->adjusted_mode with a fallback mode from
> >   connector->modes without triggering a modeset, leaving hardware state
> >   (such as Mixer's MXR_BIT_INTERLACE) out of sync with adjusted_mode an=
d
> >   skipping drm_atomic_add_affected_planes().
> >
> > Convert hdmi_mode_fixup() to .atomic_check(), use &hdata->connector
> > directly instead of scanning legacy connector->encoder pointers, and
> > return early when neither mode_changed nor connectors_changed is set so
> > adjusted_mode is only modified during actual modesets. Also call
> > drm_mode_set_crtcinfo() after copying a fallback mode into
> > adjusted_mode.
> >
> > This bug was identified and the fix and commit message were drafted wit=
h
> > an AI coding assistant (Antigravity / Gemini 4 Neon). Compile-tested fo=
r
> > arm64 with LLVM=3D1 W=3D1; not runtime-tested on Exynos hardware.
> >
> > Fixes: 47a7deff3606 ("drm/exynos: atomic phase 3: use atomic .set_confi=
g helper")
> > Cc: stable@vger.kernel.org
> > Signed-off-by: Chen-Yu Tsai <wenst@chromium.org>
> > ---
> >  drivers/gpu/drm/exynos/exynos_hdmi.c | 40 ++++++++++------------------
> >  1 file changed, 14 insertions(+), 26 deletions(-)
> >
> > diff --git a/drivers/gpu/drm/exynos/exynos_hdmi.c b/drivers/gpu/drm/exy=
nos/exynos_hdmi.c
> > index ad36446c6bbb..a961bf3718e3 100644
> > --- a/drivers/gpu/drm/exynos/exynos_hdmi.c
> > +++ b/drivers/gpu/drm/exynos/exynos_hdmi.c
> > @@ -993,34 +993,24 @@ static int hdmi_create_connector(struct drm_encod=
er *encoder)
> >         return ret;
> >  }
> >
> > -static bool hdmi_mode_fixup(struct drm_encoder *encoder,
> > -                           const struct drm_display_mode *mode,
> > -                           struct drm_display_mode *adjusted_mode)
> > +static int hdmi_atomic_check(struct drm_encoder *encoder,
> > +                            struct drm_crtc_state *crtc_state,
> > +                            struct drm_connector_state *conn_state)
> >  {
> > -       struct drm_device *dev =3D encoder->dev;
> > -       struct drm_connector *connector;
> > +       struct hdmi_context *hdata =3D encoder_to_hdmi(encoder);
> > +       struct drm_display_mode *adjusted_mode =3D &crtc_state->adjuste=
d_mode;
> > +       struct drm_connector *connector =3D &hdata->connector;
>
> Using the HDMI connector directly fixes the first enable, when the
> legacy connector->encoder pointer may still be NULL.
>
> >         struct drm_display_mode *m;
> > -       struct drm_connector_list_iter conn_iter;
> >         int mode_ok;
> >
> > -       drm_mode_set_crtcinfo(adjusted_mode, 0);
> > -
> > -       drm_connector_list_iter_begin(dev, &conn_iter);
> > -       drm_for_each_connector_iter(connector, &conn_iter) {
> > -               if (connector->encoder =3D=3D encoder)
> > -                       break;
> > -       }
> > -       if (connector)
> > -               drm_connector_get(connector);
> > -       drm_connector_list_iter_end(&conn_iter);
> > +       if (!crtc_state->mode_changed && !crtc_state->connectors_change=
d)
> > +               return 0;
>
> This early return preserves adjusted_mode on commits that leave the
> mode and connector configuration unchanged.
>
> >
> > -       if (!connector)
> > -               return true;
> > +       drm_mode_set_crtcinfo(adjusted_mode, 0);
> >
> >         mode_ok =3D hdmi_mode_valid(connector, adjusted_mode);
> > -
> >         if (mode_ok =3D=3D MODE_OK)
> > -               goto cleanup;
> > +               return 0;
> >
> >         /*
> >          * Find the most suitable mode and copy it to adjusted_mode.
>
> The fallback below walks connector->modes. That list is protected by
> mode_config.mutex, which the encoder atomic check need not hold.
> Connector probing can sort the list after dropping the connection
> lock. If we keep the fallback, how do we protect this walk against
> reprobe?
>
> > @@ -1032,20 +1022,18 @@ static bool hdmi_mode_fixup(struct drm_encoder =
*encoder,
> >                         DRM_INFO("desired mode doesn't exist so\n");
> >                         DRM_INFO("use the most suitable mode among mode=
s.\n");
> >
> > -                       DRM_DEV_DEBUG_KMS(dev->dev,
> > +                       DRM_DEV_DEBUG_KMS(hdata->dev,
> >                                           "Adjusted Mode: [%d]x[%d] [%d=
]Hz\n",
> >                                           m->hdisplay, m->vdisplay,
> >                                           drm_mode_vrefresh(m));
> >
> >                         drm_mode_copy(adjusted_mode, m);
> > +                       drm_mode_set_crtcinfo(adjusted_mode, 0);
>
> This updates adjusted_mode, but hdmiphy_conf_apply() still looks up
> state->mode.clock. The check can therefore pass with a fallback mode
> and fail to find a PHY configuration at enable time. Could v2 validate
> the clock the PHY will use and return -EINVAL if it is unsupported?
>
> That would also let us drop the fallback walk. If we keep it, the PHY
> and HDMI timings both need to use the selected mode.

Indeed this is what v2 (sent a few minutes before your reply) does.
The list is no longer walked, and invalid clocks are rejected in
hdmi_mode_valid(), which is now an encoder callback.

v2: https://lore.kernel.org/all/20261216084621.861491-1-wenst@chromium.org/


> >                         break;
> >                 }
> >         }
> >
> > -cleanup:
> > -       drm_connector_put(connector);
> > -
> > -       return true;
> > +       return 0;
>
> If the fallback stays, please return an error when the loop finds no
> usable mode. This return currently reports success in that case too.
>
> >  }
> >
> >  static void hdmi_reg_acr(struct hdmi_context *hdata, u32 freq)
> > @@ -1580,7 +1568,7 @@ static const struct drm_encoder_funcs exynos_hdmi=
_encoder_funcs =3D {
> >  };
> >
> >  static const struct drm_encoder_helper_funcs exynos_hdmi_encoder_helpe=
r_funcs =3D {
> > -       .mode_fixup     =3D hdmi_mode_fixup,
> > +       .atomic_check   =3D hdmi_atomic_check,
> >         .enable         =3D hdmi_enable,
> >         .disable        =3D hdmi_disable,
> >  };
> > --
> > 2.56.1.987.g2ec0ab4260-goog
> >
> >

