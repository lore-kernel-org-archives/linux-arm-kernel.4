Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BADB6606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Wed, 23 Dec 2026 07:55:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Bpw5fS/x;
	dkim=pass (1024-bit key, unprotected) header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=DtS4N6AD
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=PgEwMAHM41RHPAyOdJ/9+2VAWtalFm/CtBC4KadM2BM=; b=Bpw5fS/xPNhcDhEuctKOuQ42cd
	9//iXxXUaGQ2IJC55nfKouUNit8bNAr39CUXuZljP5BdzFaNa4umOK+b7lYp0ZW79AFv34pKwmQYS
	IqFp0L6vKFbaWEsAXsn8c6csmYNVI29pehKfBRmELrxHW8rpWDS79S8OiyG5JfcfrYz4ki4Q3/SkI
	mYAY6guHYeodQebZwqZ05BPFJzU5gnJaaUqtTzP0H6qSCNY/1Rak94KTNBhXUqpSPvrInMfvL22F2
	dwB8kofQr9lfFRctmyNZxohb13Dk4GIp5q0CPA5pzYI6mPnA2uucDUsaeZJ82yBsocZ3gMv7pEtEX
	/ypO2ypA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgHCL-0000000CksK-0Z05;
	Wed, 23 Dec 2026 07:55:45 +0000
Received: from out30-110.freemail.mail.aliyun.com ([115.124.30.110])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgHCH-0000000Ckrr-1O15
	for linux-arm-kernel@lists.infradead.org;
	Wed, 23 Dec 2026 07:55:44 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux.alibaba.com; s=default;
	t=1798012539; h=From:To:Subject:Date:Message-ID:MIME-Version;
	bh=PgEwMAHM41RHPAyOdJ/9+2VAWtalFm/CtBC4KadM2BM=;
	b=DtS4N6ADVxuLOhdUBrTIqtMPuq+ldU6a58geej1YrBJZ3zALWUfkdBU+QYxDPBXT9Nu6Z3g33GaOVZhY0ha9CIU0aEzKPFFAdd4Kc1kecdbxv5Dqwmw34n6q5FK47BVAHbPmbASyE2+NrcItgMdpU4PPFFTwCduWNSAZ+on1Q6M=
X-Alimail-AntiSpam: AC=PASS;BC=-1|-1;BR=01201311R451e4;CH=green;DM=||false|;DS=||;FP=0|-1|-1|-1|0|-1|-1|-1;HT=maildocker-contentspam033037038125;MF=jiangtianfeng@linux.alibaba.com;NM=1;PH=DS;RN=4;SR=0;TI=SMTPD_---0XIEc4j3_1798012527;
Received: from h68d07384.sqa.eu95.tbsite.net(mailfrom:jiangtianfeng@linux.alibaba.com fp:SMTPD_---0XIEc4j3_1798012527 cluster:ay36)
          by smtp.aliyun-inc.com;
          Wed, 23 Dec 2026 15:55:38 +0800
From: Jiangtian Feng <jiangtianfeng@linux.alibaba.com>
To: sudeep.holla@kernel.org
Cc: lpieralisi@kernel.org,
	linux-arm-kernel@lists.infradead.org,
	Jiangtian Feng <jiangtianfeng@linux.alibaba.com>
Subject: [PATCH] firmware: arm_ffa: Consume the final notification ID
Date: Wed, 23 Dec 2026 15:55:25 +0800
Message-ID: <20261223075525.1070919-1-jiangtianfeng@linux.alibaba.com>
X-Mailer: git-send-email 2.47.3
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261222_235542_174031_D3F4507D 
X-CRM114-Status: UNSURE (   9.72  )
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
X-Spam-Status: No, score=-27.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,UNPARSEABLE_RELAY,
	USER_AGENT_GIT,USER_IN_DEF_DKIM_WL autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

ids_processed is a post-incremented index and therefore names the
next valid ID before each read. The max_ids - 1 guards reject that
index when only one ID remains, dropping the final host callback from
a full NOTIFICATION_INFO_GET response.

Use max_ids as the exclusive bound in both the partition-ID and
vCPU-ID paths. This consumes index max_ids - 1 and stops before
index max_ids.

Fixes: f1ed48ef97e2 ("firmware: arm_ffa: Fix ffa_notification_info_get() IDs handling")
Qoder, an AI coding assistant, helped identify and validate the issue.
Direct production tests cover full SMC32/64 global and per-vCPU
responses. Real firmware notifications were not tested.

Signed-off-by: Jiangtian Feng <jiangtianfeng@linux.alibaba.com>
---
 drivers/firmware/arm/ffa/driver.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/drivers/firmware/arm/ffa/driver.c b/drivers/firmware/arm/ffa/driver.c
index cae45ca2e800..5b20f266977e 100644
--- a/drivers/firmware/arm/ffa/driver.c
+++ b/drivers/firmware/arm/ffa/driver.c
@@ -1067,7 +1067,7 @@ static void ffa_notification_info_get(void)
 			int u16_idx;
 			u16 vcpu_id, part_id, *packed_id_list = (u16 *)&ret.a3;
 
-			if (ids_processed >= max_ids - 1)
+			if (ids_processed >= max_ids)
 				break;
 
 			u16_idx = list_idx_to_u16_idx(ids_processed,
@@ -1082,7 +1082,7 @@ static void ffa_notification_info_get(void)
 
 			/* Per vCPU Notification */
 			for (idx = 1; idx < ids_count[list]; idx++) {
-				if (ids_processed >= max_ids - 1)
+				if (ids_processed >= max_ids)
 					break;
 
 				u16_idx = list_idx_to_u16_idx(ids_processed,

base-commit: 204d9a62039b78714199e4e77b03d07618af1f3e
-- 
2.47.3


