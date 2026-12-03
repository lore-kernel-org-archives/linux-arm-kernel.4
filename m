Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BDA60606A32D
	for <linux-arm-kernel@archiver.kernel.org>; Thu,  3 Dec 2026 02:11:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=PdTWDaTu;
	dkim=pass (1024-bit key, unprotected) header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=AdiEG7J2
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:CC:To:Subject:MIME-Version:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=KGgb1PmrsIYBE2iaOHorfAw2pCkFVtARzgQA09GPICI=; b=PdTWDaTumzviVe
	j/AcQbz3WGptJHMGzg3D/8YhgqiKnjiA9U7ELM67loD36BxSSXVgxxN5MgLvtSFX4p0e/cix3fQ5O
	MRQXs6NRObNW+wpxeTovBGu9MIU7gL/8aJ2QRv3QMsZLKQt4dLtuxZ62SscFN8mFGKV7b7A8zP1wI
	wcieT/dI/3OvLHADb4C8MF4P9BL5EO5ygDS04+21jcIVHlepk8Hv62CZrWzfZ/aB4Xm35mGgcVTsu
	OueSZzfXUy4WOaM+LFmffG4PU6oBFpc/FPnp99ijenYA714WwCblD5p42xPuJ8yPCynNOBUdqk8cx
	/CnLORuEjXXIdC1oSidg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYwIC-0000000DCHU-3fuU;
	Thu, 03 Dec 2026 02:11:28 +0000
Received: from canpmsgout10.his.huawei.com ([113.46.200.225])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYwI8-0000000DCGm-1MBv
	for linux-arm-kernel@lists.infradead.org;
	Thu, 03 Dec 2026 02:11:27 +0000
dkim-signature: v=1; a=rsa-sha256; d=huawei.com; s=dkim;
	c=relaxed/relaxed; q=dns/txt;
	h=From;
	bh=KGgb1PmrsIYBE2iaOHorfAw2pCkFVtARzgQA09GPICI=;
	b=AdiEG7J2pdFmehdYo+b8rj9bQAdKSX5pZe12p2Mj74Iqg/5lDM4mA4rCi6NAwvVlHGPNtrNtn
	jYy78UiqfK1EfS+DM7MMW5FbUh4atfsVOvDw78L7NTvPqrr9qQdo9nhehoL6y0pAOT7S9AEBkR9
	z81Xvw9MeJ12TkaHTbq8WH0=
Received: from mail.maildlp.com (unknown [172.19.163.200])
	by canpmsgout10.his.huawei.com (SkyGuard) with ESMTPS id 4jfykV54Fnz1K9X1;
	Thu,  3 Dec 2026 10:09:54 +0800 (CST)
Received: from kwepemk200008.china.huawei.com (unknown [7.202.194.74])
	by mail.maildlp.com (Postfix) with ESMTPS id B8D1240563;
	Thu,  3 Dec 2026 10:11:18 +0800 (CST)
Received: from [10.67.110.68] (10.67.110.68) by kwepemk200008.china.huawei.com
 (7.202.194.74) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45; Thu, 3 Dec
 2026 10:11:18 +0800
Message-ID: <14bd7b26-9620-4378-b1db-cbcf59ecf509@huawei.com>
Date: Thu, 3 Dec 2026 10:11:17 +0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v3 01/44] efi/runtime-wrappers: Restore IRQ flags before
 proceeding with prints
To: Vladimir Murzin <vladimir.murzin@arm.com>,
	<linux-arm-kernel@lists.infradead.org>
CC: <catalin.marinas@arm.com>, <will@kernel.org>, <mark.rutland@arm.com>,
	<lpieralisi@kernel.org>, <liaochang1@huawei.com>,
	<ashok.raj@oss.qualcomm.com>, <maz@kernel.org>, <kas@kernel.org>
References: <20261130155506.118408-1-vladimir.murzin@arm.com>
 <20261130155506.118408-2-vladimir.murzin@arm.com>
From: Jinjie Ruan <ruanjinjie@huawei.com>
In-Reply-To: <20261130155506.118408-2-vladimir.murzin@arm.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: kwepems100002.china.huawei.com (7.221.188.206) To
 kwepemk200008.china.huawei.com (7.202.194.74)
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261202_181125_372543_FD2BA6FF 
X-CRM114-Status: GOOD (  12.98  )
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
> Sashiko reported that in case live IRQ flags do not match expected one
> after EFI runtime call we proceed with prints before restoring IRQ
> flags. That creates window where prints executed with unexpected IRQ
> state. Instead, switch the order of operations: first restore IRQ
> flags to know good value and only then proceed with prints.
> 
> Signed-off-by: Vladimir Murzin <vladimir.murzin@arm.com>

Maybe a Fixes and cc stable tag are needed, otherwise LGTM.

Reviewed-by: Jinjie Ruan <ruanjinjie@huawei.com>

> ---
>  drivers/firmware/efi/runtime-wrappers.c | 9 ++++++---
>  1 file changed, 6 insertions(+), 3 deletions(-)
> 
> diff --git a/drivers/firmware/efi/runtime-wrappers.c b/drivers/firmware/efi/runtime-wrappers.c
> index eea4f32e6474..20d63d028922 100644
> --- a/drivers/firmware/efi/runtime-wrappers.c
> +++ b/drivers/firmware/efi/runtime-wrappers.c
> @@ -165,14 +165,17 @@ void efi_call_virt_check_flags(unsigned long flags, const void *caller)
>  
>  	cur_flags = efi_call_virt_save_flags();
>  
> -	mismatch = flags ^ cur_flags;
> -	if (!WARN_ON_ONCE(mismatch & ARCH_EFI_IRQ_FLAGS_MASK))
> +	mismatch = (flags ^ cur_flags) & ARCH_EFI_IRQ_FLAGS_MASK;
> +
> +	if (!mismatch)
>  		return;
>  
> +	arch_efi_restore_flags(flags);
> +
> +	WARN_ON_ONCE(1);
>  	add_taint(TAINT_FIRMWARE_WORKAROUND, LOCKDEP_NOW_UNRELIABLE);
>  	pr_err_ratelimited(FW_BUG "IRQ flags corrupted (0x%08lx=>0x%08lx) by EFI call from %pS\n",
>  			   flags, cur_flags, caller ?: __builtin_return_address(0));
> -	arch_efi_restore_flags(flags);
>  }
>  
>  /*


