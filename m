Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 69165606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Mon,  7 Dec 2026 12:32:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=LzLgCwMT;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=VlnZKkMv
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:Message-Id:
	Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:From:
	Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender
	:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=bpYeRE5FglKVEK6afzBv01vNPjGSVf27WewWpN+P3M4=; b=LzLgCwMTrmv1YHrXJSbi2sBNCL
	c/gQCZloSzTncNtjAwayVWJNTg+OxoPNc/M4H0mn3IU/NU0WnNBMmzX/ZylPeqtzty+T8yuaEwErC
	A+LkOH0nxl3/4w7BcpVCb6Twbr5L+E+vCyC5L7rRSbmWNBERqXIAikk34vkaXe8/Z+jTAkOGI3Z1b
	jIhhediI+GezfX6HohIEUYK1tJDlD8bLPfUS0h1CEdWxm1BNjXGy/qaKkxNGg3cvR+1TE8H6kGyYM
	98CXb2crxQo5wQqJwHdn0vf/k520PSxjpeg8mLbT3LZZzvRRxihcHd+W6i2ODswffCPUwpwkBMNl2
	6jfT1ipA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaXt1-00000005d9E-2tSy;
	Mon, 07 Dec 2026 12:32:07 +0000
Received: from foss.arm.com ([217.140.110.172])
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaXsy-00000005d7V-1xof
	for linux-arm-kernel@lists.infradead.org;
	Mon, 07 Dec 2026 12:32:06 +0000
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 6FCC51476;
	Mon,  7 Dec 2026 04:31:58 -0800 (PST)
Received: from e132581.arm.com (unknown [10.2.196.114])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id 60FB43F7B4;
	Mon,  7 Dec 2026 04:32:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1796646721; bh=JGlWVNhML/eUL6TG5N/ceQ1WPTAE7rJ86QfqouC2Pt8=;
	h=From:Date:Subject:To:Cc:From;
	b=VlnZKkMvJK2LRMyJEMZ3qepRKkSqJB+1S91a2/VblEq0ux2rr9+x/DgmxKWwmmUJZ
	 JBbIiU6A+0xbbYC11Mh8Y3ihyZuxr3K7IVgwCROrINxRNpNxA/KFf/L4e2on/Shtf0
	 yHYG1aNBlz/CRvRmNseFJ2h7oCQwzPBtTcEiQScU=
From: Leo Yan <leo.yan@arm.com>
Date: Mon, 07 Dec 2026 12:31:54 +0000
Subject: [PATCH v2] perf/arm-cmn: Terminate the discovered node array
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261207-b4-arm_cmn_fix_node_sentinel-v2-1-a0214c47d880@arm.com>
X-B4-Tracking: v=1; b=H4sIADmnFmsC/42NQQrCMBBFr1Jm7UgSU4uuvIeU0CYTO2ASSUpRS
 u9u7Alcvs/j/RUKZaYC12aFTAsXTrGCOjRgpyE+CNlVBiXUWSqhcdQ45GBsiMbz28TkyBSKM0d
 6ohZjq+k0XLwXUBOvTFXa8/e+8sRlTvmzvy3yt/4ZXiRKFEqKrqXRWdfdqnu0KUC/bdsXXtLyi
 8YAAAA=
X-Change-ID: 20261204-b4-arm_cmn_fix_node_sentinel-40b54e3a9ff0
To: Robin Murphy <robin.murphy@arm.com>, Will Deacon <will@kernel.org>, 
 Mark Rutland <mark.rutland@arm.com>
Cc: linux-arm-kernel@lists.infradead.org, linux-perf-users@vger.kernel.org, 
 Leo Yan <leo.yan@arm.com>
X-Mailer: b4 0.14.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796646720; l=1632;
 i=leo.yan@arm.com; s=20250604; h=from:subject:message-id;
 bh=JGlWVNhML/eUL6TG5N/ceQ1WPTAE7rJ86QfqouC2Pt8=;
 b=RwsCeLtDQbzgJJGKkPulE9Ipxpj7cvJSdDt2MUthnE3KqFEuzJwKG/Ivl+JxvUUTSfAXEM+Wi
 F0pr95cB1ddCYrzOSPiS9GrC46LoUQ5m8H6kxBRQNhR+zVQl/biGnQT
X-Developer-Key: i=leo.yan@arm.com; a=ed25519;
 pk=k4BaDbvkCXzBFA7Nw184KHGP5thju8lKqJYIrOWxDhI=
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261207_043204_574185_6D0481CF 
X-CRM114-Status: UNSURE (   9.04  )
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
X-Spam-Status: No, score=-19.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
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

Clear cmn->dns[cmn->num_dns] after the resize attempt so that node walks
encounter a zero type immediately after the last retained node.

DTC0 uses only one of the two entries reserved for it, leaving room
for the sentinel in the original array if devm_krealloc() fails.

Fixes: da5f7d2c8019 ("perf/arm-cmn: Streamline node iteration")
Signed-off-by: Leo Yan <leo.yan@arm.com>
---
Changes in v2:
- Cleared the sentinel element after the realloc (Robin).
- Link to v1: https://lore.kernel.org/r/20261204-b4-arm_cmn_fix_node_sentinel-v1-1-021075ebdcd7@arm.com
---
 drivers/perf/arm-cmn.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/drivers/perf/arm-cmn.c b/drivers/perf/arm-cmn.c
index 68a096c1fe6b0be793fba9a9461905e67d2d7703..ca9289364dee42c4c33d1961b5146953fa51063a 100644
--- a/drivers/perf/arm-cmn.c
+++ b/drivers/perf/arm-cmn.c
@@ -2782,6 +2782,9 @@ static int arm_cmn_discover(struct arm_cmn *cmn, unsigned int rgn_offset)
 	if (dn)
 		cmn->dns = dn;
 
+	/* Zero the sentinel to terminate node iteration */
+	memset(&cmn->dns[cmn->num_dns], 0, sizeof(*cmn->dns));
+
 	sz = (void *)dtm - (void *)cmn->dtms;
 	dtm = devm_krealloc(cmn->dev, cmn->dtms, sz, GFP_KERNEL);
 	if (dtm)

---
base-commit: 007722b8211f7b34fdf21b1e6a9c32497633ea29
change-id: 20261204-b4-arm_cmn_fix_node_sentinel-40b54e3a9ff0

Best regards,
-- 
Leo Yan <leo.yan@arm.com>


