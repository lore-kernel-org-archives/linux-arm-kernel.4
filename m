Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A1B68606A32D
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 14 Dec 2026 15:36:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=ky8MvBFP;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=VavjWa/A
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=ZdHNDBI1mC0HGF8k1zShHj3CxcMycHPZCdjrLpHmxoI=; b=ky8MvBFPP7mJq1SuhPTCOoYRgE
	eIGLmoskyG4Sl1qYtvTJC8fv1VzkdOPsdNxDZ/Zi5HVZmPupi6HnvjTpKtY1+fa8jenIfidLnWh/W
	+NvyfX/QRFdsmce6NcO/0Eo4gQ4NOMJ2Xc+FiyoIe1NBAzQtypSCPGTupj3V7p/dJ4CPSK3UZW34w
	YQH6m7MpCGVHw420WPCGEyK609hLTo7Q8Xlv9cSxWLFKHLLeE/TPoOSzgNsIp7Z8NW1p28CaM09AR
	IO4M1KjL6SBIHZB74/A0uyE2F15Da0GgzNEhFwE/vxD67GwV46UwX2XOHkwwr3kZFDXPz6mr4imCi
	6ewUWcJg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd85t-0000000859A-2QYc;
	Mon, 14 Dec 2026 15:36:05 +0000
Received: from mail-ed1-x52e.google.com ([2a00:1450:4864:20::52e])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd85q-0000000857B-2GTn
	for linux-arm-kernel@lists.infradead.org;
	Mon, 14 Dec 2026 15:36:04 +0000
Received: by mail-ed1-x52e.google.com with SMTP id 4fb4d7f45d1cf-6c3c149c535so12235a12.1
        for <linux-arm-kernel@lists.infradead.org>; Mon, 14 Dec 2026 07:36:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797262560; x=1797867360; darn=lists.infradead.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=ZdHNDBI1mC0HGF8k1zShHj3CxcMycHPZCdjrLpHmxoI=;
        b=VavjWa/AJkiO8uauH85NkURwZjFFDlJwnaaDIEVSmxQncHS5Jlk8zNSnwcrwxKnYig
         PDsuCRONAL3eTuYvkL9zJNAM0eiCJzbi1KeYz+PMivSQosDquBwipfFgylUxI/nwtKTY
         elLE+vkklhqAWjecEMdN5Wj7VvOi11gkKch47iLcFZJBGKt3gi9yVI6fW9IsfTQuJUZ2
         ZUUzXB7wyOgasV24LNgJSJ4b+WdKFtplxkwIsPJ4jZv1E+rYvmS/rAn42MLTIyLjxjs8
         hY8ddmLkAPxkJWncZDMN1PoOi2nzgXey/wh0jgvvR4fHtAZua4IAVgoxJBuUaeVZApDL
         OLzw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797262560; x=1797867360;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ZdHNDBI1mC0HGF8k1zShHj3CxcMycHPZCdjrLpHmxoI=;
        b=ZeHre/PgWTf9He5ZC75aluwwW0IeOTdc/nbwBJtEWeY6/W+h+0uqeTlSCQGOjSmr38
         BxW882jXPWH4raG696JriIqzvIsThR7RjC9awNEaltlmpYJ90MqF4cLPFPvTWhNcvHhM
         TaCANKE8vXzH5ltIOsHz1k/IZALt7n19gnv8N4Z5nZoHUOxfk5mZ4TPLuxGigVoHOtlu
         Wd/Ie8N1R7EjxOIGFq+VHJub+aNGClCxDRpyPGeCWecTBocjrhhKEe4JoWuw6j6GLFMF
         TITc4eH498IFGj2Pv2TCaosSrLJIVMETfxjD4aemOzysd41lmoWZpjwakL28TdVmzhHE
         /O4g==
X-Forwarded-Encrypted: i=1; AL+hErEGW3qSFjYwtvFHuV5PZAw/qZgnwOfwU8g/K7ycLLBQt3Ilb9h5KOBRYb126TReSMthSDD2UwIWqbFqVnGjzNkK@lists.infradead.org
X-Gm-Message-State: AB4q+uG6q+nIhExJiQzivwO481NW+H6/TQkQcFf0R3Y0NnPnq5fEkn5a
	u9ptsB5kG0r2y4HrbLfs/jm7Iza2CYGUP5ryGWEKG81zgF2oBfeklZ/xe6u8umjtRw==
X-Gm-Gg: AZFdTZeygQn1kvZ6FVt9y6CrMPWtw7IbE8KBR5cagSX+bCDADvEBbUT5f5OhCa9Eb9W
	U4LJfjbJoRnJiGygwK3aeTW0kv5GYJV5yx5NOLlTzURjJhleDSJGAwK1MwT5Ad/+HGTmgyuCK4g
	5EDLMm1y8+wGVCTtEc89yDQL3vDQJaxLiRZ8a2iN+BPxpJ9Sdr7mLV5xTyAn/2m7E44w/CySNfb
	YZtNbXyKiCfwDNmh4AH7HXfWSTNrtBsj808pLCH/XWVxuRk9HoCdmvq2FD3HN4rJ9cEjxVd0XfF
	azhct1rTTNznosziG2eXBZzYTbxx/zwwza2QQ2nC0Kqs6hHuk6QHtonE9LA4ZmJJCMUYxbAESFr
	wd/YuvqbjX55qMSeW4d1byxbdB08k15cF2IYLfiN5do+pDB630A5WolyYh7WZwonu3G8ciLWzf9
	2CYGigZ6RqsD2yOJE9MGLVo02l2ysiOiSXhkkeS6UM9YajGHZ5i95J2l4t/749AX/N3RvajoWH8
	0NLY2+0uvoM1WAk87JUOCB2pD6quab5aNMNq4gTUwHwGCkgO5t0Bb9pZaaQYnlWijsJBt+Wzsoe
	1qjccA9YTgMjacGMQXGivDn4cDatxHFEqF5YzAeNAsOtSAoWuw6f35px+kZpKkksFHCsBHgOBdK
	Y94L2Kn2+Php9mLI8
X-Received: by 2002:a05:6402:a594:20b0:6b1:aa31:a627 with SMTP id 4fb4d7f45d1cf-6c2e07ff70cmr94912a12.4.1797262559435;
        Mon, 14 Dec 2026 07:35:59 -0800 (PST)
Received: from google.com (250.192.189.35.bc.googleusercontent.com. [35.189.192.250])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e64cc9ce04sm10018156f8f.40.2026.12.14.07.35.58
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 07:35:58 -0800 (PST)
Date: Mon, 14 Dec 2026 15:35:54 +0000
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
Subject: Re: [PATCH 2/2] iommu/io-pgtable-arm: invalidate iotlb on dirty pte
 read_and_clear
Message-ID: <ayAM2onIBKwhqd5C@google.com>
References: <20261026-iommu-arm-fix-missing-dirty-pages-v1-0-115b6b1cc0f5@snu.ac.kr>
 <20261026-iommu-arm-fix-missing-dirty-pages-v1-2-115b6b1cc0f5@snu.ac.kr>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261026-iommu-arm-fix-missing-dirty-pages-v1-2-115b6b1cc0f5@snu.ac.kr>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261214_073602_632730_623879D2 
X-CRM114-Status: GOOD (  22.57  )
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

On Mon, Oct 26, 2026 at 01:36:44PM +0000, Seongjun Hong wrote:
> Use io_pgtable_tlb_add_page() instead of iommu_iotlb_gather_add_range()
> to prevent the undesirable case where iotlb invalidation cannot be executed
> because gather->pgsize is not updated before arm_smmu_iotlb_sync().
> 
> io_pgtable_tlb_add_page() leads to iommu_iotlb_gather_add_page(), which
> updates gather->pgsize. It prevents missing iotlb invalidation because
> arm_smmu_iotlb_sync() invalidates iotlb only when gather->pgsize is not
> zero.
> 
> Update gather iova range only when IOMMU_DIRTY_NO_CLEAR flag is not set,
> as record_dirty() does.
> 
> Since iommu_dirty_bitmap_record() becomes stale, discard it.

That will create an implicit dependency between io-pgtable-arm and
IOMMU_API, I guess that can break compiling is other configs.

Thanks,
Mostafa

> 
> Fixes: 4fe88fd8b4ae ("iommu/io-pgtable-arm: Add read_and_clear_dirty() support")
> Cc: stable@vger.kernel.org
> Signed-off-by: Seongjun Hong <hsj0512@snu.ac.kr>
> ---
>  drivers/iommu/io-pgtable-arm.c | 11 +++++++++--
>  include/linux/iommu.h          | 17 -----------------
>  2 files changed, 9 insertions(+), 19 deletions(-)
> 
> diff --git a/drivers/iommu/io-pgtable-arm.c b/drivers/iommu/io-pgtable-arm.c
> index 01c3f9cd5d9c..6513dac26e79 100644
> --- a/drivers/iommu/io-pgtable-arm.c
> +++ b/drivers/iommu/io-pgtable-arm.c
> @@ -870,9 +870,16 @@ static int visit_dirty(struct io_pgtable_walk_data *walk_data, int lvl,
>  	if (iopte_writeable_dirty(*ptep)) {
>  		u64 iova = ALIGN_DOWN(walk_data->addr, size);
>  
> -		iommu_dirty_bitmap_record(dirty, iova, size);
> -		if (!(walk_data->flags & IOMMU_DIRTY_NO_CLEAR))
> +		if (dirty->bitmap)
> +			iova_bitmap_set(dirty->bitmap, iova, size);
> +
> +		if (!(walk_data->flags & IOMMU_DIRTY_NO_CLEAR)) {
>  			iopte_set_writeable_clean(ptep);
> +			if (dirty->gather)
> +				io_pgtable_tlb_add_page(walk_data->iop,
> +							dirty->gather, iova,
> +							size);
> +		}
>  	}
>  
>  	return 0;
> diff --git a/include/linux/iommu.h b/include/linux/iommu.h
> index ef5043752a36..df57ead2cc3c 100644
> --- a/include/linux/iommu.h
> +++ b/include/linux/iommu.h
> @@ -1106,17 +1106,6 @@ static inline void iommu_dirty_bitmap_init(struct iommu_dirty_bitmap *dirty,
>  	dirty->gather = gather;
>  }
>  
> -static inline void iommu_dirty_bitmap_record(struct iommu_dirty_bitmap *dirty,
> -					     unsigned long iova,
> -					     unsigned long length)
> -{
> -	if (dirty->bitmap)
> -		iova_bitmap_set(dirty->bitmap, iova, length);
> -
> -	if (dirty->gather)
> -		iommu_iotlb_gather_add_range(dirty->gather, iova, length);
> -}
> -
>  /* PCI device grouping function */
>  extern struct iommu_group *pci_device_group(struct device *dev);
>  /* Generic device grouping function */
> @@ -1449,12 +1438,6 @@ static inline void iommu_dirty_bitmap_init(struct iommu_dirty_bitmap *dirty,
>  {
>  }
>  
> -static inline void iommu_dirty_bitmap_record(struct iommu_dirty_bitmap *dirty,
> -					     unsigned long iova,
> -					     unsigned long length)
> -{
> -}
> -
>  static inline void iommu_device_unregister(struct iommu_device *iommu)
>  {
>  }
> 
> -- 
> 2.43.0
> 

