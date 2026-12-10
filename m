Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7EE79606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 10 Dec 2026 19:40:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=eRM0j10K;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Jiq1iUko
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:MIME-Version:
	Message-ID:Date:References:In-Reply-To:Subject:Cc:To:From:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=tt3qv9CazPLNVJeOxc/+shwgEbtpTK0tKHJ9xc3/R3o=; b=eRM0j10K6brDUpHjOPML+60op6
	H0uNl0T9KQyiWT1HVzvxKzpbM6J7SlcRkUhbXQpiZP1Cvplf3m+pyLw4F2ShrfK7MZUhvZc7sh5Zk
	Da0AZMpefx+ZHt+OgvyL62vEpT1WK17iVk+crtRTthpR6gERgHDQAxxGRYO67OYvL7QeqlrV5tOd0
	WkRqQz0UuIeVV+oEXLuUYNfkHoACQK2K5HaZdiWLFBxMFKe8Y61r5xsNRaKpNcp6Rz/pEDS5r1HbG
	bbDlxBnsZwzi4IHpc5tc2kqpNIDFOnHBeou0vABPsgagakiDHWgD6ft7/DWv0u420gac0WY7b9WhQ
	mjHr6t6g==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbk0Q-0000000GQOK-2b2V;
	Thu, 10 Dec 2026 19:40:42 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbk0J-0000000GQME-3UlE
	for linux-arm-kernel@lists.infradead.org;
	Thu, 10 Dec 2026 19:40:35 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id ECB6C61EE9;
	Thu, 10 Dec 2026 19:40:34 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D7AD41F00936;
	Thu, 10 Dec 2026 19:40:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796931634;
	bh=tt3qv9CazPLNVJeOxc/+shwgEbtpTK0tKHJ9xc3/R3o=;
	h=From:To:Cc:Subject:In-Reply-To:References:Date;
	b=Jiq1iUkoD/bHEXsmGX5O1fPLUlRGFbISqIUY1Jr5L2qI+42ury1ZwX5rQXnrJ11Z2
	 4PvvGg2t/SMRneh46qexKYBDGWBClQAcz68JFUgaSG0IFDgo4OK1E+96rIcjkFU3y+
	 Bj780g06C8mr7hmG8AH1RJn4i5myE0WB3MUlwBG0C5bsDgq6z6tUSIrCykVm2+6AV8
	 EwSPXbgkI4I7WXXfnqyD/uenuXW+CRVvaJOxeak9MUEvi+fGks9ylqHi7TsXftsB+E
	 7VPd3HOGU+Ky9OmB7gSufg0nTJcVHLDYXj7Tkbf7aADhSjztqiEiq4AmqG7ipuCEHe
	 5gX8lTjuI7y1A==
From: Thomas Gleixner <tglx@kernel.org>
To: Marc Zyngier <maz@kernel.org>, Lorenzo Pieralisi <lpieralisi@kernel.org>
Cc: Zenghui Yu <yuzenghui@huawei.com>, linux-arm-kernel@lists.infradead.org,
 kvmarm@lists.linux.dev, linux-kernel@vger.kernel.org, radu@rendec.net,
 sascha.bischoff@arm.com, oupton@kernel.org, fuad.tabba@linux.dev,
 joey.gouly@arm.com, seiden@linux.ibm.com, suzuki.poulose@arm.com,
 wangzhigang17@huawei.com
Subject: Re: [PATCH v3 2/2] irqchip/gic-v5: Replace the dead linear IST ID
 cap with a build-time check
In-Reply-To: <86y09xv4sx.wl-maz@kernel.org>
References: <20261208130904.643-1-yuzenghui@huawei.com>
 <20261208130904.643-3-yuzenghui@huawei.com> <axk42VnJmO_C7KY4@red-moon>
 <7a9e2b7a-9539-29be-7d51-41f0431b613f@huawei.com>
 <axptcp8LWUyysHLs@red-moon> <86y09xv4sx.wl-maz@kernel.org>
Date: Thu, 10 Dec 2026 20:40:31 +0100
Message-ID: <87qzfohqkw.ffs@fw13>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain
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

On Thu, Dec 10 2026 at 09:54, Marc Zyngier wrote:
>
> I really wish we'd stop bickering about this sort of stuff and get
> this patch merged instead.

Once I get a final version + reviewed-by's :)

