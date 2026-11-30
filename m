Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D7941606A32C
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 30 Nov 2026 17:34:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=ONvDgSDo;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JhZHuSCV
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=O+Lz181Zp5wxzBHu6mQfPZ4aEHM4lwd8x8ab1ON17cQ=; b=ONvDgSDo+H4W2X
	lK1jDMoCYMbdKkiPlvKpisCmXaWf+n72SSWa4NSJUv1vDwdMMZyScbWvuRZEM+QbIxOVcSCl3E0pc
	CjL/7+p/tJy2HUCKJARd8yYrouLCHfPRO6l3P4q7pga4s/G8D5d/6XYVs2YUSKPtsdsUKlwX1bKTE
	5bil3fskXDRCS74VzriOiLsdhREoiGYI/dUAwH3nnsx+hUWoBmXwSxsH8lPrnFV7YwkGNs0yPnyur
	luQvscLTN1dIpduMG/QlkP7hv7HLzkxN1XhR9KsX3mSuxgV0d4UAwiQ4HdJxtRwL4DH0KtjPn3hjq
	vH1kYq6B1plQS8TtsHHg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xY4TC-00000005I6e-2dlS;
	Mon, 30 Nov 2026 16:43:14 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xY4T4-00000005I48-2FNV
	for linux-arm-kernel@lists.infradead.org;
	Mon, 30 Nov 2026 16:43:06 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id A5E1B620B4;
	Mon, 30 Nov 2026 16:43:05 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7FC431F00898;
	Mon, 30 Nov 2026 16:43:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796056985;
	bh=O+Lz181Zp5wxzBHu6mQfPZ4aEHM4lwd8x8ab1ON17cQ=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=JhZHuSCVT1lwfC2ArdiQGryNKUd2hB3ZRP5NRn9lQWgrKearrM97SA9SraX3ZVgTu
	 RsA0B8tYVqvPgoUuMBNrEzZQFjTInbn5nGkkogBSdAKtrqPatF37yOdbReKGr+bziD
	 N6zsIgaK/7f/4kkITmDphTDTaDj48hzWuB522xKtOTRAxCb0G7B2/KGhIkIATOTSDH
	 rZEYydCFagd+ZWiRDSP9d8QsCbw3lGChsKiWVgd63mdG1BqZjDRr79Bq4SzW5osACE
	 HYrT0lA0nd5nMb1UONH09ENbtRjpnD4nFtQ1irxAC4QREqihyERHUPdEKd7X7oIs+e
	 mFbYV+TGx+pEA==
From: Mark Brown <broonie@kernel.org>
Date: Mon, 30 Nov 2026 16:35:42 +0000
Subject: [PATCH v22 01/16] arm64/gcs: Ensure FGTs for EL1 GCS instructions
 are disabled
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261130-arm64-gcs-v22-1-80454edf47ea@kernel.org>
References: <20261130-arm64-gcs-v22-0-80454edf47ea@kernel.org>
In-Reply-To: <20261130-arm64-gcs-v22-0-80454edf47ea@kernel.org>
To: Catalin Marinas <catalin.marinas@arm.com>, 
 Will Deacon <will@kernel.org>, Marc Zyngier <maz@kernel.org>, 
 Joey Gouly <joey.gouly@arm.com>, Suzuki K Poulose <suzuki.poulose@arm.com>, 
 Shuah Khan <shuah@kernel.org>, Oliver Upton <oupton@kernel.org>, 
 Fuad Tabba <fuad.tabba@linux.dev>
Cc: Peter Maydell <peter.maydell@linaro.org>, 
 Leonardo Bras <leo.bras@arm.com>, Wei-Lin Chang <weilin.chang@arm.com>, 
 Yao Yuan <yaoyuan@linux.alibaba.com>, linux-arm-kernel@lists.infradead.org, 
 linux-doc@vger.kernel.org, kvmarm@lists.linux.dev, 
 linux-kselftest@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Mark Brown <broonie@kernel.org>, "Lorenzo Stoakes (ARM)" <ljs@kernel.org>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=1006; i=broonie@kernel.org;
 h=from:subject:message-id; bh=ZD7V3+h3JH717VCxhup1bRYNNV1b52cEdPkdhqqVbUE=;
 b=owGbwMvMwCWm/754w+YLFp2Mp9WSGLJ5l7cHrhQxVo05lCmZ8/7sdfsW9z1eP85cUc/iXbMj7
 y7/loDTHaUsDGJcDLJiiixxWdwv60ter+E7uLANZg4rE8gQBi5OAZhI0SGGP9x87ClhWzqOvry4
 0NUkevqS3HTBv87iXwxtl1zds8w/yZCRocEmL9UxsVlORYf9a8cLpgt/QgNuhRnlzc6NjCkvWSL
 BBAA=
X-Developer-Key: i=broonie@kernel.org; a=openpgp;
 fpr=3F2568AAC26998F9E813A1C5C3F436CA30F5D8EB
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
X-Spam-Status: No, score=-18.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The initial EL2 setup for GCS did not include disabling of EL1 usage of
GCS instructions, also disable these traps.

Fixes: ff5181d8a2a8 ("arm64/gcs: Provide basic EL2 setup to allow GCS usage at EL0 and EL1")
Reviewed-by: Leonardo Bras <leo.bras@arm.com>
Reviewed-by: Lorenzo Stoakes (ARM) <ljs@kernel.org>
Signed-off-by: Mark Brown <broonie@kernel.org>
---
 arch/arm64/include/asm/el2_setup.h | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/arch/arm64/include/asm/el2_setup.h b/arch/arm64/include/asm/el2_setup.h
index 12a500181291..93ad6913ac80 100644
--- a/arch/arm64/include/asm/el2_setup.h
+++ b/arch/arm64/include/asm/el2_setup.h
@@ -393,6 +393,11 @@
 	orr	x0, x0, #HFGRTR_EL2_nGCS_EL1_MASK
 	orr	x0, x0, #HFGRTR_EL2_nGCS_EL0_MASK
 
+	/* Disable traps of GCS instructions at EL1 */
+	orr	x2, x2, #HFGITR_EL2_nGCSEPP_MASK
+	orr	x2, x2, #HFGITR_EL2_nGCSSTR_EL1_MASK
+	orr	x2, x2, #HFGITR_EL2_nGCSPUSHM_EL1_MASK
+
 .Lskip_gce_fgt_\@:
 
 .Lset_fgt_\@:

-- 
2.47.3


