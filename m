Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A8056606A31C
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 30 Nov 2026 03:25:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=QKRlIT34;
	dkim=pass (1024-bit key) header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=nXsvkps0
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:
	Content-Transfer-Encoding:MIME-Version:References:In-Reply-To:Message-ID:Date
	:Subject:CC:To:From:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=h9KPr84501hfS4Ra1+5jeL0TyPjq4oT9lMqOprhU7w0=; b=QKRlIT34g1GxinrW/EChVQeFcp
	7mRHtIC/cdq2lFf+QEJ4HfrNKsSIqiYo3bM2zgybg/4SGbkXs9B5975YOwN7Dw9gOdsrCP2Dql1Ae
	dI94d66291z0R9RCWMlqbioSF+EAIT1/RE2xm+S3bBo5prWHIomALUQUmFpoDU3bgy3MxxFQhpghi
	1oTM3F1pX98fUoSlwozAk/ek2oVkVVwKIQ0Cx2FbnsDgvXR+AyjDml/S6IdE739Iqvee+7ASConhg
	QhZF4TAkC31DeCEnpsLpfhnYDnokaKYWu1u2IMaZOwD4vEBw7oGm96veAp5p8cdBVp51eh0P383Yk
	ke2I3myQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXs10-0000000361y-3nlY;
	Mon, 30 Nov 2026 03:25:18 +0000
Received: from [113.46.200.217] (helo=canpmsgout02.his.huawei.com)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXs0x-000000035vv-3odA
	for linux-arm-kernel@lists.infradead.org;
	Mon, 30 Nov 2026 03:25:18 +0000
dkim-signature: v=1; a=rsa-sha256; d=huawei.com; s=dkim;
	c=relaxed/relaxed; q=dns/txt;
	h=From;
	bh=h9KPr84501hfS4Ra1+5jeL0TyPjq4oT9lMqOprhU7w0=;
	b=nXsvkps0Edr2t7yraGYeLWPU9SvdJMawFBESkFv6YP6/Ywoe2nSOWA5vYrm2+X3+kwn9Dkubn
	0zv5aMoIn+g0q4B8qWYR7sX5HcDIxCQPDWhDLLjG9qfcsu6jaWLkPZ5DjsksgfoBDxdywIvjB2C
	IjB6aEifLkd2wteqtkZhCjo=
Received: from mail.maildlp.com (unknown [172.19.163.104])
	by canpmsgout02.his.huawei.com (SkyGuard) with ESMTPS id 4jd8W80vLyzcZxm;
	Mon, 30 Nov 2026 11:23:48 +0800 (CST)
Received: from kwepemk200008.china.huawei.com (unknown [7.202.194.74])
	by mail.maildlp.com (Postfix) with ESMTPS id 554024056E;
	Mon, 30 Nov 2026 11:25:02 +0800 (CST)
Received: from huawei.com (10.90.53.73) by kwepemk200008.china.huawei.com
 (7.202.194.74) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45; Mon, 30 Nov
 2026 11:25:01 +0800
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
Subject: [PATCH 03/12] fs/resctrl: Fix the step-up estimate of the MBA software controller
Date: Mon, 30 Nov 2026 11:24:38 +0800
Message-ID: <20261130032447.3400694-4-ruanjinjie@huawei.com>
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
X-CRM114-CacheID: sfid-20261129_192516_272736_FACD116D 
X-CRM114-Status: GOOD (  13.57  )
X-Spam-Score: -2.0 (--)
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

The controller steps up while the target is above the bandwidth expected
after the next step, estimated as:
	cur_bw * (control + bw_gran) / control,

but uses min_bw in place of bw_gran.

Intel sets the two equal, and AMD refuses the controller as its MBA is
not linear, so neither is affected. MPAM can be: with a maximum control
of 8 or more bits, min_bw rounds to 0% while bw_gran is 1%. The estimate
then falls back to cur_bw, so the control steps up for any target above
it and oscillates. A zero min_bw also lets the control reach zero, where
the estimate divides by zero in the MBM overflow worker.

Use bw_gran, take the step up directly when the control is zero, and
only step up when the target is above the measured bandwidth.

Signed-off-by: Jinjie Ruan <ruanjinjie@huawei.com>
---
 fs/resctrl/monitor.c | 9 +++++++--
 1 file changed, 7 insertions(+), 2 deletions(-)

diff --git a/fs/resctrl/monitor.c b/fs/resctrl/monitor.c
index ee8e9095f674..4becfe684587 100644
--- a/fs/resctrl/monitor.c
+++ b/fs/resctrl/monitor.c
@@ -673,6 +673,11 @@ static struct rdt_ctrl_domain *get_sc_ctrl_domain_from_cpu(int cpu,
  * with 10% granularity steps, check whether moving to 40% would go past
  * the limit by multiplying current bandwidth by "(30 + 10) / 30".
  *
+ * A zero min_bw lets the control reach zero, where the ratio is
+ * undefined. Take the step up without evaluating it, but only when the
+ * target is above the measured bandwidth: a zero control would otherwise
+ * be raised for a zero target.
+ *
  * Return: true when the control value changes, false otherwise.
  */
 static bool mba_sc_next_ctrl_val(struct rdt_resource *r_mba, u32 cur_msr_val,
@@ -683,8 +688,8 @@ static bool mba_sc_next_ctrl_val(struct rdt_resource *r_mba, u32 cur_msr_val,
 		return true;
 	}
 
-	if (cur_msr_val < MAX_MBA_BW &&
-	    user_bw > (cur_bw * (cur_msr_val + r_mba->membw.min_bw) / cur_msr_val)) {
+	if (cur_msr_val < MAX_MBA_BW && user_bw > cur_bw && (cur_msr_val == 0 ||
+	    user_bw > (cur_bw * (cur_msr_val + r_mba->membw.bw_gran) / cur_msr_val))) {
 		*new_msr_val = cur_msr_val + r_mba->membw.bw_gran;
 		return true;
 	}
-- 
2.34.1


