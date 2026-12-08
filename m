Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 449F0606A330
	for <linux-arm-kernel@archiver.kernel.org>; Tue,  8 Dec 2026 16:32:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=jLcthXCV;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=fMYaCclp
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=B4LKAmsaIzsUgf2T96lxuxs3rlHQNXY3VdNti8QuF1w=; b=jLcthXCV2wAbTW
	SSOYShfSJv76tEqb5TTA9sFTLJk9Pc/iQ+ZmaEL6fhVtf7YFT0EzOhMiPxLTB+MFDhoMR/lVZm6MF
	W3eb8pCuFfhf4nMbe0vJ7w4cczAcst1boGKhQpto81NAxT/PQIZUfmIcOL4ow1RFsdoHnf/vHJPcf
	zZqC6fYrGeg6DRkMQf2A4KSfM4C2UCAsMhh3jB0c88gy85z2TY6VxX02HJyxQyP1d59VwfqU03kcK
	45hYlsIwkxF5pdENhDvPws0dGL9mVpUybVd4wnxewMi/aPXrKhfLjQP4NJCD96J4/GC8lfcmDLgpZ
	cPT5kFDovs5VMVzn7RVw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xay74-00000009cZ4-0ayk;
	Tue, 08 Dec 2026 16:32:22 +0000
Received: from foss.arm.com ([217.140.110.172])
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xay6V-00000009cMq-1DxE
	for linux-arm-kernel@lists.infradead.org;
	Tue, 08 Dec 2026 16:31:58 +0000
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 0A2D91575;
	Tue,  8 Dec 2026 08:31:44 -0800 (PST)
Received: from e134344.cambridge.arm.com (e134344.arm.com [10.2.212.8])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPA id 131BE3F86F;
	Tue,  8 Dec 2026 08:31:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1796747506; bh=qmmyRtNTDnh92ryDHuPnFgYEvTPdTrWaLsruZlVuzKs=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=fMYaCclpwOmeMuVCD6Y61A9+prYamerlwyRRHZV6SdxQcuGznaGmLHYnkFSlO2XMe
	 WcXx/3tEWUox49QNgH403F6seuuF112ghmTNSmiYoWdHAQQzciuYa7SlH2JJi6J89X
	 XJbgekuwEahyAN8rj4M0yRDLphuPF5ZR6hhJxd7c=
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
	Yin Li <yin.li@oss.qualcomm.com>
Subject: [PATCH 03/10] arm_mpam: Fix the RIS index range check in mpam_ris_create_locked
Date: Tue,  8 Dec 2026 16:31:23 +0000
Message-ID: <20261208163130.1840164-4-ben.horgan@arm.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261208163130.1840164-1-ben.horgan@arm.com>
References: <20261208163130.1840164-1-ben.horgan@arm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261208_083147_394135_FD2181E7 
X-CRM114-Status: GOOD (  10.68  )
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

From: Yin Li <yin.li@oss.qualcomm.com>

The RIS selector field is defined as MPAMCFG_PART_SEL_RIS (bits 27:24),
which is 4 bits wide and gives valid indices 0..15. MPAM_MSC_MAX_NUM_RIS
is defined as 16, so the check should use >= to reject index 16 and
above. The previous > check incorrectly accepted index 16 as valid.

Signed-off-by: Yin Li <yin.li@oss.qualcomm.com>
Reviewed-by: Andre Przywara <andre.przywara@arm.com>
Reviewed-by: Ben Horgan <ben.horgan@arm.com>
Reviewed-by: Srivathsa L Rao <srivathsa.rao@oss.qualcomm.com>
Fixes: 01fb4b822472 ("arm_mpam: Add the class and component structures  for
firmware described ris")
[Horgan: Remove duplicate fixes tag and don't cc stable]
Link: https://patch.msgid.link/20261109-mpam-resctrl-dt-knp-support-v5-1-150335a79381@oss.qualcomm.com
Signed-off-by: Ben Horgan <ben.horgan@arm.com>
---
 drivers/resctrl/mpam_devices.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/resctrl/mpam_devices.c b/drivers/resctrl/mpam_devices.c
index 2f31691b1e4c..eab5ebfd3983 100644
--- a/drivers/resctrl/mpam_devices.c
+++ b/drivers/resctrl/mpam_devices.c
@@ -700,7 +700,7 @@ static int mpam_ris_create_locked(struct mpam_msc *msc, u8 ris_idx,
 
 	lockdep_assert_held(&mpam_list_lock);
 
-	if (ris_idx > MPAM_MSC_MAX_NUM_RIS)
+	if (ris_idx >= MPAM_MSC_MAX_NUM_RIS)
 		return -EINVAL;
 
 	if (test_and_set_bit(ris_idx, &msc->ris_idxs))
-- 
2.43.0


