Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A27AE606A333
	for <linux-arm-kernel@archiver.kernel.org>; Wed, 23 Dec 2026 18:55:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=hR/Ai2E6;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jWw4zlRS
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:Cc:To:Subject:
	Message-ID:Date:From:In-Reply-To:References:MIME-Version:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=5JqbFOkGR2s5hKNCPjy0kS+uPnSVvlK6FrKa69Rxo20=; b=hR/Ai2E69BZxap4Ha9J0+v+BM/
	oesBvAvxICYjqwAB0EP2OI4lUUmjvlOOEnxFtP1jgZ93Zotqezdj+om0NNpA3HrclMZxqQIfknUDT
	vHkMqwCq+Ifg+3O0xdCEz0pjXztg2sN5ZxCaENT8WnjtA76L5XgOJ6ZieqFN8LFqXgPkBTNDjfAtM
	PHX19qq+AKA7TskGHHy2aL7rYEo2+kbyjmpAp8z6AlITNviMaqEAAT43bvUlP4NU+m5r/kyUJTRhk
	Wq3Ne1oLY5BpuH4UGTzk8DM1eYHd/Wndi7XJnwgcWjFYR048+7NGTP3dtKq0mwn/8bkLEPEYhiNAg
	vpAHG/Qw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgRUJ-0000000E0tf-05fj;
	Wed, 23 Dec 2026 18:55:00 +0000
Received: from mail-pf1-x42c.google.com ([2607:f8b0:4864:20::42c])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgRTV-0000000E0lr-3d7H
	for linux-arm-kernel@lists.infradead.org;
	Wed, 23 Dec 2026 18:54:14 +0000
Received: by mail-pf1-x42c.google.com with SMTP id d2e1a72fcca58-8e0bcaeed37so1857478b3a.0
        for <linux-arm-kernel@lists.infradead.org>; Wed, 23 Dec 2026 10:54:09 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798052049; cv=none;
        d=google.com; s=arc-20260327;
        b=sYuE1re21FxmzEUQ54ElMCXhXkHcFGElYYPl5b8PlypUWVn3xQaJPMU5BzUFWYaYhP
         UzS9eHOZHBQuHU7jyCgqS4464CRJko6C7+0YZ3YCww0h0a1ZlJd8mkePGHLjTOW8VvW9
         VDJ86k7OabseN68g1t3dAUcUBfn5RKTQTjt4LGy9Mdli6+WTHHgUrGEAqYBbhL4acRfT
         2/H2CMVFWCKDteejdSWYxrlWU9JHLIQyl/KrUOnux99eucXSGXxBDPHXZ4oi7eT5dMMS
         KZWvU+Hb8JvXFrQy7FmSPdB9BHjLNcuHHsVJYAxaxgIaj9gUjjgLkX0XEskRIgYuuLF6
         RuSg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=5JqbFOkGR2s5hKNCPjy0kS+uPnSVvlK6FrKa69Rxo20=;
        fh=PwsVkTMRD7HJjkt3ivIm+8dm2jYmftcCyAp0tGtfkU0=;
        b=H1is9MU4LkBxnBZbr34AWU9Eln0jFx2vSVPVaLwUvqtE9c2mNne1Tqp6/i8OtmeCif
         OM8UCeFW1FAmVFKaBWSJeZ7mtgXR07kmXN4u2KtPs/0Et88C77oZS9YkFVFmBHbrxLd8
         d7jlvwedzyoNjsGRlNdHVbeYGOBJg7UqX+mHAbzzH+Skv5198Xqj4+iXAx838IDvHZCn
         CLjEkZ2NccSJ7n0Zese5MsOM0DVkyFm5hTv1wGhDxZxRN+9dsuKnM2t4IF/aEdmc5Fek
         0ZBlbfFvllFGBA4eLNpBxv0XRtEHFxMCZPaAw+EsQWgciTAcJoifzBgqoOi9PJs8+GCi
         Hs6w==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798052049; x=1798656849; darn=lists.infradead.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=5JqbFOkGR2s5hKNCPjy0kS+uPnSVvlK6FrKa69Rxo20=;
        b=jWw4zlRSTIHcSQURTD+jjLscNBBTPbmxDUPfjS043zUWS1HtF9JfmMi484YC3cbc8e
         uPJjBYFdZPd09EH1238dJIhChwEvIurIMyiXfNq0HqnNhkiwawzpmpNhOUg+YDOEiudX
         B0YKoiBKTvo++6CpumgZKeWcrQZqcozU5QQWoxOdKqji5CAvn4n0yW/NbsQtW/H3Idma
         LstsJcGE1jnUC7XtaRgQCkKHq9r6FUpWXn4cOpZ770dLKEhdoKdDFV5eicrcd8byk/Wo
         rTOJXOwaTAM3ojsTgflgGEOPkcfnWsKQi1/B2vH7jOgDLCI2JxIEfWCRWkMKZzaubiSF
         NWrQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798052049; x=1798656849;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=5JqbFOkGR2s5hKNCPjy0kS+uPnSVvlK6FrKa69Rxo20=;
        b=scmjr8YNFPKYjMEDwnbYwS8KBgq01wVeMZlyCZbPhA/yWfURpCbNbK9tHRnjs0TbkK
         zaNUAdiX5l5+VkyCHn8y6sl00ELnNYi6F2c8/Qq/FmMI0BRJnxyoj5DpM4SL/ohPgd0x
         cwfqfQpkV1BwuybTUdI3zXM7bIzHTD7MHjsWo2gRgZy1pI6Kq5cw3EPIfhR2rZwRYVBs
         ogLYpl84ahNCGWQdTlB47YeWZ/HoGkmXb2ucQlUneTY0jtokA1FmP6ap2fWGzgkGVR3s
         lhEX5nVb22PSevkVwmGM+Owv422Bn0B+H81Gi175tjCf9sLLP1xEnyWwz6GZ34saliR6
         G0HQ==
X-Forwarded-Encrypted: i=1; AL+hErH4uu/JbFXLWZXwhZfZZ78dS8WalxSUxWl2cgxro8wYt4ODJE6XUICnbWJIE5UCqfUInZ07GQuvfg+03G6EFkpa@lists.infradead.org
X-Gm-Message-State: AB4q+uFVxAkpxjBqSe1TzyHKApIAWQ/EeN6RCVnCSk0QOb1EeV/Y4z3I
	sdfjSW2uaMLLVNiMlGZL0svXe4IN0r/l4HfxGfATP2a7Pcv7Z4B/m+QYIgN5DbHBXvyMeIw5m0h
	/gAa7dCVibATrw9rOrbDQ5rDwbMit1nA=
X-Gm-Gg: AZFdTZdEVSubyhliF2ApLsOcrN05Gnnt3S+3B5ib0razt0it1wHGykcAVtNCOlJCDKT
	rnHmDH1xLDo+4gKYGRvtZnVgZfnkHKK9k/U2a4XG4pFA0DRsLslraVxg6jpuOwFztdWcc6bJQ1n
	p5J8iQZzfX4i8iOrNrPHRlLOEkumJq+LenmEG8F3EKrIXSkGYsgTfe/hmQ216xfhFIpumLmsvUy
	3rovTq8ketJ2VeMxiu38dbwVpWkMuRMMMU4Ji49km5kQ2eEGl/k88z2LomymCuX7WqLJ/WzkK/i
	ou5xHwAXsc3WsZBqzTWq01bSDsNK98z+038IG+ylTIYrqYN1Vp1yzfs5RwqNg+3Y+EYGhVtPwd8
	GL5dXHUPgeXlcRi9hBojYukZjLjPi30Ug12kqlvF6Tnw9NetnBfilZoL1IOpEg6qqYcKbEArcTX
	gNuQGuQDYwTkCteul8wgAFVuF8QLpJf8BebnKSeCxH0a7xbnEECMGg0i5dEcdKfBXycAlZTFG9x
	kFAB4/mHknRCFzkrC7qYnADJdt3n2TN1bBknQ==
X-Received: by 2002:aa7:8885:0:b0:8f2:453b:5b72 with SMTP id
 d2e1a72fcca58-8f274e05239mr5344379b3a.42.1798052048960; Wed, 23 Dec 2026
 10:54:08 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261201-dw-hdmi-qp-bridge_attach-v2-0-a00c3e230898@gmail.com>
 <20261201-dw-hdmi-qp-bridge_attach-v2-2-a00c3e230898@gmail.com> <2ipmidVaTPeMzhICxvxcVA@collabora.com>
In-Reply-To: <2ipmidVaTPeMzhICxvxcVA@collabora.com>
From: Joachim Eastwood <joachim.eastwood@gmail.com>
Date: Wed, 23 Dec 2026 19:53:57 +0100
X-Gm-Features: Aa3M54q_XuJwDN9LGGD8iWOTrSMt2qvzaxxypLBkb8icvqZRvIDzRQbGm0ek1R4
Message-ID: <CAPSPb=sj1Eyhr-eXvbiHNaGLvqfN4SsYHas6isQ_uM9TL9nELA@mail.gmail.com>
Subject: Re: [PATCH v2 2/4] drm/bridge: synopsys: dw-hdmi-qp: Attach the next
 bridge in the chain
To: Nicolas Frattaroli <nicolas.frattaroli@collabora.com>
Cc: Sandy Huang <hjc@rock-chips.com>, =?UTF-8?Q?Heiko_St=C3=BCbner?= <heiko@sntech.de>, 
	Andy Yan <andyshrk@163.com>, Neil Armstrong <neil.armstrong@linaro.org>, 
	Robert Foss <rfoss@kernel.org>, Laurent Pinchart <Laurent.pinchart@ideasonboard.com>, 
	Jernej Skrabec <jernej.skrabec@gmail.com>, Luca Ceresoli <luca.ceresoli@bootlin.com>, 
	Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, Maxime Ripard <mripard@kernel.org>, 
	Thomas Zimmermann <tzimmermann@suse.de>, David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
	Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Alexey Charkov <alchark@gmail.com>, Cristian Ciocaltea <cristian.ciocaltea@collabora.com>, 
	Dmitry Baryshkov <lumag@kernel.org>, dri-devel@lists.freedesktop.org, 
	linux-rockchip@lists.infradead.org, devicetree@vger.kernel.org, 
	linux-arm-kernel@lists.infradead.org
Content-Type: text/plain; charset="UTF-8"
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261223_105412_804911_EBA1FB4C 
X-CRM114-Status: GOOD (  34.77  )
X-Spam-Score: -1.1 (-)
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
X-Spam-Status: No, score=-12.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FORGED_GMAIL_RCVD,
	FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Nicolas,

On Wed, 23 Dec 2026 at 18:26, Nicolas Frattaroli
<nicolas.frattaroli@collabora.com> wrote:
>
> On Tuesday, 1 December 2026 17:34:42 Central European Standard Time Joachim Eastwood via B4 Relay wrote:
> > From: Joachim Eastwood <joachim.eastwood@gmail.com>
> >
> > Implement the drm_bridge_funcs attach function so dw-hdmi-qp will attach
> > to the next bridge in the chain. This will allow the properties on the
> > next bridge be used. In the case of hdmi-connector this will make
> > properties like ddc-i2c-bus and hpd-gpios can override the on-chip
> > functions in dw-hdmi-qp.
> >
> > Select DRM_DISPLAY_CONNECTOR to ensure the functionality is present.
> >
> > Signed-off-by: Joachim Eastwood <joachim.eastwood@gmail.com>
> > ---
> >  drivers/gpu/drm/bridge/synopsys/Kconfig      |  1 +
> >  drivers/gpu/drm/bridge/synopsys/dw-hdmi-qp.c | 30 ++++++++++++++++++++++++++++
> >  2 files changed, 31 insertions(+)
> >
> > diff --git a/drivers/gpu/drm/bridge/synopsys/Kconfig b/drivers/gpu/drm/bridge/synopsys/Kconfig
> > index a46df7583bcf9..16360325c50fb 100644
> > --- a/drivers/gpu/drm/bridge/synopsys/Kconfig
> > +++ b/drivers/gpu/drm/bridge/synopsys/Kconfig
> > @@ -55,6 +55,7 @@ config DRM_DW_HDMI_CEC
> >
> >  config DRM_DW_HDMI_QP
> >       tristate
> > +     select DRM_DISPLAY_CONNECTOR
> >       select DRM_DISPLAY_HDMI_HELPER
> >       select DRM_DISPLAY_HDMI_STATE_HELPER
> >       select DRM_DISPLAY_HELPER
> > diff --git a/drivers/gpu/drm/bridge/synopsys/dw-hdmi-qp.c b/drivers/gpu/drm/bridge/synopsys/dw-hdmi-qp.c
> > index eed249aca1e23..200229e5d9afc 100644
> > --- a/drivers/gpu/drm/bridge/synopsys/dw-hdmi-qp.c
> > +++ b/drivers/gpu/drm/bridge/synopsys/dw-hdmi-qp.c
> > @@ -16,6 +16,7 @@
> >  #include <linux/module.h>
> >  #include <linux/mutex.h>
> >  #include <linux/of.h>
> > +#include <linux/of_graph.h>
> >
> >  #include <drm/bridge/dw_hdmi_qp.h>
> >  #include <drm/display/drm_hdmi_helper.h>
> > @@ -39,6 +40,9 @@
> >  #define DDC_CI_ADDR          0x37
> >  #define DDC_SEGMENT_ADDR     0x30
> >
> > +/* OF graph port carrying the output towards the HDMI connector */
> > +#define DW_HDMI_QP_OUTPUT_PORT       1
> > +
> >  struct dw_hdmi_qp_i2c {
> >       struct i2c_adapter      adap;
> >
> > @@ -1024,7 +1028,33 @@ static void dw_hdmi_qp_bridge_hpd_disable(struct drm_bridge *bridge)
> >               hdmi->phy.ops->disable_hpd(hdmi, hdmi->phy.data);
> >  }
> >
> > +static int dw_hdmi_qp_bridge_attach(struct drm_bridge *bridge,
> > +                                 struct drm_encoder *encoder,
> > +                                 enum drm_bridge_attach_flags flags)
> > +{
> > +     struct dw_hdmi_qp *hdmi = bridge->driver_private;
> > +     struct device_node *remote __free(device_node) =
> > +             of_graph_get_remote_node(hdmi->dev->of_node,
> > +                                      DW_HDMI_QP_OUTPUT_PORT, -1);
> > +
> > +     /*
> > +      * The HDMI connector node is optional. When present, chain its bridge
>
> Is it? rockchip,rk3588-dw-hdmi-qp.yaml, ports property. required.

No, you are right.

> Besides, wouldn't you want to act on the DRM_BRIDGE_ATTACH_NO_CONNECTOR flag?
>
> What's the actual thing you're trying to solve here? It seems to involve hpd
> and ddc properties on the connector rather than the dw_hdmi_qp bridge, but I'd
> like to know why they're there.

The goal was to override the internal DDC and swap it out with a gpio
i2c because
the internal ddc didn't work properly, and this patch was the only way I managed
to do this. Without this patch the ddc property on the hdmi connector
was ignored.

Note; by fiddling the pinctrl for ddc scl it was possible to make the
internal ddc on
H96 [1]. So if you don't see the value in this patch please don't
spend any time on it.

But I think I would be nice to override the internal ddc by specifiy
another i2c in the
hdmi connector properties. But this approach might be wrong. I am not
very familiar
with the drm subsystem.

[1]: https://lists.infradead.org/pipermail/linux-rockchip/2026-December/082517.html

best regards,
Joachim Eastwood



> > +      * so that properties such as ddc-i2c-bus, hpd-gpios and supplies are
> > +      * honoured by the DRM bridge connector.
> > +      */
> > +     if (!remote)
> > +             return 0;
> > +
> > +     struct drm_bridge *next_bridge __free(drm_bridge_put) =
> > +             of_drm_find_and_get_bridge(remote);
> > +     if (!next_bridge)
> > +             return -EPROBE_DEFER;
> > +
> > +     return drm_bridge_attach(encoder, next_bridge, bridge, flags);
> > +}
> > +
> >  static const struct drm_bridge_funcs dw_hdmi_qp_bridge_funcs = {
> > +     .attach = dw_hdmi_qp_bridge_attach,
> >       .atomic_get_output_bus_fmts = drm_atomic_helper_bridge_get_hdmi_output_bus_fmts,
> >       .atomic_get_input_bus_fmts = drm_atomic_helper_bridge_propagate_bus_fmt,
> >       .atomic_duplicate_state = drm_atomic_helper_bridge_duplicate_state,
> >
> >
>
>
>
>

