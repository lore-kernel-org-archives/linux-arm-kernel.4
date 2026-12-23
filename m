Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DB597606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Wed, 23 Dec 2026 13:38:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=sCP+yoon;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=KlgtDBPl
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=CqeqTajyRHBgda94MO7zsAnN8BtG5i7NCboyNLiWzik=; b=sCP+yooncHAkK+
	O5dchSo3rTVrVHlgxtyiAXhXsrln/w9sXRGrhcTkguCaXRG786H0Jz8UpQVXN9bQPVbYb5ut7A54+
	S8jSnJ4lg+TN0bvWLjkRLoxt33gu+s03Uys9ZABBloCIOqKwNwmPSahIu046JVrwWHmxvqPhX9lGp
	avjz6TroWrcxpL9MXuBJfkozns66979UUxWzGaKtGWdZ+lyifJNi9iegOaAGSmq6fQw0TXHfO33Pl
	pGJWXB2s4dh31bVqxJ4m5RucbNswAcKd/jIuwrxaJ4iDceEXChfzIEDveRjn5AjLAFjFF8Cp2Vd3Y
	PkAWuU0M3/vyYcFazXsQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgMY9-0000000DXae-2eCg;
	Wed, 23 Dec 2026 13:38:37 +0000
Received: from foss.arm.com ([217.140.110.172])
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgMX2-0000000DWrS-282H
	for linux-arm-kernel@lists.infradead.org;
	Wed, 23 Dec 2026 13:37:33 +0000
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 576B61575;
	Wed, 23 Dec 2026 05:37:25 -0800 (PST)
Received: from e132581.arm.com (unknown [10.2.196.114])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id 2FB843F85F;
	Wed, 23 Dec 2026 05:37:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1798033048; bh=73XUtY06MaPDYNErqSqLEI485nuz7v9auFHOVn6olIY=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:From;
	b=KlgtDBPlJt1+TzHYLco71RapC5dBDjwvvXBSfzqSsFcD8Fle/xeN+31CdlCuZUNBa
	 VF2jBdPOlIwjhKQrqLNycZs83boGeL02WLdB27mTXJqAMHdGfc/7Mabq97utg//SmZ
	 G/5gQRm5fZep5+X5xjcNg0QzwuySA+wkZSu/oBdY=
From: Leo Yan <leo.yan@arm.com>
Date: Wed, 23 Dec 2026 13:36:55 +0000
Subject: [PATCH v4 11/20] coresight: trbe: Drop redundant disable from
 enable path
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261223-trbe_enable_disable_irq_handle_refactor-v4-11-584bcc1bd974@arm.com>
References: <20261223-trbe_enable_disable_irq_handle_refactor-v4-0-584bcc1bd974@arm.com>
In-Reply-To: <20261223-trbe_enable_disable_irq_handle_refactor-v4-0-584bcc1bd974@arm.com>
To: Suzuki K Poulose <suzuki.poulose@arm.com>, 
 Mike Leach <mike.leach@arm.com>, James Clark <james.clark@linaro.org>, 
 Alexander Shishkin <alexander.shishkin@linux.intel.com>, 
 Anshuman Khandual <anshuman.khandual@arm.com>, 
 Tamas Petz <tamas.petz@arm.com>, Tamas Zsoldos <tamas.zsoldos@arm.com>, 
 Suyash Mahar <smahar@meta.com>, Amir Ayupov <aaupov@fb.com>
Cc: linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org, 
 coresight@lists.linaro.org, Leo Yan <leo.yan@arm.com>
X-Mailer: b4 0.14.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798033021; l=1507;
 i=leo.yan@arm.com; s=20250604; h=from:subject:message-id;
 bh=73XUtY06MaPDYNErqSqLEI485nuz7v9auFHOVn6olIY=;
 b=yaAL4PA1jEGHjmQWt5lVjAfrUkeVAdN0nTrjE2S6FY9OhErhV+saU61bj58fAS9Z9RmI8x41F
 IW06bBdISYKAn9QGYVbNxv4QM/tWUkPS8aa0UGJAq51fGLpv2YZw02/
X-Developer-Key: i=leo.yan@arm.com; a=ed25519;
 pk=k4BaDbvkCXzBFA7Nw184KHGP5thju8lKqJYIrOWxDhI=
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261223_053731_991605_CD67F71C 
X-CRM114-Status: UNSURE (   9.21  )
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
X-Spam-Status: No, score=-20.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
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
index d6abb5e9fa509ced86f0d0069b5b703090e58134..4b073ba4ac14f8a2118e6f3d8ccd147e8ac9b227 100644
--- a/drivers/hwtracing/coresight/coresight-trbe.c
+++ b/drivers/hwtracing/coresight/coresight-trbe.c
@@ -666,7 +666,6 @@ static void trbe_enable_hw(struct trbe_buf *buf)
 	WARN_ON(buf->trbe_hw_base < buf->trbe_base);
 	WARN_ON(buf->trbe_write < buf->trbe_hw_base);
 	WARN_ON(buf->trbe_write >= buf->trbe_limit);
-	set_trbe_disabled(buf->cpudata);
 	set_trbe_base_pointer(buf->trbe_hw_base);
 	set_trbe_write_pointer(buf->trbe_write);
 

-- 
2.34.1


