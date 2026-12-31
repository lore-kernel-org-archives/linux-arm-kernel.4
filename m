Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5AA88606A31F
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 31 Dec 2026 07:48:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=OJLZCA2G;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HRsGZpoe
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=Uz+4rVpBonAUYAin20QFtD/tOtxcZHCSUsZAM7BCX8w=; b=OJLZCA2GFkn/uCovG3EEt2iLDO
	mEZjumibpUdmGe9ZBv54ejSFqZ9rpAly0Ve80CVWkCBPxRxVSH9So/wUjrex0wzpmADUSeHI6Ncig
	jnoiYZblBgrEz0/Jbk5HXZtiyJZSqa+t7iipFGQ/Z0FSxEB+dCZhbS3ZfUz/zXePS4J260o31sSZ+
	6bQ/lNjDhfMKME/0owo6i1yssHdPM+uYmBQxnJK4mC0tC03x3F62XffQFGF5yu83a8g4avHMuQZXP
	tBx/B7C846lgdJiwdiymy58XK0FyH8+kT0fnZm8Uc2cOs4pv1DwcmzPJTtv/zg6GGAUekDw9xgY6E
	SeUg1/bA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xjAtG-000000071JY-1vFF;
	Thu, 31 Dec 2026 07:48:02 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xjAtF-000000071Iv-1DU9;
	Thu, 31 Dec 2026 07:48:01 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id C701B416E9;
	Thu, 31 Dec 2026 07:48:00 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 378C81F000DA;
	Thu, 31 Dec 2026 07:47:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798703280;
	bh=Uz+4rVpBonAUYAin20QFtD/tOtxcZHCSUsZAM7BCX8w=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=HRsGZpoeMFpxC0FaRDYwk5wjVNW27MHeQbxp/7S7nphqlat2desQ195OhcaxKvlbK
	 vpK6JMv+FRlV/SPDciWMdr82H65HS/q4m+Ia4ZMhyfLBVdB2KJsot69nePiIBJivxF
	 U/NCvru+bS8RRkI7M32wScnlqve2dKldYqmOgwMUhfjaNpq54gA+H9pz7HNQc/yJLR
	 na0RWEu+/bqN/0KrgInEfsHYMqooBsTpb04GEiyUiIddOSSY7Uprs0rXARqRSaSXbL
	 A5jFWTUvG59cTxRLD5qE56bcxhrlw9DbfOlLycXv2yorJOsYA3mLXHNluxC7DFnJSd
	 EX8lFATexS6fg==
Date: Thu, 31 Dec 2026 08:47:56 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Josema <jomadeto@gmail.com>
Cc: Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Neil Armstrong <neil.armstrong@linaro.org>, Martin Blumenstingl <martin.blumenstingl@googlemail.com>, 
	Jerome Brunet <jbrunet@baylibre.com>, Kevin Hilman <khilman@baylibre.com>, devicetree@vger.kernel.org, 
	linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
	linux-amlogic@lists.infradead.org
Subject: Re: [PATCH v5 2/3] dt-bindings: arm: amlogic: add Magicsee C400 Plus
Message-ID: <20261231-black-pigeon-of-enrichment-6eca67@quoll>
References: <20261230-magicsee-c400-plus-v5-0-6e6472dd33ee@gmail.com>
 <20261230-magicsee-c400-plus-v5-2-6e6472dd33ee@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <20261230-magicsee-c400-plus-v5-2-6e6472dd33ee@gmail.com>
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
X-Spam-Status: No, score=-11.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, Dec 30, 2026 at 09:23:29AM +0100, Josema wrote:
> Add the board compatible for the Magicsee C400 Plus, an Amlogic S912
> (GXM) based TV box.
> 
> Signed-off-by: Josema <jomadeto@gmail.com>

Same problem.

Best regards,
Krzysztof


