Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F2C71606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Wed, 23 Dec 2026 02:35:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=cHCNpbB5;
	dkim=pass (1024-bit key) header.d=samsung.com header.i=@samsung.com header.a=rsa-sha256 header.s=mail20170921 header.b=YvrA+TDZ
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:References:Content-Type:
	Content-Transfer-Encoding:MIME-Version:Message-ID:Date:Subject:In-Reply-To:Cc
	:To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=UEUienKTSYRRXA3cLKu1UcAJT9BvSUU+xWw+TWZ5Evo=; b=cHCNpbB5hybizG
	RWfCLEpqxNW5xao4NjHB4F+jDznp6AEP1yhb/UUhUx/f+kOYgt2deF1u2v4Oht5TipO3m2whD3lu/
	iXrgPtsXIQWMXb6Bpf84OUNxmgaN8Tq2UDze+qilEC+aqSImaZG0ZqhoMU9PEptiY3UcMCQp9LSvi
	/pfl+bVxBZUfug9bYUmaYYdVIiwUiab7pAMgr7PkWp115p8Ha/3M+JXvBKshl9e6iykBMF/w/xA7N
	OJK6TkDiRTQ1YfvQMUrnYtEA7X7rpOuKFmmbs9NnpbRQLldp6fffnqEz5myLWbXOkom5GrYQNVykp
	ye4qlK4IxAZvmn16mfyA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgCCB-0000000ByfX-1KWA;
	Wed, 23 Dec 2026 02:35:15 +0000
Received: from mailout1.samsung.com ([203.254.224.24])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgCC6-0000000BycJ-2akO
	for linux-arm-kernel@lists.infradead.org;
	Wed, 23 Dec 2026 02:35:14 +0000
Received: from epcas5p3.samsung.com (unknown [182.195.41.41])
	by mailout1.samsung.com (KnoxPortal) with ESMTP id 20261223023503epoutp017614c755ed03629e2f798234e293c8d0~zwWIPw54P2853728537epoutp01e
	for <linux-arm-kernel@lists.infradead.org>; Wed, 23 Dec 2026 02:35:03 +0000 (GMT)
DKIM-Filter: OpenDKIM Filter v2.11.0 mailout1.samsung.com 20261223023503epoutp017614c755ed03629e2f798234e293c8d0~zwWIPw54P2853728537epoutp01e
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=samsung.com;
	s=mail20170921; t=1797993303;
	bh=UEUienKTSYRRXA3cLKu1UcAJT9BvSUU+xWw+TWZ5Evo=;
	h=From:To:Cc:In-Reply-To:Subject:Date:References:From;
	b=YvrA+TDZArESZEWinNQNDh8TTXoG3lCrZaEbCMhlmyNKsNhMPFecSGDNXcHzIoovW
	 IUfCtis+sTzW3k5YOzp1G2v7r2L8kpNe4+fJ5SaM4FOOj/g1QxAoahUg1+GH4/Dsu4
	 9KkOkI6zlV+/P4jWqyTfDl0W4hB/CAuuS7p43q4E=
Received: from epsnrtp02.localdomain (unknown [182.195.42.154]) by
	epcas5p1.samsung.com (KnoxPortal) with ESMTPS id
	20261223023502epcas5p1b22bf4e36b229c4ce8dc9dccf6d57fe6~zwWH3xpks1590215902epcas5p1O;
	Wed, 23 Dec 2026 02:35:02 +0000 (GMT)
Received: from epcpadp1new (unknown [182.195.40.141]) by
	epsnrtp02.localdomain (Postfix) with ESMTP id 4jvGLG5B0Rz2SSKZ; Wed, 23 Dec
	2026 02:35:02 +0000 (GMT)
Received: from epsmtip2.samsung.com (unknown [182.195.34.31]) by
	epcas5p3.samsung.com (KnoxPortal) with ESMTPA id
	20261222162726epcas5p35e583de9b492694200fa3712df50ca65~zoDnsrsFU1154811548epcas5p3J;
	Tue, 22 Dec 2026 16:27:26 +0000 (GMT)
Received: from INBRO002756 (unknown [107.122.3.168]) by epsmtip2.samsung.com
	(KnoxPortal) with ESMTPA id
	20261222162724epsmtip2f36f6e7b653364b8f0d0d29d586213b3~zoDlYfOrT0071500715epsmtip2h;
	Tue, 22 Dec 2026 16:27:24 +0000 (GMT)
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
In-Reply-To: <20261222-clk-samsung-nr-clks-v2-4-331151a43e79@oss.qualcomm.com>
Subject: RE: [PATCH v2 4/5] dt-bindings: clock: samsung,exynos7870-cmu:
 Remove define with number of clocks
Date: Tue, 22 Dec 2026 21:57:23 +0530
Message-ID: <1653986196.21797993302714.JavaMail.EPCPADP1NEW$@epcpadp1new>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: quoted-printable
X-Mailer: Microsoft Outlook 16.0
Content-Language: en-us
Thread-Index: AQHnxMsk7f9b8rUkG9pH/MSnx70lNgJCfLD0AmkYUJu3L3wpQA==
X-CMS-MailID: 20261222162726epcas5p35e583de9b492694200fa3712df50ca65
X-Msg-Generator: CA
Content-Type: text/plain; charset="utf-8"
CMS-TYPE: 105P
X-CPGSPASS: Y
X-Hop-Count: 3
X-CMS-RootMailID: 20261222151833epcas5p1f638b6bd5b8c45ce975fea1564f07e4a
References: <20261222-clk-samsung-nr-clks-v2-0-331151a43e79@oss.qualcomm.com>
	<CGME20261222151833epcas5p1f638b6bd5b8c45ce975fea1564f07e4a@epcas5p1.samsung.com>
	<20261222-clk-samsung-nr-clks-v2-4-331151a43e79@oss.qualcomm.com>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261222_183512_116198_6C386063 
X-CRM114-Status: GOOD (  13.52  )
X-Spam-Score: -5.5 (-----)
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
X-Spam-Status: No, score=-12.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



> -----Original Message-----
> From: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
> Sent: Tuesday, December 22, 2026 8:48 PM
> To: Krzysztof Kozlowski <krzk@kernel.org>; Sylwester Nawrocki
> <s.nawrocki@samsung.com>; Chanwoo Choi <cw00.choi@samsung.com>;
> Peter Griffin <peter.griffin@linaro.org>; Alim Akhtar
> <alim.akhtar@samsung.com>; Stephen Boyd <sboyd@kernel.org>; Brian
> Masney <bmasney+clk@redhat.com>; Jerome Brunet
> <jbrunet+clk@baylibre.com>; Rob Herring <robh@kernel.org>; Conor Dooley
> <conor+dt@kernel.org>; Sam Protsenko <joe.skb7@gmail.com>
> Cc: linux-samsung-soc@vger.kernel.org; linux-clk@vger.kernel.org; linux-a=
rm-
> kernel@lists.infradead.org; devicetree@vger.kernel.org; Krzysztof Kozlows=
ki
> <krzysztof.kozlowski@oss.qualcomm.com>
> Subject: [PATCH v2 4/5] dt-bindings: clock: samsung,exynos7870-cmu: Remov=
e
> define with number of clocks
>=20
> Number of clocks supported by Linux drivers might vary - sometimes we add
> new clocks, not exposed previously.  Therefore these numbers of clocks sh=
ould
> not be in the bindings, as that prevents changing them.
> Remove it entirely from the bindings, once Linux drivers stopped using th=
em.
>=20
> Signed-off-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
> ---
Reviewed-by: Alim Akhtar <alim.akhtar@samsung.com>



