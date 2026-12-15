Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C50AA606A31F
	for <linux-arm-kernel@archiver.kernel.org>; Tue, 15 Dec 2026 05:19:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=4zRm8If1;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jFCqTlte
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=BqMdlwbbFQ2dbOyrU/FTnq/OKpXBGnB4hBcJjW14BSM=; b=4zRm8If1JYgUMIjGEMzObRnb7h
	loU3r/WtBSw8ZewDRdM8J3tiCzm6SXL1j9zaRJJ+uIQFkAFKMfyuE/0FvNKTxn65LCWaVRsWWmAWG
	G6fQRTpkCrMYQncuoBJGxbr5khm6TV7UvKxhFaKnr/GU51VGxyUnS2fFpRaYXp+0oQFpkhB1VTgXS
	pyOe2uaLXyosFDWukvV6LZ8Wsl6LMALnT06JN9OJwImzrInyAGyTs1nUxkagPrzZHWhCSMn2F+sUj
	3upm6d8StCVjacg2XSS+eq+P6xw6ZislzZOs0MQCiuv+j5oAxedx+TSp+Gyv8DRfhcBTSyVqEZwJG
	QsygWH4g==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdKwD-00000009eNW-3kLs;
	Tue, 15 Dec 2026 05:18:57 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdKwC-00000009eNE-4BLp
	for linux-arm-kernel@lists.infradead.org;
	Tue, 15 Dec 2026 05:18:57 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 36AF561C69;
	Tue, 15 Dec 2026 05:18:56 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0C3C51F00936;
	Tue, 15 Dec 2026 05:18:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797311935;
	bh=BqMdlwbbFQ2dbOyrU/FTnq/OKpXBGnB4hBcJjW14BSM=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=jFCqTlteeSKeUrYZp2gZ+k9QmyGz3dKSp+0LWdDMSJ9cP21nqwYhZOiqM/wn/J37d
	 RfPP3X/P/cjCXAVZPwW8X6f26Q5+qXYCkRcQWW6yud0K9wpvSILtMb88CUMoY1kdDE
	 WbanfkTDb/FkgmsLyAhFoNhHe2r6cL12FErXt8/f0dL6huVhx9JWNElWIabe1B6fRN
	 wAVkQ3Xjh6Vcdi2nWk4B8Vb8L1dc7nBlql6ETcVi1v+St/zy9aMJ8bOWgIktfsZyO2
	 LC3LnunqSt901mZbsnPEIXjfzCZgSkJzjnL1UVix7QFRmah9NxLSor8+oi+WTDd/fI
	 aILKZumeuV5dw==
Date: Tue, 15 Dec 2026 06:18:52 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: David Yang <mmyangfl@gmail.com>
Cc: linux-watchdog@vger.kernel.org, 
	Wim Van Sebroeck <wim@linux-watchdog.org>, Guenter Roeck <linux@roeck-us.net>, 
	Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
	Conor Dooley <conor+dt@kernel.org>, Wei Xu <xuwei5@hisilicon.com>, devicetree@vger.kernel.org, 
	linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org
Subject: Re: [PATCH v3 1/4] dt-bindings: watchdog: hisilicon,hi3798cv200-wdt:
 Add HiSilicon STB watchdog
Message-ID: <20261215-defiant-logical-pig-7ec58f@quoll>
References: <20261211223853.1543818-1-mmyangfl@gmail.com>
 <20261211223853.1543818-2-mmyangfl@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <20261211223853.1543818-2-mmyangfl@gmail.com>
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
X-Spam-Status: No, score=-7.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Sat, Dec 12, 2026 at 06:38:44AM +0800, David Yang wrote:
> +allOf:
> +  - $ref: watchdog.yaml#
> +
> +properties:
> +  compatible:
> +    const: hisilicon,hi3798cv200-wdt
> +
> +  reg:
> +    maxItems: 1
> +
> +  clocks:
> +    maxItems: 1
> +
> +  clock-frequency:
> +    description: Frequency of clock in Hz

clocks tell that, drop.

Best regards,
Krzysztof


