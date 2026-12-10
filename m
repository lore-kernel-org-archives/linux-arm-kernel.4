Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BA201606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 10 Dec 2026 09:40:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=R0F56tgU;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=LY7IcNTC
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:Message-ID:Date:References:In-Reply-To:Subject:Cc:
	To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=aFCrw5rWVyguF5chJn5xts/0IDxPYSO7aLdeJyeDWiM=; b=R0F56tgUO/Sm4O
	1BF34SNPwrK+uCxiGZAtWsEchZFqtMC9+RDQ6e0ypFzwCjqUuhd6ChZgL1t66gGIa72hDcAivf5C7
	sacx2VTkOdEM1YqvZfAoNFfxLyqoOTD2G7oczViZV8q9HeiUPuuEkD8xwb2Nb5DAdGCB/QOAJXCrD
	v3Yz/SrRisW4T4oolw86zpMi9vlHrKl7hY64uj6M97a7f/VescqvruawYXShaweqpQNFU9oPyaKqo
	kMVUShV97FcR9NwEGBlpaBUpz9jjLCdIuaFYfcypzAhqc6RLtLDNUkI5Mi1/ecFIj0/i4cQpm2K++
	G634Kw4u/UQAeNO/8fnw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbadU-0000000EP6R-2nVq;
	Thu, 10 Dec 2026 09:40:24 +0000
Received: from smtpout-03.galae.net ([185.246.85.4])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbadQ-0000000EP4T-001z
	for linux-arm-kernel@lists.infradead.org;
	Thu, 10 Dec 2026 09:40:23 +0000
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-03.galae.net (Postfix) with ESMTPS id BB22C4E418EB;
	Thu, 10 Dec 2026 09:40:17 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 8A7BE604ED;
	Thu, 10 Dec 2026 09:40:17 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id AEAE711ED161C;
	Thu, 10 Dec 2026 10:40:05 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1796895616; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=aFCrw5rWVyguF5chJn5xts/0IDxPYSO7aLdeJyeDWiM=;
	b=LY7IcNTCor/rNWZevuxtkiWK/ruYyJLDGvEn/4qW+d9xznKifJe/XVEZHxGDC0kN36PTpZ
	wdVsU78QRVyOcCLWrcnysD7ZxF7ZY8GznaU3Vu5x+/mHvbpVDjPUQy4MIelVB+rR4XLC8j
	gvfyGbbtNVj4FJCHGohIn1IHgKcyf+Q28O1tkc1w0iQ3xW9fZLFAf4tAS3uaU29vl+85h2
	6OM9MKWSLGYFS7Yrsr5MsxRd6aORXLKXQy0syAzc//V14CmoF3Gm2OWO6Own4MiwJkv3jJ
	1My9IBVTH45sPJRh6X2+8Lw+SEQvzYfiPx6jpwTMYQZM1CCYfISZYAaHxMXa8w==
From: Miquel Raynal <miquel.raynal@bootlin.com>
To: Jacky Huang <ychuang570808@gmail.com>
Cc: Andrew Jeffery <andrew@codeconstruct.com.au>,  Jacky Huang
 <ychuang3@nuvoton.com>,  Shan-Chun Hung <schung@nuvoton.com>,  Avi Fishman
 <avifishman70@gmail.com>,  Tomer Maimon <tmaimon77@gmail.com>,  Tali Perry
 <tali.perry1@gmail.com>,  Patrick Venture <venture@google.com>,  Nancy
 Yuen <yuenn@google.com>,  Benjamin Fair <benjaminfair@google.com>,  Rob
 Herring <robh@kernel.org>,  Krzysztof Kozlowski <krzk+dt@kernel.org>,
  Conor Dooley <conor+dt@kernel.org>,  Arnd Bergmann <arnd@arndb.de>,
  Thomas Petazzoni <thomas.petazzoni@bootlin.com>,  Steam Lin
 <STLin2@winbond.com>,  linux-arm-kernel@lists.infradead.org,
  openbmc@lists.ozlabs.org,  devicetree@vger.kernel.org,
  linux-kernel@vger.kernel.org,  Krzysztof Kozlowski <krzk@kernel.org>,
  Conor Dooley <conor.dooley@microchip.com>,  stable@vger.kernel.org
Subject: Re: [PATCH v3 0/5] arm64: dts: nuvoton: Improve MA35D1 support
In-Reply-To: <ae2ac3ff-d009-4855-bfad-182d279f3cb6@gmail.com> (Jacky Huang's
	message of "Thu, 10 Dec 2026 13:47:56 +0800")
References: <20261209-perso-ma35d1-upstream-dts-v3-0-ea3af72cf809@bootlin.com>
	<8a7594228415300dae98b6cbedd7f748a5c10d8c.camel@codeconstruct.com.au>
	<ae2ac3ff-d009-4855-bfad-182d279f3cb6@gmail.com>
User-Agent: mu4e 1.12.12; emacs 30.2
Date: Thu, 10 Dec 2026 10:40:04 +0100
Message-ID: <87ecbp1nkb.fsf@bootlin.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Last-TLS-Session-Version: TLSv1.3
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261210_014020_198217_03FFA8EA 
X-CRM114-Status: GOOD (  11.08  )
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
X-Spam-Status: No, score=-6.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hello,

> I noticed one issue with the ordering of patches 4 and 5. With the
> updated clock driver
> in clk-nuvoton (4154c8b3d3bc), hxt_gate falls back to the registered
> clock name
> "clk_hxt" when the DT has no named "hxt" input. Patch 4 removes that
> output name
> before patch 5 adds clock-names, so hxt_gate can be left without a
> parent at the
> intermediate commit.

That's actually right, thanks for pointing that.

> I'd suggest dropping patch 4 and applying patch 5 while keeping
> clock-output-names =3D "clk_hxt".
> The controller can still find the crystal through its named "hxt" input;
> the output name doesn't
> need to change.

I'd still like to remove the output name, since it becomes redundant
once the input is named. So rather than dropping patch 4, I'll invert 4
and 5. Since the patches touch the same context it's going to conflict,
so I'll respin the 2 last patches.

Thanks,
Miqu=C3=A8l

