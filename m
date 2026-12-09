Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9D6D3606A335
	for <linux-arm-kernel@archiver.kernel.org>; Wed,  9 Dec 2026 13:20:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=CTQ9ERyC;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=N/0kYucy
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=6jPMmG3RCQ5XP+74VWlEpX+tuaG67C5qk0qDVIlTfYE=; b=CTQ9ERyC4khHWs
	VWFmf+NXN4Oua6tNoTDvHHiX/a2M3KeuprzT3j/AgoUcdrDtfA2H6NsHW9nS/S/4HchR3sYalp+vN
	hZ7+Hq5fOqZxrSJdEckkYXKR0Hwgr014eCI8uFneBKCsLqQKZEjDC9RIYzj6bo/7Kq3aL/3AZ70yA
	T6U0kIY7657eLL5I6njixZeV6rgG2TWZnK78UCxntQiFoJKzeQp0Sw9XMCSFt7SyZo8mdOFrLXQa4
	GE7xyG8MkKv3MUn5VV1iQ6FJ8+w83rBTYQOjl03luS10LhuyB5BZtMlkPBLBvMetb2oAXV1PVgFQ4
	00/0m6naMKKiqcf4i/eQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbHaO-0000000C6Hg-1QK8;
	Wed, 09 Dec 2026 13:19:56 +0000
Received: from foss.arm.com ([217.140.110.172])
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbHaK-0000000C6HD-2IT3
	for linux-arm-kernel@lists.infradead.org;
	Wed, 09 Dec 2026 13:19:54 +0000
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 2C86E1476;
	Wed,  9 Dec 2026 05:19:48 -0800 (PST)
Received: from [10.211.55.3] (unknown [10.57.80.61])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id 514E43F632;
	Wed,  9 Dec 2026 05:19:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1796822390; bh=J1MH+hQhCNM5s8vF1QgKH9dTbBsZg6Rb2Dm4baJ8XBs=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:From;
	b=N/0kYucy1PjEBGZoN5sSTzlWke9Uteqmm8veZ59sK1Mm1o7ZHdxzIpvZ73d+vjL/H
	 WFh+YKDZZ1/Un8AttmRM4BvcAoxVqb92klFBbigCKsDpNSTZl3KX66pw4cXMhGith9
	 vBS87GFy76lDPsdValxGpH3lNdxzY9ovtbueYnrk=
Message-ID: <3f773a40-6915-4868-97a0-eeb47feaa86b@arm.com>
Date: Wed, 9 Dec 2026 13:19:47 +0000
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Thunderbird Daily
Subject: Re: [PATCH v2] arm_mpam: make the mon_sel_lock guard return -EIO
To: Ping Li <leeonion.muyu@gmail.com>, james.morse@arm.com
Cc: reinette.chatre@intel.com, fenghuay@nvidia.com,
 linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org
References: <20261209124943.2539948-1-leeonion.muyu@gmail.com>
Content-Language: en-US
From: Ben Horgan <ben.horgan@arm.com>
In-Reply-To: <20261209124943.2539948-1-leeonion.muyu@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261209_051953_075820_89933221 
X-CRM114-Status: GOOD (  17.54  )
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
X-Spam-Status: No, score=-18.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Ping,

On 09/12/2026 12:49, Ping Li wrote:
> The mon_sel_lock guard class reports -EBUSY when the lock cannot be taken,
> but every other failure path of mpam_mon_sel_lock() returns -EIO.
> 
> Encode the error with ERR_PTR(-EIO) in the guard class, so that
> ACQUIRE_ERR() reports -EIO as well. The cleanup must not unlock an error
> pointer, so it now uses IS_ERR_OR_NULL().
> 
> Suggested-by: Ben Horgan <ben.horgan@arm.com>
> Suggested-by: Reinette Chatre <reinette.chatre@intel.com>

You don't need a Suggested-by tag just for Reinette's review comment.

> Signed-off-by: Ping Li <leeonion.muyu@gmail.com>

Reviewed-by: Ben Horgan <ben.horgan@arm.com>

Thanks for fixing up my mess.

Ben

> ---
> 
> Changes in v2:
> - Use !IS_ERR_OR_NULL() in the cleanup condition (suggested by Reinette
>   Chatre).
> - Drop the Fixes tag and the resctrl user-visible effect from the commit
>   message: the ACQUIRE() sites do not return to resctrl, so this is an
>   internal consistency change.
>  drivers/resctrl/mpam_internal.h | 4 ++--
>  1 file changed, 2 insertions(+), 2 deletions(-)
> 
> diff --git a/drivers/resctrl/mpam_internal.h b/drivers/resctrl/mpam_internal.h
> index 1f86cc158100..b31a5b26e483 100644
> --- a/drivers/resctrl/mpam_internal.h
> +++ b/drivers/resctrl/mpam_internal.h
> @@ -204,8 +204,8 @@ static inline int mpam_mon_sel_lock_init(struct device *dev,
>  }
>  
>  DEFINE_CLASS(mon_sel_lock, struct mpam_msc *,
> -	     if (_T) mpam_mon_sel_unlock(_T),
> -	     mpam_mon_sel_lock(msc) ? msc : NULL, struct mpam_msc *msc);
> +	     if (!IS_ERR_OR_NULL(_T)) mpam_mon_sel_unlock(_T),
> +	     mpam_mon_sel_lock(msc) ? msc : ERR_PTR(-EIO), struct mpam_msc *msc);
>  DEFINE_CLASS_IS_COND_GUARD(mon_sel_lock);
>  
>  /* Bits for mpam features bitmaps */
> 
> base-commit: 292ac9b693fa0ccb541abb54c60a8507507ce364


