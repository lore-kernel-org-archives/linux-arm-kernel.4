Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 80D8C606A32F
	for <linux-arm-kernel@archiver.kernel.org>; Sun, 13 Dec 2026 20:17:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=QULSLPD3;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HynSoOJH
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:
	To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=QVKtjkM2BKrvHiyHNSDo7mHhE2J7vR75PsTmGSnPmVQ=; b=QULSLPD3iSQS6r
	L338iWuNs7xiwoLP14kdWnIvLEY8O3hJvojmwzXAYwINUfy4TOK6i43+wNrFVD38mXEF56sMr2Uui
	cIqsPFEHub4NHb88YKZvxwBgipW+NyZQlzCplcmuqkI3TLHFdDFP9Zg0gEQh7OkM3oSBuOP4ZMs7b
	DlGoh37545uOUg34ElfsH9d2ZJibdFv1cm9GVNy4QQslUPXOJI0xTjhLeRiNTL5gIsmjpZHviiiya
	QCgO3QvREwNeDot7uGllzJ3ZimOZ/odWBZb+OaKc1lXfFfwTxJ7pM8lZBbWPdwQ9qQKJXcZavlY1+
	YJTWvZ25uLMEs/pt8FhQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcq0Q-00000005eX8-3DdW;
	Sun, 13 Dec 2026 20:17:14 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcq0C-00000005eHM-3jEf
	for linux-arm-kernel@lists.infradead.org;
	Sun, 13 Dec 2026 20:17:00 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id A14E14391F;
	Sun, 13 Dec 2026 20:17:00 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A3FA91F01563;
	Sun, 13 Dec 2026 20:16:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797193020;
	bh=QVKtjkM2BKrvHiyHNSDo7mHhE2J7vR75PsTmGSnPmVQ=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=HynSoOJHNqbCYYA+XyQyIN9CMY+v3bcJ/AvETAdG0ERIeeIffS2DV/NGJI+/GhZnh
	 9tex5BLn167R5qPv4B2PoHCDXjS8rjgys+HK4hdZh7ZdBS49xNJ+FYjTVfqwi4LHVE
	 ublZeQk0xhJ+GQbFEZ1D/2fVXC64WGPDnXcVzd+48uEcNDbEBfV/kAAIKJHrsrPT/c
	 RRe9HN/WfdgTaUOEzOIlP/S1IHzWTGLowmW2yT/fTzugFjieNGAkYHXyq4kk+gMqMO
	 mdFKbBMuILlgmUld/tqVdoM4hoEuAmxMwPtKhFc7E7ycB1CGaWhfUnlSFplw3/ki2D
	 eOwJZv8N528FQ==
From: Will Deacon <will@kernel.org>
To: mark.rutland@arm.com,
	anshuman.khandual@arm.com,
	robh@kernel.org,
	Sawan H N <sawan.n@oss.qualcomm.com>
Cc: catalin.marinas@arm.com,
	kernel-team@android.com,
	Will Deacon <will@kernel.org>,
	linux-arm-kernel@lists.infradead.org,
	linux-perf-users@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	ganapatrao.kulkarni@oss.qualcomm.com,
	trilok.soni@oss.qualcomm.com,
	ashok.raj@oss.qualcomm.com,
	jonathan.cameron@oss.qualcomm.com,
	stable@vger.kernel.org,
	Leo Yan <leo.yan@arm.com>
Subject: Re: [PATCH v2] perf/arm_brbe: fix shift-out-of-bounds in brbinf_get_cycles()
Date: Sun, 13 Dec 2026 20:15:47 +0000
Message-ID: <179717924356.1329555.16023789613538087943.b4-ty@kernel.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261210052104.4141021-1-sawan.n@oss.qualcomm.com>
References: <20261210052104.4141021-1-sawan.n@oss.qualcomm.com>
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

On Thu, 10 Dec 2026 10:51:04 +0530, Sawan H N wrote:
> brbinf_get_cycles() computes (mant | 0x100) << (exp - 1) in a u32, but
> CC_EXP is a 6-bit field, so the shift can reach 62. Shifting by 32 or
> more is undefined: UBSAN reports it during "perf record -j any", and
> in practice the shift count wraps, so exp == 33 yields a tiny cycle
> count instead of a saturated one.
> 
>     UBSAN: shift-out-of-bounds in drivers/perf/arm_brbe.c:200:26
>     shift exponent 62 is too large for 32-bit type 'unsigned int'
> 
> [...]

Applied to arm64 (for-next/perf), thanks!

[1/1] perf/arm_brbe: fix shift-out-of-bounds in brbinf_get_cycles()
      https://git.kernel.org/arm64/c/1c1db82745b7

Cheers,
-- 
Will

https://fixes.arm64.dev
https://next.arm64.dev
https://will.arm64.dev

