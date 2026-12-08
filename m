Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 54C00606A32F
	for <linux-arm-kernel@archiver.kernel.org>; Tue,  8 Dec 2026 16:32:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=tTuyU3Wi;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=QNMPe7gD
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=e4MTEZ7NXUPBUkdMEISWYNJpbzkxOvNESAaE2jdt0qI=; b=tTuyU3WiebQ2FG
	BUil0timoFYGgIWYMYplMhxp/MAjiypp52CNP1NYoClqluvHqZ/eSWSBjbRq+QIosfolgJctIpoGf
	D7T4EcgmP3h7ncGljp/MSMlMrGpGHC/GBpTPHSYvWSYXBnbsa94u8mkKQ3BTL7E7bq7PhYc1pBP8I
	Q18m2HOFz6RzdlysVGs+YDWrLgOsY8pE6OgFqUlHH89CP7sbncDwjwFI4qzFf4u+6RpwNi98YDQqi
	ZtEelLbVlIMK2Xs36F+vnpGoSIJy91JgpN9VUaGIcOCFerrnh1AC+Gb9pKPePiqbWLCfZsGi8nI+Y
	zh1gWFJuTLrsE1kppaIw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xay6V-00000009cMm-05rW;
	Tue, 08 Dec 2026 16:31:47 +0000
Received: from foss.arm.com ([217.140.110.172])
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xay6R-00000009cKk-3hMC
	for linux-arm-kernel@lists.infradead.org;
	Tue, 08 Dec 2026 16:31:45 +0000
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 225AE1476;
	Tue,  8 Dec 2026 08:31:40 -0800 (PST)
Received: from e134344.cambridge.arm.com (e134344.arm.com [10.2.212.8])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPA id 2993F3F86F;
	Tue,  8 Dec 2026 08:31:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1796747502; bh=rtnnaA9Y8v6JQFJOOEvi+ipDBYvt7ZIE5Q47SG7fT7I=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=QNMPe7gDFrmg3kl+0vgPBzYXyaObcLRlvud4FGuitfB6z0/8T1SZfB4BdOENc3xjC
	 m4QHBYNrnH1cR/cWP5QoohOREmX6KEGNSqtVvOE78rXuE4ota0I9n1l1RkhF0yvyQV
	 QkcJjOMYZDIo8fUly9jtybVfMQIlHDDX1lVXKB0s=
From: Ben Horgan <ben.horgan@arm.com>
To: will@kernel.org
Cc: james.morse@arm.com,
	ben.horgan@arm.com,
	reinette.chatre@intel.com,
	fenghuay@nvidia.com,
	tan.shaopeng@jp.fujitsu.com,
	jic23@kernel.org,
	gshan@redhat.com,
	andre.przywara@arm.com,
	srivathsa.rao@oss.qualcomm.com,
	catalin.marinas@arm.com,
	linux-arm-kernel@lists.infradead.org,
	Sang-Hoon Choi <csh0052@gmail.com>
Subject: [PATCH 01/10] arm_mpam: resctrl: return monitor allocation errors as error pointers
Date: Tue,  8 Dec 2026 16:31:21 +0000
Message-ID: <20261208163130.1840164-2-ben.horgan@arm.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261208163130.1840164-1-ben.horgan@arm.com>
References: <20261208163130.1840164-1-ben.horgan@arm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261208_083143_964110_16A8F420 
X-CRM114-Status: GOOD (  10.70  )
X-Spam-Score: -4.4 (----)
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
X-Spam-Status: No, score=-19.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Sang-Hoon Choi <csh0052@gmail.com>

resctrl_arch_mon_ctx_alloc() stores the result of monitor allocation in an
allocated int. If monitor allocation fails, it still returns that pointer.
Callers check IS_ERR(), so they treat the failed allocation as a valid
monitor context and pass the error value on as a monitor index.

Return errors as error pointers and use the cleanup helper, __free(), to
ensure ret is not leaked on error.

Fixes: 2a3c79c61539 ("arm_mpam: resctrl: Allow resctrl to allocate monitors")
Signed-off-by: Sang-Hoon Choi <csh0052@gmail.com>
[Horgan: Switch to use cleanup handlers and polish commit message]
Link: https://patch.msgid.link/179075213853.3.16001626385793291460.idr-bug-33@gmail.com
Signed-off-by: Ben Horgan <ben.horgan@arm.com>
---
 drivers/resctrl/mpam_resctrl.c | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/drivers/resctrl/mpam_resctrl.c b/drivers/resctrl/mpam_resctrl.c
index 5468367776e2..ca9e2e5e15b0 100644
--- a/drivers/resctrl/mpam_resctrl.c
+++ b/drivers/resctrl/mpam_resctrl.c
@@ -403,9 +403,8 @@ void *resctrl_arch_mon_ctx_alloc(struct rdt_resource *r,
 				 enum resctrl_event_id evtid)
 {
 	DEFINE_WAIT(wait);
-	int *ret;
 
-	ret = kmalloc_obj(*ret);
+	int *ret __free(kfree) = kmalloc_obj(*ret);
 	if (!ret)
 		return ERR_PTR(-ENOMEM);
 
@@ -418,7 +417,10 @@ void *resctrl_arch_mon_ctx_alloc(struct rdt_resource *r,
 	} while (*ret == -ENOSPC && !signal_pending(current));
 	finish_wait(&resctrl_mon_ctx_waiters, &wait);
 
-	return ret;
+	if (*ret < 0)
+		return ERR_PTR(*ret);
+
+	return_ptr(ret);
 }
 
 static void resctrl_arch_mon_ctx_free_no_wait(enum resctrl_event_id evtid,
-- 
2.43.0


