Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A91AE606A6A3
	for <linux-arm-kernel@archiver.kernel.org>; Fri, 18 Dec 2026 13:02:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=RY/kvJLx;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=Zc2khXdZ
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:Message-ID:Date:References:In-Reply-To:Subject:Cc:
	To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=n8ygoRAl2a3fjT5o4U0Z/o8XkMixQqw8IJ121hp4218=; b=RY/kvJLxEr4bxw
	LRTeNolXdZzp3ymXTDj2vMfgRg1ZKXWuann4CauuqiNFfBHT5KZyhikUpt38/uiqEADVioiDMPO0G
	AcPZ9heKuJvjuBVYvOqHV0OOVCRyAJbkc0vZW1Lq0qj3mrZrlucTQAuxsU6/Xa1Lhtf4A9Us6cqN7
	SlaFuzsO9Ucdg0/HpRVDqFX57xFn+Z5B4pkJRn7f4fg0GSYu/S9bAx/eUqDLYRaeirJo4FViz3zDm
	WvrxTJ3c4ZhSv50eP6LiGn8IFeSTTUDzwZSxzI61CxyoSQpMgFjw0PKRVZV5jGhbOPKnZZ6/Sngpe
	w5Kk/x/ATzMfyyE+W9sg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeXaz-00000002UmL-2t0d;
	Fri, 18 Dec 2026 13:02:01 +0000
Received: from smtpout-04.galae.net ([185.171.202.116])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeXaW-00000002UfO-3Yab
	for linux-arm-kernel@lists.infradead.org;
	Fri, 18 Dec 2026 13:01:35 +0000
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-04.galae.net (Postfix) with ESMTPS id 8AF79C072B8;
	Fri, 18 Dec 2026 13:01:47 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 6AC7E6054E;
	Fri, 18 Dec 2026 13:01:29 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id D73D9103C1A25;
	Fri, 18 Dec 2026 14:01:25 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1797598888; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=n8ygoRAl2a3fjT5o4U0Z/o8XkMixQqw8IJ121hp4218=;
	b=Zc2khXdZhabteqljxKCYODRnH+1gFb052/h+m3R+XeGd4Hg/op1syP8b4zLl4AohtzpF8O
	bWi2qrJjgF5NM7OBmbHNa4vDjp0gzpTZQ4WUrLJAN1gW/kO81gRouUdFiMfrAygNwwr2eU
	mB7Njzg/ZJEQsrceAPWvevgoBHvXh6gSUo6BHJ5obRWzF2yMUm4ZJQg4Hrefh64aSI1f/3
	eJ35Py04BYh9wVbnzenP5XJKIQTPT+XbUlV3Hi3Q4llnvB6w8qTthyAtz/GpyCXLKiTDUq
	qhJnPG4uqEcEYgiH+pk+eNloHYrhhiu9dBL05cwWl3scQWJI0xbgZMKfnXejzw==
From: Gregory CLEMENT <gregory.clement@bootlin.com>
To: Rosen Penev <rosenp@gmail.com>, devicetree@vger.kernel.org
Cc: Andrew Lunn <andrew@lunn.ch>, Sebastian Hesselbarth
 <sebastian.hesselbarth@gmail.com>, Rob Herring <robh@kernel.org>,
 Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley
 <conor+dt@kernel.org>, "moderated list:ARM/Marvell Dove/MV78xx0/Orion SOC
 support" <linux-arm-kernel@lists.infradead.org>
Subject: Re: [PATCH] ARM: dts: marvell: orion5x: describe the SPI controller
 clock
In-Reply-To: <20261212223955.127814-1-rosenp@gmail.com>
References: <20261212223955.127814-1-rosenp@gmail.com>
Date: Fri, 18 Dec 2026 14:01:24 +0100
Message-ID: <87pkuy215n.fsf@BLaptop.bootlin.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Last-TLS-Session-Version: TLSv1.3
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261218_050133_040561_4C1ABC2E 
X-CRM114-Status: GOOD (  12.99  )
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
X-Spam-Status: No, score=-17.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Rosen Penev <rosenp@gmail.com> writes:

> The marvell,orion-spi binding requires a clocks property, but the
> orion5x SPI node has none, unlike the kirkwood and dove ones. dtbs_check
> does not notice because the node is disabled in the dtsi, but a board
> that enables it gets:
>
>   spi@10600 (marvell,orion-spi): 'clocks' is a required property
>
> The controller runs from TCLK. Describe it, as the other orion5x nodes
> and dove.dtsi already do.
>
> Signed-off-by: Rosen Penev <rosenp@gmail.com>

Applied on mvebu/dt

Thanks,

Gregory
> ---
>  arch/arm/boot/dts/marvell/orion5x.dtsi | 1 +
>  1 file changed, 1 insertion(+)
>
> diff --git a/arch/arm/boot/dts/marvell/orion5x.dtsi b/arch/arm/boot/dts/m=
arvell/orion5x.dtsi
> index 939259c57e05..0c3868a42cf7 100644
> --- a/arch/arm/boot/dts/marvell/orion5x.dtsi
> +++ b/arch/arm/boot/dts/marvell/orion5x.dtsi
> @@ -82,6 +82,7 @@ spi: spi@10600 {
>  				#size-cells =3D <0>;
>  				cell-index =3D <0>;
>  				reg =3D <0x10600 0x28>;
> +				clocks =3D <&core_clk 0>;
>  				status =3D "disabled";
>  			};
>=20=20
> --=20
> 2.56.1
>

--=20
Gr=C3=A9gory CLEMENT, Bootlin
Embedded Linux and Kernel engineering
https://bootlin.com

