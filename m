Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 18496606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Tue,  1 Dec 2026 13:21:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=k8fz5AzE;
	dkim=pass (1024-bit key) header.d=linux.microsoft.com header.i=@linux.microsoft.com header.a=rsa-sha256 header.s=default header.b=BAr3N/td
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=t7SgezgynKdeiw3P7muAvtGe1xscmamlRD0VHfK3+Yo=; b=k8fz5AzEEBk2wY
	Swb6+zKE1r7SSnex0BQOIXWaXnBBK5lOLtdom10R0yjSt6C4eSfbcluVsDwY/T6xSSz8B4DsjsX7e
	XNeauCBZ9OYfoqr0+A3HLdZvSsz9FH5wBGZZ5eNlbWoZJRC7skPXmIvn/uGv8we7lGPwkzSmYcNfV
	pm2aj05yfAGUnLOKMc+oey7tRHLWaYv1AnsRpckHf6Po6ba4ZjIQCYcFbPE70GjvCo382DPYdYUb/
	lvIXjmsMUZ7+sYbHq3fVT3oniHnfQOo+Euyqj46n5tQcKMYj1Jz88VLKksOqaY6maULpw6n38OMPr
	yQQjEA9Ec+O4cI1KKKFw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYNnj-00000008EpM-3grP;
	Tue, 01 Dec 2026 13:21:43 +0000
Received: from linux.microsoft.com ([13.77.154.182])
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYNnh-00000008Eon-0XRz
	for linux-arm-kernel@lists.infradead.org;
	Tue, 01 Dec 2026 13:21:42 +0000
Received: from [192.168.1.10] (unknown [52.172.102.219])
	by linux.microsoft.com (Postfix) with ESMTPSA id 130F620B7166;
	Tue,  1 Dec 2026 05:21:37 -0800 (PST)
DKIM-Filter: OpenDKIM Filter v2.11.0 linux.microsoft.com 130F620B7166
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linux.microsoft.com;
	s=default; t=1796131300;
	bh=t7SgezgynKdeiw3P7muAvtGe1xscmamlRD0VHfK3+Yo=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:From;
	b=BAr3N/tdx/aaGNbI+pMDlXLwyingm/w2qPIW/pbqJtR63JOddwoOb1D63k+kxWwDO
	 uimLswd657DlfDg32FYFImbLMftDAToY0rpZNl/mTmkUJ/Z09FpjtUc8E791fQPshq
	 6oE/w6iOnq63PjudSmS1FEUU747hZby4WDcEZFtI=
Message-ID: <81d11ef1-87e5-4396-acfe-adeb9196a4ed@linux.microsoft.com>
Date: Tue, 1 Dec 2026 18:51:41 +0530
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 3/3] clk: zynqmp: Fix unchecked type index into clock
 topology tables
To: Radhey Shyam Pandey <radhey.shyam.pandey@amd.com>, sboyd@kernel.org,
 bmasney+clk@redhat.com, jbrunet+clk@baylibre.com, michal.simek@amd.com,
 shubhrajyoti.datta@amd.com
Cc: linux-clk@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
 git@amd.com, Beesam Sridhar Sagar <sagar.beesamsridhar@amd.com>
References: <20261201064353.238312-1-radhey.shyam.pandey@amd.com>
 <20261201064353.238312-4-radhey.shyam.pandey@amd.com>
Content-Language: en-US
From: Prasanna Kumar T S M <ptsm@linux.microsoft.com>
In-Reply-To: <20261201064353.238312-4-radhey.shyam.pandey@amd.com>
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
X-CRM114-CacheID: sfid-20261201_052141_197189_6D023B89 
X-CRM114-Status: GOOD (  15.88  )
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
> The topology 'type' value received from firmware is stored without
> validation and later used as an index into the clk_topology[]
> function-pointer table and clk_type_postfix[] string table in
> zynqmp_register_clk_topology().
> 
> CLK_TOPOLOGY_TYPE is a 4-bit field, allowing values in the range
> 0..15, while enum topology_type and the corresponding tables contain
> only 7 entries. Values outside the valid range can therefore lead to
> out-of-bounds accesses, including a function-pointer dereference.
> 
> Validate the topology type while parsing the firmware response and
> return an error when an invalid value is detected.
> 
> Fixes: 3fde0e16d016 ("drivers: clk: Add ZynqMP clock driver")
> Signed-off-by: Beesam Sridhar Sagar <sagar.beesamsridhar@amd.com>
> Signed-off-by: Radhey Shyam Pandey <radhey.shyam.pandey@amd.com>
> ---
>   drivers/clk/zynqmp/clkc.c | 4 ++++
>   1 file changed, 4 insertions(+)
> 
> diff --git a/drivers/clk/zynqmp/clkc.c b/drivers/clk/zynqmp/clkc.c
> index 5d827b2bb0ad..4ce376023d7f 100644
> --- a/drivers/clk/zynqmp/clkc.c
> +++ b/drivers/clk/zynqmp/clkc.c
> @@ -418,6 +418,8 @@ static int __zynqmp_clock_get_topology(struct clock_topology *topology,
>   		type = FIELD_GET(CLK_TOPOLOGY_TYPE, response->topology[i]);
>   		if (type == TYPE_INVALID)
>   			return END_OF_TOPOLOGY_NODE;
> +		if (type >= ARRAY_SIZE(clk_topology))
> +			return -EINVAL;
>   		topology[*nnodes].type = type;
>   		topology[*nnodes].flag = FIELD_GET(CLK_TOPOLOGY_FLAGS,
>   						   response->topology[i]);
> @@ -459,6 +461,8 @@ static int zynqmp_clock_get_topology(u32 clk_id,
>   						  num_nodes);
>   		if (ret == END_OF_TOPOLOGY_NODE)
>   			return 0;
> +		if (ret < 0)
> +			return ret;
>   	}
>   
>   	return 0;

Looks good.

Reviewed-by: Prasanna Kumar T S M <ptsm@linux.microsoft.com>

