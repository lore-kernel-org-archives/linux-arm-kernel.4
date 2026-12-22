Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EE72C606A337
	for <linux-arm-kernel@archiver.kernel.org>; Tue, 22 Dec 2026 08:28:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=h1Ds+jNX;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DVJU66Bm
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=m4qMijACiY2QQkx3Xjq3wTwGyx8JpQNLUdjVvsG1bIY=; b=h1Ds+jNXU67lPr8+dzRbQnt/Dz
	7EcnXN3qfj7A9BVJDTe2u6Y8y2SHPL7DoQmQbsKNQEOFKTjSGyGBRtZzkkwGTPZ9uqemKKc7jOcoP
	H/AqrOAO9tez7EKCienz11MZMBnqfFkY5P2K/3qqIsG+wFR93Rn5509y2Z6/TydMGQPCvFpqlKVd4
	n6XBD1kuyqIJ8ojPPRcFwgnQpIrsp+qJGJWLmhXyW7rYeM0FRKQrSKCZbVGDQQoO3uDJZB+dDWKPJ
	34fiR16TviQlVhqxOAtNRKsyBPPCw9FDpJWJKxB9+eAUswSgPQ0uwuH1u5zxuy+uoNPHnHn7O70yk
	aTd/UOMg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfvEs-0000000A4os-07Hh;
	Tue, 22 Dec 2026 08:28:54 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfvEr-0000000A4oR-1yoE
	for linux-arm-kernel@lists.infradead.org;
	Tue, 22 Dec 2026 08:28:53 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id CAEAC41B0B;
	Tue, 22 Dec 2026 08:28:52 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0CDD91F000DA;
	Tue, 22 Dec 2026 08:28:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797928132;
	bh=m4qMijACiY2QQkx3Xjq3wTwGyx8JpQNLUdjVvsG1bIY=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=DVJU66BmFMGxHERhOIpn8dglzmvkXBl4sjuiQ6X6rlLzCi+LCzbWXZOwkl3x5VyXZ
	 L/3SoLknr6P+1HMzGH2ZbwFRAhh0nHkIJ+vkvr3mwfZ7WMVBae0rkZQn1sCncEoV6M
	 Xt0io9D8iIWKhHz5Y7rq/1CkvGuuRwoBETsAVFe89iGpzI+ZCn85cLCcU4FsmgFPHs
	 7AdUB32yiOvcc/bU+2iUAr9bGlgXavA9tmWk2oHiKS4091Vd0zjpzKOd3jjjtmu8R+
	 PsBFrC0dVco/WsR0FeFGIYwuluAHO2Ax9sXJ1KZFGizL1DsfELjYJPOGmkn4ki18ip
	 7h0es6dnhQBuQ==
Date: Tue, 22 Dec 2026 09:28:49 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Aiden Isik <aidenisik@member.fsf.org>
Cc: Alim Akhtar <alim.akhtar@samsung.com>, 
	linux-samsung-soc@vger.kernel.org, linux-kernel@vger.kernel.org, devicetree@vger.kernel.org, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Rob Herring <robh@kernel.org>, 
	Peter Griffin <peter.griffin@linaro.org>, Conor Dooley <conor+dt@kernel.org>, 
	linux-arm-kernel@lists.infradead.org
Subject: Re: [PATCH v4 2/5] dt-bindings: soc: samsung: exynos-pmu: Add
 Exynos5515 compatible
Message-ID: <20261222-visionary-poised-sparrow-efdb38@quoll>
References: <20261221-for-next-lucky7-v4-0-53db140646c2@member.fsf.org>
 <20261221-for-next-lucky7-v4-2-53db140646c2@member.fsf.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <20261221-for-next-lucky7-v4-2-53db140646c2@member.fsf.org>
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
X-Spam-Status: No, score=-17.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


On Mon, 21 Dec 2026 20:08:56 +0000, Aiden Isik wrote:
> Add exynos5515-pmu compatible to the device tree bindings documentation.
> Use the samsung,exynos7-pmu compatible, as it works the same for Exynos7
> and Exynos5515.
> 
> Signed-off-by: Aiden Isik <aidenisik@member.fsf.org>
> ---
>  Documentation/devicetree/bindings/soc/samsung/exynos-pmu.yaml | 1 +
>  1 file changed, 1 insertion(+)
> 

Acked-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>

Best regards,
Krzysztof





