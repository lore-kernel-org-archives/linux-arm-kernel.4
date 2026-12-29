Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 30E7A606A335
	for <linux-arm-kernel@archiver.kernel.org>; Tue, 29 Dec 2026 09:54:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=DV8cSdoG;
	dkim=pass (2048-bit key) header.d=flipper.net header.i=@flipper.net header.a=rsa-sha256 header.s=google header.b=8wH4Ulx5
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:Cc:To:Subject:Message-ID:Date:From:In-Reply-To:References:
	MIME-Version:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=Sz0wAG5v+q2qoAZB8717D2qU1kyBCFGj5dBGBXnPKFw=; b=DV8cSdoGrG+3SW
	qqf/qgNu4x9ruz6wYHsWz/nbzp6+7Qy50Pov0lO5IPFcOqKQ+rnniPvSqIZPXKdzdlz2igMGRQsxm
	pUnSwJjnnIJx5NkA263/PLJztfVG9+kdaI6lJL3yXQwDzXTj7X9DZMOJvR+1UgFqxSXsD3CtnOQw/
	2MAKMrPCw7UUryQRMhGLBKXiNZHppKZYoYmS0cuXrU4rMx7NUILctpIXqMzEFu9FdmVdANtgWOIEi
	fnyr3eQ9xVVFGjDVFAXc8XC6BrJ9AXfrThB3JOO5k4dW5AQhdUds8pc0sm+pptHi0Cn86YsuY61E2
	L6vHSMecbh5Sg6RmDlAw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiTuM-00000003lr1-2za7;
	Tue, 29 Dec 2026 09:54:18 +0000
Received: from mail-ej1-x62a.google.com ([2a00:1450:4864:20::62a])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiTuJ-00000003lpA-06RK
	for linux-arm-kernel@lists.infradead.org;
	Tue, 29 Dec 2026 09:54:17 +0000
Received: by mail-ej1-x62a.google.com with SMTP id a640c23a62f3a-c525b413cceso996561266b.1
        for <linux-arm-kernel@lists.infradead.org>; Tue, 29 Dec 2026 01:54:14 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798538053; cv=none;
        d=google.com; s=arc-20260327;
        b=YWgKYNWR/4PVElk2lx5rZNOcwAij+1yBp/cZEFlVighHalPczq1WGmM/72hDTiwRi7
         +yDsqgSC/18aVrFDulTqJ0D7Q2zqMHtjCMcbHVTVgeP2TeDn7b3t9j54/0LPS2crcVh2
         ahQ1MZHvzLxFoPEEPnkAVFO5RaPFKsG2khsotzHOYbWP4kIqigbfG2QukXf+eVDP/oVN
         JBQ7nrOD2g+ikLnAV5Xs/U392EJ/PKrtJMWX32Dt5bccL2zSj+FXNnAGyppKHqXA2UH0
         tsThDuQz3tDnjZyAYp5NX03Qtzk+FU4DjjOL6/ee7JeI0eCqHewEBzdipAXh8x31AyFO
         /8hg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=Sz0wAG5v+q2qoAZB8717D2qU1kyBCFGj5dBGBXnPKFw=;
        fh=2EqWUWsYRQNuL9Az/YD1n7hyd8Lr0SslmoXLCKEhmR8=;
        b=eJ2mHp40gyrtN/+3lmGdOeU2nFzsXVWlY9S+B4095CYSGYZOai579MnXyNL+TrS/ac
         b/01aSjF017I98EBxPp6SkHAtvj6c3ps4LbdAM+dyxYKWT3q5zpjRPmKumhsZEzlaNeW
         7OcoQJfZIuwRSNKG4RUKNcSA9XBNIUExHFL8O/6aXdR3Uws3igKJavCUV/500nuHW7em
         bpRjwFZk+wqu+UXKNGmldmIH0CqT+6g3RttmJCWrjp6XR3N5s000+gr4p+2eRw7IKgnc
         UyU9y+Ao9GO7TOrLNWbOZvWq1XrP1+4GSU5C46xGq3d1wcGVfPv7dsx46hdFOGfBtgl3
         AVbw==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=flipper.net; s=google; t=1798538053; x=1799142853; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Sz0wAG5v+q2qoAZB8717D2qU1kyBCFGj5dBGBXnPKFw=;
        b=8wH4Ulx5j4og7jq0rWuGkdjBuzazuigeaXsP6CablH/AyNzPfR/Vk2R6GpAL4Y4wGG
         VW5dushj/iJal0gQhy7dueWCUBQDxbIqHaMcyxD2uNYjyT5/lqMU0/xfi55uG7UQflRi
         HwB/R6qraAyF5IQ/901amRhOHVc5/Wi9E15yxgZhHKO30kVMqJheWUKzQPB4y/Q/94UW
         Ny9yHe26DBPb6rqZ/PYVQfkEkiKV0ihcUQRAv04lvM0HYGLMkIES8lVKnRfdCME8WlDN
         yzq4MhmP3182Wx+XhnKH+aQ1ncPewtbxwFg3pubTqssGwTLR+rMlpC/7uRZEPSoLcz/P
         PmJw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798538053; x=1799142853;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Sz0wAG5v+q2qoAZB8717D2qU1kyBCFGj5dBGBXnPKFw=;
        b=nVqBE5g2h0zsbMYWW1Z7z5N+DvY20YFYokZNH/lsXAhiJS/bIwXfhLb+iyj5BAZGeS
         qKXZRiTnvQAIQ42krr4uDAyaKN755yG5JetXZ0TQEdJksG8x1O9d5W/xAYzH3C32UF2R
         Hg16F53pm1vVelYW0eZL4IVj/6gesTQLO+hmSIn36wvkAeprS0RozE3GW7WaMVUIh3xy
         0JSFxUGBtAwZcQH2zwF8B+bFAewGPe2nhafMR3llC319wxPyWqnX3cd63yhkfAEQpvSS
         +olwvh87qttDyF3qeZx1s6nMbCh99qHl6/X52d2+F3IiyhRBJ72vxyxW9bPNbW/CFSi3
         noAA==
X-Forwarded-Encrypted: i=1; AL+hErH0vmP17ov7rGeQ0GYwD/umXivJ7pHZttxkoxKgyQckSPqkZfwupNpMrSHP/7eC/k51UnQ8taObXeqgXUUyKIX2@lists.infradead.org
X-Gm-Message-State: AB4q+uFzVZ6H+bB3dBsmcY/c6iqP+7TkWfbJuQPIKdR2AZ5JFE/boNx1
	m5R+qzl0xftjNn0IwYqXeyGK33Bq1y7aY3Sg78M8UYaBfP/9mCYRfvgmZsqgyVMOUZHkx+H24M7
	s3FNsr+6YTONmI7FA40CHSYK0xkmuLBdAcQej/djVeg==
X-Gm-Gg: AZFdTZc6miFoJ4nXJOqn3a4ZHxpGR49llNaheCgB5oiCwQrqL3/GRbmyd7QMrvS00j0
	bhyxceLxjuZlevg52pExO+kbZjb1WXAofMaAMWxzUBbu2rO/qc6tTwo84/ICnPnKxPwqTdd9Fqs
	JB1dstD/LIXepHxR4a/Gp7et0wMSH1OFjM31vgGstWYQJGMrlgJOPvebQXSBqq3WSZ1YcoMLTED
	VkxzkaW1Sw1yh66Wsl7/yReDCLC9sKSuIc5xKZm4yk1GVsc9scbrs8737O3EhQl4x1y4mIZK/dU
	HoxdkwsR9l7muFSwxI3JaoW2Q1j1iHjtqIIzK6uzR6XCtECH6Q2XO9mwwFe5/VttIbj6fY3UC/K
	oxAN5eDwrHTUQau7yZg54hbXqf464gKre1/tY3JE8EGZg7RwVXEGJEG4xZKV7YrBZKihqp/KdtE
	noy0lKG7b+y10YHOS6mJa7OU0s6b4jM0zoYpJk
X-Received: by 2002:a17:907:1611:b0:c56:cc8e:ea51 with SMTP id
 a640c23a62f3a-c59ea5d8a99mr1204203366b.6.1798538052684; Tue, 29 Dec 2026
 01:54:12 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261224-rk3576-hdmi-supplies-v1-0-de2670cf7eb9@flipper.net>
 <20261224-rk3576-hdmi-supplies-v1-2-de2670cf7eb9@flipper.net> <7a019787-b853-4906-b12e-d3b2f44de0f4@rock-chips.com>
In-Reply-To: <7a019787-b853-4906-b12e-d3b2f44de0f4@rock-chips.com>
From: Alexey Charkov <alchark@flipper.net>
Date: Tue, 29 Dec 2026 13:54:01 +0400
X-Gm-Features: Aa3M54rqg0OtCKQHW6Kkp0KeRQnQY-fGogPCw8X_cOBEgNCzpyStZkXKQZnbaU4
Message-ID: <CAKTNdwF75OXU5xPn1cceN67GEMjbSYztPy9tJXTkqAmiS_Q+Bw@mail.gmail.com>
Subject: Re: [PATCH 2/6] phy: rockchip: samsung-hdptx: Manage the PHY supplies
To: Damon Ding <damon.ding@rock-chips.com>
Cc: Vinod Koul <vkoul@kernel.org>, Neil Armstrong <neil.armstrong@linaro.org>, 
	Manivannan Sadhasivam <mani@kernel.org>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Heiko Stuebner <heiko@sntech.de>, Cristian Ciocaltea <cristian.ciocaltea@collabora.com>, 
	Sandy Huang <hjc@rock-chips.com>, Andy Yan <andyshrk@163.com>, 
	Chaoyi Chen <chaoyi.chen@rock-chips.com>, 
	Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, Maxime Ripard <mripard@kernel.org>, 
	Thomas Zimmermann <tzimmermann@suse.de>, David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
	linux-phy@lists.infradead.org, devicetree@vger.kernel.org, 
	linux-arm-kernel@lists.infradead.org, linux-rockchip@lists.infradead.org, 
	dri-devel@lists.freedesktop.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261229_015415_110391_E8EBEE07 
X-CRM114-Status: GOOD (  34.52  )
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
X-Spam-Status: No, score=-17.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Damon,

On Tue, Dec 29, 2026 at 1:36=E2=80=AFPM Damon Ding <damon.ding@rock-chips.c=
om> wrote:
>
> Hi Alexey,
>
> On 12/24/2026 9:06 PM, Alexey Charkov wrote:
> > The PHY supplies have so far only stayed on because boards mark them as
> > always-on or boot-on, or because the regulator driver failed to report
> > them as enabled. Once a supply rail is reported correctly and nothing
> > holds it, the unused regulator cleanup switches it off, even while the
> > PHY drives a display. On RK3576 EVB1 this cuts the PHY's 0.75V rail
> > under an active HDMI link: the display loses its signal for good, and
> > the system locks up once the display gets switched off.
> >
> > Get the supplies at probe, and keep them enabled while the PHY is in
> > use, i.e. runtime resumed along with its clocks. Besides the PHY core,
> > the clock framework resumes the PHY around its callbacks, so this also
> > covers the PLL being used as a clock regardless of the PHY ops,
> > including rate changes on an unprepared clock.
> >
> > Additionally keep the supplies enabled while the PHY is initialized, fo=
r
> > consumers which depend on them even while the PHY sits idle, such as th=
e
> > HDMI controller, without keeping the PHY clocks running for them.
> >
> > Signed-off-by: Alexey Charkov <alchark@flipper.net>
> > ---
> >   drivers/phy/rockchip/phy-rockchip-samsung-hdptx.c | 47 ++++++++++++++=
++++++++-
> >   1 file changed, 46 insertions(+), 1 deletion(-)
> >
> > diff --git a/drivers/phy/rockchip/phy-rockchip-samsung-hdptx.c b/driver=
s/phy/rockchip/phy-rockchip-samsung-hdptx.c
> > index 515646f9cb64..dbfa7e8e53c9 100644
> > --- a/drivers/phy/rockchip/phy-rockchip-samsung-hdptx.c
> > +++ b/drivers/phy/rockchip/phy-rockchip-samsung-hdptx.c
> > @@ -20,6 +20,7 @@
> >   #include <linux/pm_runtime.h>
> >   #include <linux/rational.h>
> >   #include <linux/regmap.h>
> > +#include <linux/regulator/consumer.h>
> >   #include <linux/reset.h>
> >
> >   #define GRF_HDPTX_CON0                      0x00
> > @@ -418,6 +419,7 @@ struct rk_hdptx_phy {
> >       struct clk_bulk_data *clks;
> >       int nr_clks;
> >       struct reset_control_bulk_data rsts[RST_MAX];
> > +     struct regulator_bulk_data *supplies;
> >
> >       /* clk provider */
> >       struct clk_hw hw;
> > @@ -430,6 +432,11 @@ struct rk_hdptx_phy {
> >       unsigned int lanes;
> >   };
> >
> > +static const struct regulator_bulk_data rk_hdptx_phy_supplies[] =3D {
> > +     { .supply =3D "avdd-0v75" },
> > +     { .supply =3D "vddio-1v8" },
> > +};
> > +
> >   static const struct lcpll_config rk_hdptx_frl_lcpll_cfg[] =3D {
> >       /*                                |              pms             =
|      sdm       |      */
> >       /*         rate, lcen, pien, cken, mdiv, mdafc, pdiv, rdiv, sdiv,=
 deno, nsig, num, sdcn, */
> > @@ -2200,7 +2207,29 @@ static int rk_hdptx_phy_validate(struct phy *phy=
, enum phy_mode mode,
> >       return rk_hdptx_phy_verify_dp_config(hdptx, &opts->dp);
> >   }
> >
> > +/*
> > + * Consumers may depend on the PHY supplies beyond the PHY being in us=
e, so
> > + * keep the supplies enabled while the PHY is initialized as well.
> > + */
> > +static int rk_hdptx_phy_init(struct phy *phy)
> > +{
> > +     struct rk_hdptx_phy *hdptx =3D phy_get_drvdata(phy);
> > +
> > +     return regulator_bulk_enable(ARRAY_SIZE(rk_hdptx_phy_supplies),
> > +                                  hdptx->supplies);
> > +}
> > +
> > +static int rk_hdptx_phy_exit(struct phy *phy)
> > +{
> > +     struct rk_hdptx_phy *hdptx =3D phy_get_drvdata(phy);
> > +
> > +     return regulator_bulk_disable(ARRAY_SIZE(rk_hdptx_phy_supplies),
> > +                                   hdptx->supplies);
> > +}
> > +
> >   static const struct phy_ops rk_hdptx_phy_ops =3D {
> > +     .init      =3D rk_hdptx_phy_init,
> > +     .exit      =3D rk_hdptx_phy_exit,
> >       .power_on  =3D rk_hdptx_phy_power_on,
> >       .power_off =3D rk_hdptx_phy_power_off,
> >       .set_mode =3D rk_hdptx_phy_set_mode,
> > @@ -2480,6 +2509,7 @@ static int rk_hdptx_phy_runtime_suspend(struct de=
vice *dev)
> >       struct rk_hdptx_phy *hdptx =3D dev_get_drvdata(dev);
> >
> >       clk_bulk_disable_unprepare(hdptx->nr_clks, hdptx->clks);
> > +     regulator_bulk_disable(ARRAY_SIZE(rk_hdptx_phy_supplies), hdptx->=
supplies);
> >
> >       return 0;
> >   }
> > @@ -2489,9 +2519,19 @@ static int rk_hdptx_phy_runtime_resume(struct de=
vice *dev)
> >       struct rk_hdptx_phy *hdptx =3D dev_get_drvdata(dev);
> >       int ret;
> >
> > +     ret =3D regulator_bulk_enable(ARRAY_SIZE(rk_hdptx_phy_supplies),
> > +                                 hdptx->supplies);
> > +     if (ret) {
> > +             dev_err(hdptx->dev, "Failed to enable supplies: %d\n", re=
t);
> > +             return ret;
> > +     }
> > +
> >       ret =3D clk_bulk_prepare_enable(hdptx->nr_clks, hdptx->clks);
> > -     if (ret)
> > +     if (ret) {
> >               dev_err(hdptx->dev, "Failed to enable clocks: %d\n", ret)=
;
> > +             regulator_bulk_disable(ARRAY_SIZE(rk_hdptx_phy_supplies),
> > +                                    hdptx->supplies);
> > +     }
> >
> >       return ret;
> >   }
> > @@ -2557,6 +2597,11 @@ static int rk_hdptx_phy_probe(struct platform_de=
vice *pdev)
> >       if (ret)
> >               return dev_err_probe(dev, ret, "Failed to get resets\n");
> >
> > +     ret =3D devm_regulator_bulk_get_const(dev, ARRAY_SIZE(rk_hdptx_ph=
y_supplies),
> > +                                         rk_hdptx_phy_supplies, &hdptx=
->supplies);
> > +     if (ret)
> > +             return dev_err_probe(dev, ret, "Failed to get supplies\n"=
);
> > +
>
> I'd prefer to enable the supplies at probe time, not in runtime ops or
> phy_init/exit. The HDPTX PHY PLL can be used as a VOP clock source even
> when HDMI is not enabled.

That's interesting. I presumed the HDMI PHY PLL is tightly coupled to
the rest of the HDMI pipeline. Would it also work for driving the VOP
pixel clock while outputting via DP, with HDMI either disabled or
driving a TMDS display with a system PLL as its dclk source?

None of the existing boards enable this scenario. If it's potentially
workable I'd love to give it a try, as that would open up some much
needed flexibility for DP (especially once we get to the MST support
enablement).

Best regards,
Alexey

