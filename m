Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D99D0606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 10 Dec 2026 01:27:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=LZQkp/92;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Vsb56qk2
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:References:In-Reply-To:Message-ID:Subject:Cc:To:
	From:Date:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=P9OmMyOT3wfmvBtsH69OIK6m6NaTp+M/1yRYoLYxOks=; b=LZQkp/92/xMiQY
	83yTOeRcuufnUVdnyB932bMGT65o9cNFStn383N31ih+HUv7vLCkxBRo20ipAMP+7x2E86l/D9q+g
	mcXKg7utLBmCWqO83okZy3sX4KKIxH/MupospRkkbFltb9b+YnlTaRIMk7Z+vWvujCbhySi25jGwJ
	wSIR5orUbV5K9t+ideNxOrqEqmAxItDHJN3TTf3vOyrV2DCTieSYwoNZ0NS6MOd8OtLLGX6wjCgKC
	Zw67/yiwksxBIDdO8e/MLQsaNnzw41IHjfhGhN3TXDbS3YwJC+/+kvy1PqwHxfudTpRYrJX/jyR2C
	gWeJeT8BIvXjCrgB9O+g==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbSwi-0000000DdCX-1SUr;
	Thu, 10 Dec 2026 01:27:44 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbSwg-0000000DdC5-11Yd
	for linux-arm-kernel@lists.infradead.org;
	Thu, 10 Dec 2026 01:27:42 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id E2F87605C8;
	Thu, 10 Dec 2026 01:27:36 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DA0821F0092B;
	Thu, 10 Dec 2026 01:27:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796866056;
	bh=P9OmMyOT3wfmvBtsH69OIK6m6NaTp+M/1yRYoLYxOks=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=Vsb56qk2CL2ShM2uVFnbR16FtqAtHg/BB6tozbuQrj8p3p39Uwt700+NVyi/dzyRm
	 UrF5y6AWNcHvY62mr+hnwaDrJft53BtvHRel9kepuGeuH/7Ra3WYlu5sBPqPouhks4
	 bP6UvktkHIlC51T10BAF1HO9xab0cOyE6v413KFfORDc4CGf0x8fWBuaWq9NWWDX3P
	 +uEAvLBjpA8Og00F9hpDcw3HnHnFO2wPOKYFwsmlIyBOGi0MnkT2frc9I6GJkIfeeQ
	 MZsWXNEIaYDo0UhnVTAxRH2JSMzNtvLMuvw44shcfpskPorSEYwFaTqDZhvD8arqmi
	 6g7u4ZMfZ0/8g==
Date: Thu, 10 Dec 2026 01:27:30 +0000
From: Jonathan Cameron <jic23@kernel.org>
To: Krzysztof Kozlowski <krzk@kernel.org>
Cc: Gerard Marull-Paretas <gerard@teslabs.com>, robh@kernel.org,
 krzk+dt@kernel.org, conor+dt@kernel.org, mcoquelin.stm32@gmail.com,
 alexandre.torgue@foss.st.com, fabrice.gasnier@foss.st.com,
 dlechner@baylibre.com, nuno.sa@analog.com, andy@kernel.org,
 linux-iio@vger.kernel.org, devicetree@vger.kernel.org,
 linux-stm32@st-md-mailman.stormreply.com,
 linux-arm-kernel@lists.infradead.org
Subject: Re: [PATCH v2] dt-bindings: iio: adc: st,stm32-adc: add temperature
 sensor calibration cells
Message-ID: <20261210012730.7db5161c@jic23-hlaptop>
In-Reply-To: <20261209-agile-marvellous-dragon-d8ccbf@quoll>
References: <20261203165214.54424-1-gerard@teslabs.com>
	<20261209-agile-marvellous-dragon-d8ccbf@quoll>
X-Mailer: Claws Mail 4.4.0 (GTK 3.24.52; x86_64-pc-linux-gnu)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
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
X-Spam-Status: No, score=-13.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_2 autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, 9 Dec 2026 09:42:33 +0100
Krzysztof Kozlowski <krzk@kernel.org> wrote:

> On Thu, Dec 03, 2026 at 05:52:14PM +0100, Gerard Marull-Paretas wrote:
> > The internal temperature sensor of the STM32H7, STM32MP13 and STM32MP15
> > ADCs is calibrated in the factory at two temperatures, and its
> > calibration data (TS_CAL1 and TS_CAL2) is stored in a read-only area,
> > along with the internal voltage reference calibration (VREFINT_CAL).
> > 
> > Only the vrefint calibration can be passed to an ADC today. Allow the
> > two temperature sensor calibration points to be passed as nvmem cells as
> > well, so the ADC the temperature sensor is connected to can convert its
> > readings.
> > 
> > No Linux driver reads these cells yet: on the STM32MP1, the dedicated
> > digital temperature sensor is used for thermal protection instead, and
> > the STM32H7 device trees are deprecated. The binding is also used to
> > describe these SoCs outside Linux, though: PebbleOS describes the
> > STM32H747 with it and reads the temperature sensor through the ADC
> > using these cells.  
> 
> 
> Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
> 
Applied to the togreg branch of iio.git. Lined up for the merge window that
opens in 10 days or so.

Thanks,

Jonathan

> Best regards,
> Krzysztof
> 


