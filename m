Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A8107606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 17 Dec 2026 09:12:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=jyKoD1ii;
	dkim=pass (1024-bit key, unprotected) header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=XSCuP4Hy
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:
	Content-Transfer-Encoding:MIME-Version:Message-ID:Date:Subject:CC:To:From:
	Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender
	:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=wp94yAd3z4hmxr79CRGWq29W43LNZk66U370w0/mv2w=; b=jyKoD1iiMu/hv0h7aOJGu648jg
	51qYuQs2kNVf1s0NS4nMDN7WMG7wyHppJwjVhIbyi/zTDPjcY/QTsPaVFR+X4qgmVZ460LK1MQwq3
	cn4IMC/tZcdK/Fwd/QhoO9tWrEz0+j9GvJ4srsi199HmtPf0qmMP3uRBWpDUhPnqMjFKwCpiLgHJ+
	GV80Xl6TUK3lPLdI8H01jUZcl529hNvnCsgp0MFEHEqNMuQFmFRGYaWpkpwVLJd9arvNKLV4//28/
	dJLs9mBcTM+t+SrSODp/AFguwpF45Eco+4l0+rSBl/Do3dUdZlY2XmfeNtjqLIg1+YJopmqePmmnk
	tbRaGt0w==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xe7XU-0000000GAux-3lbd;
	Thu, 17 Dec 2026 09:12:40 +0000
Received: from canpmsgout01.his.huawei.com ([113.46.200.216])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xe7XQ-0000000GAuU-1s24
	for linux-arm-kernel@lists.infradead.org;
	Thu, 17 Dec 2026 09:12:39 +0000
dkim-signature: v=1; a=rsa-sha256; d=huawei.com; s=dkim;
	c=relaxed/relaxed; q=dns/txt;
	h=From;
	bh=wp94yAd3z4hmxr79CRGWq29W43LNZk66U370w0/mv2w=;
	b=XSCuP4HyCa8rj4+dA/3gj5yNDQ/NG2YrsSzsMb2qh+76grfAx76Zd7lpaSO5SLurfiHBYCA3u
	IfqNcb/vpN7kcwlZtvAwD7SEP4uqI35tYZBkVXk9njn1Nw2KXrTEf3Ryvrp5o98l5OHR7c9f1H6
	zRFx603nSaVCJk/LL2XzPHo=
Received: from mail.maildlp.com (unknown [172.19.162.140])
	by canpmsgout01.his.huawei.com (SkyGuard) with ESMTPS id 4jqlPy5b8dz1T4Lk;
	Thu, 17 Dec 2026 17:11:02 +0800 (CST)
Received: from kwepemk200008.china.huawei.com (unknown [7.202.194.74])
	by mail.maildlp.com (Postfix) with ESMTPS id 0C58520333;
	Thu, 17 Dec 2026 17:12:24 +0800 (CST)
Received: from huawei.com (10.90.53.73) by kwepemk200008.china.huawei.com
 (7.202.194.74) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Thu, 17 Dec
 2026 17:12:23 +0800
From: Jinjie Ruan <ruanjinjie@huawei.com>
To: <james.morse@arm.com>, <ben.horgan@arm.com>, <reinette.chatre@intel.com>,
	<fenghuay@nvidia.com>, <jic23@kernel.org>, <tan.shaopeng@jp.fujitsu.com>,
	<catalin.marinas@arm.com>, <linux-arm-kernel@lists.infradead.org>
CC: <ruanjinjie@huawei.com>
Subject: [PATCH] arm_mpam: Use fsleep() for the NRDY wait
Date: Thu, 17 Dec 2026 17:12:36 +0800
Message-ID: <20261217091236.1288224-1-ruanjinjie@huawei.com>
X-Mailer: git-send-email 2.34.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: kwepems500001.china.huawei.com (7.221.188.70) To
 kwepemk200008.china.huawei.com (7.202.194.74)
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261217_011237_187505_6C3885A5 
X-CRM114-Status: GOOD (  12.56  )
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

From: Yifan Wu <wuyifan50@huawei.com>

mpam_msmon_read() waits out the interval an MSC needs before a
not-ready counter can be read again. The interval is converted with
usecs_to_jiffies() and slept with schedule_timeout_uninterruptible().
usecs_to_jiffies() rounds a sub-jiffie interval up to one jiffie, so
an interval of tens of microseconds results in a wait of at least
one jiffie, 4ms with HZ=250.

A control group's mondata file is served by reading the monitor
counters of every monitor group below it, and each read that reports
'not ready' pays this jiffie-granular wait as part of the same
userspace read. The file read takes tens to hundreds of times longer
than the interval the MSC needs.

fsleep() sleeps for at least the requested interval with hrtimer
granularity, and is uninterruptible on every path.

Fixes: 823e7c3712c5 ("arm_mpam: Add mpam_msmon_read() to read monitor value")
Signed-off-by: Yifan Wu <wuyifan50@huawei.com>
Signed-off-by: Jinjie Ruan <ruanjinjie@huawei.com>
---
 drivers/resctrl/mpam_devices.c | 7 ++-----
 1 file changed, 2 insertions(+), 5 deletions(-)

diff --git a/drivers/resctrl/mpam_devices.c b/drivers/resctrl/mpam_devices.c
index 27abf60f4d67..bd72c84fc622 100644
--- a/drivers/resctrl/mpam_devices.c
+++ b/drivers/resctrl/mpam_devices.c
@@ -11,6 +11,7 @@
 #include <linux/cacheinfo.h>
 #include <linux/cpu.h>
 #include <linux/cpumask.h>
+#include <linux/delay.h>
 #include <linux/device.h>
 #include <linux/errname.h>
 #include <linux/errno.h>
@@ -1662,7 +1663,6 @@ int mpam_msmon_read(struct mpam_component *comp, struct mon_cfg *ctx,
 {
 	int err;
 	struct mon_read arg;
-	u64 wait_jiffies = 0;
 	struct mpam_class *class = comp->class;
 	struct mpam_props *cprops = &class->props;
 
@@ -1686,10 +1686,7 @@ int mpam_msmon_read(struct mpam_component *comp, struct mon_cfg *ctx,
 
 	err = _msmon_read(comp, &arg);
 	if (err == -EBUSY && class->nrdy_usec)
-		wait_jiffies = usecs_to_jiffies(class->nrdy_usec);
-
-	while (wait_jiffies)
-		wait_jiffies = schedule_timeout_uninterruptible(wait_jiffies);
+		fsleep(class->nrdy_usec);
 
 	if (err == -EBUSY) {
 		arg = (struct mon_read) {
-- 
2.34.1


