Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 48948606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Wed,  9 Dec 2026 07:17:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=cHCNt8cH;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SU61maZR
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:
	Content-Transfer-Encoding:Content-Type:MIME-Version:References:Message-ID:
	Subject:Cc:To:From:Date:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=NuXmbUDA0ZCpcQjgTKeVgOEPuu4B00/BBq/GtG4QVdg=; b=cHCNt8cHtKUciEAS/qljwNC9cW
	ymRiKE43kbr9lR5DNkOSZSG1AvmQX08ANkt1i12JdDMs5tza3EjCUzctjxIZqIvHE1u34t3mYV413
	7hcKCdChgsUT6QVOkjmSgUvBAYjvkFSRxK+1DfLOKiaqzll2b+6hON59yWiYMmmLKzXD0DuNEuWGC
	4V9qbmaca45ZWjaF9rH5mV3FmXY5kXcDkrZs1P+dDWR4CLOC3nUREIJZ2faCJ7UtQyuJIL9FM3tKw
	ASYH5ER7UCpMz4b7S801GvRlkcyacOKk4Gt3gt1k4ZESsUc3q7Lk+7lt2LXo9KQTZ3nEmVH3NhSRL
	xX2LfCtw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbBvM-0000000B3DY-0j33;
	Wed, 09 Dec 2026 07:17:12 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbBvK-0000000B3Cy-2Lrw
	for linux-arm-kernel@lists.infradead.org;
	Wed, 09 Dec 2026 07:17:11 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 074E241B10;
	Wed,  9 Dec 2026 07:17:10 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0855B1F0092B;
	Wed,  9 Dec 2026 07:17:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796800629;
	bh=NuXmbUDA0ZCpcQjgTKeVgOEPuu4B00/BBq/GtG4QVdg=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=SU61maZR/+JCNCmAMK/d4IkbQLnYJhtXf9GBh7kwLfs7RAc9Io+AYPURNnZgCG7+g
	 TNVHRJXUghhCcv1SiD5CiEZuR/Nb/GWzeK1+g7jtWHacQQ5DWT25zaKtRteHDzk5s3
	 0iCD1EtuW23VKs/TqSzgKOshMNfcOxUv7rgVCH/7W0QlHCjSFYCchZnP4dHqCPujBL
	 K/7caRrMTbbQUIp2IMeC/CBf3NgAds1SgW7MlenARmxNnhySFq+loPolW56lq4Ayw7
	 /V/sr3tOCx4P16LANOAq+XuVWlsyBCR9K5m1+q13htYLNS3xgBwqBcOCWxCgWteugv
	 1KHG7Yy9gZY8Q==
Date: Wed, 9 Dec 2026 08:17:06 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: "roberhu001@163.com" <roberhu001@163.com>
Cc: wens <wens@kernel.org>, "jernej.skrabec" <jernej.skrabec@gmail.com>, 
	samuel <samuel@sholland.org>, robh <robh@kernel.org>, krzk+dt <krzk+dt@kernel.org>, 
	conor+dt <conor+dt@kernel.org>, devicetree <devicetree@vger.kernel.org>, 
	linux-arm-kernel <linux-arm-kernel@lists.infradead.org>, linux-sunxi <linux-sunxi@lists.linux.dev>, 
	linux-kernel <linux-kernel@vger.kernel.org>
Subject: Re: [PATCH v3 1/2] dt-bindings: arm: sunxi: Add AiLian MR-DHV3 board
Message-ID: <20261209-neon-turtle-of-enhancement-db6fd1@quoll>
References: <20261206024158.31959-1-roberhu001@163.com>
 <20261206024746.6838-1-roberhu001@163.com>
 <179661770935.531324.15521577899827993978.b4-reply@b4>
 <202612072351403950840@163.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable
In-Reply-To: <202612072351403950840@163.com>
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
X-Spam-Status: No, score=-6.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, Dec 07, 2026 at 11:51:40PM +0800, roberhu001@163.com wrote:
> Hi Krzysztof,
>=20
> Thanks for the review.
>=20
> "ailian" is Shenzhen Ailian Technology Co., Ltd. (=E6=B7=B1=E5=9C=B3=E5=
=B8=82=E8=89=BE=E9=93=BE=E7=A7=91=E6=8A=80=E6=9C=89=E9=99=90=E5=85=AC=E5=8F=
=B8),
> an ODM/OEM company based in Shenzhen, China. The MR-DHV3 board is one of
> their Allwinner V3s OEM designs; the PCB silkscreen is "MR-DHV3_V1.0".
>=20
> I will update the vendor-prefixes.yaml description in the next revision
> to use the full company name so it is easier to identify.
>=20
> Thanks,
> Zunyi Hu
>=20
>=20
> =C2=A0
>=20
>=20
>=20
> From:=C2=A0Krzysztof Kozlowski
>=20
>=20
>=20
> Date:=C2=A02026-12-07=C2=A012:28
>=20
>=20
>=20
> To:=C2=A0Zunyi Hu
>=20
>=20
>=20
> CC:=C2=A0Chen-Yu Tsai; Jernej Skrabec; Samuel Holland; Rob Herring; Krzys=
ztof Kozlowski; Conor Dooley; devicetree; linux-arm-kernel; linux-sunxi; li=
nux-kernel; Krzysztof Kozlowski
>=20
>=20
>=20
> Subject:=C2=A0Re: [PATCH v3 1/2] dt-bindings: arm: sunxi: Add AiLian MR-D=
HV3 board
>=20
>=20
>=20
> On 2026-12-06 10:47 +0800, Zunyi Hu wrote:
>=20
>=20
>=20
> > Add the ailian vendor prefix and document the MR-DHV3 V1.0 board
>=20
>=20
>=20
> > compatible string.
>=20
>=20

I understand nothing from above. Completely corrupted email. Be sure to
read netiquette for mailing lists.

Best regards,
Krzysztof


