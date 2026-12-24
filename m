Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C1BE3606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 24 Dec 2026 07:35:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=EC2lla6j;
	dkim=pass (1024-bit key) header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=kmCE5+fy
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=dGgWz782RG6fsyNPCsaGZ9bdsrEsb2qnZqg23NfcVNA=; b=EC2lla6jJi7YBB
	LEsPqblrN5ScwVXyxxF0sU6aSSKbBstRMrgn2MBBz9TvPVnEMYmPDbktdUw+cqIQJXN3Cs8qtitGR
	youG/tsavsW38KBEhnG/C4MxkYnuTMeI9ETXdL75KP/6fKhJ13wPXX5hCNqWzN+jBgDeL3l2rpFod
	DjEpu3lJhwvoFl5ZFeWju9neBPjl9FRblCpqAdE250nA3rPyRMe/XD+6OQ1rsuOOjHQBBvbobP/qU
	i16LxyLp+NKFsqlGLK02KVCrjxT2B3KNi6Em5Tc2n17GRP0zZnfoZrnpTlpRPImQBDKqathvM1EhF
	lSFW2AHQAXYJ+TGutNvA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgdMM-0000000EdHR-11tH;
	Thu, 24 Dec 2026 07:35:34 +0000
Received: from out30-131.freemail.mail.aliyun.com ([115.124.30.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgdMG-0000000EdDd-06Cw
	for linux-arm-kernel@lists.infradead.org;
	Thu, 24 Dec 2026 07:35:29 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux.alibaba.com; s=default;
	t=1798097725; h=From:To:Subject:Date:Message-ID:MIME-Version;
	bh=dGgWz782RG6fsyNPCsaGZ9bdsrEsb2qnZqg23NfcVNA=;
	b=kmCE5+fyiUuavlL31xBFtS9emKvNrYxC34a0JAOGjJr7+vNLY7LM0zOrDdFr3BB85A8iGbQvn3K96c9jnaCkv50PrYq7HM9OtwMejAH6rKFZmCupByCBHAwuTaJD44B1s/qbCOyI2E3wySnzaYpRx+CTPzFldyfqpipZ7U0Pr60=
X-Alimail-AntiSpam: AC=PASS;BC=-1|-1;BR=01201311R121e4;CH=green;DM=||false|;DS=||;FP=0|-1|-1|-1|0|-1|-1|-1;HT=maildocker-contentspam033068157011;MF=jiangtianfeng@linux.alibaba.com;NM=1;PH=DS;RN=12;SR=0;TI=SMTPD_---0XIPoW1Y_1798097706;
Received: from h68d07384.sqa.eu95.tbsite.net(mailfrom:jiangtianfeng@linux.alibaba.com fp:SMTPD_---0XIPoW1Y_1798097706 cluster:ay36)
          by smtp.aliyun-inc.com;
          Thu, 24 Dec 2026 15:35:22 +0800
From: Jiangtian Feng <jiangtianfeng@linux.alibaba.com>
To: Will Deacon <will@kernel.org>
Cc: Mark Rutland <mark.rutland@arm.com>,
	Besar Wicaksono <bwicaksono@nvidia.com>,
	Ilkka Koskinen <ilkka@os.amperecomputing.com>,
	Andi Shyti <andi.shyti@kernel.org>,
	Saurav Sachidanand <sauravsc@amazon.com>,
	aghayev@amazon.com,
	juew@amazon.com,
	linux-arm-kernel@lists.infradead.org,
	linux-perf-users@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Jiangtian Feng <jiangtianfeng@linux.alibaba.com>
Subject: [PATCH v2 0/2] perf: nvidia: fix Tegra410 cpuhp init error cleanup
Date: Thu, 24 Dec 2026 15:35:04 +0800
Message-ID: <20261224073506.2881836-1-jiangtianfeng@linux.alibaba.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <ah2gKxlr8mBSSg9f@willie-the-truck>
References: <ah2gKxlr8mBSSg9f@willie-the-truck>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261223_233528_378572_EEEBF198 
X-CRM114-Status: UNSURE (   8.26  )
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
X-Spam-Status: No, score=-22.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,UNPARSEABLE_RELAY,USER_AGENT_GIT,
	USER_IN_DEF_DKIM_WL autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Will asked on the original thread for a respin taking Besar's and
Sashiko's comments into account, including a cover letter.

This reduced v2 series keeps only the cpuhp multi-state cleanup on
platform_driver_register() failure (originally patches 1/4 and 3/4, with
unchanged code) and drops the old patches 2/4 and 4/4. Besar noted that
the extra counter update in stop is redundant with the pmu_disable
callback, and Sashiko also flagged counter/lifecycle problems with the
stop changes.

Saurav's authorship, original Signed-off-by tags and Besar's Reviewed-by
tags from the v1 replies are preserved. Qoder, an AI coding assistant,
helped prepare the reduced series and run validation.

Validation: W=1 builds of both driver objects and full ARM64 Image/modules
build pass on current mainline. Direct production init/exit KUnit in QEMU
with injected platform_driver_register() failure passes 3/3 for each
driver here; on pre-fix code it fails register_failure_unwinds_cpuhp_state
in both suites and passes the other two. Real hardware NOT_RUN.

v2:
- Keep only old 1/4 and 3/4 (CMEM and C2C cpuhp init cleanup),
  unchanged code.
- Drop old 2/4 and 4/4 (PERF_EF_UPDATE in stop) per Besar's review.
- Add cover letter, carry Besar's Reviewed-by tags and link v1 threads.

Link: https://lore.kernel.org/all/20260514010629.76558-1-sauravsc@amazon.com/
Link: https://lore.kernel.org/all/ah2gKxlr8mBSSg9f@willie-the-truck/

---
 drivers/perf/nvidia_t410_cmem_latency_pmu.c |    6 +++++-
 drivers/perf/nvidia_t410_c2c_pmu.c          |    7 ++++++-
 2 files changed, 11 insertions(+), 2 deletions(-)


