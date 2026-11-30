Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1F6E4606A31C
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 30 Nov 2026 18:19:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=RgCaUybb;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nlwxkY1P
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Content-Transfer-Encoding:Cc:To:Message-Id:Content-Type:MIME-Version:Subject:
	Date:From:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=k7DeEV5L9wabcVtz+rn6lW22wwYbPkcxUXrOgD5RDXM=; b=RgCaUybbxByTY5RHDYpenLddpq
	IVr8uJvRgelykg3Upi8sGCKQIBuLR4NXFMoiKwed6ET5A6aOaP+De209Z/MtJXd8y4w466SpmXSpe
	C2MJUydtXnbyohanNNOZ4XUXYd9VT3APqKCDP/jwqWNBEq78F2aNksM+dQWB+x0dvkJKQe4uxgCf3
	WyxQlOLEXsnI30rYHVDYA9jZnAa1Az//WmbUgHVd1sgDlgzYkr+eu2kPwCTz3+59JXe2WL3U/0rfU
	kUvLJ0dANsYtg6o+HpJoAASTAIW0NhOWG56h40mW43fzI92roxWDkCaDe7qN8Pgo4QThNcVxp+v2W
	cLmBZp+A==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xY3Nl-000000053HQ-2QZg;
	Mon, 30 Nov 2026 15:33:33 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xY3Nd-000000053EQ-2P8N
	for linux-arm-kernel@lists.infradead.org;
	Mon, 30 Nov 2026 15:33:26 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id DE7A861D53;
	Mon, 30 Nov 2026 15:33:24 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796052804;
	b=AXmQqpCppSGgiLpe0755JG4wY3AgqDMJbKXHOEape1TlNafwEPggKNojZtn2zOtqYllj
	 +Fzn7Kr9O2ILS//VkNGWT1lpvRPCQzGBX1ODvAml4as2Dc3BjrovrbgCIdfGcUCMrbWMe
	 xpZWHBzg16jnagNWFowuS6Fi8dwjZfrwReykCSoRFttuISgQlQCdpiHWAkOsCDZ2npo7q
	 BvP7tSV4QU3JlmAEKln7hkzgEgB98YAT9bL+6awZQMrRhAV5CXUA6HqDS1DrmQLsuYVpi
	 52tUKQfZ9hbbDzgIBAiyqjoeTHVQMDVhR/9CoVIYp/hctTc9ciX8fBLQRbRevs3Zx3w==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796052804;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=k7DeEV5L9wabcVtz+rn6lW22wwYbPkcxUXrOgD5RDXM=;
	b=VhQuf2sOF0wguFfUHge/wxJXzw9vZ2PE8VdfD/3r84GqJUXUVKN3hN7DBOOkh+rMLm6z
	 bxkuV6wXSTJ3niqmxVY58kceAPC8do6tTvgdIgKBIaS1jXWgQ0k2ZONzs6qLkz/j5T4MM
	 VVVBHSVAwZ9x0K3xUWcUm7QzFPxf63ihhO1hiRqZW7jHlWUd9TBcQadW937jQY2huxKEZ
	 yHujDHOGbGHDctGWnoqiQR4mkzK7c45nXzlu0E2YQmW/rSS2DkArNAzXsxLgLIGWlZOF4
	 UCl9Y0CHG6NjCpOtzDYWdvPZmSAckOz2pdP3/0HJo73FO72TlGG9U3bQ9pSLSDDS+bQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 4448B1F0089B;
	Mon, 30 Nov 2026 15:33:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796052804;
	bh=k7DeEV5L9wabcVtz+rn6lW22wwYbPkcxUXrOgD5RDXM=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=nlwxkY1PJSuDAbUJYrEzOOfZ6pbdK/tSvmuVlmDxCTEv8NQcRK63vfdm1cnFkv/Vg
	 3UtlId6NHNkS63hRewY7dRtSUXrdznLqaciH7HJZrV07lUUYQHibad0K4uIL/R7tiu
	 Tm08QoRIXsXXKFQi6bkBgoav+LSQ9t5fF2EW5LBSeFRmom3WaJ44wOEZvuiaeIEjJI
	 ph9LICHLjuNRRbKLLRhQBPgAKmIkiIMvyLo+Brx6dHUYpzzIR0hUBBupKkoFwTiZFv
	 T/sR2AsZ07z0u0HHpaWyl0jGs6EPifkT6hIfiLnSj0FVvEX9jJwBjmoLdxMpngLRus
	 qk/xDHEq33l+A==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 983044E8ED;
	Mon, 30 Nov 2026 15:33:07 +0000 (UTC)
From: Jai Menon via B4 Relay <devnull+jai.menon.datadoghq.com@kernel.org>
Date: Mon, 30 Nov 2026 15:32:57 +0000
Subject: [PATCH] arm64: csum: Fix carry loss in ip_fast_csum()
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261130-arm64-ip-fast-csum-carry-v1-1-009f6a39adad@datadoghq.com>
X-B4-Tracking: v=1; b=H4sIACiXDWsC/yWMQQrCMBBFr1Jm7UASNKhXEReTOLEREstMK0rp3
 U10+T7/vRWUJbPCeVhB+JU1P2sDuxsgjlTvjPnWGJxx3lp3RJLi95gnTKQzRl0KRhL5IB8MsfM
 nMilC0yfhlN+/9OX6Z13Cg+Pce/0RSBmDUI1jn0oLssC2fQG6wXCalQAAAA==
X-Change-ID: 20261128-arm64-ip-fast-csum-carry-e50ae269a0fc
To: Catalin Marinas <catalin.marinas@arm.com>, 
 Will Deacon <will@kernel.org>
Cc: Mark Rutland <mark.rutland@arm.com>, 
 linux-arm-kernel@lists.infradead.org, Jai Menon <jai.menon@datadoghq.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796052787; l=2716;
 i=jai.menon@datadoghq.com; s=20261128; h=from:subject:message-id;
 bh=KCS5B+Qo6V7MFJTQF61LA6sh8sKP8NhzA9zM7leCW8g=;
 b=oo7K7SvZNo2qcrHVN1pFtD6+HgNNs7qSG4w5qDMxzxhar/mMYty9hFqjprsbcst2JUwU/5XtB
 vTNziDMlbgqCXB6gU3QQ2G+KDU+tne/82nbwTzVYcYFf5anZMU1QBKf
X-Developer-Key: i=jai.menon@datadoghq.com; a=ed25519;
 pk=EuoMlBYnUl5qlgxjoTOoEFnnjJ2ZS6chLTxI22v+Nwc=
X-Endpoint-Received: by B4 Relay for jai.menon@datadoghq.com/20261128 with
 auth_id=1678
X-Original-From: Jai Menon <jai.menon@datadoghq.com>
Content-Transfer-Encoding: 7bit
X-BeenThere: linux-arm-kernel@lists.infradead.org
X-Mailman-Version: 2.1.34
Precedence: list
List-Id: <linux-arm-kernel.lists.infradead.org>
List-Archive: <http://lists.infradead.org/pipermail/linux-arm-kernel/>
List-Post: <mailto:linux-arm-kernel@lists.infradead.org>
List-Help: <mailto:linux-arm-kernel-request@lists.infradead.org?subject=help>
List-Subscribe: <http://lists.infradead.org/mailman/listinfo/linux-arm-kernel>,
 <mailto:linux-arm-kernel-request@lists.infradead.org?subject=subscribe>
Reply-To: jai.menon@datadoghq.com
Sender: "linux-arm-kernel" <linux-arm-kernel-bounces@lists.infradead.org>
X-Spam-Status: No, score=-18.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Jai Menon <jai.menon@datadoghq.com>

ip_fast_csum() accumulates the trailing 32-bit header words without
end-around carry. Overflow of the 64-bit accumulator produces
incorrect IPv4 header checksums on TX and false checksum failures on RX.

Preserve the end-around carry while retaining two loads for a typical
20-byte IPv4 header.

An AI-based formal verification tool identified the carry loss in the
arm64 IPv4 receive path.

Fixes: 0e455d8e80aa ("arm64: Implement optimised IP checksum helpers")
Cc: stable@vger.kernel.org
Signed-off-by: Jai Menon <jai.menon@datadoghq.com>
---
All five arm64 checksum KUnit tests passed with GCC 15.2 and Clang 22.
Reference checks covered all valid IPv4 header lengths, all byte
alignments modulo 16, and both byte orders.

For a compile-time header length of 20 bytes, both compilers emit 12
instructions before and after the change. The microbenchmark used
cache-hot 20-byte inputs and 17 batches of 1,048,576 calls on a pinned
Neoverse-N1 core. Both rows use 20-byte headers. Each cell shows the
median before and after the change.

Length argument         GCC 15.2 (cycles/call)   Clang 22 (cycles/call)
Compile-time constant   6.21 -> 6.26             6.39 -> 6.58
Runtime value           7.54 -> 6.36             9.08 -> 6.78

An AI agent assisted with drafting and testing this patch.
---
 arch/arm64/include/asm/checksum.h | 21 ++++++++++++++-------
 1 file changed, 14 insertions(+), 7 deletions(-)

diff --git a/arch/arm64/include/asm/checksum.h b/arch/arm64/include/asm/checksum.h
index dc52b7336..d32969b16 100644
--- a/arch/arm64/include/asm/checksum.h
+++ b/arch/arm64/include/asm/checksum.h
@@ -23,18 +23,25 @@ static inline __sum16 csum_fold(__wsum csum)
 static inline __sum16 ip_fast_csum(const void *iph, unsigned int ihl)
 {
 	__uint128_t tmp;
-	u64 sum;
+	u64 sum, tail;
 	int n = ihl; /* we want it signed */
 
 	tmp = *(const __uint128_t *)iph;
-	iph += 16;
+	tail = *(const u32 *)(iph + 16);
+	iph += 20;
 	n -= 4;
-	tmp += ((tmp >> 64) | (tmp << 64));
-	sum = tmp >> 64;
-	do {
-		sum += *(const u32 *)iph;
+	while (--n > 0) {
+		tail += *(const u32 *)iph;
 		iph += 4;
-	} while (--n > 0);
+	}
+
+	/* Feed the pair's carry into the tail addition, then fold its carry. */
+	asm("adds\t%0, %1, %2\n\t"
+	    "adcs\t%0, %0, %3\n\t"
+	    "adc\t%0, %0, xzr"
+	    : "=&r" (sum)
+	    : "r" ((u64)tmp), "r" ((u64)(tmp >> 64)), "r" (tail)
+	    : "cc");
 
 	sum += ((sum >> 32) | (sum << 32));
 	return csum_fold((__force __wsum)(sum >> 32));

---
base-commit: 7cd8495c0f16275c4f9abe1cef09a7b5fcd6d046
change-id: 20261128-arm64-ip-fast-csum-carry-e50ae269a0fc

Best regards,
--  
Jai Menon <jai.menon@datadoghq.com>



