Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 198BE606A322
	for <linux-arm-kernel@archiver.kernel.org>; Thu,  3 Dec 2026 15:40:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=0LAFw3zS;
	dkim=pass (2048-bit key) header.d=ziepe.ca header.i=@ziepe.ca header.a=rsa-sha256 header.s=google header.b=blFiYOBx
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=g+WrmRiFjAKh0JthA3PXbSOZFW7rIP3BSqvUFe3FgM4=; b=0LAFw3zSaKz1dOAWmEzSiE6KKl
	Fiy3F3d5OJdTvXz8c0YVrfPwzkjMVKhMnRuPP98EC4rvPQS39ztgCVpKyYWhPkoZBEyxfeRqUKq6J
	CySX7FtMONxzcHZ3CeZZTmwH+j3IcYHWwCqqC5iavQN/YRSvINKpopJdXpInfqNZ1I/ZYbbY3knGV
	wA5EP3J6BmxQntUz3rUY5NiwGKlL/eKcqzuK1ZJIIEgvgK1M77cweM51XagOa7YGdX4IerBXua5Cy
	oJZY91E75Wg8Uy6G/BNrulkx+m3JJ9mHkvUTmr2fDVsygRkpAp337MOunYVPKSzIirNtjtkjcy3oF
	j4W4H5tA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZ8ut-0000000FAwO-3fXL;
	Thu, 03 Dec 2026 15:40:15 +0000
Received: from mail-dl1-x122f.google.com ([2607:f8b0:4864:20::122f])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZ8ur-0000000FAvp-3a6B
	for linux-arm-kernel@lists.infradead.org;
	Thu, 03 Dec 2026 15:40:15 +0000
Received: by mail-dl1-x122f.google.com with SMTP id a92af1059eb24-15dd124bbe7so384127c88.1
        for <linux-arm-kernel@lists.infradead.org>; Thu, 03 Dec 2026 07:40:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ziepe.ca; s=google; t=1796312413; x=1796917213; darn=lists.infradead.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=g+WrmRiFjAKh0JthA3PXbSOZFW7rIP3BSqvUFe3FgM4=;
        b=blFiYOBxE1tv6G8dc/sJp6OanQn3b+5o2BOeBw+URXBQfDgwqz+yFSTzo89yghk5Tq
         OkyExFDxg7tZoNm9p+6z5JqJwf+WDygnKO7wKTdsTeuPT1qGvRQPnJN6uIjUkQ48R38q
         U3HaPbuVuMMsEUzO6ORqxRGYx5ABa4fxm+5E9h29/t+BJOUvy+HQZho32Kvks/GM3FTD
         YNE2UOq5XfAw7sp7cXu4/O+86Y2ECdz4ryv47oCAk2Tc0reMNV95k+YYfQpo5Fc9AVDc
         X3KUWDkxMG3853fxmpvqgFaWYm5HWA5PXn/P/zi9ufkuAmr610auEqfV2lCXjSohyiUj
         j5HQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796312413; x=1796917213;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=g+WrmRiFjAKh0JthA3PXbSOZFW7rIP3BSqvUFe3FgM4=;
        b=25ySpnFFxdiu+j4v/NNe/8Ng5T45FizfnUKtBCrv6rfAHWSiyBgMzjb2BEeajGoXFx
         36EDwVSC29d1g5GzdZLbuvinhScp9VDKbf4velJSoMTx5baGw0QEHaNLCBCC+3mEc/eB
         TmRWF2DrBWxDtXliO8gQIFR3X+76jM9fx2UPhThGTuaeV3NZ3vtUhvucHXPy+3nJzYUU
         k0AKbp6pZ+VCNzI6EkL4KBkm0qXbaQWnOEJVcw0UVDW+Ipl/MpCjaNlmaH8vKKchlTvK
         rRgFhutPx5bUoak/GD+cqMvDN6bAQ8jalyZgmKCtcvhQibtbTC3ulNxs3pLye8XCfg+x
         kgag==
X-Forwarded-Encrypted: i=1; AL+hErHAYPV1IFksMzIWjpVrZjEwEsefTcA/TyxCZZO0lVX8QWeaUHE/EBbvMRd4LmwtNOPYOCcxwfKEEAhuB3jQrlEx@lists.infradead.org
X-Gm-Message-State: APuU4Z/IpaqleEq0rdicuOvObYAkj6ignRjg/Y1vFW2I9VN9NH32wjod
	tg7H+KCBmzJhdaAhD4nX/0lhzLAEvqBbviEB/97HvWW6ihertuJNabsiP7b7zkuyaa4=
X-Gm-Gg: AZFdTZcJJ8P2WgWsIzIrmj9sRpDeyh9q28ImedkIfHCHEDc4tIv/4z0mNzyfSctfbyz
	23NHn1P+HW3HgIb8bJ5gnX0HIEqgZRVNPQM33W1YeFrJ4t4vb1Y1zvAaWx+8TnkOONbKK5KAY68
	gZKARcDQtXo3u1hNPC/6Ywo+g1WjA1ofeaLylACKycMYUuyt9L3zFaxAq8qDKDnySOjGkjWJkZI
	b2kQ6NaBT9HhbsTtC2rdvkmzlNbHHj1ICa8t6iLip3g4fuc2DezOqVF3phCv7b/OHqfrXEDN25Z
	T40I1ecPmVS4ZLtYZGHJOyNGcG92XceVZXLSdc0gtF7W6e1wbnMEfdDdysZ5kv87GzXXGsbfrwd
	skZcr3pl8FBxyMigcpwk0hZh01ND2Lk/a/YLJRxCExj7ZQVRk7IcKxBiER6kWLjQLnjtODCk2GZ
	5b3Np5P4jowJlY4/XLlxdThPyXGzEuj8P9KuR2TKXRVb30OdpL5m5mdPVjjmOeRP+GerIXhwMog
	xHH62gqswHeyjLIHkcUR6gSjSVV3NzIYBs11jIusRXtgVNRTaKjYB/ZoxmBXDklTv1SJEjn5H4Q
	kv0=
X-Received: by 2002:a05:701a:cc88:20b0:13e:5a50:1e17 with SMTP id a92af1059eb24-1b556823ad5mr42325146c88.3.1796312412690;
        Thu, 03 Dec 2026 07:40:12 -0800 (PST)
Received: from ziepe.ca ([140.209.225.78])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b55682d301sm106608064c88.10.2026.12.03.07.40.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 07:40:12 -0800 (PST)
Received: from jgg by wakko with local (Exim 4.97)
	(envelope-from <jgg@ziepe.ca>)
	id 1xZ8up-00000006liy-1Iqj;
	Thu, 03 Dec 2026 11:40:11 -0400
Date: Thu, 3 Dec 2026 11:40:11 -0400
From: Jason Gunthorpe <jgg@ziepe.ca>
To: "Aneesh Kumar K.V" <aneesh.kumar@kernel.org>
Cc: Marek Szyprowski <m.szyprowski@samsung.com>, linux-coco@lists.linux.dev,
	Andrew Morton <akpm@linux-foundation.org>,
	Catalin Marinas <catalin.marinas@arm.com>,
	Christian =?utf-8?B?S8O2bmln?= <christian.koenig@amd.com>,
	Joerg Roedel <joro@8bytes.org>, Marc Zyngier <maz@kernel.org>,
	Robin Murphy <robin.murphy@arm.com>,
	Steven Price <steven.price@arm.com>,
	Sumit Semwal <sumit.semwal@linaro.org>,
	Suzuki K Poulose <suzuki.poulose@arm.com>,
	Will Deacon <will@kernel.org>,
	"T.J. Mercier" <tjmercier@google.com>,
	Madhavan Srinivasan <maddy@linux.ibm.com>,
	Heiko Carstens <hca@linux.ibm.com>,
	Christian Borntraeger <borntraeger@linux.ibm.com>,
	Sven Schnelle <svens@linux.ibm.com>,
	Dave Hansen <dave.hansen@linux.intel.com>,
	Kiryl Shutsemau <kas@kernel.org>,
	Rick Edgecombe <rick.p.edgecombe@intel.com>,
	Paolo Bonzini <pbonzini@redhat.com>,
	Thomas Gleixner <tglx@kernel.org>, Ingo Molnar <mingo@redhat.com>,
	Borislav Petkov <bp@alien8.de>,
	Haiyang Zhang <haiyangz@microsoft.com>,
	Wei Liu <wei.liu@kernel.org>, Dexuan Cui <decui@microsoft.com>,
	Andy Lutomirski <luto@kernel.org>,
	Peter Zijlstra <peterz@infradead.org>,
	Alexander Gordeev <agordeev@linux.ibm.com>,
	Gerald Schaefer <gerald.schaefer@linux.ibm.com>,
	Vasily Gorbik <gor@linux.ibm.com>, x86@kernel.org,
	dri-devel@lists.freedesktop.org, iommu@lists.linux.dev,
	linaro-mm-sig@lists.linaro.org,
	linux-arm-kernel@lists.infradead.org, linux-media@vger.kernel.org,
	linux-mm@kvack.org, kvmarm@lists.linux.dev, patches@lists.linux.dev
Subject: Re: [PATCH v11 15/23] dma-contiguous: Derive shared alignment from
 DMA attributes
Message-ID: <20261203154011.GB1074888@ziepe.ca>
References: <20261202095446.2029567-1-aneesh.kumar@kernel.org>
 <CGME20261202095833eucas1p2ce446fc9ff49bb38124133a1604e4e2d@eucas1p2.samsung.com>
 <20261202095446.2029567-16-aneesh.kumar@kernel.org>
 <c70f20e8-ae51-490f-b85a-03dc73acb930@samsung.com>
 <yq5acxri2z11.fsf@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <yq5acxri2z11.fsf@kernel.org>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261203_074013_905182_C8BB7FC2 
X-CRM114-Status: GOOD (  11.51  )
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
X-Spam-Status: No, score=-5.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, Dec 03, 2026 at 08:26:42PM +0530, Aneesh Kumar K.V wrote:

> Rather than passing an explicit alignment value through the call chain,
> I thought it was clearer to pass the DMA attribute and derive the
> required alignment where we check the CMA limit.

I think that is broadly right, but you should not be seperating the
cc_make_shared() from the allocator, if the attrs is pushed down then
the actual allocator function eventually called should be a shared
version that returns shared memory.

And then of course that ultimate allocator function will do all the
alignment adjustments internally.

That is a much better justification for passing attrs further through
the API, IMHO, because it is about calling the right kind of
*alloctor* not applying some weird alignment adjustment.

Jason

