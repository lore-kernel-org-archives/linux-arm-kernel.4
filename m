Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A55DA606A31C
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 30 Nov 2026 04:23:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=mM7ngHtt;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=casper.20170209 header.b=HJJdtQxd;
	dkim=pass (1024-bit key, unprotected) header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=W/144bN4
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:
	Content-Transfer-Encoding:MIME-Version:References:In-Reply-To:Message-ID:Date
	:Subject:CC:To:From:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=SVRdIN3i5d3hFGKbaeWmGJhaPxGeiwHbTi+xHE8/HD4=; b=mM7ngHttLF4zGFcHNg6WrWKJ/M
	yazub08h1fGjcFwmBU2zXypXtFmHcmoZnCaeaYurqTYhZq63S9N5yhoMV8M3dS6/WR93AJQXDpZAe
	1r9s1plDVqqcckSNk77DeaEnhMJ5GDQ6t1Pa3xl8o5JV+02tMmqGoMXmEl++xVxChaIQ+bfSbjRVZ
	MzziWjt3rbeDqRoNMcq/3j9+upQPMZYylC2oaS7sIAqwRpFNEXJaacpYjAv9NTTgbTId7vMmlIIds
	VhKNhpp1q3GBjEF6Ai8WCsISpArekdOFgSbKwCyveJQrW5SkslB6NJp0w0vpWzr2cWGT33x0INIUv
	LVfMunTg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXs2N-000000036pJ-0ppX;
	Mon, 30 Nov 2026 03:26:43 +0000
Received: from casper.infradead.org ([2001:8b0:10b:1236::1])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXs21-000000036i3-3ubE
	for linux-arm-kernel@bombadil.infradead.org;
	Mon, 30 Nov 2026 03:26:21 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=casper.20170209; h=Content-Type:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:CC:To:From:Sender
	:Reply-To:Content-ID:Content-Description;
	bh=SVRdIN3i5d3hFGKbaeWmGJhaPxGeiwHbTi+xHE8/HD4=; b=HJJdtQxdyvGhAlg/ywMhvpE7Sc
	lz7ukszYxgewXlumLPsSBUjOTkvS/jiw713lN3TNuBam8JUFKfOwjPRWSr4fnjeIPr8jj7zJZH9ya
	nhGIy+pm9C3qOqK31ljW2vBNEhtG6rvnR0J2eGQwn/3g0+zswbb6FCOPBI4K67r7TgtHmuGoxMdy1
	qHrOWMgDMe+dmv7gRZhBMueR0ub9+0SomXqVTmM7ogrgpINpohgle1dB0w1b0Ml1L4iZQoTaVsvYV
	Y34di0/xP0sblzJy7jXM6HcosCJPmP9nDaoJUykr7XsBEqhR3fAOX/ewEAZIebIFYx/J5dKFYBHzL
	K75paEiQ==;
Received: from canpmsgout06.his.huawei.com ([113.46.200.221])
	by casper.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXs1A-00000005OhQ-1qzU
	for linux-arm-kernel@lists.infradead.org;
	Mon, 30 Nov 2026 03:26:12 +0000
dkim-signature: v=1; a=rsa-sha256; d=huawei.com; s=dkim;
	c=relaxed/relaxed; q=dns/txt;
	h=From;
	bh=SVRdIN3i5d3hFGKbaeWmGJhaPxGeiwHbTi+xHE8/HD4=;
	b=W/144bN4/grHw0QuvETPVYsxF+wH1NaIp5KGBWeeBgce9zS+vnCuxOdyvT8HHdFeehLSNHbp0
	dNWnqcGvKW8eeFIxkNUcD7w0wqA9MfDvS2eKBxCgwg72xLV8CiT7sp9w+0r5EUboX6Q6N/YcFGd
	+Qq86CITRwnVPciVXbsV9+M=
Received: from mail.maildlp.com (unknown [172.19.163.0])
	by canpmsgout06.his.huawei.com (SkyGuard) with ESMTPS id 4jd8XB2flVzRhVC;
	Mon, 30 Nov 2026 11:24:42 +0800 (CST)
Received: from kwepemk200008.china.huawei.com (unknown [7.202.194.74])
	by mail.maildlp.com (Postfix) with ESMTPS id D56B340561;
	Mon, 30 Nov 2026 11:25:03 +0800 (CST)
Received: from huawei.com (10.90.53.73) by kwepemk200008.china.huawei.com
 (7.202.194.74) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45; Mon, 30 Nov
 2026 11:25:02 +0800
From: Jinjie Ruan <ruanjinjie@huawei.com>
To: <tony.luck@intel.com>, <reinette.chatre@intel.com>, <ben.horgan@arm.com>,
	<Dave.Martin@arm.com>, <james.morse@arm.com>, <babu.moger@amd.com>,
	<fustini@kernel.org>, <corbet@lwn.net>, <skhan@linuxfoundation.org>,
	<rdunlap@infradead.org>, <tglx@kernel.org>, <mingo@redhat.com>,
	<bp@alien8.de>, <dave.hansen@linux.intel.com>, <hpa@zytor.com>,
	<fenghuay@nvidia.com>, <tan.shaopeng@fujitsu.com>, <quic_jiles@quicinc.com>,
	<x86@kernel.org>, <linux-kernel@vger.kernel.org>,
	<linux-doc@vger.kernel.org>, <linux-arm-kernel@lists.infradead.org>
CC: <ruanjinjie@huawei.com>
Subject: [PATCH 05/12] arm_mpam: Treat adopting a config feature as a change
Date: Mon, 30 Nov 2026 11:24:40 +0800
Message-ID: <20261130032447.3400694-6-ruanjinjie@huawei.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261130032447.3400694-1-ruanjinjie@huawei.com>
References: <20261130032447.3400694-1-ruanjinjie@huawei.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: kwepems500001.china.huawei.com (7.221.188.70) To
 kwepemk200008.china.huawei.com (7.202.194.74)
X-Spam-Note: CRM114 invocation failed
X-Spam-Score: -2.8 (--)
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
X-Spam-Status: No, score=-18.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

maybe_update_config() only reprogrammed a register when the new value
differed from the old one. Zero is a valid value, so adopting a feature
with the reset value looked unchanged and was never written to hardware.

The stored config is also cleared before the MSC reset, so a failed reset
leaves hardware holding values the config no longer records. Those must
be reprogrammed even when the value matches.

Reprogram when the old config does not have the feature, or when the
value differs, as before.

Signed-off-by: Jinjie Ruan <ruanjinjie@huawei.com>
---
 drivers/resctrl/mpam_devices.c | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/drivers/resctrl/mpam_devices.c b/drivers/resctrl/mpam_devices.c
index 27abf60f4d67..24f9cb45766a 100644
--- a/drivers/resctrl/mpam_devices.c
+++ b/drivers/resctrl/mpam_devices.c
@@ -3388,7 +3388,10 @@ void mpam_enable(struct work_struct *work)
 }
 
 #define maybe_update_config(cfg, feature, newcfg, member, changes) do { \
-	if (mpam_has_feature(feature, newcfg) &&			\
+	if (!mpam_has_feature(feature, newcfg))				\
+		break;							\
+									\
+	if (!mpam_has_feature(feature, cfg) ||				\
 	    (newcfg)->member != (cfg)->member) {			\
 		(cfg)->member = (newcfg)->member;			\
 		mpam_set_feature(feature, cfg);				\
-- 
2.34.1


