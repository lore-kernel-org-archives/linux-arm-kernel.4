Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E948F606A31F
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 28 Dec 2026 13:09:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=a8XaJQy5;
	dkim=pass (1024-bit key) header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=K77AxxI+
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:
	Content-Transfer-Encoding:MIME-Version:References:In-Reply-To:Message-ID:Date
	:Subject:CC:To:From:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=7hZxDD/2jJyHUOMhUDbLN81fnLivAIKdrC08c730JhA=; b=a8XaJQy5xagck/fMpqHOqH//Vp
	Z3J43yc1dMGwnMJSuNG+7kzBLFrpyzUtMNZwiqJj0aqaYh3gP1bcknSVaAdUJHg3Qdy5B94l0JiiW
	TrfaO2S3cg/lGDpbjXXpX7fKyqWE+K5Cs9eBmeAcJ/PD+OFmPVbvLtNEWgHvExuSsp61eZ+CXsUCy
	RiwLHhbD8/d8HQhyx/5K0eV79M6DqTC3Fb4jmU5JdkFsiWA54neO9sE8Vusfl1NWdrRbFzIW4gi40
	gcxXlkKpD4+7m1lawJKDZLDJ31uZ682n6UEkDHYOdlpktUqK9iEm/f6V14wpYjQHn8jgtw+aU+u4e
	27lw4/zg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiATp-00000002ICo-01hW;
	Mon, 28 Dec 2026 13:09:37 +0000
Received: from canpmsgout11.his.huawei.com ([113.46.200.226])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiATW-00000002I4q-1JDS
	for linux-arm-kernel@lists.infradead.org;
	Mon, 28 Dec 2026 13:09:21 +0000
dkim-signature: v=1; a=rsa-sha256; d=huawei.com; s=dkim;
	c=relaxed/relaxed; q=dns/txt;
	h=From;
	bh=7hZxDD/2jJyHUOMhUDbLN81fnLivAIKdrC08c730JhA=;
	b=K77AxxI+Xdr9IhNr+iNjP9fUjIaamAIgK3jOBG3mnXTIqWVGiZZI/SkmgNMG8R/4ygJGkQv2J
	jeq2NLjqh7NbODzrgFC3Ez7jMr680JrTl2gDZncDFCsiLxgkPiJt8VK9NGU4t/NtXZuMTzR/MGO
	UuyO+SZ4QmKpaleGq1PAuSY=
Received: from mail.maildlp.com (unknown [172.19.163.163])
	by canpmsgout11.his.huawei.com (SkyGuard) with ESMTPS id 4jyc7d36MVzKmSq;
	Mon, 28 Dec 2026 21:07:25 +0800 (CST)
Received: from kwepemk200008.china.huawei.com (unknown [7.202.194.74])
	by mail.maildlp.com (Postfix) with ESMTPS id AB84D40563;
	Mon, 28 Dec 2026 21:09:06 +0800 (CST)
Received: from huawei.com (10.90.53.73) by kwepemk200008.china.huawei.com
 (7.202.194.74) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Mon, 28 Dec
 2026 21:09:05 +0800
From: Jinjie Ruan <ruanjinjie@huawei.com>
To: <catalin.marinas@arm.com>, <will@kernel.org>, <mark.rutland@arm.com>,
	<linusw@kernel.org>, <ada.coupriediaz@arm.com>, <kevin.brodsky@arm.com>,
	<jonathan.cameron@oss.qualcomm.com>, <ardb@kernel.org>, <hppiscas@163.com>,
	<aneesh.kumar@kernel.org>, <kmehltretter@gmail.com>, <james.morse@arm.com>,
	<maz@kernel.org>, <yeoreum.yun@arm.com>, <ryan.roberts@arm.com>,
	<linux-arm-kernel@lists.infradead.org>, <linux-kernel@vger.kernel.org>
CC: <ruanjinjie@huawei.com>
Subject: [RFC PATCH 2/3] arm64: syscall: Drop array_index_nospec() from syscall dispatch
Date: Mon, 28 Dec 2026 21:09:30 +0800
Message-ID: <20261228130931.3205272-3-ruanjinjie@huawei.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261228130931.3205272-1-ruanjinjie@huawei.com>
References: <20261228130931.3205272-1-ruanjinjie@huawei.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: kwepems200001.china.huawei.com (7.221.188.67) To
 kwepemk200008.china.huawei.com (7.202.194.74)
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261228_050918_527072_1C465A5E 
X-CRM114-Status: UNSURE (   9.07  )
X-CRM114-Notice: Please train this message.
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
X-Spam-Status: No, score=-19.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The syscall number is no longer used as an array index now that dispatch
is a binary decision tree of direct calls, so the speculation barrier
serves no purpose.

The x86 counterpart is in [1], which removes the same barrier now that
-fno-jump-table is unconditional there.

[1] "x86: Harden syscall dispatch"
    https://lore.kernel.org/all/20261102112549.714541309@infradead.org/

Signed-off-by: Jinjie Ruan <ruanjinjie@huawei.com>
---
 arch/arm64/kernel/syscall.c | 2 --
 1 file changed, 2 deletions(-)

diff --git a/arch/arm64/kernel/syscall.c b/arch/arm64/kernel/syscall.c
index 0806445b6df5..325625dd5f17 100644
--- a/arch/arm64/kernel/syscall.c
+++ b/arch/arm64/kernel/syscall.c
@@ -4,7 +4,6 @@
 #include <linux/context_tracking.h>
 #include <linux/entry-common.h>
 #include <linux/errno.h>
-#include <linux/nospec.h>
 #include <linux/ptrace.h>
 #include <linux/randomize_kstack.h>
 #include <linux/syscalls.h>
@@ -81,7 +80,6 @@ static void invoke_syscall(struct pt_regs *regs, unsigned int scno,
 	add_random_kstack_offset();
 
 	if (likely(scno < sc_nr)) {
-		scno = array_index_nospec(scno, sc_nr);
 		ret = syscall_call(regs, scno);
 	} else {
 		ret = do_ni_syscall(regs, scno);
-- 
2.34.1


