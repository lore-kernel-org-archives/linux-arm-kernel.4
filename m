Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 506BE606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Tue,  1 Dec 2026 08:52:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=0QgIw/Ab;
	dkim=pass (2048-bit key, unprotected) header.d=foss.st.com header.i=@foss.st.com header.a=rsa-sha256 header.s=selector2 header.b=B9owPdHO
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:CC:To:Subject:MIME-Version:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=0+eYOrIJaGuCcreEPZWjbssjIj5RMIlk43AMhg19+5o=; b=0QgIw/AboXsmYq
	9E9j3wxSkck1Q1fqaey3PKN7Lh2ZKBYzl3JuzcGUTAhN8mu9oJi6Cmm4tLWSViOkr+JEdsTIhts+S
	3EAoT6fGl+FMm8xz5XFzP4rFSG2vmGpLS2yIw61aUc6PoKQ6Q254kB2dls/tpZvHOuzuPKZEU33bf
	5nsnZOOo5KevNjrMMD4dWH+KIvY7QGKb08LNCFf6T3609+6x/S/c6c22eAtHO1QFKix0YhVWHd3NI
	9wvkKWfU78xIw8GEyIA0xGK0g/exAaIdSMJF5hN8y5JYpt4JZGjCK56xOe71TAzltHAMypiZL9pbX
	auNGQ6pXEf9ZCu/4fdSA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYJbY-000000075DF-3Flz;
	Tue, 01 Dec 2026 08:52:53 +0000
Received: from mail-westeuropeazlp170100001.outbound.protection.outlook.com ([2a01:111:f403:c201::1] helo=AM0PR83CU005.outbound.protection.outlook.com)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYJbN-000000075C8-3zN3
	for linux-arm-kernel@lists.infradead.org;
	Tue, 01 Dec 2026 08:52:47 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=mRcN+fPI6CrINhSbMuypqykIL90Kac2aNREueRyDT2erZahik7DLdcstmjm846zfdg6f/AjFfoGhgMNw6DFgedOsYiQDuG6sCSmEsYURcfuJoEHTMyg9qQSkXnE8CvHT5v5iYqboTQ+DoUokf7b0PyPDpvv1gN3n6h6n4Q3qhIWk5TmY49Igtb+hTWScfF7NeOHfP4KrfumnkPhfL6Ld06Km7hTwncHx3QqtS/WV+vgJzLkBj+WTZWXQB9TdXiq2tBJ8FQRBCATivq06X08rMqfDpXF6r8PRK7aOnHJMYH2wkIbn3OVy8NnFZvKd2W2I2LpckjD/em/pvy1a28Iz+g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=0+eYOrIJaGuCcreEPZWjbssjIj5RMIlk43AMhg19+5o=;
 b=wnEZzbuwsWbnCf9Tpy5HFn675ZzWBWoS1pStRaJ14MWetocz0sA2Reuapz2TJy2xaU+BcU388wTaRw+2q8mLUDlJnT4qXmWlisYVv20ZGgA2r5+1sWRk1o7LetwS91rp074EaW0VZHYryaQ0Myo1KQEMGrhhBLxCvCKOTxi7K83vIN2uqgxI9lvP2GK6bBvt4rGnvg6VZaTKlqE9etHE3Nq+l1s42mYp5NYmP6i0PijFz1AK4PL3jDHD521Znq3MtQrdBgIIVXYSkZleVUag6DFO3i5aG6pUxexV6OQGiPuTJWl7klJSgy1ym2eY7nqx0NEZd8125F8YqRLhxmDCPw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=fail (sender ip is
 164.130.1.60) smtp.rcpttodomain=gmail.com smtp.mailfrom=foss.st.com;
 dmarc=fail (p=none sp=none pct=100) action=none header.from=foss.st.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=foss.st.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=0+eYOrIJaGuCcreEPZWjbssjIj5RMIlk43AMhg19+5o=;
 b=B9owPdHOQmyDJoS0GGh5qHajdGp6vzsE0iHJHMP5Z6Zfk5hlgZc3SsfNgIhF15aj4sXT6U9/QYFP5df4+DMiNMW4dpVQ93asPtWym3dT+Du5a67A2TX+rnlsqgsePOBmwufvj8uWJiCPP9RfBJbt0WVwsXJMpa5lJhSfr91LWm6GqRDxYRzY0umf66yR0Ng5zbQqpEz3E3f3z6t8oT4kHRUNqShjkHjCx1i8VIPHcXoIP7Ukx0qyuC4s8b5TmZElRODk2tdlhgLTTk3issWfrcpMqr8ZTNc6npc7B4wf6HXWj9pjPw9FzTy7geSmC+GT/VvhQGQlzfAdAHgp1hp71g==
Received: from LO4P123CA0434.GBRP123.PROD.OUTLOOK.COM (2603:10a6:600:1a9::7)
 by DUZPR10MB8169.EURPRD10.PROD.OUTLOOK.COM (2603:10a6:10:4b1::18) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Tue, 1 Dec
 2026 08:52:33 +0000
Received: from MI3PEPF00008481.eurprd02.prod.outlook.com
 (2603:10a6:600:1a9:cafe::6a) by LO4P123CA0434.outlook.office365.com
 (2603:10a6:600:1a9::7) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.10 via Frontend Transport; Tue, 1
 Dec 2026 08:52:33 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=fail (sender IP
 is 164.130.1.60) smtp.mailfrom=foss.st.com; dkim=none (message not signed)
 header.d=none;dmarc=fail action=none header.from=foss.st.com;
Received-SPF: Fail (protection.outlook.com: domain of foss.st.com does not
 designate 164.130.1.60 as permitted sender) receiver=protection.outlook.com;
 client-ip=164.130.1.60; helo=smtpO365.st.com;
Received: from smtpO365.st.com (164.130.1.60) by
 MI3PEPF00008481.mail.protection.outlook.com (10.167.240.168) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.688.5 via Frontend Transport; Tue, 1 Dec 2026 08:52:33 +0000
Received: from STKDAG1NODE2.st.com (10.75.128.133) by smtpO365.st.com
 (10.250.44.72) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Tue, 1 Dec
 2026 09:53:45 +0100
Received: from [10.252.26.97] (10.252.26.97) by STKDAG1NODE2.st.com
 (10.75.128.133) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Tue, 1 Dec
 2026 09:52:25 +0100
Message-ID: <ea11a98e-8dd3-4fce-bd29-b5cc387f78a7@foss.st.com>
Date: Tue, 1 Dec 2026 09:52:25 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 1/3] ASoC: stm32: spdifrx: Use devm helpers and drop
 remove callback
To: <phucduc.bui@gmail.com>, Mark Brown <broonie@kernel.org>
CC: Liam Girdwood <lgirdwood@gmail.com>, Jaroslav Kysela <perex@perex.cz>,
	Takashi Iwai <tiwai@suse.com>, Arnaud Pouliquen
	<arnaud.pouliquen@foss.st.com>, Maxime Coquelin <mcoquelin.stm32@gmail.com>,
	<linux-sound@vger.kernel.org>, <linux-stm32@st-md-mailman.stormreply.com>,
	<linux-arm-kernel@lists.infradead.org>, <linux-kernel@vger.kernel.org>,
	Alexandre Torgue <alexandre.torgue@foss.st.com>
References: <20261127092345.12383-1-phucduc.bui@gmail.com>
 <20261127092345.12383-2-phucduc.bui@gmail.com>
Content-Language: en-US
From: Olivier MOYSAN <olivier.moysan@foss.st.com>
In-Reply-To: <20261127092345.12383-2-phucduc.bui@gmail.com>
Content-Type: text/plain; charset="UTF-8"; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: ENXCAS1NODE2.st.com (10.75.128.138) To STKDAG1NODE2.st.com
 (10.75.128.133)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: MI3PEPF00008481:EE_|DUZPR10MB8169:EE_
X-MS-Office365-Filtering-Correlation-Id: a878c08f-3501-45b8-e4fe-08df4f887084
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|7416014|376014|82310400026|36860700016|23010399003|1800799024|11063799006|4143699003|261009223027099003|18002099003|22082099003|10067099003|56012099006|261102123227099003|261021123027099003|261021121427099003|261028144727099003|261022075727099003|261026140227099003|261022105027099003;
X-Microsoft-Antispam-Message-Info: pdm0Sn6DtDbmAUvwo/2sGfO7XBPSKn5Anw6+/zW8PmRMAM34FDZA/QUpkfWju0GsEbN05d1f1Ll6dRl5QQAPx1Fd7O17FYO6jGmoa/kPsedCqDT/f+X+BVVnwKTvbYs/EhNQchczuLT2J6kj9ftzqdSuAf6nX/jL/UPThEcMcrjAXV9A0B+XEOsbz5PEANxiq3GfZeTQGKrM6dFKzmT94BChlTUQvziGlKS8DMc7bnqe6Zy7P7P103I2S7IjNBti00b2gdMG1h5aTISOJl/hShMfIAB4OMthHWgbsfFk70QTrQFhcR2do3TjQbJvtvLXYx8rT8749hgqKPmScFyMeuwYHMV3PpVCiyopCbDezcYF0J/YAiodJhmxXYOMNlnOOqGa8NZdrz7V9PzbAXTXjlYW7UQPii7QpB0tWjtoJkw3ZYyUFq7eAsbcvoRKVmMeNhW4tiNp/HJ1EF4zFs/TKW12byIoFoxjluXqVI9vlHdl2MOj7QgK5EleA9GysnqpAF+CaGl6YRxFfcYOu/nxJMMcSYeqLnUZiYV10A2+G912XWs1wR8RuhnNNMJ57Agi0Uj2YRbRnjp3e40xWsQzKfgrxkTCobJBv112lgeVsRNCZe6so4rW3lV0Xk6M6jsV1YbupFYtkzmNVydzYEIQqTGw3QJ8PhW9QAGzufWVWxHUa1t6nbuhyTkDiJLV31wIbzEHpO1z/RVpyt2USbzPVA==
X-Forefront-Antispam-Report: CIP:164.130.1.60;CTRY:IT;LANG:en;SCL:1;SRV:;IPV:CAL;SFV:NSPM;H:smtpO365.st.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(7416014)(376014)(82310400026)(36860700016)(23010399003)(1800799024)(11063799006)(4143699003)(261009223027099003)(18002099003)(22082099003)(10067099003)(56012099006)(261102123227099003)(261021123027099003)(261021121427099003)(261028144727099003)(261022075727099003)(261026140227099003)(261022105027099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: ZQ1qw7Pjc8aVk0tjLy1rrZO6K3upwged0+oKxBZ2K5gfM9doT26xN0uz1ga9Q4H0CovHpzOeRYvgX95Yl6/xGVGfF5vwVsabkZl7xFwHJj8kjgdoGic7vg+pVr1d1wxBuI8SNKqaQVspgEvhZkfRAxPCYhvwbyuz4fEt353344eaUdjRc3r3RurJbMZRhG0TmN6sY62L7VOPAE0yh54RmBROfbp6HMIQEYGwjvxaAcnaY2bj7wzPmOCSSLwFeDYkYDqn30A61yfGCrFAQ0WwZYW9Cnggf8qY6ZeP3BUvqEQqfdy533IC2Mg4Tjd9SmztTkUZQN2Qkx+P9oI/nrvqc64ug9otwUCnH1OtNNyfb6NdPV/oGbF2GGGlebvyy8Iy505oHhuhHr3lFN79e8S0+MlpYSjEVtPdKN85t81U1iGq5mKdJxqXktTIEfLDjO+J
X-OriginatorOrg: foss.st.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 01 Dec 2026 08:52:33.1363
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: a878c08f-3501-45b8-e4fe-08df4f887084
X-MS-Exchange-CrossTenant-Id: 75e027c9-20d5-47d5-b82f-77d7cd041e8f
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=75e027c9-20d5-47d5-b82f-77d7cd041e8f;Ip=[164.130.1.60];Helo=[smtpO365.st.com]
X-MS-Exchange-CrossTenant-AuthSource: MI3PEPF00008481.eurprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DUZPR10MB8169
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261201_005244_318684_8F72277B 
X-CRM114-Status: GOOD (  18.84  )
X-Spam-Score: -2.1 (--)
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
X-Spam-Status: No, score=-17.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi,

On 11/27/26 10:23, phucduc.bui@gmail.com wrote:
> From: bui duc phuc <phucduc.bui@gmail.com>
> 
> Use devm helpers to manage the DMA channel, DMA buffer, runtime PM,
> PCM and component registration.
> 
> This allows removing the remove callback and simplifies error
> handling in the probe function.
> 
> Signed-off-by: bui duc phuc <phucduc.bui@gmail.com>
> ---
>   sound/soc/stm/stm32_spdifrx.c | 67 +++++++++--------------------------
>   1 file changed, 16 insertions(+), 51 deletions(-)
> 
> diff --git a/sound/soc/stm/stm32_spdifrx.c b/sound/soc/stm/stm32_spdifrx.c
> index f6f7d4aaa94d..467c3c583a00 100644
> --- a/sound/soc/stm/stm32_spdifrx.c
> +++ b/sound/soc/stm/stm32_spdifrx.c
> @@ -396,24 +396,16 @@ static int stm32_spdifrx_dma_ctrl_register(struct device *dev,
>   {
>   	int ret;
>   
> -	spdifrx->ctrl_chan = dma_request_chan(dev, "rx-ctrl");
> +	spdifrx->ctrl_chan = devm_dma_request_chan(dev, "rx-ctrl");
>   	if (IS_ERR(spdifrx->ctrl_chan))
>   		return dev_err_probe(dev, PTR_ERR(spdifrx->ctrl_chan),
>   				     "dma_request_chan error\n");
>   
> -	spdifrx->dmab = devm_kzalloc_obj(dev, struct snd_dma_buffer);
> +	spdifrx->dmab = snd_devm_alloc_pages(dev, SNDRV_DMA_TYPE_DEV_IRAM,
> +					     SPDIFRX_CSR_BUF_LENGTH);
>   	if (!spdifrx->dmab)
>   		return -ENOMEM;
>   
> -	spdifrx->dmab->dev.type = SNDRV_DMA_TYPE_DEV_IRAM;
> -	spdifrx->dmab->dev.dev = dev;
> -	ret = snd_dma_alloc_pages(spdifrx->dmab->dev.type, dev,
> -				  SPDIFRX_CSR_BUF_LENGTH, spdifrx->dmab);
> -	if (ret < 0) {
> -		dev_err(dev, "snd_dma_alloc_pages returned error %d\n", ret);
> -		return ret;
> -	}
> -
>   	spdifrx->slave_config.direction = DMA_DEV_TO_MEM;
>   	spdifrx->slave_config.src_addr = (dma_addr_t)(spdifrx->phys_addr +
>   					 STM32_SPDIFRX_CSR);
> @@ -919,26 +911,10 @@ static int stm32_spdifrx_parse_of(struct platform_device *pdev,
>   	return 0;
>   }
>   
> -static void stm32_spdifrx_remove(struct platform_device *pdev)
> -{
> -	struct stm32_spdifrx_data *spdifrx = platform_get_drvdata(pdev);
> -
> -	if (!IS_ERR(spdifrx->ctrl_chan))
> -		dma_release_channel(spdifrx->ctrl_chan);
> -
> -	if (spdifrx->dmab)
> -		snd_dma_free_pages(spdifrx->dmab);
> -
> -	snd_dmaengine_pcm_unregister(&pdev->dev);
> -	snd_soc_unregister_component(&pdev->dev);
> -	pm_runtime_disable(&pdev->dev);
> -}
> -
>   static int stm32_spdifrx_probe(struct platform_device *pdev)
>   {
>   	struct stm32_spdifrx_data *spdifrx;
>   	struct reset_control *rst;
> -	const struct snd_dmaengine_pcm_config *pcm_config = NULL;
>   	u32 ver, idr;
>   	int ret;
>   
> @@ -978,46 +954,36 @@ static int stm32_spdifrx_probe(struct platform_device *pdev)
>   	udelay(2);
>   	reset_control_deassert(rst);
>   
> -	pcm_config = &stm32_spdifrx_pcm_config;
> -	ret = snd_dmaengine_pcm_register(&pdev->dev, pcm_config, 0);
> -	if (ret)
> -		return ret;
> -
> -	ret = snd_soc_register_component(&pdev->dev,
> -					 &stm32_spdifrx_component,
> -					 stm32_spdifrx_dai,
> -					 ARRAY_SIZE(stm32_spdifrx_dai));
> -	if (ret) {
> -		snd_dmaengine_pcm_unregister(&pdev->dev);
> -		return ret;
> -	}
> -
>   	ret = stm32_spdifrx_dma_ctrl_register(&pdev->dev, spdifrx);
>   	if (ret)
> -		goto error;
> +		return ret;
>   
>   	ret = regmap_read(spdifrx->regmap, STM32_SPDIFRX_IDR, &idr);
>   	if (ret)
> -		goto error;
> +		return ret;
>   
>   	if (idr == SPDIFRX_IPIDR_NUMBER) {
>   		ret = regmap_read(spdifrx->regmap, STM32_SPDIFRX_VERR, &ver);
>   		if (ret)
> -			goto error;
> +			return ret;
>   
>   		dev_dbg(&pdev->dev, "SPDIFRX version: %lu.%lu registered\n",
>   			FIELD_GET(SPDIFRX_VERR_MAJ_MASK, ver),
>   			FIELD_GET(SPDIFRX_VERR_MIN_MASK, ver));
>   	}
>   
> -	pm_runtime_enable(&pdev->dev);
> +	ret = devm_pm_runtime_enable(&pdev->dev);
> +	if (ret)
> +		return ret;
>   
> -	return ret;
> +	ret = devm_snd_dmaengine_pcm_register(&pdev->dev, &stm32_spdifrx_pcm_config, 0);
> +	if (ret)
> +		return ret;
>   
> -error:
> -	stm32_spdifrx_remove(pdev);
> -
> -	return ret;
> +	return devm_snd_soc_register_component(&pdev->dev,
> +					       &stm32_spdifrx_component,
> +					       stm32_spdifrx_dai,
> +					       ARRAY_SIZE(stm32_spdifrx_dai));
>   }
>   
>   MODULE_DEVICE_TABLE(of, stm32_spdifrx_ids);
> @@ -1052,7 +1018,6 @@ static struct platform_driver stm32_spdifrx_driver = {
>   		.pm = pm_ptr(&stm32_spdifrx_pm_ops),
>   	},
>   	.probe = stm32_spdifrx_probe,
> -	.remove = stm32_spdifrx_remove,
>   };
>   
>   module_platform_driver(stm32_spdifrx_driver);

Reviewed-by: Olivier Moysan <olivier.moysan@foss.st.com>

Best regards
Olivier


