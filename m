Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E957C606A68F
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 10 Dec 2026 02:30:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=lfL9jzf1;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=tGwDuzpi
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:MIME-Version:
	Message-ID:References:In-Reply-To:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=YL2GozmJYGu14OZ/LGh3fbrEBpWtG3RjLJY5lYP52PI=; b=lfL9jzf1wu2yRRndRICncQHIu1
	NPmtrPhxM5E+Efs5YmbiPs4yQ81IvyrzDpj3XPAVQZBaZ9YNgwrkpoImjwXxDI9klHvNmhmAqBsQE
	MW9xCKJHWKm4sE7uXtghC06o83UwQr8yjF7FKP0Ipkg/Td1sNx0fmD826bEqDy/TKlUr8o27lb/Py
	nn9Pus/g8Md+BTksph9zXyCP3iEefnho5acwhSPD3ExTs2ExxhMWSw7kz1D6jIEtmlmtlh0rFIZyI
	gAhNcV31VCmDtTg+XBzP/LRaQSulxTuHSg1RXig0ZMoYG1bSgS4+MJK4V3oOAGtHlf2AF/oPQrXp5
	QOG+s2CQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbTvR-0000000Di2E-2t5Y;
	Thu, 10 Dec 2026 02:30:29 +0000
Received: from mail-yx1-xb136.google.com ([2607:f8b0:4864:20::b136])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbTvM-0000000Dhxx-418c
	for linux-arm-kernel@lists.infradead.org;
	Thu, 10 Dec 2026 02:30:26 +0000
Received: by mail-yx1-xb136.google.com with SMTP id 956f58d0204a3-67da564d9f2so245197d50.1
        for <linux-arm-kernel@lists.infradead.org>; Wed, 09 Dec 2026 18:30:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1796869823; x=1797474623; darn=lists.infradead.org;
        h=user-agent:content-disposition:content-type:mime-version:message-id
         :references:in-reply-to:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=YL2GozmJYGu14OZ/LGh3fbrEBpWtG3RjLJY5lYP52PI=;
        b=tGwDuzpikd7w+h8vsvZcxoFxFTpbr/qKl++vGU/YgIv7pEq5RxiWbG3A6d4ZAdmnD6
         jFUvRpT8Cn4CDCLObb8quzVZFMfPmsZ88h00oBJ2NZDA1ptlVba6vrxf5MdPcipIQ5JZ
         e0sUwcmT3pQBxPQGOyFHOmc50u9pFLVXNYqU8=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796869823; x=1797474623;
        h=user-agent:content-disposition:content-type:mime-version:message-id
         :references:in-reply-to:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=YL2GozmJYGu14OZ/LGh3fbrEBpWtG3RjLJY5lYP52PI=;
        b=BzBNOqPIOuWs5TmrmQHiFuZ9ydOJAES3/DVC4smVt+tJCgrlFmkCvSla5L1wV3QNKt
         jmAclZ6yO4dmjvoZ2yY06L3OLtB9Ms9GZLENl4h0izlYooI2eGBI8M/0zFXmFaZ4AI2g
         nHkNWbLVXvpAQqe7hhNEp/6AM+HugVkZOYheltjGsY8mfRUq5j8G2DzNkYqz6hobF1dT
         2hLgIYWI9vLNAS0xNQiNhJ94gWfrhG26ndBeP9K0pdL78pK2PliPOjZqsvOuEUgha05i
         qF7V5IF/Z2VCb32AdIRbT1sR8dT/HQFLpIkEYHdI3Eyse6HxRkBWZs0cWbj1nusMYf+a
         nA5g==
X-Forwarded-Encrypted: i=1; AL+hErFkhmr3+E7J4gLhxz2u0S5tiwLMUOpIh//Y3hm9xtQKG7fySBxc5KO+mqtuE6J0Z10Hwi/ad9sQqQwFiAPiuXcL@lists.infradead.org
X-Gm-Message-State: APuU4Z+nq4bxLjPWR6ZR8wzH7/9oLK7IgRI4qGR2bPMlzo2RDiu9Kqnw
	eGGTjMvuMb7JAZruXTZiQNlnQmoKKgKQtuHVWXxgFpPDOE1HKuAJziZV4RWdEqa1vKk=
X-Gm-Gg: AZFdTZeESkDDFwrPgh42G55a/3tpaPUdmAr1C7Su3X0EVcmtTRGUZYwX2HuU3jVQ5/n
	ejelTaguMRxHfxSl3A/6pa7Psy/2HhGqZYcv7Z8eAfKdIzlptshDqW735anZUBkfUYWcRm/zyvC
	zn2TcgQkexu/L9yxCAbMRsTRBKMbR0HjZOIUxU21brJmUb4LM7f5Fr9tt/7uPVDry87RMMYRObh
	efCbjq2IFfi1b52fqSjStfPsNKD1ygooynYr/z7jllMXuj5wfxR8p4hpFAqZ0mPObch/8NA1kIF
	UyZRNSr94Hg7DyYaB8w5EKcLKkvHgRMinFc5BG95AcsfksDKSNAjLctNvCjjudKd7/kSUeFGvaL
	iEbDMk+mjRetVAJ+PT9UaeCVb9tZjldsDC/qt453vpGDDFc7/CHa05YUz49+TJpSMYq0f8PMhiS
	8ARse/ZJk9hU+bMYwkrzE7lZhZqTR3DDT2a9Vva11ek+CbpSIsv4qdjCa4/J5qVMCWqP73jJlXr
	rPb+vXXXVIB3FS7NwI9YV7IivbWxOaF9dxpZOkZn2MhDALadxDDWLbFPsVJzrnbL27Fan363OMM
	zMVPmEOiUgvwqDLhsK+8bIMxrYi9xjdERArbXAhVtUmHtjAaTO/e14yhg1PqhwlU25lrOiiW9fP
	IVTfUAtoM3yrLmEtLXsD5DzStNDM+Vei0J8sT7VillYCXSnLB0i2sIHNLana5+xqEqvQeCyjwwB
	mHll0NzUcXh22FsCiSxv0LmlNfvDskmGYojwPdqwC44X24BNIKp6Dof1divdyyZ9gOfG3kEaEPn
	fGnFK013NE1epeseVQn
X-Received: by 2002:a05:690c:5:b0:8b3:416:b1ae with SMTP id 00721157ae682-8b735aa522fmr24156457b3.16.1796869823410;
        Wed, 09 Dec 2026 18:30:23 -0800 (PST)
Received: from localhost (c-73-207-185-9.hsd1.ga.comcast.net. [73.207.185.9])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b736675752sm18635797b3.16.2026.12.09.18.30.21
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 18:30:22 -0800 (PST)
Date: Wed, 09 Dec 2026 21:30:20 -0500
From: Chris Down <chris@chrisdown.name>
To: Mukesh Pilaniya <mpilaniy@redhat.com>
Cc: Catalin Marinas <catalin.marinas@arm.com>, Will Deacon <will@kernel.org>,
 Mark Rutland <mark.rutland@arm.com>,
 Andrew Morton <akpm@linux-foundation.org>, Baoquan He <baoquan.he@linux.dev>,
 Mike Rapoport <rppt@kernel.org>, Pasha Tatashin <tatashin@kernel.org>,
 Pratyush Yadav <pratyush@kernel.org>, Nick Terrell <terrelln@fb.com>,
 David Sterba <dsterba@suse.com>, linux-arm-kernel@lists.infradead.org,
 linux-kernel@vger.kernel.org, kexec@lists.infradead.org
Subject: Re: [PATCH 3/3] arm64: kexec_file: support zstd zboot images
In-Reply-To: <20261209-zboot-loader-v1-3-a2965470b6f1@redhat.com>
References: <20261209-zboot-loader-v1-0-a2965470b6f1@redhat.com>
 <20261209-zboot-loader-v1-3-a2965470b6f1@redhat.com>
Message-ID: <axoOvAk5RNbx4Qly@chrisdown.name>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
User-Agent: Mutt/2.4.3 (cc9e3943) (2026-10-09)
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261209_183025_040106_AD777D1C 
X-CRM114-Status: UNSURE (   8.87  )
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
X-Spam-Status: No, score=-8.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Mukesh,

Mukesh Pilaniya writes:
>+	/* Uncompressed size: payload's last 4 bytes (gzip ISIZE or zstd). */
> 	isize = get_unaligned_le32(payload + payload_len - 4);

This is wrong for zstd because the size is only in the frame header:

    kexec_file(zboot): Implausible decompressed size 3460855772

>+	if (in_len <= ZBOOT_ZSTD_SIZE_LEN)
>+		return -EINVAL;
>+	in_len -= ZBOOT_ZSTD_SIZE_LEN;

For the same reason, this cuts the end off the frame. You can probably use
zstd_get_frame_header() and fall back to the le32 at payload + payload_len
for older images.

Thanks,

Chris

