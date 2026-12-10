Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 18ACB606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 10 Dec 2026 17:52:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=ByrPL5ti;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=P7OQAxwR
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:Cc:To:From:
	Subject:Message-ID:References:Mime-Version:In-Reply-To:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=67hZ2DXa3XgPS+jAA+2lidRFIk+N7wdxWSZW7QN3qr0=; b=ByrPL5tiewQgxJi3euSlp1Ys8K
	v8WsLMkx+om877J2yKrxhBWEFjKtfxhXmPudMdCgOP28g9V3U/PQ+DKomOenjrh1L8OuwiJI+4a//
	mzkPUhQ+d73DJjn4/Vz1LBctuXlBzO3WQng+cW67G/h5cRv9ol8kHcBN87GbG7H1RpVFFcMS4tlnu
	xiWrQbwotQNi8q8subiEevZp//oiZJxMtD6y69l4Huh8c/4Xvn6YWwpWSXjxxv8B0951SM8xBoJxz
	nNQioLPTp1YDpWWkkUSltv2g49FDJ5o4s4suZYyrCTZ7V0aaHxIOQVHHO7FOKGqNSRcipWsbfRONm
	+54iICOA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbiJp-0000000GB1c-2dMq;
	Thu, 10 Dec 2026 17:52:37 +0000
Received: from mail-wm1-x345.google.com ([2a00:1450:4864:20::345])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbiJh-0000000GAul-1Ruz
	for linux-arm-kernel@lists.infradead.org;
	Thu, 10 Dec 2026 17:52:30 +0000
Received: by mail-wm1-x345.google.com with SMTP id 5b1f17b1804b1-4bc1a133e70so8469705e9.1
        for <linux-arm-kernel@lists.infradead.org>; Thu, 10 Dec 2026 09:52:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796925147; x=1797529947; darn=lists.infradead.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=67hZ2DXa3XgPS+jAA+2lidRFIk+N7wdxWSZW7QN3qr0=;
        b=P7OQAxwRHM9oDkry655twbRwihY3k/AfPab+/Z7pZYUOAIDvrsj+2I7Gz+EaO3Otzj
         9mnp9laVdD+LMTYdMOHkD0CFs++BfxeuvRYPGxZQ2oihpLHHwKz1uK3FmIti2EtpLqyI
         CehK6aP9W9zT3rEA+/xhNlizT+2gQctn4Id/vzM4QRIDGhX6F5ExiVBIaGhOalXjpAmP
         /3RHUvyP1lJGKU4+nwysS+V3A49iUT4JRQCDFRRSWvobufu0eW09Z0YbTd29nyzfZUD4
         RZXpk3xG8eq0WM80kwzlo0xh6fNfJ9qrEgTvXW6M9A+Gg2xOyM5Z/id8jjpcTx6dy63D
         23uA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796925147; x=1797529947;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=67hZ2DXa3XgPS+jAA+2lidRFIk+N7wdxWSZW7QN3qr0=;
        b=g14LJWs2Y/DAWDq7+q1mO118/FvvKxvRCsdScnC4oYEdfI8/ztl/T7LfrqP9nt3fxy
         3uJD7mAl2rbHnbXPgzts4PZKtOJwwhPgQgb2EYYb2+IgxE1FvITsEqP2NYLzLkfeYp33
         n/jgtM7NNp1SdC6WHo+i8DIUWRuLsDZmnjSQs0Egq6vapr4/URjEF29vkboYkDsdUMfl
         V2xnynDDYrqvqK8Xa6JUxsKaD6aGFa48Ffgir2g5bs2qW/b8pGVi1wVVCHOJ/0jC/heu
         4bVmstKlj9j+wgRVX9cP89whMiqSqGoMGaGomfhJIRi3GuzYlOLNtjIYpsqi5geMKJmY
         SXcQ==
X-Forwarded-Encrypted: i=1; AL+hErFOt9FXWB/3EcC4xgQSbaQWDKKi8Mm8GroWnf3AkYtkeDYsB+KO3GHJtBkGsJQWYMfDag1Gr/vGD+XtzIIX4mMb@lists.infradead.org
X-Gm-Message-State: APuU4Z/ReTxrzNfA0QZRB72q0qL7Icau526MH/3ZTtcTUZRx146KB31D
	cMLtkMkwpmW0NcBum5rEcts4z6wJGDflocSGRXTGkQZOtXex5YCLxmdahOcpoRKDcN1DwiHzNB7
	CB8J8tmdnf7tcj9B6Gz6Klg==
X-Received: from wmtf12.prod.google.com ([2002:a05:600c:8b4c:b0:4bc:1a56:a102])
 (user=vdonnefort job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:600c:6c8f:b0:4bc:1aec:987d with SMTP id 5b1f17b1804b1-4bc27a2e318mr1394465e9.14.1796925146457;
 Thu, 10 Dec 2026 09:52:26 -0800 (PST)
Date: Thu, 10 Dec 2026 17:52:03 +0000
In-Reply-To: <20261210175209.224169-1-vdonnefort@google.com>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <20261210175209.224169-1-vdonnefort@google.com>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261210175209.224169-4-vdonnefort@google.com>
Subject: [PATCH v4 3/9] dma-contiguous: Expose rmem_cma_ops
From: Vincent Donnefort <vdonnefort@google.com>
To: catalin.marinas@arm.com, will@kernel.org, rppt@kernel.org, 
	akpm@linux-foundation.org, m.szyprowski@samsung.com, jenswi@kernel.org, 
	robh@kernel.org, krzk+dt@kernel.org, conor+dt@kernel.org
Cc: mark.rutland@arm.com, robin.murphy@arm.com, ryan.roberts@arm.com, 
	sumit.garg@kernel.org, sudeep.holla@kernel.org, ardb@kernel.org, 
	thierry.reding@kernel.org, david@kernel.org, danielmentz@google.com, 
	linux-arm-kernel@lists.infradead.org, linux-mm@kvack.org, 
	iommu@lists.linux.dev, op-tee@lists.trustedfirmware.org, 
	devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
	Vincent Donnefort <vdonnefort@google.com>
Content-Type: text/plain; charset="UTF-8"
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261210_095229_448290_5EDB2FB7 
X-CRM114-Status: GOOD (  14.64  )
X-Spam-Score: -9.5 (---------)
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
X-Spam-Status: No, score=-27.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIMWL_WL_MED,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT,
	USER_IN_DEF_DKIM_WL autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Expose rmem_cma_ops via a kernel/dma-private header so the upcoming
lendable-dma-pool reserved-memory handler can wrap the CMA callbacks
instead of duplicating them.

Signed-off-by: Vincent Donnefort <vdonnefort@google.com>
---
 kernel/dma/contiguous.c |  4 +++-
 kernel/dma/contiguous.h | 10 ++++++++++
 2 files changed, 13 insertions(+), 1 deletion(-)
 create mode 100644 kernel/dma/contiguous.h

diff --git a/kernel/dma/contiguous.c b/kernel/dma/contiguous.c
index 90937dc7c627..22d6e54aea35 100644
--- a/kernel/dma/contiguous.c
+++ b/kernel/dma/contiguous.c
@@ -46,6 +46,8 @@
 #include <linux/cma.h>
 #include <linux/nospec.h>
 
+#include "contiguous.h"
+
 #ifdef CONFIG_CMA_SIZE_MBYTES
 #define CMA_SIZE_MBYTES CONFIG_CMA_SIZE_MBYTES
 #else
@@ -578,7 +580,7 @@ static int __init rmem_cma_setup(unsigned long node, struct reserved_mem *rmem)
 	return 0;
 }
 
-static const struct reserved_mem_ops rmem_cma_ops = {
+const struct reserved_mem_ops rmem_cma_ops = {
 	.node_validate  = rmem_cma_validate,
 	.node_fixup	= rmem_cma_fixup,
 	.node_init	= rmem_cma_setup,
diff --git a/kernel/dma/contiguous.h b/kernel/dma/contiguous.h
new file mode 100644
index 000000000000..9b1fdbfc794f
--- /dev/null
+++ b/kernel/dma/contiguous.h
@@ -0,0 +1,10 @@
+/* SPDX-License-Identifier: GPL-2.0 */
+#ifndef _KERNEL_DMA_CONTIGUOUS_H
+#define _KERNEL_DMA_CONTIGUOUS_H
+
+#ifdef CONFIG_OF_RESERVED_MEM
+struct reserved_mem_ops;
+extern const struct reserved_mem_ops rmem_cma_ops;
+#endif
+
+#endif /* _KERNEL_DMA_CONTIGUOUS_H */
-- 
2.56.1.987.g2ec0ab4260-goog


