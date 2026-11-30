Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C6D97606A31C
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 30 Nov 2026 03:27:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=txe+gJyQ;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=casper.20170209 header.b=rPOdg3Oj;
	dkim=pass (1024-bit key) header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=v5bxhgqw
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:
	Content-Transfer-Encoding:MIME-Version:References:In-Reply-To:Message-ID:Date
	:Subject:CC:To:From:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=feFOj9vziAz15+JwZW1c4PebIZM6rnqzYDxpHmc0Ui4=; b=txe+gJyQU0g1ulOuiwNDxPHCuP
	VcmcIyZgeV7zIStzBeqotMyyjJoCvm7yA61VeS/tsMZlUCzr4tCw+KqSYn0xzxS6aRaD2/vvs2LyJ
	JZhqZssGva0cBFfi3cv1ckxhDy+0QEYA201ocKf8PICCeU38fLTc9XGy5ugw2CymqzgTHgaKmuRYu
	Gg4HJ7nS4a513dr8Ho3zOwGcNq+5WG0lLQE8B/0M/GgAV7Z9GYBrs3Z731PPphxdbQ790ww8xz/ES
	POM0cmkFn6O5Um84+XxgPqjoB23TS0tfN4PYuffv2VpmCBk9FGkjERDanG1NGtaOx5yGrycjFrYA6
	QDf3qHew==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXs2t-0000000374O-3DQ4;
	Mon, 30 Nov 2026 03:27:15 +0000
Received: from casper.infradead.org ([2001:8b0:10b:1236::1])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXs2X-000000036sV-0V3w
	for linux-arm-kernel@bombadil.infradead.org;
	Mon, 30 Nov 2026 03:26:53 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=casper.20170209; h=Content-Type:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:CC:To:From:Sender
	:Reply-To:Content-ID:Content-Description;
	bh=feFOj9vziAz15+JwZW1c4PebIZM6rnqzYDxpHmc0Ui4=; b=rPOdg3Oj8rzKjjbJEQ9s3E50SC
	tMHKAXfzQSieeYu0y2Mq0GuFy1V38wF3+lV4/t913DyTy2Wh1ekNPfyVGbbXMq0NTAV71yYwsbwPG
	I/0T0OleCUcPKF3/V20qRMQ18srz4XYVDZEdpDJNK9LO/Lm2NnSxCbZxDWxpghIAS2Ei/2W3C8c65
	2femUigRdwf6ExdN1v7xwlnq1upJvJzm6X3KLlJsxCUh2zwdaxH2gVg8Evaxrrg0DgHwdx2dWXaNs
	YHYciJq41NoLXlMjJ9Ox9AnM57a+kAPiRJOUyWFyfLNBE53x89nkaKOhWG4nG/XPaupn/kcIsjk3R
	ahja6IDQ==;
Received: from canpmsgout06.his.huawei.com ([113.46.200.221])
	by casper.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXs1A-00000005OhE-15hp
	for linux-arm-kernel@lists.infradead.org;
	Mon, 30 Nov 2026 03:26:48 +0000
dkim-signature: v=1; a=rsa-sha256; d=huawei.com; s=dkim;
	c=relaxed/relaxed; q=dns/txt;
	h=From;
	bh=feFOj9vziAz15+JwZW1c4PebIZM6rnqzYDxpHmc0Ui4=;
	b=v5bxhgqw8IzQWLZDGRCpkIDK+oA3wkjaJ3s4Cqcdl3NTfXTARS/QmJWURzwp5PuSoqXQOeSuf
	TrKlWOZTZfOS2FUECJBhM+VFSigpLM27RB0QNpxcLN2dEePYwfeecoF3Oqd/dIz2ISOYh0pjxuB
	e2LNFyhwyQTsgXwpXlmDXJk=
Received: from mail.maildlp.com (unknown [172.19.163.104])
	by canpmsgout06.his.huawei.com (SkyGuard) with ESMTPS id 4jd8XH36h2zRhSb;
	Mon, 30 Nov 2026 11:24:47 +0800 (CST)
Received: from kwepemk200008.china.huawei.com (unknown [7.202.194.74])
	by mail.maildlp.com (Postfix) with ESMTPS id E80854058C;
	Mon, 30 Nov 2026 11:25:08 +0800 (CST)
Received: from huawei.com (10.90.53.73) by kwepemk200008.china.huawei.com
 (7.202.194.74) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45; Mon, 30 Nov
 2026 11:25:05 +0800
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
Subject: [PATCH 08/12] fs/resctrl: Reject mba_MBps when the maximum is only a soft limit
Date: Mon, 30 Nov 2026 11:24:43 +0800
Message-ID: <20261130032447.3400694-9-ruanjinjie@huawei.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261130032447.3400694-1-ruanjinjie@huawei.com>
References: <20261130032447.3400694-1-ruanjinjie@huawei.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: kwepems500001.china.huawei.com (7.221.188.70) To
 kwepemk200008.china.huawei.com (7.202.194.74)
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261130_032538_260364_7A05986F 
X-CRM114-Status: GOOD (  13.13  )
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

The controller lowers the maximum bandwidth control when the measured
bandwidth exceeds the target, and relies on the hardware enforcing
that maximum. A hard limit does not service requests above the
maximum; a soft limit services them when no other request is waiting,
so a group without competing traffic keeps exceeding the target and
the controller never converges. MPAM reports the implemented behavior
in MPAMF_MBW_IDR.MAX_LIM.

Add resctrl_membw::max_is_soft_limit for architectures whose maximum
control implements only the soft limit, and refuse to mount with
mba_MBps when it is set. Architectures that leave the flag clear are
unchanged.

Signed-off-by: Jinjie Ruan <ruanjinjie@huawei.com>
---
 fs/resctrl/rdtgroup.c   | 5 ++++-
 include/linux/resctrl.h | 3 +++
 2 files changed, 7 insertions(+), 1 deletion(-)

diff --git a/fs/resctrl/rdtgroup.c b/fs/resctrl/rdtgroup.c
index b32831871f70..ac674f830c58 100644
--- a/fs/resctrl/rdtgroup.c
+++ b/fs/resctrl/rdtgroup.c
@@ -2614,6 +2614,8 @@ static void mba_sc_domain_destroy(struct rdt_resource *r,
  * assignable.  There is no guarantee that MBM counters are assigned to the
  * event backing the software controller in all monitoring domains of all
  * monitoring groups.
+ *
+ * The maximum control must also be a hard limit, see max_is_soft_limit.
  */
 static bool supports_mba_mbps(void)
 {
@@ -2623,6 +2625,7 @@ static bool supports_mba_mbps(void)
 	return (resctrl_is_mbm_enabled() &&
 		r->alloc_capable && is_mba_linear() &&
 		r->ctrl_scope == rmbm->mon_scope &&
+		!r->membw.max_is_soft_limit &&
 		!rmbm->mon.mbm_cntr_assignable);
 }
 
@@ -3352,7 +3355,7 @@ static int rdt_parse_param(struct fs_context *fc, struct fs_parameter *param)
 		ctx->enable_cdpl2 = true;
 		return 0;
 	case Opt_mba_mbps:
-		msg = "mba_MBps requires MBM (mbm_event mode not supported) and linear scale MBA at L3 scope";
+		msg = "mba_MBps requires MBM, linear scale MBA at L3 scope and an enforced maximum";
 		if (!supports_mba_mbps())
 			return invalfc(fc, msg);
 		ctx->enable_mba_mbps = true;
diff --git a/include/linux/resctrl.h b/include/linux/resctrl.h
index 10dfdca7f4bf..21dee5703146 100644
--- a/include/linux/resctrl.h
+++ b/include/linux/resctrl.h
@@ -250,6 +250,8 @@ enum membw_throttle_mode {
  * @bw_gran:		Granularity at which the memory bandwidth is allocated
  * @delay_linear:	True if memory B/W delay is in linear scale
  * @arch_needs_linear:	True if we can't configure non-linear resources
+ * @max_is_soft_limit:	True if requests above the maximum are only serviced
+ *			when no other request is waiting
  * @throttle_mode:	Bandwidth throttling mode when threads request
  *			different memory bandwidths
  * @mba_sc:		True if MBA software controller(mba_sc) is enabled
@@ -261,6 +263,7 @@ struct resctrl_membw {
 	u32				bw_gran;
 	u32				delay_linear;
 	bool				arch_needs_linear;
+	bool				max_is_soft_limit;
 	enum membw_throttle_mode	throttle_mode;
 	bool				mba_sc;
 	u32				*mb_map;
-- 
2.34.1


