Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8298E606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Wed, 23 Dec 2026 18:53:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=VA1NKtnk;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Da6KuJl5
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:Cc:To:Subject:
	Message-ID:Date:From:In-Reply-To:References:MIME-Version:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=r88DmF9jCBfe6V4iDejz22PjnRvwrA9RzODp6w3NDFA=; b=VA1NKtnkdHZTIGjIfmn4wtS7jI
	HLAJ4InbMQ0ZXT/Ydha7STMK2DxUdpnhaA5+WBN5nQR3PNk6ZRUg1oPsAIdgarY25S9tWPh7Dm4Ln
	SloaW38BEyBDdjQY8v4F/LHcPjkJ3GMnfV56PPGwAEb0q3rXe1QJOxHUSRksDz4XCgcEXQ9HGFTG1
	KsA0zINgfHRP5HFq7/orkmMbgJk1EMcHG+Dm7RKuSKD0FKBEpw89D1Ya94Nk+v11RxnpmyZwnAVcQ
	/oXqlEezAhPGhx3FfDCG94li1L4L7kkO6g61VCgX6nYxBU3+58lH2P3sHRNzYl8zhfITwlQs4YENG
	rmBVWw7Q==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgRT5-0000000E0gu-0CgF;
	Wed, 23 Dec 2026 18:53:43 +0000
Received: from mail-pf1-x42b.google.com ([2607:f8b0:4864:20::42b])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgRT0-0000000E0fu-0WWz
	for linux-arm-kernel@lists.infradead.org;
	Wed, 23 Dec 2026 18:53:39 +0000
Received: by mail-pf1-x42b.google.com with SMTP id d2e1a72fcca58-8b271e573adso1031477b3a.2
        for <linux-arm-kernel@lists.infradead.org>; Wed, 23 Dec 2026 10:53:37 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798052017; cv=none;
        d=google.com; s=arc-20260327;
        b=aP37nIoW7sX6d0TlilNknhhUaaa7TlfGky/7fQWnmBH1VtzMnU6esOvLqSVzKUYZVB
         JpXb5VD8MRrAAElzXKOBm2i0XGPFmTeCzbbbQDnRkG1Z0ZGRf7/kBOl/Yaoj5tQay/9+
         a4ZyCPL6KcsNwm4fHQCytJZojJyWgd+J9MqrO/Xe1pfnp5g/hMUcDGnqJ+RblJgEQeGs
         1DtUw1FSr6Vz4BCNOuqrj9RpIoK/LHZC0s3vc1EVddqBhYjVAv7c/WOt9wAhBqshLEJN
         534GqKta9FtYHtJGOxq14c2nvnhYLjqGM4KHIjE0HgZVjqMAZunr9hfCEw1Mdqz7ZuJ2
         bIvw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=r88DmF9jCBfe6V4iDejz22PjnRvwrA9RzODp6w3NDFA=;
        fh=Vq0A9YsoYzq5hOGJQXwmmQOR/GRFQDKpyMv0CSjrxew=;
        b=M0ty0ep5CLMQETfibL9uuWNgpqP6TC2+c7wcpPwRgwTzt7MP5psUPgnrjaMC/hhIqg
         SeDmRnEjHIo4XZ2/dO0psaCWG0OMtDVK3CN9LTFNHDbdps+BQkQCxF0FNt0+cbKbRROp
         DxnqPROG6qk/6jj4RcPzyi2Otx7DKCe6gsTkPYUS3VjWImnutFewCd6nY/57HwEEdpBg
         pbz/HnhmR8Pln64Ljrc17mXwYQ6FDtW4RFIvpy6+XD28uABzLYC0FNA7nSk+WkbuCEDP
         NvzBbxoVzOhXNkwVrvce6dGqlhWeGhKhx2c45CoafEd2TlWAJi/wpUUcVhVEzdZs2gc5
         /+IA==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798052017; x=1798656817; darn=lists.infradead.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=r88DmF9jCBfe6V4iDejz22PjnRvwrA9RzODp6w3NDFA=;
        b=Da6KuJl5tCvCM3Em+BMUVnt48jmkLcgc/r7/Wq3mQwxiD9SMkfUa0pL6S0Lpa/7y6i
         Als1xiobqs95Ae/quHZuxrndQxgEubGs2qgUowTW4wXN5sqjpvSUtV86LfXSUuRrKRph
         3u+ONtMO21Rh1hN5LOURl7KF0t1YrCxBAOS75YDsFoa6NU9rxrDNNkoKGeJSw7AGOYI7
         BJayUynJ2N65uLQd4sizkgq0qrIq+OyAKTP/O2WF9XcdSO5odjGEAJ8PsU4ohoiZPDBG
         wruK5d8Jr6k9BVQUlWbAE1hDxmdPm48B88NDA0PtnNMFaPt1C0eoT/AEnPLsc8o1m1ju
         eGMw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798052017; x=1798656817;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=r88DmF9jCBfe6V4iDejz22PjnRvwrA9RzODp6w3NDFA=;
        b=Nmfl3gpebEtlyU5a0cvlYSbJLf7eaauibFUmTuLXjnP9y41BQFGA2OXL4OF+dPJ8vH
         YJr38YaalDTM0fxibm/CmPLKObPi7wQqbLUT0JfSuIH4OBGUjkqBb6qHy34hbvW/a137
         zw0M9q9qyqyvym4YD5iNfMAxGR3+5LZehmCVw23F8kis0Ato0RGccYqhYG7RjupKYVfi
         +u7Bl2+xYh4pLJ6z4ByaKmvX5AFdoVXxxy3U4+VwjNskAienHUucABPRTwC6BYlSiLU5
         aZyCqgdGIK+0ogkqSvVJD+pdBNs3SP58BJWS1KFmE3slh499RnZKGstxfQqmuCSonVxa
         Nqvg==
X-Forwarded-Encrypted: i=1; AL+hErG4RFq/kELnZKn9fYEVbtvfbLrObfPiMVlqmOgcn+dFEw/jEnpGFW25G06UPSyJDUxeli2+wG0837+Snpq7XC7x@lists.infradead.org
X-Gm-Message-State: AB4q+uEqg9tkJCVA1rejZSHJLsXEs82Gcp1r5U77BZUAFhc4OPJ8LhNw
	Um3Wb6kPUmZMkkl671o7kv8rYGe+iUihGGuUP0C9Q96ixrw5rYiw5xSr7A47hth8fh3Ge1WVe1c
	ivd9cGWtkgsUoCDvLHsoo6FFZ/keZCF4=
X-Gm-Gg: AZFdTZfnREplbM3z/L87HY42M1WBlbaXoWZIn/fgTDi9V9EpKhKU9C4bEb9E4H6dxAW
	gyiZLTTJ7b+kVsNLytS3cKdA/3SsE7QGKNXPyiivadk1lHz5sFi7Z0WCm51N2oUdOCxD0J4CTox
	gK7lAzMKcEBnyxHkId8NA42yiMbPT5+H+ggEQBJMvp63njgtmUdHqc6GepkYJx248pFdIkKoTbR
	qEE+/qLe47VWpJ0SAMo7aIKauVY/VD8dESXqyZIU5dZel4CpWZMV+3teHOhh8XMv4piqMF1adPW
	+E+VvSh0+yp85/rHketKs7LMctEOgKVugFKlMOhnUtTyVjU8XGWBkn6RQJK4v07Za+GWaVR0TGJ
	1N8XqgJjo8DjLBjzXTwDEbxPlHrBKvzFUHzCvxApwDwQzNMWF+/aSzNXnG4BUcabQq/SdDtylfO
	NgGh5sMZifx38sY7jw6Iz7pF2fT5Lw3FULC7ttH+L3iZ1Xa4Q5gYV78KBo4tLSrRyozwNsQWbol
	fcRqUY82ALVGeDPZJHGzuekhh2+YfrdmV1XuA==
X-Received: by 2002:a05:6a00:288c:b0:8f2:50bc:d284 with SMTP id
 d2e1a72fcca58-8f274dadf44mr5540357b3a.52.1798052016580; Wed, 23 Dec 2026
 10:53:36 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261201-dw-hdmi-qp-bridge_attach-v2-0-a00c3e230898@gmail.com>
 <20261201-dw-hdmi-qp-bridge_attach-v2-1-a00c3e230898@gmail.com> <t2Q4iuKtTVe_1xb2exldCg@collabora.com>
In-Reply-To: <t2Q4iuKtTVe_1xb2exldCg@collabora.com>
From: Joachim Eastwood <joachim.eastwood@gmail.com>
Date: Wed, 23 Dec 2026 19:53:24 +0100
X-Gm-Features: Aa3M54qT83zu-G6IY9fKqgQoLIfVQu5J2Sy4ZWQExTn0mU55dQ2jjB7Zrv2wQHs
Message-ID: <CAPSPb=sSLJLyg63U4X4W7Ar2HmF26-xmBeNfY9sCkj+g6DanWg@mail.gmail.com>
Subject: Re: [PATCH v2 1/4] drm/bridge: synopsys: dw-hdmi-qp: Propagate the
 bus format to the bridge input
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
X-CRM114-CacheID: sfid-20261223_105338_199319_74CFAD73 
X-CRM114-Status: GOOD (  22.72  )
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

Hi Nicolas,

On Wed, 23 Dec 2026 at 18:07, Nicolas Frattaroli
<nicolas.frattaroli@collabora.com> wrote:
>
> On Tuesday, 1 December 2026 17:34:41 Central European Standard Time Joachim Eastwood via B4 Relay wrote:
> > From: Joachim Eastwood <joachim.eastwood@gmail.com>
> >
> > Propagate the output format to the input, so the negotiated format is
> > available no matter what follows the bridge.
>
> Why? Wouldn't the MEDIA_BUS_FMT_FIXED case already handle this case?

This is error I got without drm_atomic_helper_bridge_propagate_bus_fmt:

[drm:drm_atomic_helper_check_modeset] [CRTC:83:video_port0] needs all
connectors, enable: y, active: y
[drm:drm_atomic_add_affected_connectors] Adding all current connectors
for [CRTC:83:video_port0] to 00000000bb6b4cd1
[drm:drm_atomic_add_affected_planes] Adding all current planes for
[CRTC:83:video_port0] to 00000000bb6b4cd1
[drm:drm_atomic_add_encoder_bridges] Adding all bridges for
[encoder:84:TMDS-84] to 00000000bb6b4cd1
[drm:drm_atomic_get_private_obj_state] Added new private object
0000000065d096b1 state 00000000558f815d to 00000000bb6b4cd1
[drm:drm_atomic_get_private_obj_state] Added new private object
00000000903ba0d9 state 00000000e0a09c87 to 00000000bb6b4cd1
[drm:drm_atomic_bridge_chain_check] Found bridge chain ending with bus
format 0x1018
[drm:drm_atomic_helper_check_modeset] [ENCODER:84:TMDS-84] check failed
[drm:drm_atomic_check_only] atomic driver check for 00000000bb6b4cd1 failed: -22
[drm:drm_atomic_commit_default_clear] Clearing atomic state 00000000bb6b4cd1
[drm:__drm_atomic_commit_free] Freeing atomic state 00000000bb6b4cd1

Note that the HDMI failure on the H96 has been resolved by fiddling the pinctrl
settings. See [1].

So if you think these patches for dw-hdmi-qp is useless, please don't spend any
time on. I know the drm maintainers are swamped with patches already.

[1] https://lists.infradead.org/pipermail/linux-rockchip/2026-December/082517.html

best regards,
Joachim Eastwood



> > There is no functional
> > change when dw-hdmi-qp is the last bridge, as the glue already uses the
> > output format in that case.
> >
> > Signed-off-by: Joachim Eastwood <joachim.eastwood@gmail.com>
> > ---
> >  drivers/gpu/drm/bridge/synopsys/dw-hdmi-qp.c | 1 +
> >  1 file changed, 1 insertion(+)
> >
> > diff --git a/drivers/gpu/drm/bridge/synopsys/dw-hdmi-qp.c b/drivers/gpu/drm/bridge/synopsys/dw-hdmi-qp.c
> > index 9842209288369..eed249aca1e23 100644
> > --- a/drivers/gpu/drm/bridge/synopsys/dw-hdmi-qp.c
> > +++ b/drivers/gpu/drm/bridge/synopsys/dw-hdmi-qp.c
> > @@ -1026,6 +1026,7 @@ static void dw_hdmi_qp_bridge_hpd_disable(struct drm_bridge *bridge)
> >
> >  static const struct drm_bridge_funcs dw_hdmi_qp_bridge_funcs = {
> >       .atomic_get_output_bus_fmts = drm_atomic_helper_bridge_get_hdmi_output_bus_fmts,
> > +     .atomic_get_input_bus_fmts = drm_atomic_helper_bridge_propagate_bus_fmt,
> >       .atomic_duplicate_state = drm_atomic_helper_bridge_duplicate_state,
> >       .atomic_destroy_state = drm_atomic_helper_bridge_destroy_state,
> >       .atomic_create_state = drm_atomic_helper_bridge_create_state,
> >
> >
>
>
>
>

