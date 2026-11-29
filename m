Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E7954606A325
	for <linux-arm-kernel@archiver.kernel.org>; Sun, 29 Nov 2026 16:15:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=PoQe+mGm;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=r/KonKEX
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=Z7xDJ4pPcPlZFdXD6q5KSXF48I6d3nDZ7YHClU4uQ+0=; b=PoQe+mGmRDVoUO
	8UasgK7AhjIxTQ9c4cd99BpHkN3B+iHrYYma4C5hQNIwOiBWneDhMatoRXAbp6iITN83MsQa4qGKC
	LBLKAvth8/+WI+qUa8o57B/04vq2WXNcsRJyKq4UXyF3jSXykMGNzNAwY/0z0VvZkbR0CHpmPjkKZ
	3KXu6RIcr2REWIN3yBl7vp4YTwEur7NRGeccAH2D1/uCDLj4nxfhnqT/fHfjhEuLa2cah/W4N21bl
	pjciz88u7vPpmaJ0Dko9sn5JuQKNYfNsZoQH3tClfaHjpxIqe+QqIKXzB76btzEDnVWEeEC/R5kHv
	9zdYZE7ZFrBnyPf1482Q==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXhYI-00000002DR7-3PjA;
	Sun, 29 Nov 2026 16:14:58 +0000
Received: from out-80.mta0.migadu.com ([2001:41d0:1004:224b::50] helo=mta0.migadu.com)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXhYD-00000002DQ5-1NhG
	for linux-arm-kernel@lists.infradead.org;
	Sun, 29 Nov 2026 16:14:57 +0000
X-Envelope-To: linux-arm-kernel@lists.infradead.org
DKIM-Signature: a=rsa-sha256; bh=NEmawtvFQM+01v580MU2DI2A4m3IKbqCXrms8B5EsN4=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1795968889; v=1; x=1796573689;
 b=r/KonKEXYWp1/jznbYrXCuAuagVXuwp1GtQyshB7raPPtc7bL7tUQH1v4fiGtOEmA1y0xiF6
 lTvPDpHd4DGYxbqupRQD3Df9lLMUXIXWVKTG5fulSr4gmyvdo4x4fnFCGAkPA2fvXEhRGiUA+is
 NFYrSfjKhRD0A/BwWkqQWihs=
X-Envelope-To: linux-arm-kernel@lists.infradead.org
Received: by smtp.migadu.com with ESMTPS id 1f4ffb168135f312;
	Sun, 29 Nov 2026 16:14:48 +0000
X-Mizu-Trace-ID: 1f4ffb168135f312
X-Migadu-Flow: FLOW_OUT
Message-ID: <4c64f737-3809-46e3-b86f-99298ed8b778@linux.dev>
Date: Sun, 29 Nov 2026 16:14:43 +0000
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH net v3 1/3] net: ti: icssg-prueth: Fix TX timestamp
 cleanup crash
To: Meghana Malladi <m-malladi@ti.com>, diogo.ivo@siemens.com,
 philippe.schenker@impulsing.ch, haokexin@gmail.com, devnexen@gmail.com,
 horms@kernel.org, jacob.e.keller@intel.com, pabeni@redhat.com,
 kuba@kernel.org, edumazet@kernel.org, davem@davemloft.net,
 andrew+netdev@lunn.ch
Cc: linux-kernel@vger.kernel.org, netdev@vger.kernel.org,
 linux-arm-kernel@lists.infradead.org, srk@ti.com,
 Vignesh Raghavendra <vigneshr@ti.com>, danishanwar@ti.com
References: <20261110122700.1849634-1-m-malladi@ti.com>
 <20261110122700.1849634-2-m-malladi@ti.com>
Content-Language: en-US
From: Vadim Fedorenko <vadim.fedorenko@linux.dev>
In-Reply-To: <20261110122700.1849634-2-m-malladi@ti.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261129_081454_203707_83134999 
X-CRM114-Status: GOOD (  18.16  )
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

On 10/11/2026 12:26, Meghana Malladi wrote:
> prueth_cleanup_tx_ts() incorrectly frees ERR_PTR(-EBUSY) slots. The TX
> path reserves slots with ERR_PTR(-EBUSY) before storing the real skb
> pointer. Use IS_ERR_OR_NULL() to skip these reserved slots during
> cleanup, preventing NULL pointer dereference and freeing errors.
> 
> Fixes: e2dc7bfd677fc ("net: ti: icssg-prueth: Move common functions into a separate file")
> Signed-off-by: Meghana Malladi <m-malladi@ti.com>
> ---
> 
> Changes from v2(v3-v2):
> - Added this commit in the series which fixes the pre-existing issues
>    flagged by sashiko
> 
>   drivers/net/ethernet/ti/icssg/icssg_common.c | 9 ++++++---
>   1 file changed, 6 insertions(+), 3 deletions(-)
> 
> diff --git a/drivers/net/ethernet/ti/icssg/icssg_common.c b/drivers/net/ethernet/ti/icssg/icssg_common.c
> index 4a7d1a6f470b..8cb2ad2ebece 100644
> --- a/drivers/net/ethernet/ti/icssg/icssg_common.c
> +++ b/drivers/net/ethernet/ti/icssg/icssg_common.c
> @@ -1426,10 +1426,13 @@ void prueth_cleanup_tx_ts(struct prueth_emac *emac)
>   	int i;
>   
>   	for (i = 0; i < PRUETH_MAX_TX_TS_REQUESTS; i++) {
> -		if (emac->tx_ts_skb[i]) {
> +		/* Slot may hold ERR_PTR(-EBUSY) if the TX path reserved it
> +		 * but has not yet stored the real skb pointer.  Skip the free
> +		 * but still clear the slot so it can be reused.
> +		 */
> +		if (!IS_ERR_OR_NULL(emac->tx_ts_skb[i]))
>   			dev_kfree_skb_any(emac->tx_ts_skb[i]);
> -			emac->tx_ts_skb[i] = NULL;
> -		}
> +		emac->tx_ts_skb[i] = NULL;
>   	}
>   }
>   EXPORT_SYMBOL_GPL(prueth_cleanup_tx_ts);

Reviewed-by: Vadim Fedorenko <vadim.fedorenko@linux.dev>

