Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C4767606A330
	for <linux-arm-kernel@archiver.kernel.org>; Sun, 13 Dec 2026 20:17:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=12yuMIsX;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=emTGrnak
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:
	To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=LvKfQurQgP5FYvvHOX2NOJ9fHXXq/u6x+HKFNXs6TKg=; b=12yuMIsXwfkS63
	XsJADj32+ft66NqrKr0irJ8yIBkZ690jQDw2Q7PoEpuUHqdBOCiRNzDAw2Yw2W++d/WaognDfc2LE
	7YAUCnGMH4rGO1/Kz597UP8v+AsD7PDF9O6Xphvrfa7Qq9r5bxeVsCCh7gXBtkPgxUCkwvzG46G1N
	PSVjoahXeoXF3DGO74uP44I0P41au41BgT1+W3ZGqzHLMmxgIAeDHQAlk9tkGyxc6sV1yE7/s8P2q
	4uiXwvR/WT1UY9cMh+QNnYChuwqBBqBB4YhZ3o2WLhlEUM/WZNEeafVJSAWA+XylXqU7MTBaiUxBh
	OR9gM04emQfX5rQtvUEA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcq0R-00000005eXy-01FT;
	Sun, 13 Dec 2026 20:17:15 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcq0F-00000005eHY-0mX0
	for linux-arm-kernel@lists.infradead.org;
	Sun, 13 Dec 2026 20:17:03 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id ECB5C417B0;
	Sun, 13 Dec 2026 20:17:02 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1D1951F00936;
	Sun, 13 Dec 2026 20:17:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797193022;
	bh=LvKfQurQgP5FYvvHOX2NOJ9fHXXq/u6x+HKFNXs6TKg=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=emTGrnakeov47RFBIOuQNKjwWOKRRpYyN9gb8ddMlVHGuuHx/+DwUjJpJG/vvLFLS
	 vtx/pTlocOqimwcl2eFx6iEWaEUTeONs7LMIQLE76k/lW/frj7SkuhpGTyC+iZeW6u
	 oD8tbX2azOTAeCipRqDd3WGLPc/dyrvZPkv7CX58Ed3IuNI4f4LhtGqeQNmDriihwc
	 UjGUuZ+pvpJlDiXmqZG8vmSHI1vZwlh32WnnSJOMiPJHjgdEgQzcunWDBMpfOmNi0v
	 nguoEQaoAQWGtZFStTFWeNYH+nGRtJEAvH/n2E+BUsXVkQRQowiohCh5n4LEmRw7V7
	 CDj4wZm6NiMfg==
From: Will Deacon <will@kernel.org>
To: Robin Murphy <robin.murphy@arm.com>,
	Mark Rutland <mark.rutland@arm.com>,
	Sylvain Chouleur <schouleur@snap.com>
Cc: catalin.marinas@arm.com,
	kernel-team@android.com,
	Will Deacon <will@kernel.org>,
	linux-arm-kernel@lists.infradead.org,
	linux-perf-users@vger.kernel.org,
	stable@vger.kernel.org
Subject: Re: [PATCH] perf/arm-cmn: Use at least 2 bits per XP coordinate in node IDs
Date: Sun, 13 Dec 2026 20:15:48 +0000
Message-ID: <179717921109.1328869.9841995026293743913.b4-ty@kernel.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261125-arm-cmn-xyidbits-v1-1-6f7bee891859@snap.com>
References: <20261125-arm-cmn-xyidbits-v1-1-6f7bee891859@snap.com>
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
X-Spam-Status: No, score=-14.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, 25 Nov 2026 17:15:53 +0100, Sylvain Chouleur wrote:
> The X and Y coordinates in a CMN/CI-700 node ID are encoded in 2 bits
> each for any mesh up to 4x4 (7-bit node IDs), and in 3 bits each for
> larger meshes (9-bit node IDs). The width does not shrink for smaller
> meshes: a 2x2 mesh still uses 2 bits per coordinate.
> 
> arm_cmn_xyidbits() derives the width from the actual mesh dimensions,
> which yields 1 bit for a mesh with both dimensions <= 2. On such a
> mesh arm_cmn_node_to_xp() then decodes every device on the X=1 column
> into the wrong XP: X=1,Y=0 devices are attributed to XP (0,1), and
> X=1,Y=1 devices to an index past the end of the XP array. Their PMU
> events end up programmed into another XP's DTM, with the port/device
> select of the intended XP, so the counters silently read zero while
> the rest of the mesh works.
> 
> [...]

Applied to arm64 (for-next/perf), thanks!

[1/1] perf/arm-cmn: Use at least 2 bits per XP coordinate in node IDs
      https://git.kernel.org/arm64/c/241e25cd5c1e

Cheers,
-- 
Will

https://fixes.arm64.dev
https://next.arm64.dev
https://will.arm64.dev

