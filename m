Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 27048606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 21 Dec 2026 11:11:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=4La1nxpc;
	dkim=pass (2048-bit key) header.d=flipper.net header.i=@flipper.net header.a=rsa-sha256 header.s=google header.b=1TzVo4VA
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:Cc:To:Subject:Message-ID:Date:From:In-Reply-To:References:
	MIME-Version:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=Cnx5yprwUSDX2h1yXwAAFQx/wekVE60VPGeKZlrIcGE=; b=4La1nxpcKTtpk7
	Xj+IYeyecOisRn2UqAqq9uOnJ5mm4tlZ75P0AFeLZT2pkykC69ef99RMkj9u4pmqO1+zdK6IwilXD
	v7wCWDV9Gnblv/zjvIK7yoD/Lb/KUWG9xYL5nwurH4xksfPcgQ6EIeZEFIvmPUWswO9gKc23h9Gk4
	7zu1mzYYwqc0Co3lLpV04nL51cB60Q1MKUBo2tlReBRDO11B+mL4+Z66PPdiWhPZne0FlfTveTGai
	8q3dkmKjV8EA9JTQVoPwvKAi+Lp/S+PptNbC7qFtOoUu/okTCsTjtDyy2/DVGvv9LYTleBnyP9TCH
	DSOLbhIZaigeMWtPQvNA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfbIQ-00000007o6O-0YdQ;
	Mon, 21 Dec 2026 11:11:14 +0000
Received: from mail-ej1-x629.google.com ([2a00:1450:4864:20::629])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfbIM-00000007o58-2gqY
	for linux-arm-kernel@lists.infradead.org;
	Mon, 21 Dec 2026 11:11:12 +0000
Received: by mail-ej1-x629.google.com with SMTP id a640c23a62f3a-c59a1620ef2so271706366b.1
        for <linux-arm-kernel@lists.infradead.org>; Mon, 21 Dec 2026 03:11:09 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797851468; cv=none;
        d=google.com; s=arc-20260327;
        b=EBIl3So/loAoXb8USJ2i1b65iPut+t+YeElRNvvftVhdUAuZLL66weRnDJYAJztRrx
         ngfmYgoW2qBal1GLP09qvLK3cW6KDSQ2Ui1fP9QYZ8lTgaUEXBbl6mA06TdPrlv7ds2J
         Y7xlsVUuA5uDeLKNKPPYtU21Wg0NdmsOZwof0KT03vS4My1Gp/HdhN5ulAc4hv0x7PbL
         3m1x207q93OJ7mWEiqhQoMHje/j6caukfYVChWvx4unyWmKMBgUg5mmzdk6wnKNhliKm
         xJeR4a5GijyyZlRcPsi/q1zPsCxIhXp6h4BDNv6gBW3lVj/TEJp9jYGv5ZQFiNn0lJZy
         4rrw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=Cnx5yprwUSDX2h1yXwAAFQx/wekVE60VPGeKZlrIcGE=;
        fh=PGOShtHf78Gx+l0qL3aHY3WkwEAG4vKNPD+F9RVkDOM=;
        b=QljUedOUVw30NcU1g3Bqidugw1LdQl7YSJmpJbD5vsqGMauyAU0K83DkdumPMAzoYF
         1P2kUuIGtI85rSKEdyPkkGeuggc5j99pnpRl0cXDy94r+U8aBTGDBNaFW4u/IEzTL+Dr
         WD6yrVrdp0i9nf3UT5mB0/vwEujRdxlLAOwVPXOEvxaTBVHctD76tSGujFpJjDBA3VF7
         WsHepREUbtgTf2vQh7ZDWgVsjiPqoF4IbV9WNVfvXqXT2xh04z/aP8WJSl2qxgh4/cnw
         KGYNRAQSu4a4XLmmx/ImMQ/Vx5y84bZwS7F79GddDGPWPOvjznzmDLn2G4CkKDaR1wqa
         7jRg==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=flipper.net; s=google; t=1797851468; x=1798456268; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Cnx5yprwUSDX2h1yXwAAFQx/wekVE60VPGeKZlrIcGE=;
        b=1TzVo4VAkgK+O2rzCNPVO6xiYK15sr7u1P7um6qYhfxcUHFyJYAeGR1VXP8NPqe3Pq
         t4AT0dnPTvhWjo9vZoY17WLFXEFVvBVyF+Eyr7XB+OFqzUy3UQLpK+LmtxXH8AvYc0oc
         BOZVxBMrRz+HsOXiCu+E7/4rbNmVZBr86l7vzaklmBjNpeHhNp8M5gVjCXZUJL/h6SOg
         lfxFOTtwTDoF3W+1aL6GS27dRu8ppIecK2EOfKYW5fPpLCQn/FUOZho9LovOo4S10yK/
         alB/LvrwmCoPnPx0QsvkIcGgRBR1fjo0XkubYbRB7v5/gP9BVHQerOAshSVFErsU5vst
         wl3A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797851468; x=1798456268;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Cnx5yprwUSDX2h1yXwAAFQx/wekVE60VPGeKZlrIcGE=;
        b=ouJehn0FpgHTn0eHCipwgrjnDP1ynSR94CPGtP80kuqC8hF5lRI/t9GNUEDdazG1e2
         3v7qYpXqDRj7we9G6hm9ETCX/qjBBPSvEk61UI113/fJf5v3kSjJtdDqxFW0JiID7CqA
         pbNUiKs/17+IQSKO2Ml1JRQ6UPVVhpoHTXohrpMNAQD50YsZHrsBSRx8xASkFVHdf4Gd
         vA+96pqB6819FkvRhO3fRbbB7wCdtLR3EJPueFGWh5DbNKsEUTQmBnuyqiSff24C0PvL
         9U95hKvVbpVRIoHV+khHd0LFzbRlfHEM1vr59rc3jG6crUNThamBk/j8+kxjp+0jLkHn
         HShQ==
X-Forwarded-Encrypted: i=1; AL+hErHmxIXwf2YytKlsfAwoMW/THjMqqHZzLXtOdRxlz0mxJQ2UH1gpIiFmpoRmRjr+oC41/YxNeGt3poVUJYppHc5Q@lists.infradead.org
X-Gm-Message-State: AB4q+uFRmW26vmqYrD5J4O7s03Ffgm65wdJT8WTlWKAFL5IMyT1DhjW3
	rLq+q43AAY3tBtuGFKL5CROt1uWFTCTz5Mum6SAms+D9EbW+eYIqFYilbWm3Ktby5HdgCdUjvxv
	pQ4k7x0CCAH/oFcv7WyqLsjGL6YxFnAmbS5u3AZdVLw==
X-Gm-Gg: AZFdTZcPerQbwCSP+HT58jlaOgnKiRYnFu82iOBpMDiImSU/PLvaSaL1a6yNQlD54Ip
	3JtZslCs1nwAGEfn6q0jR1X8CW6ZQY8VocLGg7TuVtOGXXSW5bhEg9YZZjc31lCo85tZQHObAPG
	VUfr/fDHHFFxRX2Pyb/O5hAeBbMhRgLQZDYv3AprcJFm6L9gcu+EJvpm8eCBjrzWrKDIwnyF+l5
	baAmb4jU2MMfd4P9qU+XzV+SfQzgCQ+U7hw2hNowGvu4jTrz627e9zuk449qIvg4cn72GMGEBOJ
	6iLglgnKbPg9uC2iov5dMdwqre2kJwW/gq6rSiXWAQDbdtiMQp84TinXGTCpZa7TUl2MKrxZ36o
	zEJa2m01ChmRLhRGihmYfMuYojqmwBfamUUITUEPmJVA7VMe07rm3iGgcOdyH3h9Zn/5fwbsWpB
	SqYIqut6mTY6S8
X-Received: by 2002:a17:907:2d23:b0:c46:8063:220c with SMTP id
 a640c23a62f3a-c599c684babmr378661266b.11.1797851468133; Mon, 21 Dec 2026
 03:11:08 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261219-vop2-check-dclk-v2-0-9b60655e3cd6@rock-chips.com>
 <20261219-vop2-check-dclk-v2-1-9b60655e3cd6@rock-chips.com>
 <CAKTNdwF2homhdaYdq85713LKsj2aDy0GyOp+61p2rj0UR_xkSg@mail.gmail.com> <47583e7a-1f62-4dd0-9b5c-987d510ef45a@rock-chips.com>
In-Reply-To: <47583e7a-1f62-4dd0-9b5c-987d510ef45a@rock-chips.com>
From: Alexey Charkov <alchark@flipper.net>
Date: Mon, 21 Dec 2026 15:10:59 +0400
X-Gm-Features: Aa3M54rVfkq2oASlsvVRIL7f7EMjE2kfxU0zVrZTcQ6xO0sEc3AR1A8SA11Z7CY
Message-ID: <CAKTNdwHCM+xQ885XHnayRF1hm=J79migUtbrAb_PEVNFuKncDA@mail.gmail.com>
Subject: Re: [PATCH v2 1/3] drm/rockchip: vop2: Add get_dclk_rate callback
To: Chaoyi Chen <chaoyi.chen@rock-chips.com>
Cc: Chaoyi Chen <kernel@airkyi.com>, Sandy Huang <hjc@rock-chips.com>, 
	=?UTF-8?Q?Heiko_St=C3=BCbner?= <heiko@sntech.de>, Andy Yan <andyshrk@163.com>, 
	Damon Ding <damon.ding@rock-chips.com>, 
	Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, Maxime Ripard <mripard@kernel.org>, 
	Thomas Zimmermann <tzimmermann@suse.de>, David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
	dri-devel@lists.freedesktop.org, linux-rockchip@lists.infradead.org, 
	linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261221_031110_748270_A0DFECC3 
X-CRM114-Status: GOOD (  25.99  )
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
X-Spam-Status: No, score=-17.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Sun, Dec 20, 2026 at 11:41=E2=80=AFAM Chaoyi Chen <chaoyi.chen@rock-chip=
s.com> wrote:
>
> Hi Alexy,
>
> On 12/20/2026 12:27 PM, Alexey Charkov wrote:
> > Hi Chaoyi,
> >
> > On Sat, Dec 19, 2026 at 11:33=E2=80=AFAM Chaoyi Chen <kernel@airkyi.com=
> wrote:
> >>
> >> From: Chaoyi Chen <chaoyi.chen@rock-chips.com>
> >>
> >> Add a get_dclk_rate() operation so each VOP2 variant can calculate
> >> its dclk rate separately from setup_intf_mux().
> >>
> >> Signed-off-by: Chaoyi Chen <chaoyi.chen@rock-chips.com>
> >> ---
> >>  drivers/gpu/drm/rockchip/rockchip_drm_vop2.h |  2 ++
> >>  drivers/gpu/drm/rockchip/rockchip_vop2_reg.c | 44 +++++++++++++++++++=
+++++----
> >>  2 files changed, 41 insertions(+), 5 deletions(-)
> >>
> >> diff --git a/drivers/gpu/drm/rockchip/rockchip_drm_vop2.h b/drivers/gp=
u/drm/rockchip/rockchip_drm_vop2.h
> >> index 1c2d7d97a6c2..a2909896ab28 100644
> >> --- a/drivers/gpu/drm/rockchip/rockchip_drm_vop2.h
> >> +++ b/drivers/gpu/drm/rockchip/rockchip_drm_vop2.h
> >> @@ -270,6 +270,8 @@ struct vop2_video_port {
> >>   * implement the proper behaviour of different variants.
> >>   */
> >>  struct vop2_ops {
> >> +       unsigned long (*get_dclk_rate)(struct vop2_video_port *vp, int=
 ep_id,
> >> +                                      struct drm_crtc_state *crtc_sta=
te);
> >>         unsigned long (*setup_intf_mux)(struct vop2_video_port *vp, in=
t ep_id, u32 polflags);
> >>         void (*setup_bg_dly)(struct vop2_video_port *vp);
> >>         void (*setup_overlay)(struct vop2_video_port *vp);
> >> diff --git a/drivers/gpu/drm/rockchip/rockchip_vop2_reg.c b/drivers/gp=
u/drm/rockchip/rockchip_vop2_reg.c
> >> index c44648e1bc0d..d17bfa54b516 100644
> >> --- a/drivers/gpu/drm/rockchip/rockchip_vop2_reg.c
> >> +++ b/drivers/gpu/drm/rockchip/rockchip_vop2_reg.c
> >> @@ -1564,13 +1564,13 @@ static unsigned long rk3588_calc_dclk(unsigned=
 long child_clk, unsigned long max
> >>   * DSI: mipi_pixclk <=3D dclk_out <=3D dclk_core
> >>   */
> >>  static unsigned long rk3588_calc_cru_cfg(struct vop2_video_port *vp, =
int id,
> >> +                                        struct drm_crtc_state *crtc_s=
tate,
> >>                                          int *dclk_core_div, int *dclk=
_out_div,
> >>                                          int *if_pixclk_div, int *if_d=
clk_div)
> >>  {
> >>         struct vop2 *vop2 =3D vp->vop2;
> >> -       struct drm_crtc *crtc =3D &vp->crtc;
> >> -       struct drm_display_mode *adjusted_mode =3D &crtc->state->adjus=
ted_mode;
> >> -       struct rockchip_crtc_state *vcstate =3D to_rockchip_crtc_state=
(crtc->state);
> >> +       struct drm_display_mode *adjusted_mode =3D &crtc_state->adjust=
ed_mode;
> >> +       struct rockchip_crtc_state *vcstate =3D to_rockchip_crtc_state=
(crtc_state);
> >>         int output_mode =3D vcstate->output_mode;
> >>         unsigned long v_pixclk =3D adjusted_mode->crtc_clock * 1000LL;=
 /* video timing pixclk */
> >>         unsigned long dclk_core_rate =3D v_pixclk >> 2;
> >> @@ -1692,8 +1692,8 @@ static unsigned long rk3588_set_intf_mux(struct =
vop2_video_port *vp, int id, u32
> >>         unsigned long clock;
> >>         u32 die, dip, div, vp_clk_div, val;
> >>
> >> -       clock =3D rk3588_calc_cru_cfg(vp, id, &dclk_core_div, &dclk_ou=
t_div,
> >> -                                   &if_pixclk_div, &if_dclk_div);
> >> +       clock =3D rk3588_calc_cru_cfg(vp, id, vp->crtc.state, &dclk_co=
re_div,
> >> +                                   &dclk_out_div, &if_pixclk_div, &if=
_dclk_div);
> >>         if (!clock)
> >>                 return 0;
> >>
> >> @@ -2483,19 +2483,53 @@ static void rk3576_vop2_setup_bg_dly(struct vo=
p2_video_port *vp)
> >>         vop2_vp_write(vp, RK3568_VP_PRE_SCAN_HTIMING, pre_scan_dly);
> >>  }
> >>
> >> +static unsigned long rk3568_get_dclk_rate(struct vop2_video_port *vp,=
 int ep_id,
> >> +                                         struct drm_crtc_state *crtc_=
state)
> >> +{
> >> +       return crtc_state->adjusted_mode.crtc_clock * 1000LL;
> >> +}
> >> +
> >> +static unsigned long rk3576_get_dclk_rate(struct vop2_video_port *vp,=
 int ep_id,
> >> +                                         struct drm_crtc_state *crtc_=
state)
> >> +{
> >> +       struct drm_display_mode *adjusted_mode =3D &crtc_state->adjust=
ed_mode;
> >> +       struct rockchip_crtc_state *vcstate =3D to_rockchip_crtc_state=
(crtc_state);
> >> +       int dclk_div;
> >> +
> >> +       if (vcstate->output_mode =3D=3D ROCKCHIP_OUT_MODE_YUV420 ||
> >> +           adjusted_mode->crtc_clock > 600000)
> >> +               dclk_div =3D 2;
> >> +       else
> >> +               dclk_div =3D 1;
> >
> > This looks like a behavior change on RK3576 - should it be a separate
> > patch, so that this one can stay as a pure refactor?
> >
>
> Oh really? I just copy these code from rk3576_set_intf_mux(), could you
> please point out where the difference is?

Sorry, my bad, it's purely additive, so no behavior difference in the
existing function. It might be worth reusing the new helper in
rk3576_set_intf_mux though, to ensure that the two identical checks
don't drift apart.

Best regards,
Alexey

