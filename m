Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BDA28606A687
	for <linux-arm-kernel@archiver.kernel.org>; Wed, 30 Dec 2026 13:00:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=ikeONCIL;
	dkim=pass (1024-bit key) header.d=mail.sdu.edu.cn header.i=@mail.sdu.edu.cn header.a=rsa-sha256 header.s=default header.b=X6tRM+wI
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=fvPhYD3teNH4hpc83WkSbE4CtyVpk16Wxz8B//JE2eU=; b=ikeONCILjovkdl
	auZzxsCBdAVlMHmJOckl5xoebldpEhoWrUhEounNzcqSfvwu5XvJeC9BB+tE8OGZ31k9deEJfZUaL
	dOW5bx/PIbfok3AQo35DePQDvPzNzs1zGBI5Zu+pTxe3PYA+KhtMp0VU1r7O8Optc3gjzRF1JpUkq
	mOpamD2vnMxMlMLd79I/Dl9mZ5b2UWtLRx1BhL+bbMGZNGKzIECQ3kBTDQSlJgTvLgdtOd0bCFkWt
	edD14OcPg9QJQZyoix6TvnZ0CNDx9gs/ZmD/WWmSR4jsIHcntfhU0vA+ucSJBWxBvWok0lLyAaDN4
	rihJ70Hz8C7xW7swoaZQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xitHX-00000005f44-12WN;
	Wed, 30 Dec 2026 12:59:55 +0000
Received: from mail-m49197.qiye.163.com ([45.254.49.197])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xitHR-00000005f1A-072p
	for linux-arm-kernel@lists.infradead.org;
	Wed, 30 Dec 2026 12:59:52 +0000
Received: from lgs.. (unknown [101.76.242.43])
	by smtp.qiye.163.com (Hmail) with ESMTP id 72c0594ac;
	Wed, 30 Dec 2026 20:59:37 +0800 (GMT+08:00)
From: Guangshuo Li <liguangshuo@mail.sdu.edu.cn>
To: james.morse@arm.com,
	ben.horgan@arm.com,
	reinette.chatre@intel.com,
	fenghuay@nvidia.com,
	gregkh@linuxfoundation.org,
	rafael@kernel.org,
	dakr@kernel.org,
	andriy.shevchenko@linux.intel.com
Cc: johan@kernel.org,
	corbet@lwn.net,
	ruanjinjie@huawei.com,
	driver-core@lists.linux.dev,
	linux-doc@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	dinghao.liu@sdu.edu.cn,
	guoshanqing@sdu.edu.cn
Subject: [PATCH v3 2/2] arm_mpam: Fix per-CPU memory leak on probe failure and disable
Date: Wed, 30 Dec 2026 20:59:19 +0800
Message-ID: <20261230125919.1743252-3-liguangshuo@mail.sdu.edu.cn>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261230125919.1743252-1-liguangshuo@mail.sdu.edu.cn>
References: <20261230125919.1743252-1-liguangshuo@mail.sdu.edu.cn>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-HM-Tid: 0aa2c708dee903a1kunm76f7e5ec9e7af
X-HM-MType: 10
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVlDGEwaVh8eGUJDGUlLThpIHVYeHw
	5VEwETFhoSFyQUDg9ZV1kYEgtZQVlKS0pVTE1VSU9JVU9IWVdZFhoPEhUdFFlBWU9LSFVKS0hKTk
	xOVUpLS1VKQktLWQY+
DKIM-Signature: a=rsa-sha256;
	b=X6tRM+wIOdkAi/HWdqDd9fkJZJ0N80De5g8IEK+UBDIDK+M9ZDQgSzfpJTNArh32q1gbbbn3iYPte9H5NnP1TxAad9uDMraASdHhfhYHgpq4qhheiAqiUTMOqvwsOv6Tst/nLCdJR4ZNXiDUQQ8zNpphYYTiCcdFjLS04nxCygA=; c=relaxed/relaxed; s=default; d=mail.sdu.edu.cn; v=1;
	bh=fvPhYD3teNH4hpc83WkSbE4CtyVpk16Wxz8B//JE2eU=;
	h=date:mime-version:subject:message-id:from;
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261230_045949_267542_E9CA51D9 
X-CRM114-Status: GOOD (  10.19  )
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
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

__setup_ppi() allocates msc->error_dev_id with alloc_percpu(), but
neither probe failure nor mpam_msc_destroy() frees it. If probe fails
after mpam_msc_setup_error_irq(), or if MPAM hits a runtime error and
mpam_disable() tears down all MSCs while keeping the platform driver
bound, the per-CPU allocation is leaked.

Allocate msc->error_dev_id with devm_alloc_percpu() so early probe
failures release it automatically, and call devm_free_percpu() in
mpam_msc_destroy() after mpam_unregister_irqs() has released any
per-CPU error interrupt so runtime disable frees the memory immediately
as well.

Fixes: 49aa621c4dca ("arm_mpam: Register and enable IRQs")
Signed-off-by: Guangshuo Li <liguangshuo@mail.sdu.edu.cn>
---
Changes in v3:
  - Call devm_free_percpu() in mpam_msc_destroy() to cover
    mpam_disable() as well (Ben Horgan).
  - Drop Cc: stable and move tool note out of the commit description
    (Ben Horgan).
  - Drop v1/v2 Reviewed-by tags due to the added mpam_msc_destroy()
    cleanup.

 drivers/resctrl/mpam_devices.c | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/drivers/resctrl/mpam_devices.c b/drivers/resctrl/mpam_devices.c
index 02ae535be692..75b14fa8a866 100644
--- a/drivers/resctrl/mpam_devices.c
+++ b/drivers/resctrl/mpam_devices.c
@@ -2356,7 +2356,7 @@ static int __setup_ppi(struct mpam_msc *msc)
 {
 	int cpu;
 
-	msc->error_dev_id = alloc_percpu(struct mpam_msc *);
+	msc->error_dev_id = devm_alloc_percpu(&msc->pdev->dev, struct mpam_msc *);
 	if (!msc->error_dev_id)
 		return -ENOMEM;
 
@@ -2426,6 +2426,10 @@ static void mpam_msc_destroy(struct mpam_msc *msc)
 	list_del_rcu(&msc->all_msc_list);
 	synchronize_srcu(&mpam_srcu);
 	mpam_pcc_chan_put(msc->pcc_chan);
+	if (msc->error_dev_id) {
+		devm_free_percpu(&pdev->dev, msc->error_dev_id);
+		msc->error_dev_id = NULL;
+	}
 	platform_set_drvdata(pdev, NULL);
 
 	add_to_garbage(msc);
-- 
2.43.0


