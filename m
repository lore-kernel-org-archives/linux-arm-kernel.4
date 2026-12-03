Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C8060606A339
	for <linux-arm-kernel@archiver.kernel.org>; Thu,  3 Dec 2026 16:15:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Cp1wh5zf;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=vV918MRb
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=DRpDHX+syiTyUsrwkxwjahYMQ9/L34uTQ94Iapd+ZT8=; b=Cp1wh5zfKlNORi
	mrLZsi1uLMasfBZYqO9gvmKOT16rDvbDOkUkYyXWxqvWF7tqd+B/rxeWyhMJyJQc6a8sTSsdWldV7
	dnSnIo+FsuCEVUk+L82nM/Uf28h/jleVP+8d760Y6RXQRNEBDlKLprZ0o4D+ufGwQsaqz71te3ddt
	QkkIzxFxRi9tzOewIS8ADcqDj/HqK6XMwMGmXWp1YM6eFWm9Su34mpavVUsNmXHUCuD1vxA9/SFdx
	wLbblUTjnPvmI3CNCZZlxoAfVLSookYfK+Wkpe0RwLnKDmWY68Ger3gLNBrbTf1j9t1YOPGQRcx2C
	mUBGkRXUKZSXi7OlQL3Q==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZ9T3-0000000FFSQ-3tER;
	Thu, 03 Dec 2026 16:15:34 +0000
Received: from foss.arm.com ([217.140.110.172])
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZ9T0-0000000FFQt-3s0E
	for linux-arm-kernel@lists.infradead.org;
	Thu, 03 Dec 2026 16:15:32 +0000
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id B8B011477;
	Thu,  3 Dec 2026 08:15:26 -0800 (PST)
Received: from [10.211.55.3] (unknown [10.57.91.231])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id 8ED793F86F;
	Thu,  3 Dec 2026 08:15:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1796314529; bh=Amm8LnsSWZdj04Y4oySh4HNSd7UgJu6dijno1yBcU64=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:From;
	b=vV918MRbXQ2pEPpSprGdG4hUPMd16O2uB0JhyoxPZzO6cJs0eSul4YWm3tBzcLtaQ
	 1LgeTswmBMvLcRiHdMdJLtud24bFoz4JhqIkHvdAut+5ey0rsBUlvpoC/ce/4REXHW
	 ins5dQIWo79PP42t7egEdJI0RYJhEtNL2g5AViQQ=
Message-ID: <c02a5743-281e-4581-8acb-6f0071fe4959@arm.com>
Date: Thu, 3 Dec 2026 16:15:25 +0000
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Thunderbird Daily
Subject: Re: [PATCH] arm_mpam: Free error_dev_id when destroying an MSC
To: Ping Li <leeonion.muyu@gmail.com>, james.morse@arm.com
Cc: linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
 reinette.chatre@intel.com, fenghuay@nvidia.com
References: <20261027111914.850854-1-leeonion.muyu@gmail.com>
Content-Language: en-US
From: Ben Horgan <ben.horgan@arm.com>
In-Reply-To: <20261027111914.850854-1-leeonion.muyu@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261203_081531_107564_B4DDE0E5 
X-CRM114-Status: GOOD (  13.53  )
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
X-Spam-Status: No, score=-17.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Ping,

On 27/10/2026 11:19, Ping Li wrote:
> error_dev_id is allocated with alloc_percpu() when the MSC has a
> per-CPU error interrupt, but is never freed. free_percpu_irq() only
> releases the irqaction, not the percpu allocation. The msc structure
> itself is devm managed, so the leak survives its devm_kfree().
> 
> free_percpu() accepts NULL, so MSCs without a PPI error interrupt
> are unaffected.
> 
> Signed-off-by: Ping Li <leeonion.muyu@gmail.com>
> ---
>  drivers/resctrl/mpam_devices.c | 1 +
>  1 file changed, 1 insertion(+)
> 
> diff --git a/drivers/resctrl/mpam_devices.c b/drivers/resctrl/mpam_devices.c
> index 48adc49b833c..bff0b5da0fe6 100644
> --- a/drivers/resctrl/mpam_devices.c
> +++ b/drivers/resctrl/mpam_devices.c
> @@ -2423,6 +2423,7 @@ static void mpam_msc_destroy(struct mpam_msc *msc)
>  	list_del_rcu(&msc->all_msc_list);
>  	synchronize_srcu(&mpam_srcu);
>  	mpam_pcc_chan_put(msc->pcc_chan);
> +	free_percpu(msc->error_dev_id);

With this the msc->error_dev_id is still leaked if the probe fails. As such, I'm planning on taking
https://lore.kernel.org/linux-arm-kernel/20261124135843.2276437-1-liguangshuo@mail.sdu.edu.cn/ instead of this patch
even though you did post first.

Thanks,

Ben

>  	platform_set_drvdata(pdev, NULL);
>  
>  	add_to_garbage(msc);


