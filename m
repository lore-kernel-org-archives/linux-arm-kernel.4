Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3B032606A31C
	for <linux-arm-kernel@archiver.kernel.org>; Mon,  7 Dec 2026 19:38:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=yzvB1SyI;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cZAgj/tO
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:Cc:To:Subject:Message-ID:Date:From:In-Reply-To:References:
	MIME-Version:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=bTt7ZbFw6HLrOeTDnGPY6Qhk/zY2Wvu0k/RJpBq3HyA=; b=yzvB1SyIX4/5Jg
	XWTU0VzS9DhC2zSsjFb26M32vIhUVQvY6IKRibEtuQ002EzIUS0NGQfiqp1c34FdUJM4lkMkj5pV4
	pGiAv1fRT4juTmYEJFySkHtRiPbPckbMKc4v31k23rbshSDDqGMUFsA5jwFyeCDek5UreD8EzUO/u
	4NnDLp/b3jGGQZrUA5ZqCgdiaC5W+9YOZ8QA2DuCCB3rAcYcUw/MTPezvNZSYiGNUp2x+zeITsJBr
	4f/j5Xa3nggfNdlRcUxwZJp9QC2IyorMPuA/7z1Fo0QZA+VD5mDzo+fiAzhlZKFn/NrvHQSxFjn6K
	TAq5Uag9aJJPzIcG8GIw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaeXD-000000075uq-3COt;
	Mon, 07 Dec 2026 19:38:03 +0000
Received: from mail-lj1-x229.google.com ([2a00:1450:4864:20::229])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaeXA-000000075u4-2XeA
	for linux-arm-kernel@lists.infradead.org;
	Mon, 07 Dec 2026 19:38:02 +0000
Received: by mail-lj1-x229.google.com with SMTP id 38308e7fff4ca-3b023d545d6so12495051fa.3
        for <linux-arm-kernel@lists.infradead.org>; Mon, 07 Dec 2026 11:37:59 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796672278; cv=none;
        d=google.com; s=arc-20260327;
        b=IsUmqZrxyz1Uijb/3D+VWROFmd9K/H4spc8lY70QPwGKj4z+FgTppphI2lXqvr1Z3U
         uiWAIqJl/NabOJrHuP5HbEA30FlyKK6wOX8eurm49x4hDT6PeILRwnhlApc3FFpFLjhf
         2B45j9xIt4h89OH1OhzMLIRfrVyJaPLFtBmVBxQt6b+RyWu/iugjn1IIYjrbb9sfHQhg
         XXWAt2G9oCFJb7RxENyw12koXdByLFaTyYBgyKlcQcwBqwJxAEsGEswtiIjKtverkaQG
         xC8yXZcIeWArOZfZiJiqb+idpH1i3YZvdlsWP2DuEDhC0tThvzTo5qPL+mhKjujsTE8y
         MJ0Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=bTt7ZbFw6HLrOeTDnGPY6Qhk/zY2Wvu0k/RJpBq3HyA=;
        fh=VpruCmzz4PgXNHL35gFag6bOqpkcLjl1pWTdwqikrRg=;
        b=GnlxfVk63zsrXKTRniGlhmwosx15cCtw2YGV7sBkgRueyGwmUjeF/vs8eknnIzd5/W
         DtKwqbtG/V4LzkQMgJW7HvHfIuAcTjSDOehnbQr2desTNbm+83j+dRNVa3dRGUWQYGBc
         2OUcuD0rnAAXAc385igPUxCpPLrlFuEYk5KmKRsOz+HJ6tbBq3Gzdc7Q1WzWc8jsgQpZ
         OgSNkgjXYEOMbA6PW9KvqRqwAFAS/rIbBaBkIZIWVsnX6MdNrdnlM61HQ0bb8T1thLLa
         oSSdoz8izmSWFZKnM5TkOWSGECA8r3XvbjNH6GR9q+xCLJmurJuxQX8s05WjuXk4bflM
         zBNQ==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796672278; x=1797277078; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=bTt7ZbFw6HLrOeTDnGPY6Qhk/zY2Wvu0k/RJpBq3HyA=;
        b=cZAgj/tOfumpCSpqvLXmYj/rIv9Y79uar1p39dbeANw3aBpdRje1ik+U8UkRtqmmWL
         sCi318B3Y6gUZjIJn0lLq0r0kN8cuV/hBAYU3me9bL6+uBvg7vAvYV1fKcr4MGTYJO85
         DR0KA+eTkJc1PTR97pp0lRbuq1ijm46JgU/Nef8nDX3k0KJf924lvfsl3jU4zvUJrkRW
         PiZFDsll/f8GqiDZyZuesyBmGQY4nfAWJvFZouizAARuEiYdmXDPxKLWvm47VltsWBel
         NGcMChM2q3XRAcMflxgdKLB/mf1BZiue6K5Z/Aln5MVZIYyMcg6KMKEuqtJx8Fu5ZM+l
         bHXQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796672278; x=1797277078;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=bTt7ZbFw6HLrOeTDnGPY6Qhk/zY2Wvu0k/RJpBq3HyA=;
        b=BcBNHKEyQL9ctXHjxT++qRRB6wVmxHkkpr1qlQ/bvugPYETTH+vmXulYGkP4tJfAM3
         kueY9Ov54S3ESoam7Ru+z3h6fE1WtQzc60pOoBdSmL2a+Qwa2grwKk4VI1vlXe9HENW+
         YGkyazp25Lamt6uJ+3BdD+0WVe+mmtrdx3xPCMqeeGrd8r1Dgdt2YC3W/2Au4b5RBkU5
         61QS/kgY8+cDZXICKkRO6CfrcibFPI8xq3PdoXAV4/H54AnxD12uvEdD71O7kn8rX39U
         7BKQBzg3So2xia4MVSYJ44BmhagXxxEozVYVz1GkauOSPS+TYROGaJHqT7cxy716gIxf
         NOBw==
X-Forwarded-Encrypted: i=1; AL+hErFKpVn5LS6EMZwXR55ZPuz6fkcayDum46IeaGXrQyH5LSTQwlF89nklNW0ySKQ/lneF/Y6rDFdVRvvL8UZ8Elob@lists.infradead.org
X-Gm-Message-State: AB4q+uEjv2brr/GS4EJzZ4Nbt7ZOlhKd5dkuaQ3SDfLqvPkS3NbSyx8A
	NAZxSPmQJzovRsRVPAv9louqLUZBWyS0IRGv3Be3GEvv31h7wLpaC/i7a1VTsKKLWaYgTr9rwXm
	tff/LzTSG/x4MlxJbGsdR0nki+5kjItM=
X-Gm-Gg: AZFdTZehaIs8epG6wBW/7sF4PyOQuCgAQ8TusgOwwmfCJ6SWoTM3Wdqryt/+GuT1eb0
	IzemIDMIIag7DjPhYvN9jeC1OPb1iDr5UZ0vns98Yo5SLSgcPZU2WUaErjWzLYJYdN4XM1mLwvP
	MnkSqBWjDr0PcCpBZGxUs8raXmcaaRrzo1unTgOGAkU8OvkYryt9PFPKqBUYs3Jvg1BBJn7rxx3
	lTZfHnKSqMGOqEp1Q7gVs2fzu7uX9aZpALCuLnVP9Tg0l3QZqj4HJg4QYbA7XIRYmOT2VVaA0uS
	xDsTc0sRI1mSPOWxAhk856WoTKr+5jinKYO2hOzsJ8/E58qIM3gERAErbpqnJLwymtUnKCTbXMQ
	EbXkeNZ6XpfBHP67HniNm7S/vJvsijg0hedcnb7o1BmBMGL3LCvUyqmHAjFhgYM1JVJknw4X+jA
	UVWd1GHvZ1Om+KalMUaz9R4hvKZw==
X-Received: by 2002:a05:6512:a86:b0:5c3:35fd:125e with SMTP id
 2adb3069b0e04-5c3861aa30fmr2529771e87.65.1796672277978; Mon, 07 Dec 2026
 11:37:57 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <cover.1790693249.git.stefano.r@variscite.com> <9a0f70dc168278a484bb336835bf2e419a9d089d.1790693249.git.stefano.r@variscite.com>
In-Reply-To: <9a0f70dc168278a484bb336835bf2e419a9d089d.1790693249.git.stefano.r@variscite.com>
From: Fabio Estevam <festevam@gmail.com>
Date: Mon, 7 Dec 2026 16:37:46 -0300
X-Gm-Features: Aa3M54q2buQNnGKrMBlpWjhKORxAwk96ChiiYUqeUPeceK4yMDRS2-oCjf3-9G4
Message-ID: <CAOMZO5CEC2x=6wTFNnzE+iD0Ok3pTx_gr_n814vBdppWdD-Mqg@mail.gmail.com>
Subject: Re: [PATCH v4 05/13] dt-bindings: net: micrel: Fix RMII clock select
 property type
To: Stefano Radaelli <stefano.radaelli21@gmail.com>
Cc: Frank Li <Frank.Li@nxp.com>, linux-kernel@vger.kernel.org, 
	devicetree@vger.kernel.org, imx@lists.linux.dev, 
	linux-arm-kernel@lists.infradead.org, pierluigi.p@variscite.com, 
	Stefano Radaelli <stefano.r@variscite.com>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Andrew Lunn <andrew+netdev@lunn.ch>, "David S. Miller" <davem@davemloft.net>, 
	Eric Dumazet <edumazet@google.com>, Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	Sascha Hauer <s.hauer@pengutronix.de>, Pengutronix Kernel Team <kernel@pengutronix.de>, 
	Heiner Kallweit <hkallweit1@gmail.com>, Russell King <linux@armlinux.org.uk>, 
	Shawn Guo <shawnguo@kernel.org>, Joseph Guo <qijian.guo@nxp.com>, 
	Josua Mayer <josua@solid-run.com>, Ernest Van Hoecke <ernest.vanhoecke@toradex.com>, 
	Mehmet Fide <mehmet.fide@screeningeagle.com>, 
	Francesco Dolcini <francesco.dolcini@toradex.com>, 
	Markus Niebel <Markus.Niebel@ew.tq-group.com>, Hugo Villeneuve <hvilleneuve@dimonoff.com>, 
	Stefan Eichenberger <eichest@gmail.com>, netdev@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261207_113800_670264_EA161D7E 
X-CRM114-Status: GOOD (  11.44  )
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
X-Spam-Status: No, score=-8.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Stefano,

On Tue, Sep 29, 2026 at 12:17=E2=80=AFPM Stefano Radaelli
<stefano.radaelli21@gmail.com> wrote:
>
> From: Stefano Radaelli <stefano.r@variscite.com>
>
> The binding describes micrel,rmii-reference-clock-select-25-mhz as a
> boolean. dt-schema requires properties ending in -mhz to contain an
> unsigned integer value. A bare property therefore produces a
> property-units.yaml type warning.
>
> Describe 25 MHz selection as <1> and keep the property restricted to
> KSZ8021, KSZ8031, KSZ8081 and KSZ8091 PHYs, which have the RMII
> reference clock select bit. The driver checks only for the property
> presence, so this does not change runtime behavior.
>
> Signed-off-by: Stefano Radaelli <stefano.r@variscite.com>

In linux-next 20261207, I still get:

arch/arm/boot/dts/nxp/imx/imx6ull-var-som-concerto.dtb: ethernet-phy@1
(ethernet-phy-ieee802.3-c22):
micrel,rmii-reference-clock-select-25-mhz: True is not of type 'array'
from schema $id: http://devicetree.org/schemas/property-units.yaml
arch/arm/boot/dts/nxp/imx/imx6ull-var-som-concerto.dtb: ethernet-phy@3
(ethernet-phy-ieee802.3-c22):
micrel,rmii-reference-clock-select-25-mhz: True is not of type 'array'
from schema $id: http://devicetree.org/schemas/property-units.yaml
arch/arm/boot/dts/nxp/imx/imx6ull-var-som-concerto-full.dtb:
ethernet-phy@1 (ethernet-phy-ieee802.3-c22):
micrel,rmii-reference-clock-select-25-mhz: True is not of type 'array'
from schema $id: http://devicetree.org/schemas/property-units.yaml
arch/arm/boot/dts/nxp/imx/imx6ull-var-som-concerto-full.dtb:
ethernet-phy@3 (ethernet-phy-ieee802.3-c22):
micrel,rmii-reference-clock-select-25-mhz: True is not of type 'array'
from schema $id: http://devicetree.org/schemas/property-units.yaml

Could you please take a look?

