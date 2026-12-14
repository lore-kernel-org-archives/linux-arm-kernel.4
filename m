Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3299C606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 14 Dec 2026 20:38:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=NJ10u5XO;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NvDk7WfP
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:
	To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=G0+ydhkJlJfHtT9dRhklGd7mdRgMd/eKF4y7uyR6dkI=; b=NJ10u5XO8reS0X
	rhNeJF6uRVU6GrqN9oGzQD4WK4Di2INVC/zjbqRdWOiPQ1fSGwed/p+9zfhlXOIJ1Cyrs9Gh43nDN
	+rUcgO5PNIhsfBOzMhVb/4+9Aj48ZoQ40XPO/Dmf1FUSDfw/Yym9Eu5z+LCFKE+9X5JdQvtAcGOcz
	Uy8bdEKz5uzV5MFb2Y0dnEGIARKLRBKA6usTDbg1TxHzKC2+09upLrDpl66Q3HX6mChOMKGXxM5o5
	ST2z7bOuvUAEW13w8gs+By1g8gUQNVlajBuLIVQ556UljbknBc3khWru64prX8pgdUIUMbn2R7gQ9
	OV6EnvHY9dJ9EcsyNW9Q==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdCoP-00000008s4q-0EaU;
	Mon, 14 Dec 2026 20:38:21 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdCoE-00000008rxj-3Kl4
	for linux-arm-kernel@lists.infradead.org;
	Mon, 14 Dec 2026 20:38:10 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 798134170F;
	Mon, 14 Dec 2026 20:38:10 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 117371F01565;
	Mon, 14 Dec 2026 20:38:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797280690;
	bh=G0+ydhkJlJfHtT9dRhklGd7mdRgMd/eKF4y7uyR6dkI=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=NvDk7WfPyvODgf1WsgEXjXxB2sigOujoHQFq/IDbZO0yzJOhtxMm8SuA2Pz/RzrNM
	 zcxGv0gIN5ZFjH1mVRi/7LBcDqZCTaCckLK4HEcsGUkDqFgRRz453rgf8kvxgc/K6p
	 9sn3hn1KzlE/iEaYyYjaB7+bzWrMJ92iZJFUG/qy0CCZPeUZmwUUlDRakR5k8+NCNd
	 5Krq/zxKPYuu3dW4ts/KIWyuOF722ZyY2Ci95T97GraqVcZGx+d4oOUqHd6BhPCsdT
	 ngu1yFoDLQ0JTDkl2md8XGtQ4nOgq17YyyvDeY+TnwGByQ2AQ8m+z/dTVqXu4WpIvN
	 fCWCUXs5dYNVw==
From: Will Deacon <will@kernel.org>
To: linux-arm-kernel@lists.infradead.org,
	Vladimir Murzin <vladimir.murzin@arm.com>
Cc: catalin.marinas@arm.com,
	mark.rutland@arm.com,
	kernel-team@android.com,
	Will Deacon <will@kernel.org>,
	lpieralisi@kernel.org,
	ruanjinjie@huawei.com,
	liaochang1@huawei.com,
	ashok.raj@oss.qualcomm.com,
	maz@kernel.org,
	kas@kernel.org
Subject: Re: [PATCH v3 00/44] arm64: Add support for FEAT_NMI
Date: Mon, 14 Dec 2026 20:37:31 +0000
Message-ID: <179727258023.4186874.7549641869044083280.b4-ty@kernel.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261130155506.118408-1-vladimir.murzin@arm.com>
References: <20261130155506.118408-1-vladimir.murzin@arm.com>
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

On Mon, 30 Nov 2026 15:54:22 +0000, Vladimir Murzin wrote:
> FEAT_NMI provides an architected mechanism for supporting non-maskable
> interrupts (NMIs) and less-masked interrupts (LMIs).
> 
> Since we already support pseudo-NMIs via priority masking, introducing
> another flavour of NMI on top of the existing infrastructure could
> easily become messy, making the code harder to follow and reason
> about.
> 
> [...]

Applied some of the prep patches to arm64 (for-next/nmi-prep), thanks!

[02/44] arm64: acpi: Drop redundant IRQ state check from apei_claim_sea()
        https://git.kernel.org/arm64/c/1403af42d130
[03/44] arm64: Clarify initial unmasking of DAIF bits
        https://git.kernel.org/arm64/c/3357918b46a7
[04/44] arm64: smp: Abstract SGI and LPI operations
        https://git.kernel.org/arm64/c/872faf9edb7e
[05/44] arm64: smp: Fall back to IRQ when IPI NMI request fails
        https://git.kernel.org/arm64/c/5e726f926cf6
[06/44] arm64: smp: Prefer hardware NMI over SDEI NMI
        https://git.kernel.org/arm64/c/2b1baaf92974

Cheers,
-- 
Will

https://fixes.arm64.dev
https://next.arm64.dev
https://will.arm64.dev

