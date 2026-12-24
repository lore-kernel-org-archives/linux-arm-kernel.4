Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 59716606A31F
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 24 Dec 2026 12:42:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=WGX32fpq;
	dkim=pass (1024-bit key) header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=SSMy0G8c
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:
	Content-Transfer-Encoding:MIME-Version:References:In-Reply-To:Message-ID:Date
	:Subject:CC:To:From:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=ih97kxpo3FOVKhIlTlHbCjTSPSfYIVug4lu5Oqt1Z6A=; b=WGX32fpqalIp/aZEIRzoOCWMef
	ih7weTG7pE/RYs+BC3i4hLBl8mcbMHBwjrw1bTk74cyI8L4EWkxKVbZMUbPaZ34m66fTv4hahNBsv
	OO3uA5SO8Eoe2j9c/1EIDmreOw+P5BwmftQ2sCJ6R/G3PRZDW5TOpYP06C9scpNrpeSMEJZ2K8o2C
	So5nADqEs78L1v97toQHncvh6QQq7ojQjUmUt8neuo7gEMnCUgI6rx73rKXghA8REJDBD0bSooOzR
	S0l+w621ShFPy0L0NhWrK41tSWXRk7cS98DwrgKupqpaJt1oMaZ1jzb66bZDsOD16mG92Yzd+XT87
	1zyRXccQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgi8u-0000000F5m0-1nhS;
	Thu, 24 Dec 2026 12:42:00 +0000
Received: from canpmsgout08.his.huawei.com ([113.46.200.223])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgi8q-0000000F5k1-0RO5
	for linux-arm-kernel@lists.infradead.org;
	Thu, 24 Dec 2026 12:41:59 +0000
dkim-signature: v=1; a=rsa-sha256; d=huawei.com; s=dkim;
	c=relaxed/relaxed; q=dns/txt;
	h=From;
	bh=ih97kxpo3FOVKhIlTlHbCjTSPSfYIVug4lu5Oqt1Z6A=;
	b=SSMy0G8coq2sQVC5KZKg5EbyvsZXrt+Qmh/Yb1ybD5IJoeSgvmT6cahKYltsTsykgXDMfWsjZ
	Tv8xoZOUPYEE1WWEGTrTvq084fs1bEPjFeXVqmmh5s+DixC230sPqrp44rR+Z8kcKHZ2iqnHPr0
	+VHLEui0VEtka6/aBM6aNzc=
Received: from mail.maildlp.com (unknown [172.19.163.127])
	by canpmsgout08.his.huawei.com (SkyGuard) with ESMTPS id 4jw7js1WnJzmV7q;
	Thu, 24 Dec 2026 20:40:01 +0800 (CST)
Received: from kwepemk200008.china.huawei.com (unknown [7.202.194.74])
	by mail.maildlp.com (Postfix) with ESMTPS id 7FF0D40561;
	Thu, 24 Dec 2026 20:41:45 +0800 (CST)
Received: from huawei.com (10.90.53.73) by kwepemk200008.china.huawei.com
 (7.202.194.74) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Thu, 24 Dec
 2026 20:41:44 +0800
From: Jinjie Ruan <ruanjinjie@huawei.com>
To: <james.morse@arm.com>, <ben.horgan@arm.com>, <reinette.chatre@intel.com>,
	<fenghuay@nvidia.com>, <catalin.marinas@arm.com>, <will@kernel.org>,
	<mark.rutland@arm.com>, <corbet@lwn.net>, <skhan@linuxfoundation.org>,
	<rdunlap@infradead.org>, <tony.luck@intel.com>, <Dave.Martin@arm.com>,
	<babu.moger@amd.com>, <fustini@kernel.org>, <tglx@kernel.org>,
	<mingo@redhat.com>, <bp@alien8.de>, <dave.hansen@linux.intel.com>,
	<hpa@zytor.com>, <gshan@redhat.com>, <x86@kernel.org>,
	<linux-arm-kernel@lists.infradead.org>, <linux-doc@vger.kernel.org>,
	<linux-kernel@vger.kernel.org>
CC: <ruanjinjie@huawei.com>
Subject: [RFC PATCH 1/4] fs/resctrl: Reject an empty event_filter configuration
Date: Thu, 24 Dec 2026 20:41:59 +0800
Message-ID: <20261224124202.2712922-2-ruanjinjie@huawei.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261224124202.2712922-1-ruanjinjie@huawei.com>
References: <20261224124202.2712922-1-ruanjinjie@huawei.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: kwepems200001.china.huawei.com (7.221.188.67) To
 kwepemk200008.china.huawei.com (7.202.194.74)
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261224_044156_998559_29FF2714 
X-CRM114-Status: GOOD (  10.25  )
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

The event_filter file in mbm_event mode accepts a comma-separated list of
memory transactions. An empty input contains no transaction.

resctrl_parse_mem_transactions() returns success with evt_cfg 0 when no
transaction is parsed. On x86 this programs bw_type 0, which selects no
transaction type. On MPAM the selected filter maps to RWBW 0b00, which
counts both directions while event_filter reads back empty.

Return -EINVAL when no memory transaction is parsed. A counter that
should stop counting is unassigned through mbm_L3_assignments.

Fixes: f9ae5913d47c ("fs/resctrl: Provide interface to update the event configurations")
Signed-off-by: Jinjie Ruan <ruanjinjie@huawei.com>
---
 fs/resctrl/monitor.c | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/fs/resctrl/monitor.c b/fs/resctrl/monitor.c
index b9336464cc53..2b5615bf488a 100644
--- a/fs/resctrl/monitor.c
+++ b/fs/resctrl/monitor.c
@@ -1395,6 +1395,10 @@ static int resctrl_parse_mem_transactions(char *tok, u32 *val)
 
 next_config:
 	if (!tok || tok[0] == '\0') {
+		if (!temp_val) {
+			rdt_last_cmd_puts("No memory transaction configured\n");
+			return -EINVAL;
+		}
 		*val = temp_val;
 		return 0;
 	}
-- 
2.34.1


