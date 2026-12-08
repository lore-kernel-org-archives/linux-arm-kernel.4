Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CD020606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Tue,  8 Dec 2026 14:14:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=jxaSsJRC;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=d83iHo7m
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=VimKZ2WOo+r6WC1UgdoUZuhGQU5PxWVllAIWTPZ/UgU=; b=jxaSsJRCWt7X4ypH7KZGABlLSk
	MIaimMTJuJgkLYXphPqET4U+n1BzUmp+Qhd3BFtVjwirpgVsphYqZpAsAvII7Yl99qwkCdR/sdYCz
	jsxmuuZPbKjF9I67Ltpv7NYKnT0UIQLJDQWEJzWI1e1B7wh7E2XHQXH/UmYcIru1EYNY3hIdLtBDx
	A+ECyv57tdGfa9xRuiN/BrKmJMnNcwPN+0N77Sikjq81rQjaYpQ+3SgE/dXWbWGH0eytm5C2Ahykv
	vuGQNASNwBXoI1wVoH2aww4Chas7UX9zASGYqm1/oL8+WHbLJp2QYxMP6+/hx9VJIcg6OEzhhJ6hN
	i4p2vU2g==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xavxE-00000009Bq9-05ew;
	Tue, 08 Dec 2026 14:14:04 +0000
Received: from foss.arm.com ([217.140.110.172])
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xavww-00000009Bi6-0cAr
	for linux-arm-kernel@lists.infradead.org;
	Tue, 08 Dec 2026 14:13:48 +0000
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id E45611476;
	Tue,  8 Dec 2026 06:13:32 -0800 (PST)
Received: from gentoo-vm (kajpuc01-mac-mini.manchester.arm.com [10.33.9.44])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPA id D13C63F632;
	Tue,  8 Dec 2026 06:13:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1796739215; bh=EotoGhUED+mDb4AqTU3v9le279t7u09ATa6SYV4xtEs=;
	h=From:To:Cc:Subject:Date:From;
	b=d83iHo7mr/u8BZDV2hEoDIZrrHCCdQa8d+Axw2QnNoYmesBHWpNwjyIOwqpqmnrVN
	 zjYxWkNaQQsO2VaD6Tcfn45GYbWNRHJwCNi53IFY7b86vEK3BITvR9qTe4GLhb+g5R
	 2nBfyDPZqwIY7h3QNjhL/3SMOKJ6IN5IHHp4I/gk=
From: Kajetan Puchalski <kajetan.puchalski@arm.com>
To: Marc Zyngier <maz@kernel.org>,
	Oliver Upton <oupton@kernel.org>,
	Fuad Tabba <fuad.tabba@linux.dev>,
	Joey Gouly <joey.gouly@arm.com>,
	Steffen Eiden <seiden@linux.ibm.com>,
	Suzuki K Poulose <suzuki.poulose@arm.com>,
	Zenghui Yu <yuzenghui@huawei.com>,
	Catalin Marinas <catalin.marinas@arm.com>,
	Will Deacon <will@kernel.org>,
	Mark Rutland <mark.rutland@arm.com>
Cc: Kajetan Puchalski <kajetan.puchalski@arm.com>,
	linux-arm-kernel@lists.infradead.org,
	kvmarm@lists.linux.dev
Subject: [PATCH] KVM: arm64: Mark HACR_EL2 as non-VNCR
Date: Tue,  8 Dec 2026 14:12:27 +0000
Message-ID: <20261208141227.696880-2-kajetan.puchalski@arm.com>
X-Mailer: git-send-email 2.56.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261208_061346_280392_BE72FCD1 
X-CRM114-Status: UNSURE (   9.35  )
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
X-Spam-Status: No, score=-19.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

HACR_EL2 is marked as a VNCR register, despite it not having a VNCR slot
and already having a non-VNCR storage slot allocated to it.
This results in the "bad_vncr_trap" path being hit on access.

Fix the register classification by marking it as access_rw.

Fixes: 9b9cce60be85 ("KVM: arm64: nv: Add EL2_REG_VNCR()/EL2_REG_REDIR() sysreg helpers")
Signed-off-by: Kajetan Puchalski <kajetan.puchalski@arm.com>
---
 arch/arm64/kvm/sys_regs.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/arch/arm64/kvm/sys_regs.c b/arch/arm64/kvm/sys_regs.c
index 5555e17a7710..b1736b56ef38 100644
--- a/arch/arm64/kvm/sys_regs.c
+++ b/arch/arm64/kvm/sys_regs.c
@@ -3860,7 +3860,7 @@ static const struct sys_reg_desc sys_reg_descs[] = {
 	EL2_REG_VNCR_FILT(HFGRTR_EL2, fgt_visibility),
 	EL2_REG_VNCR_FILT(HFGWTR_EL2, fgt_visibility),
 	EL2_REG_VNCR(HFGITR_EL2, reset_val, 0),
-	EL2_REG_VNCR(HACR_EL2, reset_val, 0),
+	EL2_REG(HACR_EL2, access_rw, reset_val, 0),
 
 	EL2_REG_FILTERED(ZCR_EL2, access_zcr_el2, reset_val, 0,
 			 sve_el2_visibility),
-- 
2.56.1


