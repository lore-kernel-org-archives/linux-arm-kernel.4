Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 81519606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 21 Dec 2026 08:59:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=ukVea5Qu;
	dkim=pass (1024-bit key) header.d=samsung.com header.i=@samsung.com header.a=rsa-sha256 header.s=mail20170921 header.b=dElkXeor
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:References:Content-Type:
	Content-Transfer-Encoding:MIME-Version:Message-ID:Date:Subject:In-Reply-To:Cc
	:To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=aU0WueuD2H//Mom7lnx7a4YW4sJ+Ce+gYosnYvYHAPQ=; b=ukVea5Qut9/Jtf
	4cOcamYrVVi3rItCaHOCivEhTzz+dcZxbHQ86hAoOYbq6FGuHgj4MWYhfJqS3oL9y2KpNiiiACvAr
	VfDJ5G+EJWintm5F8K6ngne2mKd3RUhEAfcYzag3/t69Cv9icjy5Va1A9O47+iW0qw+JOQxgt+Sco
	t7reZ948tauJc/x23n4cZBOR7V63ytAQJefMLORl6iBx5wYxP1O1+DKfXyST2ysg+EC2kgoeG1rU4
	J7npMkB5Jh/AHCnrVXDj90sC4JS3SFwdtMqF4niFFSkuz9RO5LUka2RPqFH7o1p5LQA84xCwgWA+M
	SDL5CLOyJ5lZUsBVyKag==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfZEe-00000007XJ0-0N93;
	Mon, 21 Dec 2026 08:59:12 +0000
Received: from mailout1.samsung.com ([203.254.224.24])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfZEY-00000007XHq-0Tvk
	for linux-arm-kernel@lists.infradead.org;
	Mon, 21 Dec 2026 08:59:10 +0000
Received: from epcas5p1.samsung.com (unknown [182.195.41.39])
	by mailout1.samsung.com (KnoxPortal) with ESMTP id 20261221085901epoutp01d885065af48525c3cc3b708ffc817665~zOSz3tC460392203922epoutp01Z
	for <linux-arm-kernel@lists.infradead.org>; Mon, 21 Dec 2026 08:59:01 +0000 (GMT)
DKIM-Filter: OpenDKIM Filter v2.11.0 mailout1.samsung.com 20261221085901epoutp01d885065af48525c3cc3b708ffc817665~zOSz3tC460392203922epoutp01Z
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=samsung.com;
	s=mail20170921; t=1797843541;
	bh=aU0WueuD2H//Mom7lnx7a4YW4sJ+Ce+gYosnYvYHAPQ=;
	h=From:To:Cc:In-Reply-To:Subject:Date:References:From;
	b=dElkXeor1oZLSYOuqtQYMG9K+7la1iFiCzE3waeIXYBoflPC8NKh6aImJj71EeSk+
	 U185jrc7TQy+vBP4aZp7W3JCRx3qk3DnT//z1lJtPBJfpOl37z8y1PGXRt68t6M300
	 3wK6ZXJkuEPQoZHGVj+zNxqZKBLRuGT3YPyezzHw=
Received: from epsnrtp04.localdomain (unknown [182.195.42.156]) by
	epcas5p3.samsung.com (KnoxPortal) with ESMTPS id
	20261221085901epcas5p3740d216c3f17cd65bc581be0f89cf851~zOSzYLtoH0275202752epcas5p3y;
	Mon, 21 Dec 2026 08:59:01 +0000 (GMT)
Received: from epcas5p2.samsung.com (unknown [182.195.38.89]) by
	epsnrtp04.localdomain (Postfix) with ESMTP id 4jtByD279gz6B9m9; Mon, 21 Dec
	2026 08:59:00 +0000 (GMT)
Received: from epsmtip2.samsung.com (unknown [182.195.34.31]) by
	epcas5p1.samsung.com (KnoxPortal) with ESMTPA id
	20261221085859epcas5p1bc23d00eeba139b0eb386bd4015163d5~zOSyDgQuO2366423664epcas5p18;
	Mon, 21 Dec 2026 08:58:59 +0000 (GMT)
Received: from INBRO002756 (unknown [107.122.3.168]) by epsmtip2.samsung.com
	(KnoxPortal) with ESMTPA id
	20261221085857epsmtip2360e0a66d1d220da56dea6bde6309b5c~zOSvwTAjD3036330363epsmtip2X;
	Mon, 21 Dec 2026 08:58:57 +0000 (GMT)
From: "Alim Akhtar" <alim.akhtar@samsung.com>
To: "'Krzysztof Kozlowski'" <krzk@kernel.org>, "'Raghav Sharma'"
	<raghav.s@samsung.com>, <s.nawrocki@samsung.com>, <cw00.choi@samsung.com>,
	<peter.griffin@linaro.org>, <sboyd@kernel.org>, <bmasney+clk@redhat.com>,
	<jbrunet+clk@baylibre.com>, <robh@kernel.org>, <conor+dt@kernel.org>
Cc: <linux-samsung-soc@vger.kernel.org>, <linux-clk@vger.kernel.org>,
	<devicetree@vger.kernel.org>, <linux-arm-kernel@lists.infradead.org>,
	<linux-kernel@vger.kernel.org>, <is.gandhi@samsung.com>,
	<ts.amit@samsung.com>, <pokala.reddy@samsung.com>
In-Reply-To: <5f9ecc81-a8e3-4665-b342-3b7e41a163cc@kernel.org>
Subject: RE: [PATCH v5 00/14] Add clock support for Exynos8855 SoC
Date: Mon, 21 Dec 2026 14:28:55 +0530
Message-ID: <001301dd9129$846d38a0$8d47a9e0$@samsung.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: quoted-printable
X-Mailer: Microsoft Outlook 16.0
Thread-Index: AQKE52TNYXyw8X5JwYsW7/R6fUbq5gL+b42gAj8EkG4CqFYTrLXZUzSA
Content-Language: en-us
X-CMS-MailID: 20261221085859epcas5p1bc23d00eeba139b0eb386bd4015163d5
X-Msg-Generator: CA
Content-Type: text/plain; charset="utf-8"
CMS-TYPE: 105P
cpgsPolicy: CPGSC10-543,Y
X-CFilter-Loop: Reflected
X-CMS-RootMailID: 20261210063244epcas5p1a09d48a4b8e62999cf0ada41d80489fc
References: <CGME20261210063244epcas5p1a09d48a4b8e62999cf0ada41d80489fc@epcas5p1.samsung.com>
	<20261210065023.3056582-1-raghav.s@samsung.com>
	<000501dd9124$d8e688a0$8ab399e0$@samsung.com>
	<5f9ecc81-a8e3-4665-b342-3b7e41a163cc@kernel.org>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261221_005907_632708_A0C0E6FD 
X-CRM114-Status: GOOD (  19.82  )
X-Spam-Score: -5.3 (-----)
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
X-Spam-Status: No, score=-7.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



> -----Original Message-----
> From: Krzysztof Kozlowski <krzk=40kernel.org>
> Sent: Monday, December 21, 2026 2:12 PM
> To: Alim Akhtar <alim.akhtar=40samsung.com>; 'Raghav Sharma'
> <raghav.s=40samsung.com>; s.nawrocki=40samsung.com;
> cw00.choi=40samsung.com; peter.griffin=40linaro.org; sboyd=40kernel.org;
> bmasney+clk=40redhat.com; jbrunet+clk=40baylibre.com; robh=40kernel.org;
> conor+dt=40kernel.org
> Cc: linux-samsung-soc=40vger.kernel.org; linux-clk=40vger.kernel.org;
> devicetree=40vger.kernel.org; linux-arm-kernel=40lists.infradead.org; lin=
ux-
> kernel=40vger.kernel.org; is.gandhi=40samsung.com; ts.amit=40samsung.com;
> pokala.reddy=40samsung.com
> Subject: Re: =5BPATCH v5 00/14=5D Add clock support for Exynos8855 SoC
>=20
> On 21/12/2026 09:25, Alim Akhtar wrote:
> >> link to v4: https://lore.kernel.org/all/20261203151046.1562399-1-
> >> raghav.s=40samsung.com/
> >> Link to v3: https://lore.kernel.org/all/20261113110612.3265841-1-
> >> raghav.s=40samsung.com/
> >> Link to v2: https://lore.kernel.org/all/20261009120137.2801911-1-
> >> raghav.s=40samsung.com/
> >> Link to v1: https://lore.kernel.org/all/20260728121111.2077860-1-
> >> raghav.s=40samsung.com/
> >>
> > Can you please take a look at v5?
> >
> > Do let us know if you have further review comments on this series.
> I do little review just before and during the merge window, so probably n=
ot
> soon, but more important this has unanswered Sashiko comments of which
> at least few look reasonable. As I explained on DT IRC a few days ago - d=
on't
> be surprised if patches are unreviewed if Sashiko feedback is unaddressed=
.
>=20
Thanks for a quick reply. The v5 change list does mentioned that few of the=
 Sashiko comments where fixed,
those were the important ones.=20
I am not sure if expectation is to reply to all the Sashiko comments?=20
When Sashiko-bot replied, looks like it didn=E2=80=99t=20copy=20me,=20will=
=20check=20with=20Raghav=20offline.=20=0D=0A=0D=0A>=20Best=20regards,=0D=0A=
>=20Krzysztof=0D=0A=0D=0A

