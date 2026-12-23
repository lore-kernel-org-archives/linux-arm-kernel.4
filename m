Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8A4FD606A333
	for <linux-arm-kernel@archiver.kernel.org>; Wed, 23 Dec 2026 00:18:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=tNC/Bt36;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=lgWQ3wRk;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=WT3gpLpL
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=dDSgkHv7ziXnWf9W3hsBUG6LiA5Wl6GDRHpOm23Xh8Q=; b=tNC/Bt36AWxfWW
	+e8Ke4ih5AyYMDDlAkN4LkaFT4ot2xkS/Bg+JCtGAm2Kf92AhYEFCMzBazsGNsLGusRkNyC4QYQYJ
	SvLbKNDPjAaeBBfCVfy0RXzQ8YJ3Rck4TOJBqly6JLFvk9VzZf1F0VpZCWSGCO50cZeIu23jmnthi
	9FJ7//e6LQwzJK1M85zWe7EEW/ZkmpMetZX8RvOmXCrcvWO8YlYSyMgoiKCLGxggGwBNvz8GS5mTy
	IFT4QTChsY4Do3fV7F9bEj7xGxo4rqjqncib56z01y1WFqED1COO/1iLIKA3r1ys5f3gAY+0J73l0
	sU8x0+3V0ZJqeJIr6mPQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgA46-0000000Bpnw-2wF4;
	Wed, 23 Dec 2026 00:18:46 +0000
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgA3R-0000000BpDj-3exK
	for linux-arm-kernel@lists.infradead.org;
	Wed, 23 Dec 2026 00:18:18 +0000
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BMKaM3o133536
	for <linux-arm-kernel@lists.infradead.org>; Wed, 23 Dec 2026 00:18:04 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	dDSgkHv7ziXnWf9W3hsBUG6LiA5Wl6GDRHpOm23Xh8Q=; b=lgWQ3wRkK0SDToPV
	kHOzxjUPDuZb/HIT29g/L/TGzIdHb+XtYhpodqHz7XT3rSpsCa0WasUnJ6mChyFC
	dYvI2Hp2qOZcLyO6y22ZHHgSW0/4+sA3Bs21c3D/w4eKB7s2IME33UhNQT1LF+7t
	jdwvlFs8n3D3RMnAniAy5w0eLa4nhM2xmfzzHqNCwNfMwVX20bi1dVN2cF+OocAy
	FQw6nurDQ7scKx+fg+hHM21SQg85t/yjx/3TOBDTxETu/tQv+Jd1kKbK5+kpPpHZ
	Dtdzdv6yWeIBmgF8iKo2Gmvvn7rDSufVIBZhl5gxNC8vU+NVMD8dqqiV2g3ckXvB
	rVNoYg==
Received: from mail-qk1-f200.google.com (mail-qk1-f200.google.com [209.85.222.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jqujb1qxy-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-kernel@lists.infradead.org>; Wed, 23 Dec 2026 00:18:04 +0000 (GMT)
Received: by mail-qk1-f200.google.com with SMTP id af79cd13be357-95370f75f10so249304785a.3
        for <linux-arm-kernel@lists.infradead.org>; Tue, 22 Dec 2026 16:18:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797985084; x=1798589884; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=dDSgkHv7ziXnWf9W3hsBUG6LiA5Wl6GDRHpOm23Xh8Q=;
        b=WT3gpLpLKeFBDWDtNeox4zmPx6YCbcIJvv+J/2TGsDb5aS6dDqZnx+ThZh9hL0ZWko
         aHx4VZcR+FbmHlFAzJbKozrFmTNXfiLJkbR680bmDwHKcAwMFFzy5EKXW06v8krSxB9h
         U1BiaZTW7hQ3Cz3B/we72/PeEJ55k5xy58ZKpy7IMAa75IbrXb6HREgScvrz8P+j6psY
         YbVC+Zd52sxkfMQ99SNCyMGe9FGszI1xyKcZF9rtHQGKjm0FGDjmB25XT1mun9mRQ2QV
         wipklXkPpMXFYvlpd0uEfIprdRIt2xE9Sgc2H9NJ5bd4d7gPnuycWn+sL1hzoBXVBvgv
         B6Nw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797985084; x=1798589884;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=dDSgkHv7ziXnWf9W3hsBUG6LiA5Wl6GDRHpOm23Xh8Q=;
        b=cSTdAgiK+cRYx8c/BhT1tTPpWiP6XXnm5+0+FubL9O/wAp3qxyPyObVjBv9TlNeLhy
         sd7APoBpRcFZ+AphPTvG+CM02dUcExrf6LmaT4fItQH0cIuBaHouoR4vOiJu5x/gCJmk
         NJD3r+SUx4Yd4AORkiXs3Ic2H+1g5vKWM+ZZa2YG3aHy2Fd9v04YPl4s/VPgKYPzV/1Q
         owN+kY4iWr/aoC++B69b78onCN1b1v+78KC/wSAReqHTZvksJ1TiZAc0Hp3VT06e0DkR
         gs+SGAgtKV0mRS82ye49po+3A9bFIysZ0yanfUtV8GeD3k/25tdWPATywWsxpkqnRNVj
         sfHg==
X-Forwarded-Encrypted: i=1; AL+hErF/ogjMNhOTzp4xkzsfZZZVpwMBH9qh2HLxCpfMKb9N8SzpdFptaTHAVKsP3TBkj8YKgJVo7ridP93BF3k0Ibwj@lists.infradead.org
X-Gm-Message-State: AB4q+uEDJT+mUov/aNRoIH7kq8L26l99sV9i/UNUvPNHPr0QgMaBp4qP
	V5wYZoWDOhTc0Suq3p1vbLMksCuhtwuAPVo5BjI4Ucgn2HCmjY/0NVf2+yNyTAIKgPzP7ECdd+c
	ATK/66e6dkJb7QQeQuibpn5zOF2HDOhmG9B/2j+Gh8PnZpsOP0Kt9d9FfBd4weZeJkGJsmvXPv3
	JQPw==
X-Gm-Gg: AZFdTZeD37okC1wLn/xXjcfeV7vfcJla3/7vaWEDC7AK+bH0h9nrWZHMmO2MPpuy1BH
	utLOiihKFovlV4sORbj2jFufRwtPjRz+FJ2rFhyZQKDY2Y5Ck0XVTl4RT+b2yI5k8u1vSZNh7uT
	ynxZl5uYsaHAZj3n+ckJuQ8XTdY4NejRyklzE6nL6WxiyMFZgqODSORRuNEezY/LQDw/b05MZdo
	XcOVZQTYHcgQnn6KZEwQHX4qEgkxcCnp6FNoLSoQpqD84BjWsgF/Sx6s8Ekwc+WH/WnuaNxNcHq
	1zaqjEZMD59vCZSNyEPHaJ0uA1A8sQlqciROGbhGBj9nApDIo0q7bjyB9DXYqJ2AN0Z81qIo8H/
	Fs04wv/X+diI/Uqs0YJaFR70KRo0qs2zqkrKnVfZ4gTb7Hzj3gPoHO3O69KVVPUeIkK7NfJ/Sir
	9T1lgGyxadyl9FFg07e8nQQkxZhYNdsTZ092XjXHhuH/yG4axE1K11mMygjwCEjG29t250sOrU
X-Received: by 2002:a05:620a:1723:b0:94a:d07c:c4a with SMTP id af79cd13be357-9562c2ecbebmr758596585a.20.1797985083729;
        Tue, 22 Dec 2026 16:18:03 -0800 (PST)
X-Received: by 2002:a05:620a:1723:b0:94a:d07c:c4a with SMTP id af79cd13be357-9562c2ecbebmr758591185a.20.1797985083208;
        Tue, 22 Dec 2026 16:18:03 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3be4b65e1bdsm28488521fa.22.2026.12.22.16.18.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 16:18:02 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Wed, 23 Dec 2026 02:17:06 +0200
Subject: [PATCH v3 12/19] iommu/qcom: restore context bank state after
 power collapse
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261223-msm8974-iommu-upstream-v3-12-4a3c5e71e61f@oss.qualcomm.com>
References: <20261223-msm8974-iommu-upstream-v3-0-4a3c5e71e61f@oss.qualcomm.com>
In-Reply-To: <20261223-msm8974-iommu-upstream-v3-0-4a3c5e71e61f@oss.qualcomm.com>
To: Rob Clark <robin.clark@oss.qualcomm.com>, Will Deacon <will@kernel.org>,
        Robin Murphy <robin.murphy@arm.com>,
        "Joerg Roedel (AMD)" <joro@8bytes.org>,
        Alex Williamson <alex@shazbot.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Stephen Boyd <sboyd@kernel.org>,
        Brian Masney <bmasney+clk@redhat.com>,
        Jerome Brunet <jbrunet+clk@baylibre.com>,
        Ulf Hansson <ulfh@kernel.org>, Luca Weiss <luca.weiss@fairphone.com>
Cc: iommu@lists.linux.dev, linux-arm-msm@vger.kernel.org,
        linux-arm-kernel@lists.infradead.org, devicetree@vger.kernel.org,
        linux-clk@vger.kernel.org,
        =?utf-8?q?Micha=C5=82_Szczepaniak?= <m.szczepaniak.000@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=7207;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=mzT+t29qyNxuuPINRDVQ5KvQ3eO6DKuipb7B4r7V11Q=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrKxMDlNORHYnAt1HcTvz7wy5JR0m6KwXHxGp2q
 ALJetmU76SJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCaysTAwAKCRCLPIo+Aiko
 1XnEB/9TXFQt8O0osmAoCh9i7i4ugJp3YORtuSSaQKZoCSK5f0OvDgQKhvm2iO2Iuse5z91AE8c
 Zs6DNpE1DPga1ZiVnrxWkIHGliBcKmffYauJQmAMqMG0/mLdKoyCumfJ7cdcOQ7mceM4+rr5p8o
 s6zbk92mFIBmLErq4+d5tedoeO58OGeMoZC+6tIxvJNK11iJjy8hLv3/vOuz1K7h2diwGLYCZUO
 yy4TCK7cUr8B+rErPn8iKaIppAEqc2apEpRrFSiGF+DJl8MoKMooRKGLryDkFO/NKt7AEIALBXd
 qiOL+sL/yKO1TKG/8rtzdlst40GybVhmN+LE1UhAFpDAmzKy
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Proofpoint-GUID: LPKnSC7GlM4gpNnC5FJhlzBzso0S2hPc
X-Proofpoint-ORIG-GUID: LPKnSC7GlM4gpNnC5FJhlzBzso0S2hPc
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIzMDAwMCBTYWx0ZWRfX8wYjr8DxpX4D
 qbwdGSV+1EE0W+pku5sjXXc5bEiEBfXsd/RV/oWqSfClNuJZCHoZNen9CDH1DDtdbMwqJCrjPxL
 fn2nMALQJJ7JHSNT/6ltUmWALMe6zbc=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIzMDAwMCBTYWx0ZWRfX/yrltVdL+6E4
 QZbP6SOkdVn7apQYok7/08u3PwLKQ2HCQhALPzNOPP+iQOcpjIJ5N9SRFJq9yevqnitn37FwX1i
 COgITJWszrNMgPnPsIwV+8p6Nes8MgfJj9QriUnwrFB5fGlNw1W6D+hB+nRJaryK2W/x9ukmUof
 +jY5U82qjWMSDVJneKcmjJIz2n3oCK0Pu7++AomlugNrUi5/jn/n0Zoiuvlt/1cNJdKt4tXJ1TH
 vgzIeOpuvqGpQjIYFSfs5LteztHD2K72V8OEI20VjD0utju7rl8cK+fJb73XVP2ZprveHfZBiy7
 NDsPK1Mx9nE61PM3Ri/1FkA/KwETpSoiWJnLchA11cOxLVVGBEO60jYjH7KWgtV/d84TJj3Rmh+
 AzjQk+/Dwyr7aDWO2X2/yk4NGOha8ImW1QlRw4lCnLiZUuM1mOnyIGJMC+2YRAxOWGW54fBRt1s
 rknlVDCPv98ui/Kidnw==
X-Authority-Analysis: v=2.4 cv=KKrPn1Fo c=1 sm=1 tr=0 ts=6b2b133c cx=c_pps
 a=hnmNkyzTK/kJ09Xio7VxxA==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22 a=EUspDBNiAAAA:8
 a=EEbnbuBxqeMjtFnrIkYA:9 a=QEXdDO2ut3YA:10 a=PEH46H7Ffwr30OY-TuGO:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-22_07,2026-12-22_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 clxscore=1015 malwarescore=0 suspectscore=0
 impostorscore=0 adultscore=0 spamscore=0 lowpriorityscore=0 phishscore=0
 bulkscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612230000
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261222_161806_175911_7A76F039 
X-CRM114-Status: GOOD (  28.72  )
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
X-Spam-Status: No, score=-20.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The MSM8974 QSMMU instances sit in MMSS GDSCs: whenever the power
domain collapses, the SMMU loses the global and context bank state the
driver programmed, and the next master transaction faults or bypasses
translation.

Replay the cached context bank programming on runtime resume, for
instances that opt in through the new ctx_restore configuration flag.
The TLB contents are unknown after the collapse, so invalidate the TLB
of the context bank before enabling translation again, as the
downstream driver does. Attaching a domain needs no such invalidation:
freeing the page tables of the previous domain already flushed the TLB
of the context bank.

Runtime resume can run concurrently with attaching and detaching a
domain, for example when an attach races with system resume, so
serialise the context bank programming and the domain pointer updates
against the replay with a mutex.

Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 drivers/iommu/arm/arm-smmu/qcom_iommu.c | 81 +++++++++++++++++++++++++--------
 1 file changed, 62 insertions(+), 19 deletions(-)

diff --git a/drivers/iommu/arm/arm-smmu/qcom_iommu.c b/drivers/iommu/arm/arm-smmu/qcom_iommu.c
index 820051d6b6c7..2bcb5fb8839e 100644
--- a/drivers/iommu/arm/arm-smmu/qcom_iommu.c
+++ b/drivers/iommu/arm/arm-smmu/qcom_iommu.c
@@ -49,6 +49,8 @@ struct qcom_iommu_cfg {
 	enum io_pgtable_fmt		 fmt;
 	/* the walker faults on the AF bit despite it being set */
 	bool				 no_afe;
+	/* context banks lose their state over GDSC power collapse */
+	bool				 ctx_restore;
 };
 
 struct qcom_iommu_dev {
@@ -63,6 +65,8 @@ struct qcom_iommu_dev {
 	/* protects powered against the shared fault IRQ */
 	spinlock_t		 pm_lock;
 	bool			 powered;
+	/* serialises context bank programming against runtime resume */
+	struct mutex		 cb_lock;
 	u8			 max_asid;
 	struct qcom_iommu_ctx	*ctxs[];   /* indexed by asid */
 };
@@ -80,7 +84,7 @@ struct qcom_iommu_ctx {
 	u8			 asid;      /* asid and ctx bank # are 1:1 */
 	int			 irq;
 	struct iommu_domain	*domain;
-	/* programmed context bank state */
+	/* CB state replayed after power collapse on OS-managed instances */
 	u64			 ttbr0;
 	u32			 tcr[2];
 	u32			 mair[2];
@@ -136,23 +140,26 @@ iommu_readq(struct qcom_iommu_ctx *ctx, unsigned reg)
 	return readq_relaxed(ctx->base + reg);
 }
 
+static void qcom_iommu_ctx_tlb_sync(struct qcom_iommu_ctx *ctx)
+{
+	unsigned int val, ret;
+
+	iommu_writel(ctx, ARM_SMMU_CB_TLBSYNC, 0);
+
+	ret = readl_poll_timeout(ctx->base + ARM_SMMU_CB_TLBSTATUS, val,
+				 (val & 0x1) == 0, 0, 5000000);
+	if (ret)
+		dev_err(ctx->dev, "timeout waiting for TLB SYNC\n");
+}
+
 static void qcom_iommu_tlb_sync(void *cookie)
 {
 	struct qcom_iommu_domain *qcom_domain = cookie;
 	struct iommu_fwspec *fwspec = qcom_domain->fwspec;
 	unsigned i;
 
-	for (i = 0; i < fwspec->num_ids; i++) {
-		struct qcom_iommu_ctx *ctx = to_ctx(qcom_domain, fwspec->ids[i]);
-		unsigned int val, ret;
-
-		iommu_writel(ctx, ARM_SMMU_CB_TLBSYNC, 0);
-
-		ret = readl_poll_timeout(ctx->base + ARM_SMMU_CB_TLBSTATUS, val,
-					 (val & 0x1) == 0, 0, 5000000);
-		if (ret)
-			dev_err(ctx->dev, "timeout waiting for TLB SYNC\n");
-	}
+	for (i = 0; i < fwspec->num_ids; i++)
+		qcom_iommu_ctx_tlb_sync(to_ctx(qcom_domain, fwspec->ids[i]));
 }
 
 static void qcom_iommu_tlb_inv_context(void *cookie)
@@ -257,6 +264,8 @@ static irqreturn_t qcom_iommu_fault(int irq, void *dev)
 static void qcom_iommu_program_ctx(struct qcom_iommu_dev *qcom_iommu,
 				   struct qcom_iommu_ctx *ctx)
 {
+	lockdep_assert_held(&qcom_iommu->cb_lock);
+
 	/* Disable context bank before programming */
 	iommu_writel(ctx, ARM_SMMU_CB_SCTLR, 0);
 
@@ -282,8 +291,19 @@ static void qcom_iommu_program_ctx(struct qcom_iommu_dev *qcom_iommu,
 	iommu_writel(ctx, ARM_SMMU_CB_S1_MAIR0, ctx->mair[0]);
 	iommu_writel(ctx, ARM_SMMU_CB_S1_MAIR1, ctx->mair[1]);
 
+	/*
+	 * The TLB contents are unknown after a power collapse. The ASID
+	 * registers are more than 1K away from TLBIASID, so order them
+	 * explicitly before invalidating by ASID.
+	 */
+	mb();
+	iommu_writel(ctx, ARM_SMMU_CB_S1_TLBIASID, ctx->asid);
+	qcom_iommu_ctx_tlb_sync(ctx);
+
 	/* SCTLR */
 	iommu_writel(ctx, ARM_SMMU_CB_SCTLR, ctx->sctlr);
+	/* Translation has to be enabled before the master resumes */
+	mb();
 }
 
 static int qcom_iommu_init_domain(struct iommu_domain *domain,
@@ -348,6 +368,8 @@ static int qcom_iommu_init_domain(struct iommu_domain *domain,
 			continue;
 		}
 
+		mutex_lock(&qcom_iommu->cb_lock);
+
 		if (fmt == ARM_V7S) {
 			ctx->ttbr0 = pgtbl_cfg.arm_v7s_cfg.ttbr;
 			ctx->tcr[0] = pgtbl_cfg.arm_v7s_cfg.tcr;
@@ -380,6 +402,8 @@ static int qcom_iommu_init_domain(struct iommu_domain *domain,
 		qcom_iommu_program_ctx(qcom_iommu, ctx);
 
 		WRITE_ONCE(ctx->domain, domain);
+
+		mutex_unlock(&qcom_iommu->cb_lock);
 	}
 
 	/* Publish page table ops for map/unmap */
@@ -485,9 +509,11 @@ static int qcom_iommu_identity_attach(struct iommu_domain *identity_domain,
 		struct qcom_iommu_ctx *ctx = to_ctx(qcom_domain, fwspec->ids[i]);
 
 		/* Disable the context bank: */
+		mutex_lock(&qcom_iommu->cb_lock);
 		iommu_writel(ctx, ARM_SMMU_CB_SCTLR, 0);
-
 		WRITE_ONCE(ctx->domain, NULL);
+		mutex_unlock(&qcom_iommu->cb_lock);
+
 		synchronize_irq(ctx->irq);
 	}
 	pm_runtime_put_sync(qcom_iommu->dev);
@@ -900,6 +926,10 @@ static int qcom_iommu_device_probe(struct platform_device *pdev)
 	qcom_iommu->dev = dev;
 	qcom_iommu->cfg = of_device_get_match_data(dev);
 
+	ret = devm_mutex_init(dev, &qcom_iommu->cb_lock);
+	if (ret)
+		return ret;
+
 	res = platform_get_resource(pdev, IORESOURCE_MEM, 0);
 	if (res) {
 		if (qcom_iommu->cfg) {
@@ -1006,6 +1036,7 @@ static void qcom_iommu_device_remove(struct platform_device *pdev)
 static int __maybe_unused qcom_iommu_resume(struct device *dev)
 {
 	struct qcom_iommu_dev *qcom_iommu = dev_get_drvdata(dev);
+	unsigned int i;
 	int ret;
 
 	ret = clk_bulk_prepare_enable(CLK_NUM, qcom_iommu->clks);
@@ -1014,17 +1045,29 @@ static int __maybe_unused qcom_iommu_resume(struct device *dev)
 
 	if (dev->pm_domain) {
 		ret = qcom_scm_restore_sec_cfg(qcom_iommu->sec_id, 0);
-		if (ret)
+		if (ret) {
 			clk_bulk_disable_unprepare(CLK_NUM, qcom_iommu->clks);
+			return ret;
+		}
 	}
 
-	if (!ret) {
-		spin_lock_irq(&qcom_iommu->pm_lock);
-		qcom_iommu->powered = true;
-		spin_unlock_irq(&qcom_iommu->pm_lock);
+	if (qcom_iommu->cfg && qcom_iommu->cfg->ctx_restore) {
+		/* Restore context banks lost over power collapse */
+		mutex_lock(&qcom_iommu->cb_lock);
+		for (i = 0; i <= qcom_iommu->max_asid; i++) {
+			struct qcom_iommu_ctx *ctx = qcom_iommu->ctxs[i];
+
+			if (ctx && ctx->domain && !ctx->secured_ctx)
+				qcom_iommu_program_ctx(qcom_iommu, ctx);
+		}
+		mutex_unlock(&qcom_iommu->cb_lock);
 	}
 
-	return ret;
+	spin_lock_irq(&qcom_iommu->pm_lock);
+	qcom_iommu->powered = true;
+	spin_unlock_irq(&qcom_iommu->pm_lock);
+
+	return 0;
 }
 
 static int __maybe_unused qcom_iommu_suspend(struct device *dev)

-- 
2.47.3


