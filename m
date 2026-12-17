Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 94B7C606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 17 Dec 2026 07:12:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=UuNW3k4J;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SLsBWLov
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Message-Id:Date:References:
	In-Reply-To:Cc:To:From:Subject:Content-Transfer-Encoding:Content-Type:
	MIME-Version:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=O1kF0CG1En8ab8tPAPJ3tZrg4wOd3821MzMrPZW5WaM=; b=UuNW3k4J2qVAWx
	a/nymNohKfkXDBZHZar3WkYyVK3BWigvBpq/XtU2V4asSsX+9Jejf/MsEkIBdQcnFPKSsqbV6glQa
	Y+MSiflytmL8mbKbbhFAFY5toqSzx0IuGbEsl+v7Brt+9vFeGNmq2wXaGdb8Xk2w3TnYIcdDeZlgA
	mUe4o55I5RFg53Ii43GqgXVexXwI951pABFl6SWeuU6W0cOXovdEB6ulF9cI3MSi5aFz/qm4zZq+W
	4BXK5/vkBWBEW95J80wUjsjGI2nhs/fx4tCMUYj+VrL5x1M7jbE72moKViC/RF7YIZE6UzEDMsZzi
	+2+pa+rJms+j5TQCfUfg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xe5ez-0000000Fv5u-1ddo;
	Thu, 17 Dec 2026 07:12:17 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xe5ex-0000000Fv5j-2vWg
	for linux-arm-kernel@lists.infradead.org;
	Thu, 17 Dec 2026 07:12:15 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 27655609F4;
	Thu, 17 Dec 2026 07:12:15 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2691C1F00936;
	Thu, 17 Dec 2026 07:12:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797491534;
	bh=O1kF0CG1En8ab8tPAPJ3tZrg4wOd3821MzMrPZW5WaM=;
	h=Subject:From:To:Cc:In-Reply-To:References:Date;
	b=SLsBWLoviyORB/7IiXpJcDcRLqxs1y2bom3T8GPeQDDdR+SMwaYgOgVbfxug0oZKj
	 7xj+TQtlbmdrp5A7lFa4TeKPX6u3HW5/hxPtOUvU1iqDSNGWHZ2l58tgiLBtt18AYa
	 QhzYp6A56G9TUuQjC/FsAaLLWyVL1mpMGRdXSnULX42cBAvt8fmqsWXfQSJfGhAe8u
	 +3I9nhtSAcJxygErvaGPLaqQAzNhgXcc5GeuEOfE6CeJj1hcXVWWyMEtm6PF2qic2w
	 24YbicjEiA4D76fc3AzcWkgkss8o/dIp6QlXpg87LjMoXjOzl8IGjO3o0jt4fHUx5f
	 dAY53GmiGFAZg==
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH v3 1/2] dt-bindings: spmi: Add Google LGA SPMI
 controller
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Vamshi Gajjela <vamshigajjela@google.com>
Cc: Stephen Boyd <sboyd@kernel.org>, Abel Vesa <abelvesa@kernel.org>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Doug Anderson <dianders@chromium.org>, 
 =?utf-8?q?Uwe_Kleine-K=C3=B6nig?= <u.kleine-koenig@baylibre.com>, 
 Philipp Zabel <p.zabel@pengutronix.de>, 
 Peter Griffin <peter.griffin@linaro.org>, 
 =?utf-8?q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>, 
 Tudor Ambarus <tudor.ambarus@linaro.org>, Jim Wylder <jwylder@google.com>, 
 devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-samsung-soc@vger.kernel.org, google-soc@lists.linux.dev, 
 linux-kernel@vger.kernel.org, Krzysztof Kozlowski <krzk@kernel.org>
In-Reply-To: <20261216094143.440240-2-vamshigajjela@google.com>
References: <20261216094143.440240-1-vamshigajjela@google.com>
 <20261216094143.440240-2-vamshigajjela@google.com>
Date: Thu, 17 Dec 2026 08:12:11 +0100
Message-Id: <179749153113.21796.693056214841981390.b4-reply@b4>
X-Mailer: b4 0.17-dev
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
X-Spam-Status: No, score=-15.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 2026-12-16 15:11 +0530, Vamshi Gajjela wrote:
> Document the device tree bindings for the SmartDV Technologies MIPI SPMI
> master controller integrated in Google Tensor SoCs starting with the G5
> generation (codename: laguna, canonically written as "lga").
> 
> Signed-off-by: Vamshi Gajjela <vamshigajjela@google.com>
> ---
> Changes in v3 (dropped Krzysztof's Reviewed-by for re-review):
> - Make "resets" optional (not required): Tensor G5 has two instances of
>   this controller IP: one exposes a reset line to the AP, while the
>   other has its reset managed internally by firmware. In v2 I had focused
>   on the AP-reset-exposed instance when marking "resets" required.
> - Add optional "interrupts" and "power-domains" properties.

Please send complete bindings, not partial ones which receive review
being later dropped.

Best regards,
Krzysztof

-- 
Krzysztof Kozlowski <krzk@kernel.org>

