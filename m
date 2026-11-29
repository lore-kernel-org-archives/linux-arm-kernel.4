Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 604AB606A323
	for <linux-arm-kernel@archiver.kernel.org>; Sun, 29 Nov 2026 01:52:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=pmUKfGjr;
	dkim=pass (1024-bit key) header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=RZSx7KwF
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=hCn0ZPjt95IG9upxWXIupZVsP6iKtcLhxAEwmfF79S4=; b=pmUKfGjrQ8z3mv
	pFCmo22T6oP/1Vc3VdSwyA3qruH94Tn01abLGMB52kGeZ/jzvtfydKbot7VOnWDT2eu3VVsEkyLSj
	h1TLdYeP1ydb80sElaP1HeMwIPg6OzevjsQK0LNzqYVUus6APNgVmi20t4JFAEwynSa0KZ+0xdE2e
	fznNszxsgEmiOhmB8KKo0MV7yid2yic+IzbGgCNq/sj4iAoRf5RFgpLyX8PdEqriMbw/7tjsOIALR
	Edvxy/wX+BhqOo7u2Xfhpm7gv9XnJHDeIA2m3xjX1U5iBaYv48/9S04OQEc+9pfLKxffED19Dyfkg
	zh3O/ZnZQeGzG3V5sOmw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXU5Y-00000001TPr-1p6I;
	Sun, 29 Nov 2026 01:52:24 +0000
Received: from out30-119.freemail.mail.aliyun.com ([115.124.30.119])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXU55-00000001T2D-0ir4
	for linux-arm-kernel@lists.infradead.org;
	Sun, 29 Nov 2026 01:51:58 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux.alibaba.com; s=default;
	t=1795917111; h=From:To:Subject:Date:Message-ID:MIME-Version;
	bh=hCn0ZPjt95IG9upxWXIupZVsP6iKtcLhxAEwmfF79S4=;
	b=RZSx7KwFV+0ZZ2fzzu7oz3TxEwsArfXn3YNT0phxCTWJtaWJiHHamemOAr1R4QTh/uIcaUl6v1XhRBLSu9o6ffnBNE77dbvMn3yJ+IFo2wp9K1fsvAAeyir1gWgpx5fpSyhJ7vC+IVHQwNvVVVQiohiD6izmT+3EeiUBCWuG1aE=
X-Alimail-AntiSpam: AC=PASS;BC=-1|-1;BR=01201311R121e4;CH=green;DM=||false|;DS=||;FP=0|-1|-1|-1|0|-1|-1|-1;HT=maildocker-contentspam033037009110;MF=jiangtianfeng@linux.alibaba.com;NM=1;PH=DS;RN=9;SR=0;TI=SMTPD_---0XFbT1h8_1795917101;
Received: from h68d07384.sqa.eu95.tbsite.net(mailfrom:jiangtianfeng@linux.alibaba.com fp:SMTPD_---0XFbT1h8_1795917101 cluster:ay36)
          by smtp.aliyun-inc.com;
          Sun, 29 Nov 2026 09:51:50 +0800
From: Jiangtian Feng <jiangtianfeng@linux.alibaba.com>
To: Will Deacon <will@kernel.org>,
	Mark Rutland <mark.rutland@arm.com>,
	Besar Wicaksono <bwicaksono@nvidia.com>
Cc: Saurav Sachidanand <sauravsc@amazon.com>,
	Ilkka Koskinen <ilkka@os.amperecomputing.com>,
	linux-arm-kernel@lists.infradead.org,
	linux-perf-users@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Jiangtian Feng <jiangtianfeng@linux.alibaba.com>
Subject: Re: [PATCH] perf: tegra410: Fix CMEM PMU init error cleanup
Date: Sun, 29 Nov 2026 09:51:36 +0800
Message-ID: <20261129015141.2779824-1-jiangtianfeng@linux.alibaba.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261128132334.2245174-1-jiangtianfeng@linux.alibaba.com>
References: <20261128132334.2245174-1-jiangtianfeng@linux.alibaba.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261128_175155_400388_E1397DFC 
X-CRM114-Status: UNSURE (   4.77  )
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

Hi,

After posting, I found Saurav's earlier series:
https://lore.kernel.org/all/20260514010629.76558-1-sauravsc@amazon.com/T/

Patch 1/4 has the same CMEM init cleanup and already has Besar's
Reviewed-by. Will requested a respin with a cover letter on 2026-06-01:
https://lore.kernel.org/all/ah2gKxlr8mBSSg9f@willie-the-truck/

I missed that discussion before posting. This patch duplicates the
earlier work. Please use the original thread for further review; I will
coordinate any follow-up there rather than send a competing revision.

Best regards,
Jiangtian

