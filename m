Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9E62C606A31F
	for <linux-arm-kernel@archiver.kernel.org>; Wed, 30 Dec 2026 01:54:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=YrpHCZM5;
	dkim=pass (2048-bit key) header.d=lucidmail.xyz header.i=@lucidmail.xyz header.a=rsa-sha256 header.s=dkim header.b=cKJmiFWY
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=NyQPBQ5IM8KYOkOhfynsrljCaZFjN5HT0bJvFCqr5F0=; b=YrpHCZM5HRsH6V
	ifia99Jr1mT/ZeY6mISQF1KUUI6u65SE3vPL3EPG23LP2q94gp3DxYPF83AYY/yK0LWsc+WLBYptX
	ipOWgHeeJRzuJ2mMeOarABzhl80ZHpJGdPS6x0baqd7XwZUkcUxjT+PDEXMkZRzjaau9ZGse9HIks
	dNNT4pbZpMsGcsm/m/3UcSNcSLWldb6bb1zaBjYmyH3H9NlSXTGCrUdi03FziKitNxu6vzJ2axPQw
	ZSEDj+Fm3mJnkIbSrrZ9YEay57I1csYCRswo7oFVEosr25rgng/SUZr81AxNgdeZuXqbENhFxiLQe
	JsE/P8vGaz7cfCh4O3ag==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiitR-00000004trL-2veR;
	Wed, 30 Dec 2026 01:54:21 +0000
Received: from mail.lucidmail.xyz ([2a01:4f8:1c1a:5a04::1])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiitL-00000004tni-1vBo
	for linux-arm-kernel@lists.infradead.org;
	Wed, 30 Dec 2026 01:54:18 +0000
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id D405B1780A7;
	Wed, 30 Dec 2026 02:54:12 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=lucidmail.xyz;
	s=dkim; t=1798595653; h=from:subject:date:message-id:to:cc:mime-version:
	 content-transfer-encoding:in-reply-to:references;
	bh=NyQPBQ5IM8KYOkOhfynsrljCaZFjN5HT0bJvFCqr5F0=;
	b=cKJmiFWY3oeWK/wZcZ4ieTCrq87qN9KeXAUxTYVc9clhp5+F860CrejYAxH2fvuD+4pS75
	+vD6wW0COuD+4L4Gk/dtF277MzjJpCh6RVTU8CoR5TWzhlAVnuI0POfOnQccaneLlTKXwg
	c4SUjwg1rkmU6RVbiePBV1cYoY3PFbBkl5kJ5olOZZ7otxKJYuMr2+/snoeSS4Or6Iq80O
	U+173grR6dIDqH/PSvGSzX1JgGEtRJhZiwWPFA99ik6qvhBc5vE3hv0keG2xJPM/jP+eby
	NDuqMtz6CTEeiOxRfpcpWUWqJGxLwKFuGc67CPGU2V1AkxoIEiI1A8bLzzIm/w==
From: Leonard Widler <leow149@lucidmail.xyz>
To: Joerg Roedel <joro@8bytes.org>,
	Will Deacon <will@kernel.org>
Cc: Robin Murphy <robin.murphy@arm.com>,
	Chen-Yu Tsai <wens@kernel.org>,
	Jernej Skrabec <jernej.skrabec@gmail.com>,
	Samuel Holland <samuel@sholland.org>,
	iommu@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org,
	linux-sunxi@lists.linux.dev,
	linux-kernel@vger.kernel.org
Subject: [PATCH 1/2] iommu/sun50i: Fix write protection of read-only mappings
Date: Wed, 30 Dec 2026 02:54:02 +0100
Message-ID: <20261230015403.2105669-2-leow149@lucidmail.xyz>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <20261230015403.2105669-1-leow149@lucidmail.xyz>
References: <20261230015403.2105669-1-leow149@lucidmail.xyz>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Last-TLS-Session-Version: TLSv1.3
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261229_175415_662566_E7E995B4 
X-CRM114-Status: GOOD (  10.61  )
X-Spam-Score: -1.6 (-)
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
X-Spam-Status: No, score=-19.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	FROM_SUSPICIOUS_NTLD,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	T_PDS_OTHER_BAD_TLD,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The permissions of the read-only and the write-only domain are in the same
register. The driver writes it once for each of them, so the second write
clears the bits of the first one. Masters can then write to memory that is
mapped read-only.

Set the bits of both domains in one write.

Fixes: 4100b8c229b3 ("iommu: Add Allwinner H6 IOMMU driver")
Signed-off-by: Leonard Widler <leow149@lucidmail.xyz>
---
 drivers/iommu/sun50i-iommu.c | 5 ++---
 1 file changed, 2 insertions(+), 3 deletions(-)

diff --git a/drivers/iommu/sun50i-iommu.c b/drivers/iommu/sun50i-iommu.c
index 1e157e6b3..14579ae6f 100644
--- a/drivers/iommu/sun50i-iommu.c
+++ b/drivers/iommu/sun50i-iommu.c
@@ -478,15 +478,14 @@ static int sun50i_iommu_enable(struct sun50i_iommu *iommu)
 		    IOMMU_DM_AUT_CTRL_RD_UNAVAIL(SUN50I_IOMMU_ACI_NONE, 5) |
 		    IOMMU_DM_AUT_CTRL_WR_UNAVAIL(SUN50I_IOMMU_ACI_NONE, 5));
 
+	/* The read-only and write-only domains share a register */
 	iommu_write(iommu, IOMMU_DM_AUT_CTRL_REG(SUN50I_IOMMU_ACI_RD),
 		    IOMMU_DM_AUT_CTRL_WR_UNAVAIL(SUN50I_IOMMU_ACI_RD, 0) |
 		    IOMMU_DM_AUT_CTRL_WR_UNAVAIL(SUN50I_IOMMU_ACI_RD, 1) |
 		    IOMMU_DM_AUT_CTRL_WR_UNAVAIL(SUN50I_IOMMU_ACI_RD, 2) |
 		    IOMMU_DM_AUT_CTRL_WR_UNAVAIL(SUN50I_IOMMU_ACI_RD, 3) |
 		    IOMMU_DM_AUT_CTRL_WR_UNAVAIL(SUN50I_IOMMU_ACI_RD, 4) |
-		    IOMMU_DM_AUT_CTRL_WR_UNAVAIL(SUN50I_IOMMU_ACI_RD, 5));
-
-	iommu_write(iommu, IOMMU_DM_AUT_CTRL_REG(SUN50I_IOMMU_ACI_WR),
+		    IOMMU_DM_AUT_CTRL_WR_UNAVAIL(SUN50I_IOMMU_ACI_RD, 5) |
 		    IOMMU_DM_AUT_CTRL_RD_UNAVAIL(SUN50I_IOMMU_ACI_WR, 0) |
 		    IOMMU_DM_AUT_CTRL_RD_UNAVAIL(SUN50I_IOMMU_ACI_WR, 1) |
 		    IOMMU_DM_AUT_CTRL_RD_UNAVAIL(SUN50I_IOMMU_ACI_WR, 2) |
-- 
2.98.0


