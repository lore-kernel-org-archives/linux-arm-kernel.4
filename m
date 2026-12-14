Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D17D1606A33B
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 14 Dec 2026 15:19:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=gb/l0dVR;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ow2UsSv5
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:
	To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=qEH0QwR6f1XgYNKsiulcBJepU68KK0g2Ev8db1+otu0=; b=gb/l0dVRT2DuY4
	YVuHmTXyaYApC+090BTp3hJxoiHqkPT7cJtDL9ExAwpgBv+m1iXQfHbOnve17WLM1Q7Qr8Bw51sny
	nzvkXjeBd6Dk5xWwO9SfNwsqNMrgZRpKSieQO66eLUDovGuxnGrDeq8ZJO7x1FSLwHdtIU+0376i4
	wZlsdCOLGxx57d3bGk2l3mGvnor1wvvQ1GmwWHB4f+HM9EC86GyRMAgUsoAKzbPgzGk20HuPxxKR8
	X53oAs5XXNkIeh0/h95BOyv4CBy3RbMHprYd/tq2HYrOvmkWaa/u5XJC5KVH9RBmsGt6LK3hkK2rg
	ZDuKv/MagFIXa6uc7+qQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd7py-000000081wM-0i8u;
	Mon, 14 Dec 2026 15:19:38 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd7p5-000000081gR-3NdH
	for linux-arm-kernel@lists.infradead.org;
	Mon, 14 Dec 2026 15:18:43 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 410D462245;
	Mon, 14 Dec 2026 15:18:43 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6F0E61F01564;
	Mon, 14 Dec 2026 15:18:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797261523;
	bh=qEH0QwR6f1XgYNKsiulcBJepU68KK0g2Ev8db1+otu0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=ow2UsSv5Ro8tA2w+1ZhZbzC+w+SdkIN3fuQJVjxl/VB/oLbvTUifSgXDIIq1Vd76J
	 IpZ4NvuXa+MvO1Mg3+uKHaQWjbM5dMvGp2zW6XqvxVCoy7XrGlQaqbB/bwImIvWq11
	 QKLOsHlnkx/8f2Dj5hog9j52e9wKOTWBLsc/EbGQdbtjH7xmb6zhlO96pvWyZg0D6y
	 H8hjsUFA+oaGYoT5wo9wGFrH79ZyRTEygVGbNs7TVMlreKodKO4ZQXDdE76QiM0vvw
	 thRo7ly2KI0JvRToNlHMMkScpi3I9tpQo8jen/AMHb16JUc0GEaT244H1QMtlBrYqP
	 KTCmjYWoJryvw==
From: Will Deacon <will@kernel.org>
To: Rob Clark <robin.clark@oss.qualcomm.com>,
	Robin Murphy <robin.murphy@arm.com>,
	"Joerg Roedel (AMD)" <joro@8bytes.org>,
	Venkat Yadlapati <venkat.yadlapati@yahoo.com>
Cc: catalin.marinas@arm.com,
	mark.rutland@arm.com,
	kernel-team@android.com,
	Will Deacon <will@kernel.org>,
	iommu@lists.linux.dev,
	linux-arm-msm@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	phone-devel@vger.kernel.org
Subject: Re: [PATCH v2] iommu/arm-smmu-qcom: Add Kaanapali MDSS to the client match table
Date: Mon, 14 Dec 2026 15:17:08 +0000
Message-ID: <179725240836.352824.9360081310826094270.b4-ty@kernel.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261123-molokai-smmu-v2-1-b269afb64de1@yahoo.com>
References: <20261123-molokai-smmu-v2-1-b269afb64de1@yahoo.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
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
X-Spam-Status: No, score=-15.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, 23 Nov 2026 00:50:11 +0530, Venkat Yadlapati wrote:
> The display subsystem on Kaanapali scans out the bootloader's splash
> screen through the application SMMU. Use an identity domain for it like
> on the other Qualcomm platforms, so the handover to the display driver
> does not cause faults.
> 
> 

Applied to iommu (arm/smmu/updates), thanks!

[1/1] iommu/arm-smmu-qcom: Add Kaanapali MDSS to the client match table
      https://git.kernel.org/iommu/c/b12e46112861

Cheers,
-- 
Will

https://fixes.arm64.dev
https://next.arm64.dev
https://will.arm64.dev

