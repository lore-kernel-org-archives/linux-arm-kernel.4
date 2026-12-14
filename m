Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EEFDE606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 14 Dec 2026 15:32:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=f3/xtRG2;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=fXZ+JuzU
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=Ccl6O302Gf7Wxu6CszMK2g/1p93YQ2pJOpcSfXAMwsU=; b=f3/xtRG24ekRGenfinKN6NXNy5
	AvDaYzmWpxOz+H6/Q711wc0dmrSiqT9pSB4bcbIGAGXMv6UmJZruqXSeBkl4phjMjFuPtvXGXUDEA
	xSZZZv1ST2Y4uRNCGvvByfhtDNMNdr1b/uBxg9QXAKouL/KCgax5RbvvFGxLyvFRbz+2UdiEPa75i
	IFaQfxgOfKVfmn/lFHmZpYbrpgoonORDyKp7f1anY9VU9XIYZUoUgNVAxoBRbQWmgRTXBr69qGxrZ
	b+8mjnMtKwVJGGkld65iuTw6d4eZ2YIwvNYvuOAPpYMTrHD750CUO9LCRSlKPAgi/E9r7HImnfTaj
	snnGacFg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd828-000000084B9-3g8C;
	Mon, 14 Dec 2026 15:32:12 +0000
Received: from mail-wm1-x331.google.com ([2a00:1450:4864:20::331])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd826-000000084AZ-0WCp
	for linux-arm-kernel@lists.infradead.org;
	Mon, 14 Dec 2026 15:32:11 +0000
Received: by mail-wm1-x331.google.com with SMTP id 5b1f17b1804b1-4bd7ee932ffso39285e9.0
        for <linux-arm-kernel@lists.infradead.org>; Mon, 14 Dec 2026 07:32:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797262327; x=1797867127; darn=lists.infradead.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Ccl6O302Gf7Wxu6CszMK2g/1p93YQ2pJOpcSfXAMwsU=;
        b=fXZ+JuzUQDrZCMIpBPJuUdHGkePTT4NaEG7V72XHFzZkXcBMK+1dFVPbW4EfEVhyjE
         idK0kGWrwB1hxMqtnr9yJsKMLSuUSWuUbyRPmbgMhGMONYin8gkMmyCrmBVbzoxDtJbT
         h4m8VJ0gW4Ee9CyatH6qOKjDaDfInaVe7xnyB0+2S/tPrhNPqB7wsxdJ4Qmk3629/xES
         o6Bpca8P1n31zaehGC8hGSYy4RagWpvgZhSDBtCrZhwCj6X8mGzH7v5bO3AjIgMxyyyN
         WjJZ7qC8DyWR4EGQhwpH9szTQVIrjlzN+D+IlnUnCowUrvKFgVG8I2wC169vyhush+YD
         uXbQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797262327; x=1797867127;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Ccl6O302Gf7Wxu6CszMK2g/1p93YQ2pJOpcSfXAMwsU=;
        b=izS6rufGsUqAI2rnOUdYFVr1jIAWMF48VG2beRJfseAZS0uC7Xh6NzeGpk20UazXvx
         tXFTFDw7VRAzbVEntN59qBvAmtmOWGFyl3XN9Ylw/Grml1Z96BbfEEL4JEBulX6CyhQ8
         UVKb83GFxtPVVCTKbbtmoRIc5vR4ZQsEbV7NCOhBLC3IHK/dp6ZijlBlLlLU2Uf4KM3o
         aK9RqTrCBVUc5wD5r1zTXjbXKn30VF29c72GAzbwJdiOkosRzsAP/ohAhgx9NPTcwl80
         s4Kw/s+gVuu1W8m7QnD6vTOt50NXXc4moFZzIo/SgTco1iBnqMI1ehmTR/BPU6elh7NQ
         qEOQ==
X-Forwarded-Encrypted: i=1; AL+hErGDivkTryx0eNDw0SGxQq8hutcjhu0FpN3KrogckJl08uXrgUanWzGKa69ZffChJkif7MvCNtgVJcj8TR8X1zW7@lists.infradead.org
X-Gm-Message-State: APuU4Z9Xzg65RVS8m2pte5UDtrU9e7ZmCXuxTynhBbG2kDCcxdGdqrmK
	R+o4ZgUrCe3p9/nGowrUOA3QIUQJTxNWQOzpke6l/Xr4hHgOPbEQzcTJ6tvmASVHJg==
X-Gm-Gg: AZFdTZceqcfvupxXCEkOZWeUzuxeB7dHBgdyZ3npeYOV04ngbOSQ5YGzmudtlrufKDj
	+uTOn9mjPDy1yWxyVTxs+fwtbqitoKd1dlLDmLtaDOefSVGzhRPWJNfXP0TWFXXswfPIGDqsqdL
	x4MYxGIdqRzc9SPBzhNk2bHJOw/0U5fGoleyHTOiPIh6zyHVXzaU05FEhD1zwUxNkDrDGds1Vwg
	n2W6paFp/tOiSfP0y/G0E8x+39gxO2UywT8d7v+5cUW5m8Rd+yFjbOM8lrpi0cOptWWW1xzr+eV
	nz3Cojhzdfw7dSTyxh++Atk96WlSian5yvpTDn+vZHAALS2fSenEhRcOZ3yMMu9jyxY/MzrgVOl
	FYI1KAoGWtb0RpH/Y3KFxCkL8TH4N8uyIz/XfEflRI/6f3Kmvsv8pus1DUEULAjlSdfUkUQ7VzL
	4gsG7ZeRCIkJ1x9YH+iv6FNcswqBy+g91bF3RTXSdwwe6xBqFMEOwOKCXkVB+lJHYzbGH0K7XOd
	qVEttoyv0Str7az3w4nmNlact5qnQ3TE/DXYaVHe84UX2kIifyfO0FOxEsVRsiekXJVDDEaNlTA
	IWkMQDiSkU5XoC5fVApY1p7POXs3LmlQccFGUe0mD/q+1MhERT52imBsfFtaqbr0VIwmIIoYXmi
	OSckH7HZ5tyCgS/3h
X-Received: by 2002:a05:600c:2301:b0:4bd:83a8:a028 with SMTP id 5b1f17b1804b1-4bd83a8aaa0mr358755e9.3.1797262326812;
        Mon, 14 Dec 2026 07:32:06 -0800 (PST)
Received: from google.com (250.192.189.35.bc.googleusercontent.com. [35.189.192.250])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e64c6d97cfsm11007774f8f.27.2026.12.14.07.32.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 07:32:05 -0800 (PST)
Date: Mon, 14 Dec 2026 15:32:01 +0000
From: Mostafa Saleh <smostafa@google.com>
To: Seongjun Hong <hsj0512@snu.ac.kr>
Cc: Will Deacon <will@kernel.org>, Robin Murphy <robin.murphy@arm.com>,
	"Joerg Roedel (AMD)" <joro@8bytes.org>,
	Jason Gunthorpe <jgg@ziepe.ca>,
	Shameer Kolothum <skolothumtho@nvidia.com>,
	Ryan Roberts <ryan.roberts@arm.com>,
	Kevin Tian <kevin.tian@intel.com>,
	linux-arm-kernel@lists.infradead.org, iommu@lists.linux.dev,
	linux-kernel@vger.kernel.org, stable@vger.kernel.org
Subject: Re: [PATCH 1/2] iommu/io-pgtable-arm: align next walk address to
 large page size
Message-ID: <ayAL8U98ZlW3hDkT@google.com>
References: <20261026-iommu-arm-fix-missing-dirty-pages-v1-0-115b6b1cc0f5@snu.ac.kr>
 <20261026-iommu-arm-fix-missing-dirty-pages-v1-1-115b6b1cc0f5@snu.ac.kr>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261026-iommu-arm-fix-missing-dirty-pages-v1-1-115b6b1cc0f5@snu.ac.kr>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261214_073210_207268_829C559D 
X-CRM114-Status: GOOD (  21.13  )
X-Spam-Score: -14.2 (--------------)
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
X-Spam-Status: No, score=-21.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIMWL_WL_MED,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	FSL_HELO_FAKE,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_IN_DEF_DKIM_WL autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, Oct 26, 2026 at 01:36:43PM +0000, Seongjun Hong wrote:
> Align down walk_data->addr before the increment by page size to prevent
> the missing dirty pages on IOMMU_HWPT_GET_DIRTY_BITMAP ioctl.
> 
> As Commit e21952d72b47 ("iommufd/iova_bitmap: Ensure that iova_bitmap_set()
> handles the full IOVA") mentioned, the requested iova range can begin in
> the middle of the large page (e.g., 2MB page block). So incrementing walk
> address by large page size (e.g., 2M) could bypass next dirty'd small pages.
> 
> Fixes: 4fe88fd8b4ae ("iommu/io-pgtable-arm: Add read_and_clear_dirty() support")
> Cc: stable@vger.kernel.org
> Signed-off-by: Seongjun Hong <hsj0512@snu.ac.kr>

I believe the fix is correct, but I wonder if it is better to pass the
IOVA to the visit() function instead of computing it twice.

Otherwise:
Reviewed-by: Mostafa Saleh <smostafa@google.com>

Thanks,
Mostafa

> ---
>  drivers/iommu/io-pgtable-arm.c | 6 ++++--
>  1 file changed, 4 insertions(+), 2 deletions(-)
> 
> diff --git a/drivers/iommu/io-pgtable-arm.c b/drivers/iommu/io-pgtable-arm.c
> index 476c0e25631a..01c3f9cd5d9c 100644
> --- a/drivers/iommu/io-pgtable-arm.c
> +++ b/drivers/iommu/io-pgtable-arm.c
> @@ -821,7 +821,7 @@ static int io_pgtable_visit(struct arm_lpae_io_pgtable *data,
>  		return ret;
>  
>  	if (iopte_leaf(pte, lvl, iop->fmt)) {
> -		walk_data->addr += size;
> +		walk_data->addr = ALIGN_DOWN(walk_data->addr, size) + size;
>  		return 0;
>  	}
>  
> @@ -868,7 +868,9 @@ static int visit_dirty(struct io_pgtable_walk_data *walk_data, int lvl,
>  		return 0;
>  
>  	if (iopte_writeable_dirty(*ptep)) {
> -		iommu_dirty_bitmap_record(dirty, walk_data->addr, size);
> +		u64 iova = ALIGN_DOWN(walk_data->addr, size);
> +
> +		iommu_dirty_bitmap_record(dirty, iova, size);
>  		if (!(walk_data->flags & IOMMU_DIRTY_NO_CLEAR))
>  			iopte_set_writeable_clean(ptep);
>  	}
> 
> -- 
> 2.43.0
> 

