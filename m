Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DE2AF606A334
	for <linux-arm-kernel@archiver.kernel.org>; Sat,  5 Dec 2026 08:35:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=jBALJFZm;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=b5iPMtpK
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=STfqb6h1gbfbQnzvBkJRn/8WIKJMHGoyrDULKRcmQmk=; b=jBALJFZm9n2aP9
	f0G9/tzWCPl0hyBWN5AaIUTCYay/uXoDzP6128CS4/eUZTlk92nGSzENRXg6yVhoeM8EX71lGPfmK
	+V+zl/gMW7Bvb4Ep+JE4WUT9DtgalrXMljQ1Qz2aAdaBbUXkglEIZW0nh1zXJmdjBrXDQ8w2Mp4Ia
	4KSPwff9TKiP4PoA3o1LPLLiWaNLeeKhh0khSOHe/mlMs0ZoPFZqGfMAZB3Fjdz0FXtp4755RL9Lj
	MisXmQ8gTnS2MRNn3GShHwYJvt2VVT5vJn56unQbbGrzFzBhgbtZO20evF+s5NywMZWfL8qwxJxCI
	BnHoIFsYQfLeSmf7acIw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZlEn-00000002AvT-1F6m;
	Sat, 05 Dec 2026 08:35:21 +0000
Received: from smtpout-03.galae.net ([185.246.85.4])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZlE0-00000002A9Q-1u4I
	for linux-arm-kernel@lists.infradead.org;
	Sat, 05 Dec 2026 08:34:38 +0000
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-03.galae.net (Postfix) with ESMTPS id BD80F4E418B1;
	Sat,  5 Dec 2026 08:34:29 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 7406960766;
	Sat,  5 Dec 2026 08:34:29 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 326A411EA00F0;
	Sat, 05 Dec 2026 09:34:20 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1796459668; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:content-language:in-reply-to:references;
	bh=STfqb6h1gbfbQnzvBkJRn/8WIKJMHGoyrDULKRcmQmk=;
	b=b5iPMtpKBR4jmwei7uK8y1MymNUyT2tn6S8j0FHgVuBVqitwzqA9E6e370OqWKVri0tLuY
	Jy1K4zDS8SQF97o0Wu7f3TMvogr3Sk7AovWw2nN4J8tQlcpKMxLz+pnScoPJxJnWLYTSCO
	KdutA/KFjIiIzn8hkQcjYB81Zmboy4a2ZuP61eFVrNYucSBl06ctmc2PTXKOpTljRw8d6J
	lFLUKujxLtiMHOeZqa/qXLBQQT6Z58YcHVKS5fuCCeocXjcNeCs3ERmAVqrUsAOQI9A+Em
	ZQmX6FhlXK7U5uHOOeQmOfXY/Yn/6d8bxGRuSDu2252HfoHszIL5Lgi5Z3AcFg==
Message-ID: <46ef0af5-8b40-4b96-bcd8-a3575d4a1836@bootlin.com>
Date: Sat, 5 Dec 2026 09:34:19 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH net-next v2] net: stmmac: dwmac-sun8i: Drop received MAC
 control frames
To: aiyengar1990@gmail.com, Andrew Lunn <andrew+netdev@lunn.ch>,
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>,
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
 Chen-Yu Tsai <wens@kernel.org>, Jernej Skrabec <jernej.skrabec@gmail.com>,
 Samuel Holland <samuel@sholland.org>,
 Maxime Coquelin <mcoquelin.stm32@gmail.com>,
 Alexandre Torgue <alexandre.torgue@foss.st.com>,
 LABBE Corentin <clabbe.montjoie@gmail.com>
Cc: netdev@vger.kernel.org, linux-stm32@st-md-mailman.stormreply.com,
 linux-arm-kernel@lists.infradead.org, linux-sunxi@lists.linux.dev
References: <20261128-sun8i-emac-ctl-frames-v2-1-fdfb23123c38@gmail.com>
Content-Language: en-US
From: Maxime Chevallier <maxime.chevallier@bootlin.com>
In-Reply-To: <20261128-sun8i-emac-ctl-frames-v2-1-fdfb23123c38@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Last-TLS-Session-Version: TLSv1.3
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261205_003435_547708_2D288AA3 
X-CRM114-Status: GOOD (  19.26  )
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
X-Spam-Status: No, score=-17.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi,

On 11/28/26 18:28, Arun Iyengar via B4 Relay wrote:
> From: Arun Iyengar <aiyengar1990@gmail.com>
> 
> sun8i_dwmac_set_filter() sets CTL_FRM_FILTER to "receive all control
> frames", so every PAUSE frame reaches the stack and is counted in
> rx_dropped. Leave it at 0, "drop", as the Allwinner BSP does; the MAC
> still obeys PAUSE.
> 
> Fixes: 9f93ac8d4085 ("net-next: stmmac: Add dwmac-sun8i")
> Signed-off-by: Arun Iyengar <aiyengar1990@gmail.com>
> ---
> Tested on an Orange Pi Zero2 (H616), net-next, MAC loopback, PAUSE
> (quanta 0xffff) sent to itself from a raw socket: the next frame waits
> 32.6 ms with and without this patch; rx_dropped per 20 PAUSE 20 -> 0.
> ethtool -t Flow Control passes on both (the test sets promiscuous mode).
> Claude (AI) helped find the cause and write the patch; I reviewed and
> tested it.

Thanks a lot for running the "ethtool -t" selftests, this is what I'd have
asked anyway :)

Reviewed-by: Maxime Chevallier <maxime.chevallier@bootlin.com>

Maxime

> ---
> Changes in v2:
> - Target net-next (Maxime).
> - Keep the EMAC_FRM_FLT_CTL define (Andrew).
> - Add the flow control test results (Maxime).
> - Link to v1: https://patch.msgid.link/20261126-sun8i-emac-ctl-frames-v1-1-e90ac94bc8c7@gmail.com
> ---
>  drivers/net/ethernet/stmicro/stmmac/dwmac-sun8i.c | 2 +-
>  1 file changed, 1 insertion(+), 1 deletion(-)
> 
> diff --git a/drivers/net/ethernet/stmicro/stmmac/dwmac-sun8i.c b/drivers/net/ethernet/stmicro/stmmac/dwmac-sun8i.c
> index 613199da57c1..aa1b62f84d07 100644
> --- a/drivers/net/ethernet/stmicro/stmmac/dwmac-sun8i.c
> +++ b/drivers/net/ethernet/stmicro/stmmac/dwmac-sun8i.c
> @@ -728,7 +728,7 @@ static void sun8i_dwmac_set_filter(struct mac_device_info *hw,
>  	struct netdev_hw_addr *ha;
>  	int macaddrs = netdev_uc_count(dev) + netdev_mc_count(dev) + 1;
>  
> -	v = EMAC_FRM_FLT_CTL;
> +	v = 0;
>  
>  	if (dev->flags & IFF_PROMISC) {
>  		v = EMAC_FRM_FLT_RXALL;
> 
> ---
> base-commit: ccb81d5e317b0ae2cc66ca1c628c0ca907928f94
> change-id: 20261122-sun8i-emac-ctl-frames-186c03e03399
> 
> Best regards,
> --  
> Arun Iyengar <aiyengar1990@gmail.com>


