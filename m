Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CDE8E606A327
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 14 Dec 2026 10:54:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=U4rj5qxm;
	dkim=pass (1024-bit key, unprotected) header.d=uniontech.com header.i=@uniontech.com header.a=rsa-sha256 header.s=onoh2408 header.b=e80tYTwf
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-Id:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=dcwf9kzu+SmC0nQ4MC0kEAc1x/YeZxs2tD0fUC48kI8=; b=U4rj5qxmeAzbvr
	X4IkXmxTNv4G08nM6sBEuohkGCGq03+jw0tRzvC6w5Hq8jLgrDBBGjshpRe/YSPp2q4t4fm1R0+lI
	fXwLLnSMsK/hsRxjtlCY4m8mC1VgY/Jp2UFfcKAKwwkxRmkm1iGWmTZFCOgL/koA2WI2St/M6oFTq
	zRsnf5FydL82nmG5jTkaX0pSH/jahGXWutKQVUbXNBy0+ofqvBe0W7DL5FITW7LX1458b6+sJK+Nt
	hyzaag+zSUK8JSQwLgpt+/ImK+tZNufC2QAPh+FlJvsdmtUGWy0rZK+2ivLdd1sfgfmVf/lpkjeMn
	sNNlT3TG2RlJe1jMidnw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd3hA-00000007BpM-2qQQ;
	Mon, 14 Dec 2026 10:54:16 +0000
Received: from smtpbgau1.qq.com ([54.206.16.166])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd3h8-00000007BjA-1N5i
	for linux-arm-kernel@lists.infradead.org;
	Mon, 14 Dec 2026 10:54:15 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=uniontech.com;
	s=onoh2408; t=1797245627;
	bh=dcwf9kzu+SmC0nQ4MC0kEAc1x/YeZxs2tD0fUC48kI8=;
	h=From:To:Subject:Date:Message-Id:MIME-Version;
	b=e80tYTwfc9TRoilZnhMWdGpVyBt7Jylti0+XI5kZjx6e+s4PWDXUflxbUwW5zAzyM
	 6nCL/KvNst08N2l/WKFbd8oWgQZyZtAdvs0NrmV6ZkoM3F4ouvT9XvqIILT9Z10G9P
	 jnSNe38tmA7IOpW9s1YI8xZ6Bawan8i26brGtCVs=
X-QQ-mid: zesmtpsz1t1797245617t0f633749
X-QQ-Originating-IP: wDdBXM5xNf0rioJayecQmUjXnwHnqX8/Vl+SbpxUhXw=
Received: from localhost.localdomain ( [113.57.152.160])
	by bizesmtp.qq.com (ESMTP) with 
	id ; Mon, 14 Dec 2026 18:53:35 +0800 (CST)
X-QQ-SSF: 0000000000000000000000000000000
X-QQ-GoodBg: 1
X-BIZMAIL-ID: 15630026794937484528
EX-QQ-RecipientCnt: 10
From: Jiangtao Liu <liujiangtao@uniontech.com>
To: Marc Zyngier <maz@kernel.org>,
	Thomas Gleixner <tglx@kernel.org>,
	"Rafael J . Wysocki" <rafael@kernel.org>
Cc: Radu Rendec <radu@rendec.net>,
	Pavel Machek <pavel@kernel.org>,
	Len Brown <lenb@kernel.org>,
	linux-arm-kernel@lists.infradead.org,
	linux-pm@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	kernel@uniontech.com
Subject: [RFC PATCH v1 1/4] irqchip/gic-v3-its: factor out RWP wait helper
Date: Mon, 14 Dec 2026 18:52:07 +0800
Message-Id: <20261214105210.669966-2-liujiangtao@uniontech.com>
X-Mailer: git-send-email 2.20.1
In-Reply-To: <20261214105210.669966-1-liujiangtao@uniontech.com>
References: <20261214105210.669966-1-liujiangtao@uniontech.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-QQ-SENDSIZE: 520
Feedback-ID: zesmtpsz:uniontech.com:qybglogicsvrgz:qybglogicsvrgz5b-1
X-QQ-XMAILINFO: OWetTbhfR/zwtS5PzSggC+ItC6rlAhTQAIf3AfLuDifXMBHt1tCV69t3
	ZHh3DHp/zBVh9GfcWNtYDuMU7dZjoX6n9+IqOX/VJWeO9eO55ny8i98LSA8MTCdQ963gp9V
	1OQ/u/jvOY3d+H+uT2PNoWn2UMdd4Ce2Pyh8eGnhvVN0fWR6SAbsG3lDIRDOafc2PrzODmc
	KpOMmvMslEnICuuAZARmpdBo4qQ2eYsR3rqlIBhXhWH2ILBW0jKfDG1I3ux++SGpnrUBCCw
	4Pnq701vp5XE4jxeMZDrR1G1taBQeKYw+cAY6PSx4+4VHZRGjQ6Z9m0CnLWOzSpRD46P6fK
	4Yp4ifKHBmHc/fVMDCZI51aeNCk1tLp5GtphSk3b8glMbXRSQFiDmWLxNzwOsAJOl2D/9zw
	ndIjym1sOb2amynPIa410qHxBPCUHrSKMUgF5mPLNsts9Wtm0IEjUyd1oWAIQGbq6V+PXWC
	R+CAeAmT24s4McUtB0cK9blUB4cqsRAFblLM3m+of2C9bGdyrnYcX+GYnaJhZbUvUl5VR3X
	noy+URpkt787Qg0EwDE7Hh6PC7ASF+Rq+x/ChmNT8DAAVI0l3abRqDWDOEMmFo81Hy+TAQZ
	s6qUAOuV9rzV8eeEsyjQ56B2um5idoSOctRZSQDQCOCwY815JweRdXcpPdXBGeISamcsdnE
	9cMlW77rsAf4vsTxduw3okdST9WeM8Ig5e2WWmUx0b2j31NPafZRBlTRwuDcaL//OGNHjlU
	r8wDdenMYKVC71qly5HL5tjdho4fScQ7VxOHgFUGQxW/kXvdquhoDZT0YkMpr76TuJInEDs
	TBCLXGU9ybhy9CY9fV+jqo6GHCIlGBsZwwsGl5D2WSQSsLCWb/4m5DdEk+PlM5Uv+QAOD/o
	hTGGnAz+rEY9UGNwHHqgWRLW1iXGE13gjwie0zOJqBH1WhIGNN43riwVHDaqfBeAd5tDEbE
	LlRKAjg5HtljD9K6+VppYLrybdbgiarHNjQkqvr9tkhSa4+n3M9P5Oz5e9ICRtBai0GG45A
	KuTlQ6awe8K2gMPN83YYcLxBm7y9qEiQRRqkDwDIBBqMxXeVz7OK/JYFuvCoql+pHTmJIPD
	waoiIwfH79iEmOB+KKlqfzdvFRJ8SPn8+2hu4quyy/I
X-QQ-XMRINFO: MPJ6Tf5t3I/ylTmHUqvI8+Wpn+Gzalws3A==
X-QQ-RECHKSPAM: 0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261214_025414_784878_94E189EB 
X-CRM114-Status: GOOD (  11.04  )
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

Factor the GICR_CTLR.RWP polling loop out of redist_disable_lpis() into
its_rd_wait_for_rwp(). The hibernation resume path also needs to wait
for RWP after toggling EnableLPIs.

No functional change.

Signed-off-by: Jiangtao Liu <liujiangtao@uniontech.com>
---
 drivers/irqchip/irq-gic-v3-its.c |   31 +++++++++++++++++++++----------
 1 file changed, 21 insertions(+), 10 deletions(-)

diff --git a/drivers/irqchip/irq-gic-v3-its.c b/drivers/irqchip/irq-gic-v3-its.c
index 86222ce..aa78cfd 100644
--- a/drivers/irqchip/irq-gic-v3-its.c
+++ b/drivers/irqchip/irq-gic-v3-its.c
@@ -3153,6 +3153,24 @@ static u64 its_clear_vpend_valid(void __iomem *vlpi_base, u64 clr, u64 set)
 	return val;
 }
 
+static int its_rd_wait_for_rwp(void __iomem *rbase, int cpu,
+			       const char *when)
+{
+	u64 timeout = USEC_PER_SEC;
+
+	while (readl_relaxed(rbase + GICR_CTLR) & GICR_CTLR_RWP) {
+		if (!timeout) {
+			pr_err("GICv3: CPU%d: timeout waiting for RWP %s\n",
+			       cpu, when);
+			return -ETIMEDOUT;
+		}
+		udelay(1);
+		timeout--;
+	}
+
+	return 0;
+}
+
 static void its_cpu_init_lpis(void)
 {
 	void __iomem *rbase = gic_data_rdist_rd_base();
@@ -5377,7 +5395,6 @@ static bool gic_rdists_supports_plpis(void)
 static int redist_disable_lpis(void)
 {
 	void __iomem *rbase = gic_data_rdist_rd_base();
-	u64 timeout = USEC_PER_SEC;
 	u64 val;
 
 	if (!gic_rdists_supports_plpis()) {
@@ -5419,15 +5436,9 @@ static int redist_disable_lpis(void)
 	 * from 1 to 0 before programming GICR_PEND{PROP}BASER registers.
 	 * Error out if we time out waiting for RWP to clear.
 	 */
-	while (readl_relaxed(rbase + GICR_CTLR) & GICR_CTLR_RWP) {
-		if (!timeout) {
-			pr_err("CPU%d: Timeout while disabling LPIs\n",
-			       smp_processor_id());
-			return -ETIMEDOUT;
-		}
-		udelay(1);
-		timeout--;
-	}
+	if (its_rd_wait_for_rwp(rbase, smp_processor_id(),
+				"while disabling LPIs"))
+		return -ETIMEDOUT;
 
 	/*
 	 * After it has been written to 1, it is IMPLEMENTATION
-- 
2.43.4

