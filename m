Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C7DDF606A322
	for <linux-arm-kernel@archiver.kernel.org>; Thu,  3 Dec 2026 05:57:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=R069xACR;
	dkim=pass (1024-bit key) header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=bb6ATsFb
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Cc:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Content-Transfer-Encoding:MIME-Version:References:In-Reply-To:Message-ID:Date
	:Subject:To:From:Reply-To:Content-Type:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=g3m2Poem94w3y+OECVAes1FfIiKUZlJaDMwK+cfhWOA=; b=R069xACRKtN8TuHCO9Cad8YYAL
	JSXbVBD6pGA+VYp4hf2mX8SWD0XveS4SQY8RXAcjrB20L/LvSCWURtILzjuMUp6upOOvpX3KROQ+g
	AFsxI0+3WHiKafvs3QX80p3MBsBVh2w2rf/di8MYXuJrS9z0Iem6JQdmDbkrSMjEL9wlWiImoVBOz
	FQOSvS5NrUcKS4kmMSJ4aQRyP3NOFAcU9waVqD79cTwF4W3+paOJUdPq5pn6YWbm/KKXPGcRCgDm9
	vCNxzShIXgLwOtBnxXuum1Cfj6HBkQcFKoiDWHv94mhqxBlKiJgBiGspUdn/E6FI2JZVDZxlHDOaV
	JbaVuRqw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYzoj-0000000Ddgc-2dYA;
	Thu, 03 Dec 2026 05:57:17 +0000
Received: from out30-130.freemail.mail.aliyun.com ([115.124.30.130])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYzob-0000000Ddfs-3bux
	for linux-arm-kernel@lists.infradead.org;
	Thu, 03 Dec 2026 05:57:12 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux.alibaba.com; s=default;
	t=1796277425; h=From:To:Subject:Date:Message-ID:MIME-Version;
	bh=g3m2Poem94w3y+OECVAes1FfIiKUZlJaDMwK+cfhWOA=;
	b=bb6ATsFbg7WtUzRPDwF2D9Dbl2KYK3V2TA6ijejL4ddrHwdbbWwV3G+vgpDfsOxKtiVJEDs5vP/aDjfTeIi/d7jgX9jXqZ39En97jU7MRWjcNZsUfalenFd0GVoh5kH+GAIDF1aJKdnDKjM/+HYoDV1aJ1T4uqvgW41NwUz7bJE=
X-Alimail-AntiSpam: AC=PASS;BC=-1|-1;BR=01201311R641e4;CH=green;DM=||false|;DS=||;FP=0|-1|-1|-1|0|-1|-1|-1;HT=maildocker-contentspam033040069076;MF=jiangtianfeng@linux.alibaba.com;NM=1;PH=DS;RN=10;SR=0;TI=SMTPD_---0XGCzvJu_1796277416;
Received: from h68d07384.sqa.eu95.tbsite.net(mailfrom:jiangtianfeng@linux.alibaba.com fp:SMTPD_---0XGCzvJu_1796277416 cluster:ay36)
          by smtp.aliyun-inc.com;
          Thu, 03 Dec 2026 13:57:04 +0800
From: Jiangtian Feng <jiangtianfeng@linux.alibaba.com>
To: andre.przywara@arm.com
Subject: [PATCH] firmware: smccc: lfa: Cancel PRIME after a partial failure
Date: Thu,  3 Dec 2026 13:56:54 +0800
Message-ID: <20261203055654.2456095-1-jiangtianfeng@linux.alibaba.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261203013817.1215179-2-jiangtianfeng@linux.alibaba.com>
References: <20261203013817.1215179-2-jiangtianfeng@linux.alibaba.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261202_215710_380680_E99E5F2D 
X-CRM114-Status: GOOD (  10.68  )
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
X-Spam-Status: No, score=-26.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,UNPARSEABLE_RELAY,
	USER_AGENT_GIT,USER_IN_DEF_DKIM_WL autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Once PRIME has returned CALL_AGAIN, a later firmware error currently
returns directly and skips the CANCEL used for timeout and interrupt
failures. This can leave a component primed while another transaction
starts.

Track the firmware-requested continuation and route subsequent errors
through the existing cancellation path. Preserve immediate first-call
errors and the existing timeout and interrupt behavior.

Qoder, an AI coding assistant, helped analyze the PRIME transaction
failure path and draft this change and description. The submitter
reviewed the change and is responsible for final validation.

Link: https://lore.kernel.org/all/20261203013817.1215179-2-jiangtianfeng@linux.alibaba.com/
Signed-off-by: Jiangtian Feng <jiangtianfeng@linux.alibaba.com>
---
 drivers/firmware/smccc/lfa_fw.c | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/drivers/firmware/smccc/lfa_fw.c b/drivers/firmware/smccc/lfa_fw.c
index 0ddfe7b98f5d..d876262b93cb 100644
--- a/drivers/firmware/smccc/lfa_fw.c
+++ b/drivers/firmware/smccc/lfa_fw.c
@@ -493,6 +493,7 @@ static int activate_fw_component(struct fw_component *comp)
 static int prime_fw_component(struct fw_component *comp)
 {
 	ktime_t end = ktime_add_ms(ktime_get(), LFA_PRIME_BUDGET_MS);
+	bool prime_pending = false;
 	int ret = 0;
 
 	if (comp->may_reset_cpu) {
@@ -521,12 +522,16 @@ static int prime_fw_component(struct fw_component *comp)
 			pr_err("LFA_PRIME for component %s failed: %s (%ld)\n",
 			       kobject_name(&comp->kobj),
 			       lfa_error_string((s64)regs.a0), regs.a0);
-			return lfa_to_linux_errno((s64)regs.a0);
+			ret = lfa_to_linux_errno((s64)regs.a0);
+			if (!prime_pending)
+				return ret;
+			break;
 		}
 
 		if (!(regs.a1 & LFA_PRIME_CALL_AGAIN))
 			return 0;
 
+		prime_pending = true;
 		if (ktime_before(ktime_get(), end)) {
 			if (msleep_interruptible(LFA_PRIME_DELAY_MS)) {
 				ret = -EINTR;
-- 
2.47.3


