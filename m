Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EFE9E606A322
	for <linux-arm-kernel@archiver.kernel.org>; Thu,  3 Dec 2026 02:25:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=2+wX+9tY;
	dkim=pass (1024-bit key, unprotected) header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=bTCJJN7r
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:CC:To:Subject:MIME-Version:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=Y0Xh2mcmQ7eQc/ajWGeZsqYcxhrne2IObuPxRo63/ck=; b=2+wX+9tYw9Q3xB
	3kyPJB9wCfA3A3/6+U1TzZ8Z9LMKHwaXB3Ygrs5tOLZ/BmFfCtnGGSBLazislv5OXX3PQHHZBKvep
	mLTcfIRHa/AvcqWtjluurlFPqReCTEO/d37tywPDJgPHahyAQK7H3xlXjFe4K0uB5Dir3ZkZsBgso
	6pngia94ktb7ks7u6GMlphk8SNtZbs0D/PTjcK3a2lidHnIesY0GlVO2JgnaGTdBNTpEJ1s1V0GNo
	zSXIFPHLqxfRQAVH6tFHKWJDROKjP0uXLSXTbIH4RDUxdXhK6ZhJFM/wFAEP0G956C5xfWHDZp9s3
	D1TGhBkv8KMEVDrAteWA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYwW0-0000000DEX7-0n83;
	Thu, 03 Dec 2026 02:25:44 +0000
Received: from canpmsgout06.his.huawei.com ([113.46.200.221])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYwVs-0000000DEWc-3bnw
	for linux-arm-kernel@lists.infradead.org;
	Thu, 03 Dec 2026 02:25:42 +0000
dkim-signature: v=1; a=rsa-sha256; d=huawei.com; s=dkim;
	c=relaxed/relaxed; q=dns/txt;
	h=From;
	bh=Y0Xh2mcmQ7eQc/ajWGeZsqYcxhrne2IObuPxRo63/ck=;
	b=bTCJJN7rZ+6+61wvF/4HAGvbZfywT/GMAyrR7DMCUCoxYkIFqqTHxl693Eps+NX0oRSN5lKOt
	QWL1S3BoWUoeU3TSpH00WsLK2n7YyC6Pe5u5HV0qpMB3gmvK9rMhw/f1ktT+J13k/ZNVWFenAP/
	ocS5I0Jqxvl1e+D3nDC6VLw=
Received: from mail.maildlp.com (unknown [172.19.162.197])
	by canpmsgout06.his.huawei.com (SkyGuard) with ESMTPS id 4jfz2t5Gm3zRhRZ;
	Thu,  3 Dec 2026 10:24:06 +0800 (CST)
Received: from kwepemk200008.china.huawei.com (unknown [7.202.194.74])
	by mail.maildlp.com (Postfix) with ESMTPS id E66E140579;
	Thu,  3 Dec 2026 10:25:31 +0800 (CST)
Received: from [10.67.110.68] (10.67.110.68) by kwepemk200008.china.huawei.com
 (7.202.194.74) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45; Thu, 3 Dec
 2026 10:25:31 +0800
Message-ID: <6fa0fbe1-5453-4043-a3ae-0e199d2442cf@huawei.com>
Date: Thu, 3 Dec 2026 10:25:30 +0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v3 03/44] arm64: Clarify initial unmasking of DAIF bits
To: Vladimir Murzin <vladimir.murzin@arm.com>,
	<linux-arm-kernel@lists.infradead.org>
CC: <catalin.marinas@arm.com>, <will@kernel.org>, <mark.rutland@arm.com>,
	<lpieralisi@kernel.org>, <liaochang1@huawei.com>,
	<ashok.raj@oss.qualcomm.com>, <maz@kernel.org>, <kas@kernel.org>
References: <20261130155506.118408-1-vladimir.murzin@arm.com>
 <20261130155506.118408-4-vladimir.murzin@arm.com>
From: Jinjie Ruan <ruanjinjie@huawei.com>
In-Reply-To: <20261130155506.118408-4-vladimir.murzin@arm.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: kwepems200002.china.huawei.com (7.221.188.68) To
 kwepemk200008.china.huawei.com (7.202.194.74)
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261202_182539_594795_A1B8C097 
X-CRM114-Status: GOOD (  22.87  )
X-Spam-Score: -2.8 (--)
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



在 2026/11/30 23:54, Vladimir Murzin 写道:
> The exception masking state is built differently for the boot and
> secondary CPUs.
> 
> For the boot CPU, the exception masking state is built step by step:
> 
>  * Start with DAIF masked
> 
>  * Unmask DA in setup_arch()
> 
>  * Later, in smp_prepare_boot_cpu(), once the relevant boot CPU
>    features are discovered, update PMR if pseudo-NMI is supported
> 
>  * Finally, in init_IRQ(), re-synchronize the state, allowing
>    pseudo-NMIs (again, if supported)
> 
> For secondary CPUs:
> 
>  * Start with DAIF masked
> 
>  * secondary_start_kernel() updates PMR if supported and unmasks DAIF
> 
> Both flows use the same local_daif_restore() helper to manipulate the
> exception masking state. However, although there is no functional
> issue, local_daif_restore() behaves differently depending on the
> context in which it is invoked: part of its functionality depends on
> CPU feature discovery. On the boot CPU, the relevant CPU features are
> discovered in smp_prepare_boot_cpu() at the earliest, which means that
> a call to local_daif_restore() prior to that, say in setup_arch(),
> cannot do anything other than update DAIF. Although we end up with the
> desired effect, this can still be confusing.
> 
> Clarify the initial unmasking of DAIF bits by:
> 
>  * Replacing local_daif_restore() with a direct write to DAIF
> 
>  * Updating the accompanying comment to explain that the exception
>    masking state is built step by step for the boot CPU
> 
> Signed-off-by: Vladimir Murzin <vladimir.murzin@arm.com>
> ---
>  arch/arm64/kernel/setup.c | 10 +++++++---
>  1 file changed, 7 insertions(+), 3 deletions(-)
> 
> diff --git a/arch/arm64/kernel/setup.c b/arch/arm64/kernel/setup.c
> index a707deba6ae7..56c40575b39b 100644
> --- a/arch/arm64/kernel/setup.c
> +++ b/arch/arm64/kernel/setup.c
> @@ -308,10 +308,14 @@ void __init __no_sanitize_address setup_arch(char **cmdline_p)
>  	 * threads, and we want to unmask SError as soon as possible after
>  	 * initializing earlycon so that we can report any SErrors immediately.
>  	 *
> -	 * IRQ and FIQ will be unmasked after the root irqchip has been
> -	 * detected and initialized.
> +	 * Note, that exception state can depend on supported CPU features, yet
> +	 * those are discovered later on during primary CPU boot.
> +	 *
> +	 * IRQ and FIQ (and any form of supported NMI) will be unmasked after
> +	 * the root irqchip has been detected and initialized.
>  	 */
> -	local_daif_restore(DAIF_PROCCTX_NOIRQ);
> +	write_sysreg(DAIF_PROCCTX_NOIRQ, daif);
> +	trace_hardirqs_off();

This aligns with our previous discussion. Before detecting features,
pseudo NMI is not enabled by default. This resolves my previous
confusion, so LGTM.

Reviewed-by: Jinjie Ruan <ruanjinjie@huawei.com>

>  
>  	/*
>  	 * TTBR0 is only used for the identity mapping at this stage. Make it


