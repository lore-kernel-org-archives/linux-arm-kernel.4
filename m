Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AC679606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Fri, 11 Dec 2026 03:44:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=x3bd2hTn;
	dkim=pass (1024-bit key) header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=ZA7hE46I
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:
	To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=qbY4sge/baPOAQZQ9pkifZ282BrN8Ipfhncwnve8/bY=; b=x3bd2hTnkr96A3
	qdvxKka0KIcv6bv5tQK98Hv72RJHQ7tGUISLLJSm8UwkkFugb2dkavxT5/x7vn4koWrMBCy/JkWVq
	yO/xvNFiagBp5I9BgNKcwUDYdTQJ+paAszrNzZCK+CxoSMprVr6AxvTDtolEudAjSKpkB9gDJKHBt
	JdlegU31mDqgkUMdYrIzzpqDHBSBI83xF7SDCAwX+gQ8/8kOtH4Pe8YS8ZmZLuPvVeh/9RjH/jWQ/
	kyY9pVaeUR4H9OEPqxpqcFQGBXUN22lAgOjx2iaDuyP4nZxmxg5IKTMy+yzKeAGwac5nrPtPBSgZg
	t4e4WMqdQIWMy+XrWFPg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbrY9-0000000HCxu-2ht7;
	Fri, 11 Dec 2026 03:44:01 +0000
Received: from out30-99.freemail.mail.aliyun.com ([115.124.30.99])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbrY6-0000000HCxU-23Ue
	for linux-arm-kernel@lists.infradead.org;
	Fri, 11 Dec 2026 03:44:00 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux.alibaba.com; s=default;
	t=1796960633; h=From:To:Subject:Date:Message-ID:MIME-Version:Content-Type;
	bh=qbY4sge/baPOAQZQ9pkifZ282BrN8Ipfhncwnve8/bY=;
	b=ZA7hE46IIj0I5O3lD587+keo06uz5JiakhkagG3Kv9sVX+Cn2nLfc1RBKMc1JQTOxcNoLKA6ug62gNc8g5JY1YnnI6m/u01TRZYagFhdrdDT4j53E3tJu9h3KiBYsPuuNpYclyBKiWSFHrRYmytUe0038PaBiHNze86c5sjpDWE=
X-Alimail-AntiSpam: AC=PASS;BC=-1|-1;BR=01201311R591e4;CH=green;DM=||false|;DS=||;FP=0|-1|-1|-1|0|-1|-1|-1;HT=maildocker-contentspam033071064103;MF=jiangtianfeng@linux.alibaba.com;NM=1;PH=DS;RN=19;SR=0;TI=SMTPD_---0XGyHaV._1796960624;
Received: from h68d07384.sqa.eu95.tbsite.net(mailfrom:jiangtianfeng@linux.alibaba.com fp:SMTPD_---0XGyHaV._1796960624 cluster:ay36)
          by smtp.aliyun-inc.com;
          Fri, 11 Dec 2026 11:43:52 +0800
From: Jiangtian Feng <jiangtianfeng@linux.alibaba.com>
To: Fenghua Yu <fenghuay@nvidia.com>
Cc: Reinette Chatre <reinette.chatre@intel.com>,
	Tony Luck <tony.luck@intel.com>,
	Ben Horgan <ben.horgan@arm.com>,
	James Morse <james.morse@arm.com>,
	Will Deacon <will@kernel.org>,
	Dave Martin <Dave.Martin@arm.com>,
	Catalin Marinas <catalin.marinas@arm.com>,
	Shaopeng Tan <tan.shaopeng@fujitsu.com>,
	Chen Yu <yu.c.chen@intel.com>,
	Babu Moger <babu.moger@amd.com>,
	Drew Fustini <fustini@kernel.org>,
	Vikram Sethi <vsethi@nvidia.com>,
	Shanker Donthineni <sdonthineni@nvidia.com>,
	Newton Liu <newtonl@nvidia.com>,
	Richard Cheng <icheng@nvidia.com>,
	linux-kernel@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	Jiangtian Feng <jiangtianfeng@linux.alibaba.com>
Subject: Re: [PATCH RFC v3 00/15] arm,fs/resctrl: ARM MPAM memory-level MSC and CPU-less NUMA nodes
Date: Fri, 11 Dec 2026 11:43:41 +0800
Message-ID: <20261211034341.2354907-1-jiangtianfeng@linux.alibaba.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261109212427.1409204-1-fenghuay@nvidia.com>
References: <20261109212427.1409204-1-fenghuay@nvidia.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261210_194358_864391_4CC840A3 
X-CRM114-Status: GOOD (  10.95  )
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
X-Spam-Status: No, score=-17.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,UNPARSEABLE_RELAY,USER_AGENT_GIT,USER_IN_DEF_DKIM_WL
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, Nov 09, 2026 at 01:24:12PM -0800, Fenghua Yu wrote:
> On some ARM MPAM systems the MBA control and MBWU counters are backed by
> a memory-level MSC rather than the L3 cache MSC.  A memory-level MSC is
> represented as a NUMA node, and that node commonly has no CPUs of its own
> (a memory-only node that still participates in bandwidth control).

We have observed this topology on an NVIDIA Vera system. The L3 class
provides CSU occupancy, while a level=255 MEMORY class provides MBW_MAX
and nine MBWU counters. It has four components: two have local CPUs, and
two belong to memory-only NUMA nodes and have empty CPU affinities. The
combined class affinity covers all CPUs.

With current mainline, simply skipping empty affinities in
topology_matches_l3() is insufficient. traffic_matches_l3() also rejects
systems with multiple NUMA nodes, and first-match domain creation does not
represent overlapping borrowed affinities correctly. We therefore do not
plan to use a local continue-only patch.

Is cpu_less.rfc.v3 still your current version, or do you have a newer
branch or a planned respin? Is Reinette's controls_rfc_v2.4 still the
intended base?

For a fixed-boot experiment, do you recommend that base plus patches 1-8
and 10, with patches 9 and 11 additionally required once hotplug is
included?

Is MB_NODE/mon_NODE the intended ABI for all such memory-level MSCs,
rather than preserving legacy MB/mon_L3 interfaces?

We can help with fixed-boot validation of the resulting topology on this
system. We have not yet tested the RFC and are not claiming hotplug or
production coverage.

Thanks,
Jiangtian

