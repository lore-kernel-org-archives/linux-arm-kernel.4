Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3134F606A327
	for <linux-arm-kernel@archiver.kernel.org>; Sat, 28 Nov 2026 21:24:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=0UEoIVJB;
	dkim=pass (2048-bit key) header.d=wanadoo.fr header.i=@wanadoo.fr header.a=rsa-sha256 header.s=t20230301 header.b=p3GaGfXJ
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=O02And2mFs0AauGjC7sbLOJneyg+0ovKYyqg8rPiEbY=; b=0UEoIVJBAiVXB/
	dwRAAhFMcYvkiV9J/beAN8pZoXFhmCrbKLy9nL+YVcNUKinhRaW4x7k7oet1d7VxZRWZcUhOCjYCR
	j++Z4UnGC3u9h8urZr2gR8kBI8eXr7FPmw+8FkEH8LqK3y91E6dFsbA8RxMxxDV9JYgP8IQ9b/fEB
	oJNoIgLEuIOwemZNfm9qYNdY4RKIkliTad7Egog0Di7Bj4QB9PD/bbLAOj4vK1+NX2Pnx44Ax5yZx
	C50tEGYZqeT6TNr8yMh0A1lPn7L3FPskqnsEAhA0nyibmAgg6ZmHOJ8/zNqFDHCA6bavHkyfyGj5r
	oINLQpS2OF8M05mbLxHw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXPuQ-00000001CmY-2tWO;
	Sat, 28 Nov 2026 21:24:38 +0000
Received: from smtp-23.smtpout.orange.fr ([80.12.242.23] helo=smtp.smtpout.orange.fr)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXPuM-00000001Cm9-3cfw
	for linux-arm-kernel@lists.infradead.org;
	Sat, 28 Nov 2026 21:24:37 +0000
Received: from [IPV6:2a01:cb10:785:b00:9f13:a1ff:dc18:901b]
 ([IPv6:2a01:cb10:785:b00:9f13:a1ff:dc18:901b])
	by smtp.orange.fr with ESMTPSA
	id XPuCxQ2qHCCXKXPuCxje1X; Sat, 28 Nov 2026 22:24:29 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=wanadoo.fr;
	s=t20230301; t=1795901069;
	bh=O02And2mFs0AauGjC7sbLOJneyg+0ovKYyqg8rPiEbY=;
	h=Message-ID:Date:MIME-Version:Subject:To:From;
	b=p3GaGfXJbkJzMkECIQekcF47Dz7kJ1+4774RhZSfRH7mE1/ZNYBBLqfBGMOtWZH/U
	 S+KhEM12edEORA+1NN5rRKD0KFmasJu0HXIHtGOZm2g/UGWBDAeZwMOGe43R2VkpHa
	 csdIZczB1jCsSc/vLpErisFhuvpmIZAgYJnEw+VmR8lQb6L+hatN3br5EyUVDjAg43
	 ShmLfxXG658gKGvuFDVk4ZENaeXliOhEOTlSxDOQTGjG2ZaCHMtiReMIf5574cdzZE
	 h2+9L6NkOx1Pd9X8uAoVIKQoUhX6GY9tTTtHH8pWDJNwvwF+28T/O//Qlv7cMjWaeY
	 +HBxzx9cLqsrg==
X-ME-Helo: [IPV6:2a01:cb10:785:b00:9f13:a1ff:dc18:901b]
X-ME-Auth: Y2hyaXN0b3BoZS5qYWlsbGV0QHdhbmFkb28uZnI=
X-ME-Date: Sat, 28 Nov 2026 22:24:29 +0100
X-ME-IP: 2a01:cb10:785:b00:9f13:a1ff:dc18:901b
Message-ID: <abd8cab5-11cb-441e-884c-cb738287a871@wanadoo.fr>
Date: Sat, 28 Nov 2026 22:24:23 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH net-next] net: ethernet: cortina: Use
 devm_clk_get_enabled() in gemini_ethernet_port_probe()
To: Markus Elfring <Markus.Elfring@web.de>, netdev@vger.kernel.org,
 linux-arm-kernel@lists.infradead.org, Andrew Lunn <andrew+netdev@lunn.ch>,
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>,
 Hans Ulli Kroll <ulli.kroll@googlemail.com>, Jakub Kicinski
 <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>
Cc: LKML <linux-kernel@vger.kernel.org>, kernel-janitors@vger.kernel.org,
 Andy Shevchenko <andriy.shevchenko@linux.intel.com>,
 Fabio Estevam <festevam@gmail.com>, Florian Fainelli <f.fainelli@gmail.com>,
 Frank Li <Frank.Li@kernel.org>
References: <1dfbd918-ad30-454c-88f5-8d162ab469ae@web.de>
From: Christophe JAILLET <christophe.jaillet@wanadoo.fr>
Content-Language: en-US, fr-FR
In-Reply-To: <1dfbd918-ad30-454c-88f5-8d162ab469ae@web.de>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261128_132435_319078_249950CF 
X-CRM114-Status: GOOD (  19.00  )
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
X-Spam-Status: No, score=-17.4 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Le 28/11/2026 à 17:36, Markus Elfring a écrit :
> From: Markus Elfring <elfring@users.sourceforge.net>
> Date: Sat, 28 Nov 2026 17:18:49 +0100
> 
> * Reuse existing functionality from devm_clk_get_enabled() instead of
>    keeping duplicate source code.
> 
> * Delete a clk_disable_unprepare() call on an error handling path.
> 
> * Omit the label “unprepare”.
> 
> This issue was detected by using the Coccinelle software.
> 
> Signed-off-by: Markus Elfring <elfring@users.sourceforge.net>
> ---
>   drivers/net/ethernet/cortina/gemini.c | 30 +++++++++------------------
>   1 file changed, 10 insertions(+), 20 deletions(-)
> 
> diff --git a/drivers/net/ethernet/cortina/gemini.c b/drivers/net/ethernet/cortina/gemini.c
> index 3ed8b1ae0bbc..73842a4ddf99 100644
> --- a/drivers/net/ethernet/cortina/gemini.c
> +++ b/drivers/net/ethernet/cortina/gemini.c
> @@ -2517,25 +2517,19 @@ static int gemini_ethernet_port_probe(struct platform_device *pdev)
>   	port->irq = irq;
>   
>   	/* Clock the port */
> -	port->pclk = devm_clk_get(dev, "PCLK");
> -	if (IS_ERR(port->pclk)) {
> -		dev_err(dev, "no PCLK\n");
> -		return PTR_ERR(port->pclk);
> -	}
> -	ret = clk_prepare_enable(port->pclk);
> -	if (ret)
> -		return ret;
> +	port->pclk = devm_clk_get_enabled(dev, "PCLK");
> +	if (IS_ERR(port->pclk))
> +		return dev_err_probe(dev, PTR_ERR(port->pclk),
> +				     "failed to get and enable a clock\n");
>   
>   	/* Maybe there is a nice ethernet address we should use */
>   	gemini_port_save_mac_addr(port);
>   
>   	/* Reset the port */
>   	port->reset = devm_reset_control_get_exclusive(dev, NULL);
> -	if (IS_ERR(port->reset)) {
> -		dev_err(dev, "no reset\n");
> -		ret = PTR_ERR(port->reset);
> -		goto unprepare;
> -	}
> +	if (IS_ERR(port->reset))
> +		return dev_err_probe(dev, PTR_ERR(port->reset), "no reset\n");
> +
>   	reset_control_reset(port->reset);
>   	usleep_range(100, 500);
>   
> @@ -2596,24 +2590,20 @@ static int gemini_ethernet_port_probe(struct platform_device *pdev)
>   					port_names[port->id],
>   					port);
>   	if (ret)
> -		goto unprepare;
> +		return ret;
>   
>   	ret = gmac_setup_phy(netdev);
>   	if (ret) {
>   		netdev_err(netdev,
>   			   "PHY init failed\n");
> -		goto unprepare;
> +		return ret;
>   	}
>   
>   	ret = register_netdev(netdev);
>   	if (ret)
> -		goto unprepare;
> +		return ret;
>   
>   	return 0;
> -
> -unprepare:
> -	clk_disable_unprepare(port->pclk);
> -	return ret;
>   }
>   
>   static void gemini_ethernet_port_remove(struct platform_device *pdev)

NACK.

This patch will generate an unbalanced clk_disable_unprepare() call when 
.remove() is called.

CJ

