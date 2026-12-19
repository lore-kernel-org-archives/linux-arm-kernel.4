Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DCF9D606A331
	for <linux-arm-kernel@archiver.kernel.org>; Sat, 19 Dec 2026 09:23:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=bTrhfe9m;
	dkim=pass (1024-bit key) header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=YhmumcXP
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:
	Content-Transfer-Encoding:MIME-Version:Message-ID:Date:Subject:CC:To:From:
	Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender
	:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=YLh7Wu0ZbaW/xkkQbbCTtrj/vlrLopJ9BV8mUjimyMI=; b=bTrhfe9mEtBU1RmuCxAgpfY1sF
	0o6wJQeLXoWGdosf0ihQHhV+1trmbVR8oqil7nrFO2u+18goCP4UlOKTNIvXdvXzQHE5akzc8DTsg
	xxmFREvygJ9haRetlXZDjfT8lmNRUgJTgGoEyQRDDqgdxk6CJjMqSOrJPnKxSbhXFSAo/mykg+foj
	CRoHpSJBtmDxNMPETEVFVyN9QXakaxO2k1DkXUakiLMX1RwF17WKBID6NCh7UIM/X9v67BCvZ74b0
	3KIsO20eKubg1VqAgRqf/7GIkkr1quGQBNBI4KZfcZVhUnjzEVbAW3N5skdPCYrvBBk6ceIrOY1ry
	tINx3Jtw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeqeY-00000004UBt-26kX;
	Sat, 19 Dec 2026 09:22:58 +0000
Received: from [113.46.200.220] (helo=canpmsgout05.his.huawei.com)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeqeU-00000004U8t-3lRU
	for linux-arm-kernel@lists.infradead.org;
	Sat, 19 Dec 2026 09:22:57 +0000
dkim-signature: v=1; a=rsa-sha256; d=huawei.com; s=dkim;
	c=relaxed/relaxed; q=dns/txt;
	h=From;
	bh=YLh7Wu0ZbaW/xkkQbbCTtrj/vlrLopJ9BV8mUjimyMI=;
	b=YhmumcXPZ93q05zxvcZL71LB36Fhvam5DbIwqIO0lMTZXUIw6XXfFYqfNiW/h3HkshPOwUcNz
	Vliy8nUsRFSBSy0npoHti7YXaCYYVbJDfUUGv6uKjBPzLMEIbb8PzDyoIjJOJ9KN4S9rCIy0YqW
	K+U72sZ/5EzAZnlek79rZ8Q=
Received: from mail.maildlp.com (unknown [172.19.162.197])
	by canpmsgout05.his.huawei.com (SkyGuard) with ESMTPS id 4jrzXS3MgKz12LFQ;
	Sat, 19 Dec 2026 17:20:56 +0800 (CST)
Received: from dggpemr100011.china.huawei.com (unknown [7.185.36.127])
	by mail.maildlp.com (Postfix) with ESMTPS id 443F340579;
	Sat, 19 Dec 2026 17:22:32 +0800 (CST)
Received: from kwepemq100009.china.huawei.com (7.202.195.112) by
 dggpemr100011.china.huawei.com (7.185.36.127) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Sat, 19 Dec 2026 17:22:32 +0800
Received: from huawei.com (10.50.163.32) by kwepemq100009.china.huawei.com
 (7.202.195.112) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Sat, 19 Dec
 2026 17:22:31 +0800
From: Junjun Mo <mojunjun4@huawei.com>
To: <myungjoo.ham@samsung.com>, <kyungmin.park@samsung.com>,
	<cw00.choi@samsung.com>, <wangyushan12@huawei.com>, <will@kernel.org>,
	<mark.rutland@arm.com>, <linux-kernel@vger.kernel.org>,
	<linux-pm@vger.kernel.org>, <linux-arm-kernel@lists.infradead.org>,
	<linux-perf-users@vger.kernel.org>
CC: <linuxarm@huawei.com>, <zhanjie9@hisilicon.com>,
	<prime.zeng@hisilicon.com>, <wanghuiqiang@huawei.com>, <xuwei5@huawei.com>,
	<zhangpengjie2@huawei.com>, <mojunjun4@huawei.com>
Subject: [PATCH 0/2] devfreq: hisi: Add uncore frequency scaling via L3C PMU events
Date: Sat, 19 Dec 2026 17:22:28 +0800
Message-ID: <20261219092230.1730096-1-mojunjun4@huawei.com>
X-Mailer: git-send-email 2.33.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: kwepems200001.china.huawei.com (7.221.188.67) To
 kwepemq100009.china.huawei.com (7.202.195.112)
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261219_012255_708563_5A1B810C 
X-CRM114-Status: UNSURE (   9.81  )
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
X-Spam-Status: No, score=-15.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

This series lets the HiSilicon uncore frequency scaling driver estimate
uncore utilization from L3C PMU events, in addition to the PCC feedback
it already consumes.

Patch 1 exposes the perf type of a registered HiSilicon uncore PMU to
in-kernel users. The devfreq driver needs that type to create in-kernel
perf events for the L3C PMU backing its frequency domain, since the type
of a dynamic PMU is only known after perf_pmu_register().

Patch 2 registers a devfreq-event device backed by those perf events and
reports the highest busy/total ratio across the L3C PMUs in the domain.
The event layout is selected per HID: HISI0214 (v2) exposes a busy event,
HISI0215 (v3) an idle event normalised to busy at read time.

Junjun Mo adapted this series to the mainline 7.4 tree, including the perf
namespace export, ACPI device lookup and Kconfig dependency updates. The
series was build-tested for arm64 and validated on Kunpeng hardware with
functional and specpower tests.

Jie Zhan (2):
  drivers/perf: hisi: Allow in-kernel users to look up the L3C PMU type
  devfreq: hisi: Add devfreq-event support via L3C PMU

 MAINTAINERS                                  |   1 +
 drivers/devfreq/Kconfig                      |   5 +-
 drivers/devfreq/hisi_uncore_freq.c           | 472 ++++++++++++++++++-
 drivers/perf/hisilicon/hisi_uncore_l3c_pmu.c |   6 +-
 drivers/perf/hisilicon/hisi_uncore_pmu.c     |  58 +++
 drivers/perf/hisilicon/hisi_uncore_pmu.h     |   5 +
 include/linux/perf/hisi_pmu.h                |  24 +
 7 files changed, 562 insertions(+), 9 deletions(-)
 create mode 100644 include/linux/perf/hisi_pmu.h


base-commit: 7cd8495c0f16275c4f9abe1cef09a7b5fcd6d046
-- 
2.33.0


