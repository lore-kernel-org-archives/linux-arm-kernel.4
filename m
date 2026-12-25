Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BBB3F606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Fri, 25 Dec 2026 09:15:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=EDZ0T0a0;
	dkim=pass (1024-bit key) header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=ouwrTUXr
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:
	Content-Transfer-Encoding:MIME-Version:References:In-Reply-To:Message-ID:Date
	:Subject:CC:To:From:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=ethBuwlDH1l1KZPPUniwLv+Mqn1fqN87xF4Blkfd5g8=; b=EDZ0T0a0r5VkjuVZ01PxzJg/7U
	3qHO53cmzSNjOPEjlw7bGzzySoLlOF2Lu2/yFoYHJZ7j2v+Sglg8Yj/StIUHGZWobQA89w1BumvbV
	UXaPgY0rbklKyJvvWveSxvhlmOiilQzekrfpWSGgG50l+16j/2pxof5Wyfx155TV7SA4796q+Wg1W
	reXscOlvoTEPj9eDMqbyFgsKNlmulRKnIocPkL+EfK/DbEGrbSmqrvZ3LnG6AT5PKTYL//0FtjoJJ
	ayZ3HCgD4LFMxRjHRmi2UIEwEr/2Ctfy986s3kjWZzyDcAu9C/Xb0e9IXOHGY17NJVrkWYGfpJCyS
	daPpEIXA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xh1Oq-0000000GAmf-3BwE;
	Fri, 25 Dec 2026 09:15:44 +0000
Received: from [113.46.200.225] (helo=canpmsgout10.his.huawei.com)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xh1Oe-0000000GAgs-1mFn
	for linux-arm-kernel@lists.infradead.org;
	Fri, 25 Dec 2026 09:15:35 +0000
dkim-signature: v=1; a=rsa-sha256; d=huawei.com; s=dkim;
	c=relaxed/relaxed; q=dns/txt;
	h=From;
	bh=ethBuwlDH1l1KZPPUniwLv+Mqn1fqN87xF4Blkfd5g8=;
	b=ouwrTUXrsS7lPUo97gh5fR+6TAuoEigBOmL19jy0U9o/TLVrruRHwuhqKeYGuvPD5QyTZ6YhC
	/zwBadWXZjoy0UK5ObXuBRzTlL4ng57R9if+m6Z9q4U+gdbFqnVup6ty/XDZ6IYWvEop6hH38MP
	/L+N+OqsZt6i1O2mIdOSM20=
Received: from mail.maildlp.com (unknown [172.19.163.200])
	by canpmsgout10.his.huawei.com (SkyGuard) with ESMTPS id 4jwg5K4mVSz1K96k;
	Fri, 25 Dec 2026 17:13:41 +0800 (CST)
Received: from kwepemk200008.china.huawei.com (unknown [7.202.194.74])
	by mail.maildlp.com (Postfix) with ESMTPS id 87E6B4055B;
	Fri, 25 Dec 2026 17:15:19 +0800 (CST)
Received: from huawei.com (10.90.53.73) by kwepemk200008.china.huawei.com
 (7.202.194.74) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Fri, 25 Dec
 2026 17:15:18 +0800
From: Jinjie Ruan <ruanjinjie@huawei.com>
To: <james.morse@arm.com>, <ben.horgan@arm.com>, <reinette.chatre@intel.com>,
	<fenghuay@nvidia.com>, <catalin.marinas@arm.com>, <will@kernel.org>,
	<mark.rutland@arm.com>, <corbet@lwn.net>, <skhan@linuxfoundation.org>,
	<rdunlap@infradead.org>, <tony.luck@intel.com>, <Dave.Martin@arm.com>,
	<babu.moger@amd.com>, <fustini@kernel.org>, <tglx@kernel.org>,
	<mingo@redhat.com>, <bp@alien8.de>, <dave.hansen@linux.intel.com>,
	<hpa@zytor.com>, <gshan@redhat.com>, <tan.shaopeng@jp.fujitsu.com>,
	<jic23@kernel.org>, <x86@kernel.org>, <linux-arm-kernel@lists.infradead.org>,
	<linux-doc@vger.kernel.org>, <linux-kernel@vger.kernel.org>
CC: <ruanjinjie@huawei.com>
Subject: [RFC PATCH v2 5/6] arm_mpam: Require RWBW support on every RIS in a vMSC
Date: Fri, 25 Dec 2026 17:15:33 +0800
Message-ID: <20261225091534.2823633-6-ruanjinjie@huawei.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261225091534.2823633-1-ruanjinjie@huawei.com>
References: <20261225091534.2823633-1-ruanjinjie@huawei.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: kwepems200002.china.huawei.com (7.221.188.68) To
 kwepemk200008.china.huawei.com (7.202.194.74)
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261225_011532_643793_0AFBE64D 
X-CRM114-Status: UNSURE (   9.12  )
X-CRM114-Notice: Please train this message.
X-Spam-Score: -3.6 (---)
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
X-Spam-Status: No, score=-20.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

mpam_enable_merge_vmsc_features() merges features from aliased RIS with
bitmap_or(), so a vMSC advertises RWBW when only some of its RIS support
it. Readings sum the monitors from all RIS in the vMSC; a RIS without
RWBW counts both directions while the others apply the filter, producing
mixed counts.

Clear mpam_feat_msmon_mbwu_rwbw on the vMSC unless every RIS supports
it.

Signed-off-by: Jinjie Ruan <ruanjinjie@huawei.com>
---
 drivers/resctrl/mpam_devices.c | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/drivers/resctrl/mpam_devices.c b/drivers/resctrl/mpam_devices.c
index b5199190e77e..215109334c86 100644
--- a/drivers/resctrl/mpam_devices.c
+++ b/drivers/resctrl/mpam_devices.c
@@ -2831,11 +2831,20 @@ static void mpam_enable_merge_vmsc_features(struct mpam_component *comp)
 	struct mpam_class *class = comp->class;
 
 	list_for_each_entry(vmsc, &comp->vmsc, comp_list) {
+		bool all_rwbw = true;
+
 		list_for_each_entry(ris, &vmsc->ris, vmsc_list) {
 			__vmsc_props_mismatch(vmsc, ris);
+			if (!mpam_has_feature(mpam_feat_msmon_mbwu_rwbw,
+					      &ris->props))
+				all_rwbw = false;
 			class->nrdy_usec = max(class->nrdy_usec,
 					       vmsc->msc->nrdy_usec);
 		}
+
+		if (!all_rwbw)
+			mpam_clear_feature(mpam_feat_msmon_mbwu_rwbw,
+					   &vmsc->props);
 	}
 }
 
-- 
2.34.1


