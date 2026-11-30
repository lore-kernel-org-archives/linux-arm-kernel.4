Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7296C606A325
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 30 Nov 2026 18:06:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=iAqJ+Mgp;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Yo9ch8xD
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:
	To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=M7ESwHfJtPtshIP4KKw6ccMSgqjbbbXNeWrlNIiqku0=; b=iAqJ+MgprXdFth
	5igS6D9p0z085eurvrmRQ/b3ramy60Cc/i6kLCM7sNWh1tp9qlYy6Y0IijPelRoE4VJib/AduyZA4
	yRy3+xYgXodfubdhO8NQu/LysrPVxj474KWIW7AqDXencb9iC+a9TgZGKlGaXRnOVubpITFvMaVH+
	IFQ6ny/rMWwZDAFBf9vt9NQu8IhaPd2RSXIOlAgfr53C5er7+ZMGZznOn1W4iGwhWZCcAGGh3O/YM
	Uqc5UvEjOO4MpMT96OyG0hq3gMejeoe0njcpI+xtijCJ/sfgC3DVbvXLKuRrJd9ibrX2B+GhdAYj/
	1y6YKg/mz9W4U+MFf/Eg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xY5lt-00000005Yld-2ull;
	Mon, 30 Nov 2026 18:06:37 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xY5lt-00000005YlP-0Slu
	for linux-arm-kernel@lists.infradead.org;
	Mon, 30 Nov 2026 18:06:37 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 48535621E9;
	Mon, 30 Nov 2026 18:06:36 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DE7E41F0089A;
	Mon, 30 Nov 2026 18:06:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796061995;
	bh=M7ESwHfJtPtshIP4KKw6ccMSgqjbbbXNeWrlNIiqku0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Yo9ch8xDdX37Fq8wMcaZLh9mkoYlezh+oRGCeC7J0xJ/PKLOTGlAP1aKnIF+xsvk3
	 LHeEAcM0U8XRZahF+3KQGui7DJLiwV1ymsZLCMeGrzi0sefCo2hH0kUUGzywGWcPNd
	 P14ICajhJUQBIYCX6Ft5MLqqQjqN3Z8B1aMX//fOqmQAK9XXp5DJUqOqqIl++mbO3V
	 z8m9xVZAFMLyW5XebyR7co0VP+E8s+MD5U1WmUAk1Ogh+2ng6gXZbBwVT4II7VKfr2
	 LusVsRES1yGDsVYzpmCB1m7LgCWXXUSdJQaRRQQSROhuckvlDEhYaIK3TI0h01/4Km
	 tUIM78xu8YNyA==
From: Sudeep Holla <sudeep.holla@kernel.org>
To: linux-acpi@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	Sudeep Holla <sudeep.holla@kernel.org>
Cc: Jamie Nguyen <jamien@nvidia.com>,
	Lorenzo Pieralisi <lpieralisi@kernel.org>,
	Hanjun Guo <guohanjun@huawei.com>,
	Catalin Marinas <catalin.marinas@arm.com>,
	Will Deacon <will@kernel.org>,
	Dat Mach <dmach@nvidia.com>
Subject: Re: [PATCH v2 0/3] ACPI: Arm FFH: Add support for OpRegion Offset 2 (FF-A DIRECT_REQ2)
Date: Mon, 30 Nov 2026 18:06:27 +0000
Message-ID: <179606170975.2083267.7732348310240863898.b4-ty@b4>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261112-acpi_ffh_ffa-v2-0-575a9dbed22b@kernel.org>
References: <20261112-acpi_ffh_ffa-v2-0-575a9dbed22b@kernel.org>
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
X-Spam-Status: No, score=-13.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, 12 Nov 2026 11:14:05 +0000, Sudeep Holla wrote:
> This patch series extends the existing Linux kernel ACPI Functional Fixed
> Hardware (FFH) Operation Region support to accommodate FFH Operation Region
> Offset 2, as introduced in the Arm Functional Fixed Hardware Specification
> v1.3.
> 
> Background
> ----------
> 
> [...]

Applied first 2 patches to sudeep.holla/linux (for-next/arm_fw/updates), thanks!

[1/3] firmware: arm_ffa: Share FF-A register field definitions
      https://git.kernel.org/sudeep.holla/c/a71528943a5f
[2/3] ACPI: FFH: Support FF-A direct request 2 calls
      https://git.kernel.org/sudeep.holla/c/cdb6ab1c9ce9
-- 
Regards,
Sudeep


