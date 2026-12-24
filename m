Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4EAB8606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 24 Dec 2026 14:09:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=c6I0pYP1;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=hMt6GmGQ;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=EqL/z749
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=X4Ld0eZkfGA4Mz4XcTQjqgKd9fPWsX5wk8ve1VkNVjI=; b=c6I0pYP11em0MTnJr+ksSQYqBz
	FdWQkjVMzu5c57R0Bu4gTVJIb3SR6ISUmX8d3rrZetxh54FvXr93f2SfCvWmcxTj0prfb2NfbgRP5
	BsMesgn/7c4ZCrFX0P4wU2xOm+tP7b8E0tHNOkBu5VxvccqnTHg7Yr9NwS5ZjwfTeiAzY4qV3jhG2
	JkTDQ+T3/UqwvWygfdkYxVigTGwR7DrVHQRyc7JP0SQLmTryZAzvBka0s6y26UXVZU9eo4sKBXaBj
	t4FGqK/9ag21/3zm+xsDio/r+VzoB+UU9J27YSckG6zQDto7ojZjST9QFEbg7jr6F7XFLgfWOITKr
	nAY42btA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgjV6-0000000FFuP-3Ybk;
	Thu, 24 Dec 2026 14:09:00 +0000
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgjV4-0000000FFu4-1gbG
	for linux-arm-kernel@lists.infradead.org;
	Thu, 24 Dec 2026 14:08:59 +0000
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BOD3Wpg182120
	for <linux-arm-kernel@lists.infradead.org>; Thu, 24 Dec 2026 14:08:58 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=X4Ld0eZkfGA4Mz4XcTQjqgKd
	9fPWsX5wk8ve1VkNVjI=; b=hMt6GmGQItjPGHf4zHG+kzPjjwIdj8nF7x9pb47x
	dGfHQgl7cDKli+ab05E4igXtbe5vyouVLcelGvzYkDHTWbuw+RLZ9Uof3hC/DVbE
	H5BjrpQUzWEGBEWWgipBw2rZCrm6jysVyWB7X2ALohTgFQnRR6KrQot7LC4f6Lu0
	U5yRWPoBjIJz0wbOB1QcZXw5pQw/FYlEYAIQ3lCas0lKd3BKCg7hFrTEwUGf8fDK
	mhlTIKp9tADSgq4vEwlSd4JqWlwjVsrOrEYTQ1EN77VViUr/5F49goSln1ayQv3X
	+07oTvf7+QfpGKyku5RMy3rHyAaCgkFPcYO4m+G+q6FywQ==
Received: from mail-qk1-f200.google.com (mail-qk1-f200.google.com [209.85.222.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jrcc0vn45-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-kernel@lists.infradead.org>; Thu, 24 Dec 2026 14:08:57 +0000 (GMT)
Received: by mail-qk1-f200.google.com with SMTP id af79cd13be357-94d50bd21f9so521354385a.1
        for <linux-arm-kernel@lists.infradead.org>; Thu, 24 Dec 2026 06:08:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798121337; x=1798726137; darn=lists.infradead.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=X4Ld0eZkfGA4Mz4XcTQjqgKd9fPWsX5wk8ve1VkNVjI=;
        b=EqL/z749Q+2dMUiLYO5Y4RMjJbptqS7FkgJhUJ+aDzFoKNlqO6OeFcmMtlnzTgHTBY
         1gUhrDqL4Uexhgn/3cAOI9L8CeCkbBpRic94ul6s/lsh4eb0neGnXqXBLxZrjIEPB8Aq
         eTYE8MTZfiw+6Pm9VPecocaIN3XYBu6BT15sjbqALOtnbowYW04qEp/2R7xlkn/Qu5vP
         jAVYA4iIrE9RAk73IKnewFvKmQjFzpj3hwE85k3RTp+onZC5Qh5Dcekm60p0B28ZFPE/
         Gb0f2WHBOm1oCbxx/ZUd95tJDgQsujc/BnuyosIF4fLXfcCXLtSojxl+r7GBZYKKjUfo
         PdJQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798121337; x=1798726137;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=X4Ld0eZkfGA4Mz4XcTQjqgKd9fPWsX5wk8ve1VkNVjI=;
        b=EHhXpRbSPEnzkDlEvvKUsj51j2t+vpCYyB0mBDkMMDfkCwm+iX19WxdLxc/hGUC5oe
         d0IMMg6vbg5+4jRKlK0av+23HbEtWzAmjNtCj7XwP0Kaqx7lLP745HFROMt8O4ZY/vFg
         QnlREwWFzXQQF4lczywys+jkeZOO5F7Lt/xF5GyZkRpSfBbYGvb32U03BIRYXib9dOWZ
         cFIJeB0nA9hXieNIpVC5pP+CgtEXT+TGFOB998Dtb4Xl8C6FBJlyWEwwAdOwUVfs5oGD
         ath1AdBtDR9TdbdmqF3vqJnkrfbdxYw3iEw/DyQvy7o9Y7EmNHNEWVRX6uMAC94rp65U
         pk7w==
X-Forwarded-Encrypted: i=1; AL+hErE0R0Y5JnKobKMPqO0WhtcayDa+bmmnP7QsY0ZuJ4xb5gh9FLGhWLS2CDNEXAue45M6KFwuXNxhI9op1mVho3C8@lists.infradead.org
X-Gm-Message-State: AB4q+uHq6xTRCoOS/jTt11V1bjOektd1+ssfVdfuREhSkF3vKW6FqJsl
	PKyxTMFR3DxjgUdw1U3Vqi5HGUGN4Jx0Fv886Bk7FXpIvdIiMAEDhcpT/TlGjEFtJWvtEgyEwRw
	HRFO7ZaSWicx5AkxtBRVbJqWTbeIvAckOEt6H6Sa+wWqOIbo/YXPWsIx+DtIzksCvmHBfQZ8Utj
	ZOXA==
X-Gm-Gg: AZFdTZfgc8ARUu3l+jYhHePHWbTyNRJFRq1W1rXYyoXKx5NVWa3eKOW/fcXS/GG6iRO
	bHs7GAJyUZo/xsntZaAAUv8O4rKcL7a9lMYPS6QdhQcJpgiuH287rCaV80oGcJFUs2VAqdXq3lV
	kuT6WS30ppHr2f1ESgZ7y3Qp01sjU68JaO9mItqfHcLsyv8pQZ0nJS0/NnMPB0+TvIXoHrt3Qnk
	lifbNeC8N5t/MR9MIAXff8qLYvWVofKzfzJwBuSaLBAb/0+7uqUAFUzomepLLYKAsEag4SM9v1+
	3PPjMqgFtx+AurWlUUuvixjIDoDxBGRgid5uQSrnqm2mTsgc2KrZUeCcUp+uZQuqVCf6AYPBqX7
	/xvOUPRrtrWbDSwAOQ7F7znD/WNypWHsOZtmkSBH1pK3bhHRzKO2Bt1PyrCfEzwNHPXyjVVRKy0
	5T
X-Received: by 2002:a05:620a:31a9:b0:953:72f6:2be0 with SMTP id af79cd13be357-9562c004425mr1592160385a.15.1798121336839;
        Thu, 24 Dec 2026 06:08:56 -0800 (PST)
X-Received: by 2002:a05:620a:31a9:b0:953:72f6:2be0 with SMTP id af79cd13be357-9562c004425mr1592149685a.15.1798121336218;
        Thu, 24 Dec 2026 06:08:56 -0800 (PST)
Received: from oss.qualcomm.com ([86.121.162.247])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eee1cceeb6sm35636948f8f.49.2026.12.24.06.08.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 06:08:55 -0800 (PST)
Date: Thu, 24 Dec 2026 16:08:54 +0200
From: Abel Vesa <abel.vesa@oss.qualcomm.com>
To: Bibek Kumar Patro <bibek.patro@oss.qualcomm.com>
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
Subject: Re: [PATCH v5 21/21] arm64: dts: qcom: eliza: Add GEM_NOC
 interconnect for adreno SMMU
Message-ID: <sqbeys24ikuyrpziukaag6yyhdybexdg6lravmm4i7kaewz2et@n5tgmmgdy3ta>
References: <20261201-smmu_interconnect_addition-v5-0-4d22c4b85e30@oss.qualcomm.com>
 <20261201-smmu_interconnect_addition-v5-21-4d22c4b85e30@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261201-smmu_interconnect_addition-v5-21-4d22c4b85e30@oss.qualcomm.com>
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI0MDA1NiBTYWx0ZWRfX5rgAFsOdpgkW
 CZzReOXH3wYgDwRdZBbw+bCf86aef2Jz10vHIwttIQVRcdpry9rmP8M5SYSH2lAMInhaJh4r0Qu
 sYVtiwkazb3AlJVVMG+JyV8gC3ttmxKVsvUXUd39AkmmOgfnhVcHL2SGr3Pb2/xsUpOeigyLx4k
 6TzVu7EWJMCsk1m1PTyLUY+Sy+xycFHZD94Re9Tgo6CJUc6U58v8NEtwY7KOxlFvX1pkSvUZwe+
 Jl07fcMeAPDT08APPaV4ORXf67NreSHX5FhyF2HyDN/Xd81gcD9aa87OKEufW145XFlFT3HCYrp
 IaTurNFQUbyetBHmNoExnfayOW+uUkp2VPnAa0ugNb97f/atlj8MOSU5jNlZBe12WymIOSpljBS
 3XZZLzxi+hIPj9INiaoTtBX/8V12XTHl4WKusv1sdBSyvVxte4owFTbMw2H91vBs/H7Yd4q5uBJ
 e9tn1c/Tg4g4Xl3gCyw==
X-Proofpoint-ORIG-GUID: zdE3UDBp7_A6KOOkSpNNawWE0sBgEMGi
X-Proofpoint-GUID: zdE3UDBp7_A6KOOkSpNNawWE0sBgEMGi
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI0MDA1NiBTYWx0ZWRfX9i1emokHq8tH
 fZbotH+BQraRfEnnU7zVTjJCVbp5R64dkrMoS78f06DedQPJahOmbu009vXA66EM93HmHs4fA7S
 2HfcsGWrQk71nC2MVTfh80jng/Glwo0=
X-Authority-Analysis: v=2.4 cv=B9QsQ+tM c=1 sm=1 tr=0 ts=6b2d2779 cx=c_pps
 a=hnmNkyzTK/kJ09Xio7VxxA==:117 a=ZFNCnz8jk7iTrHZo+Seg/g==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22
 a=EUspDBNiAAAA:8 a=jAy75CqWmSRsgNc4pWAA:9 a=CjuIK1q_8ugA:10 a=zZCYzV9kfG8A:10
 a=PEH46H7Ffwr30OY-TuGO:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-24_04,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 suspectscore=0 bulkscore=0 adultscore=0 malwarescore=0
 phishscore=0 lowpriorityscore=0 priorityscore=1501 clxscore=1015
 impostorscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612240056
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261224_060858_467587_361B5DF0 
X-CRM114-Status: GOOD (  11.73  )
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
X-Spam-Status: No, score=-12.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 26-12-01 21:01:51, Bibek Kumar Patro wrote:
> On Eliza the Adreno SMMU GPU TCU is a separate hardware block with a
> dedicated alm_gpu_tcu master port on GEM_NOC. Without an explicit
> interconnect bandwidth vote, the GEM_NOC path to DDR can be left
> unvoted during sleep/wakeup transitions, causing intermittent SMMU
> register access failures.
> 
> Add the required interconnect to ensure reliable register access.
> 
> Signed-off-by: Bibek Kumar Patro <bibek.patro@oss.qualcomm.com>

Reviewed-by: Abel Vesa <abel.vesa@oss.qualcomm.com>

