Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0FD52606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Wed, 16 Dec 2026 04:09:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Ga6+CdXU;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=grPx+fXa
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:To:From:Reply-To:Cc:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=JimUmmjwLsVVvmreG7z0om1yuXxrcQolafk+CgmYp/Y=; b=Ga6+CdXUNK0Olpe++qvu/Brc/N
	+kG/2P1UyLESkczbe2WxkeRU0TSkQG6kKaIVux2G6WSNFXrCuOpVm0RK7yWi+/Zl1fafg3PfVBNOL
	QEaVyiaOobL5BHSjx/tE+BfPdgkpEJ7jRB0B706Z/eU1pXa11bC2gmuL1YDwVQXZ5b6MK2a99WJKL
	gRabgUu/fwsw3dWVMZAS5Fr4aLHHJe27CkoO7SI09qcuYDQEhLvQR+ObofttdlzKs+V5xMJFcVYri
	Qx1JVaHzgyn6wZ5/6mHZ1t387GezkjhEZ8ROLZ69/yu9Oo318D0rs9qe0RqgCEjqfagQHZlCYSEgQ
	FSUjLduQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdgKk-0000000CMCe-417i;
	Wed, 16 Dec 2026 04:09:42 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdgKj-0000000CMCG-1wv4
	for linux-arm-kernel@lists.infradead.org;
	Wed, 16 Dec 2026 04:09:41 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id D71FE43670;
	Wed, 16 Dec 2026 04:09:40 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 49D611F01562;
	Wed, 16 Dec 2026 04:09:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797394180;
	bh=JimUmmjwLsVVvmreG7z0om1yuXxrcQolafk+CgmYp/Y=;
	h=From:To:Subject:Date;
	b=grPx+fXa7w50VLg6YbMTsAAUKFwIlno7qYXHFuTtbfQauuTZknvi6SHrUbe3tu8UG
	 hE8EQevyfYvH9tN+DfWzEUdHxe6W8rap/RGHYdqumJdddHdKpO+fDPTorCnXKhKNgg
	 oyM6ajpEz9G3aoTt2sWECsgQPfVcv4iZdqJVqbBp9NKqSG/tXGtLPKX6fhuz6bkTQg
	 /2IE+gaXfrtKmDDmMxZGYfIV9Pnd7APEu3FWhoVpAmw72GkMsQZhOnMDjAIN6nodqD
	 7253A89mmDGeM42BagmxwXGx+jMV6anrYHAQ16fT2v7t12UCJNfs6SkLt1QBKuUtq2
	 C8wmAlscWC6JA==
From: Damien Le Moal <dlemoal@kernel.org>
To: Viresh Kumar <vireshk@kernel.org>,
	Russell King <linux@armlinux.org.uk>,
	linux-arm-kernel@lists.infradead.org
Subject: [PATCH] arm: mach-spear: remove pata_arasan_cf_data.h include
Date: Wed, 16 Dec 2026 13:09:38 +0900
Message-ID: <20261216040938.440040-1-dlemoal@kernel.org>
X-Mailer: git-send-email 2.56.1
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
X-Spam-Status: No, score=-20.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

arch/arm/mach-spear/spear1310.c includes the file
linux/pata_arasan_cf_data.h but none of the definitions of that file are
used. Remove this include as it is not necessary.

Signed-off-by: Damien Le Moal <dlemoal@kernel.org>
---
 arch/arm/mach-spear/spear1310.c | 1 -
 1 file changed, 1 deletion(-)

diff --git a/arch/arm/mach-spear/spear1310.c b/arch/arm/mach-spear/spear1310.c
index 89d388388e02..e39782229356 100644
--- a/arch/arm/mach-spear/spear1310.c
+++ b/arch/arm/mach-spear/spear1310.c
@@ -11,7 +11,6 @@
 #define pr_fmt(fmt) "SPEAr1310: " fmt
 
 #include <linux/amba/pl022.h>
-#include <linux/pata_arasan_cf_data.h>
 #include <asm/mach/arch.h>
 #include <asm/mach/map.h>
 #include "generic.h"
-- 
2.56.1


