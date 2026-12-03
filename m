Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 832FB606A32F
	for <linux-arm-kernel@archiver.kernel.org>; Thu,  3 Dec 2026 09:57:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Xms7H7i5;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=iIUgLZ6i
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:References:Cc:To:From:Subject:MIME-Version:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=KN5CDH8MJX6qAH9Qzc2C5/wha2v7IvNVTL+G0zVj7Ic=; b=Xms7H7i5fO7u0W
	/2v6cuGFmdiqYGvrkog+tVXGrHldITTInAxG1xXckIohuvcHMmx9O/AGjTYAmprZxw+bxEYMAL2VY
	Je9VnOTpNfn37s8RYCyCKnbFyd1VPf9jgDhio3H5ftnYw639Ud5tRmilgdYYDxvUPfI0b2jvJhIq+
	HSV3mNKijoYTn5ymkobMXRk+6qDDqht0XVmjLKmCKMHp1+qaJr7X8gT1U78KxtTG+eexgyL0gsE2/
	cqItc7lr+w+dapdajn+Wk0cyR2+IqJWWo5cvhcBsWwfd8tw97o2/tMEoNzSjPb0459FI0rfyDUY5o
	ZiAXt9/Q8u+9HznP5sBQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZ3Yq-0000000E52n-2bPt;
	Thu, 03 Dec 2026 09:57:08 +0000
Received: from foss.arm.com ([217.140.110.172])
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZ3Ym-0000000E51q-3p2c
	for linux-arm-kernel@lists.infradead.org;
	Thu, 03 Dec 2026 09:57:07 +0000
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 2C8D71516;
	Thu,  3 Dec 2026 01:56:59 -0800 (PST)
Received: from [10.0.154.42] (e121487-lin.cambridge.arm.com [10.0.154.42])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id AE0163F7D8;
	Thu,  3 Dec 2026 01:56:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1796291821; bh=tpLKZC8gAU1R5pzR6f10W45d5wCPXpnA1PfqGV84JYs=;
	h=Date:Subject:From:To:Cc:References:In-Reply-To:From;
	b=iIUgLZ6i9g8qadSHWzxvr04KIz6y9/1JJoIak5bYBGyVhLY5+fyXFkyurxiBMrUIO
	 zBfxrEOsA2s3Sj71BkNL2UPGf2e5Yl5K7FwwaK0zMaP+dzhYpprZXNLVBV7jY8GYCW
	 xpMu9tTWmuwdqohnVIO5H6vrBkzFRGyyfgKY/I8g=
Message-ID: <9cf6d8e9-b757-41b1-9fc6-894daf158a6a@arm.com>
Date: Thu, 3 Dec 2026 09:56:53 +0000
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v3 38/44] irqchip/gic-v3: Rename nmi to pseudo_nmi
From: Vladimir Murzin <vladimir.murzin@arm.com>
To: linux-arm-kernel@lists.infradead.org
Cc: catalin.marinas@arm.com, will@kernel.org, mark.rutland@arm.com,
 lpieralisi@kernel.org, ruanjinjie@huawei.com, liaochang1@huawei.com,
 ashok.raj@oss.qualcomm.com, maz@kernel.org, kas@kernel.org
References: <20261130155506.118408-1-vladimir.murzin@arm.com>
 <20261130155506.118408-39-vladimir.murzin@arm.com>
Content-Language: en-GB
In-Reply-To: <20261130155506.118408-39-vladimir.murzin@arm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261203_015704_998161_2068CECD 
X-CRM114-Status: UNSURE (   7.94  )
X-CRM114-Notice: Please train this message.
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
X-Spam-Status: No, score=-12.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1 autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 11/30/26 15:55, Vladimir Murzin wrote:
> From: Lorenzo Pieralisi <lpieralisi@kernel.org>
> 
> Currently, the terms "NMI" and "pseudo-NMI" are used
> interchangeably. That creates confusion with upcoming FEAT_GICv3_NMI
> support. Rename helper functions and variables related to pseudo-NMI
> to make the code paths clearer and more explicit.
> 
> Signed-off-by: Lorenzo Pieralisi <lpieralisi@kernel.org>
> Signed-off-by: Mark Brown <broonie@kernel.org>
> Signed-off-by: Ada Couprie Diaz <ada.coupriediaz@arm.com>
> Signed-off-by: Vladimir Murzin <vladimir.murzin@arm.com>
> Reviewed-by: Jinjie Ruan <ruanjinjie@huawei.com>
> Tested-by: Jinjie Ruan <ruanjinjie@huawei.com>
> ---
FYI, sent as independent patch [1]

[1] https://lore.kernel.org/linux-arm-kernel/20261203095224.110598-1-vladimir.murzin@arm.com/ 

Cheers
Vladimir

