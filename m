Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 31BFC606A320
	for <linux-arm-kernel@archiver.kernel.org>; Wed, 16 Dec 2026 08:42:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Zpk6ZrwH;
	dkim=pass (2048-bit key) header.d=flipper.net header.i=@flipper.net header.a=rsa-sha256 header.s=google header.b=Y3fiHXmq
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:Cc:To:Subject:Message-ID:Date:From:In-Reply-To:References:
	MIME-Version:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=dOhiH5Xoa7VY7Sq4L5+WJ46h5afhA2BW60h8mzx0o5U=; b=Zpk6ZrwH3n3J13
	TKz2eZ/rqvmy6mOxPoNaazIn7cNcae8CdJWln+n3Q2qhksFbfQZZ6/TG61LjjsrY1TcVzKNzWcfB3
	p+Pr4WrWsEB37ohCEHIKuz1fwnO7xjDIIislokxha/yqKkUaTAKpAjNdy6pYXfkAl1BOzL8Z71fzE
	avWL+qTYWlH61Xsh8V06nQkduF/Yf2xSPdAt43QDENiCtqReTkGRx0e0cYaAh/Pm9NRKm7kqpmRWS
	M6SGfZsJLoegN6BSf034BB8aFhq79eXOIE+OusFQrzJ2yYx+AZ0aF6Gd89WqWhVJZ1l1rlv/ae5jl
	o26CS/c2UJMQfHFThvig==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdkaL-0000000Cyo2-0IHZ;
	Wed, 16 Dec 2026 08:42:05 +0000
Received: from mail-ej1-x62f.google.com ([2a00:1450:4864:20::62f])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdkaI-0000000Cyn0-0M5v
	for linux-arm-kernel@lists.infradead.org;
	Wed, 16 Dec 2026 08:42:03 +0000
Received: by mail-ej1-x62f.google.com with SMTP id a640c23a62f3a-c5588e01920so362452166b.0
        for <linux-arm-kernel@lists.infradead.org>; Wed, 16 Dec 2026 00:42:01 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797410520; cv=none;
        d=google.com; s=arc-20260327;
        b=fY5zL1vTg9wBPK7ZM+4d8Sgz5uQw2JpsIkIPxzqC1fHLlwBGdk4upSQQ+3qipjIxgi
         cAmm2WNTXVI4b9bb4Ylx7PVOzH3+my6X45OIgE31vxZE/aH0PffFhzhfmOJMsmRDc2bz
         DcULJxYbFXZ6QCThUaRAfPpcFxuu4BS98jfGbKMxG29BHb84iRzGl5OcDJckCtqvpXvq
         hYRWD9ZfscxZzhLvGLE17KFJPp/VY5zS8vNcgpY70c0BdOloGlMAj1Cb8JTEjDk6Lm6i
         rq03VGKnhA9oUDwD5UdY+OWjw7MZKcL+IuTCNRMIfIRA5BgT/+8MVGMB3YnsHyN6fUpk
         ocJg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=dOhiH5Xoa7VY7Sq4L5+WJ46h5afhA2BW60h8mzx0o5U=;
        fh=XM+g1Mk6po1kSvcSAtNdFoOU58o68Mj2pMLeOj/aaGM=;
        b=N75Z3rMieh0pwQZiP2vdROG45qYkC6FdPqOP5ZtW57JAv+QVMz4Lk6boLEFPf3QL84
         1nV5ONLB2IKhC8ATdHpTOsK4iMhBUuC8CQlKR35liyiV53sNr3F65z35luPuC0a/AeG3
         q6DB9VgHQPh5GKswgGiDEjtoGEYQxeWZ8yL6r8TouLOQOW3M+tPxEMl3BleCv4SGaZII
         YTGBrSFV+Co7KhSEW0Bl9yD4qQAhbEASQ2RONKWzLAhzcYNkWyKlIiCcnL9wuwtbWYTn
         UHCfc9gP6hchlh5KiwKwzVWj38jFb7Xf3MkAHfg42oUhGGJqj5OgdQANldxEqo1K/NW5
         PM5A==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=flipper.net; s=google; t=1797410520; x=1798015320; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=dOhiH5Xoa7VY7Sq4L5+WJ46h5afhA2BW60h8mzx0o5U=;
        b=Y3fiHXmqOUFXDJ7WPPUuhdIpvhwHB49DN+BG3XEozr1qPXam796+g3QRDrZHaFwPJp
         XS/Ht3Gdbm/ByoasdPQXvv9Iut9S0B0HW0xIrklWqi36VCznaGtgqGKaXEqBOxbGmQwD
         ExbA1HKq0i5q41mKhvOtXoaH2oigJVwO0AAak9TiL1SXdRtu0nfyaci9VTrADwCClY0a
         2wnm1U4rkpNbkBN67AX5gwb0deRjFUF7J2uV0H8rplDENzLjjmH0nA6XzWCYSz36aqop
         1bTktSDB3ee/9+GFRt056w4xFzJ2JRfYfr5a+GABv+gIPHPWEBRylzVBJD8eWdn/1TRX
         Qtfg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797410520; x=1798015320;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=dOhiH5Xoa7VY7Sq4L5+WJ46h5afhA2BW60h8mzx0o5U=;
        b=HjOVn1eucOG4svq8ZHaCRyatwbpXkONtKiHacTdItmVhaJgKS8f+edGHhbg5JnnX4E
         f+kvsAHt8Dxozg24gJnJM4iOMhiJr7/bO3frrJCN0Wcqw32JGybLRmGL+N+8R2Id+XWO
         7dua8/TnXZfHm7iuSs2U4AO2vbX1Gh5W7N6RkkWNdyyZvFAOScJQkoGM64dX4rG1J9kW
         2/FvC5uUaufBaPv8u/XV7JW7WhlgPuBsBkQcdAjjfnaPTm+BepMSYN0EErYaNUve6hUx
         iCo+E0XHeLs0WoLZ9Vgu+td/YKebmBcVbjOl8idPtVjsmOL6baIoTG4dSCgVAiqSd3R1
         nu2Q==
X-Forwarded-Encrypted: i=1; AL+hErGzL9S2Dkv+Kb1GhzVNf2SbbAE5FvI7+jjGoCuK7n4Iu/oSG0cWPDcCqjNs6513jacJw/n8jXG6QmOWU69OZJvX@lists.infradead.org
X-Gm-Message-State: AB4q+uFteCwZ+PWOFInTpBXlRrqjiBWc3/e0+x6mbcoWHEkjHkkpimqO
	rQVAaIWq6L0uYzQejJErRM2fviXyyHElCm5MPovhH72DLrnBw6tU4JfCbymCq4gb9I4OYaz+Ioe
	S+o8Przk5hHsoJbH9AUbH3v3sJv+OqpU/R0SmDCzHHw==
X-Gm-Gg: AZFdTZfAclRRKZ3eesmCXxPbN427OMTpWJ8rgBH3lgBINGFVFJ97BSCCtfhUEW810EP
	G06dXhdiKrxmPRo2UZ3wcIlPTzImz0lYPUNqcUCA/2aQDqyjs+tc3rBVhQFfMOtzuj3ptParSYl
	W6xQPtpyC+SDWh8rsuZKy/2/hFOf56hTS3dxBxjBuNc0LsrYThXjDLfql3CdBdl1v4ln89tC009
	yagJpylKDkrRiLSXlsV8x6II9mAXGgzrQcsYd77qeHie2ZKh9pi/UkWsfEPrDLEfOBPYYhFDk0A
	km7kxa4Q1+Ywro30y3ncoI2SR2A9fJGCugOuYnm61jw9gN+DeeqMdIDfxvbCXrSnJgo6XdM0Rt3
	FlJzBc/QL40zhvAwgWRbF6cUiRN232JElueK9xoMt0xacoAKRa7QYB96EmQGDaArNOMQH2tQw/U
	S0/3m8oDp1nje3RA==
X-Received: by 2002:a17:907:3f96:b0:c50:8612:d441 with SMTP id
 a640c23a62f3a-c5675416419mr111372066b.21.1797410519913; Wed, 16 Dec 2026
 00:41:59 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261215-vop2-check-dclk-v1-1-cf6c97d13d92@rock-chips.com>
 <CAKTNdwFVUN7qdCGsLJwrnAwE4dZV4mwDDE+0iV2WZ=Yn9Fsg_Q@mail.gmail.com> <c79c7b72-0f20-4954-9e22-d00a0d807458@rock-chips.com>
In-Reply-To: <c79c7b72-0f20-4954-9e22-d00a0d807458@rock-chips.com>
From: Alexey Charkov <alchark@flipper.net>
Date: Wed, 16 Dec 2026 12:41:49 +0400
X-Gm-Features: Aa3M54qKrqUBqQUXD5wwANSRPvnSuyLbcrfc8zQQkhQb74pWHf9qSgk4ftOXxKk
Message-ID: <CAKTNdwFvrrYvgkdETmgS96Vf42Pmp0+tFbo6hsJ2fPR50U1BgQ@mail.gmail.com>
Subject: Re: [PATCH] drm/rockchip: vop2: Check dclk rate in vop2_crtc_atomic_check()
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
X-CRM114-CacheID: sfid-20261216_004202_185299_0ACBA5D9 
X-CRM114-Status: GOOD (  28.02  )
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
X-Spam-Status: No, score=-17.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, Dec 16, 2026 at 12:32=E2=80=AFPM Chaoyi Chen <chaoyi.chen@rock-chip=
s.com> wrote:
>
> Hi Alexey,
>
> On 12/16/2026 4:24 PM, Alexey Charkov wrote:
> > Hi Chaoyi,
> >
> > On Tue, Dec 15, 2026 at 3:44=E2=80=AFPM Chaoyi Chen <kernel@airkyi.com>=
 wrote:
> >>
> >> From: Chaoyi Chen <chaoyi.chen@rock-chips.com>
> >>
> >> HDMI and DP generally require an accurate pixel clock, otherwise it
> >> may cause display glitches.
> >>
> >> Let's check it in vop2_crtc_atomic_check().
> >>
> >> Signed-off-by: Chaoyi Chen <chaoyi.chen@rock-chips.com>
> >> ---
> >>  drivers/gpu/drm/rockchip/rockchip_drm_vop2.c | 29 +++++++++++++++++++=
+++++++++
> >>  1 file changed, 29 insertions(+)
> >>
> >> diff --git a/drivers/gpu/drm/rockchip/rockchip_drm_vop2.c b/drivers/gp=
u/drm/rockchip/rockchip_drm_vop2.c
> >> index 76d151b8bc52..16c0e4ae24d1 100644
> >> --- a/drivers/gpu/drm/rockchip/rockchip_drm_vop2.c
> >> +++ b/drivers/gpu/drm/rockchip/rockchip_drm_vop2.c
> >> @@ -2053,6 +2053,31 @@ static int vop2_crtc_atomic_check_gamma(struct =
vop2_video_port *vp,
> >>         return 0;
> >>  }
> >>
> >> +static int vop2_crtc_atomic_check_dclk(struct vop2_video_port *vp,
> >> +                                       struct drm_crtc *crtc,
> >> +                                       struct drm_atomic_commit *stat=
e,
> >> +                                       struct drm_crtc_state *crtc_st=
ate)
> >> +{
> >> +       struct rockchip_crtc_state *vcstate =3D to_rockchip_crtc_state=
(crtc_state);
> >> +       unsigned long request_rate, round_rate;
> >> +
> >> +       if (crtc_state->active &&
> >> +           drm_atomic_crtc_needs_modeset(crtc_state) &&
> >> +           (vcstate->output_type =3D=3D DRM_MODE_CONNECTOR_HDMIA ||
> >> +            vcstate->output_type =3D=3D DRM_MODE_CONNECTOR_DisplayPor=
t)) {
> >> +               request_rate =3D crtc_state->mode.clock;
> >> +               round_rate =3D clk_round_rate(vp->dclk, request_rate *=
 1000) / 1000;
> >> +               if (round_rate !=3D request_rate) {
> >
> > This looks overly strict. I'm pretty sure the VESA spec allows for a
> > ~0.5% tolerance around the requested rate, so this check will fail on
> > perfectly workable pixel clocks for weird display modes (i.e. not 594,
> > not 1188 but some obscure non-round rate - I've run into a lot of
> > those when sampling a dozen of different monitors my colleagues had
> > access to).
> >
> > Should the check be on a range around the requested rate instead? In
> > my testing, up to ~0.2% deviation worked fine, but not necessarily
> > 0.5%. This is important because we only use a table lookup for PLL
> > rates in Linux, lacking the automatic parameter calculation that the
> > vendor kernel and U-Boot use. We cannot realistically anticipate the
> > parameters for every single obscure dclk rate that every display
> > vendor decided to include in their EDID.
> >
>
> Yes, the current implementation is still quite rough. The main reason
> I did this is that the HDMI PLL can basically generate any frequencies
> we want . I will relax the requirements in the next version.

HDMI yes, but DP less so, as it relies on a system PLL for its dclk
sourcing. Furthermore, our current defaults leave the dclk parents at
a shared system PLL rather than a dedicated fractional PLL, which
further complicates things for DP. In my local Flipper tree I'm
reparenting RK3576 VP0/VP1 dclks onto VPLL. This has been working fine
for some months in our testing, so I'll probably send patches for that
after the merge window (though I can't vouch for other SoCs).

For HDMI I would expect that this check always passes anyway - doesn't it?

Best regards,
Alexey

