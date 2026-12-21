Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 92C74606A33D
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 21 Dec 2026 10:10:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=PoJeuKqR;
	dkim=pass (1024-bit key) header.d=rock-chips.com header.i=@rock-chips.com header.a=rsa-sha256 header.s=default header.b=hg3OLYV6
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:To:Subject:Cc:MIME-Version:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=QAVxCVAcvl8yddYwnEutEAd8lmTGBCaKOTnyz+Ty+WA=; b=PoJeuKqRyXFMJA
	zC7fPsTlqYr2hBSCNCam/x0zdEI058WZrHxCP6YFifDyTkrThegFt0awXY+8LPi1CpUiY0NJWmvrA
	jPXMX82DUjK2Fiznh9y/b3rsn/D3tvW5fQqL2zzzV0dJhYwjGL1Hnjy00wS89mzt2Qt2xpXEoLNV3
	WIbJRt0A7Wkltvj1SCz87pAu8/3S4PIdWRgGFjhIRL4Mzixpnyw4U/oxf+yd7HNjrqBaQZXQx3j+h
	pm27NclZOuZdZtrnvumR5x38l8GDOlp/KJBbTq4Hv3m4hzPzkv10jLNMXdXK5UBrFGzvFdrYYC/8J
	eTKGUHwHd3AXvQ1OQkaw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfaLi-00000007h4G-2w7g;
	Mon, 21 Dec 2026 10:10:34 +0000
Received: from mail-m158204.netease.com ([47.251.158.204])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfaLe-00000007h3b-2LKP;
	Mon, 21 Dec 2026 10:10:33 +0000
Received: from [172.16.12.48] (unknown [58.22.7.114])
	by smtp.qiye.163.com (Hmail) with ESMTP id 71af0ee20;
	Mon, 21 Dec 2026 18:10:25 +0800 (GMT+08:00)
Message-ID: <96700626-dd38-44f4-851d-925f31896762@rock-chips.com>
Date: Mon, 21 Dec 2026 18:10:24 +0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Cc: shawn.lin@rock-chips.com, Heiko Stuebner <heiko@sntech.de>,
 Vasily Khoruzhick <anarsoul@gmail.com>, linux-mmc@vger.kernel.org,
 linux-arm-kernel@lists.infradead.org, linux-rockchip@lists.infradead.org,
 linux-kernel@vger.kernel.org
Subject: Re: [PATCH 1/2] mmc: sdhci-of-dwcmshc: Fix the minimum clock on
 Rockchip
To: Li Ruijian <li.richking@gmail.com>,
 Adrian Hunter <adrian.hunter@intel.com>, Ulf Hansson <ulfh@kernel.org>,
 "yifeng.zhao" <yifeng.zhao@rock-chips.com>
References: <20261221064624.129757-1-li.richking@gmail.com>
 <20261221064624.129757-2-li.richking@gmail.com>
From: Shawn Lin <shawn.lin@rock-chips.com>
In-Reply-To: <20261221064624.129757-2-li.richking@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-HM-Tid: 0aa29814bd6603a4kunmcd95892e297030
X-HM-MType: 1
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFDSUNOT01LS0k3V1kYFggdWUFKV1ktWUFJV1kPCRoVCBIfWUFZQxkfHlYYHxlDGEkZHk
	hOTxhWFRQJFhoXVRMBExYaEhckFA4PWVdZGBILWUFZTkNVSUlVTFVKSk9ZV1kWGg8SFR0UWUFZT0
	tIVUpLSEpKQk1VSktLVUpCWQY+
DKIM-Signature: a=rsa-sha256;
	b=hg3OLYV6CLDc+sodWahvMzgGwlV2B4XL/AhW8AM+UuAthUqwP8OYJ3O1FqSxUKC+DnHBgMxU+bkCiiApvwEMwB/Yut/q1oQAOmXGUJlYQj/gfPKo9m8eL4z7CdDtmBzW5lAaqZgZwNnbBp8I+n2iH2uMJAPJ1ndl3rtTKR0IoS8=; c=relaxed/relaxed; s=default; d=rock-chips.com; v=1;
	bh=QAVxCVAcvl8yddYwnEutEAd8lmTGBCaKOTnyz+Ty+WA=;
	h=date:mime-version:subject:message-id:from;
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261221_021031_726097_4E082C57 
X-CRM114-Status: GOOD (  24.80  )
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
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

+ Yifeng

在 2026/12/21 星期一 14:46, Li Ruijian 写道:
> The Rockchip driver reports the maximum rate of the external core
> clock. Without a get_min_clock callback, SDHCI divides that rate by
> 2046 to derive the minimum. On RK3588 the maximum can be 1.5 GHz,
> giving a minimum of 733137 Hz.
> 
> The MMC core then raises the initial request to 733137 Hz, bypassing
> the driver's special handling for identification at up to 400 kHz.
> On a TL3588-EVM this selects the 24 MHz oscillator divided by 33
> during CMD0 through CMD3, well above the 400 kHz limit.
> 
> Report the 375 kHz identification rate already used by the driver
> as the minimum. This lets the core request 400 kHz and the driver
> select the 24 MHz oscillator divided by 64.
> 

Wow, surprised to see that since v6.4 most Rockchip eMMCs have been
enumerated at 733 Hz, with no bug report ever filed in our internal
tracking system...

Thanks for spotting this and for the fix. I'd like to see it merged
ASAP, so FWIW:

Reviewed-by: Shawn Lin <shawn.lin@rock-chips.com>


> Fixes: 49502408007b ("mmc: sdhci-of-dwcmshc: properly determine max clock on Rockchip")
> Signed-off-by: Li Ruijian <li.richking@gmail.com>
> ---
> Tested on a TL3588-EVM with RK3588 and eMMC as the root device.
> With the same DTB and temporary logging at the point of issuing
> CMD0 through CMD3, CRU_CLKSEL_CON77 changed from 0xa090 to 0xbf90.
> The mux selected xin24m in both cases. The divisor changed from
> 33 to 64, and the clock framework reported 727273 Hz and 375000 Hz,
> respectively. The card enumerated in HS400 enhanced strobe mode
> with CQE enabled in both boots. No scope measurements were taken.
> 
> I used OpenAI Codex to help analyze the clock path, prepare this
> patch and run the tests.
> 
>   drivers/mmc/host/sdhci-of-dwcmshc.c | 10 ++++++++--
>   1 file changed, 8 insertions(+), 2 deletions(-)
> 
> diff --git a/drivers/mmc/host/sdhci-of-dwcmshc.c b/drivers/mmc/host/sdhci-of-dwcmshc.c
> index 1ec3256e2db1..66ce9d049ef0 100644
> --- a/drivers/mmc/host/sdhci-of-dwcmshc.c
> +++ b/drivers/mmc/host/sdhci-of-dwcmshc.c
> @@ -439,6 +439,12 @@ static unsigned int rk35xx_get_max_clock(struct sdhci_host *host)
>   	return clk_round_rate(pltfm_host->clk, ULONG_MAX);
>   }
>   
> +static unsigned int rk35xx_get_min_clock(struct sdhci_host *host)
> +{
> +	/* The external clock provider supplies 375 kHz for identification. */
> +	return 375000;
> +}
> +
>   static void dwcmshc_check_auto_cmd23(struct mmc_host *mmc,
>   				     struct mmc_request *mrq)
>   {
> @@ -790,9 +796,8 @@ static void dwcmshc_rk3568_set_clock(struct sdhci_host *host, unsigned int clock
>   		return;
>   	}
>   
> -	/* Rockchip platform only support 375KHz for identify mode */
>   	if (clock <= 400000)
> -		clock = 375000;
> +		clock = rk35xx_get_min_clock(host);
>   
>   	err = clk_set_rate(pltfm_host->clk, clock);
>   	if (err)
> @@ -2060,6 +2065,7 @@ static const struct sdhci_ops sdhci_dwcmshc_rk35xx_ops = {
>   	.set_bus_width		= sdhci_set_bus_width,
>   	.set_uhs_signaling	= dwcmshc_set_uhs_signaling,
>   	.get_max_clock		= rk35xx_get_max_clock,
> +	.get_min_clock		= rk35xx_get_min_clock,
>   	.reset			= rk35xx_sdhci_reset,
>   	.adma_write_desc	= dwcmshc_adma_write_desc,
>   	.irq			= dwcmshc_cqe_irq_handler,


