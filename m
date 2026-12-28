Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 69F91606A31F
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 28 Dec 2026 10:36:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=q1yrYCzn;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lynu/bHL
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:
	Content-Transfer-Encoding:Content-Type:MIME-Version:References:Message-ID:
	Subject:Cc:To:From:Date:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=ULQBO28IArLBfL3VEBX1c8DUTOLK3A58xz7Zms32WOk=; b=q1yrYCzniB1Hyx173oEKDKuZ7U
	1Qoj2r6YmMMo4zTMQ/extaQIx23DXSEODCWvmFGMn0qeh5gB7eu29ke0+36S86mwVF8Lr56/z1gZr
	Vksb1svPZ9xih6a5PayOuBXfLZ9Mt0Ke4uOCVkYPtJ4lTZfpo9veCN0yVicOUJs9SZtNog1w0u5ce
	i1KIwxCePpCqOKBM7+0azWJ2OeuYxGyI+rdJ1R3II7vQWtupSQkLhEJ7eXrT9u6nheEmQ9jV/sjeo
	o8+T+3ENLTYOWxbT4+j1hp12UKIGd6kWi8KjhDP4iuutwrDQJgZyafQcUIe2XtqWYGRiTU6rCbQda
	lGbZolQg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xi85u-00000001vNQ-00Mp;
	Mon, 28 Dec 2026 10:36:46 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xi85o-00000001vIf-0evQ
	for linux-arm-kernel@lists.infradead.org;
	Mon, 28 Dec 2026 10:36:40 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id D027642B6C;
	Mon, 28 Dec 2026 10:36:39 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 86D451F000DA;
	Mon, 28 Dec 2026 10:36:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798454199;
	bh=ULQBO28IArLBfL3VEBX1c8DUTOLK3A58xz7Zms32WOk=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=lynu/bHL89hGtpGp3Jl5r8Dr4q0158PpFo5uSlHdM8Tp4wVh4dDsFbDRG2VxymSky
	 4u9CaJXaFxzaNk5e30ql9HNCiabEOvO4sUYOmw5HyWV6QHkG9aIFbqaQ1+UjG3R+HJ
	 kaAspB6Ckri8WNhITi+Sfm2muSBQWrrHn6+ufiTMf2jY57njdABZQf3Xv6SsZc4FMw
	 NRrxAbZ+oaR5avR9OErm123vCs+92Klh+1UT4DViV0F5yv2mtTLzAuxTlemci0wjvJ
	 sfOEpTC0CBLpf0dFbSoSDTNlGWZrd3SDkBqC34ZpitvH1RQgz9vNnuHsBPgmeBKvrF
	 WZXAZerTsF9wA==
Date: Mon, 28 Dec 2026 11:36:35 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: =?utf-8?B?QW5kcsOp?= Draszik <andre.draszik@linaro.org>
Cc: Rob Herring <robh@kernel.org>, Ulf Hansson <ulfh@kernel.org>, 
	Peter Griffin <peter.griffin@linaro.org>, devicetree@vger.kernel.org, linux-pm@vger.kernel.org, 
	linux-samsung-soc@vger.kernel.org, Liam Girdwood <lgirdwood@gmail.com>, 
	Marek Szyprowski <m.szyprowski@samsung.com>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
	linux-kernel@vger.kernel.org, Mark Brown <broonie@kernel.org>, 
	Alexey Klimov <alexey.klimov@linaro.org>, Conor Dooley <conor+dt@kernel.org>, 
	linux-arm-kernel@lists.infradead.org, Alim Akhtar <alim.akhtar@samsung.com>, 
	Tudor Ambarus <tudor.ambarus@linaro.org>
Subject: Re: [PATCH v9 1/9] dt-bindings: power: samsung: add google,gs101-pd
Message-ID: <20261228-vagabond-masked-slug-c4e255@quoll>
References: <20261226-gs101-pd-v9-0-82aed26e3e52@linaro.org>
 <20261226-gs101-pd-v9-1-82aed26e3e52@linaro.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable
In-Reply-To: <20261226-gs101-pd-v9-1-82aed26e3e52@linaro.org>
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
X-Spam-Status: No, score=-16.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


On Sat, 26 Dec 2026 08:28:54 +0000, Andr=C3=A9 Draszik wrote:
> Add support for the Google GS101 version of the Exynos power domains. A
> new compatible is needed because register fields have changed and
> because power domain operations involve interfacing with the TrustZone
> protection control on newer Exynos SoCs.
>=20
> Power domains can also have a power supply linked to them, so add
> optional support for that as well. It is believed that all (existing)
> platforms could benefit from this, so it is not limited to
> google,gs101-pd.
>=20
> Reviewed-by: Rob Herring (Arm) <robh@kernel.org>
> Reviewed-by: Peter Griffin <peter.griffin@linaro.org>
> Signed-off-by: Andr=C3=A9 Draszik <andre.draszik@linaro.org>
> ---
>  .../devicetree/bindings/power/pd-samsung.yaml      | 37 ++++++++++++++++=
++++--
>  1 file changed, 34 insertions(+), 3 deletions(-)
>=20

Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>

Best regards,
Krzysztof





