Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 134FA606A323
	for <linux-arm-kernel@archiver.kernel.org>; Sun, 29 Nov 2026 01:52:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=NIqSKNU1;
	dkim=pass (1024-bit key) header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=EUS5u31c
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=ZpCK+KNK2jTuVEofLifI8aXlRjfYO7GhCpzDmn/IApo=; b=NIqSKNU1jcKE7v
	7IczwMJuGxLRRUHplrLXOR66/OG8Jt7nOYH3+l+doKvuY0KzETdFP5Nnys2KoDmHeaa+O10TinN2O
	/xQ1qE6e7UuvvqudoU4Shk+P2hLHa33Txjz8E3QIoPzKv9owqeK2WXQsE0CDs9U2CnB+S7I74zwOR
	gZBdq+XyPdUFo+Zley+1NteXYAM/jCOAgGTQYsSaqE7yj1tiTlr+U/IrOD7oPcCS7dJ0WXSF2/MBA
	OF4MP7rs00WMkNWc/XWeVdmxkqOaj8ope0sOJYW9wOgfZkzWAoseCqkh5lwEB4ZiRQ93N1yn6uL2i
	4P4XZqZLp9WW1o4u3JPQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXU5Z-00000001TR0-0c4j;
	Sun, 29 Nov 2026 01:52:25 +0000
Received: from out30-100.freemail.mail.aliyun.com ([115.124.30.100])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXU5L-00000001TCN-1S03
	for linux-arm-kernel@lists.infradead.org;
	Sun, 29 Nov 2026 01:52:12 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux.alibaba.com; s=default;
	t=1795917129; h=From:To:Subject:Date:Message-ID:MIME-Version;
	bh=ZpCK+KNK2jTuVEofLifI8aXlRjfYO7GhCpzDmn/IApo=;
	b=EUS5u31cFJxUu2isEj97P0dLWVGtXAY10DyOWM75jglvGYlOGNzQk6U9H9qC6ZL5cPdLy4boBgEb0dwh7glJamEl2qb/nkMxzosssJO6vOs7XnAKJvsft3YG4FwA6snCvYah1wN+T/FMA66PJa84aRszwkpkqaTDCyYhPgNoeB0=
X-Alimail-AntiSpam: AC=PASS;BC=-1|-1;BR=01201311R141e4;CH=green;DM=||false|;DS=||;FP=0|-1|-1|-1|0|-1|-1|-1;HT=maildocker-contentspam033037033178;MF=jiangtianfeng@linux.alibaba.com;NM=1;PH=DS;RN=9;SR=0;TI=SMTPD_---0XFbZH6u_1795917120;
Received: from h68d07384.sqa.eu95.tbsite.net(mailfrom:jiangtianfeng@linux.alibaba.com fp:SMTPD_---0XFbZH6u_1795917120 cluster:ay36)
          by smtp.aliyun-inc.com;
          Sun, 29 Nov 2026 09:52:08 +0800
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
Subject: Re: [PATCH] perf: tegra410: Fix C2C PMU init error cleanup
Date: Sun, 29 Nov 2026 09:51:58 +0800
Message-ID: <20261129015159.2780411-1-jiangtianfeng@linux.alibaba.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261128132359.2246185-1-jiangtianfeng@linux.alibaba.com>
References: <20261128132359.2246185-1-jiangtianfeng@linux.alibaba.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261128_175211_542405_D1303988 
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

Patch 3/4 has the same C2C init cleanup and already has Besar's
Reviewed-by. Will requested a respin with a cover letter on 2026-06-01:
https://lore.kernel.org/all/ah2gKxlr8mBSSg9f@willie-the-truck/

I missed that discussion before posting. This patch duplicates the
earlier work. Please use the original thread for further review; I will
coordinate any follow-up there rather than send a competing revision.

Best regards,
Jiangtian

