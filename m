Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EC773606A32C
	for <linux-arm-kernel@archiver.kernel.org>; Fri,  4 Dec 2026 15:48:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Y6B+5dM2;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=QXWQHqKs
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:Message-Id:
	Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:From:
	Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender
	:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=vwavq7FF6Txki2krlfM4D9PnhpMblD/01UslLtaKscE=; b=Y6B+5dM26f8YHGxwRaKH6FZ2XB
	mCeR+xkXx7d9Uky78kHSUWnneZIiMcRlZICa1GVF0XhAuqVn44N8FMxskz/uZI09NwtR6lvWp2iaG
	Xwh2Cgmq6L4U25qaZqn73XQcanrkevwfzCZOSoCJHJFN+n0QeleF7mn0pHIZJZwZJ5TUjEHYwxq5C
	qLOCVrOVKd4PY4+b5m41g/klWfFeTBp7Xh69mNRUXfl0GunrS80CoqAJmHn/BWxwETwjJ9XgQq6lg
	uo3NEpAph9f/el9FgTFMxmWqzcO0YeOJv4PPr/GXvCqyMm+drbBTkoS6tDhoPa7ulUj6Aeq7wS66f
	b8dGIiaA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZVVs-00000000ort-47sL;
	Fri, 04 Dec 2026 15:47:57 +0000
Received: from foss.arm.com ([217.140.110.172])
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZVVp-00000000oq1-2w7g
	for linux-arm-kernel@lists.infradead.org;
	Fri, 04 Dec 2026 15:47:54 +0000
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 4F7CA14BF;
	Fri,  4 Dec 2026 07:47:48 -0800 (PST)
Received: from e132581.arm.com (unknown [10.2.196.114])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id 5579A3F632;
	Fri,  4 Dec 2026 07:47:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1796399271; bh=/O1sE9tRPpJnshIu+MJbYiNyi+nJ3WPvEkWc5jghjcY=;
	h=From:Date:Subject:To:Cc:From;
	b=QXWQHqKsPelg8eRW3++Y1Yml5+BGVXOTqulurigRTT5627fmDS5YGE7h690Y9O6dn
	 gPpJS1NarN2J9IWwpRJGbTfVRVDA+Q4Wn07ItKJQkw7yox4pSP5gPuApPa5Cx1QoY5
	 4UaavnP8CJJNrY0ayONb0aWGSUeoVNDTDVnyLVNE=
From: Leo Yan <leo.yan@arm.com>
Date: Fri, 04 Dec 2026 15:47:41 +0000
Subject: [PATCH] perf/arm-cmn: Terminate the discovered node array
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261204-b4-arm_cmn_fix_node_sentinel-v1-1-021075ebdcd7@arm.com>
X-B4-Tracking: v=1; b=H4sIAJzgEmsC/x3MUQqDMBBF0a3IfDeQxCjYrZQSor7oQB1LIqUQ3
 LvBzwOXWygjMTI9m0IJP868S4V5NDStQRYonqvJatsbq50anQpp89MmPvLfyz7DZ8jBgo9yeuw
 c2jDEqKkuvgk1uvev93leadNN9m4AAAA=
X-Change-ID: 20261204-b4-arm_cmn_fix_node_sentinel-40b54e3a9ff0
To: Robin Murphy <robin.murphy@arm.com>, Will Deacon <will@kernel.org>, 
 Mark Rutland <mark.rutland@arm.com>
Cc: linux-arm-kernel@lists.infradead.org, linux-perf-users@vger.kernel.org, 
 Leo Yan <leo.yan@arm.com>
X-Mailer: b4 0.14.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796399270; l=1306;
 i=leo.yan@arm.com; s=20250604; h=from:subject:message-id;
 bh=/O1sE9tRPpJnshIu+MJbYiNyi+nJ3WPvEkWc5jghjcY=;
 b=3VZ5k6IVWsBdRdElhCGPLOvHytJmZFecN8SkQzCkFFy3EJM4R/YfAQQCySWws3st4EZ2oXRTA
 jkcDNoFGKSMCwlMRWzx8I7QC5Aoj2Xy8gxPvYFpMouB56qmKRbCt9s0
X-Developer-Key: i=leo.yan@arm.com; a=ed25519;
 pk=k4BaDbvkCXzBFA7Nw184KHGP5thju8lKqJYIrOWxDhI=
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261204_074753_787129_2436D115 
X-CRM114-Status: UNSURE (   9.23  )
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
X-Spam-Status: No, score=-19.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Discovery writes a child's type into the next free entry before deciding
whether to keep it. If the last type written belongs to a skipped child,
the entry retains a nonzero type, so node walks can run past the end of
the array.

Reset the type to CMN_TYPE_INVALID when discarding a child without
supported PMU events. This restores the zero type that terminates the
array.

Fixes: da5f7d2c8019 ("perf/arm-cmn: Streamline node iteration")
Signed-off-by: Leo Yan <leo.yan@arm.com>
---
 drivers/perf/arm-cmn.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/drivers/perf/arm-cmn.c b/drivers/perf/arm-cmn.c
index 68a096c1fe6b0be793fba9a9461905e67d2d7703..5fe31310c5feb0b4b96022e7ec1d478720db792c 100644
--- a/drivers/perf/arm-cmn.c
+++ b/drivers/perf/arm-cmn.c
@@ -2751,6 +2751,8 @@ static int arm_cmn_discover(struct arm_cmn *cmn, unsigned int rgn_offset)
 			case CMN_TYPE_HNS_MPAM_S:
 			case CMN_TYPE_HNS_MPAM_NS:
 			case CMN_TYPE_APB:
+				/* This entry may be the array terminator */
+				dn->type = CMN_TYPE_INVALID;
 				break;
 			/*
 			 * Split "optimised" combination nodes into separate

---
base-commit: 007722b8211f7b34fdf21b1e6a9c32497633ea29
change-id: 20261204-b4-arm_cmn_fix_node_sentinel-40b54e3a9ff0

Best regards,
-- 
Leo Yan <leo.yan@arm.com>


