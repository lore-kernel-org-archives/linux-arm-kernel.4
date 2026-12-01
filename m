Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8C166606A684
	for <linux-arm-kernel@archiver.kernel.org>; Tue,  1 Dec 2026 09:51:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Z/QIYlX+;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=LUsCNlAL;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=h4vUjlzi
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=fhk2wHPbsn0RMNXTqvvgBKtx2D++lnZStvlPiOnvZHo=; b=Z/QIYlX+O6vyGV
	vtTTvKDEh6LdUW4zRjA+R1hjy0/oa8E0lIgBVK/VOemI2bS9nhz2jF28n+G37OL3acsSDMHjDj65T
	8boLNPFzvpHRrnba36+tfJ0NjeTLStOzqzEre/D3uQ1OFOE7GlIYUXyOsyIYT51Z99gBwjJqFhwoM
	GNWyU3ThzjyQshAS2kZ+Q4uImG046YrbJt94ylmhwd4pXWiyoUZFO1Xu9JTBrwXWpMtK4N/NLCKDe
	EZd3WfEu2aPurgLUDlkFl+Fdiq6Z1w8sV9z5enhEZmLRQeehKevF0oLcV174j85AQg+nn9bGgDy+m
	vBgbRHH+sAownRWljdmg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYKJU-00000007Dop-0nuG;
	Tue, 01 Dec 2026 09:38:16 +0000
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYKJR-00000007DnT-092W
	for linux-arm-kernel@lists.infradead.org;
	Tue, 01 Dec 2026 09:38:14 +0000
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B19GAP44156666
	for <linux-arm-kernel@lists.infradead.org>; Tue, 1 Dec 2026 09:38:12 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	fhk2wHPbsn0RMNXTqvvgBKtx2D++lnZStvlPiOnvZHo=; b=LUsCNlALJLi4RIpj
	O/1QopMaF+W8fhmvkMeAkzWKfuH+t3n30hJUFH+FBqv3uJoRR+vQLZGRRN30lsFQ
	NnpoeVA5ndOMH3DbWiajG3iT5RL8ENFrNzs1NX3vTwNQEJxwCB/OIHB90+z25uK5
	gkdQofOjM7kKDAoMNN+YQa5ZVsTcMPyq86u7Ne/TreBbL/GI70YxrEYM8a+FBUxw
	QicFgSjPME26BJmlVjQ1tWtZndO9Xb+ybt5bZ4PWR9uK53XpNSsS70CA+dKVhZRm
	7PpN1JWHqCtEabDr2kcntgMKGyayBY1LDi+etobX5RO12bT9uhGD037i0eubYsx/
	0Xup2A==
Received: from mail-pj1-f69.google.com (mail-pj1-f69.google.com [209.85.216.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j9pts1aug-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-kernel@lists.infradead.org>; Tue, 01 Dec 2026 09:38:12 +0000 (GMT)
Received: by mail-pj1-f69.google.com with SMTP id 98e67ed59e1d1-3b41b099809so9920483a91.1
        for <linux-arm-kernel@lists.infradead.org>; Tue, 01 Dec 2026 01:38:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796117892; x=1796722692; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=fhk2wHPbsn0RMNXTqvvgBKtx2D++lnZStvlPiOnvZHo=;
        b=h4vUjlziDXQgC3YbbWkHQ1yDCMPFzflaFi1Xt0bU1rgEttIjIlHEgZwxiJhcVOWKQv
         mtmmTW7JVpz9XpzKRWGlqFmaDDX9sZyXkaiFN7fC/6cOuzRdy5qUh0nh9SV0Inj5Kh0p
         +bvfFgIP//uPXFRkleLE7z2HWSmRbEJrExc2I+SHZqsZz24KeM02d6aJBMkAq3ywdRHW
         ocJB3umQ2T79RZB7VulbaBOgwuPoQMfBAZZ13wnuO8kPo0ezGFGUU1bWk8iKXaeeUWAf
         Jhq30uHZfAPAdjLHimHiBBMqcHOEx+ydxgurxXgAkPFBJ71Z3fxj+RAAslqYkK/NKWAo
         48Vw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796117892; x=1796722692;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=fhk2wHPbsn0RMNXTqvvgBKtx2D++lnZStvlPiOnvZHo=;
        b=SdxA9oPhHYn38IAGmiIHCJi9/sisqIiUV+NCYPxzgjC9WXvWzNzfIYWh/FnOkzSxn8
         73t+PX48Bhi3W/aQR4FjYzu976850teZ0VULrGwZEFahx8tjspSbNFX+VozlvNYFxXGL
         IwjBKUOPRm+U24vW3FpOiEN88eJtlQBdeLN6dXSP8fYfuMJiAWVTTi6WI1Lx+c/D3h3t
         kyyaT9TLY9OfbE6duwk/9HgzTKmUVnCdPAfuI/dedRHXCoKDMsYT93rFPAjn1yAV7kVn
         2RIDWeli4iek7KgjOgKeUqeB0F38ANjuHN8ZMy8bCgGOEn+I2XnJBO9gfpE3RhTVXfae
         tsuA==
X-Forwarded-Encrypted: i=1; AL+hErHfZeRHPlIvjnz+j60AFbtm4Xil48bm76pF7dSJjG7K7AZmYui+TZxR2SvPhp5GlIb5NVOQK1q1D6ykXtyg/SQw@lists.infradead.org
X-Gm-Message-State: APuU4Z9Hskd0oGuQhToEdbFDMDVUaNyTt6iwlRrsLk03n1i+uBR1Kl1i
	0dpRKH2NUIgeKm9lLwCjwWqQcA9a4GOh9Hd1KfUmiJtpMYJBUn29Hdo/j0ia6ypt09sKIZpznem
	UM8tyblGZWyzIQqViNOpNnTVAvimy72nJxeGn5jNBf+I2xiNHEBw+lSRRzkbWelV/pHos/3+3uJ
	4vDCnzOkU5Lg==
X-Gm-Gg: AZFdTZdcaku0zu1/BHMy+rkcGp7thu789E4uSBfXDOhHwpx4IooSFCnzOzFY8lD4uPe
	wMjBpBUTkPtKwfPYNqFEgyibJZmYR4zQN4mlYzwBa1QDsI8BJa6J9Uz/vj0318Sz3SZFqFEQRui
	jpKh+29ub2AOIfTHAnPgI+VslP7jWlTWikZN9ZAhaiJCdt1YRL3Gppp91KzKcVsjw0ghzToj9qT
	i4RLlp3Fu+tcctKbZFFGqbulAummysn2Un1Ww+er/4fJZU5Qo6cp7H+c8jbP61L4ysVYikNnDos
	WElVO3F//JLpeJNk3VjE7mIbCdPQWOw+hB7h1utUejXNpCIhk05/vJd+UIBVOWACMODts88bh+1
	5mixkge/Mv0hcq03be4R8WCv1dvFg18TZNg1FkjmAsx3Xcb2LaPSy4E+KN3vmBkUCUs2xs+U/Ms
	2nc/2Q7S0=
X-Received: by 2002:a17:90b:3d92:b0:3b4:a63:d581 with SMTP id 98e67ed59e1d1-3b41c7b5de2mr32227739a91.7.1796117891551;
        Tue, 01 Dec 2026 01:38:11 -0800 (PST)
X-Received: by 2002:a17:90b:3d92:b0:3b4:a63:d581 with SMTP id 98e67ed59e1d1-3b41c7b5de2mr32227715a91.7.1796117890965;
        Tue, 01 Dec 2026 01:38:10 -0800 (PST)
Received: from hu-vjitta-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b44b7c6513sm28361475a91.4.2026.12.01.01.38.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 01:38:10 -0800 (PST)
From: Vijayanand Jitta <vijayanand.jitta@oss.qualcomm.com>
Date: Tue, 01 Dec 2026 15:07:11 +0530
Subject: [PATCH v6 1/3] iommu/io-pgtable-arm: Add support for contiguous
 hint bit
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261201-iommu_contig_hint-v6-1-674811c372d5@oss.qualcomm.com>
References: <20261201-iommu_contig_hint-v6-0-674811c372d5@oss.qualcomm.com>
In-Reply-To: <20261201-iommu_contig_hint-v6-0-674811c372d5@oss.qualcomm.com>
To: Will Deacon <will@kernel.org>, Robin Murphy <robin.murphy@arm.com>,
        "Joerg Roedel (AMD)" <joro@8bytes.org>
Cc: linux-arm-msm@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
        iommu@lists.linux.dev, linux-kernel@vger.kernel.org,
        Prakash Gupta <prakash.gupta@oss.qualcomm.com>,
        Vijayanand Jitta <vijayanand.jitta@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796117884; l=9746;
 i=vijayanand.jitta@oss.qualcomm.com; s=20260301; h=from:subject:message-id;
 bh=K4ej9VjMMoRH6qxKBUZRPQhOzZXwm57Cl9QImP5xg+M=;
 b=RZdO0yG5Fe1ggx5faVwXbY8G6qUcvHdwTiRvTEADg/DSIO+UOg9NxKs+aewGdvOx+V2KIQRnn
 +lTNbvxu1LiBUGwKBmeP/qgDHFxXk/Zvi5DSwgcoVgdVNMLhLG1qoEO
X-Developer-Key: i=vijayanand.jitta@oss.qualcomm.com; a=ed25519;
 pk=Lpi7Cs3wHe8KZtqvyci7FTOLzsKpEHKGCaPNZw+1zRI=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDAzOCBTYWx0ZWRfXzU86nwbtqgBc
 uFSzPxI6PznC5ofepApL2CQdgAnz3GzXnvhYwMuUxjbqKYiOixCLGSKiuMJAjr7UqqQxAcarxxD
 pMyivK0w/zdVgwZCbW0rVm7daHPHV4Dio0F0bAsyqsIj94Pzjugu+EjMT7zJ9sYgKxMXJRq0+Pe
 xO/w7Ot1CUX7flIdYAoqvo6D+qhZwdDWqrSLtpOgUL+kzy/EHsOz1l/AZ04XccHub97GuDDI/8F
 OD4+cjjAX4a941nqj47Lc/Ca9OzBEHT53h+K8u6a46MeeIXL1VApkcyHAT7sMbuIIzRzMqTGq+/
 uHLMTL7CQDS44F0eSIj6nu20vOE4TbS4hcqt0PkE56bOU+TJAlt8hj28vsm2NJ+cmclfZflaBcn
 NOdfPpgS3+mTMZ9MoTG5VB7o3zgmB7cizEsa6EEeIIlbs5FdR9B3UUCJ4daKIFwEh7ZSNmIY4OX
 3M8P0fgpkApaMxvRAWg==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDAzOCBTYWx0ZWRfX4UrjiNiU0QRv
 JFhzhY8IGx/O85dT4dkfIqCSAFboBm4KCctWbmzNUltfCmYAIvLhPoeZB3NwTB47x1D6hTWeoBn
 35m4dss1o6YoFz4izHjX297iWBWG/HU=
X-Authority-Analysis: v=2.4 cv=Cqoq4X4D c=1 sm=1 tr=0 ts=6b0e9584 cx=c_pps
 a=vVfyC5vLCtgYJKYeQD43oA==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22
 a=EUspDBNiAAAA:8 a=7CQSdrXTAAAA:8 a=xNxtku1TxUzYbYIa0HgA:9 a=QEXdDO2ut3YA:10
 a=rl5im9kqc5Lf4LNbBjHf:22 a=a-qgeE7W1pNrGK8U0ZQC:22
X-Proofpoint-ORIG-GUID: 7NkVvXfHEGk52FZd7v0RTx_2K1e8bcne
X-Proofpoint-GUID: 7NkVvXfHEGk52FZd7v0RTx_2K1e8bcne
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-01_01,2026-11-30_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 adultscore=0 priorityscore=1501 suspectscore=0 malwarescore=0
 spamscore=0 lowpriorityscore=0 impostorscore=0 bulkscore=0 clxscore=1015
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612010038
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261201_013813_086833_DFA3AD35 
X-CRM114-Status: GOOD (  25.94  )
X-Spam-Score: -2.8 (--)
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

From: Prakash Gupta <prakash.gupta@oss.qualcomm.com>

Add opt-in support for the contiguous hint (CONT) bit in ARM LPAE page
tables. When a naturally aligned, contiguous range is mapped using a
supported effective CONT size, set CONT on every constituent descriptor so
the hardware can combine translations and improve TLB reach.

Advertise effective CONT sizes in pgsize_bitmap only if the caller selects
IO_PGTABLE_QUIRK_ARM_CONT_HINT. The normal IOMMU page-size selection path
can then select those sizes, while io-pgtable-arm expands each request into
its native leaf or block descriptors. This keeps unaudited consumers opted
out.

Dirty tracking updates individual descriptors, but a CONT group requires
identical attributes. Therefore ARM_HD takes precedence and disables the
CONT opt-in.

Suggested-by: Robin Murphy <robin.murphy@arm.com>
Signed-off-by: Vijayanand Jitta <vijayanand.jitta@oss.qualcomm.com>
Signed-off-by: Prakash Gupta <prakash.gupta@oss.qualcomm.com>
---
 drivers/iommu/io-pgtable-arm.c | 120 ++++++++++++++++++++++++++++++++++++++---
 include/linux/io-pgtable.h     |   6 +++
 2 files changed, 119 insertions(+), 7 deletions(-)

diff --git a/drivers/iommu/io-pgtable-arm.c b/drivers/iommu/io-pgtable-arm.c
index 476c0e25631af..333343084d70b 100644
--- a/drivers/iommu/io-pgtable-arm.c
+++ b/drivers/iommu/io-pgtable-arm.c
@@ -86,6 +86,9 @@
 /* Software bit for solving coherency races */
 #define ARM_LPAE_PTE_SW_SYNC		(((arm_lpae_iopte)1) << 55)
 
+/* PTE Contiguous Bit */
+#define ARM_LPAE_PTE_CONT		(((arm_lpae_iopte)1) << 52)
+
 /* Stage-1 PTE */
 #define ARM_LPAE_PTE_AP_UNPRIV		(((arm_lpae_iopte)1) << 6)
 #define ARM_LPAE_PTE_AP_RDONLY_BIT	7
@@ -453,6 +456,49 @@ static arm_lpae_iopte arm_lpae_install_table(arm_lpae_iopte *table,
 	return old;
 }
 
+static int arm_lpae_num_cont(size_t size)
+{
+	switch (size) {
+	case SZ_4K:
+	case SZ_2M:
+		return 16;
+	case SZ_1G:
+		return sizeof(size_t) >= sizeof(u64) ? 16 : 1;
+	case SZ_64K:
+	case SZ_32M:
+		return 32;
+	case SZ_512M:
+		return sizeof(size_t) >= sizeof(u64) ? 32 : 1;
+	case SZ_16K:
+		return 128;
+	default:
+		return 1;
+	}
+}
+
+static bool arm_lpae_cont_size(size_t block_size, int num_cont,
+			       size_t *cont_size)
+{
+	if (num_cont <= 1)
+		return false;
+
+	*cont_size = block_size * num_cont;
+	return true;
+}
+
+static bool arm_lpae_cont_enabled(const struct io_pgtable_cfg *cfg)
+{
+	return cfg->quirks & IO_PGTABLE_QUIRK_ARM_CONT_HINT;
+}
+
+static bool arm_lpae_cont_size_supported(size_t cont_size,
+					 const struct io_pgtable_cfg *cfg)
+{
+	unsigned int shift = ilog2(cont_size);
+
+	return shift < BITS_PER_LONG && shift <= cfg->ias && shift <= cfg->oas;
+}
+
 static int __arm_lpae_map(struct arm_lpae_io_pgtable *data, unsigned long iova,
 			  phys_addr_t paddr, size_t size, size_t pgcount,
 			  arm_lpae_iopte prot, int lvl, arm_lpae_iopte *ptep,
@@ -462,7 +508,15 @@ static int __arm_lpae_map(struct arm_lpae_io_pgtable *data, unsigned long iova,
 	size_t block_size = ARM_LPAE_BLOCK_SIZE(lvl, data);
 	size_t tblsz = ARM_LPAE_GRANULE(data);
 	struct io_pgtable_cfg *cfg = &data->iop.cfg;
-	int ret = 0, num_entries, max_entries, map_idx_start;
+	int ret = 0, num_cont, num_entries, max_entries, map_idx_start;
+
+	num_cont = arm_lpae_num_cont(block_size);
+	if (arm_lpae_cont_enabled(cfg) && num_cont > 1 &&
+	    size == block_size * num_cont) {
+		size = block_size;
+		pgcount *= num_cont;
+		prot |= ARM_LPAE_PTE_CONT;
+	}
 
 	/* Find our entry at the current level */
 	map_idx_start = ARM_LPAE_LVL_IDX(iova, lvl, data);
@@ -660,12 +714,23 @@ static size_t __arm_lpae_unmap(struct arm_lpae_io_pgtable *data,
 {
 	arm_lpae_iopte pte;
 	struct io_pgtable *iop = &data->iop;
+	size_t block_size = ARM_LPAE_BLOCK_SIZE(lvl, data);
+	int num_cont;
 	int i = 0, num_entries, max_entries, unmap_idx_start;
+	bool cont;
 
 	/* Something went horribly wrong and we ran out of page table */
 	if (WARN_ON(lvl == ARM_LPAE_MAX_LEVELS))
 		return 0;
 
+	num_cont = arm_lpae_num_cont(block_size);
+	cont = arm_lpae_cont_enabled(&data->iop.cfg) && num_cont > 1 &&
+	       size == block_size * num_cont;
+	if (cont) {
+		pgcount *= num_cont;
+		size = block_size;
+	}
+
 	unmap_idx_start = ARM_LPAE_LVL_IDX(iova, lvl, data);
 	ptep += unmap_idx_start;
 	pte = READ_ONCE(*ptep);
@@ -681,12 +746,25 @@ static size_t __arm_lpae_unmap(struct arm_lpae_io_pgtable *data,
 
 		/* Find and handle non-leaf entries */
 		for (i = 0; i < num_entries; i++) {
+			int cont_start;
+
 			pte = READ_ONCE(ptep[i]);
 			if (!pte) {
 				WARN_ON(!(data->iop.cfg.quirks & IO_PGTABLE_QUIRK_NO_WARN));
 				break;
 			}
 
+			cont_start = (unmap_idx_start + i) % num_cont;
+			if (!cont && (pte & ARM_LPAE_PTE_CONT) &&
+			    (cont_start || i + num_cont > num_entries)) {
+				WARN_ONCE(true,
+					  "Unmap of a partial CONT IOPTE group is not allowed");
+				break;
+			}
+
+			if (!cont && (pte & ARM_LPAE_PTE_CONT))
+				i += num_cont - 1;
+
 			if (!iopte_leaf(pte, lvl, iop->fmt)) {
 				__arm_lpae_clear_pte(&ptep[i], &iop->cfg, 1);
 
@@ -724,7 +802,8 @@ static size_t arm_lpae_unmap_pages(struct io_pgtable_ops *ops, unsigned long iov
 	arm_lpae_iopte *ptep = data->pgd;
 	long iaext = (s64)iova >> cfg->ias;
 
-	if (WARN_ON(!pgsize || (pgsize & cfg->pgsize_bitmap) != pgsize || !pgcount))
+	if (WARN_ON(!pgsize || (pgsize & cfg->pgsize_bitmap) != pgsize ||
+		    !pgcount || (iova & (pgsize - 1))))
 		return 0;
 
 	if (cfg->quirks & IO_PGTABLE_QUIRK_ARM_TTBR1)
@@ -904,7 +983,7 @@ static int arm_lpae_read_and_clear_dirty(struct io_pgtable_ops *ops,
 	return __arm_lpae_iopte_walk(data, &walk_data, ptep, lvl);
 }
 
-static void arm_lpae_restrict_pgsizes(struct io_pgtable_cfg *cfg)
+static void arm_lpae_adjust_pgsizes(struct io_pgtable_cfg *cfg)
 {
 	unsigned long granule, page_sizes;
 	unsigned int max_addr_bits = 48;
@@ -914,7 +993,8 @@ static void arm_lpae_restrict_pgsizes(struct io_pgtable_cfg *cfg)
 	 * translation regime for a particular granule. Aim to match
 	 * the CPU page size if possible, otherwise prefer smaller sizes.
 	 * While we're at it, restrict the block sizes to match the
-	 * chosen granule.
+	 * chosen granule. CONT sizes are added below as effective
+	 * mapping sizes, not as additional translation granules.
 	 */
 	if (cfg->pgsize_bitmap & PAGE_SIZE)
 		granule = PAGE_SIZE;
@@ -943,8 +1023,25 @@ static void arm_lpae_restrict_pgsizes(struct io_pgtable_cfg *cfg)
 	}
 
 	cfg->pgsize_bitmap &= page_sizes;
+
 	cfg->ias = min(cfg->ias, max_addr_bits);
 	cfg->oas = min(cfg->oas, max_addr_bits);
+
+	if (arm_lpae_cont_enabled(cfg)) {
+		unsigned long sizes = cfg->pgsize_bitmap;
+		unsigned int bit;
+
+		for_each_set_bit(bit, &sizes, BITS_PER_LONG) {
+			size_t size = BIT(bit);
+			int num_cont = arm_lpae_num_cont(size);
+			size_t cont_size;
+
+			if (!arm_lpae_cont_size(size, num_cont, &cont_size))
+				continue;
+			if (arm_lpae_cont_size_supported(cont_size, cfg))
+				cfg->pgsize_bitmap |= cont_size;
+		}
+	}
 }
 
 static struct arm_lpae_io_pgtable *
@@ -953,7 +1050,7 @@ arm_lpae_alloc_pgtable(struct io_pgtable_cfg *cfg)
 	struct arm_lpae_io_pgtable *data;
 	int levels, va_bits, pg_shift;
 
-	arm_lpae_restrict_pgsizes(cfg);
+	arm_lpae_adjust_pgsizes(cfg);
 
 	if (!(cfg->pgsize_bitmap & (SZ_4K | SZ_16K | SZ_64K)))
 		return NULL;
@@ -1001,9 +1098,17 @@ arm_64_lpae_alloc_pgtable_s1(struct io_pgtable_cfg *cfg, void *cookie)
 			    IO_PGTABLE_QUIRK_ARM_TTBR1 |
 			    IO_PGTABLE_QUIRK_ARM_OUTER_WBWA |
 			    IO_PGTABLE_QUIRK_ARM_HD |
-			    IO_PGTABLE_QUIRK_NO_WARN))
+			    IO_PGTABLE_QUIRK_NO_WARN |
+			    IO_PGTABLE_QUIRK_ARM_CONT_HINT))
 		return NULL;
 
+	/*
+	 * Dirty tracking updates AP[2] one PTE at a time, which is incompatible
+	 * with the uniform attributes required by CONT groups.
+	 */
+	if (cfg->quirks & IO_PGTABLE_QUIRK_ARM_HD)
+		cfg->quirks &= ~IO_PGTABLE_QUIRK_ARM_CONT_HINT;
+
 	data = arm_lpae_alloc_pgtable(cfg);
 	if (!data)
 		return NULL;
@@ -1103,7 +1208,8 @@ arm_64_lpae_alloc_pgtable_s2(struct io_pgtable_cfg *cfg, void *cookie)
 	typeof(&cfg->arm_lpae_s2_cfg.vtcr) vtcr = &cfg->arm_lpae_s2_cfg.vtcr;
 
 	if (cfg->quirks & ~(IO_PGTABLE_QUIRK_ARM_S2FWB |
-			    IO_PGTABLE_QUIRK_NO_WARN))
+			    IO_PGTABLE_QUIRK_NO_WARN |
+			    IO_PGTABLE_QUIRK_ARM_CONT_HINT))
 		return NULL;
 
 	data = arm_lpae_alloc_pgtable(cfg);
diff --git a/include/linux/io-pgtable.h b/include/linux/io-pgtable.h
index e19872e37e067..016fc1cf1de9f 100644
--- a/include/linux/io-pgtable.h
+++ b/include/linux/io-pgtable.h
@@ -85,7 +85,12 @@ struct io_pgtable_cfg {
 	 *	attributes set in the TCR for a non-coherent page-table walker.
 	 *
 	 * IO_PGTABLE_QUIRK_ARM_HD: Enables dirty tracking in stage 1 pagetable.
+	 *	Contiguous hints are disabled when this quirk is enabled, since dirty
+	 *	tracking updates individual descriptors while CONT groups require
+	 *	identical attributes.
 	 * IO_PGTABLE_QUIRK_ARM_S2FWB: Use the FWB format for the MemAttrs bits
+	 * IO_PGTABLE_QUIRK_ARM_CONT_HINT: Enable use of the contiguous hint for
+	 *	page-table consumers that have audited support for it.
 	 *
 	 * IO_PGTABLE_QUIRK_NO_WARN: Do not WARN_ON() on conflicting
 	 *	mappings, but silently return -EEXISTS.  Normally an attempt
@@ -103,6 +108,7 @@ struct io_pgtable_cfg {
 	#define IO_PGTABLE_QUIRK_ARM_HD			BIT(7)
 	#define IO_PGTABLE_QUIRK_ARM_S2FWB		BIT(8)
 	#define IO_PGTABLE_QUIRK_NO_WARN		BIT(9)
+	#define IO_PGTABLE_QUIRK_ARM_CONT_HINT		BIT(10)
 	unsigned long			quirks;
 	unsigned long			pgsize_bitmap;
 	unsigned int			ias;

-- 
2.34.1


