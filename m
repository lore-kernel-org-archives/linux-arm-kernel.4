Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A0B04606A32C
	for <linux-arm-kernel@archiver.kernel.org>; Fri, 18 Dec 2026 05:37:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=aY+Twwy4;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bez2jsik
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Message-Id:Date:References:
	In-Reply-To:Cc:To:From:Subject:Content-Transfer-Encoding:Content-Type:
	MIME-Version:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=Tn3dkyutsnCGxsCQmRBCrzoPYbJSSF3zIhcEyWXjLZg=; b=aY+Twwy4VCmpBP
	2q+A+6EHgbaJoLdIqHkszNZoK0uEsqNWsqFo/9Djk0fmdTpoNy5eUDuoLha3cvyQhvlv22ewsCPcW
	y7lmQ4Bm7N43ddTDIEC6Vd8kLJycuTQEyDQiGXr5ngJdTrOzqY2HK0QsrAbpEbXNzD2PbuE6Egc+K
	zg/4qTyvO0H8ZLhRm2T6zq82OMYFTdd6zqFWP24DGslKcSOSPxfMTSSO8crrfUs1hPkqte4Razpng
	W5z1AKxXDtpCDYCWDEjf2xoWx1YQWAMzg1LKQvev8ptT/QJDFVYMBIwUy+QU7odjslYlnYif2wCbo
	f+vxzc5J/sA4AO3VV5yg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeQeN-00000001EmN-2LaN;
	Fri, 18 Dec 2026 05:37:06 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeQeL-00000001EmE-1qTc
	for linux-arm-kernel@lists.infradead.org;
	Fri, 18 Dec 2026 05:37:01 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 867F360D41;
	Fri, 18 Dec 2026 05:37:00 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5DFA81F000D9;
	Fri, 18 Dec 2026 05:36:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797572220;
	bh=Tn3dkyutsnCGxsCQmRBCrzoPYbJSSF3zIhcEyWXjLZg=;
	h=Subject:From:To:Cc:In-Reply-To:References:Date;
	b=bez2jsiks/lbW/ccCjz8I4ff+pUsGIyM4vIZpSxnpXY00X41TPYqi2hOIkgY8j3fx
	 gCiXI8tsEvAhI4PBVh1w/85HNTRrVqHn8Z3Kb7flIf49OdoNkuT1iZhXkwoV5dPAh/
	 BaarTZcEJodqmZ+SvLl7C/Bh71u9Py3eBS4Hj1UdbV6JeUJGDmhIkbKTMQ6vP303nm
	 rafTJd3S+IKL6o+00NMCpj5e9dfyMrh2UIomZB5dVzGd1fMFJxOhHYGn0fMI2ambvi
	 MmOyIoEsTRgItjnrzAo/hBerG+kWQyOfQH7JZKLw9QyHcjuW7vcvrCgFezlghLBjfQ
	 REVnfOOc2d4/A==
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Subject: Re: [PATCH v2 01/18] dt-bindings: iio: adc: add
 samsung,s2mpg10-meter
From: Krzysztof Kozlowski <krzk@kernel.org>
To: =?utf-8?q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>
Cc: Lee Jones <lee@kernel.org>, Jonathan Cameron <jic23@kernel.org>, 
 David Lechner <dlechner@baylibre.com>, 
 =?utf-8?q?Nuno_S=C3=A1?= <nuno.sa@analog.com>, 
 Andy Shevchenko <andy@kernel.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Peter Griffin <peter.griffin@linaro.org>, 
 Tudor Ambarus <tudor.ambarus@linaro.org>, 
 Alim Akhtar <alim.akhtar@samsung.com>, Joshua Crofts <crofts@kernel.org>, 
 Juan Yescas <jyescas@google.com>, 
 Vincent Guittot <vincent.guittot@linaro.org>, kernel-team@android.com, 
 linux-samsung-soc@vger.kernel.org, mfd@lists.linux.dev, 
 linux-iio@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 Krzysztof Kozlowski <krzk@kernel.org>
In-Reply-To: <20261217-s2mpg1x-odpm-v2-1-662d53412758@linaro.org>
References: <20261217-s2mpg1x-odpm-v2-0-662d53412758@linaro.org>
 <20261217-s2mpg1x-odpm-v2-1-662d53412758@linaro.org>
Date: Fri, 18 Dec 2026 06:36:56 +0100
Message-Id: <179757221647.23741.7251651991411829190.b4-reply@b4>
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
X-Spam-Status: No, score=-20.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 2026-12-17 22:34 +0000, André Draszik wrote:
> The Samsung S2MPG10 and S2MPG11 PMICs contain a power meter that
> measures current and power using a multiplexed 12-bit ADC. Its inputs
> are the outputs of the PMIC's buck converters and LDOs, and three
> external rails per PMIC, each sensed across a shunt resistor. The power
> meter also measures the voltage on the VSEN_P pin of each external rail
> and the battery voltage. Up to eight inputs can be measured at a time.
> 
> Add a binding and specifier header for the power meter covering optional
> channel labels, shunt resistors on external sense inputs, and consumer
> references. All outputs of the PMIC's regulators can be measured
> without further description. A channel node gives an internal rail a
> label, or describes an external rail's label and the value of its
> shunt resistor. Consumers refer to a measurement of an input using two
> cells.
> 
> samsung,s2mpg11-meter does not use samsung,s2mpg10-meter as a fallback
> compatible because S2MPG11 has a shifted meter register map (an extra
> control register shifts BUCKEN, MUXSEL and LPF registers, and moves
> LPF_MODE from CTRL4 to CTRL5), a different set of internal regulators
> with different current and power scales, and lacks S2MPG10's DSM offset
> trim registers.
> 
> Signed-off-by: André Draszik <andre.draszik@linaro.org>
> ---
>  .../bindings/iio/adc/samsung,s2mpg10-meter.yaml    | 124 +++++++++++++++++++++
>  MAINTAINERS                                        |   2 +
>  .../dt-bindings/iio/adc/samsung,s2mpg10-meter.h    |  74 ++++++++++++
>  3 files changed, 200 insertions(+)

Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>

Best regards,
Krzysztof

-- 
Krzysztof Kozlowski <krzk@kernel.org>

