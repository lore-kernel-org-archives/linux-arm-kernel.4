Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 11425606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 10 Dec 2026 09:09:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=pxMd/K8T;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=fEsuD+nI
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=dvhPo9Rz2XRj3/E2MzkGS8cx2ojKZGGCqnR/0iyJOVk=; b=pxMd/K8T7WvK/5msDqO/2HGTUs
	pkDotgaadnco6JWvAeJvoF9P3iEh/tr0Hdv0OtRRB2+uy2Ir0KBy/IBwkxNeSFaLRLYz/Gjo7ngmO
	7fiu6oLNVG0KXjh8V9ICU4XJUFl14lJLfLZTF96dhPJxLUUJQ2QSlD8OOVDAZJQD7T/XqY6BlwwHB
	mhDn3I9VJIUNQdpL56Vx1H4HhczM7g1dyQMkVc0DovQFcY/9LiAMuRFcyHQUAqGCVUxsDj9Pm1Vnj
	sTyAFiNtyKANP/Mlc62OfAOebCKowvxqrCj9ZVHyaIFz0fSSAGIdwp6IF6WlfIUdLfoYB9bc9mnyW
	joyEGmPA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xba9a-0000000EHCQ-3CkR;
	Thu, 10 Dec 2026 09:09:30 +0000
Received: from mail-wm1-x336.google.com ([2a00:1450:4864:20::336])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xba9X-0000000EHBw-1bEB
	for linux-arm-kernel@lists.infradead.org;
	Thu, 10 Dec 2026 09:09:29 +0000
Received: by mail-wm1-x336.google.com with SMTP id 5b1f17b1804b1-4a2000d5fb1so9400055e9.1
        for <linux-arm-kernel@lists.infradead.org>; Thu, 10 Dec 2026 01:09:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796893763; x=1797498563; darn=lists.infradead.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=dvhPo9Rz2XRj3/E2MzkGS8cx2ojKZGGCqnR/0iyJOVk=;
        b=fEsuD+nIjn50GpZDOkF02UVa7edpIfF5BKOWvRgaB2iFhC6LzvZfPz389L0Y9ZqF03
         ubBJyWqmbVEeRtp6K7SofSGI1bk3Xsy9g9E0LZlkcDNZ4erHm0V79jfDLC8JemAX6WBN
         3Vch51qPzPHvSpFanzF/oTGwA0hHXPVh5tTWWl7rY/NoSgiZH0XD1on0O2mBUEsYw/Q5
         ylZJ8JY975lnMkltyhXX6OdoKowT+A7QW4jeXFepSlN2ewPAiu6HEYoNvur+FNA7A+TH
         mK/IWqFFhwe+2ju++zZ2OENp3x7xJx88y/nUNpVS60Rj6SWG1q+1XclaWOG+wcGO0+8z
         ixWA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796893763; x=1797498563;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=dvhPo9Rz2XRj3/E2MzkGS8cx2ojKZGGCqnR/0iyJOVk=;
        b=Wg7gZ2EyZDebNHMkM4pDRR+hQKvXhqtav3mp9GLujWQd5V7PGLHImYvX2x8LeKRKKK
         xeoAOYmtkJmzhgpvG/5boobSY26rwK2LKA8UW2Bec7z8IL5m4rGE2faNaxBmaKk8WYLS
         nY/Ta7jinwf0UuS+wujLaB3oygmTHahyUIN8Zp0oXY856Ey6omNpxgAN7Qjsc73qE88v
         R4d02tyxmf+h0ISHgX7LU2GZv5yzJpQweGoG/GDSHPyEFtSrp1j+BXGYLUpadBxU4ZGl
         /w4MC/S4SBzG9R08TLlu1OdKkUtX+2G8YfepaLfcQ+f8AueepTpJi7x4ziA0/Zj+vd1L
         sTAw==
X-Forwarded-Encrypted: i=1; AL+hErEyR7wz3Nzue62LVcDw+aDo5LNfWyfHKj0LiB8cy3sSRLdbf3Fc0Ah3yrSyTFA92XURaid5XMZR6889RUbEEJvM@lists.infradead.org
X-Gm-Message-State: APuU4Z+DqxIFXVgjS+cgC/EVX26ADGizf5NOidVuHp5AVzuN/iYpjf+8
	L4TbPPRfbbh/0lp5nR4CheNVhNdOQyRd34zFhx55+j5WNviwOAsIbGuIbHYZ/scrIQ==
X-Gm-Gg: AZFdTZfSSRuQsohxkYZiHIz6uv5xRaEQAE0xZPwri45H8tzGSUr7A6f6AaOUzQO/US/
	zWiATWFgz4VHcfeFK+n06RyBmJcgMVagBL80UqCtD1rgX0rzFrY42WQ3/0cBG2f2K5Wps0Tq9pE
	4i8vQYkKF9EdWzZlnZw3puJtHGc9hFFFD0rOUJzwa/0WN/tWEGIjdHehih/x5ebksRWuAW03LiV
	PkLlJAe1MtTGqjbl1rRcEVLijIVed5oTmJo6gZV3weWrasG3vRooKXmNRBDTMuKyXRf/RBqeOWW
	ZuZm5QVeYn+q/OyyQ+zhWD35HnLGjFrnrbfoO2aUtscyXFm0QcUVCLpiQQZebJm+AcD5qsg0o1S
	exxpaU/TWmsq4JFnqZzlsnUgZ3gyZmFpt/kI9zWUqeKAlHDfQYA8zQ+rF9yNZiXrHS2A0dduLPv
	0/jOFH65BIXclk3L1il2am5NCMSfcg6hVSmOdUOqXAnw+nC28f4VySZKcMfZvI8o313WCMVDiIO
	MsjM5IaY0kHXIPNxSJwQDDm2+f7sNkfjdPPWej4UelTQt95SBZAnPo+Em1GsWTNMJdyscTPEk9k
	lbIE1NvZqBOZbqSnbTb1eR2kdnIgdFuAUpoDUChMhuxx2ukyHk4OkNd00QJmYRogKPTs4LPBefM
	5Xix1yLzx5UBufnXvMyGB6nwd70oNstGcp2qhcR1yG/U=
X-Received: by 2002:a05:600c:1f91:b0:4bb:52d8:73ef with SMTP id 5b1f17b1804b1-4bc0ed3e643mr99295575e9.34.1796893762857;
        Thu, 10 Dec 2026 01:09:22 -0800 (PST)
Received: from google.com (0.182.34.34.bc.googleusercontent.com. [34.34.182.0])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc1b4d5569sm37314245e9.13.2026.12.10.01.09.21
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 01:09:21 -0800 (PST)
Date: Thu, 10 Dec 2026 09:09:18 +0000
From: Vincent Donnefort <vdonnefort@google.com>
To: Fuad Tabba <fuad.tabba@linux.dev>
Cc: Marc Zyngier <maz@kernel.org>, Oliver Upton <oupton@kernel.org>,
	kvmarm@lists.linux.dev, linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org, Joey Gouly <joey.gouly@arm.com>,
	Suzuki K Poulose <suzuki.poulose@arm.com>,
	Zenghui Yu <yuzenghui@huawei.com>,
	Steffen Eiden <seiden@linux.ibm.com>,
	Catalin Marinas <catalin.marinas@arm.com>,
	Will Deacon <will@kernel.org>, Mark Rutland <mark.rutland@arm.com>,
	Quentin Perret <qperret@google.com>, Fuad Tabba <tabba@google.com>
Subject: Re: [PATCH] KVM: arm64: Retry a long-term pin of a protected guest
 page on -ENOMEM
Message-ID: <axpsPsUK67f2h7HA@google.com>
References: <20261209082612.248647-1-fuad.tabba@linux.dev>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261209082612.248647-1-fuad.tabba@linux.dev>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261210_010927_487069_F247E41F 
X-CRM114-Status: GOOD (  30.09  )
X-Spam-Score: -14.3 (--------------)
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
X-Spam-Status: No, score=-21.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIMWL_WL_MED,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	FSL_HELO_FAKE,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_IN_DEF_DKIM_WL autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, Dec 09, 2026 at 08:26:12AM +0000, Fuad Tabba wrote:
> KVM resolves a protected VM's stage-2 fault by taking a long-term pin
> on the page and donating it to the guest. For a page in CMA or
> ZONE_MOVABLE, GUP pins it, finds that it has to migrate the folio, and
> drops the pin to do so. However, if another vCPU's pin_user_pages()
> holds its pin on the same folio, the migration fails and
> pin_user_pages() returns -ENOMEM to the vCPU that was migrating it.
> That vCPU's KVM_RUN then fails.
> 
> Rather than return to the guest to take the fault again, which would
> repeat for as long as something else holds a reference to the page,
> retry the call once under the mmap write lock. Other vCPUs make the call
> under the mmap read lock, so they are kept out of pin_user_pages()
> during the retry. A second -ENOMEM fails KVM_RUN as before.

It feels like we might as well take the write lock directly? The hypervisor
abort path is serialized anyway.

Alternatively, I am not sure I understand why return -EAGAIN isn't a good
solution either?

-- 
Vincent

> 
> Fixes: ea03466e806fe ("KVM: arm64: Handle aborts from protected VMs")
> Signed-off-by: Fuad Tabba <fuad.tabba@linux.dev>
> ---
> 
> Notes:
>     Reproduced on v7.4-rc3 with QEMU, by having two vCPUs of a protected
>     VM touch the same CMA page. With a 10ms sleep at the start of
>     migrate_longterm_unpinnable_folios() it fails in every run, and
>     with this patch it passes. Lockdep is quiet when every pin is made
>     under the mmap write lock.
>     
>     GUP returns -ENOMEM whenever a migration fails, even when a retry
>     would succeed, which Will pointed out [1].
>     
>     The retry could instead take a new per-VM rw_semaphore for write,
>     which the first call takes for read. That wouldn't block the other
>     users of the mm.
>     
>     [1] https://lore.kernel.org/all/aMAR1A1CidQrIFEW@willie-the-truck/
> 
>  arch/arm64/kvm/mmu.c | 10 ++++++++++
>  1 file changed, 10 insertions(+)
> 
> diff --git a/arch/arm64/kvm/mmu.c b/arch/arm64/kvm/mmu.c
> index 1db10d8d6db73..7d59cb2f42a11 100644
> --- a/arch/arm64/kvm/mmu.c
> +++ b/arch/arm64/kvm/mmu.c
> @@ -1871,6 +1871,16 @@ static int protected_pkvm_mem_abort(const struct kvm_s2_fault_desc *s2fd)
>  	ret = pin_user_pages(s2fd->hva, 1, flags, &s2vi.page);
>  	mmap_read_unlock(mm);
>  
> +	if (ret == -ENOMEM) {
> +		/*
> +		 * GUP can't migrate a folio for a long-term pin while another
> +		 * vCPU is in pin_user_pages() on it, so keep the others out.
> +		 */
> +		mmap_write_lock(mm);
> +		ret = pin_user_pages(s2fd->hva, 1, flags, &s2vi.page);
> +		mmap_write_unlock(mm);
> +	}
> +
>  	if (ret == -EHWPOISON) {
>  		kvm_send_hwpoison_signal(s2fd->hva, PAGE_SHIFT);
>  		ret = 0;
> 
> base-commit: aebb7274476403040d582c61478df8f4a7bf9cd3
> -- 
> 2.47.3
> 

