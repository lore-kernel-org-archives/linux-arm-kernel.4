Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 73FDA606A31F
	for <linux-arm-kernel@archiver.kernel.org>; Wed, 30 Dec 2026 22:30:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=j7Cvfmr1;
	dkim=pass (2048-bit key) header.d=crusoe.ai header.i=@crusoe.ai header.a=rsa-sha256 header.s=google header.b=HV8Oy8wW
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:
	To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=C9AWPrZ5v9yvOMO1b3N8vrQTNbdkW+SKqIOjxaMpld8=; b=j7Cvfmr1QDQfbw
	QzMixBTGwlkSvy7K6JuZgbIjBp/m4H50w7a3WhDh8zZisdqKJV+66SjKMd+rJTRp6ToLuX0r77Fn8
	FJGG3CZe5vp8JQxFLmgb5QjTWKLISMuuYAHS6SPNOoCry+/lnPVEOheMUr81HL7kaiPIWDa3WKSZH
	eo32SFCNc2Z6yP/MqtIHwa7S0T+l28kEx6ICqAxf3WNYZpsVREoIsgntasZzmiIb32Kobs9U3ixBC
	CLcoP/xJ8/AGat49Gm6bfB68YBvXhm5pSXgIuWd0x6cXMEEQlw3g12eyWGrWs3hgPZhVbP0hSWysE
	MeNMzseOdhhjRZ1m9dVA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xj2C0-00000006UnO-1aQf;
	Wed, 30 Dec 2026 22:30:48 +0000
Received: from mail-qt1-x82b.google.com ([2607:f8b0:4864:20::82b])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xj2By-00000006Uml-2Bz4
	for linux-arm-kernel@lists.infradead.org;
	Wed, 30 Dec 2026 22:30:47 +0000
Received: by mail-qt1-x82b.google.com with SMTP id d75a77b69052e-55ece5e9717so102251351cf.1
        for <linux-arm-kernel@lists.infradead.org>; Wed, 30 Dec 2026 14:30:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=crusoe.ai; s=google; t=1798669845; x=1799274645; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=C9AWPrZ5v9yvOMO1b3N8vrQTNbdkW+SKqIOjxaMpld8=;
        b=HV8Oy8wWj8u4YG3DnY+5T1RblFAv5P2PaZ8zURmGXNLs4/lfYTH0DJmLtCl8UJgdba
         68TWo9/Nn9Ungc0HttYLWBoo52EEP1bPaC1x3NrTX+UPLRVFKqts4fULogZ6acSQ/dZR
         2Fg+cfWAGBpN+2faZKyVYj2G0VeFn5jozw1ub9lHO6LSEjy0Or6SZAUT9vATSkYbkl6M
         HSciv/mU1Wbgl4ElMM9bhjiIIb2raOcKu1Gg9MQ7kpoXQCA28DVRkqT6/LVHjBiiKeL9
         fv0rtDuB3BL0HKpNHNDBXQ9WNdyS3G+HmtCG9T+wXHaDylF9L6RT+pA6oeNO9Zm7OPVY
         2jNw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798669845; x=1799274645;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=C9AWPrZ5v9yvOMO1b3N8vrQTNbdkW+SKqIOjxaMpld8=;
        b=Vas6fYJteR8iZpzr7IER048VjPdXI+ETNzc1b+XvQ7scz9LEFlYumKFiEE6DKjcgmY
         WdHv374ya6tN6DuO4n6AEfTq1KmkuIZBLSuAHiQrN258bNtFw98oGdnpkLgpO2Paf9w5
         a3qj6A7T6P7ZNpMTr/+4OEUHpen9+l4vI1KRlfXNDN+7kMk6Ndn5rRjTbkPAtiziYTlH
         Z2xqP0ZNHf0bY/FRcnALtHCs6PnynoGqOLk7aW7xIy3xxPpIarACrdgiUhU3hltC9l0M
         kBRFGgIR78joXqM9bSMjnDSmTqEQNAnbUPMtXw9wQFgM5O5QOpO5iLt/mkio1uk4fkun
         Cc9w==
X-Forwarded-Encrypted: i=1; AL+hErE3BGCQWDEALA0yrXHBUHK871plFzCDC3A9odpojuF5FJ58TtMOP3X3D7mHMmMzy0HvEwzXjIfwro/A3riUeKul@lists.infradead.org
X-Gm-Message-State: AB4q+uFC+ijMWGMUYXgeLwnEW0DmJuf4gS3uIZdazHHzPmvxoXASum98
	YwR1VMFM7J7zBPDzYi3LBZQ2Yogl2oClNF3ZMHYMqzALHvMdZJTKDQzz4xJtik9Uw6o=
X-Gm-Gg: AZFdTZe42BYks49PjmSiiW0yswBM686HPBVMcH5S5Rep55jH/HzMk/GCTHkwUMvg6tc
	XWVlMtEu5a8z+O3i6VWsawJ7VqA1FrBeXgT+BHDV/Vp7ZRsmQRbO9vdEWfY6KqAMsMaRSqy1XDe
	ZUZl7a09nnH9SNHzgmiNxEinjLthk4cgwjNSE0cs9Sg4GAenyhVZZwCa1ztor/uieEjczTFVV2S
	FlJCyu3v4vuDT4ANZLf2eQIDVk4PvYbaQKMabbvM39e6LvnarIhJr9uG/mc86c3bQJhw5kEQvKY
	dCdDMD2kJrHnswEWn9MkoezjOryNirxZ9+GoLxLu9gvPq0ouly2tbrphgzLnfnWIl5kJRe7y7xe
	VWrqv5z288meUZ7L/v94CdLcpAFfwGbMFHAS63X7CvI2S2LecKUcBx0t9OYlFtTQ3PF9k5Ty3ri
	UWcsNF7cc8Z04lTcrNXq0eMtFyeSIGOGGf/Wm2ZHVFScKanafIWcmrombEZ9SuFFs2ccixEZkE3
	PYXDIHqx8VxQIBkN1bM8p/uu86yU4KwRP8fjaajRu1pV8ROCmtrTA+eKdEYov77af0T0fb1AP5I
	fi1CZJjO8OjHXpkYGsqfsLFrW9lN/SqrTy3EJac8NzjfBYALw57C0zEkJt+uu8fr59pHHMRgCwD
	DkFbs9qfTTr3QD1kJoVVZEyGqQB8CZly7yn5zhwGp4PDTOUY0acxy8+yDprEFBA8b8/6geM87rg
	==
X-Received: by 2002:ac8:5fd4:0:b0:55d:31ac:d86f with SMTP id d75a77b69052e-5608c943a13mr412978121cf.13.1798669844770;
        Wed, 30 Dec 2026 14:30:44 -0800 (PST)
Received: from MBP-Krishna-Iyer.civet-hops.ts.net (bras-vprn-ssvlon3939w-lp130-32-67-71-96-89.dsl.bell.ca. [67.71.96.89])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-5606a6824a1sm274904391cf.23.2026.12.30.14.30.42
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Wed, 30 Dec 2026 14:30:44 -0800 (PST)
From: Krishna Iyer <kiyer@crusoe.ai>
To: jgg@ziepe.ca
Cc: Krishna Iyer <kiyer@crusoe.ai>,
	Robin Murphy <robin.murphy@arm.com>,
	Fred Griffoul <griffoul@gmail.com>,
	Guanghui Feng <guanghuifeng@linux.alibaba.com>,
	adrian.larumbe@collabora.com,
	airlied@gmail.com,
	alex@shazbot.org,
	alikernel-developer@linux.alibaba.com,
	baolu.lu@linux.intel.com,
	boris.brezillon@collabora.com,
	dri-devel@lists.freedesktop.org,
	dwmw2@infradead.org,
	iommu@lists.linux.dev,
	joro@8bytes.org,
	kevin.tian@intel.com,
	kvm@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	liviu.dudau@arm.com,
	maarten.lankhorst@linux.intel.com,
	mripard@kernel.org,
	oliver.yang@linux.alibaba.com,
	robh@kernel.org,
	shiyu.zsq@linux.alibaba.com,
	steven.price@arm.com,
	suravee.suthikulpanit@amd.com,
	tzimmermann@suse.de,
	wei.guo.simon@linux.alibaba.com,
	will@kernel.org,
	xlpang@linux.alibaba.com,
	Mostafa Saleh <smostafa@google.com>,
	sjpark@crusoe.ai,
	yshi@crusoe.ai,
	schakrawar@crusoe.ai
Subject: Re: [PATCH v4 00/33] iommu: Add iova_to_phys_length() for efficient contiguous range queries
Date: Wed, 30 Dec 2026 14:30:40 -0800
Message-ID: <20261230223040.13932-1-kiyer@crusoe.ai>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261208194411.GZ1074888@ziepe.ca>
References: <20261207115651.989223-1-guanghuifeng@linux.alibaba.com> <20261208194411.GZ1074888@ziepe.ca>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261230_143046_582979_B6A7B915 
X-CRM114-Status: UNSURE (   9.58  )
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
X-Spam-Status: No, score=-15.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, Dec 08, 2026 at 03:44:11PM -0400, Jason Gunthorpe wrote:
> Guanghui, I forget your motivation, does Fred's approach help you too?

Not Guanghui, but we hit this in production, so here is our data.

We run GPU VMs (8x H200) under cloud-hypervisor with a legacy VFIO
type1 container. Guest RAM is ~1.9 TiB of 1G hugetlb, and each GPU's
256 GiB BAR2 is DMA mapped too. On VM teardown vfio_unmap_unpin()
walks all of it in PAGE_SIZE steps with iommu_iova_to_phys(), i.e.
262144 translations per 1G IOPTE.

I backported patches 01 and 24 to our 6.17-based kernel and timed each
vfio_unmap_unpin() call with function_graph, 4 teardown tests on each
kernel, same host and VM, Intel VT-d:

  mapping                    size        before    after
  guest RAM, node 0          977 GiB     35.4s     18.7s
  guest RAM, node 1          980 GiB     35.3s     18.7s
  GPU BAR2 (x8, each)        256 GiB     4.74s     0.34s
  total, all 95 calls                    108.9s    40.2s

With patches 01 and 24 applied, the time spent in vfio_unmap_unpin()
drops by 63% (108.9s -> 40.2s) per VM teardown.

The BARs have nothing to unpin, so they show the translation cost on
its own. What's left on the RAM side is 6.17 still unpinning one page
at a time in vfio_unpin_pages_remote(); Li Zhe's v6.18 series fixes
that part.

6.17 doesn't have generic_pt for VT-d, so for testing I added an
iova_to_phys_length op to intel-iommu that returns the size of the PTE
it finds. Patch 05 is not tested here.

On Fred's series: as posted it only covers iommufd, and we (like other
VMMs on the legacy container) go through type1. Whichever API you pick,
type1's vfio_unmap_unpin() needs converting too, and I'm happy to write
and test that.

For patches 01 and 24, backported to 6.17 and tested on VT-d:

Tested-by: Krishna Iyer <kiyer@crusoe.ai>

Thanks,
Krishna

