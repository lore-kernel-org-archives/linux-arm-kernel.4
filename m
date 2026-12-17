Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8CCE2606B7CB
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 17 Dec 2026 16:03:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=q2C5D1Hk;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=dd9zJMcq
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=OsWnSKjc0XbFPadqBSCHCGxRvwGiGBusu0XBAg3pVSM=; b=q2C5D1HkwFf09h
	pKSxKhotRxQtHA2GCA0KKWxgjiewjv0+WGsbHjV5/VgXI6ATQ4Aoc7M45bQCcJGfyXF4Ej6IGXXM5
	i71278Euhql33JtCUSAGOmYMorq6ruLXNbznRvjd2eqjlQ2EVpAcYypT3urjd6P3mz+nv/4HYZ+Gu
	ckQ/12aiSnfvXd7F6ZYcqt3ZzAzyrVlf4LLfBmWyte98srv2Sblwr4mwDobtw5mn0/Jd1G/fM6Dxp
	0pFXL0nF7M+yaTn/dpo4gA8H4XFCW4HLnws7y+bn76g/uXTWEOuOqZO/SLtXyFNkUKU0qd6YV+L6R
	2TOB6i+UpQxGiYWPMJtA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeDwz-0000000HHbd-1dRT;
	Thu, 17 Dec 2026 16:03:25 +0000
Received: from foss.arm.com ([217.140.110.172])
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeDwo-0000000HHU3-0Idq
	for linux-arm-kernel@lists.infradead.org;
	Thu, 17 Dec 2026 16:03:15 +0000
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id BDA811476;
	Thu, 17 Dec 2026 08:03:10 -0800 (PST)
Received: from e132581.arm.com (unknown [10.2.196.114])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id 97A763F628;
	Thu, 17 Dec 2026 08:03:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1797523393; bh=AXoVvK/8dMtEYZcKhBcLXmT3wx5s4NOg+dsviqeL7tk=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:From;
	b=dd9zJMcqTKYV+2UePDNfg8utt8c4SLs4RsUtctFd/nsDoTXZKzROmLGcbUg7qhqBl
	 jqIqAlG70bMl8XTYDAgzf/TS67eTpneEGBHbci8iRBuvhK8PQm3bdgVQrJBY4EyXX1
	 pIDuJogYKiJnJUm8itCSeb3PyVFfF2/B5L08cVqg=
From: Leo Yan <leo.yan@arm.com>
Date: Thu, 17 Dec 2026 16:02:48 +0000
Subject: [PATCH v3 09/20] coresight: trbe: Drop redundant disable from
 enable path
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261217-trbe_enable_disable_irq_handle_refactor-v3-9-5dd125dcbc15@arm.com>
References: <20261217-trbe_enable_disable_irq_handle_refactor-v3-0-5dd125dcbc15@arm.com>
In-Reply-To: <20261217-trbe_enable_disable_irq_handle_refactor-v3-0-5dd125dcbc15@arm.com>
To: Suzuki K Poulose <suzuki.poulose@arm.com>, 
 Mike Leach <mike.leach@arm.com>, James Clark <james.clark@linaro.org>, 
 Alexander Shishkin <alexander.shishkin@linux.intel.com>, 
 Anshuman Khandual <anshuman.khandual@arm.com>, 
 Tamas Petz <tamas.petz@arm.com>, Tamas Zsoldos <tamas.zsoldos@arm.com>, 
 Suyash Mahar <smahar@meta.com>, Amir Ayupov <aaupov@fb.com>
Cc: linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org, 
 coresight@lists.linaro.org, Leo Yan <leo.yan@arm.com>
X-Mailer: b4 0.14.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797523371; l=1507;
 i=leo.yan@arm.com; s=20250604; h=from:subject:message-id;
 bh=AXoVvK/8dMtEYZcKhBcLXmT3wx5s4NOg+dsviqeL7tk=;
 b=wH0lGzxtCN9jt4FYJeKXzn1kQ+RyHXVmdJnD+5BQXtAdz/GdEg7z1JlwWD5NDS5B7lwlUNS/R
 96N+8XfT/g7BBFyQnMF9P0N7WjaSnTKwc/S6xmWXufVyN3n+hIY4TIG
X-Developer-Key: i=leo.yan@arm.com; a=ed25519;
 pk=k4BaDbvkCXzBFA7Nw184KHGP5thju8lKqJYIrOWxDhI=
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261217_080314_162699_198D32A7 
X-CRM114-Status: UNSURE (   8.98  )
X-CRM114-Notice: Please train this message.
X-Spam-Score: -4.4 (----)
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

TRBE is already disabled on entry to trbe_enable_hw(). During CPU
setup, trbe_reset_local() clears TRBLIMITR_EL1.E. The normal disable
path clears the same bit when tracing stops, and the IRQ handler
disables TRBE before restarting it.

Drop the redundant call to set_trbe_disabled() from trbe_enable_hw().

Arm ARM rule R_DJMDD (DDI 0487 M.c, D6.2.2) allows the PE to ignore
writes to TRBBASER_EL1 and TRBPTR_EL1 in self-hosted mode when
TRBLIMITR_EL1.E is set. Even without the call to set_trbe_disabled(),
TRBLIMITR_EL1.E remains clear until the driver has programmed both
registers.

Reviewed-by: James Clark <james.clark@linaro.org>
Reviewed-by: Suzuki K Poulose <suzuki.poulose@arm.com>
Signed-off-by: Leo Yan <leo.yan@arm.com>
---
 drivers/hwtracing/coresight/coresight-trbe.c | 1 -
 1 file changed, 1 deletion(-)

diff --git a/drivers/hwtracing/coresight/coresight-trbe.c b/drivers/hwtracing/coresight/coresight-trbe.c
index afc780c4c507e1c53344aceb732635fbdaee459f..33460019bcc48dba167f40df883ac8126a913af1 100644
--- a/drivers/hwtracing/coresight/coresight-trbe.c
+++ b/drivers/hwtracing/coresight/coresight-trbe.c
@@ -665,7 +665,6 @@ static void trbe_enable_hw(struct trbe_buf *buf)
 	WARN_ON(buf->trbe_hw_base < buf->trbe_base);
 	WARN_ON(buf->trbe_write < buf->trbe_hw_base);
 	WARN_ON(buf->trbe_write >= buf->trbe_limit);
-	set_trbe_disabled(buf->cpudata);
 	set_trbe_base_pointer(buf->trbe_hw_base);
 	set_trbe_write_pointer(buf->trbe_write);
 

-- 
2.34.1


