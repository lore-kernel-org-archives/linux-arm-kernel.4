Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 38699606A32C
	for <linux-arm-kernel@archiver.kernel.org>; Thu,  3 Dec 2026 01:38:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=oG6vp23O;
	dkim=pass (1024-bit key) header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=b7UNkhpI
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Cc:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Content-Transfer-Encoding:MIME-Version:References:In-Reply-To:Message-ID:Date
	:Subject:To:From:Reply-To:Content-Type:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=drWYXtLdTJAcoVJkK7ahtuOAtr8kfKDXTLIBFcw849A=; b=oG6vp23ObjgU9VpHrldbkL35qC
	6U+h0nf/UzaaaylR33PKxmXS0FtzZFgr4ehT4TvXwkPdh5dSoZr+3fW6iiG81wfsFS54CkPDLHmyN
	MJkm5QF7TE929AkoIgwqvGHSheMYIL77+dVG+Y7Tly2CVPcwXi7aBcFgaU0X9J+kJgXX1YeZLk6J+
	3sd+XvfxgiXmZqwZhzC3DmqY7jI7CdAcsg+fbX8z6+1gsLF5xD5F5JBaEJVVpWM4cl74sHOsqWyiu
	nbqpKv1Q5/2yDzRVFe2cXpIK+iT5T0Wsyxa6ZTllg6GuAevIhlL6+8Osf9FYN9op7/YVJOj+PQL/N
	+WCbELfg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYvmR-0000000D8up-30qj;
	Thu, 03 Dec 2026 01:38:39 +0000
Received: from out30-111.freemail.mail.aliyun.com ([115.124.30.111])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYvmO-0000000D8ti-1lpY
	for linux-arm-kernel@lists.infradead.org;
	Thu, 03 Dec 2026 01:38:38 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux.alibaba.com; s=default;
	t=1796261909; h=From:To:Subject:Date:Message-ID:MIME-Version;
	bh=drWYXtLdTJAcoVJkK7ahtuOAtr8kfKDXTLIBFcw849A=;
	b=b7UNkhpIPxDvRH0OYbGIRibAUQzLAIP4DcFwmeIBMdasllkaVBRKEsCPtezZwCK2luM3OY7hmgYKPunuCzEJceUKhbDSF5sF77HrTxqrMfLwKfqQ+6/izCcTBpxlESiVwGUqDnw846jAEWdT5JOdJeFMWPXisf8L9ZCM1bUOzPE=
X-Alimail-AntiSpam: AC=PASS;BC=-1|-1;BR=01201311R291e4;CH=green;DM=||false|;DS=||;FP=0|-1|-1|-1|0|-1|-1|-1;HT=maildocker-contentspam011083073210;MF=jiangtianfeng@linux.alibaba.com;NM=1;PH=DS;RN=10;SR=0;TI=SMTPD_---0XGCLw9z_1796261899;
Received: from h68d07384.sqa.eu95.tbsite.net(mailfrom:jiangtianfeng@linux.alibaba.com fp:SMTPD_---0XGCLw9z_1796261899 cluster:ay36)
          by smtp.aliyun-inc.com;
          Thu, 03 Dec 2026 09:38:28 +0800
From: Jiangtian Feng <jiangtianfeng@linux.alibaba.com>
To: andre.przywara@arm.com
Subject: [PATCH 0/4] firmware: smccc: lfa: Fix deterministic v5 issues
Date: Thu,  3 Dec 2026 09:38:13 +0800
Message-ID: <20261203013817.1215179-1-jiangtianfeng@linux.alibaba.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261102165421.3651202-1-andre.przywara@arm.com>
References: <20261102165421.3651202-1-andre.przywara@arm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261202_173837_004304_84C99B63 
X-CRM114-Status: UNSURE (   6.07  )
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
Cc: mark.rutland@arm.com, salman.nabi@arm.com, lpieralisi@kernel.org, linux-kernel@vger.kernel.org, Jiangtian Feng <jiangtianfeng@linux.alibaba.com>, sudeep.holla@kernel.org, nirmoyd@nvidia.com, linux-arm-kernel@lists.infradead.org
Sender: "linux-arm-kernel" <linux-arm-kernel-bounces@lists.infradead.org>
X-Spam-Status: No, score=-21.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,UNPARSEABLE_RELAY,USER_AGENT_GIT,
	USER_IN_DEF_DKIM_WL autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Andre,

This small series addresses four deterministic issues in the public v5
LFA series. The first three correspond to review comments from
Vedashree and Nirmoy; the DT IRQ lifetime issue was found during a
follow-up review of the rollback path.

Please consider folding these into the next LFA revision if useful.

The changes are limited to PRIME completion handling, nested CPU
hotplug locking, probe/notification rollback, and DT IRQ mapping
lifetime. Larger inventory transaction, lifetime and BUSY handling
questions are intentionally left out.

Only build and static validation have been completed. Real EL3
firmware, notification and activation testing has not been run.

Thanks,
Jiangtian

Jiangtian Feng (4):
  firmware: smccc: lfa: Stop PRIME retry after completion
  firmware: smccc: lfa: Drop nested CPU hotplug read lock
  firmware: smccc: lfa: Fix probe and notification rollback
  firmware: smccc: lfa: Close DT IRQ mapping lifetime

 drivers/firmware/smccc/lfa_fw.c | 64 ++++++++++++++++++++++-----------
 1 file changed, 43 insertions(+), 21 deletions(-)

-- 
2.47.3


