Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 447C5606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Wed, 23 Dec 2026 06:04:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Y6ejDNMx;
	dkim=pass (1024-bit key, unprotected) header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=sgxLPNDB
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=NQuEJL3wqCJWps2DFx3BYfh9Z5lxq7oIQ3ysXetvbyA=; b=Y6ejDNMxr+1TDSwKQXnt/1GY8x
	7QBMcGH9aNSsiazie5Z0XZpAMTh+pJnR249EKdlZKq5tp//25/U66nHZoI6GyRmbgb8q9fE9rfWlU
	x3pCsMzfQWNQ+jmlrJdDOuxeqqmNTLIrmDFiWiDS9nLOuC8Ljg+dnYuBb07upWrlWTWSmeI9ZDrBV
	lxSTkp/hC4RJ4Rw08TVyGBAy2td/hWW8luijmMpHC+yuUMy/ekRw9iVNM2wydp8NiyYIPcttZpoxT
	lIBRuKXdXdIARQ6ucZvWCfXGD+RwErIEBsB11K0du1zvmQOFmia6zf+3T1hYTt/v2gokFqRNxJnom
	PO1HSgAw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgFSD-0000000CWkm-3Lum;
	Wed, 23 Dec 2026 06:04:01 +0000
Received: from out30-119.freemail.mail.aliyun.com ([115.124.30.119])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgFS9-0000000CWjV-0oh0
	for linux-arm-kernel@lists.infradead.org;
	Wed, 23 Dec 2026 06:04:00 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux.alibaba.com; s=default;
	t=1798005831; h=From:To:Subject:Date:Message-ID:MIME-Version;
	bh=NQuEJL3wqCJWps2DFx3BYfh9Z5lxq7oIQ3ysXetvbyA=;
	b=sgxLPNDBXsp1A0t4N/WhjBofs0qzVh2gDux/4V4f8F0LHBY+gL56d2wMFsgD28Fa6uSLUAZqzPxI23Hw/Qj49uF0yHAjpuhic+pcyq5AbfWFm1zPRwwQr5bynQIMRtaHUfnW9YLbosal5OLMjic9enXFbnKHAyFWjJWH4drJIMQ=
X-Alimail-AntiSpam: AC=PASS;BC=-1|-1;BR=01201311R141e4;CH=green;DM=||false|;DS=||;FP=0|-1|-1|-1|0|-1|-1|-1;HT=maildocker-contentspam033037045043;MF=jiangtianfeng@linux.alibaba.com;NM=1;PH=DS;RN=5;SR=0;TI=SMTPD_---0XIDVaLQ_1798005808;
Received: from h68d07384.sqa.eu95.tbsite.net(mailfrom:jiangtianfeng@linux.alibaba.com fp:SMTPD_---0XIDVaLQ_1798005808 cluster:ay36)
          by smtp.aliyun-inc.com;
          Wed, 23 Dec 2026 14:03:50 +0800
From: Jiangtian Feng <jiangtianfeng@linux.alibaba.com>
To: sudeep.holla@kernel.org
Cc: bertrand.marquis@arm.com,
	viresh.kumar@linaro.org,
	linux-arm-kernel@lists.infradead.org,
	Jiangtian Feng <jiangtianfeng@linux.alibaba.com>
Subject: [PATCH] firmware: arm_ffa: Clear indirect message reserved field
Date: Wed, 23 Dec 2026 14:03:26 +0800
Message-ID: <20261223060326.543966-1-jiangtianfeng@linux.alibaba.com>
X-Mailer: git-send-email 2.47.3
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261222_220359_394429_CF1E931B 
X-CRM114-Status: UNSURE (   7.25  )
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

ffa_msg_send2() initializes res0 but leaves res1 with previous TX
buffer contents. The reserved field is then sent to firmware, violating
the reserved-field ABI and exposing stale data.

Set res1 to zero along with res0.

Fixes: 4c46a471be12 ("firmware: arm_ffa: Fix the missing entry in struct ffa_indirect_msg_hdr")
Qoder, an AI coding assistant, helped identify and validate the issue.
A synthetic production-function test observed res1=0xa5a5a5a5 before
this fix and zero afterwards. Real FF-A firmware was not tested.

Signed-off-by: Jiangtian Feng <jiangtianfeng@linux.alibaba.com>
---
 drivers/firmware/arm/ffa/driver.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/firmware/arm/ffa/driver.c b/drivers/firmware/arm/ffa/driver.c
index cae45ca2e800..b71ac2818fbb 100644
--- a/drivers/firmware/arm/ffa/driver.c
+++ b/drivers/firmware/arm/ffa/driver.c
@@ -527,6 +527,7 @@ static int ffa_msg_send2(struct ffa_device *dev, u16 src_id, void *buf, size_t s
 	msg = drv_info->tx_buffer;
 	msg->flags = 0;
 	msg->res0 = 0;
+	msg->res1 = 0;
 	msg->offset = sizeof(*msg);
 	msg->send_recv_id = src_dst_ids;
 	msg->size = sz;

base-commit: 204d9a62039b78714199e4e77b03d07618af1f3e
-- 
2.47.3


