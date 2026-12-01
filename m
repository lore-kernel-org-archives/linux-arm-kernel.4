Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 79527606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Tue,  1 Dec 2026 11:29:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=fYssweBc;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=OEX5GcoT
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=eHrdQkcXd4SnRaP65wuGQ7ptZn4mcji8EiSWvwZ2Z/M=; b=fYssweBc/kDWQfET5GGvd6qmXF
	3nyAibxKP1eLrz1Z9Vwbu3cnhBhLr9g1RI2oZ++11qVC6rqc+AGU9m87gYMMLww0TuOvdci31w2Pt
	3qLmq4MQDFrZAjh9JiszH+2sqE9dDwNKRKo43JsilLxLJVuK/CLqSlGSvahrEfoqLchMdS7EoMnTA
	VHQ8oq4jH0WP5ciPzUWT7CY89lPdj0kOMwu9ibQgCqiDSHaEndOHnwnSBpSikhMziLtOXiOrsDI41
	0NlC/dT6twTIYJWhVrZ8GcjjegC0v3vuMh2kJCspZDTn67HH9DAkevZ4UABMFlVdg5ozt8e4WFta1
	/C0BGPLA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYM34-00000007asu-1N4h;
	Tue, 01 Dec 2026 11:29:26 +0000
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYM2Y-00000007aZy-0IE4
	for linux-arm-kernel@lists.infradead.org;
	Tue, 01 Dec 2026 11:29:08 +0000
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B1AQG9s827437;
	Tue, 1 Dec 2026 11:28:34 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=eHrdQkcXd4SnRaP65wuGQ7pt
	Zn4mcji8EiSWvwZ2Z/M=; b=OEX5GcoTD+MQv5Zdu6C2bxm76+RgXNBQXMVmgMpw
	ruQp9sLtluKLhzyMx/EtrseBmNhfVIP/JPRjcQn1qY4b1TJ65O/c5EmRZRLbvQYm
	zf3gQen9nhJTLFwveOHToVtV6/xh+hiKBO9ogktqZCtBcu+koR7WqA4BYhZPmIN/
	k2d3h9PfyJ43NPufIDZZaLvpxpodSNT4u3UmSoMqfoiL0FHu44MztDMNdHGaV/e1
	+A7/GVGLbsvLmIKXOLT7B9BaVQMDCF++FWcmbLDNfmD8Z/ed5fevAiLKYehdR4cO
	LyIAUBemu/v8leJFv3BpepDDidopOnL5UdeG7bv9kVI+7w==
Received: from apblrppmta01.qualcomm.com (blr-bdr-fw-01_GlobalNAT_AllZones-Outside.qualcomm.com [103.229.18.19])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j9pts1s37-4
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Tue, 01 Dec 2026 11:28:34 +0000 (GMT)
Received: from pps.filterd (apblrppmta01.qualcomm.com [127.0.0.1])
	by APBLRPPMTA01.qualcomm.com (8.18.1.11/8.18.1.11) with ESMTP id 6B1BGtRL065257;
	Tue, 1 Dec 2026 11:16:55 GMT
Received: from hu-devc-hyd-u22-c.qualcomm.com (hu-bibekkum-hyd.qualcomm.com [10.147.243.199])
	by APBLRPPMTA01.qualcomm.com (PPS) with ESMTPS id 6B1BGsYZ065251
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Tue, 01 Dec 2026 11:16:54 +0000 (GMT)
Received: by hu-devc-hyd-u22-c.qualcomm.com (Postfix, from userid 4253010)
	id F0B3B5FF; Tue,  1 Dec 2026 16:46:53 +0530 (+0530)
Date: Tue, 1 Dec 2026 16:46:53 +0530
From: Bibek Kumar Patro <bibek.patro@oss.qualcomm.com>
To: Abel Vesa <abel.vesa@oss.qualcomm.com>
Cc: Will Deacon <will@kernel.org>, Robin Murphy <robin.murphy@arm.com>,
        "Joerg Roedel (AMD)" <joro@8bytes.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Rob Clark <robin.clark@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, linux-arm-kernel@lists.infradead.org,
        iommu@lists.linux.dev, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, linux-arm-msm@vger.kernel.org
Subject: Re: [PATCH RESEND v4 19/20] arm64: dts: qcom: hawi: Add GEM_NOC
 interconnect for adreno SMMU
Message-ID: <20261201111653.s2pfjakcnmkwpslm@hu-bibekkum-hyd.qualcomm.com>
References: <20261120-smmu_interconnect_addition-v4-0-be30526391d9@oss.qualcomm.com>
 <20261120-smmu_interconnect_addition-v4-19-be30526391d9@oss.qualcomm.com>
 <6yjftfrc3e5xsxqpzpab53x745utqey7ivz3hws3l34qmlxdho@jbcmzbhdq4aj>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii; format=flowed
Content-Disposition: inline
In-Reply-To: <6yjftfrc3e5xsxqpzpab53x745utqey7ivz3hws3l34qmlxdho@jbcmzbhdq4aj>
X-Proofpoint-Reinject: loops=2 maxloops=12
X-QCInternal: smtphost
X-QCInternal: smtphost
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDA0NSBTYWx0ZWRfXwOmkk0fyWPuE
 QxGi//PyQ2lXzMu+IcMYNMyinHl2+WSGxczV0VBkfbtOGcFel9s30Hf0Ija0ZH+vkhegjkgm8bk
 nEYnH1/k2br6KTVXJyNAZwV5NfsxFz1HJYWZz9oAcsABd99WSBQ/m44EG/PxXHsDwjg3GosmMik
 Rqwb5TWI6eR+RWng+qDtXlM4HzgozOW8HMUtc9Bt1EDwkQyhMKc6rX80XWYBqRApBczSfvX8+NJ
 aBOQW0GUJ6IdOoihUqRJscqZ+Pz4ZVnYhrxNpMeg+HbEH1qLPty9lp2za/0fFFkzOepqVI3kPbI
 upZwR48+N8/lXskd7sxKhUI3FncbZAePVMbDgCtD9bOkzKwEX+72CkMkhXlPvSMwx2u2+ffghTY
 j+bit5sodmSJ/DaGLWbGSPSs3/6M9nUL5VI0FvB0VQTmXeWP4tqS7WfreXqlZJKH3SXA/k2bM24
 kaXY/YQYLuTbxfTU9fg==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDA0NSBTYWx0ZWRfX0/a3C/ntkuy9
 wFUACX9DUsEtI69RW9VutGp96Sadk4UCZbObZc/sn+kan/xnTHFBQS2+v/w8+JuozHWGYB3IPsm
 cvQeJX5L9rj+u3MsWSwS0WuhVYsZLEc=
X-Authority-Analysis: v=2.4 cv=Cqoq4X4D c=1 sm=1 tr=0 ts=6b0eaf62 cx=c_pps
 a=Ou0eQOY4+eZoSc0qltEV5Q==:117 a=Ou0eQOY4+eZoSc0qltEV5Q==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22 a=EUspDBNiAAAA:8
 a=y26n0vliR8c25vmWeE8A:9 a=CjuIK1q_8ugA:10 a=zZCYzV9kfG8A:10
X-Proofpoint-ORIG-GUID: kTDwbzM4fJ6FKWDxeHsxeDZG6RTAsIlR
X-Proofpoint-GUID: kTDwbzM4fJ6FKWDxeHsxeDZG6RTAsIlR
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-01_02,2026-11-30_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 adultscore=0 priorityscore=1501 suspectscore=0 malwarescore=0
 spamscore=0 lowpriorityscore=0 impostorscore=0 bulkscore=0 clxscore=1015
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612010045
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261201_032854_606773_1E139911 
X-CRM114-Status: GOOD (  10.84  )
X-Spam-Score: -2.6 (--)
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
X-Spam-Status: No, score=-8.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Nov 23, Abel Vesa wrote:
>On 26-11-20 19:11:50, Bibek Kumar Patro wrote:
>> On Hawi the Adreno SMMU GPU TCU is a separate hardware block with a
>> dedicated alm_gpu_tcu master port on GEM_NOC. Without an explicit
>> interconnect bandwidth vote, the GEM_NOC path to DDR can be left
>> unvoted during sleep/wakeup transitions, causing intermittent SMMU
>> register access failures.
>>
>> Add the required interconnect to ensure reliable register access.
>>
>> Signed-off-by: Bibek Kumar Patro <bibek.patro@oss.qualcomm.com>
>
>BTW, can you please check Eliza SoC as well?
>

Ah yes, I see Eliza also would be needing this interconnect field,
since it's MMU-500 variant. Should I make it a part of same series?

Thanks & regards,
Bibek

>Reviewed-by: Abel Vesa <abel.vesa@oss.qualcomm.com>

