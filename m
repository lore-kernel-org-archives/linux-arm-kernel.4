Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E33BF606A6BA
	for <linux-arm-kernel@archiver.kernel.org>; Wed,  9 Dec 2026 16:38:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=vNcHDpSy;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JMIkIyFI
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:
	Content-Transfer-Encoding:MIME-Version:References:In-Reply-To:Message-ID:Date
	:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=onRtCbDEvsfaUW8Xldp2sDmwIZP+jbITpE5lf3zyHw0=; b=vNcHDpSyvztGBH+F/x26dw+Vwy
	1HQnG8NJihRRgrqoqEYuhFE+cxVxCoHgtN4UnNzThYJpFF+QTWfubvZS8p34YTog3umatQvNA691K
	Th5lantQ0dK51vUhfoyTJjy71yZNQ5wv+X5jaPx2upTl+tqcRA1fEKPjBseoFiFQM2mq/Geg06X7d
	MmaEuTAXxXEgu8Lmk4p5CdrtpI0YRDLWcaw/HrH6Ct1R7MpliCRANAobq/cg1lDKX5eGjP8jMQx9W
	gq6ACGqitcw9spUywMfc/AieGfndgGnGPCzxbpAQ9qL64gms7/i+tmfsbocOyEAuuSoGbrqnwgbbm
	MLYYOJYw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbKge-0000000Ceia-0U6d;
	Wed, 09 Dec 2026 16:38:36 +0000
Received: from mail-wr1-x42d.google.com ([2a00:1450:4864:20::42d])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbKgc-0000000CeiC-0dfO
	for linux-arm-kernel@lists.infradead.org;
	Wed, 09 Dec 2026 16:38:35 +0000
Received: by mail-wr1-x42d.google.com with SMTP id ffacd0b85a97d-48dee593f18so982979f8f.3
        for <linux-arm-kernel@lists.infradead.org>; Wed, 09 Dec 2026 08:38:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796834312; x=1797439112; darn=lists.infradead.org;
        h=content-type:content-transfer-encoding:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=onRtCbDEvsfaUW8Xldp2sDmwIZP+jbITpE5lf3zyHw0=;
        b=JMIkIyFIJx4aHUH2IecdlP4KlqZE+q+Vm1VU/KeN6jAKmQKedfOVcyvAWHk5ecZUqF
         rhX52dyS05Fex+Dt4tyv6JoVIVXBhFQgCKmEd9Pmm2fbTOPkuKXnxM+vtXqAAj2M01tb
         y/F8xs6yQ0BcfG0z3Q6MG4UOVczNKdc9UJo8npQiDMIlyDuiVKoc+pIQDX9shKH8BzWE
         55YTjnaeuizwaLs5z0OWc+dzy7iGu0XoS+yg/aeFBBYOlJkSiQiG907q5rdLhxhWhJoZ
         m0ZJshdTxVeM7fyHstsbDFft7aXeV/2ZJYSLPmK1Il2JDDEvqtwcgVu1MP9hqIuqN05M
         3ZUg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796834312; x=1797439112;
        h=content-type:content-transfer-encoding:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=onRtCbDEvsfaUW8Xldp2sDmwIZP+jbITpE5lf3zyHw0=;
        b=qcz+FUxPWeysQDGkWGfJFoXndYPBWQTevtfq7aUcxyidMrhw3M+oWBbuA399ZUlNx+
         ZnGsRi9wzBm3bDLUfxKCXEWI4WtzE005uJB8ohderU+RdLTAi1LACwe92ChJqzyk4M38
         C4jCAzCQHZRuFXSZJvt90vwGN+ri0HA159GVOUTAVj79JzOxT82DQBvfFIyhUxlOVrNM
         85SRJb7myllhPm5UmuTBiFSPUbKe+X7vGbFbOqmRLE2LqvvjzUzSOVFZZUfmIlDSITVq
         JwwHd8SpA6PozVe04U5KYD4VrPMMSI7/EKSj9xFE5UNUktsCGrYUZ3+r+6ZQqYTpiE0D
         5L9w==
X-Forwarded-Encrypted: i=1; AL+hErFnG4eWwDZ9APZPQtDsHmvT+k5do9jd6zK/dTLjdbqp23KlDXCXBa/TegzbgUmWq0eNN/GweCOPWqCRYkaPJnQg@lists.infradead.org
X-Gm-Message-State: AB4q+uGnVFuloiuEVY7ldPhiUQ65M0D89LLo6O6yh5/T4V1/Uc/BirIv
	PqaKvUQWQdHwIDRY3irvTkhGThPXGd54AmD78q/601inhCwxvjM8qu5i
X-Gm-Gg: AZFdTZemZQ/g9JKZr+AE00vRty8bS7GJNx0j0j/a++FLWzJOwJ5+bUm3+e6qk3oFG8U
	THnLgzu7Fp0zngeKDt8DcQiQ0VY5ZpfhGetkQZvpnK8J74yrkeHYtosXC/QYg8WMmFceBYnubpt
	sch2NSWscVrMicsUs9VIWV7Oki4fbUOVpQBn5z8dakiwRybekBm5eRkLBQqkTD/l+Yx6bVWTSAG
	ZuQHbIpf/6tuJYpc5VeUgVc1VPhNBEf/mF6jiNM7Vcc/rdXZxYEP9JEE71h25g9iGn0NP1LSOJq
	SuopImJI1G+6FJllITzeJuE3bZNOChOql/iKabLInOX7e3cJPi20gNpVrGMdR+j4eIgPHs4udtf
	H5TU1iFomsehDomFZIkYyjc9+vWyJW7yYq7L0ljGQIFlS9r16Zyq7mpnRaT1EAil+W0ZInWJ5wg
	eeUXqOuCXcyxUeag604iTyb2SXgyIbg2JRYaFR1ynM1DVAhJ9AJn8sFphmuB1N/dNYmbfS0SOnS
	wVTXMOS4KnsAX4wyuwE2RMceEdMxMwFoGE+mdoK9Jz+iUubkCKKsUZc22+CDvL8A9ofUwoRKsZp
	smQA3RvwcvZglspgcGKwPBaExHRNRUAhi+lI1rbYe+Vlz1gR4vTTHjr494WNtPbY7Ja2MWrODzJ
	U5zmy5mW1Tr0omGv9Y3MHLykUTnBP2sc5kp8qDIj2I2EucU2WAOCQ6K/P/iVUI9P7wt/eDPnnrO
	mhSJoIoYisYKrwnDo4e4+wxJpxPLEBHv+nARHAHh2e2qt09IwA5YV11nm1d7YrdPlrIPv86JRdq
	Vgj9shKC1l0gsmD+tavFXBpE9U5BF4OgXheCUmqTPgZLRwm22DfO9z1YtHNYykfrg==
X-Received: by 2002:a05:6000:298d:10b0:4d0:6857:b96a with SMTP id ffacd0b85a97d-4e047fecc57mr4605922f8f.16.1796834312186;
        Wed, 09 Dec 2026 08:38:32 -0800 (PST)
Received: from jernej-laptop.localnet (213-161-4-90.dynamic.telemach.net. [213.161.4.90])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e031b150adsm7076950f8f.21.2026.12.09.08.38.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 08:38:31 -0800 (PST)
From: Jernej =?UTF-8?B?xaBrcmFiZWM=?= <jernej.skrabec@gmail.com>
To: Chen-Yu Tsai <wens@kernel.org>, Jernej Skrabec <jernej@kernel.org>,
 Samuel Holland <samuel@sholland.org>, Chen-Yu Tsai <wens@kernel.org>
Cc: Andre Przywara <andre.przywara@arm.com>, linux-sunxi@lists.linux.dev,
 devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
 Cristian Filipescu <filipescu.cristian@gmail.com>,
 =?UTF-8?B?T25kxZllag==?= Jirman <megi@xff.cz>,
 =?UTF-8?B?Q2zDqW1lbnQgUMOpcm9u?= <peron.clem@gmail.com>,
 Jagan Teki <jagan@edgeble.ai>
Subject: Re: [PATCH 9/9] arm64: dts: allwinner: h6: orangepi: Move ALDO3 to Orange Pi
 3 and 3 LTS
Date: Wed, 09 Dec 2026 17:38:30 +0100
Message-ID: <CTCXulZcTLutepWLHyLF5Q@gmail.com>
In-Reply-To: <20261204171319.745792-10-wens@kernel.org>
References: <20261204171319.745792-1-wens@kernel.org>
 <20261204171319.745792-10-wens@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset="utf-8"
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261209_083834_215248_3AF6EE61 
X-CRM114-Status: GOOD (  17.58  )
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

Dne petek, 4. december 2026 ob 18:12:59 Srednjeevropski standardni =C4=8Das=
 je Chen-Yu Tsai napisal(a):
> On the Orange Pi One Plus and Lite 2 schematics, AXP805 ALDO3 is only
> connected to an unused DDR4 VCC25-DRAM net (both boards use LPDDR3).
> On the Orange Pi 3 and 3 LTS, ALDO3 is shorted directly to CLDO1 to
> share the 3.3 V I/O rail.
>=20
> Mark aldo3 as unused in sun50i-h6-orangepi.dtsi and define it (3.3 V,
> always-on, named "vcc-3v3-2") in sun50i-h6-orangepi-3.dts and
> sun50i-h6-orangepi-3-lts.dts.
>=20
> Verified by comparing compiled DTBs for all four Orange Pi H6 boards:
> One Plus and Lite 2 drop the unused aldo3 regulator properties, and
> Orange Pi 3 and 3 LTS only change aldo3 regulator-name from vcc25-dram
> to vcc-3v3-2.
>=20
> This patch and commit message were drafted by Antigravity (AI coding
> assistant) based on the board schematics and user direction.
>=20
> Signed-off-by: Chen-Yu Tsai <wens@kernel.org>

Reviewed-by: Jernej Skrabec <jernej.skrabec@gmail.com>

Best regards,
Jernej

> ---
>  .../boot/dts/allwinner/sun50i-h6-orangepi-3-lts.dts      | 9 ++++++++-
>  arch/arm64/boot/dts/allwinner/sun50i-h6-orangepi-3.dts   | 8 ++++++++
>  arch/arm64/boot/dts/allwinner/sun50i-h6-orangepi.dtsi    | 7 ++-----
>  3 files changed, 18 insertions(+), 6 deletions(-)
>=20
> diff --git a/arch/arm64/boot/dts/allwinner/sun50i-h6-orangepi-3-lts.dts b=
/arch/arm64/boot/dts/allwinner/sun50i-h6-orangepi-3-lts.dts
> index a571fb1adf89..67fe3adc47dc 100644
> --- a/arch/arm64/boot/dts/allwinner/sun50i-h6-orangepi-3-lts.dts
> +++ b/arch/arm64/boot/dts/allwinner/sun50i-h6-orangepi-3-lts.dts
> @@ -46,8 +46,15 @@ wifi_pwrseq: wifi-pwrseq {
>  };
> =20
>  &axp805 {
> -	/* ALDO3 is shorted to CLDO1; both inherit regulator-always-on. */
>  	regulators {
> +		/* ALDO3 is shorted to CLDO1. */
> +		reg_aldo3: aldo3 {
> +			regulator-always-on;
> +			regulator-min-microvolt =3D <3300000>;
> +			regulator-max-microvolt =3D <3300000>;
> +			regulator-name =3D "vcc-3v3-2";
> +		};
> +
>  		/* DCDCB is polyphased with DCDCA. */
>  		dcdca {
>  			regulator-min-microvolt =3D <800000>;
> diff --git a/arch/arm64/boot/dts/allwinner/sun50i-h6-orangepi-3.dts b/arc=
h/arm64/boot/dts/allwinner/sun50i-h6-orangepi-3.dts
> index 27bba0455093..435460af174e 100644
> --- a/arch/arm64/boot/dts/allwinner/sun50i-h6-orangepi-3.dts
> +++ b/arch/arm64/boot/dts/allwinner/sun50i-h6-orangepi-3.dts
> @@ -42,6 +42,14 @@ wifi_pwrseq: wifi-pwrseq {
> =20
>  &axp805 {
>  	regulators {
> +		/* ALDO3 is shorted to CLDO1. */
> +		reg_aldo3: aldo3 {
> +			regulator-always-on;
> +			regulator-min-microvolt =3D <3300000>;
> +			regulator-max-microvolt =3D <3300000>;
> +			regulator-name =3D "vcc-3v3-2";
> +		};
> +
>  		/delete-node/ bldo3;
> =20
>  		bldo3 {
> diff --git a/arch/arm64/boot/dts/allwinner/sun50i-h6-orangepi.dtsi b/arch=
/arm64/boot/dts/allwinner/sun50i-h6-orangepi.dtsi
> index de8f570249d7..668fe0f4fd2c 100644
> --- a/arch/arm64/boot/dts/allwinner/sun50i-h6-orangepi.dtsi
> +++ b/arch/arm64/boot/dts/allwinner/sun50i-h6-orangepi.dtsi
> @@ -167,11 +167,8 @@ reg_aldo2: aldo2 {
>  				regulator-name =3D "vcc-ac200";
>  			};
> =20
> -			reg_aldo3: aldo3 {
> -				regulator-always-on;
> -				regulator-min-microvolt =3D <3300000>;
> -				regulator-max-microvolt =3D <3300000>;
> -				regulator-name =3D "vcc25-dram";
> +			aldo3 {
> +				/* unused */
>  			};
> =20
>  			reg_bldo1: bldo1 {
>=20





