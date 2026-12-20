Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 08A53606A339
	for <linux-arm-kernel@archiver.kernel.org>; Sun, 20 Dec 2026 18:23:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=kZKUvNw3;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gbSsYYSr
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:References:In-Reply-To:Message-ID:Subject:Cc:To:
	From:Date:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=2wK2NZ5MPM82Jj0hwB/bFHt0KNEbo+29AlxVWe/Fwbg=; b=kZKUvNw3z33ZOC
	Go+fc3vCjlLoPYoZI3wYlp5iUOA4wuiFJ1M+5wPs30UxxFgJBVwEMCEzYlmNvrfDs1L6YpWrjyCSB
	dkuA68aFr6KfBYpBSRNDdK3bq5HWGIblgXPZSv+GC5EHchyrRexIrU8zqLZWUpz0Td7+t5wdCqMon
	96fwPALlzhlCcTFg9nnlwMkSspnVGeiHfyE8CDN6Uri+f3Ri0U1oxBXCRilSKZj8LN+EyzS5beEaF
	SL7M6RK0gbWoFx29u3eCjoaaIw/9g7W9Cd7AsWCNk/Z7aMJGJo6utTgFfHEHnQlVkJcVvIZgrg+/X
	h2rA+/9nreSdJIRiEISw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfLZL-00000006eMo-42Xb;
	Sun, 20 Dec 2026 18:23:39 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfLZK-00000006eMi-2RK7
	for linux-arm-kernel@lists.infradead.org;
	Sun, 20 Dec 2026 18:23:38 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id EF12444729;
	Sun, 20 Dec 2026 18:23:37 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 831891F000D9;
	Sun, 20 Dec 2026 18:23:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797791017;
	bh=2wK2NZ5MPM82Jj0hwB/bFHt0KNEbo+29AlxVWe/Fwbg=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=gbSsYYSrmlOFJC0/s2RSCqAjjH/WIALDGaaUb24r5y6SFtSNG9TJZst+4bmR9Wc0W
	 HED8t7urk1K7ppIYZ95r13nlMzV0uSFgdVtf8yZqXR76N85W6bSLuULsbsV3q1QPfi
	 HNl19QjhB2ZHKqFgwVr0OdEdzBH2+LERb6dakqsVmM6pg9+4wsamTSCROHag9ZSQbw
	 T4i1M4uWbJo9yK7Hx33KXbCVI9QrKRZ1gyps8dmAFv7rNKJVWPMSuKMYSpLNhLkvY7
	 vTlHJRt+m8WwhNbNn8TgvzUcdMcYLPoBR+lzEPzpNFsTw4AYTkRlZTyYk9G3b94V8f
	 x5vAir1qnGAGw==
Date: Sun, 20 Dec 2026 18:23:25 +0000
From: Jonathan Cameron <jic23@kernel.org>
To: =?UTF-8?B?QW5kcsOp?= Draszik <andre.draszik@linaro.org>
Cc: Lee Jones <lee@kernel.org>, David Lechner <dlechner@baylibre.com>, Nuno
 =?UTF-8?B?U8Oh?= <nuno.sa@analog.com>, Andy Shevchenko <andy@kernel.org>,
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>, Peter Griffin
 <peter.griffin@linaro.org>, Tudor Ambarus <tudor.ambarus@linaro.org>, Alim
 Akhtar <alim.akhtar@samsung.com>, Joshua Crofts <crofts@kernel.org>, Juan
 Yescas <jyescas@google.com>, Vincent Guittot <vincent.guittot@linaro.org>,
 kernel-team@android.com, linux-samsung-soc@vger.kernel.org,
 mfd@lists.linux.dev, linux-iio@vger.kernel.org, devicetree@vger.kernel.org,
 linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org
Subject: Re: [PATCH v2 05/18] iio: ABI: add power, current, voltage and
 energy attributes
Message-ID: <20261220182325.77d7e2e9@jic23-hlaptop>
In-Reply-To: <20261217-s2mpg1x-odpm-v2-5-662d53412758@linaro.org>
References: <20261217-s2mpg1x-odpm-v2-0-662d53412758@linaro.org>
	<20261217-s2mpg1x-odpm-v2-5-662d53412758@linaro.org>
X-Mailer: Claws Mail 4.4.1 (GTK 3.24.52; x86_64-pc-linux-gnu)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable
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
X-Spam-Status: No, score=-13.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_2 autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, 17 Dec 2026 22:34:06 +0000
Andr=C3=A9 Draszik <andre.draszik@linaro.org> wrote:

> in_powerY_scale, in_energyY_scale, the per-channel
> sampling_frequency_available attributes for current, power and voltage
> channels, the label attributes, and the indexed buffer scan-element
> attributes for current, power and energy channels are missing from the
> ABI documentation:
> * Existing drivers already create the scale and label attributes
> * ad74413r creates in_currentY_sampling_frequency_available
> * rtq6056 and ad4695 create in_voltageY_sampling_frequency_available
> * buffered multi-channel power monitors (such as rtq6056 and
>   cros_ec_pwrmon) create the indexed scan-element attributes.
>=20
> in_powerY_sampling_frequency_available is created by the Samsung
> S2MPG10 power meter driver added later in this series.
>=20
> Add them next to the entries they belong to.
>=20
> Signed-off-by: Andr=C3=A9 Draszik <andre.draszik@linaro.org>
I guess you missed Joshua's tag.

Anyhow, I added that whilst applying this one as it is good even
without the rest of the series.

Applied to the testing branch of iio.git which will be rebased on
rc1 once available.

Thanks,

Jonathan

