Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0F961606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 21 Dec 2026 19:21:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=pCbv7sms;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=NHB23N6r
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:content-type:
	Content-Transfer-Encoding:MIME-Version:References:In-Reply-To:Message-ID:Date
	:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=t9kcnjTN2P82/9LffSnHO+YySouivuJnZjAKDyGwOqo=; b=pCbv7sms2ecA0OiLHSOFGaglvm
	EukO+5Gpq659w20Rwe6diorTr+HOG88TnMJ2D2l2nJT6RSu0XR5ljRapj3GCrtvD1Qoaj/hfNFZGy
	lObm5LRmfDM1dguUhyfeQV/E7V0PXwUlb0cX3Z7QQZ7bQXhJX+t97m/88DiWlApRQxd3Yg7f5qXAp
	yaM9plbgMFz5mbVHHDLdd2zADdEozvgezey+hbYWwiuVMBFEyBxlufQLyGBcfGs5Hrj4PgutWpHIv
	W4p6MkXXEtnXrpTG6vRjypUU5/G4BfRND5tcZrB86sAQll9tWapNQgHo0C6kYy5DoyEJZwHoE4Nvd
	dH9AviOg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfiwz-000000095gc-1NhN;
	Mon, 21 Dec 2026 19:21:37 +0000
Received: from us-smtp-delivery-124.mimecast.com ([170.10.133.124])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfiwv-000000095g9-2qZH
	for linux-arm-kernel@lists.infradead.org;
	Mon, 21 Dec 2026 19:21:35 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797880891;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=t9kcnjTN2P82/9LffSnHO+YySouivuJnZjAKDyGwOqo=;
	b=NHB23N6rxFVxu+QXTQdA5oz44e5Ed8j5QI3LMEAFZdk4rd/LeLf6KAuBd2IMaSOGjrvqLX
	qdhkZuDqoqgyjSM4ZeYEOBUs4+EvZXiyXgX+sG/Dc1r7bH0EWtk3fN5ijG/jhphSkTwa2f
	97AWbmDKCwjQTDzEhAxLlc+00hEG0rI=
Received: from mail-qk1-f200.google.com (mail-qk1-f200.google.com
 [209.85.222.200]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-79-LpQXoyGZNcyOg-F37KOETg-1; Mon, 21 Dec 2026 19:19:28 +0000
X-MC-Unique: LpQXoyGZNcyOg-F37KOETg-1
X-Mimecast-MFC-AGG-ID: LpQXoyGZNcyOg-F37KOETg_1797880768
Received: by mail-qk1-f200.google.com with SMTP id af79cd13be357-94c91069873so956378685a.2
        for <linux-arm-kernel@lists.infradead.org>; Mon, 21 Dec 2026 11:19:28 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797880768; x=1798485568;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=t9kcnjTN2P82/9LffSnHO+YySouivuJnZjAKDyGwOqo=;
        b=bUGokRHnb7Gx2pFCWQ2wpQy+O/qU7YMCG2TN3ziiU98mcBH6NUOtrpq2qE71Ge8s+h
         +C88A+/MvIN5RTkEE0u1XUcOSpdzLQVjhWZKUBXLGSA7XqLNVVMpPHUCpY4uYpUl9NM+
         Qm5jtG/eZq7KEBsawuAbcGJxQu+4HDceXT2+3/u94ZdWfUv1G5hxRexAKCeB0omPez9n
         yeElYySQqmujqqgxt+aKgustHzd3MCSGPpAaJyD/pvbFIiaV8klh/WJjMxuvh7iz2mXd
         NPPWdZxrDlOZKOpmK3Rm35XfQtBLBtmWVIG4dvf7UjZiHsyNESaYG7R/lzf2R5M+mfu2
         o9Bw==
X-Gm-Message-State: AB4q+uGf41SdOUKyqHAz3JnUdfVGkusfo/3pkQuqzbQGyzLbb6TqAAq9
	o/UeNmojQi7b5amOMgl33fQQrU+GZGp6BY6evO73JHDe7OjHWwStT/ugeIEwq1B9P6HP8DWOzKD
	mpuGasKeKD2TCbgkhDtLKMHOY5bvqbAAOudpDGu6LTmnm7CyYZKd2vZL8e8snDYQeGKEXrEsIPx
	NuN0a+tgrPePY=
X-Gm-Gg: AZFdTZffVdkK0pGYpNVVfiQGygl82nUSKZswTHwJpm3PQ1DULUDSRYqRxg9K5JbFgff
	43/dTxfb2oMD+y0TF07eEfPvHQr7J6FHGm97PURKzsEMqk61o15yp2bCTMrhg0zB2EY2KBMkgNy
	JkGX28EE8zrE4P9lyaoAc4g1KXOPBXuoilc/S5U2ZWYFEM/tAIDZHU+upw/bpu4+8iDWiuzRje0
	LLYARZlI1DCY4M2Ozz+d31s2XvJ30jtuy0xGkmtnzBGjcP6wFfpk9vXnKFuZ4HWYMZN6MU88kJ+
	fahoabLN7tfYwaDOS3SUZ1PiWe/JOag2dT7v1Vdd7kvwH5dM7psukp+ungpGkf2x56JL8xGAZVH
	8JYKetBq9HtTRnrpfGnJG2qCl7W/lOlelEGfZTOlilnGuP2w0Nar5t1TRxm84q5yj+vX5VT1jGn
	c7j1T9fSwvzcLw
X-Received: by 2002:a05:620a:440c:b0:94c:b08a:29ec with SMTP id af79cd13be357-951d99afd7emr1490566285a.11.1797880767730;
        Mon, 21 Dec 2026 11:19:27 -0800 (PST)
X-Received: by 2002:a05:620a:440c:b0:94c:b08a:29ec with SMTP id af79cd13be357-951d99afd7emr1490559485a.11.1797880767084;
        Mon, 21 Dec 2026 11:19:27 -0800 (PST)
Received: from luyang-thinkpadp1gen7.redhat.corp ([2607:fea8:9625:7700:a169:39fb:dc89:866])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-951dfbf101csm631090785a.32.2026.12.21.11.19.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 11:19:26 -0800 (PST)
From: Luke Yang <luyang@redhat.com>
To: Ryan Roberts <ryan.roberts@arm.com>,
	Anshuman Khandual <anshuman.khandual@arm.com>,
	Andrew Morton <akpm@linux-foundation.org>,
	"Matthew Wilcox (Oracle)" <willy@infradead.org>,
	Alexander Viro <viro@zeniv.linux.org.uk>,
	Christian Brauner <brauner@kernel.org>,
	Jan Kara <jack@suse.cz>,
	David Hildenbrand <david@redhat.com>,
	Dave Chinner <david@fromorbit.com>,
	Catalin Marinas <catalin.marinas@arm.com>,
	Will Deacon <will@kernel.org>,
	Kalesh Singh <kaleshsingh@google.com>,
	Zi Yan <ziy@nvidia.com>,
	Jirka Hladky <jhladky@redhat.com>,
	Nico Pache <npache@redhat.com>
Cc: linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	linux-fsdevel@vger.kernel.org,
	linux-mm@kvack.org
Subject: Re: [RFC PATCH v4 1/5] mm/readahead: Honour new_order in page_cache_ra_order()
Date: Mon, 21 Dec 2026 14:19:24 -0500
Message-ID: <20261221191924.2189682-1-luyang@redhat.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <fab67b6d-59b5-496b-a25a-5da62f2f41dd@arm.com>
References: <fab67b6d-59b5-496b-a25a-5da62f2f41dd@arm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Mimecast-Spam-Score: 0
X-Mimecast-MFC-PROC-ID: VlkoUoWhPRDzcyUwkxlCd0BzNYHpVZUmgSlXAFc9dU8_1797880768
X-Mimecast-Originator: redhat.com
Content-Transfer-Encoding: 8bit
content-type: text/plain; charset="US-ASCII"; x-default=true
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261221_112133_803589_A8097304 
X-CRM114-Status: GOOD (  11.25  )
X-Spam-Score: -2.8 (--)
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
X-Spam-Status: No, score=-10.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 05/05/2025 14:00, Ryan Roberts wrote:
> On 05/05/2025 11:09, Anshuman Khandual wrote:
>> I guess performance wise this will be worse than earlier ?
>
> Maybe, maybe not. If higer order always gave better performance then we
> would always surely use the highest order? Order-0 is a bit easier to
> allocate than order-2. So if the file actually isn't being accessed
> sequentially, allocating order-0 for the cold cache case might actually
> be better over all?

Testing the pread_t100k and unmap_rt128k libmicro benchmarks reveals a
regression of 10-37% on x86_64, across five host types. Both tests
re-access the same region (under 128KB) and never reach a readahead
marker, so the page cache stays in order-0 folios.

pread_t100k, 1 thread, usecs/op (lower is better)
unmap_rt128k, 1 thread, usecs/op (lower is better)
good is the parent commit, bad is this commit

Host                    Subtest       good    bad     delta
----------------------  ------------  ------  ------  ------
AMD EPYC3 Milan-X       pread_t100k   1338    1840    +37.5%
AMD EPYC5 Turin         pread_t100k   1338    1840    +37.5%
Intel Xeon 8351N        pread_t100k   4025    4765    +18.4%
Intel Sapphire Rapids   pread_t100k   3587    4206    +17.3%
AMD EPYC3 Milan-X       unmap_rt128k  5411    6618    +22.3%
Intel 2S Xeon           unmap_rt128k  9632    10622   +10.3%

Note that these are microbenchmarks of a very specific situation, so
they amplify per-op overhead and likely overstate the impact on real
workloads.

Luke Yang
Red Hat


