Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9AFA0606A327
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 30 Nov 2026 09:20:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=2A2OzGt6;
	dkim=pass (1024-bit key) header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=WN87dl+J
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:Cc:To:Subject:Message-ID:Date:From:In-Reply-To:References:
	MIME-Version:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=IrP1GHjOnpCInSljoBvTivypZJ7IvL13FW+ryBJrqoA=; b=2A2OzGt6U1dpki
	YDWXevuw1N+mArOJY/U8L4v3e+9UY8ehfTe4td/vEX0ETXVZ4B8ZccP9fNahl+AwoOm0WOe+0CqXc
	nbYA698UMG1Z09YrOulOD8aoFfnFDYBtuzgPeT3IeB5XvkbHzk1DCvinJjNAJ5qN6OVTQdpmSbZvH
	+pfahCrca1fvsmkhHAmo7vcBWqf38alLH/aP4YWntst3g0sXZ9OU5Lzb1RIZGPiWRz7aM6wMxPK8u
	Cgu8NmaQOsW1hnx1qYu4ds2v9v+uwCOWePO3AVDXNsPCerVc8dPsvB5UiajfDIZs4nww1zzAvl39r
	zhpKhUi7fzr/VgiyTnHg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXxYP-00000003urc-1x90;
	Mon, 30 Nov 2026 09:20:09 +0000
Received: from mail-yw1-x112b.google.com ([2607:f8b0:4864:20::112b])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXxYM-00000003uqR-1FTw
	for linux-arm-kernel@lists.infradead.org;
	Mon, 30 Nov 2026 09:20:08 +0000
Received: by mail-yw1-x112b.google.com with SMTP id 00721157ae682-8b4cc793704so81516587b3.2
        for <linux-arm-kernel@lists.infradead.org>; Mon, 30 Nov 2026 01:20:05 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796030405; cv=none;
        d=google.com; s=arc-20260327;
        b=m/F6yYIo9dUsTt7sbH2PnAlwKS4W9LufN9dC7jDfzUs+89uzIY1Ez1vVHCy/uKQBGJ
         h2JjSzRmbCZagozbdDc22yZI+C408p4lcoJCy2v7ICub2tERnOwMbyn0kiuPiOG4CpD5
         DBc9QPz2N/75QWqoAVN7BpO3il29KY0QRs+g972QXnlYvztt6IKGbok8ZGMfiTbAtAaN
         G/gtFTmZancw2YYkneAPDmVysSs8k5y/yko2ZopzaCUeQ8LCyThXKbqYbTYkUMuKfr/D
         Mv0wPWXYYwusCbqV6+MhPfXzWNNzTLK+gavFoPJKDFVN3U3oygLRRkxF4kYfvuPOdVfy
         wovw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=IrP1GHjOnpCInSljoBvTivypZJ7IvL13FW+ryBJrqoA=;
        fh=Z5herUp6oa3CW9vW536AA/J2/Omg9C6a9BfE3oB6XS4=;
        b=q3eZe0qVOj2fg4GksN5WgfaWVE+RuZ6r/PhxZh7nEWb7jyKp4WwAuRyrRBT+/1VMs0
         TG54eXoyYbB5Rm862gEcZ7qGfVLcfEkUtX+hkZzHztEIaKtvJ2QYzPfvozuaXcDYgJLq
         5CUzvglRApSsYTrZ+pyPVbyFUVpLGe8kXDJCBaX3ipV3MbS0fLDLnzC6/L4R0RKmT9wO
         2Masx8IwtP+FmBMYmO0WJ0QYs8Gdm2nXqxdUs6tbowVGsFFkG2CiA1UHN54/7e1v21Wv
         WLd0jitlDSNscfQ2fAiAHAZk2Hd7cNjCH/6VJ19sbDt/nPZKgxlcZGbBJ5WEa7hLJRIS
         +UzA==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chromium.org; s=google; t=1796030405; x=1796635205; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=IrP1GHjOnpCInSljoBvTivypZJ7IvL13FW+ryBJrqoA=;
        b=WN87dl+JjP3eOAyzI7FPa+DXAEjPCblI20+WfP7fb1azJJNVobobKb8/edxIJthCY7
         Vo+u0b/83wMibUtEzQH1aK4XlhN/JHKk58bm4F8KuzfyT6I+oKW8BpDNSyocxB93Qnt1
         DIgTIh9lA2cFGwCcnniTfPxodX/Q8LBscy5DA=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796030405; x=1796635205;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=IrP1GHjOnpCInSljoBvTivypZJ7IvL13FW+ryBJrqoA=;
        b=T3brhFM4ljhBcXG9KOKFOOgU2WHDzBWciv8SlLRkbjo5mTpLB0UnnTmTtOzpcXk0bZ
         p5gK409IlYZVJj5zkxr0vKmSR4a8oqmWX+iNkfU+H393XueUzNSNN9p1cTqv/GiNsrP0
         90sUvZaJJeDmuWH/rUBTiFPpGdA6UN7yeTjGVVP+DlATYHcVXnSpfzH7gSBoNZ8mmuhy
         SgTRlN8xqwjFJLj5FR/59ZuMpECTxkGadHPhFHlWf2Wyg9T2CpArg83Z1fGvhEYx7BVm
         MuUDnbb5Gnh30n1DpcdqNbUUlAjwGIIibYNQCqzvEb1Tk8g4Zc7uI4HaaU5sTR1+srp0
         1zUA==
X-Forwarded-Encrypted: i=1; AL+hErEbJ5FBfd9FMDM1Lp5SaNeTvK06b2V63Zr1qx6JWEuW09LXk45tP4DLGhFWkH7pTZmZ89qX/GV/+9xdXCtr+iLW@lists.infradead.org
X-Gm-Message-State: APuU4Z/+vCkX710J4v9CaRhzQhj2Jq3lNjyN3sbXMDn0qVPMoHfo4YrC
	GMAbSVat8w4sJKu8sXkZRUc6C2T+4PbDCFgtYedvMMIZkCRUWnxHw2gX1QDSuR8xyi6Et5qD6HY
	yoAazZdE7p6IzteLTYlz7Sjn8zHByMk9Q9skj6KjB/aovb0f2z/pqlg==
X-Gm-Gg: AZFdTZfwrtUCMl4HFemRp1JKAqyonPUfVUM12sKnXCQRwzWsW8IgWZTQ2WcYSuHaR03
	pVi0kLvrn/z46Cm4YXoQU0ncBtlT55WN0EX0dgSFYJv2H+lYv2MUUVYOAx6IqFohXLg1LMUipQD
	ngjVsfpQhS6BRl/RXJDyyXmF52MaHb6uzYTrQUxB+bHDns487wiryEjubTwirU/9Joz81uJJUDS
	r16H4QhFT9HWzt5c0SvKFvw6xB3orxPcjRPzVF8gQJqr5jUtfyTfn/AhCHV5vLacN+y9GRNrekN
	j9xLTAdqaOJdZKROUEosCFtR0yXtSUSB/aqrqHAsxGBj3WZ7LTyawNaYUHq1lvOQ6hh2hfENLFw
	Mr+nxxCh7AIen6hl4d1XIucZC6+XEFtgUk9eCxYhJIZ5YqSlJGoJPWVSJKmX87ELuGvE=
X-Received: by 2002:a05:690c:6b13:b0:8b4:fae5:191 with SMTP id
 00721157ae682-8b5204f1269mr117346607b3.56.1796030404848; Mon, 30 Nov 2026
 01:20:04 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261119035113.4046607-1-wenst@chromium.org>
In-Reply-To: <20261119035113.4046607-1-wenst@chromium.org>
From: Chen-Yu Tsai <wenst@chromium.org>
Date: Mon, 30 Nov 2026 17:19:53 +0800
X-Gm-Features: Aa3M54qRFszc3NOm6sKoeevfYgJQchZcsvoOb-1Z7Fr4FYxXMRtceJwUAtrc4vE
Message-ID: <CAGXv+5Ev6fRMzYLwUULT__jih5kMDmn7yndj26PODyZo826s3Q@mail.gmail.com>
Subject: Re: [PATCH v2] arm64: dts: mediatek: mt8173-elm: Clean up unused
 MT6397 regulators
To: Matthias Brugger <matthias.bgg@gmail.com>, 
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>
Cc: linux-mediatek@lists.infradead.org, devicetree@vger.kernel.org, 
	linux-arm-kernel@lists.infradead.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261130_012006_815097_40AB8C19 
X-CRM114-Status: GOOD (  23.06  )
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
X-Spam-Status: No, score=-15.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=unavailable
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi,

On Thu, Nov 19, 2026 at 11:51=E2=80=AFAM Chen-Yu Tsai <wenst@chromium.org> =
wrote:
>
> Several MT6397 (MT6391) PMIC regulator nodes in mt8173-elm.dtsi are
> not actually used on either Elm or Hana according to the board
> schematics. They may have been copied from the EVB dts.
>
> - buck_vgpu: Output pins are unconnected; GPU power is supplied by an
>   external DA9212 buck regulator instead.
> - ldo_va28: Only connected to a decoupling capacitor for the PMIC's
>   internal audio codec and fuel gauge ADC blocks, both of which are
>   unused as both boards use an external ALC5650 codec and EC-managed
>   smart battery.
> - ldo_vgp4: Only routed to a test point on Elm and an unpopulated
>   resistor on Hana.
> - ldo_vibr: Output pins are unconnected.
>
> Keep these regulator nodes in place so that the regulator core still
> considers them constrained and can disable any unused rails left on at
> power-up (such as ldo_va28), but drop all their properties and unused
> labels. This is meant to preserve prior behavior.
>
> Checking the regulator nodes against the schematics, drafting the change
> and reviewing it were done by an agent. Manually tested on a Hana
> (Telesu) device.
>
> Reviewed-by: AngeloGioacchino Del Regno <angelogioacchino.delregno@collab=
ora.com>
> Signed-off-by: Chen-Yu Tsai <wenst@chromium.org>
> ---
> Changes since v1:
> - Rebased (so "arm64: dts: mediatek: mt8173-elm-hana: Unmark trackpad
>   supply as always-on" is not applied)

A reminder to take this patch so it lands with the other cleanups already
merged.

>  arch/arm64/boot/dts/mediatek/mt8173-elm.dtsi | 26 ++++++--------------
>  1 file changed, 8 insertions(+), 18 deletions(-)
>
> diff --git a/arch/arm64/boot/dts/mediatek/mt8173-elm.dtsi b/arch/arm64/bo=
ot/dts/mediatek/mt8173-elm.dtsi
> index 1b8f1b6fd788..ac5e9e387294 100644
> --- a/arch/arm64/boot/dts/mediatek/mt8173-elm.dtsi
> +++ b/arch/arm64/boot/dts/mediatek/mt8173-elm.dtsi
> @@ -988,12 +988,8 @@ mt6397_vcore_reg: buck_vcore {
>                                 regulator-always-on;
>                         };
>
> -                       mt6397_vgpu_reg: buck_vgpu {
> -                               regulator-name =3D "vgpu";
> -                               regulator-min-microvolt =3D < 700000>;
> -                               regulator-max-microvolt =3D <1350000>;
> -                               regulator-ramp-delay =3D <12500>;
> -                               regulator-enable-ramp-delay =3D <115>;
> +                       buck_vgpu {
> +                               /* unused */
>                         };
>
>                         mt6397_vdrm_reg: buck_vdrm {
> @@ -1017,8 +1013,8 @@ mt6397_vtcxo_reg: ldo_vtcxo {
>                                 regulator-always-on;
>                         };
>
> -                       mt6397_va28_reg: ldo_va28 {
> -                               regulator-name =3D "va28";
> +                       ldo_va28 {
> +                               /* unused */
>                         };
>
>                         mt6397_vcama_reg: ldo_vcama {
> @@ -1079,11 +1075,8 @@ mt6397_vgp3_reg: ldo_vgp3 {
>                                 regulator-enable-ramp-delay =3D <218>;
>                         };
>
> -                       mt6397_vgp4_reg: ldo_vgp4 {
> -                               regulator-name =3D "vgp4";
> -                               regulator-min-microvolt =3D <1200000>;
> -                               regulator-max-microvolt =3D <3300000>;
> -                               regulator-enable-ramp-delay =3D <218>;
> +                       ldo_vgp4 {
> +                               /* unused */
>                         };
>
>                         mt6397_vgp5_reg: ldo_vgp5 {
> @@ -1101,11 +1094,8 @@ mt6397_vgp6_reg: ldo_vgp6 {
>                                 regulator-always-on;
>                         };
>
> -                       mt6397_vibr_reg: ldo_vibr {
> -                               regulator-name =3D "vibr";
> -                               regulator-min-microvolt =3D <1300000>;
> -                               regulator-max-microvolt =3D <3300000>;
> -                               regulator-enable-ramp-delay =3D <218>;
> +                       ldo_vibr {
> +                               /* unused */
>                         };
>                 };
>
> --
> 2.56.1.708.g77570a6a1d-goog
>

