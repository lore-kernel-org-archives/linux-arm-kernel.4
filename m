Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4392B606A33B
	for <linux-arm-kernel@archiver.kernel.org>; Sat, 19 Dec 2026 11:33:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=nusFuN5T;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=casper.20170209 header.b=K2wVYbf7;
	dkim=pass (2048-bit key) header.d=cixtech.com header.i=@cixtech.com header.a=rsa-sha256 header.s=smtp-int header.b=owYbiiqe
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=HuNDSusUm+wFJAypvQAwnHn7zQ5Qf/HRGeys6D41YFg=; b=nusFuN5TpwaNb+
	zn1zhIdNYrdkez4i1MYDsN/cJ6xBdXsPFGtTJyOGZtI66uQw6ONCS78gAk8U0jelCE2zZYvxNDf4V
	7ScRk3JgJxzfdCwQeDF0PVtJxUJfHhcmxLbgY607777ayRyHGBuIuUypBLdGFUAmMpn1E4zBuWnHg
	2egs7/qLsLis43UV5zP3InBRlaFvHKGbE+1vUOwjpKusZfaaA8awbc+W3UGZDGxXTNBxGSpGwKjN1
	GjFxlYobnBqPYYN+rYnFoUl0AO27aBZtxrG4L3+hk59791AYllVIdiAAux7bXNRskWYkOC9ZxH8Gn
	U4QYElHOukjHvIXskNTA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xesgV-00000004gwB-2cgh;
	Sat, 19 Dec 2026 11:33:07 +0000
Received: from casper.infradead.org ([2001:8b0:10b:1236::1])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xesg0-00000004geo-0xKj
	for linux-arm-kernel@bombadil.infradead.org;
	Sat, 19 Dec 2026 11:32:36 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=casper.20170209; h=Content-Transfer-Encoding:MIME-Version:
	References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:Sender:Reply-To:
	Content-Type:Content-ID:Content-Description;
	bh=HuNDSusUm+wFJAypvQAwnHn7zQ5Qf/HRGeys6D41YFg=; b=K2wVYbf7rwSeXPZzJuHgpfUo5F
	ycms9Nx2WXvZncaUJdldwY0kkNKs512a0PjxGzGhUIhQLPVeopxdlUTPbja8ZFmb6eyAvcvCcUkrH
	wlS7CprV2O/KAn9RQKIuBKNAS2IdlNspY8ZzOL0KaJ4afJwtKREKo57I+wxjwc1lpRzXduGSYAMPV
	lYELXS/eVzFHvM21m9esdRbvTD9dcBNrIYuiNVaBzmXI4VdCOHh9GhZI7qBm7AjIPZJNBJtlw42XG
	AYPCuX9G/m+GWYnlCAfCmpYX1kO8wLDmESzOCPj++x65jH8g6AwdKRtzp/1pl0MXQa3n34qhCFp5U
	wl69VmAA==;
Received: from smtp.cixtech.com ([140.207.15.114])
	by casper.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xesfw-0000000Argc-3ER7
	for linux-arm-kernel@lists.infradead.org;
	Sat, 19 Dec 2026 11:32:35 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=cixtech.com;
	s=smtp-int; t=1797680067;
	bh=HuNDSusUm+wFJAypvQAwnHn7zQ5Qf/HRGeys6D41YFg=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=owYbiiqeHVy7z1wMlgMLnQBd9dVEjHDUZbneO1n63caG5eZTOYL6DmF1jM9tOlhsY
	 FjnnEfgLVd/MzLcm64INkYvxuD6pG5kXS9JA0xaIzyDDoAQ5IAHcNoh2RTlhT83JDE
	 rM25EVRdRzds305xjW/x/p/t0ZWcgqpbuSNTmRZuzOsVAjPz7G8rTYfYF2AJybBKhY
	 DcPtCM/1d9UvHqTG5ppzP3VTkkpZ1a0dOsPIIKbx1CS5LtzCrQcwnGGpizNvR5E5QH
	 VBwm5sgTIr3kDliXnwd6t+8Z0AizsAIjyvhJaNTRcp1PaWrzLGCSmNbsa7lzECjm8N
	 voujfWlZjX67w==
From: Jelly Jia <Jelly.Jia@cixtech.com>
To: vkoul@kernel.org,
	Frank.Li@kernel.org,
	robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org,
	robin.murphy@arm.com
Cc: devicetree@vger.kernel.org,
	cix-kernel-upstream@cixtech.com,
	dmaengine@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	jelly.jia@cixtech.com,
	joakim.zhang@cixtech.com
Subject: [PATCH v9 08/15] dmaengine: arm-dma350: Order includes
Date: Sat, 19 Dec 2026 19:31:05 +0800
Message-ID: <20261219113112.2900649-9-Jelly.Jia@cixtech.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261219113112.2900649-1-Jelly.Jia@cixtech.com>
References: <20261219113112.2900649-1-Jelly.Jia@cixtech.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261219_113232_998281_1428CCD4 
X-CRM114-Status: UNSURE (   9.27  )
X-CRM114-Notice: Please train this message.
X-Spam-Score: -2.1 (--)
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
X-Spam-Status: No, score=-20.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Sort the existing includes alphabetically.

Link: https://lore.kernel.org/axMZG43wX_tu2Qu7@SMW015318/
Reviewed-by: Frank Li <Frank.Li@nxp.com>
Signed-off-by: Jelly Jia <Jelly.Jia@cixtech.com>
---
 drivers/dma/arm-dma350.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/drivers/dma/arm-dma350.c b/drivers/dma/arm-dma350.c
index 316b86ebdfc08ea01f05a32910bf34b37aa30e32..b8b1bb1fb2f980febe489a6441753ec7e796a7b9 100644
--- a/drivers/dma/arm-dma350.c
+++ b/drivers/dma/arm-dma350.c
@@ -3,12 +3,12 @@
 // Arm DMA-350 driver
 
 #include <linux/bitfield.h>
-#include <linux/dmaengine.h>
 #include <linux/dma-mapping.h>
+#include <linux/dmaengine.h>
 #include <linux/io.h>
 #include <linux/iopoll.h>
-#include <linux/of.h>
 #include <linux/module.h>
+#include <linux/of.h>
 #include <linux/platform_device.h>
 
 #include "dmaengine.h"
-- 
2.54.0


