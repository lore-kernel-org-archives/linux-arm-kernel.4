Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3838F606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Wed,  2 Dec 2026 10:16:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=SjTptBed;
	dkim=pass (2048-bit key, unprotected) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=BCiLXc5Y
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=2bVOrgs5Zl4ucRESL16mlRsLil/eixeda0adubL6cMM=; b=SjTptBedRxGF/kbE5fOSu6SSRy
	p10yoxfla4RinU0o+wLPZHabSLti1qX2hu07M/LmBhReGYqpIa9IEetITBZHSHzLO0bWIL6M5HOIt
	4i6jl+7pLXFa4MSSYycBs2ZmlpmPaDmjlWB2DWf4m79m6HaJLVVe9gtp97oLQjJSwQAxZc2s2Ne+r
	PMDHIAsYdlP/l+Jks1HCxvOT5aJ3kluHjfWeXyAlBMsGLwM2zU9if84ZrOflVjn7X3hYoJnhQE4Vq
	zb/cB+gSEaw6emx5Zo7E0NN/1fvQYqvWPm8iM7mj0pBJb9NtD4wRGo9h3I8MC8pQIYYEvG+g9N9N2
	GPvUO6sg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYh90-0000000AyqO-17Fy;
	Wed, 02 Dec 2026 10:00:58 +0000
Received: from mail-ej1-x632.google.com ([2a00:1450:4864:20::632])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYh8w-0000000Aylh-3Tg2
	for linux-arm-kernel@lists.infradead.org;
	Wed, 02 Dec 2026 10:00:56 +0000
Received: by mail-ej1-x632.google.com with SMTP id a640c23a62f3a-c523e545e45so42826766b.2
        for <linux-arm-kernel@lists.infradead.org>; Wed, 02 Dec 2026 02:00:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796205653; x=1796810453; darn=lists.infradead.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=2bVOrgs5Zl4ucRESL16mlRsLil/eixeda0adubL6cMM=;
        b=BCiLXc5YQ5XqahAhPcCbakcrvOTV7Ua08Z8JriGNCLw5iJ9f2jxShfwE5tI8zlK9GO
         oeHoHxQsQbXqxmpZFFtYHOZH77W/XRdmc61w6hPGPuCjxJSVbQUZFGVhyewRnfjoIrtd
         JQWL6znUT/L8h2Hj8yIMCzio47LHTGeqPKwLovZwR7vTDZolv/GG5BCM69uy/oIjUQ4n
         Pp7PjBmE0dTYFKDuD8mz4IYYrcgh5/c7VkhkMjQRkIPbvLTB4k4IpXP3INsxeIfoQhzR
         4IDlkDz35UghAuj4BLvxPZdVrOKkVdlBn7//Y2YEM9jN8V9ibjzzOl1IgK97UgUrqzLj
         ahQw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796205653; x=1796810453;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=2bVOrgs5Zl4ucRESL16mlRsLil/eixeda0adubL6cMM=;
        b=aPTx4YC+wSBEb5C4vnKZDOmw/4ZCk59B12SFd+cQb6i8yns1+CD8620AeUFCa2yJwz
         vKTLVIMLnzOSa7PN6Ape0pBms21CE8wGRZ/IPnwn826YPvZLLz1md4Q6Tma/l2Ad/J37
         KzPVkqd0HPE4tIpzYFw9gfVXAPZxFWFU1S0o0YfNHJS1mfOdvV6hHGKxgcjFC1M7P1mq
         j9xDkULFp52mSDxmxeWP51VFab2b3FBD08xBvd/KxYNwETUztIbbccAg4ERs/jwMxPHW
         mMmB/2Y0lgykrcB3E6F9LZOviTNZZMXnuvbo7bLzkXvIugzyRuQT/hcj2EZeSqhpkY+z
         PZvQ==
X-Forwarded-Encrypted: i=1; AL+hErFNs0vn2iZYJpHWyfG294WxybMoexKrrCOPfXDGwpLAxX4lgoYKPB2tulVPIdHuD+eHcFzLHb4o9GgipxMCHgFT@lists.infradead.org
X-Gm-Message-State: APuU4Z+tx88ZwVzu1FSHnNdkko7c6YiW04Ecf0eSrA26E+/qfNoVrAzP
	yhUyCXzpZgSbomBeTWm+yPTHlJNTKBZvaY1WIU5Ui0/POsSUtqjqq0DDe+8D9l3OhA==
X-Gm-Gg: AZFdTZdbXQxHc98GBY42xpcA8owYno628OhYc15ipsvuIZh5ngxMV9xSWqErT9wCL47
	LLU9o3MVD0ZDx9yuw+ABzDZq+w1/KfpDuFeIM/6L7r5WUYcNMZPm+eY7QkcFryN+/iWoXhl1YZh
	MFwhgqKLWAmgkE291vIaKceIKWucHFJZTz9puWCBK5LbaCNnmF9oZItf6IGoRxG7UeUgu8bxvn3
	JztzPzufGTaKuTDMuq3TokBHmVj+GNbBGYkmCfO41OekYJk+Y03W1KCgT1IxdEMvjutwlkGcE8Z
	GBKOmH35k88H1a2yeOUwPuyHohrhDGvpGlzNRGL8K6GxXSOy6xwwKfhepmWKTSSPm+/X+6XY0EW
	z/dPE1q/u1mwlWoa2z+YX3ZXXluRlJc1sTyKKPcoq8iDqw6uKOhq+eF7tDYWUGg27mJVYoigoso
	57UiQwgJobx/xCcHNx73MNCBkwryqTOYY2Hle9MuIo1Xt5y0NqEhGisO11IY8h6jC3b9tjCQgZa
	d9+puLM/dCK6Xc7z3LR1mcIL646Gx0eZm4dQLuhoPiNhPToar14sqsbGm34C3TA9K60dFmlwbRP
	VATfsn6mpmU88bBZumQGYeAYk/rMK0kxdVfVSY/tZNjTRJLvJsQEx/Td968lfsE3wcE5KqCPp4q
	srbK/nf+rtEzDZcW43xV+
X-Received: by 2002:a17:906:da0e:b0:c46:a72:e0c3 with SMTP id a640c23a62f3a-c513a84dd04mr2658000566b.16.1796205651971;
        Wed, 02 Dec 2026 02:00:51 -0800 (PST)
Received: from google.com (0.182.34.34.bc.googleusercontent.com. [34.34.182.0])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c51beef91efsm692933766b.14.2026.12.02.02.00.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 02:00:51 -0800 (PST)
Date: Wed, 2 Dec 2026 10:00:47 +0000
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
Subject: Re: [PATCH v3 8/8] optee: Add support for lendable-dma-pool
Message-ID: <aw_sT2Za4HvDFBDc@google.com>
References: <20261111110738.872947-1-vdonnefort@google.com>
 <20261111110738.872947-9-vdonnefort@google.com>
 <179578166371.172025.1170602724631713692.b4-review@b4>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <179578166371.172025.1170602724631713692.b4-review@b4>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261202_020054_877635_FA666C85 
X-CRM114-Status: GOOD (  13.28  )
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
X-Spam-Status: No, score=-18.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIMWL_WL_MED,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_IN_DEF_DKIM_WL autolearn=unavailable
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, Nov 27, 2026 at 05:44:23PM +0530, Sumit Garg wrote:
> > When memory is lent to secure world, fatal CPU speculative reads can
> > still occur while it retains a cacheable mapping. Use the
> > lendable-dma-pool API to unmap pages before lending and restore them
> > upon reclaim.
> > 
> > Signed-off-by: Vincent Donnefort <vdonnefort@google.com>
> 
> Thanks for all the rework, the OP-TEE changes looks good to me. FWIW:
> 
> Reviewed-by: Sumit Garg <sumit.garg@oss.qualcomm.com>
> 
> -Sumit
> 
> -- 
> Sumit Garg <sumit.garg@kernel.org>

Thank you for the review, the new approach looks better than what I had in the
v2.

-- 
Vincent

