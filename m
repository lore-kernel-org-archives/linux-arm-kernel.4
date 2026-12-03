Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5BAD4606A32C
	for <linux-arm-kernel@archiver.kernel.org>; Thu,  3 Dec 2026 09:26:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=L1j2tSXL;
	dkim=pass (2048-bit key) header.d=tipi-net.de header.i=@tipi-net.de header.a=rsa-sha256 header.s=dkim header.b=f2FeyhMR
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:Message-ID:References:In-Reply-To:Subject:Cc:To:From:Date:
	MIME-Version:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=/7cWCBtczSV6WMsNKFbkAcEQKiUr1FuPfh7p7m0B6q8=; b=L1j2tSXL0Mku74
	3OFyIZpS5gvZZXFd3oXWpSw8xEP/Kf67c8l0Ra2Dt7kr4/NfbjaCJO5D0Yi05DlMwxHum8g13qTkF
	Zqok9EaAIsb1pUMQGr8KaN93KIPN/2OHwnab/QV2PwwFa/FnEVtfqNprU5Bt2qoN9M7dG4VnWaP6B
	kWmDblmoy4sn4wJfTBYPuefGNKRcdWYEtgVBEUURlaMiLnS3EJ65S1gyDJO6tJDfHP67onk3fBn7d
	2MiTxljnzovwdsgxCSVISbdBUy3BbokRxAOzPLpg7JBEM/vkg4pYfzKX/Kxt6eZeUSkr+Jz6018X3
	ZDWBmHZSg+xelJBS/25g==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZ358-0000000Dz0y-2xwn;
	Thu, 03 Dec 2026 09:26:35 +0000
Received: from mail.tipi-net.de ([194.13.80.246])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZ353-0000000Dyzy-0MS1
	for linux-arm-kernel@lists.infradead.org;
	Thu, 03 Dec 2026 09:26:24 +0000
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 2FD48A159E;
	Thu, 03 Dec 2026 10:26:13 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=tipi-net.de; s=dkim;
	t=1796289977; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=/7cWCBtczSV6WMsNKFbkAcEQKiUr1FuPfh7p7m0B6q8=;
	b=f2FeyhMR1ldtod/ZvoMFY4p4IDlJoloZWHujlbzNochFuGY0Zm0i59a60UwY2l4y+2Gqd/
	DwlOQg085d6YUU1UejxVqbB4OvLnALn4gy6BJsHG7Dj4y4jmVo5yKStygQ5sdu3LHz8TGq
	LuME2O2P27XAle5a0TB8xJxa50h9lLLWY8qghJhN1YmET+ZGk+aLjR2Tn4f8vIgkWthnCo
	xrzJlP855TLLDGygPR4UjvIEGcAfHEiuTmp+ofR2IBpystmiQX4s6v/HDNINn34nU6mjoF
	14MCtU2MJ10azdgBOvbhwAuidJEwIdvXM4hIXMBBzWMa+8H3P3Gzp9KCpZYmmg==
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Thu, 03 Dec 2026 10:26:13 +0100
From: Nicolai Buchwitz <nb@tipi-net.de>
To: Maxime Chevallier <maxime.chevallier@bootlin.com>
Cc: Andrew Lunn <andrew+netdev@lunn.ch>, Jakub Kicinski <kuba@kernel.org>,
 davem@davemloft.net, Eric Dumazet <edumazet@kernel.org>, Paolo Abeni
 <pabeni@redhat.com>, Simon Horman <horms@kernel.org>, Willem de Bruijn
 <willemb@google.com>, Chen-Yu Tsai <wens@kernel.org>, Jernej Skrabec
 <jernej.skrabec@gmail.com>, Samuel Holland <samuel@sholland.org>, Maxime
 Coquelin <mcoquelin.stm32@gmail.com>, Alexandre Torgue
 <alexandre.torgue@foss.st.com>, Russell King <linux@armlinux.org.uk>,
 Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>,
 thomas.petazzoni@bootlin.com, =?UTF-8?Q?Alexis_Lothor=C3=A9?=
 <alexis.lothore@bootlin.com>, netdev@vger.kernel.org,
 linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
 linux-sunxi@lists.linux.dev
Subject: Re: [PATCH net-next] net: stmmac: dwmac-sun8i: set the RX FIFO flow
 control in the RX mode setup
In-Reply-To: <1fcee81f-af10-4428-9317-e5585d0fe519@bootlin.com>
References: <20261203073137.958539-1-maxime.chevallier@bootlin.com>
 <8447f007330b046b0e074e0a9950b931@tipi-net.de>
 <1fcee81f-af10-4428-9317-e5585d0fe519@bootlin.com>
Message-ID: <90abce2c3bbabca2b8d222cde292cd45@tipi-net.de>
X-Sender: nb@tipi-net.de
Content-Type: text/plain; charset=UTF-8;
 format=flowed
Content-Transfer-Encoding: 8bit
X-Last-TLS-Session-Version: TLSv1.3
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261203_012622_466069_F7A92087 
X-CRM114-Status: UNSURE (   9.09  )
X-CRM114-Notice: Please train this message.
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
X-Spam-Status: No, score=-15.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 3.12.2026 10:05, Maxime Chevallier wrote:

> [...]

>>> diff --git a/drivers/net/ethernet/stmicro/stmmac/dwmac-sun8i.c 
>>> b/drivers/net/ethernet/stmicro/stmmac/dwmac-sun8i.c
>>> index 613199da57c1..5a660d22b219 100644
>>> --- a/drivers/net/ethernet/stmicro/stmmac/dwmac-sun8i.c
>>> +++ b/drivers/net/ethernet/stmicro/stmmac/dwmac-sun8i.c
>>> @@ -562,6 +562,12 @@ static void 
>>> sun8i_dwmac_dma_operation_mode_rx(struct stmmac_priv *priv,
>>>          else if (mode < 128)
>>>              v |= EMAC_RX_TH_128;
>>>      }
>>> +
>>> +    v &= ~(EMAC_RX_FLOW_CTL_TH_ACT | EMAC_RX_FLOW_CTL_TH_DEACT);
>>> +    v |= EMAC_RX_FIFO_FLOW_CTL |
>> 
>> This bit is now always set. Is that fine with TX pause off?
> 
> yes it's fine, I've tested that. As long as TX_FLOW_CTL_EN is clear
> in TX_FLOW_CTL, we don't emit pause frames so we're all good :)

Thanks for the clarification!

> [...]

Reviewed-by: Nicolai Buchwitz <nb@tipi-net.de>

Regards
Nicolai



