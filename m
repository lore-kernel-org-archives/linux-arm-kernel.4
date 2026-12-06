Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A993E606A322
	for <linux-arm-kernel@archiver.kernel.org>; Sun,  6 Dec 2026 20:07:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=2vfeYtaT;
	dkim=pass (4096-bit key) header.d=alien8.de header.i=@alien8.de header.a=rsa-sha256 header.s=alien8 header.b=V7aFt4ni
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=ibO1KLSVp0TV2Nte6DHk/vbvBTopAQHp5jYdzVqmnHQ=; b=2vfeYtaT7iNGI2v5ASRNmdvQv6
	dGHIQwsPMOQViDQCG1pQZ0UF58BIpJM+FtF6OBDZSD9a/Se4U1I6jdy2NvFnvwrpYIua52opMNNq5
	d7/2pjwRXiQxo+1CpFmxnNhxb664//tLDWf1JnNB5uSleVBZN36uQ4kp0p+l8iweVx/r8P4/2wwmS
	F0pLJm+lRMdnGq1x2eQlDrb4RnolYQ2+DHggPwmKs5BcVDQ/al6/EOwXSEVem9PVY8jduUsVmzs+4
	WSmhDHEPdi5Et+IJoyEoM0COp0UU5XIM7zifelVU4ASY9rFO0jNDI9iq1f/XkMDfPq0v78JR2VIT7
	E7bCMORA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaIWD-000000041n1-0lAK;
	Sun, 06 Dec 2026 20:07:33 +0000
Received: from mail.alien8.de ([65.109.113.108])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaIWA-000000041md-0Y9d
	for linux-arm-kernel@lists.infradead.org;
	Sun, 06 Dec 2026 20:07:32 +0000
Received: from localhost (localhost.localdomain [127.0.0.1])
	by mail.alien8.de (SuperMail on ZX Spectrum 128k) with ESMTP id AA03240E023A;
	Sun,  6 Dec 2026 20:07:22 +0000 (UTC)
X-Virus-Scanned: Debian amavisd-new at mail.alien8.de
Authentication-Results: mail.alien8.de (amavisd-new); dkim=pass (4096-bit key)
	header.d=alien8.de
Received: from mail.alien8.de ([127.0.0.1])
	by localhost (mail.alien8.de [127.0.0.1]) (amavisd-new, port 10026)
	with ESMTP id kuFrBS4PxkaY; Sun,  6 Dec 2026 20:07:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=alien8.de; s=alien8;
	t=1796587638; bh=ibO1KLSVp0TV2Nte6DHk/vbvBTopAQHp5jYdzVqmnHQ=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:From;
	b=V7aFt4niUNXnbsjYGsLz/yvqxO3Itgrmq0F12dV4TwK06EkDfJ0K/G6HP/iF7pNnf
	 nOyawU2Ey7yao9FPk/XUWyuP9LapRBDbt8Bx+rOk33L57PlmKVeug/bOxrzXTCvD4p
	 y9lVOLMGa4Q7ttVN0HfYe7bqfeooCMX692o9O0NTFvx5VbiF4JAAR1PCiYW07cKZ9c
	 BvaZvvRTKfwxqUVmaSrWqqSmPJ892QMTJYtn2SZcTYTlKoJjIpZ8X0SGnADr2YNdI4
	 eN6vponWVytsWHO3Pq09VBhmngGHwQUp7RXAZ3eQUTXlP/OKFbD8tQgKlh0T9u148x
	 DYEENDOm9NGuu8+Vjj9kFP/9wUTLoxVUVyJQ1ofx+xxYrf0zibB9/DqjWlez4PGFkE
	 McTuKQH7hjs1nnxzdWKzGFFjzfNmYoAaOSGcffLJS0pl8NDfzeNLtYFoRlkJmweL6+
	 FU43NN3V3tNcIgdyyFfH+fRDCc7TkMOXtHXR1UagR2vcwJDXwTguIqgIMCIuy1TNNV
	 a4611i8jBsfjyyGZEKtt0hxixMSmJkqzYRiPhGFjCT+67cghe/XdOgcJ+89sFn12GG
	 Xsz7K9t2aLcufcVw0qfZL11ilMmQcQGf9ernCBZfLmXLlbSonQfwiklzQHhbAnKO4E
	 nzxZYECNUZCLTzFmApGb7F0A=
Received: from stx.tnic (unknown [IPv6:2600:1700:38ca:c00::2b])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (P-256) server-signature ECDSA (P-256) server-digest SHA256)
	(No client certificate requested)
	by mail.alien8.de (SuperMail on ZX Spectrum 128k) with ESMTPSA id 4C96440E01B5;
	Sun,  6 Dec 2026 20:07:04 +0000 (UTC)
Date: Sun, 6 Dec 2026 12:07:01 -0800
From: Borislav Petkov <bp@alien8.de>
To: Ryan Chen <ryan_chen@aspeedtech.com>
Cc: Stefan Schaeckeler <sschaeck@cisco.com>, Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>, Joel Stanley <joel@jms.id.au>,
	Andrew Jeffery <andrew@codeconstruct.com.au>,
	Tony Luck <tony.luck@intel.com>,
	Billy Tsai <billy_tsai@aspeedtech.com>, devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org, linux-aspeed@lists.ozlabs.org,
	linux-kernel@vger.kernel.org, linux-edac@vger.kernel.org
Subject: Re: [PATCH v8 06/10] EDAC/aspeed: Allow reporting an error without
 an address
Message-ID: <20261206200701.GCaxXAZcRS625bMHbj@fat_crate.local>
References: <20261205-edac-v8-0-8a27981a6053@aspeedtech.com>
 <20261205-edac-v8-6-8a27981a6053@aspeedtech.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <20261205-edac-v8-6-8a27981a6053@aspeedtech.com>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261206_120730_355920_ABFCB6E8 
X-CRM114-Status: GOOD (  19.37  )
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
X-Spam-Status: No, score=-16.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Sat, Dec 05, 2026 at 08:53:38AM +0800, Ryan Chen wrote:
> Prepare for the AST2700, which has only one failure address register
> for both corrected and uncorrected errors. When both happen at once,
> one of them has to be reported without an address.
> 
> Signed-off-by: Ryan Chen <ryan_chen@aspeedtech.com>
> ---
>  drivers/edac/aspeed_edac.c | 38 +++++++++++++++++++++++---------------
>  1 file changed, 23 insertions(+), 15 deletions(-)

Does that work too?

diff --git a/drivers/edac/aspeed_edac.c b/drivers/edac/aspeed_edac.c
index bc5f4b22f2fd..257d9d50cdf6 100644
--- a/drivers/edac/aspeed_edac.c
+++ b/drivers/edac/aspeed_edac.c
@@ -39,6 +39,12 @@ struct aspeed_mc {
 	enum mem_type dram_type[2];
 	unsigned long mtype_cap;
 	bool unlock_needed;
+
+	/*
+	 * Chip has a single error address register so on multiple-error
+	 * reports only one address can be reported.
+	 */
+	bool single_addr_reg;
 	irqreturn_t (*irq_handler)(int irq, void *arg);
 	void (*set_irq)(struct driver_priv *priv, bool enable);
 };
@@ -78,6 +84,8 @@ static void mcr_update_bits(struct driver_priv *priv, u32 reg, u32 mask,
 static void count_rec(struct mem_ctl_info *mci, u8 rec_cnt, u32 rec_addr)
 {
 	struct csrow_info *csrow = mci->csrows[0];
+	struct driver_priv *priv = mci->pvt_info;
+	const struct aspeed_mc *mc = priv->mc;
 	u32 page, offset, syndrome;
 
 	if (!rec_cnt)
@@ -85,16 +93,20 @@ static void count_rec(struct mem_ctl_info *mci, u8 rec_cnt, u32 rec_addr)
 
 	/* report first few errors (if there are) */
 	/* note: no addresses are recorded */
-	if (rec_cnt > 1) {
+	if (rec_cnt > 1 || mc->single_addr_reg) {
 		/* page, offset and syndrome are not available */
 		page = 0;
 		offset = 0;
 		syndrome = 0;
-		edac_mc_handle_error(HW_EVENT_ERR_CORRECTED, mci, rec_cnt-1,
+		edac_mc_handle_error(HW_EVENT_ERR_CORRECTED, mci,
+				     !mc->single_addr_reg ? rec_cnt - 1 : rec_cnt,
 				     page, offset, syndrome, 0, 0, -1,
 				     "address(es) not available", "");
 	}
 
+	if (mc->single_addr_reg)
+		return;
+
 	/* report last error */
 	/* note: rec_addr is the last recoverable error addr */
 	page = rec_addr >> PAGE_SHIFT;
@@ -106,10 +118,11 @@ static void count_rec(struct mem_ctl_info *mci, u8 rec_cnt, u32 rec_addr)
 			     0, 0, -1, "", "");
 }
 
-static void count_un_rec(struct mem_ctl_info *mci, u8 un_rec_cnt,
-			 u32 un_rec_addr)
+static void count_un_rec(struct mem_ctl_info *mci, u8 un_rec_cnt, u32 un_rec_addr)
 {
 	struct csrow_info *csrow = mci->csrows[0];
+	struct driver_priv *priv = mci->pvt_info;
+	const struct aspeed_mc *mc = priv->mc;
 	u32 page, offset, syndrome;
 
 	if (!un_rec_cnt)
@@ -117,22 +130,25 @@ static void count_un_rec(struct mem_ctl_info *mci, u8 un_rec_cnt,
 
 	/* report 1. error */
 	/* note: un_rec_addr is the first unrecoverable error addr */
-	page = un_rec_addr >> PAGE_SHIFT;
-	offset = un_rec_addr & ~PAGE_MASK;
-	/* syndrome is not available */
-	syndrome = 0;
-	edac_mc_handle_error(HW_EVENT_ERR_UNCORRECTED, mci, 1,
-			     csrow->first_page + page, offset, syndrome,
-			     0, 0, -1, "", "");
+	if (!mc->single_addr_reg) {
+		page = un_rec_addr >> PAGE_SHIFT;
+		offset = un_rec_addr & ~PAGE_MASK;
+		/* syndrome is not available */
+		syndrome = 0;
+		edac_mc_handle_error(HW_EVENT_ERR_UNCORRECTED, mci, 1,
+				     csrow->first_page + page, offset, syndrome,
+				     0, 0, -1, "", "");
+	}
 
 	/* report further errors (if there are) */
 	/* note: no addresses are recorded */
-	if (un_rec_cnt > 1) {
+	if (un_rec_cnt > 1 || mc->single_addr_reg) {
 		/* page, offset and syndrome are not available */
 		page = 0;
 		offset = 0;
 		syndrome = 0;
-		edac_mc_handle_error(HW_EVENT_ERR_UNCORRECTED, mci, un_rec_cnt-1,
+		edac_mc_handle_error(HW_EVENT_ERR_UNCORRECTED, mci,
+				     !mc->single_addr_reg ? un_rec_cnt - 1 : un_rec_cnt,
 				     page, offset, syndrome, 0, 0, -1,
 				     "address(es) not available", "");
 	}

-- 
Regards/Gruss,
    Boris.

https://people.kernel.org/tglx/notes-about-netiquette

