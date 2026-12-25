Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 035E3606A31F
	for <linux-arm-kernel@archiver.kernel.org>; Fri, 25 Dec 2026 09:15:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=aMCyGJGN;
	dkim=pass (1024-bit key) header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=Lrm9rEY0
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:
	Content-Transfer-Encoding:MIME-Version:References:In-Reply-To:Message-ID:Date
	:Subject:CC:To:From:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=SmPMw6J6Ic/PakbSme6glok9bbgOAZKX4Ac3NZNImP0=; b=aMCyGJGNPg7/MmWPrbdEviiyFJ
	7t+x5RwLIiA922hbYsrIhfwHfJ+ZZ5a5VemhWcXz1e+WfKpSwXc7YrhtGClNuJBEbInZk63e+0bTo
	y64OoxKo3wM/Cf9ODau2EipgQ4O4wEYIYnWYxxXRPc7Zv/VM/OT2umfU02sbNuUuuIH5GP3R9xGxz
	UrnvImDKDC1TPmvCU2TGZ7kL6iicD+atz1VDFOmk2xQG+HkJzyyWBrHWZOJzgmvKNheuCvF9ISw1J
	zToHiD8utm7eEqNkLL3hhxwfDt89qM+1NVzFdMQqNq6ASlBboqIw1lBtj932p0dQSNX7Ul6rXrgwe
	hRvU5i2g==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xh1Oq-0000000GAmr-3ZzO;
	Fri, 25 Dec 2026 09:15:44 +0000
Received: from [113.46.200.223] (helo=canpmsgout08.his.huawei.com)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xh1Oe-0000000GAgn-1kZo
	for linux-arm-kernel@lists.infradead.org;
	Fri, 25 Dec 2026 09:15:35 +0000
dkim-signature: v=1; a=rsa-sha256; d=huawei.com; s=dkim;
	c=relaxed/relaxed; q=dns/txt;
	h=From;
	bh=SmPMw6J6Ic/PakbSme6glok9bbgOAZKX4Ac3NZNImP0=;
	b=Lrm9rEY0Qp05I9GdBMiX+ltGzZdWXKOsUYQlkIkWH/PNdEDdgr6ClifkwZ/uFM77jSwVDlo5r
	wTumIJ/OYgCAumF1oLTZ5F/Ji6mFY22P7DziVHyJZM4ddiqgHYQgv3pv0i2GiO89pyHlNfdAI+/
	8p6gUG3FbJ6iWDPaJMMwqFk=
Received: from mail.maildlp.com (unknown [172.19.163.15])
	by canpmsgout08.his.huawei.com (SkyGuard) with ESMTPS id 4jwg591QjFzmV7y;
	Fri, 25 Dec 2026 17:13:33 +0800 (CST)
Received: from kwepemk200008.china.huawei.com (unknown [7.202.194.74])
	by mail.maildlp.com (Postfix) with ESMTPS id 077D540578;
	Fri, 25 Dec 2026 17:15:18 +0800 (CST)
Received: from huawei.com (10.90.53.73) by kwepemk200008.china.huawei.com
 (7.202.194.74) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Fri, 25 Dec
 2026 17:15:17 +0800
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
Subject: [RFC PATCH v2 3/6] arm_mpam: Allow configuring monitors without reading the counter
Date: Fri, 25 Dec 2026 17:15:31 +0800
Message-ID: <20261225091534.2823633-4-ruanjinjie@huawei.com>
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
X-CRM114-CacheID: sfid-20261225_011532_637668_DB87313B 
X-CRM114-Status: GOOD (  13.00  )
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

__ris_msmon_read_locked() compares the desired CTL/FLT values with the
hardware and writes them on mismatch or reset_on_next_read before it
reads the counter value.

Allow mpam_msmon_read() to be called with a NULL @val to stop after
programming the monitor and resetting the counter. Existing callers pass
a valid pointer, so their behavior is unchanged.

Signed-off-by: Jinjie Ruan <ruanjinjie@huawei.com>
---
 drivers/resctrl/mpam_devices.c | 14 +++++++++++++-
 1 file changed, 13 insertions(+), 1 deletion(-)

diff --git a/drivers/resctrl/mpam_devices.c b/drivers/resctrl/mpam_devices.c
index 6b63424152fb..b5199190e77e 100644
--- a/drivers/resctrl/mpam_devices.c
+++ b/drivers/resctrl/mpam_devices.c
@@ -1536,6 +1536,10 @@ static void __ris_msmon_read_locked(struct mon_read *m)
 			return;
 	}
 
+	/* Configuration-only operations do not read the counter. */
+	if (!m->val)
+		return;
+
 	switch (m->type) {
 	case mpam_feat_msmon_csu:
 		m->err = mpam_read_monsel_reg(msc, CSU, &now32);
@@ -1665,6 +1669,10 @@ static enum mpam_device_features mpam_msmon_choose_counter(struct mpam_class *cl
 	return mpam_feat_msmon_mbwu_31counter;
 }
 
+/*
+ * A NULL @val configures the monitor and resets the counter without reading
+ * the counter value.
+ */
 int mpam_msmon_read(struct mpam_component *comp, struct mon_cfg *ctx,
 		    enum mpam_device_features type, u64 *val)
 {
@@ -1690,9 +1698,13 @@ int mpam_msmon_read(struct mpam_component *comp, struct mon_cfg *ctx,
 		.type = type,
 		.val = val,
 	};
-	*val = 0;
+	if (val)
+		*val = 0;
 
 	err = _msmon_read(comp, &arg);
+	if (!val)
+		return err;
+
 	if (err == -EBUSY && class->nrdy_usec)
 		wait_jiffies = usecs_to_jiffies(class->nrdy_usec);
 
-- 
2.34.1


