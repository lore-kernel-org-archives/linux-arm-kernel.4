Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7F35C606A31F
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 31 Dec 2026 07:47:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=z/efNzSn;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AdvqWxMJ
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=kjUGrx3nxWA52vazBH21fjQttFoEdIjRKfzzri65PCE=; b=z/efNzSn7xoTi+kplnQR+nxQUt
	gHav6pm9XE1fDzUtRoRHWh/VZRD2c2RXM/uIrauRavN2RclvaaGMhhEO0SFWgPvh6UfHy0d9Q6fKg
	0wKY99xcCi8Ka1dUXPyzYJUCtbfdOMLtRFZTUJ8iEQCqWYeJG0IZIEu3xmhLukurl/exd+zzOgZ5H
	/SP9cX6MPtVjgdlu8UOiqZFKdmhiDPFw+05mLCFrYrK45nE282js7tT6km6m7LdiJPjWXYzXUSkuG
	7ObQA2XznqeZcNexXpazMnGF8yxvZ8X2fiHp5cwZ0WAaZ96lpp3Vf6H7//TVt503IiCNLMm6clRdi
	ErWAUXxw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xjAt7-000000071GV-1K2U;
	Thu, 31 Dec 2026 07:47:53 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xjAt5-000000071GF-1aHk;
	Thu, 31 Dec 2026 07:47:51 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 8317F60A06;
	Thu, 31 Dec 2026 07:47:50 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 108691F000DA;
	Thu, 31 Dec 2026 07:47:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798703270;
	bh=kjUGrx3nxWA52vazBH21fjQttFoEdIjRKfzzri65PCE=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=AdvqWxMJq/E5mawlGWRhNueLXbbsljY5wkKsqM0zEjZPQuyb8e1hKa1T9WxDAD00k
	 HD2Zy7fF/Wc4jyKmSPMsjyeI2EycvJGiztaSb6UfnQ9H9DA4y7ZtXbZn2patOQhEie
	 295S2qJ0UqusMZTUbHGz3ehYH4REF16qT7Jo9iHftHn6jshplgzszoLwflTyjM89z4
	 ajcSYEzLLVtThoim4tE7VVsRfPKH+hvHGI+MggY/eiXyZnWS4JdeJZROiRbefY49c0
	 OJby9zzpgw4in4ADjtfJpSrDRTop88e0uFY9T3FKBEbLXJJCFqPhBwif8V3hksiGCY
	 dzUK39G0r0DJQ==
Date: Thu, 31 Dec 2026 08:47:45 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Josema <jomadeto@gmail.com>
Cc: Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Neil Armstrong <neil.armstrong@linaro.org>, Martin Blumenstingl <martin.blumenstingl@googlemail.com>, 
	Jerome Brunet <jbrunet@baylibre.com>, Kevin Hilman <khilman@baylibre.com>, devicetree@vger.kernel.org, 
	linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
	linux-amlogic@lists.infradead.org
Subject: Re: [PATCH v5 1/3] dt-bindings: vendor-prefixes: add Magicsee
Message-ID: <20261231-smiling-happy-dormouse-2ffa9c@quoll>
References: <20261230-magicsee-c400-plus-v5-0-6e6472dd33ee@gmail.com>
 <20261230-magicsee-c400-plus-v5-1-6e6472dd33ee@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <20261230-magicsee-c400-plus-v5-1-6e6472dd33ee@gmail.com>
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

On Wed, Dec 30, 2026 at 09:23:28AM +0100, Josema wrote:
> Add vendor prefix for Magicsee Technology Co., Ltd., manufacturer of
> the Magicsee C400 Plus TV box.
> 
> Signed-off-by: Josema <jomadeto@gmail.com>

We do not take anonymous patches. Please sign with full name or get your
identity known.

Also, how did it reach v5? Where is any changelog?

Best regards,
Krzysztof


