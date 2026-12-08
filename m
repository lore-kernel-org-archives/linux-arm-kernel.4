Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F2145606A32F
	for <linux-arm-kernel@archiver.kernel.org>; Tue,  8 Dec 2026 19:50:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=k0tFFiAp;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=IpV1hwlE
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=3GowKUhbTCB65+Ge0slowmOKx7kaONCDyb5SqPFmViE=; b=k0tFFiApBP42Zq
	qIVMsD4NKGC+moYPXb52W0fbK6L0kO7Aw21qTmRJcloF4HpsldjNd4Ig8fU+XlaURdwJdvwq6RthN
	QPkAp19Q+t3jdwF0KImXrUcEVxaopAl6/I1wt4UWLzrxdJj04saqyNqRHIbGAdg/v3WH/uuV3QRY1
	4nD64B52P8xn6Pr2kwjD+DcuyY7JKeN/V52TWNSp1B1VhVZ+jL3pcCgYheHCnIX9M1/g3pIRnJ/QU
	GgoC1/CHmxdX3UrLayvZLDz2imC3htKU1mpd+dY5PIt6lu17msqn0Er8kJvbexkZE3KW3nHs6yedJ
	e4NycIsfeCZDK3ywQJSg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xb1Cx-0000000AC1e-39A4;
	Tue, 08 Dec 2026 19:50:44 +0000
Received: from foss.arm.com ([217.140.110.172])
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xb1Cl-0000000AC02-3G8Q
	for linux-arm-kernel@lists.infradead.org;
	Tue, 08 Dec 2026 19:50:33 +0000
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 77FFD1477;
	Tue,  8 Dec 2026 11:50:23 -0800 (PST)
Received: from [10.211.55.3] (unknown [10.57.91.218])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id 0F7513F632;
	Tue,  8 Dec 2026 11:50:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1796759426; bh=TUuvcOtGXp+kIo936VTMZF7qSLqlQf3EPqHlNf4WAXQ=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:From;
	b=IpV1hwlEshN7M28AW9bOkNbaz11g7Mm6gPaQ7me+xn0iN9XcuUBBsAwqz+WCiQa1Q
	 q27HtRBoqOl91ViaTWzImvnkCa8bGySieAzN7p6v9+wow3yZCBtekkU3WCcMdx+Ayt
	 Fi7PwppKZVZIJiBBjglhoyv2QPXkPn+2al5h/QKc=
Message-ID: <6b2bbbbc-2421-44a9-8dec-e47e04ad40f2@arm.com>
Date: Tue, 8 Dec 2026 19:50:12 +0000
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Thunderbird Daily
Subject: Re: [PATCH 09/10] arm_mpam: make the mon_sel_lock guard return -EIO
To: will@kernel.org
Cc: james.morse@arm.com, reinette.chatre@intel.com, fenghuay@nvidia.com,
 tan.shaopeng@jp.fujitsu.com, jic23@kernel.org, gshan@redhat.com,
 andre.przywara@arm.com, srivathsa.rao@oss.qualcomm.com,
 catalin.marinas@arm.com, linux-arm-kernel@lists.infradead.org,
 Ping Li <leeonion.muyu@gmail.com>
References: <20261208163130.1840164-1-ben.horgan@arm.com>
 <20261208163130.1840164-10-ben.horgan@arm.com>
Content-Language: en-US
From: Ben Horgan <ben.horgan@arm.com>
In-Reply-To: <20261208163130.1840164-10-ben.horgan@arm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261208_115032_088709_B4880628 
X-CRM114-Status: GOOD (  20.20  )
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
X-Spam-Status: No, score=-17.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Will,

On 08/12/2026 16:31, Ben Horgan wrote:
> From: Ping Li <leeonion.muyu@gmail.com>
> 
> The mon_sel_lock guard class reports -EBUSY when the lock cannot be taken,
> but every other failure path of mpam_mon_sel_lock() returns -EIO. If a
> monitor read returns an error that rdtgroup_mondata_show() doesn't know
> about then it treats the same as success. When -EBUSY is reported then
> a count of 0 is passed to the user rather without any error notice or other
> indication of failure.
> 
> Encode the error with ERR_PTR(-EIO) in the guard class, so that
> ACQUIRE_ERR() reports -EIO as well. It is not expected that the lock will
> fail to be taken but this aids in consistency and robustness.
> 
> Suggested-by: Ben Horgan <ben.horgan@arm.com>
> Signed-off-by: Ping Li <leeonion.muyu@gmail.com>
> Fixes: 0db1715e4c9c ("arm_mpam: propagate MSC access errors for hw_probe functions")
> [Horgan: Update commit message to mention resctrl effect. Add fixes tag]
> Link: https://patch.msgid.link/20261022062335.758832-1-leeonion.muyu@gmail.com

If it's not too late please could you drop this patch. Reinette has raised a valid concern
about which error code should be used. Although, this just makes the error code consistent and the error should never
happen it makes sense to only make the fix once.

Sorry about this,

Ben

> Signed-off-by: Ben Horgan <ben.horgan@arm.com>
> ---
>  drivers/resctrl/mpam_internal.h | 4 ++--
>  1 file changed, 2 insertions(+), 2 deletions(-)
> 
> diff --git a/drivers/resctrl/mpam_internal.h b/drivers/resctrl/mpam_internal.h
> index 1f86cc158100..2f6dfb9d3906 100644
> --- a/drivers/resctrl/mpam_internal.h
> +++ b/drivers/resctrl/mpam_internal.h
> @@ -204,8 +204,8 @@ static inline int mpam_mon_sel_lock_init(struct device *dev,
>  }
>  
>  DEFINE_CLASS(mon_sel_lock, struct mpam_msc *,
> -	     if (_T) mpam_mon_sel_unlock(_T),
> -	     mpam_mon_sel_lock(msc) ? msc : NULL, struct mpam_msc *msc);
> +	     if (_T && !IS_ERR(_T)) mpam_mon_sel_unlock(_T),
> +	     mpam_mon_sel_lock(msc) ? msc : ERR_PTR(-EIO), struct mpam_msc *msc);
>  DEFINE_CLASS_IS_COND_GUARD(mon_sel_lock);
>  
>  /* Bits for mpam features bitmaps */


