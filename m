Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D077D606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 14 Dec 2026 10:57:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=ii/qRTgu;
	dkim=pass (2048-bit key) header.d=cixtech.com header.i=@cixtech.com header.a=rsa-sha256 header.s=smtp-int header.b=ZYNA6pd6
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=gE6VFKwZvNnsAisA7vYtfBotWtyhLvZ0gEBpaRa1HUw=; b=ii/qRTgup5qAN6
	45dj7HbZkTgBbDOKv/bRgz6/Z0oge4mScLLHSVtrhlcqC0G2B7v6bwhiEC1j9AlPic/0VYm+dloGF
	BfgLMrlaziDGmpvsenZvFxebItVJs1cmlYEpj3kyMizqZWKlJgbozRTTA6XCYoJJ3iMy+vDTnmQHi
	HTwv4lZZI795/oLM1Tp2pD/PBPO2ta3qYsYuZfzg9uiBygYLbra+tqPMETduPeq1RNo/C7g650DWh
	8Pd4T1zmPEMUx5w0kuFZPfr8VN9CWwaXrs7Yfx3o1lfPhzupVv3hKwffXkNDVoYA3t7EwVRziBP/B
	+NlhvLSCbWp5C5faq5hg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd3jw-00000007D3y-1euv;
	Mon, 14 Dec 2026 10:57:08 +0000
Received: from smtp.cixtech.com ([140.207.15.114])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd3jn-00000007CtH-3CxT
	for linux-arm-kernel@lists.infradead.org;
	Mon, 14 Dec 2026 10:57:02 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=cixtech.com;
	s=smtp-int; t=1797245925;
	bh=gE6VFKwZvNnsAisA7vYtfBotWtyhLvZ0gEBpaRa1HUw=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=ZYNA6pd6av6EcsnOYo9KF0fz7PpvfZLVHLrjkIm8VDckxmukfinb1+g0vLZRAYwzm
	 v/oWiLfqW1BWLif+GhrTXgiNt6O0uFF1iaKPkyWKN2fpTzgVtZJiARMgHwpv4cehBc
	 TBgEwNsT7q7pUtD/VofHSZ0VS6fySRBxQpUI2VBOAGge5C7GOCElUABBmKE5gI2NYq
	 bUcjdFS1/uH3Bnji+d8cr7H2BKgjUeU7Q1G8NBY+OxmaPiXThMSduwWYvMOn5CmGw/
	 ZSgJPMAQMFYRFgxxnQa1RnUma8H3OEE6f7b3ZPLAwxhApvwt2jB0uw5m30os+EtNwZ
	 P/NTsjkIMgATA==
From: Jelly Jia <jelly.jia@cixtech.com>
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
	jelly.jia@cixtech.com
Subject: [PATCH v8 08/15] dmaengine: arm-dma350: Order includes
Date: Mon, 14 Dec 2026 18:56:25 +0800
Message-ID: <20261214105632.1938335-9-jelly.jia@cixtech.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261214105632.1938335-1-jelly.jia@cixtech.com>
References: <20261214105632.1938335-1-jelly.jia@cixtech.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261214_025700_082323_B3FD55AF 
X-CRM114-Status: UNSURE (   8.72  )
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
X-Spam-Status: No, score=-20.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Jelly Jia <Jelly.Jia@cixtech.com>

Sort the existing includes alphabetically.

Link: https://lore.kernel.org/axMZG43wX_tu2Qu7@SMW015318/
Signed-off-by: Jelly Jia <Jelly.Jia@cixtech.com>
---
 drivers/dma/arm-dma350.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/drivers/dma/arm-dma350.c b/drivers/dma/arm-dma350.c
index 1dae0f104a76..a273c41053ff 100644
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


