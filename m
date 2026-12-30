Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8E344606A335
	for <linux-arm-kernel@archiver.kernel.org>; Wed, 30 Dec 2026 12:59:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=vmEDr6VS;
	dkim=pass (1024-bit key) header.d=mail.sdu.edu.cn header.i=@mail.sdu.edu.cn header.a=rsa-sha256 header.s=default header.b=Yv4V1wdQ
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=mzRpjCjgN11Y7U/6nOk+QHVw+gFz9d5Sh1vqFeud+KM=; b=vmEDr6VSrJmrGTsl34UiRWyZJP
	g3bZ9/IXKNONcroN1eGrtcfUlIOfnLxEpcgtpbIcUuJK6eXS944jxm0x4M6WXULd7f9YI53Qu8FlB
	eZMvakuX94CSwvIjcQXzjnKr/3k55HCiWXAGNrHFsa9Ug6uR7QYIoc+1gf8vobiySnOYZnvHP4kwA
	xo3KywKp2baaKOum3b3v+CTol8fBhfHw4KulpmXKpmO+uVtwKrnLQNZEuBf+o+h648jSQociAINWI
	AfytgGZ02Z3PcrqvAMiRk/Yv1ovCSPcX8tvQCHmdAEcrM0FHGpLKQW2qv2LziwmiOcjoMU3+Z1yWS
	/5++RmVg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xitHN-00000005f0M-09zK;
	Wed, 30 Dec 2026 12:59:45 +0000
Received: from mail-m49197.qiye.163.com ([45.254.49.197])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xitHJ-00000005eyY-3Us3
	for linux-arm-kernel@lists.infradead.org;
	Wed, 30 Dec 2026 12:59:44 +0000
Received: from lgs.. (unknown [101.76.242.43])
	by smtp.qiye.163.com (Hmail) with ESMTP id 72c0580de;
	Wed, 30 Dec 2026 20:59:22 +0800 (GMT+08:00)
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
Subject: [PATCH v3 0/2] arm_mpam: Free per-CPU error IRQ dev_id on probe failure and disable
Date: Wed, 30 Dec 2026 20:59:17 +0800
Message-ID: <20261230125919.1743252-1-liguangshuo@mail.sdu.edu.cn>
X-Mailer: git-send-email 2.43.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-HM-Tid: 0aa2c708a38003a1kunm76f7e5ec9e780
X-HM-MType: 10
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVkZGU5LVhhJHxoYTkxOSEJKT1YeHw
	5VEwETFhoSFyQUDg9ZV1kYEgtZQVlKS0pVTE1VSU9JVU9IWVdZFhoPEhUdFFlBWU9LSFVKS0hKTk
	xOVUpLS1VKQktLWQY+
DKIM-Signature: a=rsa-sha256;
	b=Yv4V1wdQIQRAIlXImNPK2biKG8tIhE/xaAmOFA+hDifIK53wp+neqWGUW5M+03z4PKenBmqejuKWhnaBx3cOa/h5JP+WlSZC5JPunEYJl5na33fMAeC3eAJQ6GdWbko8KvNIII+166m6oZTaRJKy38aeEcaDT77Zzxj08t4SEIE=; c=relaxed/relaxed; s=default; d=mail.sdu.edu.cn; v=1;
	bh=mzRpjCjgN11Y7U/6nOk+QHVw+gFz9d5Sh1vqFeud+KM=;
	h=date:mime-version:subject:message-id:from;
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261230_045942_195882_6D41A3B4 
X-CRM114-Status: UNSURE (   7.57  )
X-CRM114-Notice: Please train this message.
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
X-Spam-Status: No, score=-15.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

__setup_ppi() allocates msc->error_dev_id with alloc_percpu(), leaking
the per-CPU allocation both when probe fails after
mpam_msc_setup_error_irq() and when mpam_disable() tears down MPAM at
runtime while the platform driver remains bound.

As suggested by Ben Horgan, patch 1 restores devm_free_percpu(), and
patch 2 switches __setup_ppi() to devm_alloc_percpu() while explicitly
freeing msc->error_dev_id with devm_free_percpu() in mpam_msc_destroy().

Changes in v3:
  - Add patch 1 reverting commit 4d24145a7833 ("devres: Remove unused
    devm_free_percpu()") with the declaration in
    include/linux/device/devres.h (Ben Horgan).
  - Free msc->error_dev_id via devm_free_percpu() in mpam_msc_destroy()
    so the mpam_disable() path does not leak it while the driver stays
    bound (Ben Horgan).
  - Drop Cc: stable and move commentary out of the commit message
    (Ben Horgan).
  - Drop Fenghua Yu's and Jinjie Ruan's Reviewed-by tags on patch 2 due
    to the new mpam_msc_destroy() teardown logic.
  - Link to v2: https://lore.kernel.org/r/20261124135843.2276437-1-liguangshuo@mail.sdu.edu.cn

Guangshuo Li (2):
  Revert "devres: Remove unused devm_free_percpu()"
  arm_mpam: Fix per-CPU memory leak on probe failure and disable

 .../driver-api/driver-model/devres.rst        |  1 +
 drivers/base/devres.c                         | 25 +++++++++++++++++++
 drivers/resctrl/mpam_devices.c                |  6 ++++-
 include/linux/device/devres.h                 |  1 +
 4 files changed, 32 insertions(+), 1 deletion(-)


base-commit: 7fb701e686ca2395cb196a473617499557d0e56c
-- 
2.43.0


