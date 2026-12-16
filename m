Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AC542606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Wed, 16 Dec 2026 05:23:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=D4YAAPEo;
	dkim=pass (1024-bit key) header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=Pu9rx/iI
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:
	Content-Transfer-Encoding:Content-Type:MIME-Version:References:Message-ID:
	Subject:Cc:To:From:Date:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=6Fq+yq2e97xg3U4YUUJHwWxCiY7lGdFu1VZbrkbu93E=; b=D4YAAPEo2XlVxdaBL5Oh0mnvER
	KjUyzIknXf/XYUnojOKQ+LqUo3OtiCN0nn8MTjGSi/gRpH6b8JX+8tU9cJzfBOcTI94GYSSWow+YZ
	vfygC1kkxRGH+vLK/Z00TQec1tJVBHugQinvjZMY8I3Wyc06e41FDW3bGugMUpz4+Qg4H0FCjAbZt
	tOGyum3d6IlPjq1uU4hIRflduqL7uYJ7SCDbedG4A653+MgEvMXuDAy9N+F2F6GtwCEqB5qQBCOVU
	KNLPFEh5arop78qfedY5sWrG5qRfYYhJJd+SM0SXR5id73D6w1ssJgUs0C1kirCV/uul/A8WX9MWi
	A9cI30vA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdhUM-0000000CT1G-1T06;
	Wed, 16 Dec 2026 05:23:42 +0000
Received: from mail-dl1-x1229.google.com ([2607:f8b0:4864:20::1229])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdhUJ-0000000CT0a-3Q9w
	for linux-arm-kernel@lists.infradead.org;
	Wed, 16 Dec 2026 05:23:41 +0000
Received: by mail-dl1-x1229.google.com with SMTP id a92af1059eb24-15ea896ddc8so1933830c88.0
        for <linux-arm-kernel@lists.infradead.org>; Tue, 15 Dec 2026 21:23:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chromium.org; s=google; t=1797398618; x=1798003418; darn=lists.infradead.org;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=6Fq+yq2e97xg3U4YUUJHwWxCiY7lGdFu1VZbrkbu93E=;
        b=Pu9rx/iIFUJORraBkqdojVGdl3XC2OzW1JMAl4dXGMXzhNnV3yu9CYXHjxmDkb8sfT
         7lNWNkN8IS4kq4wBSUwuMZOecZ4vU/pL5moA76DJNEDHAYgPRZPcbwxvAKBJiuX8/Epz
         5eHtEfheRvSxIBStDE6HrXuPg+z4o6zwBa0Ik=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797398618; x=1798003418;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=6Fq+yq2e97xg3U4YUUJHwWxCiY7lGdFu1VZbrkbu93E=;
        b=kQ6ocHXO0A7NsDo3yoJiQIKiPPlQPfOo6mn3vaAe2h2wJLrlPIinS8d+gYvn/QXUI/
         xavejqSKw4O1p1WHyBhmpvbvSH9n1tTgDYSWOfCJ6nEBYBTw/wV2cTSpY3DznP5ynA0l
         urhRh+6iLVmEBePNdruXR32j2N8+MOVdyCMlpBFseSstJvVax8PFMyi6FmfxGaHgvvf/
         4TPfqGaIel26FWtRytSzsmTQp1qxd7up7CfiXbjzY/fciJDJ6oc9bnx+lgU7ZDremAN3
         rGkxJU86hGg7XLgtpXrLf4quB2Yi0hjeV403Q53bSoJ53kw978J0cYF/DlW/G4UAkpLr
         ONNQ==
X-Forwarded-Encrypted: i=1; AL+hErFDeGAESxbJGOs/VzK7LuxGZyqGuK8oJRNJeQ4l+yyJ5h9AcH+VDLIwH4gkpukFICKO/4gIiiWyxAdCzW6ACyzb@lists.infradead.org
X-Gm-Message-State: AB4q+uGKsXUSeYVQy3gbauu32pTudJz6ZGryYbGUWheZr7RM2fYc6ywk
	5RyibQZ0vTvuchJPeRg8xcZnoMiC4O3aQsO68bAFTSZ24kalpTMivTr9ShcZ9CQNvw==
X-Gm-Gg: AZFdTZfoJ8lCYZHcggpXbLyOqKazABc3DqBF2QJ3y8clQ25os3cf8E3XvdbGzhkAQmt
	866Qa4WRMzmUTgucEMrD5EUYSgtdZWhFbWyJbTR5M/Tt8thko6W6aiI31fW0V1Fv2CsQ2jV6JHC
	aURasZigXNNUPis/fUj9SQgVDCQfYvdZ3fKK5531zwET4sSAvEZO0+uGKgIak6atxx6uBSdVj42
	KtDJqBB+chjEG3GUEe9fJ4/4F2Y9LrmLZJYqJi7HXi8nWW3JYJyW2oN7DlkkxTqMXvyAa8F2VcF
	1n3glFv+p5zMS7Zaql+stPjTV3l+zFQGToeXL/VHR+xsltElB1EsjLIbCASRINFZZffI1zF49ZN
	HlegIVFxk9YkwdYLz1AeaCxIeyZj1HZVpgG5u0Wd/YBPb25BVquffWL0ItaFwkanuaOdnbp33Dv
	uQ0wSWcZLL/uLLcGACWJH0SA1vrW0sBcqJNpAsvha9Lu1iTBus2aZxi5V5wkNFg9d9VLSvrI070
	h46oI1F5C868978nSqoHvFYAFNm4O4R0V1A2Aakz1eqLoGFhdtfcRoKysq9yEJxi5WVpMsP3F23
	uju0s7cijtZMvZC8Y63isSNm/tPsc6vgfgmjyov32QPQ1l/1eLIDXgLBn3+VmPHB2FvyYMhbs78
	NNMAEMablVhCkAA==
X-Received: by 2002:a05:7301:5f04:b0:389:cb97:4b9b with SMTP id 5a478bee46e88-38a576009admr1364330eec.5.1797398618382;
        Tue, 15 Dec 2026 21:23:38 -0800 (PST)
Received: from google.com ([2a00:79e0:2031:6:ae99:68d9:847:1034])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a41a682d0sm10087341eec.27.2026.12.15.21.23.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 21:23:37 -0800 (PST)
Date: Wed, 16 Dec 2026 14:23:32 +0900
From: Sergey Senozhatsky <senozhatsky@chromium.org>
To: Barry Song <baohua@kernel.org>
Cc: Hongfeng Chen <chenhongfeng0212@gmail.com>, 
	Andrew Morton <akpm@linux-foundation.org>, Chengming Zhou <chengming.zhou@linux.dev>, 
	Jens Axboe <axboe@kernel.dk>, Johannes Weiner <hannes@cmpxchg.org>, 
	Minchan Kim <minchan@kernel.org>, Nhat Pham <nphamcs@gmail.com>, 
	Sergey Senozhatsky <senozhatsky@chromium.org>, Yosry Ahmed <yosry@kernel.org>, 
	Wenchao Hao <haowenchao@xiaomi.com>, Wenchao Hao <haowenchao22@gmail.com>, 
	Hongfeng Chen <hongfengchen@xiaomi.com>, Chris Li <chrisl@kernel.org>, Kairui Song <kasong@tencent.com>, 
	Kemeng Shi <shikemeng@huaweicloud.com>, Baoquan He <baoquan.he@linux.dev>, 
	Youngjun Park <youngjun.park@lge.com>, linux-mm@kvack.org, linux-kernel@vger.kernel.org, 
	linux-block@vger.kernel.org, Catalin Marinas <catalin.marinas@arm.com>, 
	Will Deacon <will@kernel.org>, linux-arm-kernel@lists.infradead.org
Subject: Re: [RFC PATCH 1/4] mm/zsmalloc: add zs_free_batch()
Message-ID: <ayIfzGPpvuSbJUDM@google.com>
References: <20261211072047.1868714-1-chenhongfeng0212@gmail.com>
 <20261211072047.1868714-2-chenhongfeng0212@gmail.com>
 <CAGsJ_4wZFARtw3rNtqCbN7dzt=vPUeM3sWeLfLz-hGTg4+Q18Q@mail.gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <CAGsJ_4wZFARtw3rNtqCbN7dzt=vPUeM3sWeLfLz-hGTg4+Q18Q@mail.gmail.com>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261215_212339_882361_EED2B822 
X-CRM114-Status: GOOD (  13.19  )
X-Spam-Score: -0.3 (/)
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
X-Spam-Status: No, score=-4.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FSL_HELO_FAKE,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On (26/12/15 06:29), Barry Song wrote:
> On Fri, Dec 11, 2026 at 3:21 PM Hongfeng Chen
> <chenhongfeng0212@gmail.com> wrote:
> >
[..]
> > +       obj_to_location(obj, &zpdesc, &idx);
> > +       prefetch(zpdesc);
> > +       prefetchw(page_address(zpdesc_page(zpdesc)) +
> > +                 offset_in_page(class->size * idx));
> > +}
> > +#else
> > +static inline void zs_prefetch_obj(struct zs_pool *pool,
> > +                                  const struct zs_handle *handle) { }
> > +#endif
> 
> Please avoid this kind of microarchitectural optimization unless you
> have separate performance data to justify it. If it does provide a
> measurable benefit, it should be a separate patch.

Yeah, LLMs really like suggesting prefetching and I think we should
just ignore such suggestions.

