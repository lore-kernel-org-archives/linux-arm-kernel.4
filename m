Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6F4C0606A680
	for <linux-arm-kernel@archiver.kernel.org>; Fri, 11 Dec 2026 17:44:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=MP9tKUSB;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=RYGRDW96
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=cd1l10HvgA/7fPK2PHsfNe3SQxioY+HPGDSrd3aH+x4=; b=MP9tKUSBWDbpvZWn0u+UVjQN26
	Jz4ER3hf8FQ1EpM0znmKdhjWX38WmumKoUP3HecDXVu87ZMkiC7DsT8sJknHt/WH+/PPsaW1zFapf
	ua6BObft0Jrn10QkdF+Kaz61tJ29dq6FvcsW49cpOZoVjsshABTFL602KxJk7o07wP9wy8Ai+Vhsk
	sdhXky8M5ls708rbZqTzH/zJZUhZzrJsPbb/91hTd31a/7bVbKpygxRV3qFPLbi2HnL09ybPO+ekD
	kZ8TuDKQP1CdsjJECSLW1XGKoEchjaUVIhWZ+Kgn2No9VAr+HpqsVSPBG7crdSZrIAZQOenBuu1xh
	SFO2FcrA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xc4fW-00000001Voa-1hh2;
	Fri, 11 Dec 2026 17:44:30 +0000
Received: from foss.arm.com ([217.140.110.172])
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xc4fR-00000001Vl9-1QSB
	for linux-arm-kernel@lists.infradead.org;
	Fri, 11 Dec 2026 17:44:26 +0000
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 480A21476;
	Fri, 11 Dec 2026 09:44:20 -0800 (PST)
Received: from arm.com (usa-sjc-mx-foss1.foss.arm.com [172.31.20.19])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id C12043F7B4;
	Fri, 11 Dec 2026 09:44:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1797011063; bh=Wqm6L55hK2rkino26n/Ab1IH1f7slkpk4JLqWN19UMs=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:From;
	b=RYGRDW96T2mD9eWNRaW2HPaOS3yJr0YhmDZTxskrbng2wy5cvtOW4bQ/asymDeI3U
	 nl5nas+wTN/pFRwzgc1RLHcAijpU5/jh+x3pfm65OCFEHNfW3M5KZKzFLiqLkSZ/lx
	 b1pL9Tc6WU6hKOdXYtZqr+IMekAtGPHmstamHNkw=
Date: Fri, 11 Dec 2026 17:44:18 +0000
From: Catalin Marinas <catalin.marinas@arm.com>
To: Nilay Vaish <nilayvaish@google.com>
Cc: will@kernel.org, mark.rutland@arm.com, david@kernel.org,
	yang@os.amperecomputing.com, linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org, stable@vger.kernel.org
Subject: Re: [PATCH] arm64: hibernate: save MTE tags for all pages of a
 hugetlb folio
Message-ID: <axw2cp8WM4Pohou_@arm.com>
References: <20261211002150.826553-1-nilayvaish@google.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261211002150.826553-1-nilayvaish@google.com>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261211_094425_419896_F8A462B0 
X-CRM114-Status: GOOD (  26.18  )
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
X-Spam-Status: No, score=-16.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, Dec 10, 2026 at 04:21:50PM -0800, Nilay Vaish wrote:
> hugetlb keeps its MTE state in the folio flags only:
> folio_set_hugetlb_mte_tagged() sets PG_mte_tagged on the head page and
> leaves the tail pages alone. swsusp_mte_save_tags() nevertheless lets
> every page of a tagged hugetlb folio fall through to page_mte_tagged(),
> which tests the per-page flag. That is false for every tail page, so
> only the tags of the head page are saved and the tags of the rest of the
> folio are lost across hibernation. page_mte_tagged() also warns when it
> is called on a hugetlb page.
> 
> Decide on folio_test_hugetlb_mte_tagged() alone for hugetlb folios, and
> use page_mte_tagged() only for other pages.
> 
> Tested with QEMU (virt,mte=on) by hibernating to disk and resuming with
> a tagged 2 MiB hugetlb page mapped: before the change the warning fires
> and 511 of the 512 pages come back without their tags; after it all 512
> keep their tags and there is no warning.
> 
> Fixes: 25c17c4b55de ("hugetlb: arm64: add mte support")
> Cc: stable@vger.kernel.org
> Signed-off-by: Nilay Vaish <nilayvaish@google.com>
> ---
> 
> Notes:
>     This patch was written with the help of an AI coding assistant (Gemini).
> 
>  arch/arm64/kernel/hibernate.c | 10 +++++-----
>  1 file changed, 5 insertions(+), 5 deletions(-)
> 
> diff --git a/arch/arm64/kernel/hibernate.c b/arch/arm64/kernel/hibernate.c
> index 8c39863d2d63..763ea1497ec1 100644
> --- a/arch/arm64/kernel/hibernate.c
> +++ b/arch/arm64/kernel/hibernate.c
> @@ -286,12 +286,12 @@ static int swsusp_mte_save_tags(void)
>  				continue;
>  			folio = page_folio(page);
>  
> -			if (folio_test_hugetlb(folio) &&
> -			    !folio_test_hugetlb_mte_tagged(folio))
> -				continue;
> -
> -			if (!page_mte_tagged(page))
> +			if (folio_test_hugetlb(folio)) {
> +				if (!folio_test_hugetlb_mte_tagged(folio))
> +					continue;
> +			} else if (!page_mte_tagged(page)) {
>  				continue;
> +			}

Thanks Nilay. The hibernation fix looks right. The bug goes a couple of
years back, so I think we can leave it for 7.5.

Reviewed-by: Catalin Marinas catalin.marinas@arm.com

While at it, could you also have a look at mte_dump_tag_range()? It
seems to have the same problem. It saves the tags for the head page but
skips the tail pages.

There's a similar check on the !write side of
kvm_vm_ioctl_mte_copy_tags(). It gets the tags right for a tagged
hugetlb folio but for an untagged one it falls through to
page_mte_tagged() which warns. That's just a warning in this case, no
tag loss.

Thanks.

-- 
Catalin

