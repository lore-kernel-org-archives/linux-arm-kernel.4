Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1C06F606A31F
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 28 Dec 2026 22:00:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=4Vw4xQYQ
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Content-Transfer-Encoding:Content-Type:Cc:To:Subject:Message-ID:Date:From:
	In-Reply-To:References:MIME-Version:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=JWLUK5DoTN3f+VKb+RZHK5pl6xwGevq+buR1Ici3fX0=; b=4Vw4xQYQ3nPP6oXdGKJx/EjwmH
	r2oxX8yXO9LrUDNWze8P09bgq2KITCAYAIXjRAx+sez/MCbetLdGINO0TMbY0esBKZAAEf+TshIL0
	+DKbJRGsAx9D7Lpkv1jftOLyZ+Y11mwkYD3am4A/vVLdp1li79pzYTVup0xLhvY7TthZHjJZ6fXPO
	k3rCW66AbOorzpsMheHJFfF6xVKTNkOEsPyYMsrw6OJ65ZuF6QdJZyxFiyb61SFFBG1REIyFhIjVY
	viGV4DlEsRWBxZE4ZyAaM7e53I69GwfyFJr1CcTdTRGnXv1TT/l9yKjPDTCvNn8nmZ7idAiGkMeM8
	xRDtCtDQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiIlg-00000002wXy-3jYh;
	Mon, 28 Dec 2026 22:00:36 +0000
Received: from mail-yx1-f48.google.com ([74.125.224.48])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiIla-00000002wXC-373a
	for linux-arm-kernel@lists.infradead.org;
	Mon, 28 Dec 2026 22:00:34 +0000
Received: by mail-yx1-f48.google.com with SMTP id 956f58d0204a3-6821040f40bso4101657d50.3
        for <linux-arm-kernel@lists.infradead.org>; Mon, 28 Dec 2026 14:00:29 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798495229; cv=none;
        d=google.com; s=arc-20260327;
        b=ZO+dmWLXSC9zNr6EEACtCOHQUynwzY7g/7ruE4IkYEyxNprNBK+HQ5mQbbVdvh4WU3
         G9i+qXITpii4u3m6GgrFsmiA4ulKdzsoB1SpDe9wW0om615ZjbWTvmo3J+OanQRiZgUn
         itocKRqNxIp3ZlhzP3i3Gc333YpHSVt9+HEfWccmQBeHW/gOdgqRBCoBTZ+XeihKOndL
         PVTdJGhS96eJ4MAlck8lww62f8cNLabKmJwMNq5iaufZVSkcOXTfYFH6qc/3EBl/qVBR
         qOuPsC8fNB4tA/MjxYWtcUy246bAWQTIJQ3oXeR26H462YbnwFdqaVgSOZKk17bTZXdC
         SQaA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :reply-to:in-reply-to:references:mime-version;
        bh=JWLUK5DoTN3f+VKb+RZHK5pl6xwGevq+buR1Ici3fX0=;
        fh=xHPHr7kIbniN56H17aqoGHI/v1HqOc027+ISK8y4ukc=;
        b=HcN6I1VvBdgx2AxM0kDiEhGgKEwbmrvxF57+lztJPdZq8Cy1SX4p+fUnX3NQmxpD6D
         1BpQzWsOJCvSCq35VO4SDmGnok1eSmQDPf++AyMdV/ffrt2ZWlhGxEuGUWBicgUem5CS
         Iw5WZU9u9DYm0Il2D0RPqVTk03QJhk//R45JfrcSAX5jb41C/S+8v6BZNRHQPt+gIcnb
         WdNDqn0HyZ14ceIL0mZFXVVY628xAwaIpd+E2KPWCf4opZQPbz2vfYP6riyHip/llDUO
         rUcI2cG7TyQfXKCc0O5DdcL3/aOPFTcMNJC8I9rMop3KDYu/7XxAdmbhURnjBeogMozY
         k1/Q==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798495229; x=1799100029;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:reply-to:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=JWLUK5DoTN3f+VKb+RZHK5pl6xwGevq+buR1Ici3fX0=;
        b=n7vlcjw1p1lEIGIhM+4z7+hGi5SkGJeyAwhvXS0FTTktw/QoOmiXCxqZdm6lguTV5C
         zW5a+tfdGSQevOZC2SOMQz0P/76Gy2+V72HD9GjUH++L+ataLs7f4ZanRe7SsbpljiTf
         gWZpjNBqjQW749bpI5j4OfbzTvswqgkPF+cBhpWHQ1jE3zOoYKxea3HgvS3bIKdXAp8u
         G5SHFRA+xTtG0ejiSoM6vnaXyjwnOqM6q+GPyFx/SWrXkym6MAioIysjSjaAiZfTL3yJ
         He3bjCEUV2fvhokjYhCxNuDEnuqmSC0iuX74qqDf5HposP6fk+3yRt6SSq671ivrqeoo
         tl9Q==
X-Forwarded-Encrypted: i=1; AL+hErFAshBocsLVVmwvuLh3umyA+YLNKSuwkfNOjRscJ7IEDPqu1aDKITzzkN8TtuySdrsFzFs2G2xOegBofIsFZ7uH@lists.infradead.org
X-Gm-Message-State: AB4q+uEM859pMEPPquS0/CtwTKRtT3Et7DcjB/vYIHeUTxfwBka/C1SH
	Dsa2qpaCMFw7qPiVJJG1mqKJ7bmp7guLMwP8VyUmd1/WeGqEqEAER7qYhFdiZh1qRli2/nyctQu
	7NliaywODjo+npRqrzlXqNcyaZduQYtY=
X-Gm-Gg: AZFdTZeIJTYX0mbnwa28xLEq130TRJHUyT7EUVTJUCS4WeQUgNkpmSJmfapq2RXKSzt
	i8NlcbdSD+43jhQCkmxykIuXi1KRGLqd15DpAgjkxplgoRyVN0uO2ulY/RKq20vmT6hgTYyI0lC
	2ykNh5sI4mLtJN6xOym0sRRSB7nDMDUZfd0MRIleia2OBLjQaO62O+0iQ5+6ac6oZCS1qXMPHsf
	B3eB8UVG3Tm4Zk3x0nGbUg2RWkp/YJfyOD+O7KGcoHubiOJEEr0UHkPjrzD6eOqh1VFaphVUxU2
	S8YVMvDhTauseC2llf5idlnfeljaGjhUb5V8JXvVeqkAQMNL9Vp8Am44bkW7dVnBGHbDIPFAo98
	36S/K5t8Lz+A0uDfNu39W6AhL3jYPP7rzuW+P6J1VwxeiFYcmiUiqOlyWu0P9aGQ/M1vlY4UnIV
	X3GWDkRsKX9jTBG0I8LwRv3HqRHXLvEj1UXat+fyqB12ZDzEOe2SBI+oyTYEkTVxpfqFc=
X-Received: by 2002:a05:690e:128b:b0:682:1040:ea69 with SMTP id
 956f58d0204a3-6821040f627mr4874632d50.139.1798495228573; Mon, 28 Dec 2026
 14:00:28 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261227-bradfitz-vop2-endpoint-interface-id-v2-0-5b0e8bfa7c11@danga.com>
 <20261227-bradfitz-vop2-endpoint-interface-id-v2-1-5b0e8bfa7c11@danga.com> <14db8565-390a-4f6b-8841-db5e9e991a54@rock-chips.com>
In-Reply-To: <14db8565-390a-4f6b-8841-db5e9e991a54@rock-chips.com>
From: Brad Fitzpatrick <brad@danga.com>
Date: Mon, 28 Dec 2026 14:00:15 -0800
X-Gm-Features: Aa3M54pieVlu4RcTgm85otEe9cpue1I0jfdJYnsgwBeYzoqMl9WtOdUfzZs1Z0k
Message-ID: <CAKPOmqNFA12TXr_KGP4eG5y8WoMbtRFwgM5NRJctxbT_EAQOew@mail.gmail.com>
Subject: Re: [PATCH v2 1/3] dt-bindings: display: vop2: require the output
 interface id in port endpoints
To: Chaoyi Chen <chaoyi.chen@rock-chips.com>
Cc: devicetree@vger.kernel.org, Sandy Huang <hjc@rock-chips.com>, 
	=?UTF-8?Q?Heiko_St=C3=BCbner?= <heiko@sntech.de>, Andy Yan <andyshrk@163.com>, 
	Damon Ding <damon.ding@rock-chips.com>, David Airlie <airlied@gmail.com>, 
	Simona Vetter <simona@ffwll.ch>, Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
	Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Shawn Lin <shawn.lin@rock-chips.com>, dri-devel@lists.freedesktop.org, 
	linux-rockchip@lists.infradead.org, linux-arm-kernel@lists.infradead.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261228_140033_704085_62460CD6 
X-CRM114-Status: GOOD (  26.55  )
X-Spam-Score: -1.8 (-)
X-BeenThere: linux-arm-kernel@lists.infradead.org
X-Mailman-Version: 2.1.34
Precedence: list
List-Id: <linux-arm-kernel.lists.infradead.org>
List-Archive: <http://lists.infradead.org/pipermail/linux-arm-kernel/>
List-Post: <mailto:linux-arm-kernel@lists.infradead.org>
List-Help: <mailto:linux-arm-kernel-request@lists.infradead.org?subject=help>
List-Subscribe: <http://lists.infradead.org/mailman/listinfo/linux-arm-kernel>,
 <mailto:linux-arm-kernel-request@lists.infradead.org?subject=subscribe>
Reply-To: brad@danga.com
Sender: "linux-arm-kernel" <linux-arm-kernel-bounces@lists.infradead.org>
X-Spam-Status: No, score=-14.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Sun, Dec 27, 2026 at 5:19=E2=80=AFPM Chaoyi Chen <chaoyi.chen@rock-chips=
.com> wrote:
>
> Hi Brad,
>
> On 12/28/2026 12:14 AM, Brad Fitzpatrick via B4 Relay wrote:
> > From: Brad Fitzpatrick <brad@danga.com>
> >
> > The reg of an endpoint under a VOP2 video port is the output interface
> > id (ROCKCHIP_VOP2_EP_* from include/dt-bindings/soc/rockchip,vop2.h),
> > not an endpoint index. rockchip_drm_encoder_set_crtc_endpoint_id()
> > parses it to decide which interface mux to program, and id 0 is not a
> > valid interface.
> >
> > The NanoPi R3S (RK3566) dts ships its HDMI port disabled with no
> > endpoints, so I wired it up myself and got the vp0 endpoint wrong:
> > reg =3D <0> instead of the interface id. It passes dtbs_check, but at
> > runtime the interface mux is never programmed and the real cause hides
> > behind "Invalid interface id 0 on vp0" followed by port mux done
> > timeouts and flip_done warnings that look like a VOP2 timing bug.
> >
> > I verified dtbs_check still passes on the 130 in-tree arm64 dtbs with
> > a vop2.
> >
> > Signed-off-by: Brad Fitzpatrick <brad@danga.com>
> > ---
> >  .../bindings/display/rockchip/rockchip-vop2.yaml       | 18 ++++++++++=
++++++++
> >  1 file changed, 18 insertions(+)
> >
> > diff --git a/Documentation/devicetree/bindings/display/rockchip/rockchi=
p-vop2.yaml b/Documentation/devicetree/bindings/display/rockchip/rockchip-v=
op2.yaml
> > index 93da1fb9adc47..4805b4a49e7f7 100644
> > --- a/Documentation/devicetree/bindings/display/rockchip/rockchip-vop2.=
yaml
> > +++ b/Documentation/devicetree/bindings/display/rockchip/rockchip-vop2.=
yaml
> > @@ -112,6 +112,24 @@ properties:
> >          $ref: /schemas/graph.yaml#/properties/port
> >          description: Output endpoint of VP0/1/2/3.
> >
> > +        patternProperties:
> > +          "^endpoint(@[0-9a-f]+)?$":
> > +            $ref: /schemas/graph.yaml#/properties/endpoint
> > +            description: |
> > +              Connection to one of the VOP2 output interfaces. The reg
> > +              value is the interface id, one of the ROCKCHIP_VOP2_EP_*
> > +              defines from dt-bindings/soc/rockchip,vop2.h, and not an
>
> > +              endpoint index: the rockchip DRM code parses it to decid=
e
> > +              which interface mux to program. Interface id 0 is not
> > +              valid, and a missing reg parses as 0, so both leave the
> > +              interface never enabled behind a misleading port mux
> > +              timeout.
>
> Please drop these comment.
>
> You don't need to explain what happens if an incorrect value is entered.

Will do.

