Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2F919606A682
	for <linux-arm-kernel@archiver.kernel.org>; Wed,  9 Dec 2026 16:05:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=X2uQBDKE;
	dkim=pass (4096-bit key) header.d=alien8.de header.i=@alien8.de header.a=rsa-sha256 header.s=alien8 header.b=ADYdLREE
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=ZPB7r2YHHCOniEvjIHqC2iP4qBQsaG9OEcDdOUUhrXI=; b=X2uQBDKEWODqCdOYv29XDpYnST
	dPpnBJXv+BDsQ6/Df8T9dAui9c/+18VaoGZCZ7Ea/Fcu+dKL4JVqPzxbttgN4q1IolgmRR5aoERuZ
	b8JPzQNjmtegpqE6NzS9KituAKlSbPQdEv8uilU5IyKTvqbweW6Au39APnKElxOLFWhA5cRLEKpzv
	42C6Z3D+WpJN7goDmqtUWAIg1ojUBNpGBmSe1l5yObKwckR+DAQj0GOmS0EVYqRZHvy2wFc4DGC6q
	w2CodUvLC715l4WjM7STLq+14oFXIhNr+mhnfDSQv1ImVIxUhLzyKOMEXOdWIOtil6mGJAJbOa5qR
	j9GuVG0A==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbKA3-0000000CZrn-0CBZ;
	Wed, 09 Dec 2026 16:04:55 +0000
Received: from mail.alien8.de ([2a01:4f9:3051:3f93::2])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbKA0-0000000CZrO-1dkp
	for linux-arm-kernel@lists.infradead.org;
	Wed, 09 Dec 2026 16:04:54 +0000
Received: from localhost (localhost.localdomain [127.0.0.1])
	by mail.alien8.de (SuperMail on ZX Spectrum 128k) with ESMTP id A783B40E0268;
	Wed,  9 Dec 2026 16:04:48 +0000 (UTC)
X-Virus-Scanned: Debian amavisd-new at mail.alien8.de
Received: from mail.alien8.de ([127.0.0.1])
	by localhost (mail.alien8.de [127.0.0.1]) (amavisd-new, port 10026)
	with ESMTP id b48BPOLk8cvc; Wed,  9 Dec 2026 16:04:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=alien8.de; s=alien8;
	t=1796832285; bh=ZPB7r2YHHCOniEvjIHqC2iP4qBQsaG9OEcDdOUUhrXI=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:From;
	b=ADYdLREEDY/wEEdNY5xloPsVyjY4yczRUvl1FAsHPFTH0rLrImzNNhXx1N2gRY33p
	 W8rOXJK6k9bPF9xRviPEoF+YGB31jWOIfnL9ftWLMo4P7PCLgoczrbugQF+7qc53Og
	 Cmk7PA/bpAk2ek6TGYElQtLNATa5a+nvQWRXnaTY1D08Aqq6yQxCFNw8SyoUUPOFcl
	 wEkjtAcwD4WyZixd80P7Vz1V1eIaQFxN1z56XXS5sCAn0Ruaa7NyD6rpX2Yti7gebi
	 g20Lf8+Wh2V20g4QlPGV7fBp0CVg2mFazPt1PMKIIjTJycSR74EUH1TYBOFwB2vJGZ
	 h6mbiE+DpduDwE8SZgF9klnuEMIHaRdXPeU1GFMQKfQg8Y1LHqfGOa7TCwzNfAO9Nu
	 UJw1ss39eLesIkt0nSA91gUY9zLZa7yUjU5W9EJ8oYPVJZYkQdBNsB40iAqZJaSuk4
	 yFNgyfAUFSzSrao659Y1ovQQ2ij7DHlCf31/qKRG2mClS4pfx6365kFpzurlCrel5O
	 qXEat6HxelZJgdViCI8OvQOluaHOTDm8Z8L/UyNbxMtSmbp8Os+PS9xVt+3zoVZRze
	 zGADi9bC3Y50CA15/+Su8BdjmOWs3Q9+ts2te5R+3DW7w9AROZcIT1pae5F5gcjqmL
	 mZsAHOgOLNwMKG/q/JkR8+Zg=
Received: from stx.tnic (unknown [IPv6:2600:1700:38ca:c00::2b])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (P-256) server-signature ECDSA (P-256) server-digest SHA256)
	(No client certificate requested)
	by mail.alien8.de (SuperMail on ZX Spectrum 128k) with ESMTPSA id 6A0B640E0244;
	Wed,  9 Dec 2026 16:04:02 +0000 (UTC)
Date: Wed, 9 Dec 2026 08:03:59 -0800
From: Borislav Petkov <bp@alien8.de>
To: "Aneesh Kumar K.V" <aneesh.kumar@kernel.org>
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
Message-ID: <20261209160359.GAaxl774VMtTFOAMH-@fat_crate.local>
References: <20261202095446.2029567-1-aneesh.kumar@kernel.org>
 <20261202095446.2029567-8-aneesh.kumar@kernel.org>
 <20261209064954.GHaxj6ErRX06c_GdtI@fat_crate.local>
 <yq5a1p7qud3z.fsf@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <yq5a1p7qud3z.fsf@kernel.org>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261209_080452_604638_FE46E0D3 
X-CRM114-Status: UNSURE (   7.92  )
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

On Wed, Dec 09, 2026 at 12:58:32PM +0530, Aneesh Kumar K.V wrote:
> For x86, clearing after __set_memory_enc_dec() succeeds ensures that the
> final shared mapping contains zeros.

Sounds to me like something you decided. And you're changing the behavior of
an interface which might not need to zero the memory. Instead of adding the
*choice* for callers of that interface to make and not touch existing users.

Or better yet do explicit clearing calls where it is absolutely needed.

So no, not what you're doing now.

-- 
Regards/Gruss,
    Boris.

https://people.kernel.org/tglx/notes-about-netiquette

