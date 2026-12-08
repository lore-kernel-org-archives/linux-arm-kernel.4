Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 12599606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Tue,  8 Dec 2026 06:32:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=BHgOrgjz;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=DYteVNsH
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=GI2EWm3ZE1ofzD1CPnOUhp0SRaCwEbpZid64SPt7Vxk=; b=BHgOrgjzasKMm1lv6PG38YP2d4
	IRmT1NYQd0uU7CynpR+A6Mxt7KH0cT+R+f1qBoqHTk1pZp5JxkSQwESDjzbvaGlrKEnEE3DwZb1mr
	y0k/lyE4YcH0vkGSwaQtEGTEgyqq6y5AO3m+gJQv8tzOCfp6DMMH05fcxE8rW7hPnpBjJXDLbcKLe
	O1573lAlUXZ8Wrxvf/NzVkACGniKw2MfM2j7pUxFWGLoke5FBd/UjnuW2YZxR3Bs+K7zkHMGezhY5
	PAtbvLMo/945Vv032Jv+CF2dsNqoCA/gyXJ2m1Sh21RWK30C3doZ3puay/92O0fzaQbwL4EgRmPBS
	QdDbcmKg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaoke-00000008IFM-0K7p;
	Tue, 08 Dec 2026 06:32:36 +0000
Received: from m16.mail.163.com ([117.135.210.5])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaokZ-00000008IE4-1vde
	for linux-arm-kernel@lists.infradead.org;
	Tue, 08 Dec 2026 06:32:34 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=GI
	2EWm3ZE1ofzD1CPnOUhp0SRaCwEbpZid64SPt7Vxk=; b=DYteVNsHgpeeTNQilF
	sIW6enC3e7S+oMX8rYO4PseNzstjUmpBCeTszCu+BzHI8L84rOiUTFVtjpwWb1aX
	+1TGXwDtBCv06jnzKC6ULTthgIvEjKwiwSCeGgw3VmD7vDoUri5zfseivgm17ISW
	CqtXgdyQaFzCEcklLDyv8zEdo=
Received: from ubuntu.. (unknown [])
	by gzga-smtp-mtada-g0-3 (Coremail) with SMTP id _____wDXD+tRpBdralKkNQ--.1519S4;
	Tue, 08 Dec 2026 14:31:54 +0800 (CST)
From: Ma Ke <make_ruc2021@163.com>
To: liviu.dudau@arm.com,
	sudeep.holla@kernel.org,
	lpieralisi@kernel.org,
	linusw@kernel.org,
	linux@armlinux.org.uk
Cc: linux-arm-kernel@lists.infradead.org,
	akpm@linux-foundation.org,
	Ma Ke <make_ruc2021@163.com>,
	stable@vger.kernel.org
Subject: [PATCH] ARM: versatile: Fix device_node reference leak in intcp_init_of()
Date: Tue,  8 Dec 2026 14:31:44 +0800
Message-ID: <20261208063144.4106824-1-make_ruc2021@163.com>
X-Mailer: git-send-email 2.43.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CM-TRANSID: _____wDXD+tRpBdralKkNQ--.1519S4
X-Coremail-Antispam: 1Uf129KBjvdXoW7Xw1fAF15GryrXw15ZFyfCrg_yoWDCFgEqF
	s293srJrs5XaySvws3ur4akrZrCw17GFs5KryDAr17CrWSqr1fCr4kZF93C34rJrsFgrn8
	Wa9rWr1ak3W3WjkaLaAFLSUrUUUUjb8apTn2vfkv8UJUUUU8Yxn0WfASr-VFAUDa7-sFnT
	9fnUUvcSsGvfC2KfnxnUUI43ZEXa7sRCdgAUUUUUU==
X-CM-SenderInfo: 5pdnvshuxfjiisr6il2tof0z/xtbC1Brf6msXpFp51AAA3U
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261207_223233_569357_12CC144B 
X-CRM114-Status: UNSURE (   8.81  )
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

cpcon is obtained from of_find_matching_node(), which returns the node
with its refcount incremented. It is needed only for the of_iomap()
call, but is not released, and the early return taken when of_iomap()
fails leaks it as well.

Release the reference once of_iomap() has been called, which covers
both paths.

Found by code review.

Fixes: df36680f1a71 ("ARM: integrator: core module registers from compatible strings")
Cc: stable@vger.kernel.org
Signed-off-by: Ma Ke <make_ruc2021@163.com>
---
 arch/arm/mach-versatile/integrator_cp.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/arch/arm/mach-versatile/integrator_cp.c b/arch/arm/mach-versatile/integrator_cp.c
index 03dfb5f720b7..962d956331f9 100644
--- a/arch/arm/mach-versatile/integrator_cp.c
+++ b/arch/arm/mach-versatile/integrator_cp.c
@@ -120,6 +120,7 @@ static void __init intcp_init_of(void)
 		return;
 
 	intcp_con_base = of_iomap(cpcon, 0);
+	of_node_put(cpcon);
 	if (!intcp_con_base)
 		return;
 
-- 
2.43.0


