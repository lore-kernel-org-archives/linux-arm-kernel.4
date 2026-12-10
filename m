Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A2E1C606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 10 Dec 2026 19:18:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=vPOhXtS9;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jc1zEqVc
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:
	Content-Transfer-Encoding:MIME-Version:References:In-Reply-To:Message-ID:Date
	:Subject:To:From:Reply-To:Cc:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=uH9fMR+LtT3fgRWkeXlSs57yPtqoIx14mSespjzmvLE=; b=vPOhXtS9qjEibLnrHU66hSjif8
	wEjj0fm11ehIAEovdAJCgAQ/7dRZIEYOYvfZXjLaYH6QAM1AUBmzn0HlGv1YvH6cuos/6tE3CeyVz
	Yn7EnYTho3XHdVZh+uJl2tLQos96y2nzZdfSi0E8aDmBRhHOTAz1cI9usQ2LheQsIFerIuo94X3df
	5M4RAqPNa2lHxAfaIM1WfOcuIMfZD2bZz5C69n0Mke17deYuhVk/oFBo+p1JBGAKC4Dg7UyxOXlTa
	U9yGB35YcJ6cMphSygNBEYvgY0CFR1S3WIktKSKN0xzGGBgzt59/bXshGy2pZJ0jdZFACw2P/jXAl
	ppuuHNWA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbjeI-0000000GNsy-2m1M;
	Thu, 10 Dec 2026 19:17:50 +0000
Received: from mail-wm1-x32d.google.com ([2a00:1450:4864:20::32d])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbjeF-0000000GNsS-2eMZ
	for linux-arm-kernel@lists.infradead.org;
	Thu, 10 Dec 2026 19:17:49 +0000
Received: by mail-wm1-x32d.google.com with SMTP id 5b1f17b1804b1-4bba60271d7so1445365e9.2
        for <linux-arm-kernel@lists.infradead.org>; Thu, 10 Dec 2026 11:17:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796930265; x=1797535065; darn=lists.infradead.org;
        h=content-type:content-transfer-encoding:mime-version:references
         :in-reply-to:message-id:date:subject:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=uH9fMR+LtT3fgRWkeXlSs57yPtqoIx14mSespjzmvLE=;
        b=jc1zEqVcpDSScjlZGPfLNfqUx9Zr9cm0AM+nPV7iq0qLx8wmv4kBrBoOHdJ95zsbu9
         AVkkz64N5YeDbhNFo1G9+hzrJWzcpmdx3sOl7mNRHLn68TnxpV60xw6VIVBCkF0OPFXJ
         Qma9y1lmgSZ0xXV3uxGe3KevlDaqPOm6JpU2xNyNqFatBMrbejAndv39HYg440xyRHYh
         vVso52dXB31XAuYPYJ2sQggQ0yo9an3MeJJAulmXPlNHSt+mq2HWHi+wcsslIg++HAic
         +coPYbw7Kz1VKMVY1pAvfSlBjYJF3c9X+hPWGxxEZMXJP/jxw7Flnb0XnKFhyygyZTlY
         gECA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796930265; x=1797535065;
        h=content-type:content-transfer-encoding:mime-version:references
         :in-reply-to:message-id:date:subject:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=uH9fMR+LtT3fgRWkeXlSs57yPtqoIx14mSespjzmvLE=;
        b=ebT+erqWPz+WYwtvI4LccEvj21zvSroon/q8aORFgcre+ZNbFJTnLWgh4pxMQK7Rbq
         vTP/dtm+iB7ZrMHraRXDP/ks4QQ/UGnamciSOIAFANNwLqH/hqdvUAr1se7tXFOfqoCD
         Gi8VFsglgZTLULQM+5Acg3J/BEPlDQUJuR+eQt072yxqhor/3vSj4pQcflbXXEK1vfbB
         oKalDVrAVaIARY87udQhWCFTgaZ+AbOLXipjO+Kfn1wWpf7fmkkYm/XaI2TMjwgcy9pv
         6ZdJUx5YYt9aMFnaymvxJ/KMpYxBfRkqYdGaRQLRwr9hZ7wh4OyptVIwKBtNQ2cynAHf
         yyrQ==
X-Forwarded-Encrypted: i=1; AL+hErFkA+TEEt+1K8RpqXAXWv9DrxMOgp6hahb82ehyZGkstHDX/AArdp++K7Rukq+WFTgLSJeozwVLMikql/A0c54n@lists.infradead.org
X-Gm-Message-State: APuU4Z8jSHID5eUx9sn56+xgGk6y5lx8wi6aIOMDXMkP6u8z6O0XOoY0
	KB/8Hz+BVj/t5bQL36nzjFobrYdFmCg3A1Q51kykD2nxvdBKjBQnNi7G
X-Gm-Gg: AZFdTZcGNkEkv9ykVWaF6DFYenMSbjzqoGChXqeEq7n5AMXi5zlnuWJSAMrq2SDUHVz
	AhXHfASnR9Q/n18hpEaoOIfRgbbl24sgTNy3eIIVlZM2Rdtx/O3mh9GtUf6YJE9qORX4YE2CfBc
	7Hjliyzf2SePE3R8V66Zk23U+LGDm7g5KEEeMf32oYA7STbNsE/H0cM4L+iArLkMzNWuXgKFT9u
	c7KEN2EE8MkCCrSZK9JoVciYEK1JvtBJcQfgJeUOQsWkPEY39z2nK2eWoDQscM852f+UAPCbrbP
	mOTZzGIsCnDuKkkIXkODPGNxaXXRQHyO59/I3rnoBwniuzUqyYGWTfuWPX6HTqCwl56ne/er44X
	gRLjNXzQps4+CUTVBzqknpEeYAcpcZIFxx6k6jN/7BoI6c5IGxG2BFkH5kwwByqSqxjyk0xXnyD
	i6QGZ11YhjqR2N1SUI5eOHjA+dOkQdQ7bPjX4uRbnQJpKR8s+/G2Fcpm7QBynW80hxogM6CI//u
	LFCo3EAQt2DG/Ya0dSZ5aaReUr8aOxQt7GpYIsPAe+TJGA1jRjVrfys0dVCD0lAQmzryXM51gMZ
	ILaRoJdzn4X5pHNUgBOnQhzkwfnUjCBP4sN62cU7iGTVHSu4nPMtCWTxpYZBHutWG1Yglf0mKZr
	PeznF20AEiTZh3mT1FZkJF2ymfRgp03OHGfUn0A4V7t2pWofvRfgn3Uxa7hjnX+NOMLMrjeBo1Q
	Wrr+MiJ1HWPy1CUI7t6dFQpBfy9eZbnQL/B6Bhs9URuxCkwbAQoqcF3Unlxqj2FmdP8k2qqIhuX
	vJzamSXc1rxuXo18NOO6alIWFJ2uTPvErP0oZM+QT82LXpkJH6/Ti2IikKC6uPSVz1caPWN77aZ
	PQTtxTHsE6s=
X-Received: by 2002:a05:600c:310d:b0:4a1:cfa7:e968 with SMTP id 5b1f17b1804b1-4bc27a2f2dfmr5930815e9.21.1796930265163;
        Thu, 10 Dec 2026 11:17:45 -0800 (PST)
Received: from jernej-laptop.localnet (213-161-4-90.dynamic.telemach.net. [213.161.4.90])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e33f5f9596sm329300f8f.7.2026.12.10.11.17.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 11:17:44 -0800 (PST)
From: Jernej =?UTF-8?B?xaBrcmFiZWM=?= <jernej.skrabec@gmail.com>
To: Chen-Yu Tsai <wens@kernel.org>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 Samuel Holland <samuel@sholland.org>, dri-devel@lists.freedesktop.org,
 linux-arm-kernel@lists.infradead.org, linux-sunxi@lists.linux.dev,
 Daniel Golle <daniel@makrotopia.org>
Subject: Re: [PATCH] drm/sun4i: mixer: Disable layers of detached planes
Date: Thu, 10 Dec 2026 20:17:43 +0100
Message-ID: <nkq2Y-6HRFC-noSo_aQAgA@gmail.com>
In-Reply-To: <bec35b18caaf6ae11c56ca49e2bbd7666a9f6367.1796256748.git.daniel@makrotopia.org>
References: <bec35b18caaf6ae11c56ca49e2bbd7666a9f6367.1796256748.git.daniel@makrotopia.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset="utf-8"
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261210_111747_710503_25D79AA4 
X-CRM114-Status: GOOD (  27.80  )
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
X-Spam-Status: No, score=-18.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Daniel,

Dne =C4=8Detrtek, 3. december 2026 ob 15:38:42 Srednjeevropski standardni =
=C4=8Das je Daniel Golle napisal(a):
> Since commit fc9b4e3b78d9 ("drm/sun4i: mixer: Move layer enabling to
> atomic_update"), only the atomic_update() of a plane disables its layer.
>=20
> The driver commits with drm_atomic_helper_commit_tail_rpm(), which skips
> the planes of an inactive CRTC, so a plane detached while its CRTC is
> off keeps its layer enabled. When the CRTC is enabled again, that layer
> scans out the last framebuffer of the plane, which userspace has freed
> by then; on H616 this shows as a flood of IOMMU page faults and a
> corrupted picture. Disable the layer of every plane which
> sun8i_mixer_commit() finds disabled.
>=20
> Fixes: fc9b4e3b78d9 ("drm/sun4i: mixer: Move layer enabling to atomic_upd=
ate")
> Signed-off-by: Daniel Golle <daniel@makrotopia.org>

thanks for looking into this. The regression from fc9b4e3b78d9 is real,
but I don't think this fixes it fully.

Sashiko's first point is correct and matches what I measured on H616:
sun8i_mixer_commit() runs from atomic_flush(), which with
drm_atomic_helper_commit_tail_rpm() comes after the TCON and the whole
encoder/bridge chain were enabled. The mixer scans out the stale layers
until then (and on DE2/DE3 until the next double-buffer latch). I see
page faults for several frames after each CRTC enable with the disable
done at commit time.

There is a second source: the mixer keeps fetching the interrupted
frame for a few ms after the TCON is disabled, which faults once the
framebuffer is unmapped. I see that on H6 and H616 and only a mixer
reset after the TCON is off gets rid of it.

I have drafted something that works, but it depends on many other
reworks here:
https://github.com/jernejsk/LibreELEC.tv/blob/7d00407ccca0/projects/Allwinn=
er/patches/linux/0249-drm-sun4i-mixer-Don-t-scan-out-stale-layers.patch

If you want, you can take that idea and rework it for current tree.

Best regards,
Jernej

> ---
> Disclosure: Issue found by LLM after being observed on real hardware;
> LLM has also proposed the fix.
>=20
>  drivers/gpu/drm/sun4i/sun8i_mixer.c    | 13 ++++++++++++-
>  drivers/gpu/drm/sun4i/sun8i_ui_layer.c |  2 +-
>  drivers/gpu/drm/sun4i/sun8i_ui_layer.h |  1 +
>  drivers/gpu/drm/sun4i/sun8i_vi_layer.c |  2 +-
>  drivers/gpu/drm/sun4i/sun8i_vi_layer.h |  1 +
>  5 files changed, 16 insertions(+), 3 deletions(-)
>=20
> diff --git a/drivers/gpu/drm/sun4i/sun8i_mixer.c b/drivers/gpu/drm/sun4i/=
sun8i_mixer.c
> index dbde80b320808..9e8b43a0c622e 100644
> --- a/drivers/gpu/drm/sun4i/sun8i_mixer.c
> +++ b/drivers/gpu/drm/sun4i/sun8i_mixer.c
> @@ -251,6 +251,14 @@ int sun8i_mixer_drm_format_to_hw(u32 format, u32 *hw=
_format)
>  	return -EINVAL;
>  }
> =20
> +static void sun8i_layer_disable(struct sun8i_layer *layer)
> +{
> +	if (layer->type =3D=3D SUN8I_LAYER_TYPE_VI)
> +		sun8i_vi_layer_disable(layer);
> +	else
> +		sun8i_ui_layer_disable(layer);
> +}
> +
>  static void sun8i_mixer_commit(struct sunxi_engine *engine,
>  			       struct drm_crtc *crtc,
>  			       struct drm_atomic_commit *state)
> @@ -287,8 +295,11 @@ static void sun8i_mixer_commit(struct sunxi_engine *=
engine,
>  				 plane->base.id, layer->index, layer->overlay,
>  				 enable, zpos, x, y, w, h);
> =20
> -		if (!enable)
> +		/* a plane detached while the CRTC was off missed atomic_update() */
> +		if (!enable) {
> +			sun8i_layer_disable(layer);
>  			continue;
> +		}
> =20
>  		/* Route layer to pipe based on zpos */
>  		route |=3D layer->index << SUN8I_MIXER_BLEND_ROUTE_PIPE_SHIFT(zpos);
> diff --git a/drivers/gpu/drm/sun4i/sun8i_ui_layer.c b/drivers/gpu/drm/sun=
4i/sun8i_ui_layer.c
> index cf66f676824e6..97c2cb0ae548e 100644
> --- a/drivers/gpu/drm/sun4i/sun8i_ui_layer.c
> +++ b/drivers/gpu/drm/sun4i/sun8i_ui_layer.c
> @@ -26,7 +26,7 @@
>  #include "sun8i_ui_scaler.h"
>  #include "sun8i_vi_scaler.h"
> =20
> -static void sun8i_ui_layer_disable(struct sun8i_layer *layer)
> +void sun8i_ui_layer_disable(struct sun8i_layer *layer)
>  {
>  	u32 ch_base =3D sun8i_channel_base(layer);
> =20
> diff --git a/drivers/gpu/drm/sun4i/sun8i_ui_layer.h b/drivers/gpu/drm/sun=
4i/sun8i_ui_layer.h
> index 1581ffc6d4e5c..3ff972ef5225b 100644
> --- a/drivers/gpu/drm/sun4i/sun8i_ui_layer.h
> +++ b/drivers/gpu/drm/sun4i/sun8i_ui_layer.h
> @@ -55,4 +55,5 @@ struct sun8i_layer *sun8i_ui_layer_init_one(struct drm_=
device *drm,
>  					    int index, int phy_index,
>  					    int plane_cnt,
>  					    const struct sun8i_layer_cfg *cfg);
> +void sun8i_ui_layer_disable(struct sun8i_layer *layer);
>  #endif /* _SUN8I_UI_LAYER_H_ */
> diff --git a/drivers/gpu/drm/sun4i/sun8i_vi_layer.c b/drivers/gpu/drm/sun=
4i/sun8i_vi_layer.c
> index 6b19fafd50ad3..28c5b1c2b80af 100644
> --- a/drivers/gpu/drm/sun4i/sun8i_vi_layer.c
> +++ b/drivers/gpu/drm/sun4i/sun8i_vi_layer.c
> @@ -20,7 +20,7 @@
>  #include "sun8i_vi_layer.h"
>  #include "sun8i_vi_scaler.h"
> =20
> -static void sun8i_vi_layer_disable(struct sun8i_layer *layer)
> +void sun8i_vi_layer_disable(struct sun8i_layer *layer)
>  {
>  	u32 ch_base =3D sun8i_channel_base(layer);
> =20
> diff --git a/drivers/gpu/drm/sun4i/sun8i_vi_layer.h b/drivers/gpu/drm/sun=
4i/sun8i_vi_layer.h
> index 29cc5573691f9..53bb0c58cc879 100644
> --- a/drivers/gpu/drm/sun4i/sun8i_vi_layer.h
> +++ b/drivers/gpu/drm/sun4i/sun8i_vi_layer.h
> @@ -60,4 +60,5 @@ struct sun8i_layer *sun8i_vi_layer_init_one(struct drm_=
device *drm,
>  					    int index, int phy_index,
>  					    int plane_cnt,
>  					    const struct sun8i_layer_cfg *cfg);
> +void sun8i_vi_layer_disable(struct sun8i_layer *layer);
>  #endif /* _SUN8I_VI_LAYER_H_ */
>=20
> base-commit: 0810bd27d7bbccb4f579f1fbb1afc98687c4c7c3
>=20





