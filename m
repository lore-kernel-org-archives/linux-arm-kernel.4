Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 208F1606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Wed, 16 Dec 2026 11:40:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=iALiu31y
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Content-Transfer-Encoding:Content-Type:Cc:To:Subject:Message-ID:Date:From:
	In-Reply-To:References:MIME-Version:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=cPS/EGQ5zX3vKEIu2o7lYFxR7q7zgfxetd1EJu1w6rs=; b=iALiu31yWkuVqaYgLDw18I19MA
	O5x7eWC3wyYwjZ1lxCbNgZfNE49PNwTuHkTVkK0iiKxJHnibOsheuSysw2WXg9cIj+mr56SyWSPN3
	Jr2vLXqhe17pdNTuAZ3Z1wUptuMiP+3wD4ZcN2EsjSRSN/2AUucIdyKU+3Ej0lpgYuuzBvHkp8tBU
	2dP0GKaZpTBUY9EowJmsz2Jz5aA8hG7V8R4l2yQA4Kjizp2T1oIB4K9RpNKeCp6z0h8Qb+KzT/VUE
	N2FhLfX6YdRwtOjOZwyjroiQPeaD3V476I73baiJA6VDSNuVhLpFhRzx/qFdOebBWIVCv4Vob4gaI
	N3beiGlw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdnMv-0000000Db7S-1xpo;
	Wed, 16 Dec 2026 11:40:25 +0000
Received: from mail-yx1-f53.google.com ([74.125.224.53])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdnMt-0000000Db6c-1b4Z
	for linux-arm-kernel@lists.infradead.org;
	Wed, 16 Dec 2026 11:40:25 +0000
Received: by mail-yx1-f53.google.com with SMTP id 956f58d0204a3-680b0717952so124637d50.0
        for <linux-arm-kernel@lists.infradead.org>; Wed, 16 Dec 2026 03:40:22 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797421221; x=1798026021;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:reply-to:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=cPS/EGQ5zX3vKEIu2o7lYFxR7q7zgfxetd1EJu1w6rs=;
        b=bv0y+tqXq2TMZzVoRPcRlJJ3BTmN2Mo+8PxZQrl1uSuOBeJ8XOSuO/n/Ft8zkQxm3A
         1B0N1xYielvNXuiXTHS5svxZ8PtWjsuAxZfgFzvYEYpD8rB2dxMd+MEDgqYLtVZXd21e
         QkkWNCeuMGSgpU88obsXYtIDIEXQqp3kvbRWIAXSeohbE5432/6Go5ZfhUK6vhzNlBl8
         UKWK7TqGQdtqXFx7bkaS0ZXtbTuKTnP2pERdubVDqlOrislDaqRE5hK7FmSqRElklooP
         qE85l5mgUORaHU6TnOj7cGbMGJKOe+vPZr5uK2I7gAGe0Zm73qdKiPdtyOeHP6BdVXs2
         vAvw==
X-Forwarded-Encrypted: i=1; AL+hErFGyuIGOPJ5m41BTqBSaOpxNIKOrGm56V5eJqHj7eS6AD+PyPZOQREbq7z4umXhyvajEjq6g1bXKB2qwCanFEE+@lists.infradead.org
X-Gm-Message-State: AB4q+uHXi5GqhK3397px0gil0freJCc5Ks9df5PSPcI+Xw4jtjUvPCUE
	hDU7vbkAiYFIE7/2tNFslKeJh8YQseP0WxPVZIPL+FXOzlNPCwH/F4cqoaoCAJr0ESM=
X-Gm-Gg: AZFdTZcuiB4QkKGLl/J+nTJGKQliu41Vv/3bKsB3M6bSoskSN3EqXamQdQfHPBdxcJr
	DKmlkF0NWb/CAZAMBTNRFroPuaWiTaHoQ635Ta05dt1Bxt2XioYJTZayj5uzjaS0DLpk9ifWPgI
	h6JlpVf76rszAoiBEFVMcT9I82Qslvun+tWQjaumH+uXudTcY/H28P0Z2UvfrGvw6TYTLFBgTMv
	Y8jMnaBKl1iNzWHLlIh9C82Pf7Qoq4plY/br8ngufdwKZRQN9eLzSwmNktujf/ljUAl3092iY5J
	miXS3icCvIH3/zXnfPPFp0VXRKAn+r/xiN9QUxhRqhl4AZNR/CTStiUUwZiG8xbtBVLlVn/4N0L
	teT5WnTbxTctJikeLgMxczZm3I5bbQeKHK32abqSxrtnr1gI6VIgWIDUw2fH6cXAYxcgsD493O8
	cbiTFMzU/RX7L8ewWVxpjIG2SwLZxD4sw+ZOeAFxWf3tNDF5eBQ1THawE7rIuw0jXTkWwM37ghB
	E4+Hf/ugwWfBeq3aFhiJfuqtlf9rY+3eOKMGdgeLC3Tpu0uXthbAhlWq6Vjg+Xe5LPqch8n5RE+
	l8bFXsGm8JH1C+2UtHHBDEXJqAZ8ss4UK9g6qpbuhdJOcxWy7Kw2UpeR4JB7WUkHIb2Z5N16l/Y
	g9b610yty7TgDyap3xAWkbAWAjSMfM9Ri5FhGX4pefpWRLLrkY9PBQWHPVnZKzJV0t0/V9GnWrA
	G/QSg=
X-Received: by 2002:a05:690e:1246:b0:67d:b274:39dd with SMTP id 956f58d0204a3-680a44598a5mr700369d50.78.1797421221443;
        Wed, 16 Dec 2026 03:40:21 -0800 (PST)
Received: from mail-yw1-f180.google.com (mail-yw1-f180.google.com. [209.85.128.180])
        by smtp.gmail.com with ESMTPSA id 956f58d0204a3-680953823bfsm1814802d50.13.2026.12.16.03.40.20
        for <linux-arm-kernel@lists.infradead.org>
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 16 Dec 2026 03:40:21 -0800 (PST)
Received: by mail-yw1-f180.google.com with SMTP id 00721157ae682-8b502b9b702so18290967b3.3
        for <linux-arm-kernel@lists.infradead.org>; Wed, 16 Dec 2026 03:40:20 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErF2YagZ7CDVBCXDryd+FcZR0PZj6QJAtmuBBfugFpPfCESMOqxcsdwrdjdWS18eb7HlxoPIEnBcP1ggc4jehN9j@lists.infradead.org
X-Received: by 2002:a05:690c:e1da:20b0:8b5:9aba:d381 with SMTP id
 00721157ae682-8b7bafe448amr5680817b3.2.1797421220672; Wed, 16 Dec 2026
 03:40:20 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261215103611.49320-1-tanure@linux.com> <20261215103611.49320-3-tanure@linux.com>
 <53e18a8c-251c-4db6-b5c9-9fad33fc1e97@amlogic.com>
In-Reply-To: <53e18a8c-251c-4db6-b5c9-9fad33fc1e97@amlogic.com>
From: Lucas Tanure <tanure@linux.com>
Date: Wed, 16 Dec 2026 11:40:09 +0000
X-Gmail-Original-Message-ID: <CAJX_Q+2TCB418L6U2GUHdYF6B1Qce9dZrfKwnHE3pcogk_eCTQ@mail.gmail.com>
X-Gm-Features: Aa3M54o4J5OH_cMmHpPJVpcV1Obbdq7hAticDTfi0YTfOZvGSIkes9wFpCZTCB4
Message-ID: <CAJX_Q+2TCB418L6U2GUHdYF6B1Qce9dZrfKwnHE3pcogk_eCTQ@mail.gmail.com>
Subject: Re: [PATCH 2/3] arm64: dts: amlogic: t7: add the Mali GPU
To: Chuan Liu <chuan.liu@amlogic.com>
Cc: Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, Maxime Ripard <mripard@kernel.org>, 
	Thomas Zimmermann <tzimmermann@suse.de>, David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
	Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Neil Armstrong <neil.armstrong@linaro.org>, Kevin Hilman <khilman@baylibre.com>, 
	Jerome Brunet <jbrunet@baylibre.com>, 
	Martin Blumenstingl <martin.blumenstingl@googlemail.com>, 
	Boris Brezillon <boris.brezillon@collabora.com>, Steven Price <steven.price@arm.com>, 
	=?UTF-8?Q?Adri=C3=A1n_Larumbe?= <adrian.larumbe@collabora.com>, 
	dri-devel@lists.freedesktop.org, devicetree@vger.kernel.org, 
	linux-arm-kernel@lists.infradead.org, linux-amlogic@lists.infradead.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261216_034023_500838_D82986BD 
X-CRM114-Status: GOOD (  27.36  )
X-Spam-Score: 0.3 (/)
X-BeenThere: linux-arm-kernel@lists.infradead.org
X-Mailman-Version: 2.1.34
Precedence: list
List-Id: <linux-arm-kernel.lists.infradead.org>
List-Archive: <http://lists.infradead.org/pipermail/linux-arm-kernel/>
List-Post: <mailto:linux-arm-kernel@lists.infradead.org>
List-Help: <mailto:linux-arm-kernel-request@lists.infradead.org?subject=help>
List-Subscribe: <http://lists.infradead.org/mailman/listinfo/linux-arm-kernel>,
 <mailto:linux-arm-kernel-request@lists.infradead.org?subject=subscribe>
Reply-To: tanure@linux.com
Sender: "linux-arm-kernel" <linux-arm-kernel-bounces@lists.infradead.org>
X-Spam-Status: No, score=-15.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, Dec 15, 2026 at 12:02=E2=80=AFPM Chuan Liu <chuan.liu@amlogic.com> =
wrote:
>
> Hi Lucas,
>
> On 12/15/2026 6:36 PM, Lucas Tanure wrote:
> > [ EXTERNAL EMAIL ]
> >
> > Add the Mali-G52 GPU, its OPP table and a GPU cooling map.
> >
> > The GPU is cache coherent: the vendor kernel sets its port to ACE-Lite
> > coherency. Without dma-coherent, it reads stale data and its jobs
> > fault.
> >
> > All OPPs keep the 860 mV set by the bootloader, as the vendor kernel
> > never changes this supply. 285 MHz is left out, because switching to
> > its fclk_div7 parent caused an SError.
> >
> > Signed-off-by: Lucas Tanure <tanure@linux.com>
> > ---
> >   arch/arm64/boot/dts/amlogic/amlogic-t7.dtsi | 64 ++++++++++++++++++++=
+
> >   1 file changed, 64 insertions(+)
> >
> > diff --git a/arch/arm64/boot/dts/amlogic/amlogic-t7.dtsi b/arch/arm64/b=
oot/dts/amlogic/amlogic-t7.dtsi
> > index aacdd0db1ca2..c44828d76ab6 100644
> > --- a/arch/arm64/boot/dts/amlogic/amlogic-t7.dtsi
> > +++ b/arch/arm64/boot/dts/amlogic/amlogic-t7.dtsi
> > @@ -241,6 +241,35 @@ scmi_clk: protocol@14 {
> >                  };
> >          };
> >
> > +       gpu_opp_table: opp-table-gpu {
> > +               compatible =3D "operating-points-v2";
> > +
> > +               opp-249999996 {
>
> Nit-pick: Could this be defined as 250000000 instead (similar to the
> opp-table defined by cpufreq)?
>
> The unusual frequencies are mainly due to some SoCs having a
> fractional-based fix_pll, which cannot generate an exact 2 GHz output.
> For example T7 here, the fixed PLL output is calculated as:
>
>    24 MHz * (166 + 87381 / 2^17) / 2 =3D 1999999969 Hz
>
> Therefore, the actual frequency corresponding to the expected 250 MHz is:
>
>    1999999969 / 8 =3D 249999996 Hz
>
> Some SoCs, such as C3 and A4, etc, have an integer-based fix_pll that
> can generate an exact 2 GHz output, and thus provide an exact 250 MHz rat=
e.
>
> Perhaps using rounded frequencies of 250, 400, 500, 666 and 800 MHz
> would be more appropriate and provide better compatibility between SoCs:
>    - For SoCs with a fractional-based fix_pll, requesting 250 MHz can be
> mapped to 249999996 Hz by CCF.
>    - For SoCs with an integer-based fix_pll, using 249999996 Hz in the
> OPP table could result in selecting a lower frequency instead.
>    - Using nominal frequencies also allows SoCs with the same GPU core
> and process technology to share the same OPP table, regardless of the
> fix_pll implementation.

Thanks for the explanation. I copied the exact rates from the G12 GPU
OPP table in meson-g12-common.dtsi. I will use 250000000, 400000000,
500000000, 666666666 and 800000000 in v2.

I checked it on the VIM4: each nominal OPP selects the same parent and
divider as before, and devfreq moves between all five.

Thanks,
Lucas

>
> > +                       opp-hz =3D /bits/ 64 <249999996>;
> > +                       opp-microvolt =3D <860000>;
> > +               };
> > +
> > +               opp-399999994 {
>
> Similarly, 400000000
>
> > +                       opp-hz =3D /bits/ 64 <399999994>;
> > +                       opp-microvolt =3D <860000>;
> > +               };
> > +
> > +               opp-499999992 {
>
> 500000000
>
> > +                       opp-hz =3D /bits/ 64 <499999992>;
> > +                       opp-microvolt =3D <860000>;
> > +               };
> > +
> > +               opp-666666656 {
>
> 666666666
>
> > +                       opp-hz =3D /bits/ 64 <666666656>;
> > +                       opp-microvolt =3D <860000>;
> > +               };
> > +
> > +               opp-799999987 {
>
> 800000000
>
> > +                       opp-hz =3D /bits/ 64 <799999987>;
> > +                       opp-microvolt =3D <860000>;
> > +               };
> > +       };
> > +
> >          soc {
> >                  compatible =3D "simple-bus";
> >                  #address-cells =3D <2>;
> > @@ -885,6 +914,33 @@ hevc_tsensor: temperature-sensor@9a000 {
> >                                  #thermal-sensor-cells =3D <0>;
> >                                  amlogic,secure-monitor =3D <&sm 5>;
> >                          };
> > +
> > +                       mali: gpu@400000 {
> > +                               compatible =3D "amlogic,t7-mali",
> > +                                            "amlogic,meson-g12a-mali",
> > +                                            "arm,mali-bifrost";
> > +                               reg =3D <0x0 0x400000 0x0 0x40000>;
> > +                               interrupts =3D <GIC_SPI 146 IRQ_TYPE_LE=
VEL_HIGH>,
> > +                                            <GIC_SPI 145 IRQ_TYPE_LEVE=
L_HIGH>,
> > +                                            <GIC_SPI 144 IRQ_TYPE_LEVE=
L_HIGH>;
> > +                               interrupt-names =3D "job", "mmu", "gpu"=
;
> > +                               clocks =3D <&clkc_periphs CLKID_MALI>,
> > +                                        <&clkc_periphs CLKID_SYS_MALI>=
;
> > +                               clock-names =3D "gpu", "bus";
> > +                               assigned-clocks =3D <&clkc_periphs CLKI=
D_MALI_0_SEL>,
> > +                                                 <&clkc_periphs CLKID_=
MALI_0>,
> > +                                                 <&clkc_periphs CLKID_=
MALI>;
> > +                               assigned-clock-parents =3D <&scmi_clk C=
LKID_FCLK_DIV2P5>,
> > +                                                        <0>,
> > +                                                        <&clkc_periphs=
 CLKID_MALI_0>;
> > +                               assigned-clock-rates =3D <0>, <80000000=
0>, <0>;
> > +                               resets =3D <&reset RESET_MALI_CAPB3>, <=
&reset RESET_MALI>;
> > +                               power-domains =3D <&pwrc PWRC_T7_MALI_T=
OP_ID>;
> > +                               operating-points-v2 =3D <&gpu_opp_table=
>;
> > +                               #cooling-cells =3D <2>;
> > +                               dma-coherent;
> > +                               status =3D "disabled";
> > +                       };
> >                  };
> >          };
> >
> > @@ -986,6 +1042,14 @@ gpu_critical: gpu-critical {
> >                                          type =3D "critical";
> >                                  };
> >                          };
> > +
> > +                       cooling-maps {
> > +                               map-gpu {
> > +                                       trip =3D <&gpu_passive>;
> > +                                       cooling-device =3D
> > +                                               <&mali THERMAL_NO_LIMIT=
 THERMAL_NO_LIMIT>;
> > +                               };
> > +                       };
> >                  };
> >
> >                  hevc_thermal: hevc-thermal {
> > --
> > 2.56.1
> >
> >
> > _______________________________________________
> > linux-amlogic mailing list
> > linux-amlogic@lists.infradead.org
> > http://lists.infradead.org/mailman/listinfo/linux-amlogic
>
> --
> Best regards,
> Chuan
>

