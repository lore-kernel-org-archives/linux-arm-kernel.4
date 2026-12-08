Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4E957606A32F
	for <linux-arm-kernel@archiver.kernel.org>; Tue,  8 Dec 2026 06:27:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=FIg2r8rm;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=E2WuPzjY
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=hBnrn6ZvDfCN2hQACNBGzYcobDFoiAehADnH9uCDR04=; b=FIg2r8rmGb+0kGZ5LVunin8Qo+
	xMjBLx2ZRjg/OplKZQXT1bSELxoZNgwdrKR+iNM0T2TnQXlKENpJX1xdiosScxidqMpN0xeShNhcB
	kJfTCPW1L/exmazAF2WEpqxGlA6TeCNyhDOvdF8HnVbTDO5W2whU4DTGYcqdZwgifAnU/v+eroEYX
	7L/h05p16FWrEGUQLnzhlRGof4X9FFIqIGLCr+w//uWoc6bHeaAsbp9cT0XKrxAM298rdrxGurYqX
	0cxzK630PohN63dTOytZ9FcxgRFj9Na0Se23Yf1NoYyo/IHdGZwDvbbWefqR1aBSaydxHzQDBDBB5
	HEUH89yw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaofj-00000008Hoc-24xH;
	Tue, 08 Dec 2026 06:27:31 +0000
Received: from m16.mail.163.com ([117.135.210.4])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaoff-00000008Hgn-1OiA
	for linux-arm-kernel@lists.infradead.org;
	Tue, 08 Dec 2026 06:27:29 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=hB
	nrn6ZvDfCN2hQACNBGzYcobDFoiAehADnH9uCDR04=; b=E2WuPzjY97voSueU3O
	w+goSTYw1ygn7hjuc+3jLuZKrSwPhZ8PDpUPkPQ1h2a/SiLds8yJSMBz+rvRn0Ye
	1lt/ZrfLhLd94cPT7iojyOwBpI2T3QhBdhSXAN7hLK3vd7L5OpvUp9wS8XXPLkzB
	QU8vgwBsszZIZ2h8xFi7HPdwE=
Received: from ubuntu.. (unknown [])
	by gzga-smtp-mtada-g0-2 (Coremail) with SMTP id _____wDnD+YQoxdrR7QANQ--.22904S4;
	Tue, 08 Dec 2026 14:26:34 +0800 (CST)
From: Ma Ke <make_ruc2021@163.com>
To: nm@ti.com,
	ssantosh@kernel.org,
	linux@armlinux.org.uk,
	khilman@linaro.org
Cc: linux-arm-kernel@lists.infradead.org,
	akpm@linux-foundation.org,
	Ma Ke <make_ruc2021@163.com>,
	stable@vger.kernel.org
Subject: [PATCH] ARM: keystone: Fix device_node reference leak in keystone_pm_runtime_init()
Date: Tue,  8 Dec 2026 14:26:23 +0800
Message-ID: <20261208062623.4105976-1-make_ruc2021@163.com>
X-Mailer: git-send-email 2.43.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CM-TRANSID: _____wDnD+YQoxdrR7QANQ--.22904S4
X-Coremail-Antispam: 1Uf129KBjvdXoW7Jr4Dtw17KF4rAryDAw1fZwb_yoWDurX_J3
	4xGws3Ww1rJFWvqF48J343W3srXw1UuF43tr42vay293yrJr13XrnFkrWkArW7WrW2krW5
	AF4DAr1Yywn09jkaLaAFLSUrUUUUjb8apTn2vfkv8UJUUUU8Yxn0WfASr-VFAUDa7-sFnT
	9fnUUvcSsGvfC2KfnxnUUI43ZEXa7sRuUDJ3UUUUU==
X-CM-SenderInfo: 5pdnvshuxfjiisr6il2tof0z/xtbC0xqPmmsXoxpTYQAA3r
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261207_222727_846694_FA314CD0 
X-CRM114-Status: UNSURE (   9.47  )
X-CRM114-Notice: Please train this message.
X-Spam-Score: -1.8 (-)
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
X-Spam-Status: No, score=-16.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	UNPARSEABLE_RELAY,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

of_find_matching_node() returns the node with its ref incremented.
keystone_pm_runtime_init() uses the node only as an existence check
and never releases it, so the reference is leaked once at boot. The
file contains no of_node_put() at all.

Release the reference once the check has been made.

Found by code review.

Fixes: 8620d2c536dc ("ARM: keystone: fix PM domain initcall to be keystone only")
Cc: stable@vger.kernel.org
Signed-off-by: Ma Ke <make_ruc2021@163.com>
---
 arch/arm/mach-keystone/keystone.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/arch/arm/mach-keystone/keystone.c b/arch/arm/mach-keystone/keystone.c
index f63671a3024c..a7064d17adc8 100644
--- a/arch/arm/mach-keystone/keystone.c
+++ b/arch/arm/mach-keystone/keystone.c
@@ -58,6 +58,7 @@ static int __init keystone_pm_runtime_init(void)
 	np = of_find_matching_node(NULL, of_keystone_table);
 	if (!np)
 		return 0;
+	of_node_put(np);
 
 	pm_clk_add_notifier(&platform_bus_type, &platform_domain_notifier);
 
-- 
2.43.0


