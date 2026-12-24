Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C83CA606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 24 Dec 2026 23:32:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=VUVCyXcg;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=IkCwig/N;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=gV2ixT3r
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=DL7JdjCTe1oEEhHOD/krEEmIb8r27KkUG5rr5P9DHyY=; b=VUVCyXcgJ9gi1e
	cm4z7B+JcVvTlT6qahxiug3CSVt0Jt+3hANPegqPNyP0doDC9n5qHLm94o9MdxWHZz/UYJSuEpAXE
	+GeTPT++iJFxNkR22ztJaCCpBvx1rBs8Sz7mMd0S2cZEeldItxgmBC37VP8awiLi7RSep6qYaWqwc
	jl2nYW2KXZe5hry0sdSl0WU674I0p7j2kjYogtJvkFyAlusUf5BkzBFgTeNT+2lY3Z5IdmhNDf9pL
	N+dA3fTaV1ybP6Xd/qdKJLM4fCSYGvUZxf7DmWkCw3JfwEybAXClIGtmZKi1nSjHBWRJ4dge8WgXX
	Ai072pMWSeFVYbX+X0bg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgsI3-0000000FmIZ-0wHB;
	Thu, 24 Dec 2026 23:32:07 +0000
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgsHe-0000000Fm0T-2f3g
	for linux-arm-kernel@lists.infradead.org;
	Thu, 24 Dec 2026 23:31:46 +0000
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BOKkPZg2795421
	for <linux-arm-kernel@lists.infradead.org>; Thu, 24 Dec 2026 23:31:41 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	DL7JdjCTe1oEEhHOD/krEEmIb8r27KkUG5rr5P9DHyY=; b=IkCwig/N/IkkYWvF
	DLAXl/nHTc1KAtjYKOdDoH+z3aXNxokqS6nV9bAXpEk4xCca44YnQK2jwFi3wVY7
	PfMXBTmogoE/9dF5m63Rje4y50QvbnLPfLLUhJgNJeA9IFj5C/V8GHmNpn1J8R9f
	61QjtPxO+u3ZJXFtZ3KQFC6k3hf6DWgW9hwpfNWJMoV8T0oY5xoyaZgYQgbLd6en
	m8KxVYy60yHYPC7myUe85oSGLpHmKFXmFoCWRz+V7P5n1XV6TLH4dYHDHJT06WAn
	MUgPn4i+k4FmSSJdBBsFoXWP26++T7c5kuBU6TqL0rqikxLW5JcaNorxPlho1HVp
	0koJog==
Received: from mail-qk1-f199.google.com (mail-qk1-f199.google.com [209.85.222.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4js2789sjq-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-kernel@lists.infradead.org>; Thu, 24 Dec 2026 23:31:41 +0000 (GMT)
Received: by mail-qk1-f199.google.com with SMTP id af79cd13be357-9523d235933so425342785a.2
        for <linux-arm-kernel@lists.infradead.org>; Thu, 24 Dec 2026 15:31:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798155101; x=1798759901; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=DL7JdjCTe1oEEhHOD/krEEmIb8r27KkUG5rr5P9DHyY=;
        b=gV2ixT3rjc6MkDGEomVpIOvbkVOfoTW3XK60jvnKNttcQ+IMOVI6LZZSbMxRKcyd+8
         +1N2nK3YBWq2AU0HoO60N42oE0Y1a8GfcIO7TqDRVh/A7ysf2dlMYA0QrNoLA5A81BlU
         dZNCZkbMFXM6BxUeHRcFnrQ1f+l+C5EOq8f2nFHTZFy5+1TxQ8fdHFWxoNcNYKLGow5g
         8/3Mi6AXu1WxF4ua63gxCffjMHH26mwRMuFL6JJR0FdjJjkBf+UK1lC5L9G0OMR6E0F2
         +tHO8FTAHanM5LKm+8FV9SqubxtKM4K2FEQoC1UDdkQLAHG1qyU3dFqeMXHq4OX3PkgZ
         9onA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798155101; x=1798759901;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=DL7JdjCTe1oEEhHOD/krEEmIb8r27KkUG5rr5P9DHyY=;
        b=yTMW5CZmtoi+CWIq6gH4o9uFg6eDYOpuIO3Ow31sz4goIqFZkVI+aEByuXzQEZebDd
         TUvHlRdiQvIufsvNgFJZUYqEOKzQcqQxuoN3TBuPot4qqhIUpt1X+akbvXqO5UZnZAhR
         u6YfhjYnay+1ZiBh4o7USiQPjiV4hGudxHUJwUfSbH5MSIxmRVNIQHAJ1YA7ko6dv8aR
         fa15iR99XNLAfztoduvoFaU/yBIW1rkAQdfoM2VsLqXDew1agExEIW139NaKHY/IanA5
         ulHUIpW60/H1wV+9MIujCcRNraQbOzH4WShFW2BB7YhBXdcOMSuVVzSmNPOLpsWn7aSy
         SuUw==
X-Forwarded-Encrypted: i=1; AL+hErEp6zP6CQa1hOv6ax5MIv8bQLyXCVebUwAj04kkPsNfdCa48AfDBpbSf0O9u3Q9uR6b85WZglApCEvwfIQgx00q@lists.infradead.org
X-Gm-Message-State: AB4q+uG5uiHgrCf2uBNOt1IDHOV6Xr4bo1JszLNwcNYEq4S+3cnxEjcK
	ZgNRBmhNEd13cWw4gMr/P/IpBYaC/fh6XvogGRQY0BBG4HNyLR0brDdyRH/pt4y60eFGDJFG/D7
	lNoL2A7mmtk7HMejL+r3tkbVqJy++YzTqKAGnK6v6Zoa4yqFS9o/2SQjolAlMSeSLCwMmPFz8oH
	B3KQ==
X-Gm-Gg: AZFdTZd8BAtoF2WxyQTt5IFr9twOyKMigDTXujipZKS6cUVsz5wY/R8tff1Fo4x1djd
	hgj09t259wki4s+bZz8e1B8+6uy3NKh8AldfLZPL9bh1fsvZGS8YE2u2lcqogqSEFWjM+AGJQXS
	PgRKPx/SNFZDlJUGyUvZRQ4BKxnH56LN/kklszaepYq2n/npHsw9TLeQPHXrVv9K10fOyTNJh0m
	TMDPqiZVDdp5ZaGw6JV/4VqDcRB+Q4BnMoizfKSMiJNMB2vtui83KTkGwentK7myBPrGJLZZz6L
	ADjwFbJmBgFgLIPVD53P0JHALrQTNgN60XjBKtYNyPQyb67vKSQjgODdmo2OPzVLNEfspHkgfwH
	rKAu4d3Y80ZFanmdqbN16h97rTqH/8gpVo80TzSZGmweJCe8p+DN1AcA3KyWvKQ/qrmguv7wJnY
	MTK4+xPyRJbxRmSIdKQC190M2JSrm20uNXgqRO0WuPpCEA5vkaJ/olAipIEDaP96Q7YX/JvFE/
X-Received: by 2002:a05:620a:4610:b0:953:ed3c:5479 with SMTP id af79cd13be357-95629a30f61mr2018654185a.5.1798155100850;
        Thu, 24 Dec 2026 15:31:40 -0800 (PST)
X-Received: by 2002:a05:620a:4610:b0:953:ed3c:5479 with SMTP id af79cd13be357-95629a30f61mr2018649185a.5.1798155100345;
        Thu, 24 Dec 2026 15:31:40 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c57e9b8663sm3256097e87.17.2026.12.24.15.31.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 15:31:38 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Fri, 25 Dec 2026 01:31:07 +0200
Subject: [PATCH v3 4/6] iommu/msm: tie the page table lifetime to the
 domain
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261225-fix-qcom-smmu-v3-4-66f5809aaf3d@oss.qualcomm.com>
References: <20261225-fix-qcom-smmu-v3-0-66f5809aaf3d@oss.qualcomm.com>
In-Reply-To: <20261225-fix-qcom-smmu-v3-0-66f5809aaf3d@oss.qualcomm.com>
To: Robin Murphy <robin.murphy@arm.com>,
        Rob Clark <robin.clark@oss.qualcomm.com>,
        "Joerg Roedel (AMD)" <joro@8bytes.org>, Will Deacon <will@kernel.org>,
        Joerg Roedel <jroedel@suse.de>,
        Sricharan Ramabadhran <quic_srichara@quicinc.com>,
        Dmitry Baryshkov <lumag@kernel.org>,
        Abhinav Kumar <abhinav.kumar@linux.dev>,
        Jessica Zhang <jesszhan0024@gmail.com>, Sean Paul <sean@poorly.run>,
        Marijn Suijten <marijn.suijten@somainline.org>,
        David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
        Heiko Stuebner <heiko@sntech.de>
Cc: iommu@lists.linux.dev, linux-arm-msm@vger.kernel.org,
        linux-kernel@vger.kernel.org, dri-devel@lists.freedesktop.org,
        freedreno@lists.freedesktop.org, linux-arm-kernel@lists.infradead.org,
        linux-rockchip@lists.infradead.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=2973;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=ihF2plhr26lkSAQ+EhNSu6kELoeSrk8sidzjN3eFg20=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrLatEsT4hXiwatEgCpq5GIrItVEtErBoEbjThf
 S5zc3qTt2OJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCay2rRAAKCRCLPIo+Aiko
 1UcjB/4gV28TicSIu09sqm7dHJVEy3bN7+wkic7M7DhTMxLrfSQd81zCIkCNmNC1iPT698MzGHg
 jrG4zuvCLHcqDEKFeTmM0SZ64Pfyk24ZQ8iTaWlAKWi1GQJSG0Nu4LF8Zs5HdcOyGMAwNToqfXx
 Jy4LOXnbwahMHgG1XdNk2le73lXZ1ZNC/cdI+mELbM30gt3gclb+TnYkgSsr+itU/2/3X8ySBZF
 8DtXI5mU21BoTCY7zEL3DSUrPZ8M78KBwH5j+5mL0dJ7ktS04QbeW8dnMx6lirLENnTZWPwhaO8
 bpIkJMDE5L11y+7CI6IdVGrcviKgowjc5NK2W0+cBEeewajN
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI0MDA5MyBTYWx0ZWRfX1Zn0qbRQE1NZ
 FOwxzmbi4ZFLg8jMNjvMieHblek/kbusobqWLy40ixvqIL1QNOn9DDSqoEZkr1E6kjhEpe15P/d
 WL+XkBnnpcKct7S11c/g7/7L1u0mVTVN3/xHIyAKc0Lh07fFXNe/zTaKbBc6kRMWvvaetZS+YHC
 FG9pLU8EcVROmfnqZUZD+QUqSGXae84OQY+BJJGguQkmmxsCjXCG51qb6uihWEnHuFPAP9BXj4x
 LpQgM4ux5zETPG2/G+9tedhkZ4ju6o9FOoe2EoHVfoig/mEV8CoUKsZ7mQV1EdbR2B8yn/F5bBG
 5khURD2AGhRs070nQf/s5Ga3aVHlUHgey+dFdpImEHN102QTvfYB2535+Kh/WsRlwxGngb35oMg
 5VDo52/mAgQyVk0dXOKjgysyLvm1Q/d7XpaeyVkmWRANAuH4XJQAAPmDjVTO1CakZepwXIC7oa0
 mkAEEpSbypNM7KmITUw==
X-Authority-Analysis: v=2.4 cv=FP6OVOos c=1 sm=1 tr=0 ts=6b2dab5d cx=c_pps
 a=HLyN3IcIa5EE8TELMZ618Q==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22 a=EUspDBNiAAAA:8
 a=AT4KFUPcHIxQAe9--scA:9 a=QEXdDO2ut3YA:10 a=bTQJ7kPSJx9SKPbeHEYW:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI0MDA5MyBTYWx0ZWRfXzfWLNiruyPpQ
 YXh2HwgGssiAoqjx7mDMbs4qA1g39dehF/Djw+uGFBEFb/HQgWGASma1BBkA3NGxK017DyDbVRG
 3NSm0JEtXabXnveZOwNJKgz3nl+YLJI=
X-Proofpoint-ORIG-GUID: VBToWlX4-V-mdhJS5yqyEfy8IzxY8W6p
X-Proofpoint-GUID: VBToWlX4-V-mdhJS5yqyEfy8IzxY8W6p
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-24_06,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 priorityscore=1501 lowpriorityscore=0 bulkscore=0 adultscore=0
 suspectscore=0 impostorscore=0 phishscore=0 malwarescore=0 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612240093
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261224_153142_830258_B3BBC8BE 
X-CRM114-Status: GOOD (  20.80  )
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
X-Spam-Status: No, score=-20.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The page tables are owned by the domain, but they are allocated and
released as if they belonged to an attachment: msm_iommu_attach_dev()
calls msm_iommu_domain_config() on every attach, the identity attach
frees the tables when a device detaches, and msm_iommu_domain_free()
frees the struct msm_priv without touching them.

Every path that does not run exactly one attach followed by exactly one
detach therefore misbehaves. A second device attached to the same domain
re-runs alloc_io_pgtable_ops() and overwrites priv->iop, leaking the
tables the first device is still translating through, and re-initialises
priv->pgtlock while map/unmap may be holding it. A domain that is freed
without having been detached, which is what happens when a device is
moved straight to another domain, leaks its tables outright. An attach
that fails after msm_iommu_domain_config() has succeeded returns without
unwinding it, and the tables stay allocated with the domain never
recording them as programmed anywhere.

Allocate the tables on the first attach only, and free them when the
domain itself is freed rather than when a device detaches. Detaching one
device now leaves the domain usable by the devices still attached to it,
and the failed-attach and never-detached cases are covered by the free
in msm_iommu_domain_free().

Fixes: c9220fbd7741 ("iommu/msm: use generic ARMV7S short descriptor pagetable ops")
Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 drivers/iommu/msm_iommu.c | 14 ++++++++------
 1 file changed, 8 insertions(+), 6 deletions(-)

diff --git a/drivers/iommu/msm_iommu.c b/drivers/iommu/msm_iommu.c
index ece7b2d4913e..31eae65abdbf 100644
--- a/drivers/iommu/msm_iommu.c
+++ b/drivers/iommu/msm_iommu.c
@@ -327,11 +327,12 @@ static struct iommu_domain *msm_iommu_domain_alloc_paging(struct device *dev)
 
 static void msm_iommu_domain_free(struct iommu_domain *domain)
 {
-	struct msm_priv *priv;
+	struct msm_priv *priv = to_msm_priv(domain);
 	unsigned long flags;
 
+	free_io_pgtable_ops(priv->iop);
+
 	spin_lock_irqsave(&msm_iommu_lock, flags);
-	priv = to_msm_priv(domain);
 	kfree(priv);
 	spin_unlock_irqrestore(&msm_iommu_lock, flags);
 }
@@ -413,9 +414,11 @@ static int msm_iommu_attach_dev(struct iommu_domain *domain, struct device *dev,
 	if (!iommu)
 		return -ENODEV;
 
-	ret = msm_iommu_domain_config(priv, iommu);
-	if (ret)
-		return ret;
+	if (!priv->iop) {
+		ret = msm_iommu_domain_config(priv, iommu);
+		if (ret)
+			return ret;
+	}
 
 	spin_lock_irqsave(&msm_iommu_lock, flags);
 	list_for_each_entry(iommu, &qcom_iommu_devices, dev_node) {
@@ -466,7 +469,6 @@ static int msm_iommu_identity_attach(struct iommu_domain *identity_domain,
 		return 0;
 
 	priv = to_msm_priv(old);
-	free_io_pgtable_ops(priv->iop);
 
 	spin_lock_irqsave(&msm_iommu_lock, flags);
 	list_for_each_entry(iommu, &priv->list_attached, dom_node) {

-- 
2.47.3


