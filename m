Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 136E8606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Wed,  9 Dec 2026 06:51:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=0EdlnmDX;
	dkim=pass (4096-bit key) header.d=alien8.de header.i=@alien8.de header.a=rsa-sha256 header.s=alien8 header.b=H2jwLVQn
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=616q+PFiJoDWa4hzaY0nl5CWpT0ScGV9Ibz03EZ6Nc0=; b=0EdlnmDX/uQ3bFEKbdDmQqdvFj
	pSYyCVIDnuvwmbOERiLR6XrOqMHAyfZcZwgfOoUwp7yFR//7BbCO/9iviAObPTUNorILbALM/B5ZW
	CcfY45/WfCU65Byj3qqPvmObOq9KQh1FDJOCjuXzgize18anT4ZzkBIr9Fuyu8KHqYXKzWtlGKGl2
	RLR3K4YpsvGwO0RMq1vnH0z+uTlJIiBmagrU8B4RGKQZ4jlYOIo/cbC/Lxeoba4hRzr9Ru3ku+tly
	VIHjqbmtpecF39HWAFCb+uEhZzWiyVaO6DivOVd+sBwtMk0B/tVqaoSH59KBBd+lXBRIsLqJW6BCt
	2ZiVeIRQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbBW2-0000000B0WA-1idh;
	Wed, 09 Dec 2026 06:51:02 +0000
Received: from mail.alien8.de ([65.109.113.108])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbBVn-0000000B0UM-3h3p
	for linux-arm-kernel@lists.infradead.org;
	Wed, 09 Dec 2026 06:51:00 +0000
Received: from localhost (localhost.localdomain [127.0.0.1])
	by mail.alien8.de (SuperMail on ZX Spectrum 128k) with ESMTP id 48CB540E0268;
	Wed,  9 Dec 2026 06:50:44 +0000 (UTC)
X-Virus-Scanned: Debian amavisd-new at mail.alien8.de
Received: from mail.alien8.de ([127.0.0.1])
	by localhost (mail.alien8.de [127.0.0.1]) (amavisd-new, port 10026)
	with ESMTP id yFHH3XdEe6Ee; Wed,  9 Dec 2026 06:50:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=alien8.de; s=alien8;
	t=1796799041; bh=616q+PFiJoDWa4hzaY0nl5CWpT0ScGV9Ibz03EZ6Nc0=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:From;
	b=H2jwLVQnJVe+BKpmDMnCvr2RSV/Qa2KgFaW80xJ+eI1ZDzk9SOmCH+o+iTh4ryZMi
	 PfYIc+F82CPC9dGdEUlSS5760YocAXmX2jvgl2P5uyBzzLU+SUyeeSbprTFWdLNo51
	 1F9nmC14ICaB4OKvb4rYE5FcJSa8KJm5lmddxtyKmlWisQTmHi/mhUCrVyAhOBuplz
	 HtwGFJe+Va77YCflydypTxzqJdNBlGLMexTGRR9NsiDDgp85tHn8BknWc+2YbiGtV+
	 Wh/wsQpd23oVhSBC75GIyOlGPSpQjZqFfrfqg67FgZuB9cM+01NFDayLCoNJ11jeVv
	 TjmImG3GQ/DBCJ3JkxsVP+Zn0jxxcJUDB6n0uMsXxXiIL4RP8uZ5wptCfguuAexqe0
	 SWf4uVyqvNpE80W/cNFCcd1WnXL2w+NwDK0aZTSZbaDF+BmN9S0rR0j6M9TVGRy9LP
	 JQXCc3PwHDf5HV/uMK7cbt4u8YAYV0v8b+Xl5oy77/OzgIdR4meAhKkLtfIjvvnU75
	 xVeblXcp0NdMOtpXND/bDrJY6ab4iMwC6UHbumHwb890nwh6/1Wmf/kLS0nD/hFaMz
	 VZKo4thiAnjEKv8D/Y6MbpsaPNQwHetRM+npp7u9BTnyuRsf/XMpseHIA+LQHajrOn
	 /hH2J6aT6xbSGtwu5VYeK1Ek=
Received: from stx.tnic (108-77-136-24.lightspeed.sntcca.sbcglobal.net [108.77.136.24])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (P-256) server-signature ECDSA (P-256) server-digest SHA256)
	(No client certificate requested)
	by mail.alien8.de (SuperMail on ZX Spectrum 128k) with ESMTPSA id 070EF40E0244;
	Wed,  9 Dec 2026 06:49:58 +0000 (UTC)
Date: Tue, 8 Dec 2026 22:49:54 -0800
From: Borislav Petkov <bp@alien8.de>
To: "Aneesh Kumar K.V (Arm)" <aneesh.kumar@kernel.org>
Cc: linux-coco@lists.linux.dev, Andrew Morton <akpm@linux-foundation.org>,
	Catalin Marinas <catalin.marinas@arm.com>,
	Christian =?utf-8?B?S8O2bmln?= <christian.koenig@amd.com>,
	Jason Gunthorpe <jgg@ziepe.ca>, Joerg Roedel <joro@8bytes.org>,
	Marc Zyngier <maz@kernel.org>,
	Marek Szyprowski <m.szyprowski@samsung.com>,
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
Subject: Re: [PATCH v11 07/23] x86/mm: Clear memory after successful
 decryption transitions
Message-ID: <20261209064954.GHaxj6ErRX06c_GdtI@fat_crate.local>
References: <20261202095446.2029567-1-aneesh.kumar@kernel.org>
 <20261202095446.2029567-8-aneesh.kumar@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <20261202095446.2029567-8-aneesh.kumar@kernel.org>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261208_225058_892628_1968106F 
X-CRM114-Status: UNSURE (   7.26  )
X-CRM114-Notice: Please train this message.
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
X-Spam-Status: No, score=-6.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, Dec 02, 2026 at 03:24:30PM +0530, Aneesh Kumar K.V (Arm) wrote:
> Clear the final mapping after __set_memory_enc_dec() succeeds.
> Conversion may change the contents, so zeroing must follow the
> successful transition.

Must? Why?

-- 
Regards/Gruss,
    Boris.

https://people.kernel.org/tglx/notes-about-netiquette

