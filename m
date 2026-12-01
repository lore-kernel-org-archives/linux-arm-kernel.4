Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2E1C9606A320
	for <linux-arm-kernel@archiver.kernel.org>; Tue,  1 Dec 2026 13:21:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=xNqy+a8S;
	dkim=pass (1024-bit key) header.d=linux.microsoft.com header.i=@linux.microsoft.com header.a=rsa-sha256 header.s=default header.b=nQq0pwQf
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=lakYdqpHf2J/csszODuDIvseU/At9+c6ooC4iU7rNG8=; b=xNqy+a8SE0+8if
	qO/AegvQPW3Mxy15FcXuCby9FCBjYr6IC14jMtIYqUUQU6ShPHllNABupwECC5r1bRBdnawKswJj+
	b3VpxWEh05vlwR/YeZijTMfaJR9YdAaqI/WKqifW5itc6ol5Df4SrVHwMVBkurhMSx7SF7lIR4Try
	z/3rmOY11fTMTd6srNbhj0dHctT/GQd7Q3m/vZSTdkQ0/HCZNFl1YqK5VnJy6sF7v0afaFhnUEMmH
	sLEwQU95Qs0/CqL2BKhA5trsqzTTuyammEro09GRfmYKXiZjQJ1gM+Bz5yzRuVce2NLskryvIZnzu
	vSUwb0FKXpYCHNrqsKXw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYNnI-00000008Eho-30yq;
	Tue, 01 Dec 2026 13:21:16 +0000
Received: from linux.microsoft.com ([13.77.154.182])
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYNn5-00000008Edd-34q2
	for linux-arm-kernel@lists.infradead.org;
	Tue, 01 Dec 2026 13:21:15 +0000
Received: from [192.168.1.10] (unknown [52.172.102.222])
	by linux.microsoft.com (Postfix) with ESMTPSA id 05B6020B7167;
	Tue,  1 Dec 2026 05:20:59 -0800 (PST)
DKIM-Filter: OpenDKIM Filter v2.11.0 linux.microsoft.com 05B6020B7167
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linux.microsoft.com;
	s=default; t=1796131262;
	bh=lakYdqpHf2J/csszODuDIvseU/At9+c6ooC4iU7rNG8=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:From;
	b=nQq0pwQfzRZb0GjeSW0OHd64qc8PlnZnpQk0jpSdMRYWEg4aqyFyljZm761XgnRjX
	 kIhpLWspDj2U53zZ61ez2eiRCg+vneWqHtR8Ou1mE+bkiDvBxx/1Ii8Yqt3FaDAey+
	 mNaa+mx2/i3d1s5V2hplyjab/nSLMwVeGTZ0DBpY=
Message-ID: <407e0835-bae2-4a51-b2c6-007b6d1ee05d@linux.microsoft.com>
Date: Tue, 1 Dec 2026 18:51:03 +0530
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 1/3] clk: zynqmp: Fix off-by-one loop bound in
 zynqmp_clock_get_topology()
To: Radhey Shyam Pandey <radhey.shyam.pandey@amd.com>, sboyd@kernel.org,
 bmasney+clk@redhat.com, jbrunet+clk@baylibre.com, michal.simek@amd.com,
 shubhrajyoti.datta@amd.com
Cc: linux-clk@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
 git@amd.com, Beesam Sridhar Sagar <sagar.beesamsridhar@amd.com>
References: <20261201064353.238312-1-radhey.shyam.pandey@amd.com>
 <20261201064353.238312-2-radhey.shyam.pandey@amd.com>
Content-Language: en-US
From: Prasanna Kumar T S M <ptsm@linux.microsoft.com>
In-Reply-To: <20261201064353.238312-2-radhey.shyam.pandey@amd.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Spam-Status: No, score=-17.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261201_052103_811203_22927FF0 
X-CRM114-Status: GOOD (  14.34  )
X-Spam-Score: -4.4 (----)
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



On 01-12-2026 12:13, Radhey Shyam Pandey wrote:
> From: Beesam Sridhar Sagar <sagar.beesamsridhar@amd.com>
> 
> The topology fetch loop iterates while j <= MAX_NODES, allowing one
> extra iteration that queries firmware with an offset of MAX_NODES and
> writes into topology[] past its MAX_NODES-sized bounds via
> __zynqmp_clock_get_topology(). Change the condition to j < MAX_NODES
> so the loop never issues a request that can overflow the topology
> array.
> 
> Fixes: 3fde0e16d016 ("drivers: clk: Add ZynqMP clock driver")
> Signed-off-by: Beesam Sridhar Sagar <sagar.beesamsridhar@amd.com>
> Signed-off-by: Radhey Shyam Pandey <radhey.shyam.pandey@amd.com>
> ---
>   drivers/clk/zynqmp/clkc.c | 2 +-
>   1 file changed, 1 insertion(+), 1 deletion(-)
> 
> diff --git a/drivers/clk/zynqmp/clkc.c b/drivers/clk/zynqmp/clkc.c
> index d62f1901d0ab..9650c67336e6 100644
> --- a/drivers/clk/zynqmp/clkc.c
> +++ b/drivers/clk/zynqmp/clkc.c
> @@ -450,7 +450,7 @@ static int zynqmp_clock_get_topology(u32 clk_id,
>   	struct topology_resp response = { };
>   
>   	*num_nodes = 0;
> -	for (j = 0; j <= MAX_NODES; j += ARRAY_SIZE(response.topology)) {
> +	for (j = 0; j < MAX_NODES; j += ARRAY_SIZE(response.topology)) {
>   		ret = zynqmp_pm_clock_get_topology(clock[clk_id].clk_id, j,
>   						   &response);
>   		if (ret)

Looks good to me.

Reviewed-by: Prasanna Kumar T S M <ptsm@linux.microsoft.com>

