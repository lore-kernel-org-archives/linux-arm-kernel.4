Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 779B9606A322
	for <linux-arm-kernel@archiver.kernel.org>; Sat,  5 Dec 2026 12:56:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=RwZPkaRD;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=GO8NsO7C
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=Z7PiPQkUFlUXYjdHX7GP6wsZdGcHbDNOgfkejLt48rg=; b=RwZPkaRD7HBkn6
	2mL9Tp6wJvzGBoc4atFbcqPg+PuPlRtYcZX80389NVrxe5KjsxH1xqyLDbLppfHtQDc22oeDz4oOx
	tOc1N6pExjlaigvi+N2TSEBuZncvIOO/1LLDwJCaQms/C2aCMNZ5FgC+x9t6omdfJfImeRBkMqVJq
	nwTWpowGQQnODLGlgGk2L4QbO3njAZw4urognkuVbSn2/pRrGHgIwTxJ7xGAivx4rhqxS1eLCSTgL
	AGtYtRM5Jt2ZWP2Xi7CaHkzSjkZzD3oEhroU5h1HcEt6QQlk7M5OyVqhs2OCz3UQX19QrgHM1YfPS
	Y4lgjoQiq/TK3yM0y+UA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZpJ4-00000002RtA-2tjb;
	Sat, 05 Dec 2026 12:56:02 +0000
Received: from smtpout-03.galae.net ([185.246.85.4])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZpIz-00000002RsF-16ao
	for linux-arm-kernel@lists.infradead.org;
	Sat, 05 Dec 2026 12:56:00 +0000
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-03.galae.net (Postfix) with ESMTPS id 3067A4E41874;
	Sat,  5 Dec 2026 12:55:52 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id DB40760766;
	Sat,  5 Dec 2026 12:55:51 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 9839411EA03DE;
	Sat, 05 Dec 2026 13:55:44 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1796475350; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:content-language:in-reply-to:references;
	bh=Z7PiPQkUFlUXYjdHX7GP6wsZdGcHbDNOgfkejLt48rg=;
	b=GO8NsO7CIA9ZFrBlbe8myRPpOHq53GiQEs8ac/h9INZdbeg7mCA8vL2iHlhStoOm4qvgIf
	ZyxlSBwiFCbO/FYzdFGPTD5Yd6jNyOk9KUhBmIFJL1KwAEJjjamxBroiAoNU1MQR6Dem2k
	/GeStX0INZrUGeMjZJZ6M0fE6YOG+aFQ1P0hD9S/8MrpQOoqAw5tQ/VX40JUfV2lh+kbSe
	0KeqjTH1BMVsZl4rgbSKhpRMA1QkNQZDm7FmyNW3/KCf8wS+Wf3y62CJT/8Wdai7Dumhz9
	ElJKabC76kznWfWEiRElDOPnnzzldFfpqJZCbt6Q1hpvMKTVervX2hJHLEdqbA==
Message-ID: <8527aaa2-bf9b-48bc-89a8-771f03cc18c7@bootlin.com>
Date: Sat, 5 Dec 2026 13:55:42 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH net] net: stmmac: xgmac: fix disabling flexible PPS output
To: James Clark <jjc@jclark.com>, Andrew Lunn <andrew+netdev@lunn.ch>,
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>,
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>
Cc: Maxime Coquelin <mcoquelin.stm32@gmail.com>,
 Alexandre Torgue <alexandre.torgue@foss.st.com>,
 Jose Abreu <Jose.Abreu@synopsys.com>, netdev@vger.kernel.org,
 linux-stm32@st-md-mailman.stormreply.com,
 linux-arm-kernel@lists.infradead.org
References: <20261205092716.17734-1-jjc@jclark.com>
Content-Language: en-US
From: Maxime Chevallier <maxime.chevallier@bootlin.com>
In-Reply-To: <20261205092716.17734-1-jjc@jclark.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Last-TLS-Session-Version: TLSv1.3
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261205_045557_480310_AD1B36DD 
X-CRM114-Status: GOOD (  19.93  )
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
X-Spam-Status: No, score=-22.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi

On 12/5/26 10:27, James Clark wrote:
> On a Terasic DE25-Nano (Agilex 5, XGMAC core 3.10), disabling PPS
> output 0 with PTP_PEROUT_REQUEST leaves about 15 pulses a second on the
> pin instead of stopping it.
> 
> In the XGMAC register MAC_PPS_CONTROL, bit PPSEN0 selects what bits 3:0
> mean. When PPSEN0 is set, they are PPSCMD0, a command to the flexible
> PPS logic. When it is clear, they are PPSCTRL0, the frequency of output
> 0 in fixed PPS mode. The disable path in dwxgmac2_flex_pps_config()
> clears PPSEN0 and then writes the stop command (0x5). The MAC reads
> this as PPSCTRL0 = 5, so output 0 switches to fixed mode at that
> frequency setting.
> 
> Set PPSENx when disabling, as the enable path does. Commit 520cf6002147
> ("net: stmmac: fix disabling flexible PPS output") made the same fix
> for dwmac5 after the XGMAC code was copied from it.
> 
> Fix tested on the DE25-Nano.
> 
> Fixes: 95eaf3cd0a90 ("net: stmmac: dwxgmac: Add Flexible PPS support")
> Signed-off-by: James Clark <jjc@jclark.com>

Reviewed-by: Maxime Chevallier <maxime.chevallier@bootlin.com>

Maxime

> ---
> I used an LLM coding assistant to help prepare this patch.
> 
> This can be tested on the DE25-Nano using the FPGA design at
> https://github.com/jclark/de25-nano-debian, which connects periodic
> output channel 0 to pin 6 of JP1.
> 
>  drivers/net/ethernet/stmicro/stmmac/dwxgmac2_core.c | 1 +
>  1 file changed, 1 insertion(+)
> 
> diff --git a/drivers/net/ethernet/stmicro/stmmac/dwxgmac2_core.c b/drivers/net/ethernet/stmicro/stmmac/dwxgmac2_core.c
> index 6b2bfc241109..c43e8c597a09 100644
> --- a/drivers/net/ethernet/stmicro/stmmac/dwxgmac2_core.c
> +++ b/drivers/net/ethernet/stmicro/stmmac/dwxgmac2_core.c
> @@ -1171,6 +1171,7 @@ static int dwxgmac2_flex_pps_config(void __iomem *ioaddr, int index,
>  
>  	if (!enable) {
>  		val |= XGMAC_PPSCMDx(index, XGMAC_PPSCMD_STOP);
> +		val |= XGMAC_PPSENx(index);
>  		writel(val, ioaddr + XGMAC_PPS_CONTROL);
>  		return 0;
>  	}


