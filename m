Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 56D4C606A31F
	for <linux-arm-kernel@archiver.kernel.org>; Wed, 16 Dec 2026 08:24:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=du4zZTkm;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jekvaqXL
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=VWPRneT9H2EeyaZXMhTu8Mv7iKEWFV+dnt3qMDdNvOE=; b=du4zZTkmZmpy6N
	OgVz2CybAo2FNL0bdYTI3eSPUtxS4ZCWLFJAei+G3eDQ95ijBQvEJxBWrY8UhICncaxadSw9MbNjX
	geZRL/Q3kV5bkz6EhLzBW1sfIQC47988jvqEguh4CBg7xqsnreG7zwH1C1jRBbkUezxrlFY8tsv//
	9Gdbde6JBZ2WdmfocDIfnpOvIe+ykfUdAYFT6ej2SaTeJsOXdtyNtZ+C99th2IhO+EYgQScv38nYv
	csypJxU9CutlflGNE1ZDormWuoE8QDB4Ibequy+kuaOJWvlFCdxuRO/G5U7Oda9kIpW3Rjv+0AwuK
	aloTPwdrM4J01g57EbUA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdkJP-0000000CwZ7-1kmj;
	Wed, 16 Dec 2026 08:24:35 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdkJN-0000000CwYp-3HCP
	for linux-arm-kernel@lists.infradead.org;
	Wed, 16 Dec 2026 08:24:33 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id DB53561160;
	Wed, 16 Dec 2026 08:24:32 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9CC4D1F00936;
	Wed, 16 Dec 2026 08:24:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797409472;
	bh=VWPRneT9H2EeyaZXMhTu8Mv7iKEWFV+dnt3qMDdNvOE=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=jekvaqXL2ukTDF2wSSxijP+VxTQ4P4eYr6mZnQQ8EvPNjG09z3Rs0WVX0cdZ6mTvC
	 X+u0f0yJsgs9E2YXG/IZzkJ+otKWOkKlg4qs8g5xzB1Sm3nOfzngMc1g9mkkmXKF7N
	 TWMTtnStMOSfKF6EwNg8qFFaAJ8wpKdhyG+Sv7LMtpBPBPRJW68T5FfhtCuFnW6f2K
	 3O0RVlnl+ljJtlEQ9w7J70gwD3+OsCLkE3ap3wCpVfqBx55ULQJKbTU34PzIO/xXVF
	 v48e4TZmvMw+jXso/gvtBzt8kfiak7uImV2H/vqirZ+Sqin0TJNSVhUzxOjDa8fkkh
	 bqxZzOrDeLtnw==
Message-ID: <f01dfd37-85c7-4578-a77e-5a60219e8002@kernel.org>
Date: Wed, 16 Dec 2026 09:24:26 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: Re: [PATCH 06/11] iio: ABI: add power, current and energy attributes
To: =?UTF-8?Q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>,
 Lee Jones <lee@kernel.org>, Jonathan Cameron <jic23@kernel.org>,
 David Lechner <dlechner@baylibre.com>, =?UTF-8?Q?Nuno_S=C3=A1?=
 <nuno.sa@analog.com>, Andy Shevchenko <andy@kernel.org>,
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>, Peter Griffin
 <peter.griffin@linaro.org>, Tudor Ambarus <tudor.ambarus@linaro.org>,
 Alim Akhtar <alim.akhtar@samsung.com>
Cc: Juan Yescas <jyescas@google.com>, kernel-team@android.com,
 linux-samsung-soc@vger.kernel.org, mfd@lists.linux.dev,
 linux-iio@vger.kernel.org, devicetree@vger.kernel.org,
 linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
 Vincent Guittot <vincent.guittot@linaro.org>
References: <20261215-s2mpg1x-odpm-v1-0-4e28d6b77caf@linaro.org>
 <20261215-s2mpg1x-odpm-v1-6-4e28d6b77caf@linaro.org>
Content-Language: en-US
From: Joshua Crofts <crofts@kernel.org>
In-Reply-To: <20261215-s2mpg1x-odpm-v1-6-4e28d6b77caf@linaro.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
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
X-Spam-Status: No, score=-12.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 15-Dec-26 16:44, André Draszik wrote:
> in_powerY_scale, in_energyY_scale,
> in_currentY_sampling_frequency_available, the label attributes, and the
> indexed buffer scan-element attributes for current, power and energy
> channels are missing from the ABI documentation. Existing drivers create
> the scale and label attributes, ad74413r creates
> in_currentY_sampling_frequency_available, and buffered multi-channel
> power monitors create the indexed scan-element attributes too.
> 
> Add them next to the entries they belong to.
> 
> Signed-off-by: André Draszik <andre.draszik@linaro.org>
> ---

Reviewed-by: Joshua Crofts <crofts@kernel.org> 

-- 
Kind regards,
Joshua Crofts


