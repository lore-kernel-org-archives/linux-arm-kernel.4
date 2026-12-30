Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AEB6D606A31F
	for <linux-arm-kernel@archiver.kernel.org>; Wed, 30 Dec 2026 16:14:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Ajl5NEZP
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Content-Transfer-Encoding:Content-Type:Cc:To:Subject:Message-ID:Date:From:
	In-Reply-To:References:MIME-Version:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=lJJWANLGu1TJ+qY3L9WPtw3QxvwmdVaTbbImGl9dx98=; b=Ajl5NEZP/HYYg4SzkEaCuk3oUe
	Sz4RxfisMl7DKLlySvIbT39ugaHXYrdGFRPA5+8lc40VM6fxC4Rgi60dr/H6C2KOsGOgcAOHTu5oy
	DobNY6I+eanZ6TdNeT1ngERwoILBvlhYvWYlVrrfPGu1Mf6OPxSucaywguKS45obO5Ki1OxFvs0yX
	V0ZaXwsV7/qSIEg/JnrkBUMy+prxnwimZxS9grrCu1Atp+M1jnCB9O2/7x9smZQSDf4mRmA7fgJj9
	e4yI5zG9JwNt+0ceVF/Vt/j318cQEzAM5aMgzCInTX+hueidQQXNgP45+HJwQ5p51AYfylCP9O8/m
	OzUqNyLg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiwJk-000000061XV-2tmI;
	Wed, 30 Dec 2026 16:14:24 +0000
Received: from mail-yx1-f51.google.com ([74.125.224.51])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiwJh-000000061Wo-3YH3
	for linux-arm-kernel@lists.infradead.org;
	Wed, 30 Dec 2026 16:14:23 +0000
Received: by mail-yx1-f51.google.com with SMTP id 956f58d0204a3-681edb86d64so5224927d50.3
        for <linux-arm-kernel@lists.infradead.org>; Wed, 30 Dec 2026 08:14:21 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798647260; cv=none;
        d=google.com; s=arc-20260327;
        b=D3ZyMyiiCwD/WcCeQL7jKX9L5EctRjm4nYybfW4PzcNu1DCeCv2k8bARDEB/0VtyRn
         PYqUwK54bgeQLXOXSk2hlmsHFHEElu3xD71JFGES/rL/ZcjNsWl8rWeDAG7qUMzh9w9q
         IhwRXXkfi006MN8CIMyhfX0DRdlnSOV7lXgc87fmUkWkR0yG+Dc++T607ACLPLCS4Zdu
         7GSH1pZ2X2wvDqriJmGMyylDjiAUtGrk6WRpgQoYRvRSI6w0Vo+zHajXeWBli7A4uWkJ
         zJSt0HdKj7MefGoGdhCfmnm+XYi2u9UYIsmxa3xzqruX0rMEFsBBTsrvZNKIhvxIIpP0
         FpfQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :reply-to:in-reply-to:references:mime-version;
        bh=lJJWANLGu1TJ+qY3L9WPtw3QxvwmdVaTbbImGl9dx98=;
        fh=P3vK2eW2iej1BUKbCnkdnfsJl6ua0GVNCQwE3M6+C5w=;
        b=aqvHH9E1N6xMLLSbiCoHC524uEjxRF4xS01r+v6AdRjGxmVlabgAEHLcOycSQeIvLr
         EdHdCdHZzNTNiFfBG5DTmHGJ4KwVFNS6kVmE6wdznhNCcenzSKT8/hn+c+EDFgg+DoAQ
         7j/oMCrEgdkHfBsgj3cMX3KqCXCk3/BBXDTsX5iUdP0khbzV+3EWiRsBH/hrGbc42vdv
         nGBSheb2+gd5asMc+Ycg9SmsFBymqxK6eaJxmxExU1v/aXTMnQVG2a2Kfx7HsJuwLhgM
         y8pin3zfnNNHKfLq8WC0tBhm+WdP9Mm3WvBkLG/lDevPW+GFz0XVmhQe0+Eux3gBld6W
         Szmg==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798647260; x=1799252060;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:reply-to:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=lJJWANLGu1TJ+qY3L9WPtw3QxvwmdVaTbbImGl9dx98=;
        b=zRw0O9hjMVKhlec7kKcSM7kts+OHx4J3wwq7RDFm47+WKrRStSHoE1BLGio3P5zBhC
         FlO+s7K5VVXHPJn2NzrDrARZX/enND/CTQADdNbzDI5lAWXpbZMh3s5sJjUM4VdvYb9z
         Dix0rhf2Q2fd+TKVrPppamLR4ilzHXJqLsUi2aUB83kVftOegcAe2rOZ1P9J2QFqdEZw
         O0zCaYXk4Q52mMG+jmj6HXqhljWCL8ufPposoAC/OCo8rxSTCQbwLh7KcY9A24hnOCcu
         ZkX9DNHVVE3UwZkgoGNeHivu7qfHszKQFs9qbpgaYGzzEv9ZQOCh+TV82P8sc3yjDc1R
         FNMQ==
X-Forwarded-Encrypted: i=1; AL+hErGtUw57qd0lOjGf1O6Cclxf3SF40RBBXJ4flfVxY48po0yxZiWy1vYytA3YS/2a7sDYDKdEx9VTqdsDozMo/P+6@lists.infradead.org
X-Gm-Message-State: AB4q+uG8ZkfcOqBYzlo0eZHsMKOpxXTH5SOiZR+sooHd0DhGK7KJ5J63
	biGoZnIK7SFG9BZjqK7phzAxCpoqTg5QVz07zkpIbzUCbGQ807DqYvBWkKhGE32RU0qyAnXOZfP
	jaOLH54+1WZm7jkFMWb6HxiqLXNnqswQ=
X-Gm-Gg: AZFdTZc7u0Qg55r7sMR5BkQ9aRRqc/t47gbhUcSPsPPR0avkMABNuQDIM5DXi8uZTkK
	MNzyNSHjlpiT7/TkeR6MbDTzYfxYmSKa9uubUCwbUEmnzyQ8MbA3uxdyPvw5ooutRTKKg/xRzIl
	DVOY94e67YCxJVMYtTVzhrMXPTAC+PrFz481AMZOZbA/ftgBbQTIoIO/8Zs3eU+8aGYgQYlehlF
	3O6TrGYBOY3twL8JaE4+W/zLv2nI2YXkNv5xibEX4IDw01epZ4RsikwKYxNLk4K7PDn+0MdFMs/
	D43pl7ASviG2y6vh2DvqoBcZ0mdz+aBJzPfuFz2jybPnIOF3kOd6JesZr3bZdOOLmtmjMnv7NrC
	FrBJI4yiiO+tQU8VW2e1MoTqTn3dJM2EYtmIcfy0PmUL3O8K/K1ScElyiBZJ9fWBqEtVzAFKmjX
	Rd0r4Q/CmJBmq9ipJ/sY2KkXJ7jk8P4ajrdZBESu3Cph+5YQ==
X-Received: by 2002:a05:690e:1c1d:b0:680:380a:1125 with SMTP id
 956f58d0204a3-6820eb7da14mr7846288d50.90.1798647259795; Wed, 30 Dec 2026
 08:14:19 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261229-bradfitz-vop2-endpoint-interface-id-v4-0-6810e8ddb453@danga.com>
 <20261229-bradfitz-vop2-endpoint-interface-id-v4-1-6810e8ddb453@danga.com> <20261230-new-sympathetic-frog-b5ddc3@quoll>
In-Reply-To: <20261230-new-sympathetic-frog-b5ddc3@quoll>
From: Brad Fitzpatrick <brad@danga.com>
Date: Wed, 30 Dec 2026 08:14:08 -0800
X-Gm-Features: Aa3M54oSWuZd6pcf8XI-92xzZP3BezXBtm6fvDr_gD6j-lsQ6fcNDqUg2i2lzEw
Message-ID: <CAKPOmqMcSewOktpYhf8qtBgBzbKSAdwoUzisaf6DBuDQW-h_qQ@mail.gmail.com>
Subject: Re: [PATCH v4 1/3] dt-bindings: display: vop2: require the output
 interface id in port endpoints
To: Krzysztof Kozlowski <krzk@kernel.org>
Cc: devicetree@vger.kernel.org, Sandy Huang <hjc@rock-chips.com>, 
	=?UTF-8?Q?Heiko_St=C3=BCbner?= <heiko@sntech.de>, Andy Yan <andyshrk@163.com>, 
	Chaoyi Chen <chaoyi.chen@rock-chips.com>, Damon Ding <damon.ding@rock-chips.com>, 
	David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
	Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, Maxime Ripard <mripard@kernel.org>, 
	Thomas Zimmermann <tzimmermann@suse.de>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Shawn Lin <shawn.lin@rock-chips.com>, dri-devel@lists.freedesktop.org, 
	linux-rockchip@lists.infradead.org, linux-arm-kernel@lists.infradead.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261230_081421_903907_0E4697B8 
X-CRM114-Status: GOOD (  27.12  )
X-Spam-Score: -0.5 (/)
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
X-Spam-Status: No, score=-15.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, Dec 30, 2026 at 12:33=E2=80=AFAM Krzysztof Kozlowski <krzk@kernel.o=
rg> wrote:
>
> On Tue, Dec 29, 2026 at 05:46:47PM +0000, Brad Fitzpatrick wrote:
> > The reg of an endpoint under a VOP2 video port is the output interface
> > id (ROCKCHIP_VOP2_EP_* from include/dt-bindings/soc/rockchip,vop2.h),
> > not an endpoint index. rockchip_drm_encoder_set_crtc_endpoint_id()
> > parses it to decide which interface mux to program, and id 0 is not a
> > valid interface.
> >
> > The NanoPi R3S (RK3566) dts ships its HDMI port disabled with no
> > endpoints, so I wired it up myself and got the vp0 endpoint wrong:
> > reg =3D <0> instead of the interface id. It had passed dtbs_check, but =
at
> > runtime the interface mux was never programmed and instead I was left
> > debugging a mysterious port mux done timeouts and flip_done warnings
> > that look like a VOP2 timing bug.
> >
> > I verified dtbs_check still passes on the 130 in-tree arm64 dtbs with
> > a vop2.
>
> This does not belong to commit msg. It's obvious that you need to test
> the binding, no need to write it.

Dropped in v5.

> >
> > Signed-off-by: Brad Fitzpatrick <brad@danga.com>
> > ---
> >  .../devicetree/bindings/display/rockchip/rockchip-vop2.yaml | 13 +++++=
++++++++
> >  1 file changed, 13 insertions(+)
> >
> > diff --git a/Documentation/devicetree/bindings/display/rockchip/rockchi=
p-vop2.yaml b/Documentation/devicetree/bindings/display/rockchip/rockchip-v=
op2.yaml
> > index 93da1fb9adc47..21a2b1248232a 100644
> > --- a/Documentation/devicetree/bindings/display/rockchip/rockchip-vop2.=
yaml
> > +++ b/Documentation/devicetree/bindings/display/rockchip/rockchip-vop2.=
yaml
> > @@ -112,6 +112,19 @@ properties:
> >          $ref: /schemas/graph.yaml#/properties/port
> >          description: Output endpoint of VP0/1/2/3.
> >
> > +        patternProperties:
> > +          "^endpoint(@[0-9a-f]+)?$":
> > +            $ref: /schemas/graph.yaml#/properties/endpoint
> > +            description: |
> > +              Connection to one of the VOP2 output interfaces. The reg
> > +              value is the interface id, one of the ROCKCHIP_VOP2_EP_*
> > +              defines from dt-bindings/soc/rockchip,vop2.h.
>
> Unfortunately this feels wrong. The endpoing address rather defines
> hardware port on this device side, not the remote.

Reworded in v5.

