Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AB834606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 21 Dec 2026 08:25:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=UjMcklxm;
	dkim=pass (1024-bit key) header.d=samsung.com header.i=@samsung.com header.a=rsa-sha256 header.s=mail20170921 header.b=oCIvZEUZ
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:References:Content-Type:
	Content-Transfer-Encoding:MIME-Version:Message-ID:Date:Subject:In-Reply-To:Cc
	:To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=TJjdPMNlDBls7MG7PeJ18wjY3p/AtqTzboNacaK+JJs=; b=UjMcklxmcja7Le
	5kvN2pNUrHAdyhoegM3OSbP/HEXLy1ilMnNH/yyzMH7+P/SXBuSCiiATF8GN5N9PSTzMbken07rqr
	/xkAdyIplW6V4BzYLqXVWdqd3XCAmHIYQ+/nu5v/6ANGvVBvdZg/skk4sz8q3iulyTsF1elSDjQCI
	n6+MEf6pLj6Ghmojn06WprjkocCO9cC0vJOuqxjYomSGq/tEjlYo4UIaMVvPHOdKkIGeo7k4TlR4C
	t3ja/OERCyh9WBhPnfJt+7XtJVG4ZLV2aVUAVv7zvgTOkeysLCTVQlERF68AbzyeUewX+5fXyCOOK
	J+d8PVt6VXydtHvQRVUQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfYiI-00000007Swd-33dD;
	Mon, 21 Dec 2026 08:25:46 +0000
Received: from mailout1.samsung.com ([203.254.224.24])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfYiE-00000007SwF-3Xk4
	for linux-arm-kernel@lists.infradead.org;
	Mon, 21 Dec 2026 08:25:46 +0000
Received: from epcas5p4.samsung.com (unknown [182.195.41.42])
	by mailout1.samsung.com (KnoxPortal) with ESMTP id 20261221082535epoutp011c573d64b07d8273cb25109f88401516~zN1nxW5VJ0359803598epoutp01G
	for <linux-arm-kernel@lists.infradead.org>; Mon, 21 Dec 2026 08:25:35 +0000 (GMT)
DKIM-Filter: OpenDKIM Filter v2.11.0 mailout1.samsung.com 20261221082535epoutp011c573d64b07d8273cb25109f88401516~zN1nxW5VJ0359803598epoutp01G
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=samsung.com;
	s=mail20170921; t=1797841535;
	bh=TJjdPMNlDBls7MG7PeJ18wjY3p/AtqTzboNacaK+JJs=;
	h=From:To:Cc:In-Reply-To:Subject:Date:References:From;
	b=oCIvZEUZIrUmUVylOwND2UQu2Qs9FInBiXc3B774ozNQ8cFV+tzfDcIrhHJccould
	 UcoqHgrweD5zbco8eb2TCTJg6zkkMDd4MtleaxXzXJpEd/fS0pettaC9pk3CEo4aPJ
	 z7WVg+PW7jUEeVdaWDTW6zU9506MF4DA0zMYu5co=
Received: from epsnrtp03.localdomain (unknown [182.195.42.155]) by
	epcas5p2.samsung.com (KnoxPortal) with ESMTPS id
	20261221082535epcas5p25c05a62db7ad4bbba098f1e2a52b2b8b~zN1nVHex61845318453epcas5p2H;
	Mon, 21 Dec 2026 08:25:35 +0000 (GMT)
Received: from epcas5p3.samsung.com (unknown [182.195.38.94]) by
	epsnrtp03.localdomain (Postfix) with ESMTP id 4jtBCf3LpSz3hhT7; Mon, 21 Dec
	2026 08:25:34 +0000 (GMT)
Received: from epsmtip2.samsung.com (unknown [182.195.34.31]) by
	epcas5p2.samsung.com (KnoxPortal) with ESMTPA id
	20261221082533epcas5p208abaa975d9efaa5c66908bd6219a81f~zN1mC6cEf1191011910epcas5p2y;
	Mon, 21 Dec 2026 08:25:33 +0000 (GMT)
Received: from INBRO002756 (unknown [107.122.3.168]) by epsmtip2.samsung.com
	(KnoxPortal) with ESMTPA id
	20261221082531epsmtip2e3fb0b5379f914b9a765c3d83bfe9a14~zN1jsV2Mx1331113311epsmtip2X;
	Mon, 21 Dec 2026 08:25:31 +0000 (GMT)
From: "Alim Akhtar" <alim.akhtar@samsung.com>
To: "'Raghav Sharma'" <raghav.s@samsung.com>, <krzk@kernel.org>,
	<s.nawrocki@samsung.com>, <cw00.choi@samsung.com>,
	<peter.griffin@linaro.org>, <sboyd@kernel.org>, <bmasney+clk@redhat.com>,
	<jbrunet+clk@baylibre.com>, <robh@kernel.org>, <conor+dt@kernel.org>
Cc: <linux-samsung-soc@vger.kernel.org>, <linux-clk@vger.kernel.org>,
	<devicetree@vger.kernel.org>, <linux-arm-kernel@lists.infradead.org>,
	<linux-kernel@vger.kernel.org>, <is.gandhi@samsung.com>,
	<ts.amit@samsung.com>, <pokala.reddy@samsung.com>
In-Reply-To: <20261210065023.3056582-1-raghav.s@samsung.com>
Subject: RE: [PATCH v5 00/14] Add clock support for Exynos8855 SoC
Date: Mon, 21 Dec 2026 13:55:29 +0530
Message-ID: <000501dd9124$d8e688a0$8ab399e0$@samsung.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: quoted-printable
X-Mailer: Microsoft Outlook 16.0
Thread-Index: AQKE52TNYXyw8X5JwYsW7/R6fUbq5gL+b42gtgCFvMA=
Content-Language: en-us
X-CMS-MailID: 20261221082533epcas5p208abaa975d9efaa5c66908bd6219a81f
X-Msg-Generator: CA
Content-Type: text/plain; charset="utf-8"
CMS-TYPE: 105P
cpgsPolicy: CPGSC10-543,Y
X-CFilter-Loop: Reflected
X-CMS-RootMailID: 20261210063244epcas5p1a09d48a4b8e62999cf0ada41d80489fc
References: <CGME20261210063244epcas5p1a09d48a4b8e62999cf0ada41d80489fc@epcas5p1.samsung.com>
	<20261210065023.3056582-1-raghav.s@samsung.com>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261221_002543_549891_FE5013BD 
X-CRM114-Status: GOOD (  21.23  )
X-Spam-Score: -5.8 (-----)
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
X-Spam-Status: No, score=-12.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Krzysztof , Peter=20


> -----Original Message-----
> From: Raghav Sharma <raghav.s=40samsung.com>
> Sent: Thursday, December 10, 2026 12:20 PM
> To: krzk=40kernel.org; s.nawrocki=40samsung.com; cw00.choi=40samsung.com;
> peter.griffin=40linaro.org; alim.akhtar=40samsung.com; sboyd=40kernel.org=
;
> bmasney+clk=40redhat.com; jbrunet+clk=40baylibre.com; robh=40kernel.org;
> conor+dt=40kernel.org; raghav.s=40samsung.com
> Cc: linux-samsung-soc=40vger.kernel.org; linux-clk=40vger.kernel.org;
> devicetree=40vger.kernel.org; linux-arm-kernel=40lists.infradead.org; lin=
ux-
> kernel=40vger.kernel.org; is.gandhi=40samsung.com; ts.amit=40samsung.com;
> pokala.reddy=40samsung.com
> Subject: =5BPATCH v5 00/14=5D Add clock support for Exynos8855 SoC
>=20
> This patch series adds clock support for below blocks found in Exynos8855
> SoC TOP & PERIC PERIS HSI USB There are many other blocks, for which the
> support will be added in a forthcoming patch series.
> Signed-off-by: Raghav Sharma <raghav.s=40samsung.com>
> ---
> Changes in v5:
> - Addressed Peter comments about name mangling
> - Addressed Sashiko review comments
> - collected Rb tag on patch-5
> Changes in V4:
> - Addressed Peter Griffin comments about adding QCH clocks etc
> - splited CMU_PERIC to a seperate patch
> - collected Reviewed-by tags
> - no change in dt-binding, only .h in include/dt-binding is
>   updated with new clock defination, so kept all earlier Rb tags Chanegs =
in v3:
>  - Addressed Sashiko review comments
>  - Collected Reviewed-by tags
>  - In patch=232, added samsung,sysreg property to the binding,
>    somehow this was not cought by dt_binding_check
>    Have kept reviewed-by of Krzysztof on this patch Changes in v2:
> - Removed name duplicates login, as pointed by Krzysztof Kozlowski -
> Corrected the sequence of binding, driver and DT entries
> - Removed <linux/mod_devicetable.h>, as pointed by Uwe
> - Added all the TOP clocks in single patch
> - Organised the patches in the order: dt-bindings =E2=86=92=20clk-driver=
=20=E2=86=92=20dtsi=0D=0A>=20-=20Added=20Automatic=20Clock=20Gating,=20as=
=20suggested=20by=20Peter=20Griffin=20-Since=20we=20are=0D=0A>=20adding=20A=
CG,=20we=20need=20to=20add=20SYSREG,=20hence,=20added=20that=0D=0A>=20-=20F=
ollowed=20the=20name=20mangling=20strategy=20as=20mentioned=20in=20clk-gs10=
1=0D=0A>=20=0D=0A>=20link=20to=20v4:=20https://lore.kernel.org/all/20261203=
151046.1562399-1-=0D=0A>=20raghav.s=40samsung.com/=0D=0A>=20Link=20to=20v3:=
=20https://lore.kernel.org/all/20261113110612.3265841-1-=0D=0A>=20raghav.s=
=40samsung.com/=0D=0A>=20Link=20to=20v2:=20https://lore.kernel.org/all/2026=
1009120137.2801911-1-=0D=0A>=20raghav.s=40samsung.com/=0D=0A>=20Link=20to=
=20v1:=20https://lore.kernel.org/all/20260728121111.2077860-1-=0D=0A>=20rag=
hav.s=40samsung.com/=0D=0A>=20=0D=0ACan=20you=20please=20take=20a=20look=20=
at=20v5?=0D=0A=0D=0ADo=20let=20us=20know=20if=20you=20have=20further=20revi=
ew=20comments=20on=20this=20series.=0D=0A=0D=0A

