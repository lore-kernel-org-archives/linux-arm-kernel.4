Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 59C93606A32D
	for <linux-arm-kernel@archiver.kernel.org>; Sat, 12 Dec 2026 11:22:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=qj83rOAA;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=IuKlkefy
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=gkVUhWTYhd10DvJGECDoQNPDmkYKeOXI05cZbwdVZzk=; b=qj83rOAA6LFKeS
	64wNnLoFGVnG1XkecI+j1oVKP/W7ONMmfCBs+C1KCYwudn9JHXqYrFTH2fprj6DhnQScN3yWlvXei
	oQ9oGU0KhdYl5rn/zwvL/sGchuzZY5y6GOPNo/ReTfBvMPWm+TQHdHvbmgwzTHNkoY7K5eTd0vqV5
	mhkU9nKkxMkOXAmxD4ylZRKVKd3pmvPcRa2qAg7NOPb9jlg0CEz1dnievppxnanI193/WWAUTaGgJ
	+v8QNnuqckl0VD05ifEI2v9chhBFakhSZEmhwQSVn+J7OTsvRKPd9TtXGBbSXrbHQgX+098Kbfzwt
	apHAi4PwucKlNnTu3OKg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcLAu-00000002wcv-0wH3;
	Sat, 12 Dec 2026 11:22:00 +0000
Received: from smtpout-04.galae.net ([185.171.202.116])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcLAo-00000002wc6-3Tk7
	for linux-arm-kernel@lists.infradead.org;
	Sat, 12 Dec 2026 11:21:58 +0000
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-04.galae.net (Postfix) with ESMTPS id A3611C0A296;
	Sat, 12 Dec 2026 11:22:06 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 2DA8360439;
	Sat, 12 Dec 2026 11:21:51 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id D7EB911ED148A;
	Sat, 12 Dec 2026 12:21:45 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1797074509; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:content-language:in-reply-to:references;
	bh=gkVUhWTYhd10DvJGECDoQNPDmkYKeOXI05cZbwdVZzk=;
	b=IuKlkefybuNTZnNTYhAE88SILCk8w04iu20q2YSXEMUDfju/SCrITjFpwv5/rvVJdgzHRu
	LgAVKkyhgWPj1eRCGzfBEJhNqYTI/B9AN2aNvXbJuncn1tTB+tHqpBGVTJRBHPDPtEiCJr
	lmGnkHbkrq0XpCL/ihB7CS3TivMX+D/XGinf5knLTQKJXaNhFPeB5oXbtyFKXvQwqAORFI
	EcG6xZhQIkAC2w5tjVNXQbxhHxNxqMAucm+qjIdp6KyvPcJ2a4IW+XMT3AIifuTcNdRyDB
	xtcSHOWgenSajRKzjNKOVIxtvwBH3vrxkGE2qhWoe7wL1kL09kr/ILT5HU52ug==
Message-ID: <73466cb8-4b52-450e-8690-6785be8d40cd@bootlin.com>
Date: Sat, 12 Dec 2026 12:21:44 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH net-next v2] net: stmmac: dwmac-socfpga: complete
 cross-timestamp on ATSNS
To: James Clark <jjc@jclark.com>, Andrew Lunn <andrew+netdev@lunn.ch>,
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>,
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
 Maxime Coquelin <mcoquelin.stm32@gmail.com>,
 Alexandre Torgue <alexandre.torgue@foss.st.com>
Cc: Zxyan Zhu <zxyan0222@gmail.com>,
 Rohan G Thomas <rohan.g.thomas@altera.com>,
 Nazim Amirul <muhammad.nazim.amirul.nazle.asmade@altera.com>,
 netdev@vger.kernel.org, linux-stm32@st-md-mailman.stormreply.com,
 linux-arm-kernel@lists.infradead.org
References: <20261211123621.939253-1-jjc@jclark.com>
From: Maxime Chevallier <maxime.chevallier@bootlin.com>
Content-Language: en-US
In-Reply-To: <20261211123621.939253-1-jjc@jclark.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Last-TLS-Session-Version: TLSv1.3
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261212_032155_216437_D2C67F01 
X-CRM114-Status: GOOD (  46.59  )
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
X-Spam-Status: No, score=-18.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi,

On 12/11/26 13:36, James Clark wrote:
> From: Zxyan Zhu <zxyan0222@gmail.com>
> 
> On Agilex 5, PTP_SYS_OFFSET_PRECISE can time out if an external
> timestamp channel is enabled or disabled while it runs, or while the MAC
> is sending many packets with hardware timestamps. It can also report
> success with a device time that is not from its own snapshot, if a
> channel is enabled or disabled while it runs. This has been the case
> since commit fd8c4f645496 ("net: stmmac: socfpga: Add hardware
> supported cross-timestamp"). Found in a local Sashiko review of the
> XGMAC external timestamp series.
> 
> The Agilex5 smtg_crosststamp() handler polls XGMAC_INT_STATUS for TSIS
> to learn that the auxiliary snapshot is latched.  TSIS is a transient
> status bit, cleared by any read of XGMAC_TIMESTAMP_STATUS, so the poll
> is racy in two ways: a stale TSIS from an unrelated event satisfies it
> before the snapshot is latched, leaving *device unwritten while the call
> reports success, and a concurrent reader of XGMAC_TIMESTAMP_STATUS can
> clear it and make the poll time out.
> 
> The FIFO level is also reported by the ATSNS count in
> XGMAC_TIMESTAMP_STATUS, which reading the register does not disturb.
> Poll ATSNS instead of TSIS, after waiting for the PTP_ACR_ATSFC FIFO
> clear, so a stale ATSNS cannot satisfy the poll before the new snapshot
> is latched.
> 
> Hold aux_ts_lock across the whole sequence, including the check that
> refuses the request with -EBUSY while a channel is enabled, so the
> PTP_ACR mask programming cannot disarm it and a concurrent request
> cannot disarm the internal trigger before GPO0 is toggled, or flush the
> FIFO between the poll and the drain loop.  The lock is held across the
> SMTG register reads as well, so a concurrent PTP_SYS_OFFSET_PRECISE
> cannot retrigger GPO0 while they run.  The internal snapshot trigger
> is disarmed on the way out, including the error paths, so it does not
> stay armed in PTP_ACR after the cross-timestamp.
> 
> On a Terasic DE25-Nano, PTP_SYS_OFFSET_PRECISE was called in a loop
> while an external timestamp channel was enabled and disabled in a loop.
> With this patch, no call timed out or returned a wrong device time:
> 39380 calls succeeded, and the 30522 made while the channel was enabled
> failed with -EBUSY, as intended. Without the patch, 2181 calls timed
> out, and 12454 of the 12456 calls that succeeded returned a device time
> that was not from their snapshot.
> 
> Fixes: fd8c4f645496 ("net: stmmac: socfpga: Add hardware supported cross-timestamp")
> Signed-off-by: Zxyan Zhu <zxyan0222@gmail.com>
> [jjc: refactor to avoid code duplication; in commit message describe how to reproduce the problem on hardware and make small changes for clarity]
> Tested-by: James Clark <jjc@jclark.com>
> Signed-off-by: James Clark <jjc@jclark.com>

Reviewed-by: Maxime Chevallier <maxime.chevallier@bootlin.com>

Maxime

> ---
> Changes in v2:
> - Refactor to avoid duplicated code (Maxime Chevallier)
> - Add the Fixes tag (Sashiko)
> - Say in the commit message how the problem was found
> - v1: https://lore.kernel.org/netdev/20261209121054.695949-1-jjc@jclark.com/
> 
> This is patch 1/3 of Zxyan Zhu's v10 series
> (https://lore.kernel.org/netdev/20261109134506.2794160-1-zxyan0222@gmail.com/),
> sent on its own with his agreement. Apart from the v2 change above, the
> code is unchanged from v10. I added to the commit message a description
> of how to reproduce the problem on hardware, and made a few small
> changes for clarity.
> 
> Patch 2/3 of that series is left for Zxyan Zhu to send separately,
> since it fixes a bug in the generic auxiliary snapshot handler, which
> is not specific to XGMAC.
> 
> Patch 3/3 of that series is replaced by "net: stmmac: xgmac: deliver
> external timestamp events"
> (https://lore.kernel.org/netdev/cover.1796744156.git.jjc@jclark.com/),
> which fixes bugs that prevent external timestamps being delivered on
> XGMAC and was sent to net-next. Since enabling and disabling an external
> timestamp channel only becomes a likely scenario once timestamps are
> delivered, this patch is also sent to net-next.
> 
> I used an LLM coding assistant to help prepare this patch.
> 
>  .../ethernet/stmicro/stmmac/dwmac-socfpga.c   | 55 ++++++++++++++-----
>  1 file changed, 40 insertions(+), 15 deletions(-)
> 
> diff --git a/drivers/net/ethernet/stmicro/stmmac/dwmac-socfpga.c b/drivers/net/ethernet/stmicro/stmmac/dwmac-socfpga.c
> index 76922cbc4526..0380981e9e4d 100644
> --- a/drivers/net/ethernet/stmicro/stmmac/dwmac-socfpga.c
> +++ b/drivers/net/ethernet/stmicro/stmmac/dwmac-socfpga.c
> @@ -304,13 +304,15 @@ static int smtg_crosststamp(ktime_t *device, struct system_counterval_t *system,
>  	int i, ret;
>  	u32 v;
>  
> +	mutex_lock(&priv->aux_ts_lock);
>  	/* Both internal crosstimestamping and external triggered event
> -	 * timestamping cannot be run concurrently.
> +	 * timestamping cannot be run concurrently: the PTP_ACR mask
> +	 * programming below would disarm an external channel.
>  	 */
> -	if (priv->plat->flags & STMMAC_FLAG_EXT_SNAPSHOT_EN)
> +	if (priv->plat->flags & STMMAC_FLAG_EXT_SNAPSHOT_EN) {
> +		mutex_unlock(&priv->aux_ts_lock);
>  		return -EBUSY;
> -
> -	mutex_lock(&priv->aux_ts_lock);
> +	}
>  	/* Enable Internal snapshot trigger */
>  	acr_value = readl(ptpaddr + PTP_ACR);
>  	acr_value &= ~PTP_ACR_MASK;
> @@ -337,8 +339,17 @@ static int smtg_crosststamp(ktime_t *device, struct system_counterval_t *system,
>  	acr_value = readl(ptpaddr + PTP_ACR);
>  	acr_value |= PTP_ACR_ATSFC;
>  	writel(acr_value, ptpaddr + PTP_ACR);
> -	/* Release the mutex */
> -	mutex_unlock(&priv->aux_ts_lock);
> +
> +	/* Wait for the FIFO clear, so the poll only sees snapshots from
> +	 * this trigger.
> +	 */
> +	ret = readl_poll_timeout(ptpaddr + PTP_ACR, acr_value,
> +				 !(acr_value & PTP_ACR_ATSFC), 10, 10000);
> +	if (ret) {
> +		netdev_err(priv->dev, "%s: Failed to clear snapshot FIFO\n",
> +			   __func__);
> +		goto disarm;
> +	}
>  
>  	/* Trigger Internal snapshot signal. Create a rising edge by just toggle
>  	 * the GPO0 to low and back to high.
> @@ -349,13 +360,16 @@ static int smtg_crosststamp(ktime_t *device, struct system_counterval_t *system,
>  	gpio_value |= XGMAC_GPIO_GPO0;
>  	writel(gpio_value, ioaddr + XGMAC_GPIO_STATUS);
>  
> -	/* Poll for time sync operation done */
> -	ret = readl_poll_timeout(priv->ioaddr + XGMAC_INT_STATUS, v,
> -				 (v & XGMAC_INT_TSIS), 100, 10000);
> +	/* Poll ATSNS instead of the transient TSIS: the ATSNS count is
> +	 * the FIFO level and is not cleared by reading the register.
> +	 */
> +	ret = readl_poll_timeout(ioaddr + XGMAC_TIMESTAMP_STATUS, v,
> +				 FIELD_GET(XGMAC_TIMESTAMP_ATSNS_MASK, v),
> +				 100, 10000);
>  	if (ret) {
>  		netdev_err(priv->dev, "%s: Wait for time sync operation timeout\n",
>  			   __func__);
> -		return ret;
> +		goto disarm;
>  	}
>  
>  	*system = (struct system_counterval_t) {
> @@ -364,8 +378,7 @@ static int smtg_crosststamp(ktime_t *device, struct system_counterval_t *system,
>  		.use_nsecs = false,
>  	};
>  
> -	num_snapshot = FIELD_GET(XGMAC_TIMESTAMP_ATSNS_MASK,
> -				 readl(ioaddr + XGMAC_TIMESTAMP_STATUS));
> +	num_snapshot = FIELD_GET(XGMAC_TIMESTAMP_ATSNS_MASK, v);
>  
>  	/* Repeat until the timestamps are from the FIFO last segment */
>  	for (i = 0; i < num_snapshot; i++) {
> @@ -375,10 +388,22 @@ static int smtg_crosststamp(ktime_t *device, struct system_counterval_t *system,
>  		read_unlock_irqrestore(&priv->ptp_lock, flags);
>  	}
>  
> -	get_smtgtime(priv->mii, SMTG_MDIO_ADDR, &smtg_time);
> -	system->cycles = smtg_time;
> +disarm:
> +	/* Disarm the internal snapshot trigger, so the PTP_ACR mask does
> +	 * not stay armed behind the software state.
> +	 */
> +	acr_value = readl(ptpaddr + PTP_ACR);
> +	acr_value &= ~PTP_ACR_MASK;
> +	writel(acr_value, ptpaddr + PTP_ACR);
>  
> -	return 0;
> +	if (!ret) {
> +		get_smtgtime(priv->mii, SMTG_MDIO_ADDR, &smtg_time);
> +		system->cycles = smtg_time;
> +	}
> +
> +	mutex_unlock(&priv->aux_ts_lock);
> +
> +	return ret;
>  }
>  
>  static int socfpga_gen5_set_phy_mode(struct socfpga_dwmac *dwmac,
> 
> base-commit: 05827910a89999b962ed9ac21026b881b3f11c24


