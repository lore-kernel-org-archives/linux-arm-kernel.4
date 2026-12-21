Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 95C79606A334
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 21 Dec 2026 10:50:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=IOg2PXHr;
	dkim=pass (1024-bit key) header.d=samsung.com header.i=@samsung.com header.a=rsa-sha256 header.s=mail20170921 header.b=nwNTjZAU
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:References:Content-Type:
	Content-Transfer-Encoding:MIME-Version:Message-ID:Date:Subject:In-Reply-To:Cc
	:To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=GJb2Qw9Y4w7WkdcqQheLuTMkqQR+eJOLY1+bNTHEaPI=; b=IOg2PXHrg7nL7K
	x9Obu1rQyib9CErrjnKk+LUotVokG0DApvusJMRbzi8+GF+puMVcHmIp9eI3iiOeI1QCzmYDXsMS3
	1ZAFgq7nbPCHMitG2/HM4DylKZGCLghzHJjqH36QGFr9rhaFUJ8fu0/3zibdmP+3zNsO/HWuCv9Nj
	Ho2oSGp3wk4QfHlqraYzYSSwgu1kwjbXk6D6q6O4g8xJ0CQ/KI0PnlUfwzmgMmDmBypCaDqC6sEAa
	Ar075CU6xql6z7r1rmJHZagY/SsiyRWVGItzcMIaLZVtI0bSplnb5+VU/kl9us1M84qdUlHSYXOCS
	npqpQFe81ZEO7tqxQCyw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfayC-00000007lns-26BN;
	Mon, 21 Dec 2026 10:50:20 +0000
Received: from mailout2.samsung.com ([203.254.224.25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfay1-00000007lkk-3yef
	for linux-arm-kernel@lists.infradead.org;
	Mon, 21 Dec 2026 10:50:12 +0000
Received: from epcas5p1.samsung.com (unknown [182.195.41.39])
	by mailout2.samsung.com (KnoxPortal) with ESMTP id 20261221105003epoutp0245426bab3bcc7110420b2f919589ff86~zPzwBYJZ12426024260epoutp02C
	for <linux-arm-kernel@lists.infradead.org>; Mon, 21 Dec 2026 10:50:03 +0000 (GMT)
DKIM-Filter: OpenDKIM Filter v2.11.0 mailout2.samsung.com 20261221105003epoutp0245426bab3bcc7110420b2f919589ff86~zPzwBYJZ12426024260epoutp02C
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=samsung.com;
	s=mail20170921; t=1797850203;
	bh=GJb2Qw9Y4w7WkdcqQheLuTMkqQR+eJOLY1+bNTHEaPI=;
	h=From:To:Cc:In-Reply-To:Subject:Date:References:From;
	b=nwNTjZAUadXW4/jZwo6wd3Qrnh6cFFVERZPax10R3oFYOXpwSXPHwyIWgK8/oTTQs
	 BI/irxt+xNC3w0gJ0KkSngNkEv1wx68acOlq7HHvkTvjPFB7jbtN+XmRHz2pgyQdYm
	 koBt0Chuko0yY5Y8EVUzy9fBelMIsXKgJwLtvp9Q=
Received: from epsnrtp01.localdomain (unknown [182.195.42.153]) by
	epcas5p2.samsung.com (KnoxPortal) with ESMTPS id
	20261221105003epcas5p28d5607fce205675ea81c51a791024c14~zPzv5EGAm1017910179epcas5p26;
	Mon, 21 Dec 2026 10:50:03 +0000 (GMT)
Received: from epcpadp1new (unknown [182.195.40.141]) by
	epsnrtp01.localdomain (Postfix) with ESMTP id 4jtFQM0Bk5z6B9m4; Mon, 21 Dec
	2026 10:50:03 +0000 (GMT)
Received: from epsmtip1.samsung.com (unknown [182.195.34.30]) by
	epcas5p4.samsung.com (KnoxPortal) with ESMTPA id
	20261221091711epcas5p46f89557bc10818d273e65dbf33106bcb~zOirLJKcg0438704387epcas5p48;
	Mon, 21 Dec 2026 09:17:11 +0000 (GMT)
Received: from INBRO002756 (unknown [107.122.3.168]) by epsmtip1.samsung.com
	(KnoxPortal) with ESMTPA id
	20261221091709epsmtip165037ab2d28914e92810b324f9176202~zOio3-zP71348113481epsmtip1M;
	Mon, 21 Dec 2026 09:17:09 +0000 (GMT)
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
In-Reply-To: <20261221-clk-samsung-nr-clks-v1-4-daab0fa130a0@oss.qualcomm.com>
Subject: RE: [PATCH 4/4] dt-bindings: clock: exynos850: Remove unused
 DPU_NR_CLK
Date: Mon, 21 Dec 2026 14:47:07 +0530
Message-ID: <360062456.61797850203021.JavaMail.EPCPADP1NEW$@epcpadp1new>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
X-Mailer: Microsoft Outlook 16.0
Thread-Index: AQJYFwzEFvSEndjA32sya5v1NUQbbAIY98uhAm43NNS2TfBK0A==
Content-Language: en-us
X-CMS-MailID: 20261221091711epcas5p46f89557bc10818d273e65dbf33106bcb
X-Msg-Generator: CA
Content-Type: text/plain; charset="utf-8"
CMS-TYPE: 105P
X-CPGSPASS: Y
X-Hop-Count: 3
X-CMS-RootMailID: 20261221083610epcas5p47b8691bb006f5bacbbb96f417d117eb5
References: <20261221-clk-samsung-nr-clks-v1-0-daab0fa130a0@oss.qualcomm.com>
	<CGME20261221083610epcas5p47b8691bb006f5bacbbb96f417d117eb5@epcas5p4.samsung.com>
	<20261221-clk-samsung-nr-clks-v1-4-daab0fa130a0@oss.qualcomm.com>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261221_025010_342774_6BA8119E 
X-CRM114-Status: GOOD (  11.53  )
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
> Subject: [PATCH 4/4] dt-bindings: clock: exynos850: Remove unused
> DPU_NR_CLK
> 
> Number of clocks of Exynos850 clock controller was moved from the bindings
> to driver code in commit 56d62cd46dee ("clk: samsung:
> exynos850: do not define number of clocks in bindings"), but one define
> DPU_NR_CLK was left alone.  It is not used anywhere and not needed at all.
> 
> Signed-off-by: Krzysztof Kozlowski
> <krzysztof.kozlowski@oss.qualcomm.com>
> ---

Reviewed-by: Alim Akhtar <alim.akhtar@samsung.com>




