Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 98BCA606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Tue, 22 Dec 2026 03:29:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=PKPCr9PF;
	dkim=pass (1024-bit key) header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=ArEsTcOg
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:
	Content-Transfer-Encoding:MIME-Version:References:In-Reply-To:Message-ID:Date
	:Subject:CC:To:From:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=w2po6+SwtBJrXxzwWKBqTXbZnvZffmEf4FyBUUJlnAY=; b=PKPCr9PFOg5nw4RNqLEWcnpqGq
	TNDejvZp3SZCU8wBDg7jCSPstjva5gfEgv2lagQyyyQuiVZkYYMKr30J0aOT7JwaSB8q4maFJGyw1
	VdGSX8EmkREh93VTZNobhGUPxcp42NaEM8w+fpw+4Lvaag0LM+fQ/GtwpfmxbS61jfDwRO/TYqyb7
	97RmjBC9KJ85ifwU4URYqbJJSGrxfYzjSud2hJFUuUdZ9u8w5zcNpli0OHsLEmlLIs/6/nBDBjrxk
	0ub8O9dtqc6GGdUYVVYmIUtcMReKUpA+93snzSxwmqGIWlRBGWRvHUE2Q0kKCk5/26tdIBSQJX6gV
	3+P3+48Q==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfqZN-00000009aI6-2iJ1;
	Tue, 22 Dec 2026 03:29:45 +0000
Received: from canpmsgout01.his.huawei.com ([113.46.200.216])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfqZJ-00000009aGz-3y4S
	for linux-arm-kernel@lists.infradead.org;
	Tue, 22 Dec 2026 03:29:44 +0000
dkim-signature: v=1; a=rsa-sha256; d=huawei.com; s=dkim;
	c=relaxed/relaxed; q=dns/txt;
	h=From;
	bh=w2po6+SwtBJrXxzwWKBqTXbZnvZffmEf4FyBUUJlnAY=;
	b=ArEsTcOgBWkh9mSwR4X18DFXxphaSBvcfH7upaOqqNHJBxLS8lYpUJbeO5VOltAGW86OVpDFK
	PwTajYYhVQv/EmA5BF9KCeJb7eXoRzWUBPzk0+vX1SOEpEoAEN7NLBikbG5fnCSAOu6cxMU0JXf
	nN7tC5lJbkpRkwyv98JeDRY=
Received: from mail.maildlp.com (unknown [172.19.162.197])
	by canpmsgout01.his.huawei.com (SkyGuard) with ESMTPS id 4jtgZ13DNZz1T4Fx;
	Tue, 22 Dec 2026 11:28:09 +0800 (CST)
Received: from kwepemk200008.china.huawei.com (unknown [7.202.194.74])
	by mail.maildlp.com (Postfix) with ESMTPS id 839854057D;
	Tue, 22 Dec 2026 11:29:37 +0800 (CST)
Received: from huawei.com (10.90.53.73) by kwepemk200008.china.huawei.com
 (7.202.194.74) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Tue, 22 Dec
 2026 11:29:36 +0800
From: Jinjie Ruan <ruanjinjie@huawei.com>
To: <babu.moger@amd.com>, <catalin.marinas@arm.com>, <will@kernel.org>,
	<mark.rutland@arm.com>, <james.morse@arm.com>, <ben.horgan@arm.com>,
	<reinette.chatre@intel.com>, <fenghuay@nvidia.com>, <jic23@kernel.org>,
	<tan.shaopeng@jp.fujitsu.com>, <gshan@redhat.com>,
	<linux-arm-kernel@lists.infradead.org>
CC: <Dave.Martin@arm.com>, <arnd@arndb.de>, <ashish.kalra@amd.com>,
	<binbin.wu@linux.intel.com>, <bp@alien8.de>, <corbet@lwn.net>,
	<dapeng1.mi@linux.intel.com>, <darwi@linutronix.de>,
	<dave.hansen@linux.intel.com>, <elver@google.com>, <enelsonmoore@gmail.com>,
	<eranian@google.com>, <ewanhai-oc@zhaoxin.com>, <fustini@kernel.org>,
	<hpa@zytor.com>, <kim.phillips@amd.com>, <kmehltretter@gmail.com>,
	<linux-doc@vger.kernel.org>, <linux-kernel@vger.kernel.org>,
	<luiz.capitulino@linux.dev>, <mingo@redhat.com>, <nikunj@amd.com>,
	<peternewman@google.com>, <peterz@infradead.org>,
	<prathyushi.nangia@amd.com>, <prsampat@amd.com>, <rdunlap@infradead.org>,
	<ricardo.neri-calderon@linux.intel.com>, <rppt@kernel.org>,
	<seanjc@google.com>, <skhan@linuxfoundation.org>, <superm1@kernel.org>,
	<tglx@kernel.org>, <thomas.lendacky@amd.com>, <tony.luck@intel.com>,
	<x86@kernel.org>, <ruanjinjie@huawei.com>
Subject: [PATCH 0/2] arm_mpam: Implement the resctrl kernel mode via MPAM1_EL1
Date: Tue, 22 Dec 2026 11:29:39 +0800
Message-ID: <20261222032941.1852316-1-ruanjinjie@huawei.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <cover.1797449633.git.babu.moger@amd.com>
References: <cover.1797449633.git.babu.moger@amd.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: kwepems200001.china.huawei.com (7.221.188.67) To
 kwepemk200008.china.huawei.com (7.202.194.74)
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261221_192942_462680_B8B90415 
X-CRM114-Status: UNSURE (   6.19  )
X-CRM114-Notice: Please train this message.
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
X-Spam-Status: No, score=-15.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

While ago, a customer reported [1], in an offline/online co-located setup,
MPAM gives the offline group a smaller MBW share, a softirq serving an
online service runs with the PARTID of the throttled offline task it
interrupted and is throttled with it, which seems a priority inversion.

This patchset first extract the CDP CLOSID to PARTID mapping helper
for reuse, then implement the resctrl kernel mode via MPAM1_EL1 based
on below Babu's AMD PLZA patch set:
	https://lore.kernel.org/all/cover.1797449633.git.babu.moger@amd.com/

Tested on Kunpeng HIP12 and QEMU [2].

[1]: https://lore.kernel.org/all/145b3c09-ff33-4fd7-935a-fa4f4c3c07b2@huawei.com/
[2]: https://lore.kernel.org/all/20261216072917.1129052-1-ruanjinjie@huawei.com/

Jinjie Ruan (2):
  arm_mpam: resctrl: Extract the CDP CLOSID to PARTID mapping
  arm_mpam: Implement the resctrl kernel mode via MPAM1_EL1

 arch/arm64/include/asm/mpam.h  |  42 +++++++++++++-
 arch/arm64/kernel/mpam.c       |   4 +-
 drivers/resctrl/mpam_resctrl.c | 102 ++++++++++++++++++++++++---------
 3 files changed, 119 insertions(+), 29 deletions(-)

-- 
2.34.1


