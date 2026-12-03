Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 53352606A32C
	for <linux-arm-kernel@archiver.kernel.org>; Thu,  3 Dec 2026 18:27:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=yoXtvbA4;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=QYkSWriH
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:Cc:To:From:
	Subject:Message-ID:References:Mime-Version:In-Reply-To:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=mvDJ4eBVE2HO8VRrQZnMKX6ipreCNaZ92Ao9d46hd8A=; b=yoXtvbA4QfJfPzbq8EwrHjCTth
	UVSqvb0FcL1BZlUKU+FUthc+7t3coL1/7+OzmjWhNQdw826UuzQ7sEAE4/1h6qvRIR/Ym1UMVZarE
	+q1Uh+5ofrEBkbIMOZCii/jKc7dmez1M97kXMGzQGdrUExyJHfhLyS05By6zGVMDlcj2+vOVoPFfX
	6LL+rPT9X6coUREmoquyVWPrrEXa0rt1KCUSE7UA5OJ8t+c5WfOGcc+38CTij+LWwb3tew0lK9SYD
	ARuKvMTwGp0Q7bzAgJz3Vb52R62A2dd1r4DwvUHyNy6ed3wUlGfU+voGntO8olyJcvrf3TakHcfWD
	2vKakr/w==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZBWF-0000000FZZk-3iSM;
	Thu, 03 Dec 2026 18:26:59 +0000
Received: from mail-wr1-x447.google.com ([2a00:1450:4864:20::447])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZBWD-0000000FZYM-1q7c
	for linux-arm-kernel@lists.infradead.org;
	Thu, 03 Dec 2026 18:26:58 +0000
Received: by mail-wr1-x447.google.com with SMTP id ffacd0b85a97d-4ab855a8c21so134272f8f.1
        for <linux-arm-kernel@lists.infradead.org>; Thu, 03 Dec 2026 10:26:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796322414; x=1796927214; darn=lists.infradead.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=mvDJ4eBVE2HO8VRrQZnMKX6ipreCNaZ92Ao9d46hd8A=;
        b=QYkSWriHyqKvlS5haFmIrH8+gjHewZgqG1YbQlXazmVJV34q94bR0HEDdKd5LZbscP
         YwSt/iBxCAOpJUbyMbnKvZ+og2pIaS4pdc/m00hhJJjLuDNEVcUAqWvcWJPkvET8UHDU
         U3XhlO3KdLbxC47B90qo5ftcAvM/m/FU/uORDfw3S7wNNViSWS0vZzK0hJpPzv62eiwA
         aNyiOjRVze8g+7FWwUJls0KdhOVboBsMPKdNURXKswSzArAjQRlP5PK80nMv1gEg+Oq6
         wCBgK/93Kz0XYgtCYGfxg/WUMCTDzkYhidSdlVLU9z/EQ1FMueXogcNvyfnMcu0B7K6d
         +a/A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796322414; x=1796927214;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=mvDJ4eBVE2HO8VRrQZnMKX6ipreCNaZ92Ao9d46hd8A=;
        b=xqGeQkMZDzU+bAnOxtVdjv/gix6aVgzlYM6IxC/JwqwqVYlmeeyipwWURt4feGKSGf
         VsWIHVD2bJHjPGSzYSrZI8rECMbblHg5YzIVdHzS2OEBExduknD9DR2pdLkC55MFh4JO
         uGyNQDMPE7y5x2X7xj828hEdkDlbl1DN00pjCCdxnf2e+DpZIE/GKl1EmenxakIp1nvb
         cr6/UlSkbDlc+CS7sLhGxofAfG3M1kxnw2rOCoS5GbLo59q2uv4MhbJjCLtJbBKY6jrI
         nbGcQl8thw84Tt74vwmgCiD29EEJA7dplf64dB72cw4y47iRhbO7ZmhR04HIOi24Dv6n
         FSEQ==
X-Forwarded-Encrypted: i=1; AL+hErFkEV/MmidLsVn80waxzkrKGLTw9m0f4WhhWYBIq4JM3CTivdh+hsge/jjQ5zMdiVaEChjrInTzAlm8SX6MMvWN@lists.infradead.org
X-Gm-Message-State: APuU4Z+gYIc53eHbhGbD+Z/TusUBgf9qf7VweW2xoK9MuWv5Z7NJB2TU
	yXLwq2NghdjPLbEVT6DZkqZqwY+lVwPcLm+LeXbw+BW4hu+UdmGs6iUrV/XgFK0MlTLFaaeTG0/
	qSPJdFYigcFi8WxW1Dw==
X-Received: from wrhm4.prod.google.com ([2002:a05:6000:1804:b0:4b8:1610:67ea])
 (user=tarunsahu job=prod-delivery.src-stubby-dispatcher) by
 2002:adf:e014:0:10b0:48f:bcdf:6f7d with SMTP id ffacd0b85a97d-4abb3c37b20mr66869884f8f.34.1796322414143;
 Thu, 03 Dec 2026 10:26:54 -0800 (PST)
Date: Thu, 03 Dec 2026 18:26:53 +0000
In-Reply-To: <20261115203413.eaa54fcba43adc22@chrisdown.name>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <20261110050202.529473-1-tarunsahu@google.com> <20261110050202.529473-15-tarunsahu@google.com>
 <20261115203413.eaa54fcba43adc22@chrisdown.name>
Message-ID: <9huza4mmnrte.fsf@tarunix.c.googlers.com>
Subject: Re: [PATCH v4 14/19] liveupdate: Add feature header to struct luo_flb_ser
From: tarunsahu@google.com
To: Chris Down <chris@chrisdown.name>
Cc: Pasha Tatashin <pasha.tatashin@soleen.com>, Mike Rapoport <rppt@kernel.org>, robin.murphy@arm.com, 
	maz@kernel.org, will@kernel.org, David Matlack <dmatlack@google.com>, 
	Alexander Graf <graf@amazon.com>, seanjc@google.com, jgg@nvidia.com, loganodell@google.com, 
	arnd@arndb.de, dwmw2@infradead.org, baolu.lu@linux.intel.com, 
	Bjorn Helgaas <bhelgaas@google.com>, oupton@kernel.org, alex@shazbot.org, 
	gle.com@google.com, pbonzini@redhat.com, 
	Andrew Morton <akpm@linux-foundation.org>, kevin.tian@intel.com, joro@8bytes.org, 
	kvmarm@lists.linux.dev, linux-pci@vger.kernel.org, 
	Pratyush Yadav <pratyush@kernel.org>, kexec@lists.infradead.org, kvm@vger.kernel.org, 
	iommu@lists.linux.dev, linux-arm-kernel@lists.infradead.org, 
	skhawaja@google.com, sagis@google.com, linux-arch@vger.kernel.org, 
	linux-mm@kvack.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261203_102657_500333_59FC8EAF 
X-CRM114-Status: GOOD (  18.39  )
X-Spam-Score: -9.5 (---------)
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

Chris Down <chris@chrisdown.name> writes:

> Hi Tarun,
>
> Tarun Sahu writes:
>>+	for (u64 i = 0; i < fh->header_ser->count;
>>+	     i++, fhdr = (void *)fhdr + fhdr->size) {
>>+		struct luo_flb_ser *ser;
>>+
>>+		err = kho_ser_validate(fhdr, luo_flb_ser);
>>+		if (err)
>>+			return err;
>
> I think there's a problem with returning this error as it is. For an
> unknown required feature kho_ser_validate() returns -EOPNOTSUPP, but
> callers of liveupdate_flb_get_incoming() already take -EOPNOTSUPP to mean
> that live update is disabled. pci_liveupdate_flb_get_incoming() returns
> NULL for it, so instead of panicking, PCI carries on as if nothing was
> preserved, even though those devices may still be doing DMA.

That's good point. After looking at the error tabe, Does -EPROTO sounds
good when kho_ser_validate fails?

>
>  From a quick test with an outgoing kernel hacked to set an unknown
> required bit on its luo_flb_ser entries, that is what happens after the
> kexec, in that the PCI FLB is never retrieved and boot carries on.
>
> Could you validate the entries once in luo_flb_setup_incoming() instead?
> They are all written with the same header by luo_flb_serialize(), so
> there's no need to check them on every lookup. Going by the code, a
> failure there would panic through luo_restore_fail(), like a bad
> luo_flb_header_ser already does. If the per-entry headers end up going
> away as David suggested, then this check goes away with them, of course.
>
As per the recent decision, collection entries will not have their own
header instead they will rely on their parents header. And this
validation per entry will be dropped.

Thanks
Tarun

> Thanks!
>
> Chris

