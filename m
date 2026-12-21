Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 80557606A332
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 21 Dec 2026 10:50:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=YPojc+VY;
	dkim=pass (1024-bit key) header.d=samsung.com header.i=@samsung.com header.a=rsa-sha256 header.s=mail20170921 header.b=uSwdlRfV
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:References:Content-Type:
	Content-Transfer-Encoding:MIME-Version:Message-ID:Date:Subject:In-Reply-To:Cc
	:To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=kFw6aEHfnOSA4u+1MTdfwA0M0fCkJDf7Pc+zm56kA/M=; b=YPojc+VYDozex4
	EIinBjKYPb38FIKkJBWD99BLe5e4y2LX/RN58MuEPvvZVf+bsRScKTkaSQDumOfqoRZR94eYQT3uU
	TKTTw+ivJOjTHeo0MtG9fwByd4gef32I1m9DH8JB8wRRyyP21EeN7mueAOx3O8UH8eFwGD8a1gK2M
	4+7pUvNFeSSRLkHZ9o4kXhadNH09G8NKc9YOSk7LF80sRoSTAEXQusRByRb/mLT+eOX1aMlFxmwYa
	LEd9NgZ0bXxf7wPxfs9aQZR1sh9gYAvKFFFfyaoVptuhbGWf6uS4VI5uU2E/qEMP8MGZ54hC2ivw/
	1TTO4vNhimcuQaR0X6zA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfayC-00000007lnd-1Xfs;
	Mon, 21 Dec 2026 10:50:20 +0000
Received: from mailout1.samsung.com ([203.254.224.24])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfay1-00000007lkm-2EvB
	for linux-arm-kernel@lists.infradead.org;
	Mon, 21 Dec 2026 10:50:11 +0000
Received: from epcas5p4.samsung.com (unknown [182.195.41.42])
	by mailout1.samsung.com (KnoxPortal) with ESMTP id 20261221105003epoutp01f4ee7dc789e216c6a66b6ea0e7b17b65~zPzwS6vtU1256712567epoutp01f
	for <linux-arm-kernel@lists.infradead.org>; Mon, 21 Dec 2026 10:50:03 +0000 (GMT)
DKIM-Filter: OpenDKIM Filter v2.11.0 mailout1.samsung.com 20261221105003epoutp01f4ee7dc789e216c6a66b6ea0e7b17b65~zPzwS6vtU1256712567epoutp01f
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=samsung.com;
	s=mail20170921; t=1797850203;
	bh=kFw6aEHfnOSA4u+1MTdfwA0M0fCkJDf7Pc+zm56kA/M=;
	h=From:To:Cc:In-Reply-To:Subject:Date:References:From;
	b=uSwdlRfVSG432Ca8kmyNkZOZ4qSRCCeISXR+cCaKciq1ssPXFZ7sDkwAOlWduw1Be
	 bkSywD4xO/hzpfpLI7WBSuP0dQ2S1xYSKLvGYbZNPueyMLgFjykz7u3hbM3l5Ey/E+
	 zDYVwpEyOqoDVX3oG9hT1ej+r9+fAz/5qpVQT590=
Received: from epsnrtp02.localdomain (unknown [182.195.42.154]) by
	epcas5p3.samsung.com (KnoxPortal) with ESMTPS id
	20261221105002epcas5p37654213827e3e313214dbf2e701a2c07~zPzvxEBhM0627206272epcas5p3H;
	Mon, 21 Dec 2026 10:50:02 +0000 (GMT)
Received: from epcpadp1new (unknown [182.195.40.141]) by
	epsnrtp02.localdomain (Postfix) with ESMTP id 4jtFQL5sQ3z2SSKY; Mon, 21 Dec
	2026 10:50:02 +0000 (GMT)
Received: from epsmtip2.samsung.com (unknown [182.195.34.31]) by
	epcas5p3.samsung.com (KnoxPortal) with ESMTPA id
	20261221091543epcas5p3fc6f1a4488a6efa9ff3eef20b7f3dfa1~zOhYwl2oj2492324923epcas5p3b;
	Mon, 21 Dec 2026 09:15:43 +0000 (GMT)
Received: from INBRO002756 (unknown [107.122.3.168]) by epsmtip2.samsung.com
	(KnoxPortal) with ESMTPA id
	20261221091540epsmtip2f48ddf23ced67bd259f25345397db61c~zOhWinz-W0917409174epsmtip2S;
	Mon, 21 Dec 2026 09:15:40 +0000 (GMT)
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
In-Reply-To: <20261221-clk-samsung-nr-clks-v1-3-daab0fa130a0@oss.qualcomm.com>
Subject: RE: [PATCH 3/4] dt-bindings: clock: samsung: Remove define with
 number of clocks
Date: Mon, 21 Dec 2026 14:45:39 +0530
Message-ID: <102065302.41797850202818.JavaMail.EPCPADP1NEW$@epcpadp1new>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: quoted-printable
X-Mailer: Microsoft Outlook 16.0
Thread-Index: AQJYFwzEFvSEndjA32sya5v1NUQbbAG2ethNAmkcTNi2UStDoA==
Content-Language: en-us
X-CMS-MailID: 20261221091543epcas5p3fc6f1a4488a6efa9ff3eef20b7f3dfa1
X-Msg-Generator: CA
Content-Type: text/plain; charset="utf-8"
CMS-TYPE: 105P
X-CPGSPASS: Y
X-Hop-Count: 3
X-CMS-RootMailID: 20261221083600epcas5p34fb4c9161176411a6ea55c881882794c
References: <20261221-clk-samsung-nr-clks-v1-0-daab0fa130a0@oss.qualcomm.com>
	<CGME20261221083600epcas5p34fb4c9161176411a6ea55c881882794c@epcas5p3.samsung.com>
	<20261221-clk-samsung-nr-clks-v1-3-daab0fa130a0@oss.qualcomm.com>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261221_025009_904004_41F15966 
X-CRM114-Status: GOOD (  15.33  )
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
X-Spam-Status: No, score=-17.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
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
> Subject: [PATCH 3/4] dt-bindings: clock: samsung: Remove define with
> number of clocks
>=20
> Number of clocks supported by Linux drivers might vary - sometimes we add
> new clocks, not exposed previously.  Therefore these numbers of clocks
> should not be in the bindings, as that prevents changing them.
> Remove it entirely from the bindings, once Linux drivers stopped using th=
em.
>=20
> Signed-off-by: Krzysztof Kozlowski
> <krzysztof.kozlowski@oss.qualcomm.com>
> ---
>  include/dt-bindings/clock/exynos7-clk.h            | 12 +-----------
>  include/dt-bindings/clock/samsung,exynos7870-cmu.h |  7 -------

Probably two patches, I know exynos7 is common, but still two different SoC=
s.
Two patches will also ensure that during bisect only one SoC change is effe=
ctive.=20




