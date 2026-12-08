Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B05A2606A330
	for <linux-arm-kernel@archiver.kernel.org>; Tue,  8 Dec 2026 08:15:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=F8OksLGQ;
	dkim=pass (1024-bit key, unprotected) header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=28Rt6GAk
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:
	Content-Transfer-Encoding:MIME-Version:Message-ID:Date:Subject:CC:To:From:
	Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender
	:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=QiuPe0+jEp50wytqFLpkQ1Wzvo7NVBA7XAODDEXBsDE=; b=F8OksLGQ0UJ9FzS11ZmgYOI9gl
	XtmLAeNZvfcq/c8U8131ahwpB4/OidX1E2NzX70z5vSJZZ/tEwKLNIY9pXxoYJnuvYVCUTsS+HJ8e
	X3so5Pw+pBtP83IAqX39MD16+b+3YYRPslxl/LD1Zr3YWXBRgoXtORLOJdsFqojVAMz+Gv97lgFKT
	gPDeFKMih3dEByQeVoPgyLpu//Wy1gjJol7yfqOZH9bIwJ/FFbI33uK5RYCgQTIrcpvA+mIprbekw
	c30nLHR4IyMAN3D73zDOoYeOUi6o9HZpUq6AMAffuRPmXE+E592Ngvlx2hf/+HCDMuI48BD1fpSIQ
	gaH1eqsw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaqLx-00000008Sbs-2EOX;
	Tue, 08 Dec 2026 08:15:13 +0000
Received: from canpmsgout12.his.huawei.com ([113.46.200.227])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaqLs-00000008SZ6-3Km4
	for linux-arm-kernel@lists.infradead.org;
	Tue, 08 Dec 2026 08:15:11 +0000
dkim-signature: v=1; a=rsa-sha256; d=huawei.com; s=dkim;
	c=relaxed/relaxed; q=dns/txt;
	h=From;
	bh=QiuPe0+jEp50wytqFLpkQ1Wzvo7NVBA7XAODDEXBsDE=;
	b=28Rt6GAk4IyD3cylVzcG7+uq3i4cGGJ12NwCVOQy/hZJVAl46+vSYjechT+1tSTD7j4/T8R8t
	/vFDRDWbDvyptp8awmnGFruxfQJDpoLqz1w4cL/C7vbRBBoRO9+SWi7rBUZct7KjGB02YeD86WO
	IJdgNo5ha0WFlwWb48r5lPw=
Received: from mail.maildlp.com (unknown [172.19.163.214])
	by canpmsgout12.his.huawei.com (SkyGuard) with ESMTPS id 4jkBZf3wYKznTvf;
	Tue,  8 Dec 2026 16:14:18 +0800 (CST)
Received: from kwepemk200008.china.huawei.com (unknown [7.202.194.74])
	by mail.maildlp.com (Postfix) with ESMTPS id 12B3C4056C;
	Tue,  8 Dec 2026 16:15:00 +0800 (CST)
Received: from huawei.com (10.90.53.73) by kwepemk200008.china.huawei.com
 (7.202.194.74) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45; Tue, 8 Dec
 2026 16:14:59 +0800
From: Jinjie Ruan <ruanjinjie@huawei.com>
To: <james.morse@arm.com>, <ben.horgan@arm.com>, <reinette.chatre@intel.com>,
	<fenghuay@nvidia.com>, <jic23@kernel.org>, <tan.shaopeng@jp.fujitsu.com>,
	<zengheng4@huawei.com>, <gshan@redhat.com>,
	<linux-arm-kernel@lists.infradead.org>
CC: <ruanjinjie@huawei.com>
Subject: [PATCH v5 RESEND 0/3] arm_mpam: resctrl: Fix several CDP bugs
Date: Tue, 8 Dec 2026 16:15:03 +0800
Message-ID: <20261208081506.3995558-1-ruanjinjie@huawei.com>
X-Mailer: git-send-email 2.34.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: kwepems100001.china.huawei.com (7.221.188.238) To
 kwepemk200008.china.huawei.com (7.202.194.74)
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261208_001509_505452_F0507B50 
X-CRM114-Status: UNSURE (   6.86  )
X-CRM114-Notice: Please train this message.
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
X-Spam-Status: No, score=-14.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Fix several mpam CDP bugs found by testing and AI review.

Changes in v5 resend:
- Remove Cc stable for cdp only patch. (Ben)
- v5: https://lore.kernel.org/all/20261118113532.638039-1-ruanjinjie@huawei.com/

Changes in v5:
- Add Reviewed-by.
- Rmove alloc_capable check when switch cdp.
- Remove the unnecessary stable version.
- Simplfify the commit message.
- v4: https://lore.kernel.org/all/?q=arm_mpam%3A+resctrl%3A+Fix+several+CDP+bugs

Changes in v4:
- Only enable CDP on a resource that supports it (Ben)
- Limit num_rmids to the CLOSIDs in use with a simplified fix (Ben)
- v3: https://lore.kernel.org/all/20261106081923.2333070-1-ruanjinjie@huawei.com/

Jinjie Ruan (3):
  arm_mpam: resctrl: Leave CDP off when there are too few PARTIDs
  arm_mpam: resctrl: Only enable CDP on a resource that supports it
  arm_mpam: resctrl: Limit num_rmids to the CLOSIDs in use

 drivers/resctrl/mpam_resctrl.c | 39 ++++++++++++++++++++--------------
 1 file changed, 23 insertions(+), 16 deletions(-)

-- 
2.34.1


