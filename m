Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7D433606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Tue, 22 Dec 2026 09:19:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=vnF81lTf;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GR7H3z4b
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=Dtb7DVyOc6uxBUC0BiWsMYerfKjg1GTzZhKN55gd5wE=; b=vnF81lTf99sI5U
	1L2Vvu5onQXDRG5SJdTeJHslMi9X9eiei3BmiFwfWgN5yTOufCemfzkroL9Qh0r0VpVBX5vQCJv9n
	N7Lag58xsh39YtpIM8Vsi/dG1UI2AlMLAlgeRIr0WFkVeVxEXc8uC8a/MxFOuCN86ffEEk5+kJf3L
	TVosoMOZE/cXHX5ocFXUgC34GocmwetzxqG0yJb/f/h+JW6BlxbEbXWuK0nhQ02vTWyG2zFCZC0cq
	I/v3l19PRE71kOsnBqXhSKD1nfYy+0F5NWEvxjaBWxY9IgpCjYXZc+qohfs6uG/T5BOt1O2G/wFZ4
	V7cxlWNg2zWUEsy77TrQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfw1t-0000000AF7N-1MmQ;
	Tue, 22 Dec 2026 09:19:33 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfw1r-0000000AF6w-3e5A;
	Tue, 22 Dec 2026 09:19:31 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 33B84612BC;
	Tue, 22 Dec 2026 09:19:31 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 369E81F000D9;
	Tue, 22 Dec 2026 09:19:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797931170;
	bh=Dtb7DVyOc6uxBUC0BiWsMYerfKjg1GTzZhKN55gd5wE=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=GR7H3z4bxODoQFUIJ24PpsODUDFhr46EqNxthPfff8vnfsfoMKxKqJNVxZyuWcKxJ
	 n9t2ljmHK51xzESfTZ79tRfxPbMZH4zFwC/1zvK1fMbdyOHZj2f7eZIqcDbVzowDeN
	 Yi5HK45GoGtBuFDb07joTxbwyuY/SmiY7+Hloxy9/9sUpfXBE2xrglT+BQfw3K2H0x
	 A3lvLXuF7Rxp6yJ+iq6u6WiBPUhY/LoawBkdzQsIGyiUxSHOD28Xg6ABjARcWUAeVB
	 TNQubM2I1ZAuG2jVqL5vgPb+t4XdWcKmvTuYFLAKQrT+6XNPls4A9TS7oddJh/Q2N7
	 bAu2F/6BjvcAA==
Message-ID: <299d7acd-d076-4f5c-9fab-c192d092c039@kernel.org>
Date: Tue, 22 Dec 2026 10:19:24 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: Re: [PATCH v2] dt-bindings: iio: adc: amlogic,meson-saradc: Add
 Amlogic SC2
To: msingh2127@gmail.com, Jonathan Cameron <jic23@kernel.org>,
 David Lechner <dlechner@baylibre.com>, =?UTF-8?Q?Nuno_S=C3=A1?=
 <nuno.sa@analog.com>, Andy Shevchenko <andy@kernel.org>,
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>
Cc: Neil Armstrong <neil.armstrong@linaro.org>,
 Kevin Hilman <khilman@baylibre.com>, Jerome Brunet <jbrunet@baylibre.com>,
 Martin Blumenstingl <martin.blumenstingl@googlemail.com>,
 linux-iio@vger.kernel.org, devicetree@vger.kernel.org,
 linux-arm-kernel@lists.infradead.org, linux-amlogic@lists.infradead.org,
 linux-kernel@vger.kernel.org, Nick Xie <nick@khadas.com>,
 Christian Marangi <ansuelsmth@gmail.com>,
 Mauro Carvalho Chehab <mchehab+huawei@kernel.org>
References: <20261221-sc2-saradc-v1-1-f442aebbc00a@gmail.com>
 <20261222-sc2-saradc-v2-1-4ed21f1f5039@gmail.com>
Content-Language: en-US
From: Joshua Crofts <crofts@kernel.org>
In-Reply-To: <20261222-sc2-saradc-v2-1-4ed21f1f5039@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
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
X-Spam-Status: No, score=-12.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 22-Dec-26 10:08, Mayank Raut via B4 Relay wrote:
> From: Mayank Raut <msingh2127@gmail.com>
> 
> The SAR ADC on the Amlogic SC2 (S905X4) has the same programming model
> as on G12A and S4. Document amlogic,sc2-saradc with
> amlogic,meson-g12a-saradc as the fallback, as for S4.
> 
> Signed-off-by: Mayank Raut <msingh2127@gmail.com>
> ---
> Testing: Booted the combined SC2 series on next-20261217 on a Jio
> JMSC200A. Unused clock and power domain shutdown were disabled.
> The Jio JMSC200A leaves the SAR ADC disabled. ADC conversions were
> not tested.
> 
> Tool use: Claude (Anthropic) and GPT (OpenAI) assisted with porting,
> review, builds, hardware tests and drafting the submission.
> ---
> Changes in v2:

Please don't send a new version as a reply to the previous version, it can break
workflows and tools such as b4 and may appear obscured in people's mail clients.

Thanks.

-- 
Kind regards,
Joshua Crofts


