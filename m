Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 35BCF606A322
	for <linux-arm-kernel@archiver.kernel.org>; Thu,  3 Dec 2026 01:38:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Fxur9CEo;
	dkim=pass (1024-bit key) header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=acWpNQR8
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Cc:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Content-Transfer-Encoding:MIME-Version:References:In-Reply-To:Message-ID:Date
	:Subject:To:From:Reply-To:Content-Type:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=Tst8YKkUhkM0og91+QK/5/iuoyDdYGn79eJcVyLUNXg=; b=Fxur9CEoBEE07UswM2SnJoAzcz
	KBwd0fKzk3TpABcSqCmjRrcgvYFPf70KHOHd3BHTjFNmipZ6kmX6hobHLkRrwgi2TsJmPYiyj0bLN
	KCxN7OoHAMp8c7r/IqOsVvWtErjj3Cee11HTBUC+gIPIjep75iLijnwjy64STI+gLmMtoy3YDUehZ
	WOrIwQH4O3cPjCpG0IlNGNgnxSh+muNEm3/csNPyhJzdLKiawyPMUh9kFzhTZhPhhTintmmCSnSGo
	SeeQxUz/5bLs+Dk7ieRKMCnjU7TKQEW7vBOaEl1sDEwab0AwSYHBt2Idif1qzCVjeuc63SVqmp4rH
	Aj8QC5Sw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYvmR-0000000D8uv-3QtM;
	Thu, 03 Dec 2026 01:38:39 +0000
Received: from out30-124.freemail.mail.aliyun.com ([115.124.30.124])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYvmO-0000000D8tj-2MiF
	for linux-arm-kernel@lists.infradead.org;
	Thu, 03 Dec 2026 01:38:38 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux.alibaba.com; s=default;
	t=1796261912; h=From:To:Subject:Date:Message-ID:MIME-Version;
	bh=Tst8YKkUhkM0og91+QK/5/iuoyDdYGn79eJcVyLUNXg=;
	b=acWpNQR8o+PxQzT5tAgsiG+ve1tusd8d9eB+NNkkxxgZv61eJx5+aSitnTV9M29acmc0kG+PpkGJ5LxL1WLLVWSVnisFPbpJk+wyolHMhEf49Lwb6DroBKlMJfcvrf3KTbklQ1B7/Jqumf0Ww/isv5HNx4P4Uwm5JL9pQmlZQS0=
X-Alimail-AntiSpam: AC=PASS;BC=-1|-1;BR=01201311R111e4;CH=green;DM=||false|;DS=||;FP=0|-1|-1|-1|0|-1|-1|-1;HT=maildocker-contentspam011083073210;MF=jiangtianfeng@linux.alibaba.com;NM=1;PH=DS;RN=10;SR=0;TI=SMTPD_---0XGCLwCm_1796261908;
Received: from h68d07384.sqa.eu95.tbsite.net(mailfrom:jiangtianfeng@linux.alibaba.com fp:SMTPD_---0XGCLwCm_1796261908 cluster:ay36)
          by smtp.aliyun-inc.com;
          Thu, 03 Dec 2026 09:38:30 +0800
From: Jiangtian Feng <jiangtianfeng@linux.alibaba.com>
To: andre.przywara@arm.com
Subject: [PATCH 1/4] firmware: smccc: lfa: Stop PRIME retry after completion
Date: Thu,  3 Dec 2026 09:38:14 +0800
Message-ID: <20261203013817.1215179-2-jiangtianfeng@linux.alibaba.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261203013817.1215179-1-jiangtianfeng@linux.alibaba.com>
References: <20261102165421.3651202-1-andre.przywara@arm.com>
 <20261203013817.1215179-1-jiangtianfeng@linux.alibaba.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261202_173837_004143_0DF94003 
X-CRM114-Status: GOOD (  12.83  )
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

The PRIME retry flag is set after CALL_AGAIN but never cleared. Once
firmware reports completion, the driver can keep issuing PRIME calls
without sleeping or checking the timeout budget.

Return success immediately when CALL_AGAIN is clear, while retaining
the existing timeout, signal and CANCEL paths for incomplete or failed
operations.

Link: https://lore.kernel.org/all/705b63c3-297a-4bf8-9eb2-b826e280e7da@nvidia.com/
Signed-off-by: Jiangtian Feng <jiangtianfeng@linux.alibaba.com>
---
 drivers/firmware/smccc/lfa_fw.c | 27 +++++++++++++--------------
 1 file changed, 13 insertions(+), 14 deletions(-)

diff --git a/drivers/firmware/smccc/lfa_fw.c b/drivers/firmware/smccc/lfa_fw.c
index 3ff368dca949..383157ab7cea 100644
--- a/drivers/firmware/smccc/lfa_fw.c
+++ b/drivers/firmware/smccc/lfa_fw.c
@@ -495,7 +495,6 @@ static int activate_fw_component(struct fw_component *comp)
 static int prime_fw_component(struct fw_component *comp)
 {
 	ktime_t end = ktime_add_ms(ktime_get(), LFA_PRIME_BUDGET_MS);
-	bool retry = false;
 	int ret = 0;
 
 	if (comp->may_reset_cpu) {
@@ -509,7 +508,7 @@ static int prime_fw_component(struct fw_component *comp)
 	 * be called again.
 	 * regs.a1 will become 0 once the prime process completes.
 	 */
-	do {
+	for (;;) {
 		struct arm_smccc_1_2_regs regs = {
 			.a0 = ARM_SMCCC_LFA_PRIME,
 		};
@@ -527,21 +526,21 @@ static int prime_fw_component(struct fw_component *comp)
 			return lfa_to_linux_errno((s64)regs.a0);
 		}
 
-		if ((regs.a1 & LFA_PRIME_CALL_AGAIN)) {
-			if (ktime_before(ktime_get(), end)) {
-				if (msleep_interruptible(LFA_PRIME_DELAY_MS)) {
-					ret = -EINTR;
-					break;
-				}
-			} else {
-				pr_err("LFA_PRIME for component %s timed out",
-				       kobject_name(&comp->kobj));
-				ret = -ETIMEDOUT;
+		if (!(regs.a1 & LFA_PRIME_CALL_AGAIN))
+			return 0;
+
+		if (ktime_before(ktime_get(), end)) {
+			if (msleep_interruptible(LFA_PRIME_DELAY_MS)) {
+				ret = -EINTR;
 				break;
 			}
-			retry = true;
+		} else {
+			pr_err("LFA_PRIME for component %s timed out\n",
+			       kobject_name(&comp->kobj));
+			ret = -ETIMEDOUT;
+			break;
 		}
-	} while (retry);
+	}
 
 	if (ret)
 		lfa_cancel(comp);
-- 
2.47.3


