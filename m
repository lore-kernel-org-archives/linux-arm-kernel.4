Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DCABE606A338
	for <linux-arm-kernel@archiver.kernel.org>; Wed, 23 Dec 2026 13:37:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=jzT3CENe;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=RYM/DA7L
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=cBM3PaJvrim6h2ZvZ482DUPLiqPAHN+h0b1Tx8NPqx4=; b=jzT3CENeqQWr18
	6hbBOHkVLpCrL+YVH5SBymDzTlD7ugbfiCRAWDLidh8jIOGSMXOTR9wD9AYmeMhkTcZSCb3//dUV4
	mWJiJbcScYpAlYX5kmJu7twaaLSJDeMtTMIEjalta+FNsU2SPML3RYCo0f4FHE/NPWo02wPWoZmYA
	6IaDU0Cusb8I7RSL4rmlbluUTU29WWSZL3dVRPMKCOZNzIe8TobWb5+iZOTm65jOu7FxMjkyARa4Q
	51pwxxVy8Gliz7NparZBHjrNF9eSa/uqgEIvpNFbX7C8aF79iPqbBrZUmbe52i3ESEYD3upDXgl1P
	Gm88avbG2o+8AJcM/cOg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgMX1-0000000DWpo-19re;
	Wed, 23 Dec 2026 13:37:27 +0000
Received: from foss.arm.com ([217.140.110.172])
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgMWy-0000000DWkf-2tuW
	for linux-arm-kernel@lists.infradead.org;
	Wed, 23 Dec 2026 13:37:26 +0000
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 0655C152B;
	Wed, 23 Dec 2026 05:37:21 -0800 (PST)
Received: from e132581.arm.com (unknown [10.2.196.114])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id D0C4F3F85F;
	Wed, 23 Dec 2026 05:37:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1798033043; bh=PaCRA8cqunDqeuSEp+bSiaAXqkvqcSfe1cUmK14OZ3k=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:From;
	b=RYM/DA7L3zgTOzvvQRuChYSguExoe8m+XItfssytiU0JtdQbyIiAcdO/ODMs1jlK+
	 DZh3TX/l6v559sLJu/qobJkEZa/e1naVTRyXyNCY9wCY7+6AKXOHjyJaeijtkFsy2J
	 IVB4cqQ/N3SuaqdJXMQuJSaDtLgZCcjEwftkZ8lQ=
From: Leo Yan <leo.yan@arm.com>
Date: Wed, 23 Dec 2026 13:36:53 +0000
Subject: [PATCH v4 09/20] coresight: trbe: Report truncated trace on buffer
 update errors
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261223-trbe_enable_disable_irq_handle_refactor-v4-9-584bcc1bd974@arm.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798033021; l=1727;
 i=leo.yan@arm.com; s=20250604; h=from:subject:message-id;
 bh=PaCRA8cqunDqeuSEp+bSiaAXqkvqcSfe1cUmK14OZ3k=;
 b=R6kpQ4ygSd565CjfZlFLhlIz0A/VOXG0Sy4Hn1ykBotAlrOcZIMi2wzjY+ffobct8TPPo/rQ+
 FscK1XiO9akB0vCpPVS/Smi5ZZo+d6G8N9tdSdDzSrHArd5KdA12p+i
X-Developer-Key: i=leo.yan@arm.com; a=ed25519;
 pk=k4BaDbvkCXzBFA7Nw184KHGP5thju8lKqJYIrOWxDhI=
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261223_053724_817706_7F41F119 
X-CRM114-Status: GOOD (  13.14  )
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

When arm_trbe_update_buffer() handles a pending interrupt that is
not a wrap event, it discards the buffer by returning zero. The AUX
output is not marked as truncated, so userspace is not informed of
the lost trace.

Set PERF_AUX_FLAG_TRUNCATED before returning zero so perf reports
the trace loss when closing the AUX output.

Fixes: 3fbf7f011f24 ("coresight: sink: Add TRBE driver")
Reviewed-by: James Clark <james.clark@linaro.org>
Reviewed-by: Suzuki K Poulose <suzuki.poulose@arm.com>
Signed-off-by: Leo Yan <leo.yan@arm.com>
---
 drivers/hwtracing/coresight/coresight-trbe.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/drivers/hwtracing/coresight/coresight-trbe.c b/drivers/hwtracing/coresight/coresight-trbe.c
index 0dd76f2e8b14f99f2460c7f6ffbf11b7fc25dc44..66040c50515b10fdfcc96d175ff6e755bba40e75 100644
--- a/drivers/hwtracing/coresight/coresight-trbe.c
+++ b/drivers/hwtracing/coresight/coresight-trbe.c
@@ -295,8 +295,7 @@ static void trbe_report_wrap_event(struct perf_output_handle *handle)
 	 * Setting the TRUNCATED flag would move the event to STOPPED
 	 * state unnecessarily, even when there is space left in the
 	 * ring buffer. Using the COLLISION flag doesn't have this side
-	 * effect. We only set TRUNCATED flag when there is no space
-	 * left in the ring buffer.
+	 * effect.
 	 */
 	perf_aux_output_flag(handle, PERF_AUX_FLAG_COLLISION);
 }
@@ -881,6 +880,7 @@ static unsigned long arm_trbe_update_buffer(struct coresight_device *csdev,
 		 * errors and as such buffer is empty.
 		 */
 		if (act != TRBE_FAULT_ACT_WRAP) {
+			perf_aux_output_flag(handle, PERF_AUX_FLAG_TRUNCATED);
 			size = 0;
 			goto done;
 		}

-- 
2.34.1


