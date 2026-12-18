Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 61F1B606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Fri, 18 Dec 2026 00:43:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=pd4pGGL+;
	dkim=pass (2048-bit key) header.d=mail.de header.i=@mail.de header.a=rsa-sha256 header.s=mailde202009 header.b=1fdrj53r
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=+Znntm2P4ga47Vp/B40KxHvE+vp01XbeCpph45K71SU=; b=pd4pGGL+rpGe+P4C6wM+ymZf/z
	nmEztMHZvjoS7eTscYLX4/2p0XWk11mRE6EF+rvLWrJ0Pvqyj7I/aLFOW+rr5IXqao+O06ke+C7S5
	WhhJYKdBIxYfkFV0HMnM3Gm7u+IuBiZ4zh5j6Pl8bc2sht5TvSeAG670oJ/N/Wmx9BQ0MhzzqJMtI
	O9l6GvTXRR5Y69b/0DMqmuWKSGlIWw6N0m0fiX9xtGXhssl2h8Cn42/VIsqrTlx13shXrRb6j8VWu
	7x/W1uqKIB5zIuDUa23CM6buEhdYsWbLOi4k/l0FJ5C9Vw1zGfSpTe9uPVM9TbV9BzWWMFjfrX/k5
	Ke8CoYCw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeM47-00000000sT8-3VuN;
	Fri, 18 Dec 2026 00:43:19 +0000
Received: from shout11.mail.de ([2001:868:100:600::f153])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeM44-00000000sRq-3fAi
	for linux-arm-kernel@lists.infradead.org;
	Fri, 18 Dec 2026 00:43:18 +0000
Received: from shout02.mail.de (unknown [10.0.120.222])
	by shout11.mail.de (Postfix) with ESMTPS id 8483524072F;
	Fri, 18 Dec 2026 01:43:10 +0100 (CET)
Received: from postfix02.mail.de (postfix02.bt.mail.de [10.0.121.126])
	by shout02.mail.de (Postfix) with ESMTP id 6383A2415AC;
	Fri, 18 Dec 2026 01:43:10 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=mail.de;
	s=mailde202009; t=1797554590;
	bh=FKkFjSOhbWlpK43HNjOZQCF2g5vY95r44wxFe1Jv2ag=;
	h=From:To:Cc:Subject:Date:Message-ID:From:To:CC:Subject:Reply-To;
	b=1fdrj53r/pCcSuJ+FwMFAoNE5BpLme5aUpDSkQb02h+lW+Mem3/AUKklbbnWQ3Qvk
	 Lw4HASAVyGSjECaQz5UxM0c1f2X3lR4op+epN3x+gEJnBjI9vZ/DdECCeMLLuXx/2j
	 l8yJ3NLkIPsN8VIRf6ax4XFf1BG6KV6fklAbZfHpSGajMGYA+0LrL6tNZC5a/nG7ET
	 2NQ2bvQHgboQCF3QHLV4Rs1ZgU42tp74aaK0KCPnMmJapQk2+xC9fBOO3sPGUth0Gu
	 jSXVc+jOGQF2nE7WUZiC589GSVUqSkWiAZifBD7x3YkbwTdd0ij/6OWQY1du1SvxYV
	 u1JhJ0TkgY66w==
Received: from smtp01.mail.de (smtp01.bt.mail.de [10.0.121.211])
	by postfix02.mail.de (Postfix) with ESMTP id 3EC992405B5;
	Fri, 18 Dec 2026 01:43:10 +0100 (CET)
Received: from [127.0.0.1] (localhost [127.0.0.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp01.mail.de (Postfix) with ESMTPSA id 718A12406ED;
	Fri, 18 Dec 2026 01:43:05 +0100 (CET)
From: Thies Jahn <thiesjhv2@mail.de>
To: Sven Peter <sven@kernel.org>, Janne Grunau <j@jannau.net>, "Joerg Roedel (AMD)" <joro@8bytes.org>, Will Deacon <will@kernel.org>, Robin Murphy <robin.murphy@arm.com>
Cc: Neal Gompa <neal@gompa.dev>, asahi@lists.linux.dev, linux-arm-kernel@lists.infradead.org, iommu@lists.linux.dev, linux-kernel@vger.kernel.org
Subject: [PATCH] iommu/apple-dart: Reject stream IDs beyond the DART's stream count
Date: Fri, 18 Dec 2026 01:42:55 +0100
Message-ID: <179755457550.600.6748837817657374460@mail.de>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-purgate: clean
X-purgate: This mail is considered clean (visit http://www.eleven.de for further information)
X-purgate-type: clean
X-purgate-Ad: Categorized by eleven eXpurgate (R) https://www.eleven.de
X-purgate: This mail is considered clean (visit https://www.eleven.de for further information)
X-purgate: clean
X-purgate-size: 2214
X-purgate-ID: 154282::1797554590-86D848A6-238B0F71/0/0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261217_164317_075748_AB28D9E3 
X-CRM114-Status: GOOD (  14.34  )
X-Spam-Score: -2.5 (--)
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
X-Spam-Status: No, score=-13.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Thies Jahn <thiesjhv1@gmail.com>

apple_dart_of_xlate() takes the stream ID from the first "iommus"
argument and sets it in the per-DART sidmap without checking it against
dart->num_streams. sidmap holds DART_MAX_STREAMS (256) bits.

A stream ID between num_streams and 255 is set in sidmap, but the stream
is never configured because the loops that program TCR and TTBR stop at
num_streams, so the error goes unnoticed. A stream ID of 256 or more
makes set_bit() write past sidmap: into the next stream_maps[] entry,
where it corrupts the dart pointer that for_each_stream_map() later
dereferences, or past the end of the kzalloc'ed apple_dart_master_cfg
for the last entry.

Only a broken device tree can trigger this, but it should fail cleanly.
Return -EINVAL for stream IDs that the DART does not have.

Tested with a userspace harness that compiles apple_dart_of_xlate()
unchanged from the tree under AddressSanitizer: stream ID 16 on a
16-stream DART was accepted and ignored, 256 left stream_maps[1].dart
set to 0x1, and on the third DART set_bit() overflowed the heap
allocation. With this change all three return -EINVAL and valid IDs
are unaffected. Not tested on hardware.

The bug was found, and the fix and this message were written, by an AI
coding agent (Claude) that I run; I reviewed the result and take
responsibility for it.

Fixes: 46d1fb072e76 ("iommu/dart: Add DART iommu driver")
Signed-off-by: Thies Jahn <thiesjhv1@gmail.com>
---
 drivers/iommu/apple-dart.c | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/drivers/iommu/apple-dart.c b/drivers/iommu/apple-dart.c
index d8302128b465..fa095d8ab399 100644
--- a/drivers/iommu/apple-dart.c
+++ b/drivers/iommu/apple-dart.c
@@ -824,6 +824,11 @@ static int apple_dart_of_xlate(struct device *dev,
 		return -EINVAL;
 
 	sid = args->args[0];
+	if (sid >= dart->num_streams) {
+		dev_err(dev, "Invalid stream ID %u (DART has %u streams)\n",
+			args->args[0], dart->num_streams);
+		return -EINVAL;
+	}
 
 	if (args->args_count == 5) {
 		dma_addr_t length = ((dma_addr_t)args->args[3] << 32) | args->args[4];

base-commit: 426c963dc35117b206c5e74993efa201c8e8db85
-- 
2.47.3


