Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A7773606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Wed, 23 Dec 2026 02:35:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=afGod3yZ;
	dkim=pass (1024-bit key) header.d=samsung.com header.i=@samsung.com header.a=rsa-sha256 header.s=mail20170921 header.b=ZDihh5yS
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:References:Content-Type:
	Content-Transfer-Encoding:MIME-Version:Message-ID:Date:Subject:In-Reply-To:Cc
	:To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=2ELezhhGoryNSJS4ayduB1uj4Rjy7a3I+vtrDBtlo08=; b=afGod3yZxAA9cg
	N25R9ypyrXyL60dx9KKT0LctVVmclLT22+v/ToosPAn7zDHGZIopUFbDMTq7o2JJ+p7RbL1st8Xb6
	FFNFXRpNsZZYBX5V5GCRBzhBJ2BJ4PE2DNB7ZK3IN//x6EMcjnNb7x3spydo3TLQCiDuM2O7bu9JN
	FtGZhhCnbuN1JzqMboj2ul8WOrMh+X4+hsKqX/UvnArUkLx4PpBvAlnVW6NF8vCSSt3+p3MvfSjlo
	pjGKrViDDzY0VjEgQBr0sz2xLbtcsBzWW5aSklJq/rHmXKpwLcuT3V9OQjeu2h6FK5d3/3gVBnICu
	M9RRCq3TZOCwqvp2fdhA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgCCB-0000000ByfL-0tAv;
	Wed, 23 Dec 2026 02:35:15 +0000
Received: from mailout4.samsung.com ([203.254.224.34])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgCC6-0000000BycR-2YRE
	for linux-arm-kernel@lists.infradead.org;
	Wed, 23 Dec 2026 02:35:14 +0000
Received: from epcas5p3.samsung.com (unknown [182.195.41.41])
	by mailout4.samsung.com (KnoxPortal) with ESMTP id 20261223023502epoutp045abf5a5a88d28ac258d99a7268e74a80~zwWICsYRU0668706687epoutp04H
	for <linux-arm-kernel@lists.infradead.org>; Wed, 23 Dec 2026 02:35:02 +0000 (GMT)
DKIM-Filter: OpenDKIM Filter v2.11.0 mailout4.samsung.com 20261223023502epoutp045abf5a5a88d28ac258d99a7268e74a80~zwWICsYRU0668706687epoutp04H
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=samsung.com;
	s=mail20170921; t=1797993302;
	bh=2ELezhhGoryNSJS4ayduB1uj4Rjy7a3I+vtrDBtlo08=;
	h=From:To:Cc:In-Reply-To:Subject:Date:References:From;
	b=ZDihh5ySRC8KlK5QckPgE+TFlkvL62uftW/kWQ/qtB+FjvN+DAGR+giOcnZ9COJid
	 XcGGARtU119ruvtFfmy+m48fGmn1w7Rpc9Lc/WAU1S/I30Rl0llIYljKWKMlX+UfLA
	 Q4mchwOmsKhKcvMIvjdNAa+wosXtrGWXraD4WOXY=
Received: from epsnrtp04.localdomain (unknown [182.195.42.156]) by
	epcas5p1.samsung.com (KnoxPortal) with ESMTPS id
	20261223023502epcas5p1ba0ec57ef18881b87b74a3fa1a40bdb0~zwWHqSu5M1814918149epcas5p1F;
	Wed, 23 Dec 2026 02:35:02 +0000 (GMT)
Received: from epcpadp1new (unknown [182.195.40.141]) by
	epsnrtp04.localdomain (Postfix) with ESMTP id 4jvGLG3Ypyz6B9m5; Wed, 23 Dec
	2026 02:35:02 +0000 (GMT)
Received: from epsmtip2.samsung.com (unknown [182.195.34.31]) by
	epcas5p3.samsung.com (KnoxPortal) with ESMTPA id
	20261222162625epcas5p3e209d357fd277ceebdea43ac0495a91f~zoCu8aIO_1774617746epcas5p3s;
	Tue, 22 Dec 2026 16:26:25 +0000 (GMT)
Received: from INBRO002756 (unknown [107.122.3.168]) by epsmtip2.samsung.com
	(KnoxPortal) with ESMTPA id
	20261222162623epsmtip2dea876ba11f728ef41cdbebabda3f5c7~zoCsjAOuq2761527615epsmtip2O;
	Tue, 22 Dec 2026 16:26:23 +0000 (GMT)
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
In-Reply-To: <20261222-clk-samsung-nr-clks-v2-3-331151a43e79@oss.qualcomm.com>
Subject: RE: [PATCH v2 3/5] dt-bindings: clock: samsung,exynos7-clk: Remove
 define with number of clocks
Date: Tue, 22 Dec 2026 21:56:21 +0530
Message-ID: <360067785.01797993302480.JavaMail.EPCPADP1NEW$@epcpadp1new>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: quoted-printable
X-Mailer: Microsoft Outlook 16.0
Content-Language: en-us
Thread-Index: AQHnxMsk7f9b8rUkG9pH/MSnx70lNgDxD+dzApOSpke3OLNtwA==
X-CMS-MailID: 20261222162625epcas5p3e209d357fd277ceebdea43ac0495a91f
X-Msg-Generator: CA
Content-Type: text/plain; charset="utf-8"
CMS-TYPE: 105P
X-CPGSPASS: Y
X-Hop-Count: 3
X-CMS-RootMailID: 20261222151833epcas5p428e5fa80338b9923a9213297914eea75
References: <20261222-clk-samsung-nr-clks-v2-0-331151a43e79@oss.qualcomm.com>
	<CGME20261222151833epcas5p428e5fa80338b9923a9213297914eea75@epcas5p4.samsung.com>
	<20261222-clk-samsung-nr-clks-v2-3-331151a43e79@oss.qualcomm.com>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261222_183512_115605_F30851D9 
X-CRM114-Status: GOOD (  10.98  )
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
> Subject: [PATCH v2 3/5] dt-bindings: clock: samsung,exynos7-clk: Remove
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



