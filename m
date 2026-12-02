Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B9CC8606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Wed,  2 Dec 2026 11:47:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Vy4ON2Ob;
	dkim=pass (2048-bit key, unprotected) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=ODib2Q34
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=d0l4Pp8yl2BrZNohp5nzeRYdCA8IyCX7ZKHkF9uaS9I=; b=Vy4ON2Obapgru+ezLS9XWY7Xfy
	sS7oG69f4pOvs39PtTFvixOpNhtPqOLtmFBH2As/DZJwVnpoN8Fn7RItcXL/e3s0Txu9fcZD5XxhI
	AIxQjwXH3biqC4S07aSfHdcGqHEnlhhFMxAMx9eeh6KTMeOdMfpS/ryxcCJytt5ka8CZPlQCfEm6G
	sa4Er8JNt8kgHR0Hw0o+zduN0kR9vAluUlJURPe65G4RLXJeJGdLWh4d5vGWArONzNvQjAy60xdtH
	tiwweJX6gtr2fpbVH9nSy38ZRa+GUI8j8KpAQ4kHUs+cNiFtP4sRRNzBT/2UqfFf8SwVuTxp8h+Ph
	ETHe/OkA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYh7m-0000000Axli-0mdV;
	Wed, 02 Dec 2026 09:59:42 +0000
Received: from mail-ed1-x531.google.com ([2a00:1450:4864:20::531])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYh7i-0000000AxjX-1Xpi
	for linux-arm-kernel@lists.infradead.org;
	Wed, 02 Dec 2026 09:59:40 +0000
Received: by mail-ed1-x531.google.com with SMTP id 4fb4d7f45d1cf-6b8786bb305so15183039a12.0
        for <linux-arm-kernel@lists.infradead.org>; Wed, 02 Dec 2026 01:59:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796205575; x=1796810375; darn=lists.infradead.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=d0l4Pp8yl2BrZNohp5nzeRYdCA8IyCX7ZKHkF9uaS9I=;
        b=ODib2Q34a4dTZJgIZSBEyhUXMM9HpmLkqmAQs4O/p/qz96dvozbYiex8D3fz23Kqp9
         BQb2l/jWs6QA9mfE7Y0InAmkdvZnPB+vmrefyOFmKmMgZMa4R8fJrjsX4gKHTULkgCBZ
         Akhs6kRekb/YOgOtrUKq4ShQ8/dd6UJh0XEuxdXkeerctc70nBdaI9EjHgvRoQsSRiM1
         g40Rccj7tMY5LV26p2vXstYpTVuf0PTuEmZGvHXETWiwIrwm76DNlNsqrr56f4pSJquc
         vHjZPEOKszaGmWaNUfyNKw84OlsOB7R2xGPcZQ3OPsQwFjt8rle3/NHA3YRRSzKQxV+W
         Mwrw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796205575; x=1796810375;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=d0l4Pp8yl2BrZNohp5nzeRYdCA8IyCX7ZKHkF9uaS9I=;
        b=NNHhx4ssnK4HrPJiXtymmXGaXFYS/lOGDnheH4cr10RdpkNuBPq19esXbtuE4mLo9C
         GbvO1pmsM9F5szg0Xuqk04CcNoQzKMla/KxangsPhEIsFfuGBLju8zUol5B8iHAmE2Pq
         7quMIM/FD8qJOZfD35DRk0dJ1dU5kO+8KgvaBx/SRxQg8O7TEHiEXf1BZLtmfn5FPAnC
         rqIs99CK8DiIA/0Sn1wPFAUjvA+8D4KWHST8DeZvDWo0K1KtQTl4qrgQ22vT6wJ/f7zC
         P5I2A5scd4T56226cqHqvYwIeu6Mwm0+SdqWhwpDz4NhsiSUp8QZHKrF++aeai7IVWe4
         QDFg==
X-Forwarded-Encrypted: i=1; AL+hErGSJFnyGpEOvmR5tJ6ZBH8Nv39dWFH+PxPFns535ywrekQLQtPrezXrPWbLUGcwPOHQgWwRImlNZafyljteTcl4@lists.infradead.org
X-Gm-Message-State: APuU4Z+L0/h3lcvefyRmUQqhnYCb+ai+YXkRbSLrMFP0K6zS2OZc/v9K
	oTkcbKZtKAVouLyl3YPehtY3dgPI2h9JIiHh1rs/R1pWxD8JVZQVlsZA/OZCSmyPUg==
X-Gm-Gg: AZFdTZexXP3t7eiPcXOyUi94ypFTRxyRt74E6T/jBoTSJw5272idzSlLLxdFuWxL0fk
	J0JWbSn9OS0nTp/K5Y4TOJQ8VSoBL7hogkfEmApjFIYpskLT9Om6Qd3rii3wrBG70FjtVV9ypvX
	3m97NBmHqWWZdRwql15YrgCjoYoycP5b2aWJ8OAPXgUZQp44gCMlS3QBbphyItXgGGgJ35IWBnq
	U2TGaPf5LG8O3BDmaEiRfm7pqmuy18EeHZly08qFCVMytz/fBA3iIOCLCRrg+csDHAmErRBK7Bb
	oArZOTRRsdI4xuHyeVegZSYop+2Xik3VaS00uK6ma5rWfgLZXbdVnhCCjw35qxV9SZrfY24YYg2
	nKxcUvm4fAT1tUr9OKGSoaxIPvjPyITkhK85Qpd9wMSmnUrH0EEt+25f+44WGpogbJ9Mxw1aZmK
	0AuH2bZiXbMWEOBxlezZxpsoYp+d0q6Xlw/vKsTmPPWJt44g2rtTSjV09clWdzh6iE6ywjBGJBp
	nqO5FubwSrxFp6aAAUOvh1U7YVjQVEtp/80vU9SlCespaogwTgCxv8ergv1XM/iC86f9D4p89h4
	sk+pf7+DMVpzWOaWUkFMQWDBKwZyXZGuQrPniczrARXs9/9q+cg9BX7iYNCwBacyEEOYe7p5H0m
	2KuFN5XWknc68JZu+jZTl
X-Received: by 2002:aa7:df08:0:b0:6bc:5f9e:cf15 with SMTP id 4fb4d7f45d1cf-6bc5f9ed382mr1125037a12.32.1796205574973;
        Wed, 02 Dec 2026 01:59:34 -0800 (PST)
Received: from google.com (0.182.34.34.bc.googleusercontent.com. [34.34.182.0])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6ba854bed08sm14341535a12.30.2026.12.02.01.59.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 01:59:33 -0800 (PST)
Date: Wed, 2 Dec 2026 09:59:30 +0000
From: Vincent Donnefort <vdonnefort@google.com>
To: Sumit Garg <sumit.garg@kernel.org>
Cc: catalin.marinas@arm.com, will@kernel.org, rppt@kernel.org,
	akpm@linux-foundation.org, m.szyprowski@samsung.com,
	jenswi@kernel.org, robh@kernel.org, krzk+dt@kernel.org,
	conor+dt@kernel.org, mark.rutland@arm.com, robin.murphy@arm.com,
	hch@lst.de, ryan.roberts@arm.com, sudeep.holla@kernel.org,
	ardb@kernel.org, thierry.reding@kernel.org, david@kernel.org,
	danielmentz@google.com, linux-arm-kernel@lists.infradead.org,
	linux-mm@kvack.org, iommu@lists.linux.dev,
	op-tee@lists.trustedfirmware.org, devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v3 0/8] arm64: Unmap FF-A lent memory from direct map
Message-ID: <aw_sAlZK4LKIF2BN@google.com>
References: <20261111110738.872947-1-vdonnefort@google.com>
 <179578166371.172025.10770561998032628043.b4-review@b4>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <179578166371.172025.10770561998032628043.b4-review@b4>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261202_015938_453773_8F966EFD 
X-CRM114-Status: GOOD (  19.88  )
X-Spam-Score: -17.6 (-----------------)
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
X-Spam-Status: No, score=-13.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIMWL_WL_MED,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_IN_DEF_DKIM_WL autolearn=no autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, Nov 27, 2026 at 05:44:23PM +0530, Sumit Garg wrote:
> > This series is a follow-up to the discussion that has started here [1].
> > 
> > When memory is lent to the Secure world via FF-A, CPU speculative
> > accesses from NS to the lent pages can still occur as long as it retains
> > a cacheable mapping to it.
> 
> One thing I forgot to ask during last review, in case of hypervisor
> support like pKVM how are going to handle unmap from stage-2? As I can
> see from code pKVM doesn't support FF-A lend calls to unmap pages from
> stage-2.
> 
> I think overall it is important to unmap memory from both stage-1 and
> stage-2 to avoid CPU speculative accesses from NS when memory is lent to
> the secure world. Is there plan to support stage-2 unmapping like in
> case of pKVM?

Unmapping from the stage-1 is enough to protect against speculative accesses.

Android's pKVM has an option to unmap from the stage-2 and getting rid of it was
the original intent for this series. The hypervisor really isn't the place to do
the unmapping. The platform should be able to work without the need for a
hypervisor.

-- 
Vincent

> 
> -Sumit
> 
> -- 
> Sumit Garg <sumit.garg@kernel.org>

