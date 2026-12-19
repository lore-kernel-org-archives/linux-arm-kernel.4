Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0EA16606A32F
	for <linux-arm-kernel@archiver.kernel.org>; Sat, 19 Dec 2026 08:47:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=2yb2PzSm;
	dkim=pass (1024-bit key) header.d=xiaopeng.com header.i=@xiaopeng.com header.a=rsa-sha256 header.s=default header.b=HIY969yy
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=xizQWX/qIacDhXXi/7Atl/ouO+ENi+F2fefdQV72STQ=; b=2yb2PzSm30av3m0eXN1LllGNeH
	+/gdBhQSrShsXlBJu5Lv13XHGWBFIbuql6eG7FRWJsHCIcaa5BMsRT7/f2bxHbjHv5nFHc6veiEeM
	iSW3SXxc8qW53Fr54XveYJlrhFH3lDh6FcCtNeqa1pfe45I8b4SnOhZcXPvErZgmLCflk1Ak5OKf9
	hqsawiBrqKIn6YrjZhKkeQuL334eVk8K2/8NoSkbIwGvozJSNsArNAuRDsiikbHqMPiN5QLHowKDs
	0Aq9N9r7zMQHbL1P9u11UfhwhCIPZB3MRIH/emecBcQ9n8zG4iR65mAS9lCaJy6pAc6WTKKgDI4DB
	b85e1vUg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeq5e-00000004QNe-1ays;
	Sat, 19 Dec 2026 08:46:54 +0000
Received: from out28-5.mail.aliyun.com ([115.124.28.5])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeq5a-00000004QMm-34xs
	for linux-arm-kernel@lists.infradead.org;
	Sat, 19 Dec 2026 08:46:52 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=xiaopeng.com; s=default;
	t=1797670005; h=From:To:Subject:Date:Message-ID:MIME-Version;
	bh=xizQWX/qIacDhXXi/7Atl/ouO+ENi+F2fefdQV72STQ=;
	b=HIY969yye0c4YFs4sBxfK2IHYXHeZeUN/rjflb3N/H4kMO0IjHO2yUKzaQnAuMXC6kD7ROh7UOXs46+CN+ySQ27+s4TgeXoRRbGDHjFmpYY0hH5tL6sSvKIQm/sJ42jUAwh/8Lu3n8oRKKl57Q4KXmMT89UmLxnmhvIfQZ0u/X4=
X-Alimail-AntiSpam: AC=CONTINUE;BC=0.07493733|-1;CH=green;DM=|CONTINUE|false|;DS=CONTINUE|ham_alarm|0.0121508-0.00298501-0.984864;FP=17733959661942462336|0|0|0|0|-1|-1|-1;HT=maildocker-contentspam033037034020;MF=liuc63@xiaopeng.com;NM=1;PH=DS;RN=8;RT=8;SR=0;TI=SMTPD_---.kRX3Zpw_1797670004;
Received: from localhost(mailfrom:liuc63@xiaopeng.com fp:SMTPD_---.kRX3Zpw_1797670004 cluster:ay29)
          by smtp.aliyun-inc.com;
          Sat, 19 Dec 2026 16:46:45 +0800
From: Liu Chao <liuc63@xiaopeng.com>
To: Robin Murphy <robin.murphy@arm.com>,
	Will Deacon <will@kernel.org>,
	Mark Rutland <mark.rutland@arm.com>
Cc: Lin Qiaojie <linqj@xiaopeng.com>,
	linux-arm-kernel@lists.infradead.org,
	linux-perf-users@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH] perf: arm-cmn: bound the DTM offset of a watchpoint
Date: Sat, 19 Dec 2026 16:46:44 +0800
Message-ID: <20261219084644.1667953-1-liuc63@xiaopeng.com>
X-Mailer: git-send-email 2.50.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261219_004651_533671_326515E4 
X-CRM114-Status: GOOD (  15.14  )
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
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,UNPARSEABLE_RELAY,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

For a multi-DTM part a watchpoint event selects the DTM of the port it
watches with the wp_dev_sel field:

    if (cmn->multi_dtm)
            hw->dtm_offset = CMN_EVENT_WP_DEV_SEL(event) / 2;

The field is three bits wide, so the result is a value between zero and
three, and the offset is later added to the DTM of the XP:

    dtm = &cmn->dtms[dn->dtm] + hw->dtm_offset;

An XP gets up to three DTMs from arm_cmn_discover(), at offsets zero, one
and two, depending on which of its port pairs are populated.  A device
selector that does not name one of them steps past the DTMs of the XP
into the neighbouring ones, or past the end of cmn->dtms[] for the last
XP of the mesh, whose fields are then used as an address for MMIO
access.

Refuse a device selector that does not name one of the DTMs of the XP.

Fixes: 60d1504070c2 ("perf/arm-cmn: Support new IP features")
Cc: stable@vger.kernel.org
Signed-off-by: Liu Chao <liuc63@xiaopeng.com>
Reviewed-by: Lin Qiaojie <linqj@xiaopeng.com>
---
 drivers/perf/arm-cmn.c | 13 ++++++++++++-
 1 file changed, 12 insertions(+), 1 deletion(-)

diff --git a/drivers/perf/arm-cmn.c b/drivers/perf/arm-cmn.c
index 5378fba916cf..e9b61ffc3b69 100644
--- a/drivers/perf/arm-cmn.c
+++ b/drivers/perf/arm-cmn.c
@@ -321,6 +321,7 @@ struct arm_cmn_node {
 
 	/* XP properties really, but replicated to children for convenience */
 	u8 dtm;
+	u8 dtm_count;
 	s8 dtc;
 	u8 portid_bits:4;
 	u8 deviceid_bits:4;
@@ -2006,8 +2007,12 @@ static int arm_cmn_event_init(struct perf_event *event)
 		if (eventid != CMN_WP_UP && eventid != CMN_WP_DOWN)
 			return -EINVAL;
 		/* ...but the DTM may depend on which port we're watching */
-		if (cmn->multi_dtm)
+		if (cmn->multi_dtm) {
 			hw->dtm_offset = CMN_EVENT_WP_DEV_SEL(event) / 2;
+			/* An XP carries at most three DTMs */
+			if (hw->dtm_offset > 2)
+				return -EINVAL;
+		}
 		hw->wp_idx = arm_cmn_alloc_wp_idx();
 		if (!hw->wp_idx)
 			return -ENOMEM;
@@ -2035,6 +2040,10 @@ static int arm_cmn_event_init(struct perf_event *event)
 			hw->dn++;
 			continue;
 		}
+		if (CMN_EVENT_TYPE(event) == CMN_TYPE_WP &&
+		    hw->dtm_offset >= dn->dtm_count)
+			return -EINVAL;
+
 		hw->num_dns++;
 		if (dn->dtc < 0)
 			memset(hw->dtc_idx, 0, cmn->num_dtcs);
@@ -2668,6 +2677,8 @@ static int arm_cmn_discover(struct arm_cmn *cmn, unsigned int rgn_offset)
 		if (cmn->multi_dtm && (xp_ports > 0xf))
 			arm_cmn_init_dtm(dtm++, xp, 2);
 
+		xp->dtm_count = dtm - cmn->dtms - xp->dtm;
+
 		cmn->ports_used |= xp_ports;
 
 		reg = readq_relaxed(xp_region + CMN_CHILD_INFO);
-- 
2.50.1


