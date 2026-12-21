Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 65A57606A33E
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 21 Dec 2026 08:35:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=ptN/qo1Z;
	dkim=pass (1024-bit key, unprotected) header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=UazmKDha
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:CC:To:Subject:MIME-Version:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=Ktc+atSN7Jq+FFXWmw9xSezi9nuYVuRb8bOng+JaSNU=; b=ptN/qo1ZnL1n3+
	uZL8NzmhQbMWgGlYew+G+zqo6RvamOSDJYiTkMx3D2m8eEPyHR9Qzy69Ai1lL+1oxhZ1yI1L+hzhv
	AG3PM3HWnIuy6+3ALkL/5PjjiuaAnRK9fK4JL/aX5pJjNqfRmm9qd2PNxkYfOEA1eLqyCti5ctlBr
	1KPk4T31O3YXOX1mkLc6R4UTggQi6jW3KFfVblai5yVXIX7b9yFhurY61WmLrJK6Lm5MhvmLAzqff
	J0DD8BNm+8sFUp4N8YIfmLLp5++Wksg+YcvGZ99/o0SSoOROW2lyMzzpPuT2RFpih0rBa9peN6/LW
	gOty/zoFvMZbAo/WdnhA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfYrh-00000007UGj-2RaD;
	Mon, 21 Dec 2026 08:35:29 +0000
Received: from canpmsgout12.his.huawei.com ([113.46.200.227])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfYrV-00000007Tz5-2K66
	for linux-arm-kernel@lists.infradead.org;
	Mon, 21 Dec 2026 08:35:23 +0000
dkim-signature: v=1; a=rsa-sha256; d=huawei.com; s=dkim;
	c=relaxed/relaxed; q=dns/txt;
	h=From;
	bh=Ktc+atSN7Jq+FFXWmw9xSezi9nuYVuRb8bOng+JaSNU=;
	b=UazmKDhaBmDI090Qg3AsDKpLJ+508bqpCb0ANKwxqhOPmp7XEUu+5EzrNPhZ0tAnUTS2dKTKi
	a6+wP07SzAFW9zPcXu6rSbH3OEm7wEVMscE3PcNWfFP6AESIEj05eXtmvu864bchqTR4WAQSKro
	2BmC2qa5q0Y/3NYPpYejHiw=
Received: from mail.maildlp.com (unknown [172.19.162.92])
	by canpmsgout12.his.huawei.com (SkyGuard) with ESMTPS id 4jtBNp3TQmznTXJ;
	Mon, 21 Dec 2026 16:33:30 +0800 (CST)
Received: from kwepemk200008.china.huawei.com (unknown [7.202.194.74])
	by mail.maildlp.com (Postfix) with ESMTPS id 5CC194058F;
	Mon, 21 Dec 2026 16:35:07 +0800 (CST)
Received: from [10.67.110.68] (10.67.110.68) by kwepemk200008.china.huawei.com
 (7.202.194.74) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Mon, 21 Dec
 2026 16:35:06 +0800
Message-ID: <24679be7-48a1-497b-a32c-57f0233b93cc@huawei.com>
Date: Mon, 21 Dec 2026 16:35:06 +0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v3 18/44] arm64: cpufeature: Remove
 system_has_prio_mask_debugging()
To: Vladimir Murzin <vladimir.murzin@arm.com>,
	<linux-arm-kernel@lists.infradead.org>
CC: <catalin.marinas@arm.com>, <will@kernel.org>, <mark.rutland@arm.com>,
	<lpieralisi@kernel.org>, <liaochang1@huawei.com>,
	<ashok.raj@oss.qualcomm.com>, <maz@kernel.org>, <kas@kernel.org>
References: <20261130155506.118408-1-vladimir.murzin@arm.com>
 <20261130155506.118408-19-vladimir.murzin@arm.com>
From: Jinjie Ruan <ruanjinjie@huawei.com>
In-Reply-To: <20261130155506.118408-19-vladimir.murzin@arm.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: kwepems500001.china.huawei.com (7.221.188.70) To
 kwepemk200008.china.huawei.com (7.202.194.74)
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261221_003520_748219_AFBBBCFA 
X-CRM114-Status: GOOD (  10.48  )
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
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Could 16~20 merged into one patch?

These patch functions are designed to remove the old pseudo NMI or
irqflag infrastructure and utilize the new irq flag debug infrastructure.

Thanks,
Jinjie

在 2026/11/30 23:54, Vladimir Murzin 写道:
> Users of system_has_prio_mask_debugging() have gone, so remove it.
> 
> Signed-off-by: Vladimir Murzin <vladimir.murzin@arm.com>
> Reviewed-by: Jinjie Ruan <ruanjinjie@huawei.com>
> Tested-by: Jinjie Ruan <ruanjinjie@huawei.com>
> ---
>  arch/arm64/include/asm/cpufeature.h | 6 ------
>  1 file changed, 6 deletions(-)
> 
> diff --git a/arch/arm64/include/asm/cpufeature.h b/arch/arm64/include/asm/cpufeature.h
> index 7d7b8eb7f72f..1b31b816d3ce 100644
> --- a/arch/arm64/include/asm/cpufeature.h
> +++ b/arch/arm64/include/asm/cpufeature.h
> @@ -845,12 +845,6 @@ static inline bool system_supports_mte(void)
>  	return alternative_has_cap_unlikely(ARM64_MTE);
>  }
>  
> -static inline bool system_has_prio_mask_debugging(void)
> -{
> -	return IS_ENABLED(CONFIG_ARM64_DEBUG_PRIORITY_MASKING) &&
> -	       system_uses_irq_prio_masking();
> -}
> -
>  static inline bool system_supports_bti(void)
>  {
>  	return cpus_have_final_cap(ARM64_BTI);


