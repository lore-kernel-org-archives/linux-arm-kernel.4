Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 84718606A31F
	for <linux-arm-kernel@archiver.kernel.org>; Wed, 30 Dec 2026 20:45:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=hz6npvjN;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SpGU30cA
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=npJjHGJGoJaLq+jJNc8JALz8GiVxia3arZCyEWts6GY=; b=hz6npvjN24Ce78
	+Ci9H4y9MBj2W837inz/OMxyWqyM9uRx9HeIOwL9LFmYQJKJJry7kTRVGFUmKGSv3L2+P5LpUMZGy
	9TCCpb6x0l8/OllLHaBjtL/ahJmIasiGli4cPRs8RnWhFTThqOno+xJYNibjlFyktDH0DsumnCAJo
	EF7uoZOfG6sPdTHwjr6KO3Re/EsRxsyGwncho7n5Sc7CY3aUDORKIzfNUWTAB1dk31flrbhezuCdG
	NvqB2k652mol2q43O0qb7mUSjNbULdgGP6W9xbt0IPN8QZfVyRZRpN8cu7vl4XqytOqUULOseBEKB
	DnI+/e7JpFWmRgrP5vAA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xj0YD-00000006OVW-2jez;
	Wed, 30 Dec 2026 20:45:37 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xj0Y5-00000006OSI-0Z4D
	for linux-arm-kernel@lists.infradead.org;
	Wed, 30 Dec 2026 20:45:29 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 4C858619FC;
	Wed, 30 Dec 2026 20:45:28 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 75F511F000DA;
	Wed, 30 Dec 2026 20:45:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798663528;
	bh=npJjHGJGoJaLq+jJNc8JALz8GiVxia3arZCyEWts6GY=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=SpGU30cAfV3MLGj85a83lWVd/DOMhKWIXKGE1ezLvZiweaqx58iJfsft2cMocxiJw
	 v4GAO518Tl0sdZ7LupZNDKP3xHNjOtwYw6aY6+KeVXui162HE68nLFSyARv7SjASMP
	 MtpBTU/TvBGRQLWN3sPL8qtPLGf2WhWGCIVMANu14pZn5fyS+nEO0ozobj8foY/zJO
	 0J/LR3gBulcza4P1uVWlleSoEV671beTGUL8IvcHdpp+NTQeylDOwofjdoWanVoqK4
	 NESoHhNAhyoI0yHzaWx1DqZDudaSeYv0s8jy1B2T1UlGrqxRhYoAtMAamD/IhmcecF
	 o46nFlSzCFhqQ==
From: Sasha Levin <sashal@kernel.org>
To: Jay Wang <wanjay@amazon.com>,
	stable@vger.kernel.org
Cc: Sasha Levin <sashal@kernel.org>,
	Jason Gunthorpe <jgg@nvidia.com>,
	Will Deacon <will@kernel.org>,
	Mostafa Saleh <smostafa@google.com>,
	Pranjal Shrivastava <praan@google.com>,
	Nicolin Chen <nicolinc@nvidia.com>,
	Vijayanand Jitta <vijayanand.jitta@oss.qualcomm.com>,
	Robin Murphy <robin.murphy@arm.com>,
	Joerg Roedel <joro@8bytes.org>,
	Jean-Philippe Brucker <jpb@kernel.org>,
	iommu@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH 6.12.y] iommu/arm-smmu-v3: Handle ARM erratum for CONT under invalidation with SVA
Date: Wed, 30 Dec 2026 15:44:53 -0500
Message-ID: <2026-12-30-1-daily-reply-0021@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261229223030.15535-1-wanjay@amazon.com>
References: <20261229223030.15535-1-wanjay@amazon.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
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
X-Spam-Status: No, score=-10.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, Dec 29, 2026 at 10:30:30PM +0000, Jay Wang wrote:
> [ Upstream commit 84c6089a365ff5547f9ea30cb407dc5fe3124fd3 ]

Queued for 6.12, thanks.

-- 
Thanks,
Sasha

