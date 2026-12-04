Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1BBB4606A334
	for <linux-arm-kernel@archiver.kernel.org>; Fri,  4 Dec 2026 00:06:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Hw+MbYz6;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZvZAefDH
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=ywgXo6qngdBsCejCBZ7JUecFOvOEmWmgcWkzsBRK16U=; b=Hw+MbYz6tSw4XCc3saXcCddOef
	Fjfc74phMUc6rDAIcx8Kg1hEoEkarIgC+mx3E1h+OmB0EUrqxzGQGC3l77ci17dfpUbRNC4ylER4K
	YMQTFQChlvQVELNP0HxvDYQkOA8a23e8c/XUq/kJ4DJ+qnw3/nGjBh9QC0uQP8YM3qfD+lWALiZRb
	0kUM0MHk3kX3HUNoDiiPcsLIKhXaOSKTkUIwsZ8bz6N7jWfhdXrTlF2m6DUPtPM0KbF+xqfW/fAAJ
	soQGH5tF65wbqtIg6l1jKmbivvv9g1EZfQMGoHAbDhrdhnIoqH2JcqCupUZT5F65q6ljunPweWEdH
	q72cy83g==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZGoe-0000000GD15-10fg;
	Fri, 04 Dec 2026 00:06:20 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZGod-0000000GD0y-0rYN
	for linux-arm-kernel@lists.infradead.org;
	Fri, 04 Dec 2026 00:06:19 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id B06434461C;
	Fri,  4 Dec 2026 00:06:18 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 604A51F000C2;
	Fri,  4 Dec 2026 00:06:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796342778;
	bh=ywgXo6qngdBsCejCBZ7JUecFOvOEmWmgcWkzsBRK16U=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=ZvZAefDHacaL8NZ1rHNSrZrEzwoB9CjC8uRkv8aJP4YLgdyzEczypdHYcTrvoozIs
	 GIVy4F1Dej3Gww75/L1944eFKJ0O4j1vtmM7VlbcN8X/Rw/uFtKgHSEWVZPkQb8hh2
	 m8CpS5tcOtOgBKUH6tmGe7Hq8TGv4dsoz3MLMBgZ1rfXJOGISagzxPAf/bqtdSiliU
	 CrmQ+3S5ZOtvIJQ+NPGFDK5TvV5zgp2WMi8kyXl3PIjRep9gpVscLJj3p66WyFyAEx
	 7Df/4BivTUAzTAX7ei0f0yPYsB6uazef1ss1wvNyjP47W5rOEryXAETnAHME2hhPd2
	 JsD6jevu5OkUQ==
Date: Thu, 3 Dec 2026 18:06:12 -0600
From: "Rob Herring (Arm)" <robh@kernel.org>
To: Prasanth Kumar Padarthi <prasanth.padarthi10@gmail.com>
Cc: Andrew Jeffery <andrew@codeconstruct.com.au>,
	Joel Stanley <joel@jms.id.au>,
	Billy Tsai <billy_tsai@aspeedtech.com>,
	linux-kernel@vger.kernel.org,
	Uwe =?iso-8859-1?Q?Kleine-K=F6nig?= <u.kleine-koenig@baylibre.com>,
	Conor Dooley <conor+dt@kernel.org>,
	Srinivas Kandagatla <srini@kernel.org>,
	linux-aspeed@lists.ozlabs.org, devicetree@vger.kernel.org,
	Ryan Chen <ryan_chen@aspeedtech.com>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Tan Siewert <tan.siewert@9elements.com>,
	linux-arm-kernel@lists.infradead.org,
	Neal Liu <neal_liu@aspeedtech.com>
Subject: Re: [PATCH v4 1/2] dt-bindings: arm: aspeed: sbc: Describe OTP NVMEM
 provider
Message-ID: <179634277216.1858851.12876270424704320907.robh@kernel.org>
References: <20261127025817.20090-1-prasanth.padarthi10@gmail.com>
 <20261127025817.20090-2-prasanth.padarthi10@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261127025817.20090-2-prasanth.padarthi10@gmail.com>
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
X-Spam-Status: No, score=-15.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=unavailable
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


On Fri, 27 Nov 2026 08:28:16 +0530, Prasanth Kumar Padarthi wrote:
> The AST2600 secure boot controller also provides access to its OTP data
> region. Reference the NVMEM provider schema and use unevaluatedProperties
> so common NVMEM properties are accepted while unknown properties remain
> rejected. Cell offsets address OTP data rather than controller registers.
> 
> Signed-off-by: Prasanth Kumar Padarthi <prasanth.padarthi10@gmail.com>
> ---
> Validation: dt-doc-validate and the selected dt_binding_check target passed.
> The binding target used dtschema 2026.4 with a local diagnostic lookup fix
> for trailing # in schema IDs. No validation rules were disabled. Two
> unrelated TI type diagnostics remain; no SBC diagnostics were emitted.
> The valid example passed, and an unknown-property negative control failed
> as expected.
> 
>  .../devicetree/bindings/arm/aspeed/aspeed,sbc.yaml     | 10 ++++++++--
>  1 file changed, 8 insertions(+), 2 deletions(-)
> 

Reviewed-by: Rob Herring (Arm) <robh@kernel.org>


