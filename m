Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 24D31606A68E
	for <linux-arm-kernel@archiver.kernel.org>; Tue, 15 Dec 2026 02:27:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=YcaH1Cl1;
	dkim=pass (1024-bit key) header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=uBUavwtx
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=0pgteFLJ48P0Xtys4NXVPDZXvM97GMOs3OEm+YxpOnM=; b=YcaH1Cl1LfZgeP
	sGl54ijVd4nrQqfLKMPzcAzrrM25y4JjpqjrjGHEPmxHjwxHahvstKkybFLEGSZVPyNaDTDEK4qdx
	c0LjSTWdGXLw7I8Qc+z4I3RA1rK10TnHR8U8kfy0OKbsY7MrK/VWVf8RyTgLZA2dYkaFo4XZI1yt1
	hiUDFmq190+NQaNvBruPMIt8roPcQGmX2AfqrHOx9KNSbswqJyMMJx6NThcVhEVZSulbHjdhrPhsN
	PxtHUAyXfsOS/Qwxqz16xUmWpzlWFNqraUackbjSalw68vHU0apXTrntlRbiIwXXjjddlo5ZJZPyH
	ODz7o5NZVJMwSlATXugg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdIG3-00000009RKR-0XLb;
	Tue, 15 Dec 2026 02:27:15 +0000
Received: from out30-124.freemail.mail.aliyun.com ([115.124.30.124])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdIG1-00000009RJz-0nHB
	for linux-arm-kernel@lists.infradead.org;
	Tue, 15 Dec 2026 02:27:14 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux.alibaba.com; s=default;
	t=1797301631; h=From:To:Subject:Date:Message-ID:MIME-Version;
	bh=0pgteFLJ48P0Xtys4NXVPDZXvM97GMOs3OEm+YxpOnM=;
	b=uBUavwtxFO0jmE0CX2vJdfvbgDPaI0HqNfmVBmtylVob+9x6wT72K7XZSczy6grHPr2HDG7R7ptSh9nn7lmVRC+lWnvKH7Xtk9eLxgAX4JvGwCIAbx+ydVEo/p8SFvL6mYf1AoX7/LSc6EaxtBQJ3quTOZTE2bA8T2aLbidsL70=
X-Alimail-AntiSpam: AC=PASS;BC=-1|-1;BR=01201311R331e4;CH=green;DM=||false|;DS=||;FP=0|-1|-1|-1|0|-1|-1|-1;HT=maildocker-contentspam033065142238;MF=jiangtianfeng@linux.alibaba.com;NM=1;PH=DS;RN=10;SR=0;TI=SMTPD_---0XHMJIT7_1797301621;
Received: from h68d07384.sqa.eu95.tbsite.net(mailfrom:jiangtianfeng@linux.alibaba.com fp:SMTPD_---0XHMJIT7_1797301621 cluster:ay36)
          by smtp.aliyun-inc.com;
          Tue, 15 Dec 2026 10:27:10 +0800
From: Jiangtian Feng <jiangtianfeng@linux.alibaba.com>
To: bwicaksono@nvidia.com,
	will@kernel.org,
	mark.rutland@arm.com
Cc: ilkka@os.amperecomputing.com,
	jonathan.cameron@huawei.com,
	linux-arm-kernel@lists.infradead.org,
	linux-perf-users@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-tegra@vger.kernel.org,
	Jiangtian Feng <jiangtianfeng@linux.alibaba.com>
Subject: [PATCH] perf: nvidia: Fix C2C OUT_STATUS register offset
Date: Tue, 15 Dec 2026 10:26:58 +0800
Message-ID: <20261215022658.3011165-1-jiangtianfeng@linux.alibaba.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <MW4PR12MB67772B1F1F463C4FD5EA83EAA0502@MW4PR12MB6777.namprd12.prod.outlook.com>
References: <MW4PR12MB67772B1F1F463C4FD5EA83EAA0502@MW4PR12MB6777.namprd12.prod.outlook.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261214_182713_389221_69F322E1 
X-CRM114-Status: UNSURE (   9.15  )
X-CRM114-Notice: Please train this message.
X-Spam-Score: -17.6 (-----------------)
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
X-Spam-Status: No, score=-28.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,UNPARSEABLE_RELAY,
	USER_AGENT_GIT,USER_IN_DEF_DKIM_WL autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

C2C_IN_WR_REQ_CNTR is a 64-bit counter whose low and high halves are at
0x88c and 0x890. The current OUT_STATUS offset aliases the counter high
half, so status reads return counter data instead of the output status.

Set C2C_OUT_STATUS to its actual 0x894 offset. Leave the IN_WR_REQ
counter layout and 64-bit hi-lo-hi reads unchanged.

Qoder, an AI coding assistant, identified the register overlap and helped
prepare and validate the fix. Besar Wicaksono confirmed the register layout
and the original offset mistake.

Fixes: 2f89b7f78c50 ("perf: add NVIDIA Tegra410 C2C PMU")

Link: https://lore.kernel.org/MW4PR12MB67772B1F1F463C4FD5EA83EAA0502@MW4PR12MB6777.namprd12.prod.outlook.com/
Signed-off-by: Jiangtian Feng <jiangtianfeng@linux.alibaba.com>
---
 drivers/perf/nvidia_t410_c2c_pmu.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/perf/nvidia_t410_c2c_pmu.c b/drivers/perf/nvidia_t410_c2c_pmu.c
index 1fc2adeb7195..8130dac67154 100644
--- a/drivers/perf/nvidia_t410_c2c_pmu.c
+++ b/drivers/perf/nvidia_t410_c2c_pmu.c
@@ -48,7 +48,7 @@
 #define C2C_IN_RD_REQ_CNTR          0x87c
 #define C2C_IN_WR_CUM_OUTS_CNTR     0x884
 #define C2C_IN_WR_REQ_CNTR          0x88c
-#define C2C_OUT_STATUS              0x890
+#define C2C_OUT_STATUS              0x894
 #define C2C_OUT_RD_CUM_OUTS_CNTR    0x898
 #define C2C_OUT_RD_REQ_CNTR         0x8a0
 #define C2C_OUT_WR_CUM_OUTS_CNTR    0x8a8

base-commit: 741be8d29b7ed4f9410ff8e70589e93b816f150a
-- 
2.47.3


