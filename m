Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A1CDB606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 21 Dec 2026 22:31:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=t6sJjo4I;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=GkZy/bZB
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:Cc:To:Subject:Message-ID:Date:From:In-Reply-To:References:
	MIME-Version:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=b4uTXLFXnoJVOmPIfZoasIz/rrzQth3VzNCLzl6bTf0=; b=t6sJjo4IhVwwl4
	vVVEFjXXL5afpJ8qFWoIO7bZhJN2/cM6+qzDE73t9XdhwDEZpDazQhHxrRtVIzWXrSK54IpAapmJI
	MuQ8Lp19NR9/yl0pWduZZkgQZ0qnmONfz8EsDM+vZN6qTNT0FE6AWKrcKSXGidzq1T7oOvsXFZM8g
	9KvMX9FbHE5kSBr2fTP7+2iwDsgdSKIwy51jKS11Q5GyYIcyt40JY7u9DMZHNms3fu89k5NXtAhzC
	L9xdsWRWWflmokBpeDa+yBL4Xzssm11RD+JAxonU2gx8N+1X0zZt3l3D6uegPNsE1NfLsESEmKwUK
	JCTaiBiEyQz/s7lD7xxg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xflv0-00000009J3h-3Ute;
	Mon, 21 Dec 2026 22:31:46 +0000
Received: from mail-lj1-x22c.google.com ([2a00:1450:4864:20::22c])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xflux-00000009J2k-31dc
	for linux-arm-kernel@lists.infradead.org;
	Mon, 21 Dec 2026 22:31:45 +0000
Received: by mail-lj1-x22c.google.com with SMTP id 38308e7fff4ca-3be8dc1fb92so2434331fa.2
        for <linux-arm-kernel@lists.infradead.org>; Mon, 21 Dec 2026 14:31:43 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797892301; cv=none;
        d=google.com; s=arc-20260327;
        b=li28+9TothQRknLVQv0iHOv4VfvJpKqQ/PS/jFLVVujqcU8KA5Ay4GimeNn0BY4bAY
         dW1fuleDWV2IQYQej4ubL7jknnncgTmes1XjJyAtzLGEwWlBCeCC8KRzv5jgmAufIL9M
         59/opbWrbZ5VaD8Kl9TDNafT32xKt9NBR8DFsRVLeu+tGB3Lgu0ZgMTX+FOPPT6dAgwT
         is8AplISKTuqQqoYVe9yzDJKXFKGjzMWopbMiQSAtqeOZR9RbT9HSauVXowOv1I7QuMg
         YRszjkrUZRCzCjnszNliOIoKXMd7iWxWq9fJf3iI7vRVdxXhjNAqnORPXOUdyjQK20Q0
         /ceQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=b4uTXLFXnoJVOmPIfZoasIz/rrzQth3VzNCLzl6bTf0=;
        fh=Gl1RvJ3GzHDIW3ozj1YKIIMQ+js53LOwo6EwMswmHoc=;
        b=MgcsWTE43qbKpzVUdYOXkVleZEOz9znRwQ3W3Fj6nmvrxscpkYIeAEy2zae1FlMdAq
         Lg2K+R3ocL/26+2woEF/9ST6z3VniA610JCE7uo16CKCgylnf6AuqIPObSix/C8rcNy1
         eiVYPnU84GCjlVhkVly6hNXeHsfqBKaiO6AQT2ugmr2w4EuL/EOqVO3BjNeI6ZZZ2IPc
         qOgvxGuvToTraXi0IqcRdEfwPbfUSzBjRM8mv1vFBfiWoUAUbENOyrI8QqQUYdCxd0XR
         m/OSn+VSc03UCDPsayQZ6Ybq19ditk2cEyj3LPiKXOFWx0IkQIPqZKnNfQwsoUQObmiz
         EH3A==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797892301; x=1798497101; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=b4uTXLFXnoJVOmPIfZoasIz/rrzQth3VzNCLzl6bTf0=;
        b=GkZy/bZBwUjemea7uZObAVKF8S1V6dvghwbUjYF3xNJ5wmPWvBeFtvgp+F/HW1U3hD
         HJ6kE/MijMoUBu2dHHTE3SU53tWW7U3JaoD8jInRgX4QyqcpdR+T/i17MN7i+VGDQIFW
         xktReD/twPsrkema4237xEBh/JTZZD6tItxdltjD+oASW5n/jD4I3fsJkc3tAHQW1L0u
         biOwIkf9BcUqQMQWhI5vn6FGx1/8cTkr9kOOaU5xa8OqUq7o3nk2aGEq2nIIErFZ2CFx
         XwcXYbHz/GrZEoahKu2W9FqPsyeVDag9WZ2gV3JgLah8tAPEQ7Q0Oi99oAY+IIiCJ+kL
         eR/Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797892301; x=1798497101;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=b4uTXLFXnoJVOmPIfZoasIz/rrzQth3VzNCLzl6bTf0=;
        b=Z5OsTsc1kvVRHc9xCZH1T1dOgV+EawkTljiNyVJBURIZ6+aCqjeMuKtTOJj1V4S8H/
         XzoIuJpstk9rwcwOcRGMaVMNWRvl+nSE7zz9D+WsiqVFiEJAal0Q5Jp/mW1GH+3QVp7o
         L/MzE1TPO2A8n7VxjksMqiYkQutE2X8NGUnHkpg+eYNzk1dNbMeEOqqSHodN5sqe7y0k
         oDmTm72iDNW1Lnxru+DzslNSE6WzBOzFX28p3stozluslxgbWTm/aKmfTayHQQQ12r2Q
         R9RVSOHM+ae8OCn5qHNZ44jLAXNHB2OFntfc1gsmHn5Fxm92731+g3sOebFCBkdhByQ4
         66/A==
X-Forwarded-Encrypted: i=1; AL+hErG4QoM81Z5akRKOhgJUhPWkiveuFs/Jaa/x+W4pz8b0bPxO7g8MYLelpbOAfHwJO6Vhj469v+Sw5Ctes0j9GQr9@lists.infradead.org
X-Gm-Message-State: AB4q+uG6FTiaF00RlNFJdSz8m5Jg5jLFRKamYLHOK4j05maVHoW4x5p8
	ZprVDA1mOKJyeq+w40hFlz8P5wHdYxeTcnmf8Obxr6sVd3hAo0mxg0YBBLM1OAEVRDVn0vucCNA
	A8UFqWl7rD5lIw5rq9y/3XwC28r+GZ/Ov+QaMaM0P
X-Gm-Gg: AZFdTZd6J2x9NxvhawlrTz4J05+Wbnamp3ziH1OVTmY66HaGTbPnSZN3iGCoql07yVJ
	9TdCddzcdPSf/BPC9F38yRvWiLwMCFBgKoGFieYbSIUyHbQ10516Ja6/W0uCpI15SotNr+1nLzi
	kSzpXlWiCVS0exHr8bgl/usSJzEYjpYDvmOdh5MSysQVyKy6PT6zAB8DmJ9s5eGSl3j95iJhK3+
	/xpTN31r8414kE6VquNmCtBOHRi9JfSDHQ61XVEI35h5g2sRMIyRLQlw5U69K4Nr4Ujft+A+3s9
	CcSIO0qPgHKKn74XqPqOXbyUoa2U2EFcuIwQsbuD6Hwg9rgXgRSjTtqEuSCPIFLxBh785OZn5rl
	OqC0Xb0Zn+2fPw821aVaquwTcHo+IkHvu26iIrz9qzpZEGrAuv/K1nJXO8YF2B2ubAuDYJwD2OF
	jl3MI7DFDVTgAoslBGbqdEgVoi0JvQyaHNugoK7Ov+4gpSpTFymDDWMHsH
X-Received: by 2002:a05:651c:b08:b0:3b0:277b:5632 with SMTP id
 38308e7fff4ca-3c253f37dbemr380271fa.15.1797892301075; Mon, 21 Dec 2026
 14:31:41 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261012-feat_link_cap-v3-0-7517f4aba0f3@bootlin.com>
 <51ec15feef9a88e460ab6fefc48b5b982f4857c0@intel.com> <dfe3ce17-8153-4cd1-b9df-fe0d61cec9c4@bootlin.com>
 <20261116154931.GA1763340@killaraus.ideasonboard.com> <20261117091117.GA1851633@killaraus.ideasonboard.com>
In-Reply-To: <20261117091117.GA1851633@killaraus.ideasonboard.com>
From: Manasi Navare <navaremanasi@google.com>
Date: Mon, 21 Dec 2026 14:31:29 -0800
X-Gm-Features: Aa3M54ri7kI0B-Z5kRK7HgzeuIXXB0nK4xz2iZBWWBK4Q7B6xN3viOUvGX79HYQ
Message-ID: <CAMNLLoRuiwJiRnYKwCDcffmVSp8i8xp5_S9ZRRmNQmcABfWGeg@mail.gmail.com>
Subject: Re: [PATCH RFC v3 0/8] Add support for DisplayPort link training
 information report
To: Laurent Pinchart <laurent.pinchart@ideasonboard.com>
Cc: Kory Maincent <kory.maincent@bootlin.com>, Jani Nikula <jani.nikula@linux.intel.com>, 
	Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, Maxime Ripard <mripard@kernel.org>, 
	Thomas Zimmermann <tzimmermann@suse.de>, David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
	Rodrigo Vivi <rodrigo.vivi@intel.com>, Joonas Lahtinen <joonas.lahtinen@linux.intel.com>, 
	Tvrtko Ursulin <tursulin@ursulin.net>, Andrzej Hajda <andrzej.hajda@intel.com>, 
	Neil Armstrong <neil.armstrong@linaro.org>, Robert Foss <rfoss@kernel.org>, 
	Jonas Karlman <jonas@kwiboo.se>, Jernej Skrabec <jernej.skrabec@gmail.com>, 
	Luca Ceresoli <luca.ceresoli@bootlin.com>, Chun-Kuang Hu <chunkuang.hu@kernel.org>, 
	Philipp Zabel <p.zabel@pengutronix.de>, Matthias Brugger <matthias.bgg@gmail.com>, 
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, 
	Dmitry Baryshkov <lumag@kernel.org>, Daniel Stone <daniels@collabora.com>, 
	Thomas Petazzoni <thomas.petazzoni@bootlin.com>, Mark Yacoub <markyacoub@google.com>, 
	Sean Paul <seanpaul@google.com>, Drew Davenport <ddavenport@google.com>, 
	Louis Chauvet <louis.chauvet@bootlin.com>, dri-devel@lists.freedesktop.org, 
	linux-kernel@vger.kernel.org, intel-gfx@lists.freedesktop.org, 
	intel-xe@lists.freedesktop.org, linux-mediatek@lists.infradead.org, 
	linux-arm-kernel@lists.infradead.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261221_143143_817219_B226835B 
X-CRM114-Status: GOOD (  47.30  )
X-Spam-Score: -17.6 (-----------------)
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
X-Spam-Status: No, score=-15.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIMWL_WL_MED,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_IN_DEF_DKIM_WL autolearn=no autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you @K=C3=B6ry Maincent  for the RFC patch and thank you @Jani Nikula
 and @Laurent Pinchart  for your feedback here.
I think the effort started here as a requirement for our userspace to
get more diagnostics after the kernel has successfully link trained
after certain fallback.
This is useful to even just pass it to our UI in a diagnostic/debug mode.

So to keep it simple, we would want the link info link rate and lane
count at which the link was trained and as Jani suggested
it would be good to have info like max available bandwidth per
connector exposed to usersapce, this will be far better useful
since the userspace can request a mode based on this rather than
playing a fallback based on atomic check rejections.

Regards
Manasi

On Tue, Nov 17, 2026 at 1:11=E2=80=AFAM Laurent Pinchart
<laurent.pinchart@ideasonboard.com> wrote:
>
> On Mon, Nov 16, 2026 at 05:49:31PM +0200, Laurent Pinchart wrote:
> > On Mon, Nov 16, 2026 at 04:13:52PM +0100, Kory Maincent wrote:
> > > On 11/16/26 14:10, Jani Nikula wrote:
> > > > On Mon, 12 Oct 2026, Kory Maincent <kory.maincent@bootlin.com> wrot=
e:
> > > >> DisplayPort link training negotiates the physical-layer parameters=
 needed
> > > >> for a reliable connection: lane count, link rate, and optionally D=
isplay
> > > >> Stream Compression (DSC). Currently, each driver exposes this stat=
e in
> > > >> its own way, often through driver-specific debugfs entries, with n=
o
> > > >> standard interface for userspace diagnostic and monitoring tools.
> > > >>
> > > >> This series introduces generic helpers, for exposing DP link capab=
ilities
> > > >> and state as standard sysfs entries.
> > > >
> > > > So how did we end up with sysfs here?
> > >
> > > In the first RFC it was in DRM properties. I presented it in the disp=
lay
> > > hackfest in Nice last years. People suggested to use sysfs instead bu=
t
> > > if the need appears later in the development move back to DRM
> > > properties. I first though DRM properties seems better as it is the u=
ser
> > > interface used by distros but I had no strong argument about the chan=
ge
> > > to sysfs, so I moved on to it.
> > >
> > > >> The aim of such development is to guide users to select the most s=
uitable
> > > >> DisplayPort connector for their needs. For example, if you have a =
USB-C
> > > >> hub with lesser capabilities than your computer=E2=80=99s native D=
isplayPort
> > > >> connector (such as HBR2 versus HBR3 support), the system could rec=
ommend
> > > >> connecting high-resolution displays directly to the computer=E2=80=
=99s port
> > > >> instead of through the hub to ensure optimal performance.
> > > >
> > > > I do wonder how all this is supposed to work in more complex real w=
orld
> > > > scenarios, though.
> > > >
> > > > I believe the user primarily cares about *modes*. Which display mod=
es
> > > > can be used with each display/connector pair.
> > > >
> > > > With the low level link information, are you proposing to compute t=
he
> > > > required bandwidth for modes in userspace? I think it's going to be=
 a
> > > > lot of work to compute the bandwidth requirements, taking into acco=
unt
> > > > DP SST vs. MST vs. UHBR and DSC and bit depth and everything, and y=
ou'll
> > > > still miss any driver/GPU specific contraints. Or are you just prop=
osing
> > > > to match the physical characteristics only?
> > >
> > > This is a requirement from Google, yes they want to compute the
> > > bandwidth for modes in the userspace side.
> > > @Manasi could describe in detail how would you implement it?
> > >
> > > > Given all the connectors and displays and their modes on a system, =
you
> > > > could estimate a) for each display, what modes could be used on eac=
h
> > > > connector, and b) for each connector, what modes could be used on a
> > > > display, if connected. From the user POV, they could be shown why s=
ome
> > > > display mode is not available on the current connector, and crucial=
ly,
> > > > on which connector it could be available.
> > > >
> > > > In general, I'm wondering if you're really after higher level
> > > > information, something like "connector max available bandwidth
> > > > with/without DSC", that would more directly map to the user needs a=
s I
> > > > see them than low level link details.
> > > >
> > > > Do you have the userspace somewhere? That's needed for merging UABI
> > > > anyway [1].
> > > >
> > > > [1] https://docs.kernel.org/gpu/drm-uapi.html#open-source-userspace=
-requirements
> > >
> > > I wanted to add it to IGT GPU tools, but I was hopping for community
> > > review on this RFC before the IGT development.
> >
> > Note the following requirement:
> >
> >   The open-source userspace must not be a toy/test application, but the
> >   real thing. Specifically it needs to handle all the usual error and
> >   corner cases. These are often the places where new uAPI falls apart
> >   and hence essential to assess the fitness of a proposed interface.
> >
> > I think think IGT qualifies. An implementation in a desktop environment
>
> I meant I *don't* think IGT qualifies.
>
> > would likely be needed.
> >
> > > >> The new drm_dp_source_set_caps and drm_dp_sink_set_caps helper exp=
ose
> > > >> source and sink training capabilities to userspace via sysfs attri=
butes
> > > >> under dp_link. Finally drm_dp_set_cur_link_params helper is provid=
ed to
> > > >> report current link information at runtime.
> > > >>
> > > >> Three drivers are updated as reference implementations: i915 (dire=
ct
> > > >> connector path), ANX7625 and MediaTek (via the bridge connector fr=
amework
> > > >> using a new DRM_BRIDGE_OP_DP flag).
> > > >>
> > > >> Here is a sysfs example:
> > > >>
> > > >> cur_link_info_dsc            sink_link_caps_nlanes
> > > >> cur_link_info_link_rate      source_link_caps_dsc
> > > >> cur_link_info_nlanes         source_link_caps_link_rates
> > > >> sink_link_caps_dsc           source_link_caps_nlanes
> > > >> sink_link_caps_link_rates
> > > >>
> > > >> 1620000 2160000 2700000 3240000 4320000 5400000
> > > >>
> > > >> 1620000 2700000 5400000 10000000 20000000
> > > >>
> > > >> 5400000
> > > >>
> > > >> This series is rebased on top of drm-misc and may conflict with th=
e
> > > >> current state of the drm i915 tree. Which tree should pick this up=
,
> > > >> given that it mixes core development with driver changes?
> > > >
> > > > For development, please just base your work on top of drm-tip, and =
the
> > > > tree(s) will be sorted out later.
> > >
> > > Oh, ok, thanks you.
>
> --
> Regards,
>
> Laurent Pinchart

