Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5C9A5606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 21 Dec 2026 01:55:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=GQobvcCL;
	dkim=pass (1024-bit key) header.d=hj-micro.com header.i=@hj-micro.com header.a=rsa-sha256 header.s=default header.b=EUFvZpSy
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:
	To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=dR9XHVoiwvp9S+pd5h0wM44L5pdYR8MQNw46K8z1Qwc=; b=GQobvcCL/AUs0H
	t+Cp9mKbsCfn5rVUPLveHB3xLHbfC47URNqOtk7IawqU0jn7HivIgoS3iCTEO9kTUaWn3TdnC/5nL
	w1iMhQYJ9jyOhE9Sbb2J16pq58nNDv6jBYVUtX6Nah/XZZ+PostjgAMcFON5idSqMPxtNHMOOL9g0
	HHGr/aZngDLehSJUZXE1f8n6QJn/n82RhRFPvDc1SXOcQrebd7qWg0NDLqftvP9cB7X51G4L6r9G8
	fWsolIR40u6/lgIiTpa7+95GYJv76PwlEju03W3bzWUHg43YqVYLYJA0JnB/OP1XOrWIY9hEmAAYt
	pWFF2BcGjcGcJin74zrA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfScQ-000000073Ox-1c9v;
	Mon, 21 Dec 2026 01:55:18 +0000
Received: from mail-m9313.xmail.ntesmail.com ([103.126.93.13])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfScL-000000073OM-45Xv
	for linux-arm-kernel@lists.infradead.org;
	Mon, 21 Dec 2026 01:55:16 +0000
Received: from 1clarkelill.hj-micro.com (unknown [122.224.241.34])
	by smtp.qiye.163.com (Hmail) with ESMTP id 719b4bfca;
	Mon, 21 Dec 2026 09:55:01 +0800 (GMT+08:00)
From: Hongnan Li <clarke.li@hj-micro.com>
To: Jinjie Ruan <ruanjinjie@huawei.com>,
	James Morse <james.morse@arm.com>,
	Ben Horgan <ben.horgan@arm.com>,
	Andre Przywara <andre.przywara@arm.com>
Cc: Reinette Chatre <reinette.chatre@intel.com>,
	Fenghua Yu <fenghuay@nvidia.com>,
	Srivathsa L Rao <srivathsa.rao@oss.qualcomm.com>,
	Jonathan Cameron <jonathan.cameron@oss.qualcomm.com>,
	Gavin Shan <gshan@redhat.com>,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: Re: [RFC PATCH] arm_mpam: Share error IRQ actions among MSCs
Date: Mon, 21 Dec 2026 09:55:00 +0800
Message-ID: <20261221015500.7289-1-clarke.li@hj-micro.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <00a2eba7-0630-4e4c-8d76-1eeba57dff57@huawei.com>
References: <20261126020029.686144-1-clarke.li@hj-micro.com> <00a2eba7-0630-4e4c-8d76-1eeba57dff57@huawei.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-HM-Tid: 0aa2964f2ec909d6kunm5429f9a2272c11
X-HM-MType: 1
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVkZGEkdVkJLTEsfSBpLH04eS1YVFA
	kWGhdVEwETFhoSFyQUDg9ZV1kYEgtZQVlKSUlVSUlPVUlPSlVIT1lXWRYaDxIVHRRZQVlPS0hVQk
	JJTktVSktLVUpCS0JZBg++
DKIM-Signature: a=rsa-sha256;
	b=EUFvZpSypvM2F7u3OiTCAeiTfBEDdSGDiTAOBit13Hgt1U1qpIW74rjxwKRbsB1TxbX1tLtYjKw+jGEowdO1sNnrH84uEg3ldstfQNkjiBRREwICGtF3rzbRfCC5Q15Wzv6u8KaD8RO4JbkzOzHrJck0nYqkWluaJAxdSwItyUU=; s=default; c=relaxed/relaxed; d=hj-micro.com; v=1;
	bh=dR9XHVoiwvp9S+pd5h0wM44L5pdYR8MQNw46K8z1Qwc=;
	h=date:mime-version:subject:message-id:from;
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261220_175514_600817_528032D7 
X-CRM114-Status: UNSURE (   7.09  )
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
X-Spam-Status: No, score=-10.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Jinjie,

Thanks for the patch.

I applied it to the local kernel master (v7.4-rc7) and tested it on
our arm64 platform, where 128 MMIO cache MSCs share one error
interrupt. Your approach does solve the 64-MSC limit for our MMIO
MSCs: all 128 register on the shared error IRQ and MPAM initializes
successfully, instead of failing with -EBUSY at the 65th MSC. It is
also simpler than grouping all MSCs under one IRQ action as in my RFC.

I saw Ben's comment about MMIO and MPAM-Fb MSCs sharing an interrupt.
Our platform only has MMIO MSCs on these shared error IRQs, so this
works for us; it would be good to confirm whether mixed sharing and
more than 64 MPAM-Fb MSCs are acceptable limitations for now.

Thanks,
Hongnan

