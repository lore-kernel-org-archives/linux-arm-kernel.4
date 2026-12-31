Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 69ACA606A31F
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 31 Dec 2026 19:50:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=xA90wWUp;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AV+mHG+R
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:References:In-Reply-To:Message-ID:Subject:Cc:To:
	From:Date:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=/h7z2YXVTYdyKcfooRqGjT439ze25awQ8/bIBXb765k=; b=xA90wWUpC/8TGi
	EK9lzT/s9ZptXR0j5imuspIppVxwZxjiWExl8UkxhH5Rg+kZRT8vyH+i1z1BH8uIRBkn+aGl9prbN
	qF//6O3TG3nRSJ35l77syNmrrqPdzc/M3Er7f8CdBnIlIcHgAMxg/LspQhGb1yX7aZaXwzqjt8hOR
	9qAp6qy5PrWIpHA50HM8X7f8kib0Y3Sy8YcgUA06AW/LUGz1DfLjDkDcOwBM4BnlqXhT+3EXynWwP
	+CrfXXCaPUHVqnwLYtlVx2dglmauCH565IsrEkHgZXMrlH0FZqRh60O/f82DiAdrLHgQwMll+QHms
	ssvOFvbNx0tRMCzCZQuQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.3 #2 (Red Hat Linux))
	id 1xjMAO-00000000TBv-09XB;
	Thu, 31 Dec 2026 19:50:28 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.3 #2 (Red Hat Linux))
	id 1xjMAM-00000000TBp-2Dil
	for linux-arm-kernel@lists.infradead.org;
	Thu, 31 Dec 2026 19:50:26 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id D2F0B414F7;
	Thu, 31 Dec 2026 19:50:25 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AFAEB1F000D0;
	Thu, 31 Dec 2026 19:50:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798746625;
	bh=/h7z2YXVTYdyKcfooRqGjT439ze25awQ8/bIBXb765k=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=AV+mHG+RrPtrdog9gWIsC82Os5rEYLwI7gvkis7cu/BP7CWCyWtV2JhuJBPOcY6tk
	 e98mRl09M+DWqxr53r689/fA8gY0ei4bMRXQJIGTtu1xdir+wICI1OkdyBQ3kpVnV0
	 s5fWf/UVw2dkWPOUmTbmwBOZcW4lLqi3Bg8XJqasVcV1iob0QnBngtsUQc6kwY9a+U
	 B1aaNsXUwyXUDoThANd3pcEwKwaYhGNoITobv9fI0cudCPrQM2ozlixi/gthausulE
	 vkgCGKLlieuM1LYJdXQnAzKwDprrHsVUDNdDOktQ1cKlQhr9bjzRPumYuxMBMJgSHk
	 85kxsYvIl/FqQ==
Date: Thu, 31 Dec 2026 19:50:10 +0000
From: Jonathan Cameron <jic23@kernel.org>
To: Olivier Moysan <olivier.moysan@foss.st.com>
Cc: David Lechner <dlechner@baylibre.com>, Nuno =?UTF-8?B?U8Oh?=
 <nuno.sa@analog.com>, Andy Shevchenko <andy@kernel.org>, Rob Herring
 <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley
 <conor+dt@kernel.org>, Maxime Coquelin <mcoquelin.stm32@gmail.com>,
 Alexandre Torgue <alexandre.torgue@foss.st.com>, Stephen Boyd
 <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>, Jerome Brunet
 <jbrunet+clk@baylibre.com>, Philipp Zabel <p.zabel@pengutronix.de>, Sumit
 Semwal <sumit.semwal@linaro.org>, Christian =?UTF-8?B?S8O2bmln?=
 <christian.koenig@amd.com>, Philipp Stanner <phasta@kernel.org>, Arnaud
 Pouliquen <arnaud.pouliquen@foss.st.com>, "Liam Girdwood"
 <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>, "Jaroslav Kysela"
 <perex@perex.cz>, Takashi Iwai <tiwai@suse.com>,
 <linux-iio@vger.kernel.org>, <linux-stm32@st-md-mailman.stormreply.com>,
 <devicetree@vger.kernel.org>, <linux-arm-kernel@lists.infradead.org>,
 <linux-kernel@vger.kernel.org>, <linux-clk@vger.kernel.org>,
 <linux-media@vger.kernel.org>, <dri-devel@lists.freedesktop.org>,
 <linaro-mm-sig@lists.linaro.org>, <linux-sound@vger.kernel.org>
Subject: Re: [PATCH v3 08/12] iio: adc: stm32-mdf: add dma buffered
 acquisition support
Message-ID: <20261231195010.73d232cd@jic23-hlaptop>
In-Reply-To: <20261215-upstream_mdf_v2-v3-8-62589170d6fd@foss.st.com>
References: <20261215-upstream_mdf_v2-v3-0-62589170d6fd@foss.st.com>
	<20261215-upstream_mdf_v2-v3-8-62589170d6fd@foss.st.com>
X-Mailer: Claws Mail 4.4.1 (GTK 3.24.52; x86_64-pc-linux-gnu)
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
X-Spam-Status: No, score=-18.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_2
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, 15 Dec 2026 18:38:13 +0100
Olivier Moysan <olivier.moysan@foss.st.com> wrote:

> Add optional cyclic DMA acquisition with buffer enable and disable
> operations. Push completed DMA scans to the IIO buffer or deliver periods
> to a registered consumer callback.
> 
> Add the buffer watermark callback to size a cyclic DMA buffer with two
> periods. Limit the requested watermark to the available buffer capacity
> and reject invalid scan sizes.
> 
> Set up analog IIO buffers when DMA is available, retaining direct-only
> operation without DMA. Keep internal TRGO triggering for synchronized
> and interleaved acquisition.
> 
> Stop active buffers during system suspend and restore their configuration
> and acquisition on resume. External timer trigger support follows in a
> separate commit.
> 
> Signed-off-by: Olivier Moysan <olivier.moysan@foss.st.com>
A couple of quick comments as I'm running out time for 2026 ;)

> +
> +static int stm32_mdf_adc_predisable(struct iio_dev *indio_dev)
> +{
> +	struct stm32_mdf_adc *adc = iio_priv(indio_dev);
> +	int i = 0;
> +
> +	stm32_mdf_adc_stop_conv(indio_dev);
> +
> +	stm32_mdf_adc_dma_stop(indio_dev);
> +
> +	regmap_clear_bits(adc->regmap, MDF_DFLTIER_REG,
> +			  MDF_DFLTIER_DOVRIE_MASK | MDF_DFLTIER_SATIE_MASK);
> +
> +	stm32_mdf_adc_stop_mdf(indio_dev);
> +
> +	while (i < indio_dev->num_channels && adc->channels[i].backend) {
> +		iio_backend_disable(adc->channels[i].backend);
> +		i++;

Smells more like a for loop with early exit.  Brings i to local scope.

	for (int i = 0; i < indio_dev->num_channels; i++) {
		if (!adc->channels[i].backend)
			break;

Same applies in other locations.

> +	}
> +
> +	return 0;
> +}

> @@ -1499,10 +1805,64 @@ static void stm32_mdf_adc_remove(struct platform_device *pdev)
>  	}
>  }
>  
> +static int stm32_mdf_adc_suspend(struct device *dev)
> +{
> +	struct iio_dev *indio_dev = dev_get_drvdata(dev);
> +	struct stm32_mdf_adc *adc = iio_priv(indio_dev);
> +	int ret = 0;
> +
> +	if (iio_buffer_enabled(indio_dev))
> +		ret = stm32_mdf_adc_predisable(indio_dev);
> +
> +	regcache_cache_only(adc->regmap, true);
> +	regcache_mark_dirty(adc->regmap);
> +
> +	return ret;
> +}
> +
> +static int stm32_mdf_adc_resume(struct device *dev)
> +{
> +	struct iio_dev *indio_dev = dev_get_drvdata(dev);
> +	struct stm32_mdf_adc *adc = iio_priv(indio_dev);
> +	int ret;
> +
> +	regcache_cache_only(adc->regmap, false);
> +	ret = regcache_sync(adc->regmap);

This stuff feels independent of dma buffered support.
perhaps introduce it earlier.

> +
> +	if (!ret && iio_buffer_enabled(indio_dev)) {
This might make sense in later patches but for now

	if (ret)
		return ret;

	if (iio_buffer_enabled()...

> +		/* Issue TRGO once all filters have resumed and are armed */
> +		adc->resume_trgo = true;
> +		ret = stm32_mdf_adc_postenable(indio_dev);
> +		if (ret)
> +			adc->resume_trgo = false;
> +	}
> +
> +	return ret;
> +}



