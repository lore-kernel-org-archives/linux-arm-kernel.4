Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C231A606A323
	for <linux-arm-kernel@archiver.kernel.org>; Wed,  2 Dec 2026 14:22:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=OX5SY6GI;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jkITTB4w
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=14h0rZIVaca9a4mruHQxzmi+/t1jzl31tw2KuhN1K2s=; b=OX5SY6GI4KiFLmX9XwH/T1bgte
	qxQaAdL0OySXFv56uHqyTDVZxarGYItF5pO2WBoUicPSgDOXTMi+CUru/nFEaM2qjrOaZPRdKRzCE
	LwJkCq2iwr18OtC/y3FSq8USEY4UC/yLzETlSX93+wAaKa4Xj7MqWw2pU93usn8Begyj0zDZOXEFR
	3ZNXws9rr7bwcBZqEFRFBKZBj/wwZxvNEzSuqGSLhUKVhmiF9U/8+hTL/1kXZGFCduydGBBT7ZFHV
	K/OhCXjKzIQfv7Towgtr5ZDvNIRezVwzeAX1hLn+OFDWO/A3zI0r0LF8ML1X9Hz3bWM8BMmx9K878
	24jWPXiQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYlDd-0000000BjiT-2WoP;
	Wed, 02 Dec 2026 14:22:01 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYlDb-0000000Bjhe-3mRF
	for linux-arm-kernel@lists.infradead.org;
	Wed, 02 Dec 2026 14:21:59 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 925064583C;
	Wed,  2 Dec 2026 14:21:59 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B79A01F000C1;
	Wed,  2 Dec 2026 14:21:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796221319;
	bh=14h0rZIVaca9a4mruHQxzmi+/t1jzl31tw2KuhN1K2s=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=jkITTB4wO8uAHk17nRVstxDm+qKqx9+0D721I7GSSufPqtU1UTL/kuJSqZYtPagMl
	 7e4t8GsI2mjhTAu9bxy5QRHfLcRiEhrXf84KJ76HXXjkKT47Qr3X5D8c6ceJ1ONJpY
	 Xa+DIcsX/gpLlSl5sZg0eTWYfCY1EKrl4r+IlC0jUpOzaHPDTX6qMMomu9PECVnhFY
	 h7iQMYeHvDBuomZiClrIL4tVlqw9MmloJ2RteHtXoWO0deT/gXdPpLFKM30cLxWYwQ
	 nTKVj30Qlzd0wYuGqbElUe7486/2OyU51Pi/hZov5ytCSi1W38kX28BBXzAbzUyCxa
	 EvgyLxOjPMa5w==
Date: Wed, 2 Dec 2026 15:21:56 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Fil Dunsky <filipp.dunsky@gmail.com>
Cc: Alexandre Belloni <alexandre.belloni@bootlin.com>, 
	Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
	Conor Dooley <conor+dt@kernel.org>, linux-rtc@vger.kernel.org, devicetree@vger.kernel.org, 
	linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v6 1/3] dt-bindings: rtc: Add Cortina Systems CS7542 RTC
Message-ID: <20261202-tamarin-of-serious-engineering-64c42e@quoll>
References: <20261201-b4-cs7542-rtc-v6-0-6ada0a6f6e1b@gmail.com>
 <20261201-b4-cs7542-rtc-v6-1-6ada0a6f6e1b@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <20261201-b4-cs7542-rtc-v6-1-6ada0a6f6e1b@gmail.com>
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
X-Spam-Status: No, score=-10.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, Dec 01, 2026 at 10:12:21PM +0300, Fil Dunsky wrote:
> +  reg:
> +    maxItems: 1
> +
> +  interrupts:
> +    items:
> +      - description: Alarm interrupt
> +      - description: Periodic interrupt
> +
> +  interrupt-names:
> +    items:
> +      - const: alarm
> +      - const: periodic
> +
> +required:
> +  - compatible
> +  - reg
> +
> +additionalProperties: false

This should be rather unevaluatedProperties: false.

With this fixed:

Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>

Best regards,
Krzysztof


