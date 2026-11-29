Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7CA01606A31C
	for <linux-arm-kernel@archiver.kernel.org>; Sun, 29 Nov 2026 03:14:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=cxt/gGmA;
	dkim=pass (1024-bit key) header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=xrolf3Ze
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=LFBuq8wWh6PSyGDsDeL0z3l9qn7rC7MR3DV84wzwK2Y=; b=cxt/gGmAXn8yhM
	5aai3dfSnkVEmTjzopN2jtfHuK3oEg7YMbjCBVI/r/lcD8zhdLdoMD6iT/LIWhHe8P/r86qZqER11
	s2PabFDazcVdRhpTdhwmuvwkpNNkJ1rMk8H5I/wZHzYUQISyoPByIkDq8cnrMyx5SYFARAJ5S9K/B
	Ez3m1P6ulA1amPQjXB8++DevMsnIDF7fjQYmrOluyTyrW6tsr4jjced/fdGIgrkcULpHD0NJH9UPk
	3DLCEKZY0qxzENB7ybhqM5vD0q6j+IxgLCfa9MQajE+YluqJ2VM7u2qULf97SXyAhTXkzbSvw0R7g
	+FDg4tJg7pB2Uj8mmAHg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXVMl-00000001WS3-2CRM;
	Sun, 29 Nov 2026 03:14:15 +0000
Received: from out30-113.freemail.mail.aliyun.com ([115.124.30.113])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXVMi-00000001WRh-1caX
	for linux-arm-kernel@lists.infradead.org;
	Sun, 29 Nov 2026 03:14:14 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux.alibaba.com; s=default;
	t=1795922047; h=From:To:Subject:Date:Message-ID:MIME-Version;
	bh=LFBuq8wWh6PSyGDsDeL0z3l9qn7rC7MR3DV84wzwK2Y=;
	b=xrolf3Zem4aHbChPyhY0IbdV5Yh/88PutS6uKC4dyQ1F1dBG+gOdGpk5PVEboOv6i8+ov/Nvu+IfP/RINDkPmQX3tC3TgPibO0KC44QLRDmBI84X0Ivu8RP/O/owXKfpenHQlS83zeGHVUFBl/pxUhDJcSlj4JyHAG7PclnU7pc=
X-Alimail-AntiSpam: AC=PASS;BC=-1|-1;BR=01201311R201e4;CH=green;DM=||false|;DS=||;FP=0|-1|-1|-1|0|-1|-1|-1;HT=maildocker-contentspam033037033178;MF=jiangtianfeng@linux.alibaba.com;NM=1;PH=DS;RN=10;SR=0;TI=SMTPD_---0XFbeOwb_1795922038;
Received: from h68d07384.sqa.eu95.tbsite.net(mailfrom:jiangtianfeng@linux.alibaba.com fp:SMTPD_---0XFbeOwb_1795922038 cluster:ay36)
          by smtp.aliyun-inc.com;
          Sun, 29 Nov 2026 11:14:05 +0800
From: Jiangtian Feng <jiangtianfeng@linux.alibaba.com>
To: Saurav Sachidanand <sauravsc@amazon.com>,
	Will Deacon <will@kernel.org>
Cc: Mark Rutland <mark.rutland@arm.com>,
	Besar Wicaksono <bwicaksono@nvidia.com>,
	Ilkka Koskinen <ilkka@os.amperecomputing.com>,
	Andi Shyti <andi.shyti@kernel.org>,
	linux-arm-kernel@lists.infradead.org,
	linux-perf-users@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Jiangtian Feng <jiangtianfeng@linux.alibaba.com>
Subject: Re: [PATCH 1/4] perf: nvidia_t410_cmem_latency: fix cpuhp state leak on init failure
Date: Sun, 29 Nov 2026 11:13:54 +0800
Message-ID: <20261129031358.2844305-1-jiangtianfeng@linux.alibaba.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <ah2gKxlr8mBSSg9f@willie-the-truck>
References: <ah2gKxlr8mBSSg9f@willie-the-truck>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261128_191412_932033_4D0CCEB2 
X-CRM114-Status: UNSURE (   8.89  )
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
X-Spam-Status: No, score=-16.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,UNPARSEABLE_RELAY,USER_AGENT_GIT,USER_IN_DEF_DKIM_WL
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Saurav,

On Mon, 1 Jun 2026, Will Deacon wrote:
> Do you plan to respin this series, taking into account the comments from
> Besar and Sashiko? If you do, please include a cover letter next time as
> well.

Do you still plan to respin this series?

The init-cleanup changes in patches 1/4 and 3/4 still apply to current
mainline and already have Besar's Reviewed-by. Based on Besar's replies,
patches 2/4 and 4/4 could be dropped from a reduced respin because the
additional event update in the stop callback is redundant.

I found this series after posting equivalent init-cleanup changes and
have pointed those duplicate threads back here. If you are not currently
working on a respin, I can help prepare a reduced series with a cover
letter while preserving your authorship and the existing Reviewed-by
tags. Please let us know how you would prefer to proceed.

Best regards,
Jiangtian

