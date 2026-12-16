Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A98A4606A31F
	for <linux-arm-kernel@archiver.kernel.org>; Wed, 16 Dec 2026 08:25:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=n98EtpH3;
	dkim=pass (2048-bit key) header.d=flipper.net header.i=@flipper.net header.a=rsa-sha256 header.s=google header.b=MtPME94m
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:Cc:To:Subject:Message-ID:Date:From:In-Reply-To:References:
	MIME-Version:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=7qJCJItioa1Knu7qDfBcBrdgsY3uvYQOEOy6gSkN9uw=; b=n98EtpH38Jf/rz
	LB2isVbW9b8DBpBmxiXwzOPlkZMGkp679dJkmkWMyQtNYBrJaEdPlSIO1gfag5biacZmqHqqmQGBe
	kp0b2+y1vy5vy+Jaf7C7EFtsN1POTa9nWsFVXT6W5pGUwT7G+7LHQOS/WIGeuRcbuolzZFzkspYuX
	Q63yUvXcBfCDEx7vYHCPmJnf82+48akSaVYUtEaDaxvu7DBHEuo6qmw+LUenVsYdKdtSEgGdCYo6L
	YH6N2aIO8CJjX6JXfqKb4EgzQJN+09eWoR1ylVTS35FW4Gi9CtzxR6uWqsiTvWwQUdTqzwpYa1kq+
	kPlShluBSlLF3k2iq9XQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdkJm-0000000Cwef-2cFl;
	Wed, 16 Dec 2026 08:24:58 +0000
Received: from mail-ej1-x631.google.com ([2a00:1450:4864:20::631])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdkJj-0000000Cwdd-1eIo
	for linux-arm-kernel@lists.infradead.org;
	Wed, 16 Dec 2026 08:24:57 +0000
Received: by mail-ej1-x631.google.com with SMTP id a640c23a62f3a-c525b413cceso300069566b.1
        for <linux-arm-kernel@lists.infradead.org>; Wed, 16 Dec 2026 00:24:54 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797409493; cv=none;
        d=google.com; s=arc-20260327;
        b=i5BrX7desUgNO1VsihVisVlWzwVcKB9oUCvQgb7VXxPpc+V92Lw8Pgl1HXNwWUQWXB
         nKqTPFn+pR2pj3+ZQ//Bw9MfSdriuB04taZ6l+OJ8c1P3fYXu6L78YwSIupfsgh+xTYu
         J+vZgscqUvNEwxWs/bWA82sjinqkY1t7O/i9TNXPmngBN55d3DaL3egWkDXg1wxtR82V
         bL92u4ZY8Q0aNTyE/gxdIXEL5Eea4jdnh334dBGTEnA9W22P+yB2IueP5JaTvvva28vS
         P9s4wEfq5ATqrBTuUFsYqzNaPQ3p2COU1ItXMI3caFo+UKM4C+j8uooO1P62k8Sy0lAm
         b/7g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=7qJCJItioa1Knu7qDfBcBrdgsY3uvYQOEOy6gSkN9uw=;
        fh=KS1SJa2QUdIoGEUhoa/T4npM7JUOflwDIhqa4Gqal0U=;
        b=JlTKYQD9fAQ1tpSXlDx0bPT9VLoSwgoyXCtZ0REtP0owhEzZaWvifzSyeW6r2XaplO
         IOrw6pzDXEd54i/n+0XCaGE9zkeUgD3exgkvs/B3giO7kPYMAfBkqJDdDRaczSkXt//O
         fmhy0xPH5lRSFG4v6yRyT+J+68xbI8N6DoWKcKbblaCuQ+bX1Ogb6aiJEBSi1Yb5vjWa
         Puh2Zw3EDTLJjF/arfFo/LRLLzDcvVnAjL7w1fyrJKTKlZm9L+J70X572dDP0bmQ0cVn
         68v1mbeFdtMeT9XhVsUcopmHT6cMGFOwcnHskrjt9mieKWNSkc1O00olqkd54PrL/d2N
         JY8Q==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=flipper.net; s=google; t=1797409493; x=1798014293; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=7qJCJItioa1Knu7qDfBcBrdgsY3uvYQOEOy6gSkN9uw=;
        b=MtPME94mO/q4GbX26FyKI4KhvLDVBcIop/HdFTSicTynGM2ZOvoQXd5mfwQYELS9UV
         xyFlnDljsFl+Ua9gNqIViltQNoEP664SGsaXbuQd8DQnV+//U7Y5FR47yz9pWz1EWVoT
         /5mZ3YRaNttHS41Gxf3rKo8h9tiG/d3tTxkzM02p4/j79hmc2gu8b6D5PH2OaiDtQ1/L
         GckSRhOVlm9/244ijQkcVupO8ssw0Q6X9J9j1te8uEu+T54eRsW4ePse4v/qwmgMJ2aS
         to5u0I0hh0YnMyY0YWSe4qW2r70uWhgd1tbLf7BJeDVHX2+/1kSD+ELctdbY4OiTVBzk
         ianQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797409493; x=1798014293;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=7qJCJItioa1Knu7qDfBcBrdgsY3uvYQOEOy6gSkN9uw=;
        b=Vj4Mt69O+4MiOPTW6L7vVFL7DhgLcZg4J1hxQGpHdeN6vSOsTXayjNcNzUoFuvRiWS
         nI4uIpLFt2rIvHEDrGMezACOrE3/r4OyfKgebU35ySqcNAG+5bfre2otTJOins2vCReW
         vc7HB9j4M1KVRSgtCJb8kFXjB7Vli1B6ZQiFZZWtYY4pxDAKxbwyddASLAKZYLkO6SC9
         6jB5rBWXz2g3mVi0/0H/0SbpbTZXDPoJWj7Q34BdCV1jSIA1IwNoIA+s2wmbAtLSc98X
         hNsMEoEWZmD5xf3MX1WPwMyzCmzG/gaaetiWgtGR3Amquf0okxquRDtENAR576gyM1tL
         cLIA==
X-Forwarded-Encrypted: i=1; AL+hErFmJhxTmOt7P/wSc4LbHXscdVtA6L+Ym5HoGaaOPnHoNjpA12rXEdX0Z9s0oQ9GGRsAh9G5eqflHx1VC+zmdJO9@lists.infradead.org
X-Gm-Message-State: AB4q+uG5Hn73ecarWNcUT4gESJ/hCabAeq9AwspNaOYJBHvWDpvFh63x
	FNICIza1i/U/euxNbWNX6XpMlDc7WP9+J9gb89HV9oXlgbQTQQqPJQSuEnd5fBa6u/Dg3P9aDFr
	kkN4yNYDoVKiJcuck4D//usi1THdIgMtCOPKkJbT68Q==
X-Gm-Gg: AZFdTZctCfuMBbxuAT1NeJwzGDot86OoG3dvaizOUpqvuouZZ1mpwaT/RfT5zNHqVHQ
	jdDg34EYEx/FJih4yn+KC2wSnwmlJPvQGOivedZdlZgRiOodb5anpI/8njQlnb958zCfMbpGSXn
	547h5ndMEz3xpKRqDpn8aq7a7SEfPF1VzeH/pF8kkzWntjhG03s4cfNIbGh4oN912aVHbyhhOSq
	o0asFCDQucI5q4fVNVSmvOxId3nfGTNxXeSvKgl/D1vXY1JyTJ5fFXT02/kIZNFzjh9FBnRrqGW
	QBg2+42cSiYel8Mv4lj6S61RC755y+zphXzNo8XVzdSSBFbZsSZjI/Eqc5iemISghyrxgGGx/TK
	KGCe3EfnLY0rSt90lFfasrN/g3CbgEFZDmWtDIv/YgD62Ni2TkZ61yx9R6SJrJmpVcagXI094Bz
	Z8Eg6TnetLI5KUjA==
X-Received: by 2002:a17:907:3f1a:b0:c55:71c3:b7a0 with SMTP id
 a640c23a62f3a-c566e24b59cmr169895666b.6.1797409493394; Wed, 16 Dec 2026
 00:24:53 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261215-vop2-check-dclk-v1-1-cf6c97d13d92@rock-chips.com>
In-Reply-To: <20261215-vop2-check-dclk-v1-1-cf6c97d13d92@rock-chips.com>
From: Alexey Charkov <alchark@flipper.net>
Date: Wed, 16 Dec 2026 12:24:45 +0400
X-Gm-Features: Aa3M54rLVE78ndIVKSvXva_pfhalDGT1S_P0EQ-xbWG9L9ExO-Pu2rdgmBDl1Kg
Message-ID: <CAKTNdwFVUN7qdCGsLJwrnAwE4dZV4mwDDE+0iV2WZ=Yn9Fsg_Q@mail.gmail.com>
Subject: Re: [PATCH] drm/rockchip: vop2: Check dclk rate in vop2_crtc_atomic_check()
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
X-CRM114-CacheID: sfid-20261216_002455_468137_AD6E5CF6 
X-CRM114-Status: GOOD (  17.88  )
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

Hi Chaoyi,

On Tue, Dec 15, 2026 at 3:44=E2=80=AFPM Chaoyi Chen <kernel@airkyi.com> wro=
te:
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
>  drivers/gpu/drm/rockchip/rockchip_drm_vop2.c | 29 ++++++++++++++++++++++=
++++++
>  1 file changed, 29 insertions(+)
>
> diff --git a/drivers/gpu/drm/rockchip/rockchip_drm_vop2.c b/drivers/gpu/d=
rm/rockchip/rockchip_drm_vop2.c
> index 76d151b8bc52..16c0e4ae24d1 100644
> --- a/drivers/gpu/drm/rockchip/rockchip_drm_vop2.c
> +++ b/drivers/gpu/drm/rockchip/rockchip_drm_vop2.c
> @@ -2053,6 +2053,31 @@ static int vop2_crtc_atomic_check_gamma(struct vop=
2_video_port *vp,
>         return 0;
>  }
>
> +static int vop2_crtc_atomic_check_dclk(struct vop2_video_port *vp,
> +                                       struct drm_crtc *crtc,
> +                                       struct drm_atomic_commit *state,
> +                                       struct drm_crtc_state *crtc_state=
)
> +{
> +       struct rockchip_crtc_state *vcstate =3D to_rockchip_crtc_state(cr=
tc_state);
> +       unsigned long request_rate, round_rate;
> +
> +       if (crtc_state->active &&
> +           drm_atomic_crtc_needs_modeset(crtc_state) &&
> +           (vcstate->output_type =3D=3D DRM_MODE_CONNECTOR_HDMIA ||
> +            vcstate->output_type =3D=3D DRM_MODE_CONNECTOR_DisplayPort))=
 {
> +               request_rate =3D crtc_state->mode.clock;
> +               round_rate =3D clk_round_rate(vp->dclk, request_rate * 10=
00) / 1000;
> +               if (round_rate !=3D request_rate) {

This looks overly strict. I'm pretty sure the VESA spec allows for a
~0.5% tolerance around the requested rate, so this check will fail on
perfectly workable pixel clocks for weird display modes (i.e. not 594,
not 1188 but some obscure non-round rate - I've run into a lot of
those when sampling a dozen of different monitors my colleagues had
access to).

Should the check be on a range around the requested rate instead? In
my testing, up to ~0.2% deviation worked fine, but not necessarily
0.5%. This is important because we only use a table lookup for PLL
rates in Linux, lacking the automatic parameter calculation that the
vendor kernel and U-Boot use. We cannot realistically anticipate the
parameters for every single obscure dclk rate that every display
vendor decided to include in their EDID.

Best regards,
Alexey

