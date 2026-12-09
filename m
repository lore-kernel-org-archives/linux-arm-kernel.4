Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3E924606A32D
	for <linux-arm-kernel@archiver.kernel.org>; Wed,  9 Dec 2026 08:43:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=TW3JgllI;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fC4iPy65
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=KpATW8QiXigDvpM24/fvHApAI78Fo5xLTK3Ner9iWH0=; b=TW3JgllICAiw5SPvJHHVES5VBN
	G/RfkgHqPAZzOX+FLLsTQn5u5BtaI500cTlCy8CK7VC/J7RCPguAta79a3I3Yhd8uN2Y9csJQOfdF
	aGHIV59DGX1bsTN9prRdD66t3ISd1PyZI9B892Ojy3U8mEh/LMvYjD1Cep+4/TZnTq5bNPzR3zzn8
	dAmMw37Zel2jppmoFeKjelkjxfyLZVXJL82uYxzzd0Pw0dI6SLebC0DT36+J5B+6stUUUU7TjgN0m
	GizAexcMhZY0NAzVVnLtG1Jp3Mpu8N4fLkg3kKL4nNtkM7ZNSKTmHFNOaUdASJ3l0F3yD8PY8afdy
	Vq2FRJ0A==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbDG3-0000000BHLJ-2oUp;
	Wed, 09 Dec 2026 08:42:39 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbDG1-0000000BHJ9-2ZCN
	for linux-arm-kernel@lists.infradead.org;
	Wed, 09 Dec 2026 08:42:38 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 485EB43E43;
	Wed,  9 Dec 2026 08:42:37 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 49E151F0092B;
	Wed,  9 Dec 2026 08:42:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796805757;
	bh=KpATW8QiXigDvpM24/fvHApAI78Fo5xLTK3Ner9iWH0=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=fC4iPy65HWkbaIoW/I7T5MtvVs1/uqQ6PCimlgAIQJKWXmS3pUt0Uqb9ek9pn/+aX
	 FnZ6Jt0B92ipFJ4VEHwmfCpJ+H4xEoYfkX2UxlVyw988jf5hdj8DHe7v7uHSu6LKAG
	 2c3qUijLquzhGDlbuGgGaYZVVf9pe/x+x7XcBbfUmO+/q6jDlh4oInshENHLIhXoqM
	 7bfO17DEmeNzdk7Qkv+DfFL8G0PPo+SmtB/blCOo/WtwKGEX5OjMgeQ3jPzRidFRBl
	 x6J+YFietZGxS/KXsZ3o4SxVk25QvwUjBJziPvWfdkrUa9Ml641knwXaEfcYr5yDA/
	 qhTwr9c7dR93g==
Date: Wed, 9 Dec 2026 09:42:33 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Gerard Marull-Paretas <gerard@teslabs.com>
Cc: jic23@kernel.org, robh@kernel.org, krzk+dt@kernel.org, 
	conor+dt@kernel.org, mcoquelin.stm32@gmail.com, alexandre.torgue@foss.st.com, 
	fabrice.gasnier@foss.st.com, dlechner@baylibre.com, nuno.sa@analog.com, andy@kernel.org, 
	linux-iio@vger.kernel.org, devicetree@vger.kernel.org, 
	linux-stm32@st-md-mailman.stormreply.com, linux-arm-kernel@lists.infradead.org
Subject: Re: [PATCH v2] dt-bindings: iio: adc: st,stm32-adc: add temperature
 sensor calibration cells
Message-ID: <20261209-agile-marvellous-dragon-d8ccbf@quoll>
References: <20261203165214.54424-1-gerard@teslabs.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <20261203165214.54424-1-gerard@teslabs.com>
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
X-Spam-Status: No, score=-11.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, Dec 03, 2026 at 05:52:14PM +0100, Gerard Marull-Paretas wrote:
> The internal temperature sensor of the STM32H7, STM32MP13 and STM32MP15
> ADCs is calibrated in the factory at two temperatures, and its
> calibration data (TS_CAL1 and TS_CAL2) is stored in a read-only area,
> along with the internal voltage reference calibration (VREFINT_CAL).
> 
> Only the vrefint calibration can be passed to an ADC today. Allow the
> two temperature sensor calibration points to be passed as nvmem cells as
> well, so the ADC the temperature sensor is connected to can convert its
> readings.
> 
> No Linux driver reads these cells yet: on the STM32MP1, the dedicated
> digital temperature sensor is used for thermal protection instead, and
> the STM32H7 device trees are deprecated. The binding is also used to
> describe these SoCs outside Linux, though: PebbleOS describes the
> STM32H747 with it and reads the temperature sensor through the ADC
> using these cells.


Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>

Best regards,
Krzysztof


