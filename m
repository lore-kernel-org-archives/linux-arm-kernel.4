Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 38C42606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Wed,  9 Dec 2026 23:03:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=xvCM6Gnn;
	dkim=pass (2048-bit key) header.d=codeconstruct.com.au header.i=@codeconstruct.com.au header.a=rsa-sha256 header.s=2022a header.b=hfy9q5Lo
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:MIME-Version:
	Content-Transfer-Encoding:Content-Type:References:In-Reply-To:Date:Cc:To:From
	:Subject:Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=+vYoDezEqFdwMQJ3JgOnpPm9zfjrFSPRUS5ilabWrg0=; b=xvCM6GnnADLWnHfaT2fEIss453
	BU6lT6t0Csr31vvKyw+v+f3lPvR+afsnzznCkPwQVGvcg2fN6G8gASDg55vomSYdS7bBgUvL4cOy9
	lTgf1csFNSn7uq1f9s4Tn/yB55i4rNzxx9naVynLLsvbg/8bQOUzW2vmMIuwezYZBJRHYNFySdXpH
	Wl0qUhv6q5NaA+MKARwXZ3xuNH64bBNmzeC9D2a/T7lM8F3oTMJsyQ9D0psmX7X3rEBhhc88vbfY0
	yKETmvRU9Tg5Sqizq+i1uQ5y93140KlR+vcdBYaUK5HnXTxjkbsDs2F+VSqO5C4XxbW6Q3UDfT2Wt
	eiTT8YBw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbQgl-0000000DQ5n-1Dyl;
	Wed, 09 Dec 2026 23:03:07 +0000
Received: from pi.codeconstruct.com.au ([203.29.241.158] helo=codeconstruct.com.au)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbQgh-0000000DQ5N-20FS
	for linux-arm-kernel@lists.infradead.org;
	Wed, 09 Dec 2026 23:03:05 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=codeconstruct.com.au; s=2022a; t=1796857376;
	bh=+vYoDezEqFdwMQJ3JgOnpPm9zfjrFSPRUS5ilabWrg0=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=hfy9q5Lod5bnon0Wfgo0wxrE7zBYUJdE34MX0TZJQp760Vd8/vE1mcIyM5LDZJWZg
	 Le+xiAWuLoovxuFhPw+h35OnMxUFOiXNZ9sqE8tSSrAt++F8oSQhsdIMvXiAMBMJBD
	 5+gCNlhuoLjm937HTOxeNE4XbY7NEoHQHh3CG1VVBjhzNGG23RofqPILPlWcE0pAJf
	 bK/LNhDiQaYtiFwt0tzx5BqCDs1CC3NErbclpM6971QVudRfjOKD/9e9/8JcSkTagn
	 +rhF5dxKNzkBIvFCyDyJX4Thz9SVXRvXVQLqXYQxkn37jgGJ2xMY1pEhTXl9BVCeo/
	 q7ul0OleQa2aQ==
Received: from [192.168.68.117] (unknown [180.150.112.139])
	by mail.codeconstruct.com.au (Postfix) with ESMTPSA id EC0F06017F;
	Thu, 10 Dec 2026 07:02:53 +0800 (AWST)
Message-ID: <8a7594228415300dae98b6cbedd7f748a5c10d8c.camel@codeconstruct.com.au>
Subject: Re: [PATCH v3 0/5] arm64: dts: nuvoton: Improve MA35D1 support
From: Andrew Jeffery <andrew@codeconstruct.com.au>
To: Miquel Raynal <miquel.raynal@bootlin.com>, Jacky Huang
	 <ychuang3@nuvoton.com>, Shan-Chun Hung <schung@nuvoton.com>, Avi Fishman
	 <avifishman70@gmail.com>, Tomer Maimon <tmaimon77@gmail.com>, Tali Perry
	 <tali.perry1@gmail.com>, Patrick Venture <venture@google.com>, Nancy Yuen
	 <yuenn@google.com>, Benjamin Fair <benjaminfair@google.com>, Rob Herring
	 <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley
	 <conor+dt@kernel.org>, Arnd Bergmann <arnd@arndb.de>
Cc: Thomas Petazzoni <thomas.petazzoni@bootlin.com>, Steam Lin
	 <STLin2@winbond.com>, linux-arm-kernel@lists.infradead.org, 
	openbmc@lists.ozlabs.org, devicetree@vger.kernel.org, 
	linux-kernel@vger.kernel.org, Krzysztof Kozlowski <krzk@kernel.org>, Conor
 Dooley <conor.dooley@microchip.com>, stable@vger.kernel.org
Date: Thu, 10 Dec 2026 09:32:53 +1030
In-Reply-To: <20261209-perso-ma35d1-upstream-dts-v3-0-ea3af72cf809@bootlin.com>
References: <20261209-perso-ma35d1-upstream-dts-v3-0-ea3af72cf809@bootlin.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
User-Agent: Evolution 3.56.2-0+deb13u1 
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261209_150303_725856_085477B6 
X-CRM114-Status: GOOD (  13.75  )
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
X-Spam-Status: No, score=-11.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, 2026-12-09 at 14:55 +0100, Miquel Raynal wrote:
> I am in possession of an MA35D1 NuMaker board. The SPI controller has
> been contributed, but:
> 1- it lacks a DT description
> 2- it does not work with current clock driver
> =C2=A0=C2=A0 [fixed]
> 3- it can be improved
> =C2=A0=C2=A0 [done]
>=20
> This series is addressing #1.
>=20
> Signed-off-by: Miquel Raynal <miquel.raynal@bootlin.com>
> ---
> Changes in v3:
> - No change, just resending the DT bits alone since the clock bits have
> =C2=A0 been applied.
> - Link to v2: https://lore.kernel.org/r/20260904-perso-ma35d1-upstream-dt=
s-v2-0-30ce255a401f@bootlin.com
>=20
> Changes in v2:
> - Edit the binding file to mention the new compatible.
> - Add a model and a compatible for that board.
> - Link to v1: https://lore.kernel.org/r/20260813-perso-ma35d1-upstream-dt=
s-v1-0-bb237fd7c3c2@bootlin.com
>=20
> ---
> Miquel Raynal (5):
> =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 dt-bindings: nuvoton: Add NuMaker compatib=
le
> =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 arm64: dts: nuvoton: Add QSPI0 node
> =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 arm64: dts: nuvoton: Add NuMaker board
> =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 arm64: dts: nuvoton: ma35d1: Drop HXT cloc=
k output name
> =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 arm64: dts: nuvoton: ma35d1: Add LXT cryst=
al and clock-names

I've applied patches 1-3 to bmc/linux nuvoton/arm64/dt as Jacky had
already provided tags for them. I've conservatively not applied 4 and 5
for the moment, pending Jacky's review, though I have no concern with
them myself.

Thanks,

Andrew

