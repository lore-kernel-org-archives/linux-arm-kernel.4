Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 639AA606A32C
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 30 Nov 2026 23:15:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=zZtz8v7g;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=e9jrtFYm
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=KJofhADW0nGE3I7HbfwCQk9EzXGRZ1i+8zMVrNPvswE=; b=zZtz8v7gY87Ipb
	juZHKFenIanZ4DKcQfDsF7/ku7IZuiEjdOI4cSLSBrUk+uR5tygd4zU97TYALrNbtIWFVXIDUcMK2
	mgCSVqgeS9YQtCEv6B/7nUwrDwAwRvwW3pHfip3XKvkM16OH4BmCcQt8wP/M6S9ZjubH5sg4O8Gny
	msPXHJQ72KOIdtEoHfGzbxHHiJkqQPN8R7cfhqOGeYI0McvXqXp2zgCVRzrytDEQ7XrRWarDD9PYd
	dS04lr4iTTTBNfpqKaCx/EDrk6cHinOx3sykgJQ66U0f2WwB/QgDAtjt6j6NfccI9oDUgVaVEUFgh
	MfKAw+37LKpow4tTnToQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYAaO-000000062Xf-3LeL;
	Mon, 30 Nov 2026 23:15:04 +0000
Received: from smtpout-04.galae.net ([185.171.202.116])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYAaK-000000062Wp-1ZJ3
	for linux-arm-kernel@lists.infradead.org;
	Mon, 30 Nov 2026 23:15:02 +0000
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-04.galae.net (Postfix) with ESMTPS id 2935EC2AC75;
	Mon, 30 Nov 2026 23:15:07 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id BD3D86007C;
	Mon, 30 Nov 2026 23:14:56 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 9D37111EA05A6;
	Tue, 01 Dec 2026 00:14:45 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1796080491; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:content-language:in-reply-to:references;
	bh=KJofhADW0nGE3I7HbfwCQk9EzXGRZ1i+8zMVrNPvswE=;
	b=e9jrtFYmRmNITtXvXGKho5CluxeYIF7QB2EXpUtDYJVHX8pZAu0vRWOe5PmmW4yf8A4ng6
	7Xy8W/fjeHFnUDWopF435r9U/fzbrqeFLkcn9wRnHE1LwMGoJLhGzTehaM++JguvgyjF1f
	Vxqfuc4LcMHdc8bB7an9uZNf2jLuy6e+jn/itNLhyowlUxmaoEE6InuqjYh+BzqE0LCsAi
	bzQqUc2g8bvvW5HmWSsm/F35mHmlAMk8H3AQgIC/oDklWWPUBH+mWPyBE1xhEnDdhwYLtT
	k7jTgeLHMdZULtDobdCZaUTBK+vxphTXsSC0WxwkhVyYdoW4N6327RBxTLxVag==
Message-ID: <19878e38-4d48-401c-b3fb-24ea6b428f66@bootlin.com>
Date: Tue, 1 Dec 2026 00:14:43 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH net] net: stmmac: dwmac-socfpga: disable split header on
 Agilex 5
To: James Clark <jjc@jclark.com>, Andrew Lunn <andrew+netdev@lunn.ch>,
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>,
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
 Maxime Coquelin <mcoquelin.stm32@gmail.com>,
 Alexandre Torgue <alexandre.torgue@foss.st.com>,
 Rohan G Thomas <rohan.g.thomas@altera.com>
Cc: netdev@vger.kernel.org, linux-stm32@st-md-mailman.stormreply.com,
 linux-arm-kernel@lists.infradead.org,
 =?UTF-8?Q?Alexandra_=C3=98stermark?= <alex.cramt@gmail.com>
References: <20261126031300.211248-1-jjc@jclark.com>
Content-Language: en-US
From: Maxime Chevallier <maxime.chevallier@bootlin.com>
In-Reply-To: <20261126031300.211248-1-jjc@jclark.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Last-TLS-Session-Version: TLSv1.3
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261130_151500_568465_24DDE04E 
X-CRM114-Status: GOOD (  22.94  )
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

On 11/26/26 04:13, James Clark wrote:
> On Agilex 5, received IPv4 fragments are corrupted when RX checksum
> offload is on.
> 
> This was observed as corrupted downloads on a Terasic DE25-Nano over
> a PPPoE connection with TCP MSS not clamped. It can be reproduced by
> running ping -s 2000 to another host on the LAN: ping reports every
> reply as corrupted.
> 
> Agilex 5 has an XGMAC core, and stmmac turns split header on whenever
> RX checksum offload is on.
> 
> Set STMMAC_FLAG_SPH_DISABLE for Agilex 5. Other glue drivers set this
> flag already. The same failure with fragmented ping is described in
> commit 47f753c1108e ("net: stmmac: disable Split Header (SPH) for Intel
> platforms"), which noted that according to the DesignWare Ethernet
> QoS (not XGMAC) datasheet, split header is not supported for IPv4
> fragments.
> 
> With the flag set, fragments are received intact.
> 
> Fixes: 93d46ea3e984 ("net: stmmac: socfpga: Agilex5 EMAC platform configuration")
> Cc: stable@vger.kernel.org
> Signed-off-by: James Clark <jjc@jclark.com>

Maybe there's a way to properly process these unsplit packets, it seems to
me (running some tests on DE25-nano too) that the first 256 bytes are in
buf1 (matches HDSMS, the max size of the header) and the rest is in buf2 but I
haven't dug deeper. I'll drop a message to Synopsys, maybe they can shed some
light here.

In the meantime, let's have that disabled on this glue, and wait to see if
any other XGMAC glues face that.

Reviewed-by: Maxime Chevallier <maxime.chevallier@bootlin.com>

Thanks,

Maxime

> ---
> I used an LLM coding assistant to help prepare this patch.
> 
>  drivers/net/ethernet/stmicro/stmmac/dwmac-socfpga.c | 3 +++
>  1 file changed, 3 insertions(+)
> 
> diff --git a/drivers/net/ethernet/stmicro/stmmac/dwmac-socfpga.c b/drivers/net/ethernet/stmicro/stmmac/dwmac-socfpga.c
> index 3a89c4da2af5..28ffa5ad12d7 100644
> --- a/drivers/net/ethernet/stmicro/stmmac/dwmac-socfpga.c
> +++ b/drivers/net/ethernet/stmicro/stmmac/dwmac-socfpga.c
> @@ -578,6 +578,9 @@ static void socfpga_agilex5_setup_plat_dat(struct socfpga_dwmac *dwmac)
>  	/* Enable TSO */
>  	plat_dat->flags |= STMMAC_FLAG_TSO_EN;
>  
> +	/* Disable split header */
> +	plat_dat->flags |= STMMAC_FLAG_SPH_DISABLE;
> +
>  	/* Enable TBS */
>  	switch (plat_dat->tx_queues_to_use) {
>  	case 8:


