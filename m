Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 71908606A32C
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 14 Dec 2026 10:54:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=T66CYTkZ;
	dkim=pass (1024-bit key) header.d=uniontech.com header.i=@uniontech.com header.a=rsa-sha256 header.s=onoh2408 header.b=EYYqOTyf
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-Id:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=PHehhX4yeUBWaEn/JBu+rdG9cbi2mLysU1LnVXzjQT4=; b=T66CYTkZYZBOiV
	bBDnKuKX3A3EasD3zp98l08GQH1eIYLt6b0bfE81zGXOWuSEBUh3utWn2j0zyX9XkB9/xqh/y+JdW
	/bZOTuCvllKZ0CZiaPRHf/Dbf44+QLADYdA8D+mjADpyXcuWEp/jrV8tIFZu5xxo1Ep/SKn8mcFGx
	rTZDZnFhJX+j/765ZVDjc3Fy7md2h3l18G5GhxnKPKdOc2yruOuVPvwAvxxmm6QO+8qQLpuQd6Kvi
	vYXUO5Bwz7Fd7tdhYxmY0lzchC3FxrFpRserG4UPTDrGPw1A2mmwH6by79hN9qrR6FXp6NxIMMycg
	+DTCsEzwQVJk9w07Q2nw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd3hM-00000007Bwr-0it9;
	Mon, 14 Dec 2026 10:54:28 +0000
Received: from smtpbguseast2.qq.com ([54.204.34.130])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd3hI-00000007Bmu-0C9O
	for linux-arm-kernel@lists.infradead.org;
	Mon, 14 Dec 2026 10:54:25 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=uniontech.com;
	s=onoh2408; t=1797245635;
	bh=PHehhX4yeUBWaEn/JBu+rdG9cbi2mLysU1LnVXzjQT4=;
	h=From:To:Subject:Date:Message-Id:MIME-Version;
	b=EYYqOTyfIiOOgcn6aXa8fYoO2k7yDmA4bT1xvH1TRw/HL5noV2qZpFeZRtduO6iDi
	 1ljGxaTRPkSQoLnwvpPUHFwyDcNcBo1rEdCqrwpz+zq7AexS9B4i1kZ4IqSkLALQEc
	 XxCB0gLcdRlAZigbDjjE04xX2vyFc2ccllSH88FQ=
X-QQ-mid: zesmtpsz1t1797245624t75d75afa
X-QQ-Originating-IP: 0osbGQr2k4Mv/ZdTcfi5Ql6g/KaIFGD3d0YM7detQ1Y=
Received: from localhost.localdomain ( [113.57.152.160])
	by bizesmtp.qq.com (ESMTP) with 
	id ; Mon, 14 Dec 2026 18:53:42 +0800 (CST)
X-QQ-SSF: 0000000000000000000000000000000
X-QQ-GoodBg: 1
X-BIZMAIL-ID: 8745609092574754491
EX-QQ-RecipientCnt: 10
From: Jiangtao Liu <liujiangtao@uniontech.com>
To: Marc Zyngier <maz@kernel.org>,
	Thomas Gleixner <tglx@kernel.org>,
	"Rafael J . Wysocki" <rafael@kernel.org>
Cc: Radu Rendec <radu@rendec.net>,
	Pavel Machek <pavel@kernel.org>,
	Len Brown <lenb@kernel.org>,
	linux-arm-kernel@lists.infradead.org,
	linux-pm@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	kernel@uniontech.com
Subject: [RFC PATCH v1 3/4] PM: hibernate: Identify syscore resume in the restored image
Date: Mon, 14 Dec 2026 18:52:09 +0800
Message-Id: <20261214105210.669966-4-liujiangtao@uniontech.com>
X-Mailer: git-send-email 2.20.1
In-Reply-To: <20261214105210.669966-1-liujiangtao@uniontech.com>
References: <20261214105210.669966-1-liujiangtao@uniontech.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-QQ-SENDSIZE: 520
Feedback-ID: zesmtpsz:uniontech.com:qybglogicsvrgz:qybglogicsvrgz5b-1
X-QQ-XMAILINFO: Oe7TB2hVfwKul0YZrXxeNHHzI3rIva0bqG/y8LjBrMAi4/8DoqjBFlBG
	cFPKC5Eq8uW9K0cBVKyEBq+g9B8TgCJ6FRPJFpNDxiamRiu+GMGCv1MSwhukr5yBVax80s6
	V3iyp6ncSBSlfoR5afvFEz34fSDWa27521qLcmCsZ8nnmTrKNvPCyRL6utUBs/x/dlCZEKG
	xKZFy7jzKuD70cEs0lepqi9gTt7/NC8zTL1cLDOW6p3V3r9ObawOhlJa3vcVq4xBU6pYUuv
	5y4JeI3gFQLP7ZR68WxlynIQJHcjIxtEZKlostC1FuYKgBxBeyD/mxnkiDaAMmJ9NqDU5r1
	nruSGOjna03arRRN5BflfygbHrud2Y/EkOvuaUQ+VCiPVnj7GkCBUmHzieQECljZAuv/HS0
	CI1n+qHGTioyMKIWVyJLeGye/s73fXKMstYbNvLmmRr/oy2RBEE0IHMxmYjQz4BIEwUfPG+
	BpqHidapUN57RGDFFDnjCyGipO1iKgmDdGgIjk+NKfshZ8RCG7XD3HCLhUayfMqpd6D9kcU
	VD+ipIsXHXoMRlrcIsKAt3/s1GWA4o8xo2z8GkfDKowobKaBWDpR2G5AxJng4gmsg6DihJ6
	/Jp9O8QNYygKWHTJwA9UTX56zAzivufnHiABF5uWP/+R+NN0TLA+pxOvequAKN4XHOoH3sQ
	hWSOs03TEPznBu6vO60akyO9M4KrD5DgSGaWNZ0Upgqy9/34z5+kALmJs27G2PYhD+KhkRX
	Fp+FsMbzb/KXaCZiaDqz0B8JfPOQmL5+HYLTefvXMtJnogQ10+j+JTqGZNFAMFaFD50zebv
	EkXJk0JmRDthRrH3IC6vjcrlgIanXUIBVOON7kYubhIbHzvQ8HpIijQ9h4CvMBNmEX24Zng
	n+O2GywZQFmKRxqKoE408zTsecIKDHiDoxl5kvyDi/TnNwKM+V1kL/SlqEtIQpWFmBed9Po
	gB3uf67RRE10r1dFz2D4kOzCZU/pBw3xTq2OCSj4E6GEj817ElyjEdRkxg3996tL+2iQdhw
	USPnJHjPLdPMVNTgSgUJ8jcZasOu7RoE1KZ3llWtHfU0gZXW8YeDsMoAlt/eAIdj3MGsxZ6
	2qtxQwjC1Gpk2G3bPyM+8N+PyipT39tw65cEhk6txdO1/6YadwrJ3BUzXp8Efybv5V1XaYl
	1KiP
X-QQ-XMRINFO: Mp0Kj//9VHAxzExpfF+O8yhSrljjwrznVg==
X-QQ-RECHKSPAM: 0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261214_025424_642655_0A72D7B4 
X-CRM114-Status: GOOD (  10.82  )
X-Spam-Score: -2.1 (--)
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
X-Spam-Status: No, score=-20.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Syscore callbacks run both when returning from snapshot creation and
when resuming a restored image. Only the latter may have hardware state
programmed by a different kernel. Testing in_suspend alone also catches
ordinary suspend and early aborts.

Expose a predicate scoped to syscore_resume() after a successful return
into the restored image. Leave it false on the early Power_up path.
The GIC ITS driver will use it to reconcile redistributor table bases.

The OpenCode AI assistant helped draft the implementation and changelog.

Signed-off-by: Jiangtao Liu <liujiangtao@uniontech.com>
---
 include/linux/suspend.h  |  2 ++
 kernel/power/hibernate.c | 10 ++++++++++
 2 files changed, 12 insertions(+)

diff --git a/include/linux/suspend.h b/include/linux/suspend.h
index a381502..aeb2b2c 100644
--- a/include/linux/suspend.h
+++ b/include/linux/suspend.h
@@ -392,6 +392,7 @@ extern u32 swsusp_hardware_signature;
 extern void hibernation_set_ops(const struct platform_hibernation_ops *ops);
 extern int hibernate(void);
 extern bool system_entering_hibernation(void);
+bool hibernation_syscore_restoring(void);
 extern bool hibernation_available(void);
 asmlinkage int swsusp_save(void);
 extern struct pbe *restore_pblist;
@@ -412,6 +413,7 @@ static inline void swsusp_unset_page_free(struct page *p) {}
 static inline void hibernation_set_ops(const struct platform_hibernation_ops *ops) {}
 static inline int hibernate(void) { return -ENOSYS; }
 static inline bool system_entering_hibernation(void) { return false; }
+static inline bool hibernation_syscore_restoring(void) { return false; }
 static inline bool hibernation_available(void) { return false; }
 
 static inline int hibernate_quiet_exec(int (*func)(void *data), void *data) {
diff --git a/kernel/power/hibernate.c b/kernel/power/hibernate.c
index e365e44..e61f2e3 100644
--- a/kernel/power/hibernate.c
+++ b/kernel/power/hibernate.c
@@ -48,6 +48,14 @@ dev_t swsusp_resume_device;
 sector_t swsusp_resume_block;
 __visible int in_suspend __nosavedata;
 
+static bool restoring_syscore;
+
+/* True only for syscore callbacks running in the restored image. */
+bool hibernation_syscore_restoring(void)
+{
+	return restoring_syscore;
+}
+
 static char hibernate_compressor[CRYPTO_MAX_ALG_NAME] = CONFIG_HIBERNATION_DEF_COMP;
 
 /*
@@ -374,9 +382,11 @@ static int create_image(int platform_mode)
 	}
 
 	platform_leave(platform_mode);
+	restoring_syscore = !error && !in_suspend;
 
  Power_up:
 	syscore_resume();
+	restoring_syscore = false;
 
  Enable_irqs:
 	system_state = SYSTEM_RUNNING;

