Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C4909606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Tue, 22 Dec 2026 14:19:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=FGVOp3wY;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=dGF3sHsS
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=ukgPhj3C2tMZOfzB82pEVWrci7TEdRid/BzSodYR/n0=; b=FGVOp3wY/r/gTa9tReXz2QB2i/
	obMDwyvtD1pGElJuIzDMq5T1lymD5x8vap6o4uX1OD6IOMM5mlFE3yWuAshovkRFtlT5UwTBxQBhG
	qMDasaBX3Pt7z73whYSG5BXNemLdUVaAizj4vEgJsaA6VgaaJCWP7W8DMNTPOFp7vGfspow2LkjQL
	DCzSKCxghyyHX0Der8UyjZ9zcco4wHYpNzJdirzUJ5mQMjNrm2WFDh68RQLLtJwvECdGCvWrnVGX1
	yNfkNemFsCbdFPd2i5fE3It0Z9OXlFjGMjE0QRY4uEmQXRJvhSCrwBZo/r3bZHfXYmtuzKakjl3eN
	A06mt/IQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xg0hn-0000000AqIX-3QcP;
	Tue, 22 Dec 2026 14:19:07 +0000
Received: from foss.arm.com ([217.140.110.172])
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xg0hk-0000000AqI4-2LRC
	for linux-arm-kernel@lists.infradead.org;
	Tue, 22 Dec 2026 14:19:06 +0000
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 5AE5E152B;
	Tue, 22 Dec 2026 06:19:00 -0800 (PST)
Received: from pluto (usa-sjc-mx-foss1.foss.arm.com [172.31.20.19])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id 364053F628;
	Tue, 22 Dec 2026 06:19:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1797949143; bh=VcxiOksb8rpeMTTNVor9HeSnENeYDYFkBVVvSXTb+Bc=;
	h=From:To:Cc:Subject:Date:From;
	b=dGF3sHsSui8JT+yKs8Buuh8N2iMQwW4yCBrVJx7mlkH3tp7N4mmPeChquPPrj1695
	 sGHKE9dpYu7AgITHbCD3t9AAGig4Q3L9h3dJER+6L8pdUdmdFXMiE0f70vQRKFS2UJ
	 k//+MfKco4xxUjmM7ynuYXQNS8jlpHokVvGviGtA=
From: Cristian Marussi <cristian.marussi@arm.com>
To: linux-kernel@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	arm-scmi@vger.kernel.org
Cc: sudeep.holla@kernel.org,
	philip.radford@arm.com,
	Cristian Marussi <cristian.marussi@arm.com>,
	Liu Weibin <liuwb@xiaopeng.com>
Subject: [PATCH] firmware: arm_scmi: Check reported parent IDs are plausible
Date: Tue, 22 Dec 2026 14:18:44 +0000
Message-ID: <20261222141844.1440799-1-cristian.marussi@arm.com>
X-Mailer: git-send-email 2.54.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261222_061904_815249_51D6EFDB 
X-CRM114-Status: GOOD (  11.96  )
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
X-Spam-Status: No, score=-25.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Add a check to verify that the reported parent IDs are within the set
of plausible clock IDs indexes.

Fixes: 77bbfe607b1d3 ("firmware: arm_scmi: Add support for clock parents")
Reported-by: Liu Weibin <liuwb@xiaopeng.com>
Signed-off-by: Cristian Marussi <cristian.marussi@arm.com>
---
Based on sudeep/for-next/arm_fw/updates [1]:

	commit 26bb8934b09e ("firmware: arm: scmi: Skip ACPI protocols absent from _DSD")

[1]: https://git.kernel.org/pub/scm/linux/kernel/git/sudeep.holla/linux.git/log/?h=for-next/arm_fw/updates
---
 drivers/firmware/arm/scmi/clock.c | 11 +++++++++--
 1 file changed, 9 insertions(+), 2 deletions(-)

diff --git a/drivers/firmware/arm/scmi/clock.c b/drivers/firmware/arm/scmi/clock.c
index fdeb3aa32981..7f1dd56a34bb 100644
--- a/drivers/firmware/arm/scmi/clock.c
+++ b/drivers/firmware/arm/scmi/clock.c
@@ -238,6 +238,7 @@ scmi_clock_protocol_attributes_get(const struct scmi_protocol_handle *ph,
 }
 
 struct scmi_clk_ipriv {
+	struct clock_info *cinfo;
 	struct device *dev;
 	struct scmi_clock_desc *clkd;
 };
@@ -290,10 +291,15 @@ static int iter_clk_possible_parents_process_response(const struct scmi_protocol
 						      void *priv)
 {
 	const struct scmi_msg_resp_clock_possible_parents *r = response;
+	u32 parent = le32_to_cpu(r->possible_parents[st->loop_idx]);
 	struct scmi_clk_ipriv *p = priv;
 
-	p->clkd->info.parents[st->desc_index + st->loop_idx] =
-		le32_to_cpu(r->possible_parents[st->loop_idx]);
+	if (parent >= p->cinfo->num_clocks) {
+		dev_err(p->dev, "Discovered out of range parent with ID %u\n", parent);
+		return -EPROTO;
+	}
+
+	p->clkd->info.parents[st->desc_index + st->loop_idx] = parent;
 
 	/* Count only effectively discovered parents */
 	p->clkd->info.num_parents++;
@@ -313,6 +319,7 @@ static int scmi_clock_possible_parents(const struct scmi_protocol_handle *ph,
 	struct scmi_clk_ipriv ppriv = {
 		.clkd = clkd,
 		.dev = ph->dev,
+		.cinfo = cinfo,
 	};
 	void *iter;
 
-- 
2.54.0


