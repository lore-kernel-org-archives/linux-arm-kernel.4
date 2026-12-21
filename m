Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 618CD606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 21 Dec 2026 10:50:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=aXj/Vj6p;
	dkim=pass (1024-bit key) header.d=samsung.com header.i=@samsung.com header.a=rsa-sha256 header.s=mail20170921 header.b=UZP1yIhw
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:References:Content-Type:
	Content-Transfer-Encoding:MIME-Version:Message-ID:Date:Subject:In-Reply-To:Cc
	:To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=CCbGheXDlR7KgxVKhrmVYlnXS+zCTTYwEiK/lzJ5diM=; b=aXj/Vj6pNCTzii
	xfSmC/vYrDWHTEEa6RJ980vXDLuZGnLXUVb6Z0K5swyaovSSOnqZoCc2vW67Jj3KnLWcXHn2cF8Zb
	BzNonWw/ae0WVcsOPUH8rq5MuoEBdZ6gLLk+Af0loHEbYjf07RLF5voKO/fDlMB7yC11eYdqWes3F
	P4BhE3FwIBVblbna6HGz2BwynOfhmqP9cO7L+gB4547nkTBd1brOyb6f85He1DM4Km15vBJhM/mYb
	b4R8A2E8QulxMwa2IkLI9BcrxVv81maV4xHWrFGdC/Ds7reeisPNKKoX8RBlMrS21IZXhumsR1TtU
	yGUkxXI+A/OybWaAqAIg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfayC-00000007lnS-1Cd4;
	Mon, 21 Dec 2026 10:50:20 +0000
Received: from mailout1.samsung.com ([203.254.224.24])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfay1-00000007lkh-2Ei0
	for linux-arm-kernel@lists.infradead.org;
	Mon, 21 Dec 2026 10:50:11 +0000
Received: from epcas5p2.samsung.com (unknown [182.195.41.40])
	by mailout1.samsung.com (KnoxPortal) with ESMTP id 20261221105003epoutp0187c96f7633b191f5f796cb289c7d3045~zPzv6bDjv1256712567epoutp01d
	for <linux-arm-kernel@lists.infradead.org>; Mon, 21 Dec 2026 10:50:03 +0000 (GMT)
DKIM-Filter: OpenDKIM Filter v2.11.0 mailout1.samsung.com 20261221105003epoutp0187c96f7633b191f5f796cb289c7d3045~zPzv6bDjv1256712567epoutp01d
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=samsung.com;
	s=mail20170921; t=1797850203;
	bh=CCbGheXDlR7KgxVKhrmVYlnXS+zCTTYwEiK/lzJ5diM=;
	h=From:To:Cc:In-Reply-To:Subject:Date:References:From;
	b=UZP1yIhwj2Miw7VKK3EGcwgaRICTrfhvZXxBOyTVqIQuHpmS7Ci0vRqbXLoPUESO0
	 wEaIp++cgQzKsJsB+9JKZlTnnqz5yFV7yd6wXUJpVsKOHi69KyddxK8pxC5IWVXg+D
	 0YugxWw+uIfaL69wN1syjIWWt0LrAaPUNX31nzxY=
Received: from epsnrtp04.localdomain (unknown [182.195.42.156]) by
	epcas5p1.samsung.com (KnoxPortal) with ESMTPS id
	20261221105002epcas5p199e78adfe5a801f27fadf757968ec0cf~zPzvjGKOJ0833608336epcas5p1J;
	Mon, 21 Dec 2026 10:50:02 +0000 (GMT)
Received: from epcpadp1new (unknown [182.195.40.141]) by
	epsnrtp04.localdomain (Postfix) with ESMTP id 4jtFQL4hxhz6B9mB; Mon, 21 Dec
	2026 10:50:02 +0000 (GMT)
Received: from epsmtip1.samsung.com (unknown [182.195.34.30]) by
	epcas5p3.samsung.com (KnoxPortal) with ESMTPA id
	20261221090848epcas5p33646ed002518e0ffb6327d481de6ffef~zObWajoHO1674516745epcas5p3l;
	Mon, 21 Dec 2026 09:08:48 +0000 (GMT)
Received: from INBRO002756 (unknown [107.122.3.168]) by epsmtip1.samsung.com
	(KnoxPortal) with ESMTPA id
	20261221090846epsmtip14e9662b16b9cfcd52f3e982053b5ede7~zObUVoGOv0890008900epsmtip1e;
	Mon, 21 Dec 2026 09:08:46 +0000 (GMT)
From: "Alim Akhtar" <alim.akhtar@samsung.com>
To: "'Krzysztof Kozlowski'" <krzysztof.kozlowski@oss.qualcomm.com>,
	"'Krzysztof Kozlowski'" <krzk@kernel.org>, "'Sylwester Nawrocki'"
	<s.nawrocki@samsung.com>, "'Chanwoo Choi'" <cw00.choi@samsung.com>, "'Peter
 Griffin'" <peter.griffin@linaro.org>, "'Stephen Boyd'" <sboyd@kernel.org>,
	"'Brian Masney'" <bmasney+clk@redhat.com>, "'Jerome Brunet'"
	<jbrunet+clk@baylibre.com>, "'Rob Herring'" <robh@kernel.org>, "'Conor
 Dooley'" <conor+dt@kernel.org>, "'Sam Protsenko'" <joe.skb7@gmail.com>
Cc: <linux-samsung-soc@vger.kernel.org>, <linux-clk@vger.kernel.org>,
	<linux-arm-kernel@lists.infradead.org>, <devicetree@vger.kernel.org>
In-Reply-To: <20261221-clk-samsung-nr-clks-v1-2-daab0fa130a0@oss.qualcomm.com>
Subject: RE: [PATCH 2/4] clk: samsung: exynos7870: Do not define number of
 clocks in bindings
Date: Mon, 21 Dec 2026 14:38:44 +0530
Message-ID: <1653986196.21797850202646.JavaMail.EPCPADP1NEW$@epcpadp1new>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: quoted-printable
X-Mailer: Microsoft Outlook 16.0
Thread-Index: AQJYFwzEFvSEndjA32sya5v1NUQbbAEf7uTsAU4uq+i2XrZnoA==
Content-Language: en-us
X-CMS-MailID: 20261221090848epcas5p33646ed002518e0ffb6327d481de6ffef
X-Msg-Generator: CA
Content-Type: text/plain; charset="utf-8"
CMS-TYPE: 105P
X-CPGSPASS: Y
X-Hop-Count: 3
X-CMS-RootMailID: 20261221083603epcas5p45923b762f807b736e757c70dd905d7c1
References: <20261221-clk-samsung-nr-clks-v1-0-daab0fa130a0@oss.qualcomm.com>
	<CGME20261221083603epcas5p45923b762f807b736e757c70dd905d7c1@epcas5p4.samsung.com>
	<20261221-clk-samsung-nr-clks-v1-2-daab0fa130a0@oss.qualcomm.com>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261221_025009_900029_46DB20F7 
X-CRM114-Status: GOOD (  13.95  )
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
X-Spam-Status: No, score=-12.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



> -----Original Message-----
> From: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
> Sent: Monday, December 21, 2026 2:06 PM
> To: Krzysztof Kozlowski <krzk@kernel.org>; Sylwester Nawrocki
> <s.nawrocki@samsung.com>; Chanwoo Choi <cw00.choi@samsung.com>;
> Peter Griffin <peter.griffin@linaro.org>; Alim Akhtar
> <alim.akhtar@samsung.com>; Stephen Boyd <sboyd@kernel.org>; Brian
> Masney <bmasney+clk@redhat.com>; Jerome Brunet
> <jbrunet+clk@baylibre.com>; Rob Herring <robh@kernel.org>; Conor
> Dooley <conor+dt@kernel.org>; Sam Protsenko <joe.skb7@gmail.com>
> Cc: linux-samsung-soc@vger.kernel.org; linux-clk@vger.kernel.org; linux-
> arm-kernel@lists.infradead.org; devicetree@vger.kernel.org; Krzysztof
> Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
> Subject: [PATCH 2/4] clk: samsung: exynos7870: Do not define number of
> clocks in bindings
>=20
> Number of clocks supported by Linux drivers might vary - sometimes we add
> new clocks, not exposed previously.  Therefore these numbers of clocks
> should not be in the bindings, as that prevents changing them.
>=20
> Define number of clocks per each clock controller inside the driver direc=
tly.
>=20
> Signed-off-by: Krzysztof Kozlowski
> <krzysztof.kozlowski@oss.qualcomm.com>
> ---
Reviewed-by: Alim Akhtar <alim.akhtar@samsung.com>




