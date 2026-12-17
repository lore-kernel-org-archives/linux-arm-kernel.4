Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 218F9606A333
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 17 Dec 2026 13:41:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=E9icgJKY;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=yusT08VS
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=vYs9O/37ZNHQysp4d8XHraSPCJS0f2sLAQvUWU6tmoQ=; b=E9icgJKYpGfXku
	8HDDHHmUHjXM/5E4fuo+rlZB5LaCwgCjmGf1j1le8j9fqZITEn6tMi4ayD2bMpwwQCAV4llJWuLPG
	UwK0KxeDMUQLXSWoKRZ5mOHDqSZ52DrCOaV+8cY0i+Fezh40YFDblmElBOLxJXWuQCJk93lH6UzPW
	czwI37zKu75ogUIW0cmQ/o2c5p2ebd6Px4WKzU7e2XzOtn0EuBRh9emsNtj1tuVNBek8hsEnPMp8g
	J1H7MWUgGdRoBebniTmTA3DJtflC+XDwKlglbVSShfUPr/Zp1SiuFmrh/D461KhcqUdiTQsty2kSr
	CHBdLTPrBIwfrn5G6ZMw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeBjh-0000000GulV-10t2;
	Thu, 17 Dec 2026 13:41:33 +0000
Received: from mail-wr1-x42b.google.com ([2a00:1450:4864:20::42b])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeBje-0000000Gukr-0huE
	for linux-arm-kernel@lists.infradead.org;
	Thu, 17 Dec 2026 13:41:32 +0000
Received: by mail-wr1-x42b.google.com with SMTP id ffacd0b85a97d-4ec72108a00so363018f8f.2
        for <linux-arm-kernel@lists.infradead.org>; Thu, 17 Dec 2026 05:41:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797514888; x=1798119688; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=vYs9O/37ZNHQysp4d8XHraSPCJS0f2sLAQvUWU6tmoQ=;
        b=yusT08VSklqTLCsonn+ta36Ws6kIoB7v6yCS4qiASkpxIv+cgFtgWLwikys0FdQQ7/
         1C1sI9FlcrM/8wPoBhXdJ4Z41QLUBGa2OVMSQfqtmziL3lcz7TfMbtC3mbPgIoHYlFKM
         QgsKg6iB7xqwgqugWDLOHryq1w9IhCuia/8c3U8kINRHua32yy/+Q5Lb0s+2OCH4a3Qi
         nx1N2I7SRImvx0HySwKLlAd5J3zbdwdnF3SUo7n1gZnwq6SVp7qMXSz9iwWpMtYKoCPV
         AuNkw00hfCsuz6TCKEvo+mHomcUkzoPB7VQQSpnOAC/nhiRiKtx7Y2zig8NSitxwnaHL
         4XBQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797514888; x=1798119688;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=vYs9O/37ZNHQysp4d8XHraSPCJS0f2sLAQvUWU6tmoQ=;
        b=mp6tUYvZGMsUR4EMs42+ZsCYbO5lIU+r4CSdFWw6CmE9DhA6EN2FASUI9p8Rrol+/+
         Y7sWcjqHuscVjqRHGiCDv7AGGZT3IyUUchV+pPavHfvUjkK4FVJSrPByqhSzsu7Jxpog
         jiTa1+3M8QPqj5+OOQfgA8SqAecK8V7xlpMQWf5ebc4e79emPMl8LkrTKiBIiDtmcCtC
         FftEuUsppTffiELAm4eCXB0NmT9TC/GhD+dZ+vWbojj1qx0oeQWlz6YLblm1plpVp/B7
         lJDzKCqYkKeLRSR71L80EucpCeJik0pDAdXeuJF8krLtpEWZH9jG1xfBCrGNsKI/KTED
         ph0A==
X-Forwarded-Encrypted: i=1; AL+hErHdVzb9xLbaipZ+5ph8uUTGd5nFSMLf7r3U6McjMBJf4x11XCnxe6rOt+NGQXhtIrPO1eW5Xc/BtzpvlJHHw5yg@lists.infradead.org
X-Gm-Message-State: AB4q+uGZLuI7cYLY0G2RlKRQ/3BIsjNM93tw5CwKkgc/ej9lBBcnFNhG
	JmsI9sSeg2/xEe4VC7HM4q9ebdxMLeOyvSHoeXZ1UAi85A6Bzfp2EIlDTfmQxyX+nfw=
X-Gm-Gg: AZFdTZd86TsdAnaUqavBB9mr2bNS0gmNgveX4x/aUScTUQ8xyK2/9lqdhKMcRsbkVFN
	3mIN1N6PBcXpaEYTAqGc0AFF1gl2x3OzbbA1eurYQbcUlqlUjOf+Bs5yBIFygGaaU8weki/fVk/
	iqjtLa67Xko1LoyY7SYOaeq/E49cRHFGrOO0IrUrmFFmrYY2Y6uA7w2dZRnLFdcG5NtuPrM68xN
	9zwSwD75YJ/2GBFYQCcrv/GEK2YIeYzbFmujlg2vh90rXdrtG/yFM94ShXCpqsqIMJIsYriAlNf
	klvn+wF6cSvSWqCu8nr2Qh1WYNO9D3MB+1k4U7dsLTfh3Sxa2enQn0Ql0QZ2MkHmHq8A7Drdt1N
	yPHcuGfLxKW0WwnSTL8Xs8qXJPgn6fsEjrrr6jNdat+oX2KaxCnOGAZvuqfZGgKcPruerR7sUlG
	cApnx5ixgNBAHF/gZYXuNE/O8w//WFssQJp0Xn1FL7wFHVl0h2BOeTNarngfOneh2aEFYZuA2vh
	c3tzvSMnLDEriCwLjGaHAniCFMwIV97F6vgV/crNLAIDxZ7Gx+U9cLj5jXpizSa1aislUruNPsC
	IzLebR7yN3FSpNambjQ5YQeDN+IUr6c7lno1s/ugFfYb2Iig1QC6CMY=
X-Received: by 2002:a05:600c:698d:b0:4bd:812a:56e with SMTP id 5b1f17b1804b1-4bd9e069888mr31502605e9.4.1797514888258;
        Thu, 17 Dec 2026 05:41:28 -0800 (PST)
Received: from [192.168.1.3] ([37.18.141.193])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5c8e7695sm13572502f8f.51.2026.12.17.05.41.27
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 17 Dec 2026 05:41:27 -0800 (PST)
Message-ID: <d4936196-358c-4326-b8b5-8fcb8b49b1f7@linaro.org>
Date: Thu, 17 Dec 2026 13:41:26 +0000
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] arm64: defconfig: enable the CoreSight ETM4x driver
To: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Cc: coresight@lists.linaro.org, linux-arm-kernel@lists.infradead.org,
 linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org,
 Bjorn Andersson <andersson@kernel.org>,
 Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
 Suzuki K Poulose <suzuki.poulose@arm.com>, Mike Leach <mike.leach@arm.com>,
 Leo Yan <leo.yan@arm.com>
References: <20261217-defconfig-etm4x-v1-1-f4b32cf52fd2@oss.qualcomm.com>
Content-Language: en-US
From: James Clark <james.clark@linaro.org>
In-Reply-To: <20261217-defconfig-etm4x-v1-1-f4b32cf52fd2@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261217_054130_247259_74A3BADC 
X-CRM114-Status: GOOD (  17.76  )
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
X-Spam-Status: No, score=-18.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 17/12/2026 12:44, Dmitry Baryshkov wrote:
> The ETE of the CPUs on Qualcomm SM8450 and SM8650 is described in their
> device trees, but defconfig doesn't build its driver, while it builds
> the rest of CoreSight.
> 
> Enable it as a module, like the other CoreSight drivers.
> 
> Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
> ---
>   arch/arm64/configs/defconfig | 1 +
>   1 file changed, 1 insertion(+)
> 
> diff --git a/arch/arm64/configs/defconfig b/arch/arm64/configs/defconfig
> index b1d57aa26cff..ddd054bae0da 100644
> --- a/arch/arm64/configs/defconfig
> +++ b/arch/arm64/configs/defconfig
> @@ -1840,6 +1840,7 @@ CONFIG_CORESIGHT_LINK_AND_SINK_TMC=m
>   CONFIG_CORESIGHT_CATU=m
>   CONFIG_CORESIGHT_SINK_TPIU=m
>   CONFIG_CORESIGHT_SINK_ETBV10=m
> +CONFIG_CORESIGHT_SOURCE_ETM4X=m

Hi Dmitry,

This selects PID_IN_CONTEXTIDR which technically has a performance 
overhead and isn't desirable in defconfig.

Now that we have ordered decoding [1], when using ETE with virtual 
timestamps, PID_IN_CONTEXTIDR shouldn't be required anymore. We planned 
to make a change to add a new config that separates ETE from ETM4 + 
PID_IN_CONTEXTIDR and put the new ETE config in defconfig. 
Coincidentally I started working on that today, so if you don't mind 
waiting for it we can drop your change.

Thanks
James

[1]: 
https://lore.kernel.org/linux-perf-users/20261214-james-coresight-jit-v3-0-ded477841da5@linaro.org/T/#t

>   CONFIG_CORESIGHT_STM=m
>   CONFIG_CORESIGHT_CPU_DEBUG=m
>   CONFIG_CORESIGHT_CTI=m
> 
> ---
> base-commit: 7689e5ba871e9f586cf016f475187f3a31f645bd
> change-id: 20261217-defconfig-etm4x-c164d7a25e55
> 
> Best regards,
> --
> With best wishes
> Dmitry
> 



