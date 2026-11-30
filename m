Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9BD21606A31C
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 30 Nov 2026 06:33:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=qp1b66Ii;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=ahpdFeY8
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:Cc:To:Subject:
	Message-ID:Date:From:In-Reply-To:References:MIME-Version:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=eno7fhG3efsY4ihy35qnsOykCTFGyk87HNxa5xTo020=; b=qp1b66IiY7cd+Nv2Eq1mox+805
	P31ojCBOv7qYnoowKx4xzeA5v5n8d4PVXmuSEDToJV9QxSqPRx3txT09/VjKvgvunlGuVFNkQRI2j
	460IUWpWDGJ6KnCy7uFz4svJ7Bpvbft8YipDIZbRGOKJeVa8oHr+fozVIcKKPk3uhLeIdveVD9+b8
	1v97TIrCSEA48I9Nq4TNqLJuxB/xEge0zHA19S+P4TSgTfcThIITZ+XW0YgVHQNTxRJ0x/ddGGqbo
	dbAEgvEFrApuqsB3X4lr9uppxvUYHpIId1RNReyd8UCJdV21rfFdPdMDCUSimAWi4/8p6wq2L3vtc
	v0ZiGgSQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXuxU-00000003R0b-0Jrl;
	Mon, 30 Nov 2026 06:33:52 +0000
Received: from out-159.mta1.migadu.com ([2001:41d0:203:375::9f] helo=mta1.migadu.com)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXuxR-00000003Qyy-0Hra
	for linux-arm-kernel@lists.infradead.org;
	Mon, 30 Nov 2026 06:33:50 +0000
X-Envelope-To: linux-arm-kernel@lists.infradead.org
DKIM-Signature: a=rsa-sha256; bh=eno7fhG3efsY4ihy35qnsOykCTFGyk87HNxa5xTo020=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796020425; v=1; x=1796625225;
 b=ahpdFeY8B6iynSO9MYp0LAvHqHGERtrOZfkx2kTMWfcNeDg7pZnDDv2idclnxLyGsaiJFd3Z
 5HuaAc7IIQRL1/zH/f5VGumxKhMXZQAh6JPGjn/Fw1wK9IvFjUpbo0n2EGhTpsKwDJWM3+t2ZiX
 AK5sluCGbYHcYG/SiqMys9cg=
X-Envelope-To: linux-arm-kernel@lists.infradead.org
Received: by smtp.migadu.com with ESMTPS id f3f702c98871d5f6;
	Mon, 30 Nov 2026 06:33:44 +0000
X-Mizu-Trace-ID: f3f702c98871d5f6
X-Migadu-Flow: FLOW_OUT
Received: by mail-lf1-f50.google.com with SMTP id 2adb3069b0e04-5c344fc3e3aso7194e87.0
        for <linux-arm-kernel@lists.infradead.org>; Sun, 29 Nov 2026 22:33:40 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErE1hW6EoVuqoAwaAMlYPOOk0deTdKuSVjREtdJTTdW+5aaBlnW/Ub9RtIPEsqQaCwV7u7wF61DrpzCymtrIB59Y@lists.infradead.org
X-Gm-Message-State: APuU4Z8Bp6maAjVc93BDyYessDnZNOVc+eEtcXvxwr2aUhc3aBP1baAY
	Np+jsvsFE/mIqZWFQXt53EEUe8T/EgUVWZFZyKmvcF1Wb4shgOgZMXv7O292Rpz5LVPdDPPvxxr
	KfKejxhygznk/W9JjG2umWO0qnPw9eexNGebFFbo8
X-Received: by 2002:a05:6512:158d:b0:5c3:36c0:8a91 with SMTP id
 2adb3069b0e04-5c336c08cd3mr251875e87.7.1796020420050; Sun, 29 Nov 2026
 22:33:40 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261127120623.891129-1-fuad.tabba@linux.dev> <20261127120623.891129-5-fuad.tabba@linux.dev>
 <87jylwne6p.wl-maz@kernel.org>
In-Reply-To: <87jylwne6p.wl-maz@kernel.org>
From: Fuad Tabba <fuad.tabba@linux.dev>
Date: Mon, 30 Nov 2026 06:33:00 +0000
X-Gmail-Original-Message-ID: <CA+EHjTy1YEo21AZ2UAwe-X6ygca_Qb7pnbpe0DMQmMzRSTHMRw@mail.gmail.com>
X-Gm-Features: Aa3M54olUe76ipBZ2ytc6qtAmbZ5SXicGzSHuzHJntz7km8-GeaF7SyShKRq_jk
Message-ID: <CA+EHjTy1YEo21AZ2UAwe-X6ygca_Qb7pnbpe0DMQmMzRSTHMRw@mail.gmail.com>
Subject: Re: [PATCH v3 4/5] irqchip/gic-v3-its: Zero ITTs reused from the ITT pool
To: Marc Zyngier <maz@kernel.org>
Cc: Thomas Gleixner <tglx@kernel.org>, Radu Rendec <radu@rendec.net>, Zenghui Yu <yuzenghui@huawei.com>, 
	Lorenzo Pieralisi <lpieralisi@kernel.org>, Steven Price <steven.price@arm.com>, 
	Suzuki K Poulose <suzuki.poulose@arm.com>, "Aneesh Kumar K . V" <aneesh.kumar@kernel.org>, 
	Will Deacon <will@kernel.org>, linux-arm-kernel@lists.infradead.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261129_223349_390966_A3E7743F 
X-CRM114-Status: GOOD (  18.28  )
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

On Sun, 29 Nov 2026 at 10:06, Marc Zyngier <maz@kernel.org> wrote:
>
> On Fri, 27 Nov 2026 12:06:22 +0000,
> Fuad Tabba <fuad.tabba@linux.dev> wrote:
> >
> > Commit b08e2f42e86b5 ("irqchip/gic-v3-its: Share ITS tables with a
> > non-trusted hypervisor") moved sub-page ITTs from kzalloc_node() to a
> > genpool. An ITT freed back to the pool goes to the next device as the
> > previous one left it. MAPD is then UNPREDICTABLE: "When V == 1, the
> > specified ITT does not contain all zeros" (IHI 0069H.b, 5.3.10).
> >
> > Zero every ITT that comes from the pool. The ITS then no longer needs
> > the pages added to the pool zeroed, so drop __GFP_ZERO from their
> > allocation. A pKVM guest shares each new pool page with the host,
> > though, and pkvm_set_memory_decrypted() doesn't zero what it shares, so
> > the host now sees that page's old contents.
>
> I really don't see what this pKVM comment adds to the reasoning, and
> it reads like an AI leftover. By definition, if we don't zero the
> pages, we see the old content. If pKVM needs to prevent this, it can
> do it itself, but that has nothing to do with the driver.

I'll drop it in v4.

Cheers,
/fuad

