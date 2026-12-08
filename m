Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D9AA1606A333
	for <linux-arm-kernel@archiver.kernel.org>; Tue,  8 Dec 2026 16:33:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=FBSNJ70r;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=g8VepeE9
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=v9UzmsfJ+jeANT1KhzZSZwfNLiiz9aw8mGe3O2JMAdQ=; b=FBSNJ70r/qXwpH
	kjjGe4kXwEFzJsBNDs9/OWMoQU9QSNwm04F7IUjKzGsjG9+vUVK89xk2+G6rYhzrlGHWe8rveYEud
	TiZXUDEM5OJ+izgGdznWex5IeFycCYvLJdtw95rhchoXsNuOcnPWvdiQQeKLOxoJy/CRuZZOK1ltS
	KBiH0c7dphOGURsscwDcrrg+FREgZ/0VHhaRutIJjeGSp7r+lVO1VH/fLW70pWXBQjW/2SUea5J2U
	acEKeK4ZCx+kdKau5WP6b+awTnD3XCSaalH4MhV2VIxYgwVwRP9BxKCg/IbY3iDlV0nyp9SMtdzOH
	izZ1w0aweX8nse75sGAA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xay7g-00000009cyS-3PKC;
	Tue, 08 Dec 2026 16:33:00 +0000
Received: from foss.arm.com ([217.140.110.172])
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xay6o-00000009cSK-3QR4
	for linux-arm-kernel@lists.infradead.org;
	Tue, 08 Dec 2026 16:32:23 +0000
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 89C281691;
	Tue,  8 Dec 2026 08:31:56 -0800 (PST)
Received: from e134344.cambridge.arm.com (e134344.arm.com [10.2.212.8])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPA id 93DC73F86F;
	Tue,  8 Dec 2026 08:31:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1796747519; bh=UL/9jVrjxgPKmqMmU61GJ+mzgXMsAHnvdKIfGchpJ3c=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=g8VepeE9llcrOrheab0Q+3nsR4W7LCBrA0A+HDSSAoQRWRDaBu93NeHaltX2uAAKN
	 rB8VVnMzFBc1BiQ6mcl/KA2LaasK6nxWUFRkSvIWs50oW6CsNlz3qSUaBxtzGJK50/
	 LIYcIXLfKn6Li7zgpxKZXJCqIxDptW6DYYmuY0QQ=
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
	Ping Li <leeonion.muyu@gmail.com>
Subject: [PATCH 09/10] arm_mpam: make the mon_sel_lock guard return -EIO
Date: Tue,  8 Dec 2026 16:31:29 +0000
Message-ID: <20261208163130.1840164-10-ben.horgan@arm.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261208163130.1840164-1-ben.horgan@arm.com>
References: <20261208163130.1840164-1-ben.horgan@arm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261208_083206_936072_042710AE 
X-CRM114-Status: GOOD (  12.07  )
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

From: Ping Li <leeonion.muyu@gmail.com>

The mon_sel_lock guard class reports -EBUSY when the lock cannot be taken,
but every other failure path of mpam_mon_sel_lock() returns -EIO. If a
monitor read returns an error that rdtgroup_mondata_show() doesn't know
about then it treats the same as success. When -EBUSY is reported then
a count of 0 is passed to the user rather without any error notice or other
indication of failure.

Encode the error with ERR_PTR(-EIO) in the guard class, so that
ACQUIRE_ERR() reports -EIO as well. It is not expected that the lock will
fail to be taken but this aids in consistency and robustness.

Suggested-by: Ben Horgan <ben.horgan@arm.com>
Signed-off-by: Ping Li <leeonion.muyu@gmail.com>
Fixes: 0db1715e4c9c ("arm_mpam: propagate MSC access errors for hw_probe functions")
[Horgan: Update commit message to mention resctrl effect. Add fixes tag]
Link: https://patch.msgid.link/20261022062335.758832-1-leeonion.muyu@gmail.com
Signed-off-by: Ben Horgan <ben.horgan@arm.com>
---
 drivers/resctrl/mpam_internal.h | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/drivers/resctrl/mpam_internal.h b/drivers/resctrl/mpam_internal.h
index 1f86cc158100..2f6dfb9d3906 100644
--- a/drivers/resctrl/mpam_internal.h
+++ b/drivers/resctrl/mpam_internal.h
@@ -204,8 +204,8 @@ static inline int mpam_mon_sel_lock_init(struct device *dev,
 }
 
 DEFINE_CLASS(mon_sel_lock, struct mpam_msc *,
-	     if (_T) mpam_mon_sel_unlock(_T),
-	     mpam_mon_sel_lock(msc) ? msc : NULL, struct mpam_msc *msc);
+	     if (_T && !IS_ERR(_T)) mpam_mon_sel_unlock(_T),
+	     mpam_mon_sel_lock(msc) ? msc : ERR_PTR(-EIO), struct mpam_msc *msc);
 DEFINE_CLASS_IS_COND_GUARD(mon_sel_lock);
 
 /* Bits for mpam features bitmaps */
-- 
2.43.0


