Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EDB2D606A687
	for <linux-arm-kernel@archiver.kernel.org>; Sat,  2 Jan 2027 08:51:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=WtitRfuw;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=irz6o9GR
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:
	Content-Transfer-Encoding:Content-Type:MIME-Version:References:Message-ID:
	Subject:Cc:To:From:Date:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=j38zF5F4d069lKBTyRIiU76BnXR0mI1/aYQcQgQ8KLw=; b=WtitRfuwZGlEizD8lVHLzB1HAa
	PGTcnycD0U+d78yNEdLU8snMTmVdKnSiywqid4O40rIk5nqWnBZjMHObg5j1DSMN3HL5lVsoVhkvx
	qiS0ffzaYIdTTq+0U+7TbbgeJmGXqUPMeCrRB9S+J/s55AK3vGqcXx0xR2JhvZZNOYSua3HkCm8CN
	kjRIhoB/8zuQNJdcsDTgREwQzVdBsIY8BWip6dbBGWvpjbTH615xzVNUrTfQwcL4AbOkhUsRwdoWJ
	XR5PmUcfj/YW5h6g/4oMWScALSLB6aowiY5eRU+lrOYFpxuv/8ixIQuxrp5KUhubEZ3SHUCMo92rB
	PDvU7QIg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.3 #2 (Red Hat Linux))
	id 1xjupu-00000002GQT-256m;
	Sat, 02 Jan 2027 08:51:38 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.3 #2 (Red Hat Linux))
	id 1xjupt-00000002GQE-3VFa
	for linux-arm-kernel@lists.infradead.org;
	Sat, 02 Jan 2027 08:51:37 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id E8A5860115;
	Sat,  2 Jan 2027 08:51:36 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7205D1F000C4;
	Sat,  2 Jan 2027 08:51:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798879896;
	bh=j38zF5F4d069lKBTyRIiU76BnXR0mI1/aYQcQgQ8KLw=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=irz6o9GRcnkfhMCVNgkBMvGGgAsmc0ZANmzBEBC1n6hVFXiGsX4LqS8sv0roh2aZN
	 +gedw5HgThPxMxKOGomLuCcJkFkWebTudUi+QMLLysOCa/EkpgbwwFKA1ZG7AesB17
	 sYFMUnfvfkqDlwwkGwR+vSZL2PB+Gj+PdoIReVYnjn3LSgpbwrjYr0/mBSJ3stse/F
	 nm9TaWG3DDPTnMV+mY/xRry1fgzQ9E5rxetC1aGf6fyAjJ4np4DV91qoifXwu+530v
	 D8StTU/DaqPPsMUErzVBzjUa/sfw478gIBYHaNwvCWeuGE66Hhtp3ShwAYspyMFNR9
	 93WWys4T3uOZg==
Date: Sat, 2 Jan 2027 09:51:32 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: =?utf-8?B?QW5kcsOp?= Draszik <andre.draszik@linaro.org>
Cc: Alim Akhtar <alim.akhtar@samsung.com>, 
	Alexey Klimov <alexey.klimov@linaro.org>, Ulf Hansson <ulfh@kernel.org>, 
	Conor Dooley <conor+dt@kernel.org>, Tudor Ambarus <tudor.ambarus@linaro.org>, 
	linux-samsung-soc@vger.kernel.org, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
	devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
	Rob Herring <robh@kernel.org>, Peter Griffin <peter.griffin@linaro.org>
Subject: Re: [PATCH v10 1/3] dt-bindings: soc: google: add google,gs101-dtzpc
Message-ID: <20270102-poised-spaniel-of-completion-db3f18@quoll>
References: <20261228-b4-gs101-pmu-bindings-v10-0-7147996543f4@linaro.org>
 <20261228-b4-gs101-pmu-bindings-v10-1-7147996543f4@linaro.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable
In-Reply-To: <20261228-b4-gs101-pmu-bindings-v10-1-7147996543f4@linaro.org>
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
X-Spam-Status: No, score=-17.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


On Mon, 28 Dec 2026 16:46:26 +0000, Andr=C3=A9 Draszik wrote:
> The Exynos Distributed TrustZone Protection Control (D_TZPC) provides
> an interface to the protection bits that are included in the TrustZone
> design in a secure system. It configures each area of the memory as
> secure or non-secure.
>=20
> Reviewed-by: Rob Herring (Arm) <robh@kernel.org>
> Reviewed-by: Peter Griffin <peter.griffin@linaro.org>
> Signed-off-by: Andr=C3=A9 Draszik <andre.draszik@linaro.org>
> ---
>  .../bindings/soc/google/google,gs101-dtzpc.yaml    | 42 ++++++++++++++++=
++++++
>  MAINTAINERS                                        |  1 +
>  2 files changed, 43 insertions(+)
>=20

Acked-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>

Best regards,
Krzysztof





