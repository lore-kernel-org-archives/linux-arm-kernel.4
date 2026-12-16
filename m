Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 60AD8606A326
	for <linux-arm-kernel@archiver.kernel.org>; Wed, 16 Dec 2026 10:11:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=v+AkmR70;
	dkim=pass (1024-bit key) header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=oqFHJULF
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=APhrew8gCym7ngKLJYFucWkLC5ePjRjCIf9VY06Kk04=; b=v+AkmR70AoU3JZ
	+K366uIchxUkA4Zokuc2pNnXzDtEz7ezeIoIaKI1c2vKE9E70jk4AI5o0Ez4hF7zlqBV3tz3NBMtW
	tjoECcg6MaY2W3Obd1PlTPlbw3QXC+OIgkfNUhog2wsk4dXepoBEpxKOJP20Pg4Wq8aGV1V0f8Fpx
	XxzKmBmicuGogocv38TuQoQr37lvFLRTLqTg+SuRcucWD/yFoVlgrT6NYoA4PhBdCpw8WowuomOLB
	NgLZjx9pgDXjH/ivDfC8usdFh8wumk1w6k3T2WprJHvormojX5G5aMkyAnaeEGitVRs1hE/1B+Aj9
	pMGhk3O6XGNBGrUDHNpg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdlz6-0000000DKWq-1tmn;
	Wed, 16 Dec 2026 10:11:44 +0000
Received: from out30-132.freemail.mail.aliyun.com ([115.124.30.132])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdlz1-0000000DKTy-2l7r
	for linux-arm-kernel@lists.infradead.org;
	Wed, 16 Dec 2026 10:11:42 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux.alibaba.com; s=default;
	t=1797415889; h=From:To:Subject:Date:Message-ID:MIME-Version;
	bh=APhrew8gCym7ngKLJYFucWkLC5ePjRjCIf9VY06Kk04=;
	b=oqFHJULF9yYiChQYaFmHNGpe0cNO/I7bAFbOMIZwQrnfSYJUd0h+L1MGcDeexeIf+uryKQeJMG3pOhm7Tf3hZTlcLVnjrX8Bcz9wTeetioqrhY1lHSGWSf7i5g+K7qTv4YeyIvNr0L6/4vWPJTKtHX3d07/qqO0G0qc6iBDqByc=
X-Alimail-AntiSpam: AC=PASS;BC=-1|-1;BR=01201311R101e4;CH=green;DM=||false|;DS=||;FP=0|-1|-1|-1|0|-1|-1|-1;HT=maildocker-contentspam033045144198;MF=jiangtianfeng@linux.alibaba.com;NM=1;PH=DS;RN=10;SR=0;TI=SMTPD_---0XHY-z-G_1797415879;
Received: from h68d07384.sqa.eu95.tbsite.net(mailfrom:jiangtianfeng@linux.alibaba.com fp:SMTPD_---0XHY-z-G_1797415879 cluster:ay36)
          by smtp.aliyun-inc.com;
          Wed, 16 Dec 2026 18:11:28 +0800
From: Jiangtian Feng <jiangtianfeng@linux.alibaba.com>
To: bwicaksono@nvidia.com,
	will@kernel.org,
	mark.rutland@arm.com
Cc: ilkka@os.amperecomputing.com,
	jonathan.cameron@huawei.com,
	linux-arm-kernel@lists.infradead.org,
	linux-perf-users@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-tegra@vger.kernel.org,
	Jiangtian Feng <jiangtianfeng@linux.alibaba.com>
Subject: [RFC] perf/arm_cspmu: nvidia: Clarify PCIE-V2 BDF filter lifetime
Date: Wed, 16 Dec 2026 18:11:17 +0800
Message-ID: <20261216101117.3227408-1-jiangtianfeng@linux.alibaba.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20260324012952.1923296-5-bwicaksono@nvidia.com>
References: <20260324012952.1923296-5-bwicaksono@nvidia.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261216_021140_077612_6011ECDF 
X-CRM114-Status: UNSURE (   8.88  )
X-CRM114-Notice: Please train this message.
X-Spam-Score: -17.6 (-----------------)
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
X-Spam-Status: No, score=-18.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,UNPARSEABLE_RELAY,USER_AGENT_GIT,USER_IN_DEF_DKIM_WL
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Besar,

I have a question about the expected lifetime of an inherited BDF filter
in the PCIE-V2 PMU driver.

On current mainline, pcie_v2_pmu_event_filter() uses the group leader's
filter when a sibling has no explicit config1 filter and the leader has
BDF filtering enabled. Perf promotes each surviving sibling to a
singleton event when the leader is detached, which sets
sibling->group_leader to sibling.

The following sequence looks possible from the code:

1. Open leader L with src_bdf_en=1 and src_bdf=X, and sibling S in the
   same group without a source filter.
2. Start both events. S inherits BDF X from L.
3. Close L while S remains open and active. perf_group_detach() promotes
   S and sets S->group_leader to S.
4. pcie_v2_pmu_event_filter(S) now returns the default root-port filter,
   although S->attr.config1 has not changed. A later schedule-out/in can
   program this different filter.

Until that rescheduling, validation can also observe a value different
from the filter still programmed in hardware.

Is falling back to all root ports intentional when a sibling becomes a
singleton, or should S retain the BDF it inherited from L?

If retaining the inherited BDF is intended, at which point should its
value be captured: when S is initialized, or when it is first
successfully scheduled?

This is based on source inspection and a small state model; I have not
reproduced the sequence on target hardware.

Qoder, an AI coding assistant, helped inspect the perf group lifetime and
prepare this question. I reviewed the analysis and the validation limit
above.

Link: https://lore.kernel.org/all/20260324012952.1923296-5-bwicaksono@nvidia.com

Thanks,
Jiangtian

