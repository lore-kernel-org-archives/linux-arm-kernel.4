Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 39448606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Tue,  8 Dec 2026 16:32:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=ZKsKwahq;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=gJ9DkAN1
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=RsxmjjI+/31UdVk7JF07tPhT6DzFfajzfH7DADkWkts=; b=ZKsKwahqlnqq8P
	bEixB3/OToJkg/QmSckLWh75tMwbrucTd6ONPKUfzHuBspCdVkoK5KuvX++iYWUBdmUHftA5l65Pp
	qrUSUiOzN54OkTRfZIfM1M9XPHQyELMktIre1q0XJjqzhx8v7g81c4q5+grKjZ4+8vDlzQ/2o8sWD
	NCGTymH2l+LWXCe3Ouu0FVfvzjh9HcAM2EgK5kcEyPaS7sNEi3eEtEeJ2H3IPinul5opR1aBSoRW3
	be+GtbS38d0QrSNg1qhe3lZidWVArNA+h6Zgd28Q5d7PwZfEVLLN+wlwNQSY3+FgvvUC83BElNRJh
	B1tsut0lRFWwMRzn7wcg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xay74-00000009cZL-18mZ;
	Tue, 08 Dec 2026 16:32:22 +0000
Received: from foss.arm.com ([217.140.110.172])
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xay6c-00000009cOZ-0eJX
	for linux-arm-kernel@lists.infradead.org;
	Tue, 08 Dec 2026 16:32:07 +0000
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 66AA6165C;
	Tue,  8 Dec 2026 08:31:50 -0800 (PST)
Received: from e134344.cambridge.arm.com (e134344.arm.com [10.2.212.8])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPA id 710BF3F86F;
	Tue,  8 Dec 2026 08:31:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1796747513; bh=2WlXwg1jCM60o18TkUdllX/ccMDdmMwjt5fxowiySKY=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=gJ9DkAN1jShGYsDfMyJYqzRPlDqLBAMeOEz/xd616mXOSQ5XsnbzNh36y7BO4GGPm
	 WMz+7aD81dYO3gpN3jVMskOU3DjOUX7I9BLGgrcm90NdOxjOlXXjm8of0f91n6I/7v
	 0UaVfFcyeTlszlp1mc8UkxqmSQz6Fhpyz2gJ7vfc=
From: Ben Horgan <ben.horgan@arm.com>
To: will@kernel.org
Cc: james.morse@arm.com,
	ben.horgan@arm.com,
	reinette.chatre@intel.com,
	fenghuay@nvidia.com,
	tan.shaopeng@jp.fujitsu.com,
	jic23@kernel.org,
	gshan@redhat.com,
	andre.przywara@arm.com,
	srivathsa.rao@oss.qualcomm.com,
	catalin.marinas@arm.com,
	linux-arm-kernel@lists.infradead.org,
	Jinjie Ruan <ruanjinjie@huawei.com>
Subject: [PATCH 06/10] arm_mpam: resctrl: Only enable CDP on a resource that supports it
Date: Tue,  8 Dec 2026 16:31:26 +0000
Message-ID: <20261208163130.1840164-7-ben.horgan@arm.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261208163130.1840164-1-ben.horgan@arm.com>
References: <20261208163130.1840164-1-ben.horgan@arm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261208_083205_826693_20B41968 
X-CRM114-Status: GOOD (  11.31  )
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
X-Spam-Status: No, score=-19.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Jinjie Ruan <ruanjinjie@huawei.com>

resctrl_arch_set_cdp_enabled() allows enabling CDP on a cache level that
has no MPAM cache controls (e.g. mounting with -o cdpl2 when only L3 is
alloc_capable). This turns on system-wide CDP emulation in which each
CLOSID maps to two PARTIDs. However, closid_init() does not reduce the
number of CLOSIDs as the schemata are only created for alloc_capable
resources.

Consequently, resctrl allows control groups to be created whose CLOSIDs map
to PARTIDs larger than the platform maximum. Accessing these out-of-range
PARTIDs can lead to MSMONCFG_ID_RANGE error interrupts and cause MPAM to be
disabled.

Reject enabling CDP if the resource is not cdp_capable, matching
x86. alloc_capable isn't checked directly as resctrl_arch_set_cdp_enabled()
may change it. Only the enable path is checked since unmount disables CDP
on both cache levels.

Fixes: 6789fb99282c ("arm_mpam: resctrl: Add CDP emulation")
Link: https://sashiko.dev/#/bug/linux-05c19551-0bba-4a06-aa2c-3c90fab5853d
Suggested-by: Ben Horgan <ben.horgan@arm.com>
Signed-off-by: Jinjie Ruan <ruanjinjie@huawei.com>
[Horgan: Reword commit message for clarity]
Link: https://patch.msgid.link/20261208081506.3995558-3-ruanjinjie@huawei.com
Signed-off-by: Ben Horgan <ben.horgan@arm.com>
---
 drivers/resctrl/mpam_resctrl.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/drivers/resctrl/mpam_resctrl.c b/drivers/resctrl/mpam_resctrl.c
index f467231eb697..a6dd7e4e02bf 100644
--- a/drivers/resctrl/mpam_resctrl.c
+++ b/drivers/resctrl/mpam_resctrl.c
@@ -213,6 +213,9 @@ int resctrl_arch_set_cdp_enabled(enum resctrl_res_level rid, bool enable)
 	if (enable && mpam_partid_max < 1)
 		return -EINVAL;
 
+	if (enable && !mpam_resctrl_controls[rid].resctrl_res.cdp_capable)
+		return -EINVAL;
+
 	/*
 	 * resctrl_arch_set_cdp_enabled() is only called with enable set to
 	 * false on error and unmount.
-- 
2.43.0


