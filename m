Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ED80B606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Tue,  8 Dec 2026 19:50:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=ZLo+2XRO;
	dkim=pass (2048-bit key) header.d=ziepe.ca header.i=@ziepe.ca header.a=rsa-sha256 header.s=google header.b=CQts7th1
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=khfclrnM+TE5vPENkmg5Yy7jRzY0uQKF+bwYKCepu/s=; b=ZLo+2XROCMDz67pmF6Rw/Y3koJ
	BhfE+4HzFoClwNM243QYWFP/cvg/Ks/twroHiekaTPObR5gnnuX4mC8yjmmiFoOF/HhIdnjClMlJ6
	sC1jHp6wyclhQR55B9SS1bKBd6xNcQ/r2ihUxm1ldz26WFuXshJSmwMAV1dEPT15jGEDSz7WQsh5P
	6MgSBOWa3udPTmIYSrNG6Hwf8XnyUuMO/36XsDYHvO7q1ARPF0ORnNeHzN+ouGE7QSC4ZT8uLl46K
	XiOZoPZY33h/bEm9SKBXzTFI1J5NQGjP6Yuxh5ku/pNdOid2KQ2D+GtwI2gOCd05YzPGlX7mf6o8G
	ok0l/YsQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xb1CW-0000000ABxO-2a13;
	Tue, 08 Dec 2026 19:50:14 +0000
Received: from mail-qk1-x729.google.com ([2607:f8b0:4864:20::729])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xb1CT-0000000ABwm-1Rzm
	for linux-arm-kernel@lists.infradead.org;
	Tue, 08 Dec 2026 19:50:10 +0000
Received: by mail-qk1-x729.google.com with SMTP id af79cd13be357-93f22a8515eso17462685a.2
        for <linux-arm-kernel@lists.infradead.org>; Tue, 08 Dec 2026 11:50:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ziepe.ca; s=google; t=1796759408; x=1797364208; darn=lists.infradead.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=khfclrnM+TE5vPENkmg5Yy7jRzY0uQKF+bwYKCepu/s=;
        b=CQts7th1y9BFuWdN2nkdZ6ViWxHuhqnr0+zyX8HnvasmU68TLjPZCLmScnEORqHKor
         zwevvfk1B8YY2dKtbLeJ4n0SfZ6tZYIczxwNsbZWyjpoZvf2Z3eh86IUg2k6HwxdlSCf
         ejEgfpBmWqMLfMpUToNN7V3FbsUFVPkU9nlgygH2kprKRk701sUcAfqlD7J7D8/n1GLY
         /yhSLLClpcQepJwT7M22ZTW0Rtc9DlYO97iBaYiDecFlUWgb//gn0BzUbjHC+HruI2r5
         k4PjEiAm8F8fiScZn8hJ7Kq0n7zSFCV2HxAzHpHwMwlUxoY9nKddHmNC1Jdtwuayrk/w
         TL0A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796759408; x=1797364208;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=khfclrnM+TE5vPENkmg5Yy7jRzY0uQKF+bwYKCepu/s=;
        b=IyIahM9mIcsC//bFS79no1ErEdNtQhzHGXyd7zZFNHS8mCi4oNbKCS42zZAovlA+zq
         3FjWJpFKS2SbtweipO1aJ7xFx+f+lLgcnkz+eSIf09uScPyQrKzcOlYyLsX5aMOPY6vv
         eEyRk6HGJiwSXuQ/l2ZW/uxDc/M4L4aFKmhklfrGsjcgok44zjo2YGyYyCDoSc9kxbXp
         Z8rmUc0XKzj+IDFywNbE4A4EeBem3IqgYvnVVV56IOkcGY8EPQyn8EMe2YincyUVzuc2
         pIDsTQFws+ij+QMbuVaLnh+/yU5MdNdifWa8o6p0X/F2blxYeXbol1NC7p1v6HZIYIOx
         Aa8A==
X-Forwarded-Encrypted: i=1; AL+hErEcjfjYCdfRYtqBeRz5niH+X3J45yGvInN6NNymY5XrxKCf9IifN5wwzNvJFicG73F8BG3HHx0FVPi4gtHQz0WH@lists.infradead.org
X-Gm-Message-State: APuU4Z85CzuV8yRntkra64Qg9n5YyNMcN04Pfc7XmB4ljnqjT461a1Cy
	59Hjm0nx57M69cXt4S+P2gWEHVhEk0VjZW6aIS5Wco/NkA8x6jJXvYnXOVnlqZjZhks=
X-Gm-Gg: AZFdTZfItseojJQpc6el29AnjU9h5n0ibnxaMtmljMEDr3x8bfKeTmCJv//qD1JXXcy
	4+oeRzDXtji2kMSyElPsDVg+vgjSBun74Ld4Tdv1l0+tk264O/nG23/0aRlosIGR+P/SaAPqmAo
	RqTzUFEffXeMA6X7Xp4Zgt16aeyJeiUPaI4+mBjKMqr7gPwlgwKAkRJUE7pAaCNaW1k8hFBBOWC
	a6HNlhHHR+fC8m7oVQj0BTPQNtzqrp6nxalJBClDXur5XOtpmTv/CIWBO0mb4m8jvSXhx6f1Rjx
	UDlIhdQbxw27Mr5CDNwKr9p4X0MgGpfChlFXwfT/4IhiQou4tFYK0kQw71yg06Gc9a0/PTM86JC
	83B2DW3Ed6yFECvDvqULw6lRaSiL/nWjRIFcvoRvEFHvy5/ZQSEV/JOT04jQolWUEkgr6L42FXX
	RzmHm7Afntq0nKSXi4dPOLB+IDT8yb13fQPTZSseEfMbNKQUq91j9Zckf5qHJKeWGsacBb6z8EE
	BpTm8xyxZjH8BhSoqmSVHqqin2Ux6zhQioEpYxXoWkaHadKKF6zhVEKvHDGu69bwsUAHj6SBuYU
	JI1AB9yzkYM4fU5v6YI8CYhlwQVrZWJWkWipEbngJkG6y+Sr+FnHmscKvqEiPWN9rgCRjgy4eEw
	0k1vyEs97
X-Received: by 2002:a05:620a:410f:b0:949:77c5:a57f with SMTP id af79cd13be357-94ac2f55bdcmr108144785a.47.1796759407999;
        Tue, 08 Dec 2026 11:50:07 -0800 (PST)
Received: from ziepe.ca (smsdpe0106w-142-68-97-81.pppoe-dynamic.high-speed.pei.bellaliant.net. [142.68.97.81])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94ac43fcfd3sm4184985a.10.2026.12.08.11.50.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 11:50:07 -0800 (PST)
Received: from jgg by wakko with local (Exim 4.97)
	(envelope-from <jgg@ziepe.ca>)
	id 1xb1CQ-00000004g4A-3Et1;
	Tue, 08 Dec 2026 15:50:06 -0400
Date: Tue, 8 Dec 2026 15:50:06 -0400
From: Jason Gunthorpe <jgg@ziepe.ca>
To: Mostafa Saleh <smostafa@google.com>
Cc: Bibek Kumar Patro <bibek.patro@oss.qualcomm.com>,
	Rob Clark <robin.clark@oss.qualcomm.com>,
	Will Deacon <will@kernel.org>, Robin Murphy <robin.murphy@arm.com>,
	"Joerg Roedel (AMD)" <joro@8bytes.org>, iommu@lists.linux.dev,
	linux-arm-msm@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
	Prakash Gupta <prakash.gupta@oss.qualcomm.com>, praan@google.com
Subject: Re: [PATCH RFC] iommu/arm-smmu: allow per-impl capability override
 and prot masking
Message-ID: <20261208195006.GA1074888@ziepe.ca>
References: <20261201-vfio_non_coherent-v1-1-0e6f78e111bb@oss.qualcomm.com>
 <axhZfqgvg8D2Enkn@google.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <axhZfqgvg8D2Enkn@google.com>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261208_115009_426007_E50FB010 
X-CRM114-Status: GOOD (  19.90  )
X-Spam-Score: -2.1 (--)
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
X-Spam-Status: No, score=-11.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, Dec 08, 2026 at 07:24:46PM +0000, Mostafa Saleh wrote:

> I have been looking into non-coherent device assignment with
> VFIO-platform, and AFAIU, we need 2 things:
> 1) VFIO/IOMMUFD DMA ioctls to handle this case:
>    There was a proposal on the list to do this [1] which basically
>    does CMOs before/after DMA_MAP/UNMAP ioctls.

Yeah, the issue is the CMOs. You can't allow any unflushed memory to
leak back into the kernel, that could be a security problem.

You can't let the DMA read an unsynchronized memory, that could be a
different security problem.

It is not useful to map/unmap after every DMA either..

So you need the CMOs at least at map/unmap, maybe more, and you need
new API to manually do the CMOs.

And we don't have any obvious way for VFIO to do that since it can't
run through the DMA API..

> 2) KVM hypervisor support:
>    Series [1] had patches for x86, for arm64 it should be much easier
>    as the hypervisor already does the required CMOs when FWB is not
>    used as the guest CPU can map memory as NC anyway, so you'd need a
>    change to disable FWB in that guest, based on
>    kvm_arch_register_noncoherent_dma() for example, or fully disable
>    FWB from the host [2].

You have to run without FWB at a minimum..
 
> >  drivers/iommu/arm/arm-smmu/arm-smmu-qcom.c | 16 ++++++++++++++++
> >  drivers/iommu/arm/arm-smmu/arm-smmu.c      | 18 +++++++++++++++++-
> >  drivers/iommu/arm/arm-smmu/arm-smmu.h      | 24 ++++++++++++++++++++++++
> >  3 files changed, 57 insertions(+), 1 deletion(-)

Show how VFIO will work and manage the CMOs, the driver side is
not the hard part.

Jason

