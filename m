Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DD856606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Sun, 20 Dec 2026 04:28:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=OjIWj7YE;
	dkim=pass (2048-bit key) header.d=flipper.net header.i=@flipper.net header.a=rsa-sha256 header.s=google header.b=R8fD7zS0
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:Cc:To:Subject:Message-ID:Date:From:In-Reply-To:References:
	MIME-Version:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=R3gWw7q3ZMCMZZhgaUO3w+4GMqkXFehO6DrhQp7N3c0=; b=OjIWj7YE/wZiyO
	c9YS1MwyVlucL9vC8KamKU+wRE7Ghfm1yBIZqRloDHRtDONY/9IIkvcM+5/mIxZXk+Gb8igwIqwp6
	z7L8AHRj9eL4TUyg6/Lq5V5JsBS3IfpT1RV599BepGJnN5xh8Ocodx6J30XFzdw4PI1ey9/0LtKZ1
	am7MUgxoKWw3yAJEmPcxy2u78RRVR8cAXZ33b1C3a4j5kDwQ97n+OONp1nZE8NhxVNf/ciklETG5r
	mD8Hc8xvqzXZmN/jrM0bqzb8Z/j4SY3ti8Xx1mjU4EWOv44hPakY2lP9skwDUa0ewNCXjgszXUhMb
	OE49+rmGLuddWSy1Vwug==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xf8WV-00000005hH4-0Ntr;
	Sun, 20 Dec 2026 04:27:51 +0000
Received: from mail-ej1-x62d.google.com ([2a00:1450:4864:20::62d])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xf8WS-00000005hG8-08sf
	for linux-arm-kernel@lists.infradead.org;
	Sun, 20 Dec 2026 04:27:50 +0000
Received: by mail-ej1-x62d.google.com with SMTP id a640c23a62f3a-c5690bc00e9so551485966b.3
        for <linux-arm-kernel@lists.infradead.org>; Sat, 19 Dec 2026 20:27:46 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797740865; cv=none;
        d=google.com; s=arc-20260327;
        b=jeb+zQZXIvqr1a2/vNZYF7mVAJTYPHlDQxOWvjGcFtfdPA/GN3etRMt+jsTnHdlCQ6
         lkWtgY5rv0vvIqXQAHb4dHm9jpzw1uRHS5SohqFmLRk3pdd1Cl2xOgfS69ylGVOlLApe
         E7glQ9h0y2UFPa8LfKKdqwB9WyxMpSgKiZo9VVfi1hARsSfOOkGCSTtQU9C6dm0+46+C
         wzNOUYGZihKjRLZ2LkOIsDo1PKyXzsc0PV3GQ0Zi0Zoef0HKxSIqVNTecCTXamjergie
         pOoi7PblpkdOZ8WdGEo7iXcJeiJjJmou9D2hUE7dSyKgoBINm1fLI5wAHGbXio7L6Ju9
         gOtg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=R3gWw7q3ZMCMZZhgaUO3w+4GMqkXFehO6DrhQp7N3c0=;
        fh=d7sTjahm8AtGjN0Vi0lPyW2kdSBcbuY0pqi9xU1gWiA=;
        b=P50smdZOe57t3K5hpExq/s0v+gKQH818XuBm0tnCTgEkTsiJAuWX0mbIrmJ0qwSEsm
         uofLGwJa2iVVD0EF6Eg5lyQ15UhYB9/5uDAEFV5RbPE+8VVCLK4P/YV7ToqnxwdvKQpi
         B2SP8xO15AudXVMekfWWEmcRF8ZQB5E2LSRtwZmajxOKCyaiFNOqS8mxc1GLyH1dWp5L
         IK0kcs6V+lYvDL5UFtqFkNMVtNwVJg1HIJdOrbfbABXWL6fUMoqRs4NO9BTDlLPmlleV
         jjPw4sBEA2DwZNoMCpHPrgeGbdoJ0Jocoi8aDjAqhv+Gk17/xQtI/46ExyLeeuVNn8/E
         hFyw==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=flipper.net; s=google; t=1797740865; x=1798345665; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=R3gWw7q3ZMCMZZhgaUO3w+4GMqkXFehO6DrhQp7N3c0=;
        b=R8fD7zS0sj7QnO3Cp5bNIz9A9FifTecbhCizy6zKb+MwVKmfVksxy4efWw8VChBrga
         wXaz7ytmu033czOw4Flxb+kqli5Csp5nLjEilFkkjOr7kGbgxpNoakueRBuO9dE7fXue
         WSMj2pDyx6x+RimcR6cvKZI8GoqPXVLS4untmJdivEeYNyjEZy8qDpcwCy1wyhWh62wT
         kXmQiZ1BG4DGQ+0ZFtiv4hW7N+0zgsyZNY5jstt8Zb4poeFsK62IsRWTvTQxkTdn+MSz
         7HHnYJD54p464ShH/PQWYctyXQiXPupIkYK7TRpvOHsuL00oIk/8SYowu+NIri75afFA
         HQwg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797740865; x=1798345665;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=R3gWw7q3ZMCMZZhgaUO3w+4GMqkXFehO6DrhQp7N3c0=;
        b=XgjXcNwd2C36QZOpCr+wexc3/fsnYQ26/Qb5cJ7cEfbnIcXKHi24/qrOhPKDajGEqo
         06nEDyO2+848EiaFV6uwAOiyPn5rmHyVUNV4EMVlGci8i8RA1ngwdlHalmH5tCM0cAn5
         818cBq/wIajh3IpYfDH2d/DeBUEAmRL+rkYmMLXRLEYP+aDr6eiU5kttla6Am1yqfhQa
         vw+sMiCtSw1t/HNqa3bD3Uv1j+HQm0qSrbUtUQJfLJ0dj5cqWdeAH37isKp+DcRwn6dD
         w+yNyB2lDEhXyS7cy4NAxu3mLb4eeFSs9aj2q5vtJaji0SYApdvEywlaMcXsuJ2jSoNw
         UCMg==
X-Forwarded-Encrypted: i=1; AL+hErE2k/cHhWEGWp05tTUWecwDoZuWMCnkFogAwCVVbkKaR/+e6tloCdIXmyPI4+EjHYRWbwnpH5mV9H0gMSjgkyUt@lists.infradead.org
X-Gm-Message-State: AB4q+uFjIwOlXOWVi1d2NM1wGo3a2PTRKw2zi82T90eY/SIhDBTJSFW3
	J2z7WOpWQ13DBddxfPrM+kLfQ/dfsvSCyF5MZM3yF6dAos+9Apr9UsteRkeQtW3SlkXyDk7TDiL
	HEZL15jvwmXq0cJAvVCEfWYr+U+rT7LZtVgQmVaJiTQ==
X-Gm-Gg: AZFdTZdg22Z7io7nsFzsZKkDx7Y2KYmaIZotl/x+1U3nZlRqxMXpfWVDEGiSAHy/GgL
	nxQPWpzGRGAW7hZQtEi3SJtsdOU6Et2RxbQusSjIgNhFxyelRYZJ6P0jsphGDAI19ghjVEkW3Kk
	q85BKQNyEi6qREGmrcR8GKr45kV3JkYE+h4ZAMgH8vjLQSPztbA8ca/fiRJGn/JgzpM3sRzTQtS
	HrBCX74faXcG92fuYfOt8S9aowmAz3NCNFxUH0idNNnUJ2GySfvCWQQhgkfKQm/LvTq+Wr2hhdH
	U+S+qzd57IPmYZcy8ZfoHXhZMgNfNRFIHN1x1n5Yaz/dQDnTmB8hNgMqNA2CtuKGamaCMIjt/xM
	RKXnONOd5qz8eINljsDweaeTevAP+CbqWhweq6yHU8K9oTOXS28UAy52PQbFufQsPc0yO8LROQH
	enQE9IaBkOFhIy
X-Received: by 2002:a17:907:3d88:b0:c55:f4e3:8485 with SMTP id
 a640c23a62f3a-c599c6d9aa5mr145210066b.24.1797740865150; Sat, 19 Dec 2026
 20:27:45 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261219-vop2-check-dclk-v2-0-9b60655e3cd6@rock-chips.com> <20261219-vop2-check-dclk-v2-1-9b60655e3cd6@rock-chips.com>
In-Reply-To: <20261219-vop2-check-dclk-v2-1-9b60655e3cd6@rock-chips.com>
From: Alexey Charkov <alchark@flipper.net>
Date: Sun, 20 Dec 2026 08:27:34 +0400
X-Gm-Features: Aa3M54o7ppAPojOfurmZG_gv1W74jKcpKS8wTWXrTyTq8jdvkZx_ZdUF_Eze3TI
Message-ID: <CAKTNdwF2homhdaYdq85713LKsj2aDy0GyOp+61p2rj0UR_xkSg@mail.gmail.com>
Subject: Re: [PATCH v2 1/3] drm/rockchip: vop2: Add get_dclk_rate callback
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
X-CRM114-CacheID: sfid-20261219_202748_115252_7379C66C 
X-CRM114-Status: GOOD (  21.19  )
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

On Sat, Dec 19, 2026 at 11:33=E2=80=AFAM Chaoyi Chen <kernel@airkyi.com> wr=
ote:
>
> From: Chaoyi Chen <chaoyi.chen@rock-chips.com>
>
> Add a get_dclk_rate() operation so each VOP2 variant can calculate
> its dclk rate separately from setup_intf_mux().
>
> Signed-off-by: Chaoyi Chen <chaoyi.chen@rock-chips.com>
> ---
>  drivers/gpu/drm/rockchip/rockchip_drm_vop2.h |  2 ++
>  drivers/gpu/drm/rockchip/rockchip_vop2_reg.c | 44 ++++++++++++++++++++++=
++----
>  2 files changed, 41 insertions(+), 5 deletions(-)
>
> diff --git a/drivers/gpu/drm/rockchip/rockchip_drm_vop2.h b/drivers/gpu/d=
rm/rockchip/rockchip_drm_vop2.h
> index 1c2d7d97a6c2..a2909896ab28 100644
> --- a/drivers/gpu/drm/rockchip/rockchip_drm_vop2.h
> +++ b/drivers/gpu/drm/rockchip/rockchip_drm_vop2.h
> @@ -270,6 +270,8 @@ struct vop2_video_port {
>   * implement the proper behaviour of different variants.
>   */
>  struct vop2_ops {
> +       unsigned long (*get_dclk_rate)(struct vop2_video_port *vp, int ep=
_id,
> +                                      struct drm_crtc_state *crtc_state)=
;
>         unsigned long (*setup_intf_mux)(struct vop2_video_port *vp, int e=
p_id, u32 polflags);
>         void (*setup_bg_dly)(struct vop2_video_port *vp);
>         void (*setup_overlay)(struct vop2_video_port *vp);
> diff --git a/drivers/gpu/drm/rockchip/rockchip_vop2_reg.c b/drivers/gpu/d=
rm/rockchip/rockchip_vop2_reg.c
> index c44648e1bc0d..d17bfa54b516 100644
> --- a/drivers/gpu/drm/rockchip/rockchip_vop2_reg.c
> +++ b/drivers/gpu/drm/rockchip/rockchip_vop2_reg.c
> @@ -1564,13 +1564,13 @@ static unsigned long rk3588_calc_dclk(unsigned lo=
ng child_clk, unsigned long max
>   * DSI: mipi_pixclk <=3D dclk_out <=3D dclk_core
>   */
>  static unsigned long rk3588_calc_cru_cfg(struct vop2_video_port *vp, int=
 id,
> +                                        struct drm_crtc_state *crtc_stat=
e,
>                                          int *dclk_core_div, int *dclk_ou=
t_div,
>                                          int *if_pixclk_div, int *if_dclk=
_div)
>  {
>         struct vop2 *vop2 =3D vp->vop2;
> -       struct drm_crtc *crtc =3D &vp->crtc;
> -       struct drm_display_mode *adjusted_mode =3D &crtc->state->adjusted=
_mode;
> -       struct rockchip_crtc_state *vcstate =3D to_rockchip_crtc_state(cr=
tc->state);
> +       struct drm_display_mode *adjusted_mode =3D &crtc_state->adjusted_=
mode;
> +       struct rockchip_crtc_state *vcstate =3D to_rockchip_crtc_state(cr=
tc_state);
>         int output_mode =3D vcstate->output_mode;
>         unsigned long v_pixclk =3D adjusted_mode->crtc_clock * 1000LL; /*=
 video timing pixclk */
>         unsigned long dclk_core_rate =3D v_pixclk >> 2;
> @@ -1692,8 +1692,8 @@ static unsigned long rk3588_set_intf_mux(struct vop=
2_video_port *vp, int id, u32
>         unsigned long clock;
>         u32 die, dip, div, vp_clk_div, val;
>
> -       clock =3D rk3588_calc_cru_cfg(vp, id, &dclk_core_div, &dclk_out_d=
iv,
> -                                   &if_pixclk_div, &if_dclk_div);
> +       clock =3D rk3588_calc_cru_cfg(vp, id, vp->crtc.state, &dclk_core_=
div,
> +                                   &dclk_out_div, &if_pixclk_div, &if_dc=
lk_div);
>         if (!clock)
>                 return 0;
>
> @@ -2483,19 +2483,53 @@ static void rk3576_vop2_setup_bg_dly(struct vop2_=
video_port *vp)
>         vop2_vp_write(vp, RK3568_VP_PRE_SCAN_HTIMING, pre_scan_dly);
>  }
>
> +static unsigned long rk3568_get_dclk_rate(struct vop2_video_port *vp, in=
t ep_id,
> +                                         struct drm_crtc_state *crtc_sta=
te)
> +{
> +       return crtc_state->adjusted_mode.crtc_clock * 1000LL;
> +}
> +
> +static unsigned long rk3576_get_dclk_rate(struct vop2_video_port *vp, in=
t ep_id,
> +                                         struct drm_crtc_state *crtc_sta=
te)
> +{
> +       struct drm_display_mode *adjusted_mode =3D &crtc_state->adjusted_=
mode;
> +       struct rockchip_crtc_state *vcstate =3D to_rockchip_crtc_state(cr=
tc_state);
> +       int dclk_div;
> +
> +       if (vcstate->output_mode =3D=3D ROCKCHIP_OUT_MODE_YUV420 ||
> +           adjusted_mode->crtc_clock > 600000)
> +               dclk_div =3D 2;
> +       else
> +               dclk_div =3D 1;

This looks like a behavior change on RK3576 - should it be a separate
patch, so that this one can stay as a pure refactor?

> +       return adjusted_mode->crtc_clock / dclk_div * 1000LL;
> +}
> +
> +static unsigned long rk3588_get_dclk_rate(struct vop2_video_port *vp, in=
t ep_id,
> +                                         struct drm_crtc_state *crtc_sta=
te)
> +{
> +       int dclk_core_div, dclk_out_div, if_pixclk_div, if_dclk_div;
> +
> +       return rk3588_calc_cru_cfg(vp, ep_id, crtc_state, &dclk_core_div,
> +                                  &dclk_out_div, &if_pixclk_div, &if_dcl=
k_div);
> +}
> +

Best regards,
Alexey

