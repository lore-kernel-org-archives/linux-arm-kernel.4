Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3B835606A693
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 30 Nov 2026 09:32:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=3dna5nHs;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=lyCFCCQb
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Message-Id:Date:References:
	In-Reply-To:Cc:To:From:Subject:Content-Transfer-Encoding:Content-Type:
	MIME-Version:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=5z7pDwxwuEO5vtkOOIZhFcxwakdRwr8ZEbFhrt/mmbc=; b=3dna5nHsds1Nz1
	cwJd6YmaqynmccENxwYeVyIyK98hy48iojY5olmKtKJ3JMpzgaJTt1Na4+kzyiSK0n/VxXWYh1EPs
	qP7SDrlaJixe2oswiolkL6fCVxaZwLtsrZnERrgWTb3DpN56YRy5NTmD8dnCnzWv0I20WecMtMuM8
	uEwXAt7qKqNZhQhBnzFXwHsgca0wklp9ifFmYkpjT2m21W4VZQw+4Hs+N7TDpy8S1mmMjyGze98c6
	vNGDFXe0/QemQx6TWDjgCQaphKHFAlEHZIGv/7IerdKYgafzpZKT4DIkEt+1fcXKRw1KPnvQtreSK
	ECsJwv/qiLCzD/sEzv3Q==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXxOU-00000003tvG-48QN;
	Mon, 30 Nov 2026 09:09:54 +0000
Received: from mail-ej1-x633.google.com ([2a00:1450:4864:20::633])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXxOR-00000003tuS-2qRM
	for linux-arm-kernel@lists.infradead.org;
	Mon, 30 Nov 2026 09:09:54 +0000
Received: by mail-ej1-x633.google.com with SMTP id a640c23a62f3a-c51373ae637so666153666b.3
        for <linux-arm-kernel@lists.infradead.org>; Mon, 30 Nov 2026 01:09:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1796029789; x=1796634589; darn=lists.infradead.org;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=5z7pDwxwuEO5vtkOOIZhFcxwakdRwr8ZEbFhrt/mmbc=;
        b=lyCFCCQbpMORj3TdRToGYOHyHwpijaoz5tK46uaTsqfjBIOAudoKyON4cOP0nKu58q
         +0NThTSRc8QccpwghGYPRpxNCwL9G3l8hYsD5cdtYp4jHccqJ0PP4hnv4J3oB4pzuxJn
         lWJTln199r7HCpDojPN55a5fMLQcEj8z8d9/SHZARo4CcWWV2PEiO1hqg7BPp2shLHd+
         pRVHK08jxIRDFjdj+gWkPCR6ewjdiGGsXeaEWx9OGvBUEoSJp5kw+FE3jcwpVK8JtHnn
         K8YJkedj6GzbXbduiOpIumVcUOGaHTkJLK8VF+kxjqsmGy1sJR2amMvHGCwZVwoxqlss
         1tAQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796029789; x=1796634589;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=5z7pDwxwuEO5vtkOOIZhFcxwakdRwr8ZEbFhrt/mmbc=;
        b=cD+vnhFfPYACBv7aFBtCjFyUEpOj9dN7j1nmJjic5vR9bPaKKfDD3KC7A4DfU924rP
         R7r7jJAgJ7VNx0nIFNF6RDGosp/YlDxJs4nLH2+fROr9bPv2iDXW24VcaMOQ29S3dGuF
         XuVYnRWwNVvvOx8jojPSe7naQdcnhMjBauxKir9DlvvAzGvFDkdmgPbw5ob2fMznjPWo
         DsWxNkfviaK4z3cePom0Y8MUy2aJUtZRzgt5mMXL1MguDvzma4+nZhiGHb6TbiZ9Nv+X
         6ptVYxYUIM4k/zXTaDDH52gOthgeDTwBClLi4PViJDqMzniebRHPBSb8HwdzPNTEk5uX
         zC9w==
X-Forwarded-Encrypted: i=1; AL+hErEaWgQJTNh3vj241vF/x+xAWZzaRMjjutLjxBakW8CpU/MtDdLJmGIDsouZSzRegBuacaznnlK0DUeTta46R5mr@lists.infradead.org
X-Gm-Message-State: APuU4Z9jz5MnJxHrJT7mfE8qsOo/vX4pr5dsnkMo42bDuIT0VIGFUzrC
	M06a0E4AFY2uSdCV1XMVR9UraiZj8SfZZr/plYnZalUnaQUFKEDMCr8kAcM2QQB6jso=
X-Gm-Gg: AZFdTZdFkC5kLxfjjQ40Op0M/AWU5rx7/hLiHpjQ7vvBs7S8LqIIWaxfZGpBu3tQdry
	E7s1CADev/3xN7AyvYjldAo1z5uaWNE4ygcb67A/W/eWb2hDDFaNB/O28vXP8z5hmy14+djQNrC
	yOVk2z9WYHDpxD0yClfarEubY/FWBNsLlZ/QpUqZhJM+K2pYQBGUDA+95g3x3l/BlfTGHMgRmh1
	HzXqym5n7cjHgcRlMBNISk+XHYgf+5JHMkuXA0G4xw+Uf5SSo77SrREb80k+sRD+hyPH6lyCd5g
	pitFk9A836LZfepCNYaGnOfcHo33PN5lqB/kh74GBGi2s3Rl8ldbOa4osFLN8XicHh4Bb/AWqEH
	6Hwk1F0fJIFQG6IklebrQ1ww3YURKZ5KzErdr3MYLwpcTIfZZK4jgZaz6mwTidm2I/RrToRMFgU
	qynNya0NSJCUaYCAqSgwZFLaim6eCAkOjGt0c9mwldW9954knT+bRrncVM75KgRr13SQ2GqQc//
	0h9+z5UtkLfnwsUzH9Hl+RElRoZH5WkABmCXJkF5kiNsG4hO1hS3B2mW4aDT8jNEWCuAjLXVboE
	drha9Cqt7Q7DADOYHLH2ilPuPbncmb65f6RD5TYflvUdv07i
X-Received: by 2002:a17:907:7f9f:b0:c31:c767:ae0b with SMTP id a640c23a62f3a-c513a274be7mr2809385566b.0.1796029789461;
        Mon, 30 Nov 2026 01:09:49 -0800 (PST)
Received: from localhost (82-67-6-57.subs.proxad.net. [82.67.6.57])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c51beef93c3sm498356066b.18.2026.11.30.01.09.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 01:09:48 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH] clk: zynq: Check CPU_2X gate registration before
 enabling it
From: Jerome Brunet <jbrunet@baylibre.com>
To: Jiawen Liu <liu1298662399@gmail.com>
Cc: Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>, 
 Jerome Brunet <jbrunet+clk@baylibre.com>, 
 Michal Simek <michal.simek@amd.com>, linux-clk@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, Jerome Brunet <jbrunet@baylibre.com>
In-Reply-To: <179598033627.2.16472253499057832801.pattern-ext-064.6@gmail.com>
References: <179598033627.2.16472253499057832801.pattern-ext-064.6@gmail.com>
Date: Mon, 30 Nov 2026 10:09:46 +0100
Message-Id: <179602978672.3729322.9762656874338373297.b4-review@b4>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=1857; i=jbrunet@baylibre.com;
 h=from:subject:message-id; bh=9D9XE4tcxe+oO/uzFFhGyIkuNX2UUF4oOBl6dUqxdIo=;
 b=owGbwMvMwCW2VtK+WnvWU3HG02pJDNm8tjFT/qmca5L8KuV29M1ki4VVlTffz5qWEHV346Pk6
 jlXNk8s6ShlYRDjYpAVU2Sp4a4Wfyep9WXWdJ3bMHNYmUCGMHBxCsBE9GMZ/qdyunncVvg1f/0v
 q6TPZl9cuDySDea+YL/UcN5rU+m8ncmMDFu6wz7IGCxR/vxn+3XJ+pj9vb+0zOs3Jfbwa/q1n8+
 9zQQA
X-Developer-Key: i=jbrunet@baylibre.com; a=openpgp;
 fpr=F29F26CF27BAE1A9719AE6BDC3C92AAF3E60AED9
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261130_010951_739997_877B0BAE 
X-CRM114-Status: GOOD (  20.93  )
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
X-Spam-Status: No, score=-18.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

> During early Zynq boot, of_clk_init() invokes zynq_clk_setup() for the
> enabled xlnx,ps7-clkc node. If CPU_2X gate registration fails, for
> example on allocation failure, clk_register_gate() returns an error
> pointer. clk_prepare_enable() passes it to clk_prepare(), which
> dereferences it before the driver's registration check can report the
> failure.
> 
> Check the CPU_2X registration result before enabling the gate. Keep
> the early enable for a valid gate and let the existing registration
> check report a failed gate before the clock provider is published.
> 
> Static control-flow review, an
> ARM multi_v7_defconfig build of drivers/clk/zynq/, git diff --check,
> and checkpatch.pl passed. Runtime and hardware reproduction were not
> performed.
> 
> Fixes: 3dccfecdb867 ("clk: zynq: Force CPU_2X clock to be ungated")
> Signed-off-by: Jiawen Liu <liu1298662399@gmail.com>
> ---
>  drivers/clk/zynq/clkc.c | 3 ++-
>  1 file changed, 2 insertions(+), 1 deletion(-)
>
> diff --git a/drivers/clk/zynq/clkc.c b/drivers/clk/zynq/clkc.c
> index 777187744f4e..2464abb2dc83 100644
> --- a/drivers/clk/zynq/clkc.c
> +++ b/drivers/clk/zynq/clkc.c
> @@ -305,7 +305,8 @@ static void __init zynq_clk_setup(struct device_node *np)
>  	clks[cpu_2x] = clk_register_gate(NULL, clk_output_name[cpu_2x],
>  			"cpu_2x_div", CLK_IGNORE_UNUSED, SLCR_ARM_CLK_CTRL,
>  			26, 0, &armclk_lock);
> -	clk_prepare_enable(clks[cpu_2x]);
> +	if (!IS_ERR(clks[cpu_2x]))
> +		clk_prepare_enable(clks[cpu_2x]);

This registration surely needs fixing but what you are proposing here is
incomplete: if you check the gate registration then divider and mux should
be checked too.

While at it clk_prepare_enable() should away. CLK_IS_CRITICAL is likely more
approriate. Registration should also stop using global names.

-- 
Jerome


