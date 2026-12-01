Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2EC89606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Tue,  1 Dec 2026 09:38:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Tju/VbH1;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=CkwVKZz4;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=S/iW0UGi
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=kxbgaat70hPuqDFMx7YXYMOCjpoTMBga+BNhgoo86iE=; b=Tju/VbH1twoix1
	zYC12AEQOcA5aAVCXbr+TKTdKQdiQCH0ycAGmxNISsNU/pEkPWgwZQPSv2KUDL/OzTrz7Y6IEdBZ1
	mEeSgpMMK9B253JdYgLdEndey9DJF+2DFryVN26jn1cJ6SErV8MJoURFqUNzc55HnoM1J9u6xZHoS
	6VKoNJhWHY1ZBTZACag1CB5ab0agpsqm2K4CzULTd/TMMrRbeIsBrmNUO+4QLhMkF6R48YF6wfjYi
	oJ8rAhps4ix4rotIiyM8NDhxXd7ATIELa0fvQDR18RTO2Oes5+d5gHDpGmXBlISu1lHTPkJCSI5CF
	nRUI5ZdyTCSiba4iLwUg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYKJc-00000007DwD-1AiP;
	Tue, 01 Dec 2026 09:38:24 +0000
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYKJX-00000007Ds2-0nPn
	for linux-arm-kernel@lists.infradead.org;
	Tue, 01 Dec 2026 09:38:22 +0000
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B19N8gb4156881
	for <linux-arm-kernel@lists.infradead.org>; Tue, 1 Dec 2026 09:38:18 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	kxbgaat70hPuqDFMx7YXYMOCjpoTMBga+BNhgoo86iE=; b=CkwVKZz4+iSLr1jP
	t77zjiHEjlQwIw09U+2UG/PQTw2PSZSDG5IOlep2hgxBjWzT8+EGKS0JlRhz4i2U
	/7nTGMUwhae+ni68kqF7OVEytcbHs3xZNg8jTiIkBAQ/TpCo9VJifKxFjWdJYKD6
	1b1DpOzwK+G9CxTYQR2HvzKSfkbFuDg6XeCUwLnExqkm8BhCGBnNqgt68QqezOPM
	g8gVrwUUD4fajQSMg2DrXIUWmdaCjoL3K0L0YZ0VhOO3V5SZfh2yKBwOCI7VDiL/
	ecg2ZGeh0CM5CkDJZf5VApavsPwUbABRQXMU+Z0bWis7+aU0Nb05rQyNuW99ubTG
	CGCzCw==
Received: from mail-pj1-f71.google.com (mail-pj1-f71.google.com [209.85.216.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j9pts1auy-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-kernel@lists.infradead.org>; Tue, 01 Dec 2026 09:38:18 +0000 (GMT)
Received: by mail-pj1-f71.google.com with SMTP id 98e67ed59e1d1-3b5a5c05993so357806a91.3
        for <linux-arm-kernel@lists.infradead.org>; Tue, 01 Dec 2026 01:38:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796117898; x=1796722698; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=kxbgaat70hPuqDFMx7YXYMOCjpoTMBga+BNhgoo86iE=;
        b=S/iW0UGilir0060TeKatZtZbTpDDxeoEFgxhBGhm9hKpWpeDaoGpdYVo75L55OXF8e
         rEy4Ft3vuCptEmahN+RqCp3sLSCuPGDeJMZZw8QZ+q4HD2pKbGkP6xRCZd0V1wCqLymd
         cwLIuJK/qvp7gCwDBBFOcjdafFdB7viObzbr6kQLcCfNKM87g2frtiF9DuLSObydugfV
         Kfi9FQ++zTfMAeOQ/VN4lxsbcxWKhqYh3eAnGztvfixbizuOLQ2lDUShxFYHyvbZ4bH7
         gDphgRthMxGTAD1SiyhPypXVfJBnKaRvHTjrdHaOqDumOUJwtIoiBLUL14z5glGGrZVr
         ftAQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796117898; x=1796722698;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=kxbgaat70hPuqDFMx7YXYMOCjpoTMBga+BNhgoo86iE=;
        b=tkl5KKhYLfdy9TsIZNrIkTcUxCnM5NwtROb9XNcl97PPFAXXPh3ydQOma9DAA8v+3H
         I3qlIP51D04IktYnpx99/SpATtmlvkRv3oO1MwtaqVS6zMnJOaKEwL+XkeN8JBDtXwQF
         KF5cXIbO1o8WdAuZGkzOBJyUeUeVBTVy8hvo4Tn9o0AzQcaUdv7X3PCQf3EPTnoE3BHa
         v47u14gumVi2sn3uj5LaGqxTCBISdqhCf/DkPKENNNfCUqVnbWlU7sJymvoXQ0ZsFzKX
         n1n17fmEeWAgH/xS0GkqooPr3oRiZNpbSbUkIhsIN7jjWYIoGMnQcloNLk743EeKu/G4
         9Lvg==
X-Forwarded-Encrypted: i=1; AL+hErF1Ax/HAvPru78naYk8fhoiu2nwtyPuquQvjfvIv3EMFRLxyg2y9menrmmoAxrHo6Nsoqtd5G91uB/G1hljnArF@lists.infradead.org
X-Gm-Message-State: APuU4Z+75IuwndZFqwD7+GPLQjb3R0OoXsXUXy1YZ7K0iba0dRvY6vBm
	BQZ4rDCxfJzIvQlVuqHMDvoU4lUn+erC4LIi1A4Loz7x/So50pLsn6N4Udn+Xd7X7KGsjQA+tck
	CT+vNGVH3NFIAJs6VheN4nnZKx2ZfNXqBhrC5T8LbwDjN3j5+8Khux+65nF/wyHvEVr6rPL8Oic
	c2ClkWZ+aK6g==
X-Gm-Gg: AZFdTZd+LyuN5hzOaxwFGxTeBBdZpJxU0pEhDmt409w3Yq+fS/Cs+SKC0yH6q/9f+3p
	A1yUfOtJodJFK55VpWOEk421KiTQgd79YcKKnTKgMBDGNMgpBI0WM353y0mYCV0WLWtjczxmL5J
	8qfjPC7zGScG7rL256CDFoDaMIZUdKYoYneJQTtquVFXKtnHtk8OIk9CCQbs9rebtPUfZw3lomL
	939oBOZuvQX70kvcObX+/PHZ/v6PjC4NGQUEfnDoY5JhsoFEZwI5Ezq0VF/7g8gSBbAdpyyo+Xi
	UUCPjXIrdZ35Fh5va1nm4pjnHfMm1KgTC5AYgM48+tTHU5VgRqlsx5QFmO+6THswt6dsKWaS97g
	mTLhiAOKAsdgfuseDEsHq+yoTvOTR9zT7JAps16D6OKK+ov0jkDrgLeBUTjThyEmvrawxcsBEXW
	2kVif+Szc=
X-Received: by 2002:a17:90b:1d03:b0:3ae:898e:a123 with SMTP id 98e67ed59e1d1-3b41c8ff729mr37621192a91.14.1796117897962;
        Tue, 01 Dec 2026 01:38:17 -0800 (PST)
X-Received: by 2002:a17:90b:1d03:b0:3ae:898e:a123 with SMTP id 98e67ed59e1d1-3b41c8ff729mr37621171a91.14.1796117897499;
        Tue, 01 Dec 2026 01:38:17 -0800 (PST)
Received: from hu-vjitta-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b44b7c6513sm28361475a91.4.2026.12.01.01.38.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 01:38:17 -0800 (PST)
From: Vijayanand Jitta <vijayanand.jitta@oss.qualcomm.com>
Date: Tue, 01 Dec 2026 15:07:13 +0530
Subject: [PATCH v6 3/3] iommu/arm-smmu-v3: Enable contiguous hints for LPAE
 page tables
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261201-iommu_contig_hint-v6-3-674811c372d5@oss.qualcomm.com>
References: <20261201-iommu_contig_hint-v6-0-674811c372d5@oss.qualcomm.com>
In-Reply-To: <20261201-iommu_contig_hint-v6-0-674811c372d5@oss.qualcomm.com>
To: Will Deacon <will@kernel.org>, Robin Murphy <robin.murphy@arm.com>,
        "Joerg Roedel (AMD)" <joro@8bytes.org>
Cc: linux-arm-msm@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
        iommu@lists.linux.dev, linux-kernel@vger.kernel.org,
        Vijayanand Jitta <vijayanand.jitta@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796117884; l=1056;
 i=vijayanand.jitta@oss.qualcomm.com; s=20260301; h=from:subject:message-id;
 bh=swQyxh9Z1tLhZzHTiZ70b5IMu0koRMw/89ymn/Kr+10=;
 b=hzpB6uu4vKf8cqnkqE6AbcaWCch1VdduyhC2pKqiEBg0+dQcEK84GzLL3XQp9RZGfPvPWdEqY
 CIA60YByqTIBzOd9ynB4C0MH4sc8LSt06WVCvzqfvvnIrYY6+6GRQUF
X-Developer-Key: i=vijayanand.jitta@oss.qualcomm.com; a=ed25519;
 pk=Lpi7Cs3wHe8KZtqvyci7FTOLzsKpEHKGCaPNZw+1zRI=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDAzOCBTYWx0ZWRfX25JrNEscAXtG
 X39lUfOY7gyFN7IvkaTo5P3lbcNuPhR4fL5BklmxmLq3xwakVrfnbyaYC0+AaSb6rM5MakVPQiB
 OdjETQd+OF7imdTKKqsesyjfnT7gK/8GamHNPZHmeoTXz6E4x4Cp5G5gH9raT23LK/OoJN32Fk2
 u5kuE+Nwgo+XfZ5w1yec/6U9+TDr4pkQWrCGX9tLWqEU1QzM5yztaHqh34vTg8pJMm8tsMyqlAb
 iqpOfyema9jnUzzWRAebnR3usGgnRnWkQuveVu51I1sCgQYxfMTTG64U8DNhYbfcnktEaqYcR41
 CYOnMoFWQuwbmHgtdc1d1h8OfaOBCiQ/pVO9FL+2AIDc5Bc5qEd36BSLrbrmz9pncVDnwc9YA0p
 IX7dpeFxIHDGrUdBAML8urwQFglTYE8rWUXAzYiUGIxUutGCGiiIowEPshOGnwxeACQoiPsA+37
 HJsyBI5m8twNBBns5Tw==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDAzOCBTYWx0ZWRfX3z5Q+JImb2+G
 s7NPiAa4kVo6SMX6K0BpyMZXQ8oLs6Qh2xLVmTD/xfKJtEpqeXCGzaLnpc0HkiVQ5zOroTlYFyJ
 ylgvHQ4vc4zjfhwL9RWh7CaR6oHLb00=
X-Authority-Analysis: v=2.4 cv=Cqoq4X4D c=1 sm=1 tr=0 ts=6b0e958a cx=c_pps
 a=UNFcQwm+pnOIJct1K4W+Mw==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22
 a=EUspDBNiAAAA:8 a=683lo2W1wTzxAyp6ci4A:9 a=QEXdDO2ut3YA:10
 a=uKXjsCUrEbL0IQVhDsJ9:22
X-Proofpoint-ORIG-GUID: owTV8rR0aZW_PdhPTEwCt-xZr0oBrQsY
X-Proofpoint-GUID: owTV8rR0aZW_PdhPTEwCt-xZr0oBrQsY
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-01_01,2026-11-30_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 adultscore=0 priorityscore=1501 suspectscore=0 malwarescore=0
 spamscore=0 lowpriorityscore=0 impostorscore=0 bulkscore=0 clxscore=1015
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612010038
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261201_013820_223264_40D6446D 
X-CRM114-Status: GOOD (  13.94  )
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

Enable the ARM LPAE contiguous hint for SMMUv3 stage-1 and stage-2
page tables. The LPAE allocator derives the effective CONT mapping sizes
and publishes them in the domain page-size bitmap.

Dirty-tracking stage-1 domains also request the feature, but the LPAE
allocator gives ARM_HD precedence and disables contiguous hints there.

Signed-off-by: Vijayanand Jitta <vijayanand.jitta@oss.qualcomm.com>
---
 drivers/iommu/arm/arm-smmu-v3/arm-smmu-v3.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/drivers/iommu/arm/arm-smmu-v3/arm-smmu-v3.c b/drivers/iommu/arm/arm-smmu-v3/arm-smmu-v3.c
index 5732f3ba0122d..2126e91244e8b 100644
--- a/drivers/iommu/arm/arm-smmu-v3/arm-smmu-v3.c
+++ b/drivers/iommu/arm/arm-smmu-v3/arm-smmu-v3.c
@@ -2928,6 +2928,8 @@ static int arm_smmu_domain_finalise(struct arm_smmu_domain *smmu_domain,
 		return -EINVAL;
 	}
 
+	pgtbl_cfg.quirks |= IO_PGTABLE_QUIRK_ARM_CONT_HINT;
+
 	pgtbl_ops = alloc_io_pgtable_ops(fmt, &pgtbl_cfg, smmu_domain);
 	if (!pgtbl_ops)
 		return -ENOMEM;

-- 
2.34.1


