Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 12B44606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Wed, 23 Dec 2026 09:29:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=dVSt3Xi8;
	dkim=pass (2048-bit key, unprotected) header.d=gahingwoo.com header.i=@gahingwoo.com header.a=rsa-sha256 header.s=fm3 header.b=XNmY8U5e;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=lXg/jjZv
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=X2CffZwm0mJRnNnaK3tll2hcDGeXdeyyEakmIzeA8Ag=; b=dVSt3Xi85XgHcb
	kNxndkH45hccTg6EmRHP9MswYil1qxrEQp1pGaODS8A032BjFinPotsdJSlsTzSRCfO2mF9CsAJpx
	S+9zYqPojAB6EXkJi3qs0XnCURBjKMoeEmDlKTTm8G+Qd+QZqRrk6i7HKl4eBPSUnyJyWmZWq8i+G
	6Q4Y9tQ39ehgnoxDIOitYqP6E+TTsdFKhMP5Omze1E5Oih59WtUuMFErszHXe6y34g3rrjpE8Jl9x
	YZH8mDz9unKwU34t1iK8GpzGmD6iy83LkOyRe7Zga83/70pLzDBkvKodiDkgR3NgB18ADZwjwcT4V
	MyseCQe2IO01wzDLHpbA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgIeO-0000000CtNo-3nP3;
	Wed, 23 Dec 2026 09:28:51 +0000
Received: from fhigh-b7-smtp.messagingengine.com ([202.12.124.158])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgIeL-0000000CtMp-326T
	for linux-arm-kernel@lists.infradead.org;
	Wed, 23 Dec 2026 09:28:47 +0000
Received: from phl-compute-03.internal (phl-compute-03.internal [10.202.2.43])
	by mailfhigh.stl.internal (Postfix) with ESMTP id 100B47A0355
	for <linux-arm-kernel@lists.infradead.org>; Wed, 23 Dec 2026 04:28:45 -0500 (EST)
Received: from phl-frontend-03 ([10.202.2.162])
  by phl-compute-03.internal (MEProxy); Wed, 23 Dec 2026 04:28:45 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gahingwoo.com;
	 h=cc:cc:content-transfer-encoding:content-type:date:date:from
	:from:in-reply-to:in-reply-to:message-id:mime-version:references
	:reply-to:subject:subject:to:to; s=fm3; t=1798018123; x=
	1798104523; bh=X2CffZwm0mJRnNnaK3tll2hcDGeXdeyyEakmIzeA8Ag=; b=X
	NmY8U5eVzYTsJVuB2UlgknyDF9XOu4von1EkJ9ZUVRpmmYPMvvke37JK4fvduH/I
	gicHA5z/jVKJZqW+XO7XnoOBBxiX5uNYaY6lZj94qf6b7BDNGQlnuiKTrXmtQbm3
	Z55rDbyx+HhFyoIzfngkhyhjeNcjqK7D8+4YmrxNioN4DFbF+YSjOQlRYO3rwBBg
	xEAIZgi4trfXPn8kuubbfKjhrNuUoLQpiF9qxBZmuN+jDwUbLGLDK4LnEIoqrUqV
	SPZK9s6MXQJVsNfsUE6oax02TbenYQaOjAQbZ50NjD3JjYTEdnF5cJR/aDMFqQ/g
	sRZguREEymhnAx58EG/eg==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:date:date:feedback-id:feedback-id:from:from
	:in-reply-to:in-reply-to:message-id:mime-version:references
	:reply-to:subject:subject:to:to:x-me-proxy:x-me-sender
	:x-me-sender:x-sasl-enc; s=fm1; t=1798018123; x=1798104523; bh=X
	2CffZwm0mJRnNnaK3tll2hcDGeXdeyyEakmIzeA8Ag=; b=lXg/jjZv3yW38qxpo
	RQ5oBhl1419u5TvRHUAQRm7E0I+UHDUNbnWGnHv2FvL0gJR8/7gJO2t4CBCaKQ1D
	O/krdfsh31DTEx+qoNZtw9qRa09vB1J6DZwY0+cVZ3JVZrGXFDjMXbdlhdOsF8Tp
	7DWRCooKLXnGHAD90GVNgEzQ3PH/qU2Ho+YS6t/KcRRRzdFynAbc96k/grtRx4YF
	AqKy6xNjFyDPpfPJccP4KRHk3SFVjfFDIqaSNv82ttZi1XCrjem+PTe0p2ptpbsI
	X5l70c6+qEo5q+mDgQKeT/t+5j/IAkvZJ/s1Zdz71FNOll4aualX/edYyHOETDKi
	GScMg==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=gahingwoo.com a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1798018123; d=gahingwoo.com;
	mf=PGdhaGluZ0BnYWhpbmd3b28uY29tPg==;
	rt=PGxpbnV4LWFybS1rZXJuZWxAbGlzdHMuaW5mcmFkZWFkLm9yZz4=;
	s=fm3:rsa-sha256:KaxVJdHMa37ao/xT3IdzJXukZDgfnsTzPARiqstXbDzB4yc
	iRXUwhQHLkaFCE7x3Y7D3IMtC4jvZ49HjOqMKLAeIPfR9dxFkyDtCzi/824jIB5B
	AEnsgRLp7KHmPZ3UxpTNn8CRnS0+8bKbRZXS7YgB3ncPkYA2UBgQSFxFr0YfIdrf
	YrYsD2tM+TOC6zi4z7XuZmNnNU8NaLTFindGVIhatlq5Kk5DDkyWfA+UZ7skqXwc
	CGYCNjmQfJWNqp6p6H4Th6LTAbNVgaP6JSCYLxwFteQFAtPLMZXbRq5SeUmewKSO
	wtp+y/n/KfUEf/G/2BWcRvBO0Sbsht/XtAp64MA==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=11;
	hn=cc,content-transfer-encoding,date,feedback-id,from,
	in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:cbhxwrejNn9lgqI1ZO3iNDwWWjEUGbkB2qiVF0y1sww=:X2CffZwm0mJRnNnaK3tll2hcDGeXdeyyEakmIzeA8Ag=;
X-ME-Sender: <xms:SpQrax6rT1PUbuvUzaqrL3d2yw_Bpubwmqs_Yn6aNiduAHftxNiIOw>
    <xme:SpQra5TkhVeX9WZJ5F5QdE3DxFbnY8mqIhLB8YEWcbTsV0GOUdcIrIpTDTDOdheUJ
    U4tAUIkBFhqV6NLgZxltq-IkxKIKuT5XrRllL7dO2xK3JvdUeIxbEo>
X-ME-Received: <xmr:SpQra-nqlUz2rTJvppHkEHV71rpPKTPsaADv-wqkiUzuEz8aXQnoYYp9o3_E01v0s1sGOSxHaPRocBHVw7FY8dkmswh9fZ_q4cqTl526Pg>
X-ME-Proxy-Cause: dmFkZTFQIFqK+Gx/yK4j16+7VZK85joRGMJLtopV83nryAlxfcViyqL3/akkNiFHndSVZS
    JimlttwIYLtal8L0bG3tsvn2iZz0eAtttOr/Jj2yXqzGZYdcnac9mg1uVqz1by0CDcvM0V
    8MMV2iV7aFShA3aw8adAmZgAhcHvDZ0rinFpvZpKVciwXiTagfklSOHU4xKMywRhFJhUk5
    cZgjd7wtaPFsjVqYW5a80t4yV4qVN2/hdlIWwfMBod4yXT+9XjIt9OimjvWiMdqBcq0u8Z
    eMiCeHAoEJN+BrSXMrEiopeB5UeJ1n0IidsHmSKmZ/P6Dqw/OsF2PqAwT2iKRmy6hVLwsP
    wJo0SaBg5PMp8w5u5yHbFh6kG+LplDCobgjDx+cVv1WxIg4rq14Bl/IbGqNLvcE4LDBSI8
    XhK3/vB89nA1Nzzg98RmUY0628v+0HIQ0woHDTUe1quMuq6oJEZE11fsFs7d06oXRsKV4q
    Z2PbgFJPRRpAKS5Hx3gtkSsUuu9lmmpRk0rvSRUAaSuwvvLn1k8jw8xisv2fxxJWc9qP24
    NGRP5sebR9GirYq2wSh3iwlegaY3HddRCRLoBwe1FBaINIzWh7M8V0zbNaIz7WV9TXxzbO
    m5a71RqwSSqOUE3WRPRi368RZBw4m0XJlM/1U0KxuWJ9yg3IuBqCRpNx+dDA
X-ME-Proxy: <xmx:SpQra1R_FQUARxNVvUKC_jwHjk1ZPLnL53cUkErw_GcEL80mu4GbCA>
    <xmx:SpQra9uzJ0h6bmVsW24bJbUN8P0Mm7xtLasCxXEa81H44cmk7puBhQ>
    <xmx:SpQra27JDFBsWAfvuSlsJylvxrt7k6UVeD_ApUaX6lTrXd_Z7RT94w>
    <xmx:SpQrawgItggJHAJLQ4CnmfOdcjxVUoaQxliktnmlDvA2tRSdDxyW5g>
    <xmx:S5QrazzF2n1VWgOJBAbjV23rjZo2O9XeTTFI6s2DAbC8BAh-aSwcq2b_>
Feedback-ID: i7a5e4b5f:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Wed,
 23 Dec 2026 04:28:39 -0500 (EST)
From: Jiaxing Hu <gahing@gahingwoo.com>
To: Krzysztof Kozlowski <krzk@kernel.org>
Cc: Jiaxing Hu <gahing@gahingwoo.com>,
	Midgy BALON <midgy971@gmail.com>,
	Tomeu Vizoso <tomeu@tomeuvizoso.net>,
	Heiko Stuebner <heiko@sntech.de>,
	Oded Gabbay <ogabbay@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	dri-devel@lists.freedesktop.org,
	linux-rockchip@lists.infradead.org,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v19 2/7] dt-bindings: npu: rockchip: add rockchip,rk3576-rknn-core
Date: Wed, 23 Dec 2026 22:28:17 +1300
Message-ID: <20261223.reply-v19-2-rebase@gahingwoo.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <179795421476.221401.13470484182166941515.b4-reply@b4>
References: <179795421476.221401.13470484182166941515.b4-reply@b4>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261223_012845_846045_9E009031 
X-CRM114-Status: UNSURE (   6.87  )
X-CRM114-Notice: Please train this message.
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
X-Spam-Status: No, score=-9.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, Dec 22, 2026, Krzysztof Kozlowski wrote:
> All this will conflict with other patches in-flight, so be sure one of
> you rebase that part correctly.

Yes. If the RK3568 series goes in first, I will rebase this on top of it.

Jiaxing

