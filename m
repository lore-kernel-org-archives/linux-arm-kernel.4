Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DA1D9606A32D
	for <linux-arm-kernel@archiver.kernel.org>; Fri, 18 Dec 2026 08:26:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Qk+7spF5;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=AQoYqcaL;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=YRI4DVfI
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=8U7sijvimKSZNuYE3loLXi5r56GmCyY3Pooeuco2u4E=; b=Qk+7spF58zAzRgGg2bI1rqs48/
	4pHyoMpMmtEhhsaohHhh123jiVUtHlWtSS59r+ZyAEKJr5Pbjgc0qqOQQS75f6GLxp13rfhN9jCXZ
	GEMIHzrm8FkAZRroNWY/BlK5cns+/XMDoY3+Tqc40s3xYBEKRglZ6ywWFtmrjqQsl8lhCOf0O8n7m
	hSUGqdL2R4mCPUSBp05spm9o2sHN+/drSdtttTFXQH0IRAi977z3z/wHHq60SU6kG3JyJ8exowOYm
	PjW2I125YqVdu2QWt1KGSiVm3Hc7HuZbmY6EUZXStYuFU/BmY648rcoN5ziyPc5EajqKugK9wAcfp
	X1etEeYw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeTIA-00000001bGU-3OqD;
	Fri, 18 Dec 2026 08:26:18 +0000
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeTHx-00000001bAh-1aqT
	for linux-arm-kernel@lists.infradead.org;
	Fri, 18 Dec 2026 08:26:07 +0000
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BI7Q4OL3189002
	for <linux-arm-kernel@lists.infradead.org>; Fri, 18 Dec 2026 08:26:04 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=8U7sijvimKSZNuYE3loLXi5r
	56GmCyY3Pooeuco2u4E=; b=AQoYqcaLsiYLuS1wXSQ7Q39Gfzpe/3x2ULEJpsqh
	GzVOxBWs09OBKVlY+SGptEhFFvdIsG7qjdDVvx5sM0qit6pDD+LIvK71nMcGS2/9
	qz42v2oEZCsjM3CgdGmYcRZhiorGjdDQ0Cnga++VOVSHn2WmyL10rBjw19ZqhD38
	Wv9qZz+MXfkbl5FWFc5F1db5fZa4/31uB/skFFmJwX1XbztdX4lMAcBPEJhqoFFf
	bzYE8Nr6PahBzAwve+lmnTxVoBD/bqNhSilzoRVJbs2oaUTMbvgpnjjGsoeSo0Iw
	Qcf71BmDTJYQlQ+0wFBbspLoPOQf3B2VMd8Sl7ACRriiLA==
Received: from mail-qk1-f200.google.com (mail-qk1-f200.google.com [209.85.222.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmm313945-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-kernel@lists.infradead.org>; Fri, 18 Dec 2026 08:26:04 +0000 (GMT)
Received: by mail-qk1-f200.google.com with SMTP id af79cd13be357-934963b2bc0so365508185a.3
        for <linux-arm-kernel@lists.infradead.org>; Fri, 18 Dec 2026 00:26:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797582364; x=1798187164; darn=lists.infradead.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=8U7sijvimKSZNuYE3loLXi5r56GmCyY3Pooeuco2u4E=;
        b=YRI4DVfIassCdp7uuNb0hY/NyFuAmC1FybG+Ix41aUYjp6p0z3vqS71pqx9BeZ5q3P
         M1s0i5nJqkKDKEJi7b03QTejyXgdDwjYJrsBOYNP9XerhAeb3unr72t5Wb4iAdZFnkZ8
         K+GbEmjhzCCWpPvcIwDRozcpn8HR5RqWE5y5lXA9paOBrZmeFA+XAocf8ncDBaYMQC1K
         U3gDHTXeFHB6viwSh59pPIgk5jadyfP+keXXvPgoSkLMKzyXcxECap5+yYvkCeu1UL7R
         qVQ+3M1Lm9Vwn7n9fQVUz4ZhgBhT+nAAw62apHcFEGr/NONV9gtJrwWt6600fPiChUbI
         rCIg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797582364; x=1798187164;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=8U7sijvimKSZNuYE3loLXi5r56GmCyY3Pooeuco2u4E=;
        b=VFNIBexYvMTHZNFK3j9dIac0hDjRkz2TMFZk7tmLxf/6/AgcR1Fu+vtH17gkyzfRs8
         kSlRo2k2o4ACsmi3/01BqVQFJ9ZguCmE79HrfTe4VppAvWQNUdAbbCfU9TrVqkZiwZD0
         xbtwArinVlgsjQLIgWIuBA/ZA3uvgk380Dl9CDfHyQEowBEazaef/Q1SppliXgBasrlR
         PCX0nsPW9aWt+1ffEXSLIbtbYZRhIHRmqXesJchttIBRIPpGduH74NC+9PY5BOmNenb8
         wTTdIcF6nCN85tTQivujmidaaGziva6+OnmG+Cx+3/phBxg3H18a8awBfTwBv6Zq+rsz
         ARbg==
X-Forwarded-Encrypted: i=1; AL+hErGs64jxVNzz9jPsOIPM1xZ3/Io9mQ8ybpw7LUSAsBdAg+5wpHeUddq45rmlAPZ9L/zzEkCEWqmR/Od0OcUrfJIF@lists.infradead.org
X-Gm-Message-State: AB4q+uG3eZYVhS8JlmUlTiofON311WLBufi0x7QrjQJ+HSh2dJiHfroW
	FTDO48gewhHM6B+BSL+cpWeJEkwxn2eNjEX0KVHDPOLohjwgcWXt/12FwfHO2OOPSepZUL0yU0R
	Yijwgf/hP8EIGY6yF+3i1UBNT5y7PReuHlmZvpCvn3rlPvXzog6/Lz4qCnnbIKRsAlSW652a9Ow
	t+gw==
X-Gm-Gg: AZFdTZdmvdM5/jycjuYmCuJBUxUPfsBYXvStKyD7Rcz/Zhot46J5nP3oYXlpnCK3rOA
	zuinzGOI7gsCBKWGL0QVnQf6ugeWl7kqzpFJul7jGGVr6JLfOOzrSpqjeCovk1SJywHci9Xov1b
	pjWskYdANCShri1Wr8dYIOG4VGdi89osoTk3tClHRmYLPCdIcvYUtTqpTwFc+kVpqDrjSfE0uO+
	+T0jvdzNFu0IwCzGBw55CJP04ldsRPpIRyu7g3bTBXuN2vzwPIXQeJQ22ndm06vjEZ8xNUItqG9
	OpVeOUxDP+PaJf+uitQ/iWjh0vxweOz7TRpSt5EWbf0enKyLiOFb2jfkFixbJRDIGVTtLCduUyk
	D9Baj9rY/55x4xuAXVXlnFD1X2nwH7Z+wrbBmyw/3EBjThcS14IJNTMo7VLLZV2AOvBNwt8ZmSh
	s=
X-Received: by 2002:a05:620a:a214:b0:949:b8b0:1b11 with SMTP id af79cd13be357-94f126ca18fmr751402785a.44.1797582363527;
        Fri, 18 Dec 2026 00:26:03 -0800 (PST)
X-Received: by 2002:a05:620a:a214:b0:949:b8b0:1b11 with SMTP id af79cd13be357-94f126ca18fmr751398985a.44.1797582362816;
        Fri, 18 Dec 2026 00:26:02 -0800 (PST)
Received: from oss.qualcomm.com ([188.27.161.160])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ec0ebf1df6sm8976396f8f.56.2026.12.18.00.26.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 00:26:02 -0800 (PST)
Date: Fri, 18 Dec 2026 10:26:00 +0200
From: Abel Vesa <abel.vesa@oss.qualcomm.com>
To: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Cc: Rob Clark <robin.clark@oss.qualcomm.com>, Will Deacon <will@kernel.org>,
        Robin Murphy <robin.murphy@arm.com>,
        "Joerg Roedel (AMD)" <joro@8bytes.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Bhupesh Sharma <bhupesh.sharma@linaro.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Mathieu Poirier <mathieu.poirier@linaro.org>,
        Manivannan Sadhasivam <mani@kernel.org>,
        Srinivas Kandagatla <srini@kernel.org>,
        Ekansh Gupta <ekansh.gupta@oss.qualcomm.com>, iommu@lists.linux.dev,
        linux-arm-msm@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
        devicetree@vger.kernel.org, linux-remoteproc@vger.kernel.org
Subject: Re: [PATCH v2 1/5] iommu/arm-smmu-qcom: Offset the SLPI IOVAs on
 SDM845 and SM8150
Message-ID: <2bheqahdj6libs43vgdbh5jiwn2hxjhbaggytceaahr7ujforx@ugvsinyphbov>
References: <20261217-sdm845-slpi-v2-0-f1c3ef227739@oss.qualcomm.com>
 <20261217-sdm845-slpi-v2-1-f1c3ef227739@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261217-sdm845-slpi-v2-1-f1c3ef227739@oss.qualcomm.com>
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDAzMyBTYWx0ZWRfX2Xr9DodP6Eeo
 5ZSzEVOND/DNTeq70sYd0hDNbX8mWBu4se/GV9xtncbkH3fKRHq2p0TU51uRhoGKf1yqpFR8qfQ
 TuZY925VY+wWx7GFqNlAOC/mS8IM0jY=
X-Proofpoint-GUID: d9Dl4H4Vkcx1J6_mUC80Xqhl0FeRATAx
X-Authority-Analysis: v=2.4 cv=AqR7T+9P c=1 sm=1 tr=0 ts=6b24ee1c cx=c_pps
 a=hnmNkyzTK/kJ09Xio7VxxA==:117 a=bAt6GvX9gEzK4Qdt/lkjMw==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22
 a=EUspDBNiAAAA:8 a=ziSroituFVS_UdLWyC0A:9 a=CjuIK1q_8ugA:10
 a=PEH46H7Ffwr30OY-TuGO:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDAzMyBTYWx0ZWRfXwLemytC9ZwQg
 i1fDBQPPBCV6GY/2sccbSJvOTTl2ny/I2CHqiMTDeRshjMJ2hy0LTJ0iB0wd5Xoe6Yjgft3QNYM
 MrdiRZmdLGx0D2S2/VW3hgglSfbt7gigl99SHSepyPoWayZeOgdT+dTm5tcoAe4Hm+4TYUNYthW
 YPZYddtvzKeucsCcdXi0U34gQ+nI309+WbkNcF13w7ca8QdZNSHuO4P+PmF9jU+NCxMtrzDma9b
 l35+3O6MeZB5lJaPngRr5mQdqXRKNgpatxXJQr+3HzwwkOtIqRXFDyAdF5OE45QffZgQDcHaGkd
 YQO8CI2smenHtzR+Mq/pVcY/OOBrs/InjfZrJ6G0E96I9iBF/J1BokuxNTg1btUKVAZ0KK0U/YN
 29F4Hptbumqzc3tWrLjCpJSFtizd+uoydwo1wM9DSi3UGTjDzgQ2rPXeYa88yS6XGAUPO5wMqaA
 rCIqcwDLUGDT8hcB9zA==
X-Proofpoint-ORIG-GUID: d9Dl4H4Vkcx1J6_mUC80Xqhl0FeRATAx
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 priorityscore=1501 spamscore=0 phishscore=0 lowpriorityscore=0
 clxscore=1015 impostorscore=0 adultscore=0 malwarescore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612180033
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261218_002606_201699_C51A7BB4 
X-CRM114-Status: GOOD (  15.47  )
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
X-Spam-Status: No, score=-12.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 26-12-17 21:45:29, Dmitry Baryshkov wrote:
> On SDM845 and SM8150 the SLPI picks the SMMU stream of a fastrpc session
> from address bits 32-33, like the other DSPs, but unlike them it doesn't
> strip those bits from the address it emits. The fastrpc driver maps the
> session buffers below 4G and hands them to the DSP with the session ID
> in bits 32 and up, so the SMMU looks them up at an address that has no
> mapping, and every access from a translated SLPI session faults.
> 
> Give the domains of those streams an IOVA offset matching the bits the
> SLPI leaves in place, and apply it whenever the page tables are used.
> The DMA API keeps allocating ordinary IOVAs, while the mappings land at
> the addresses the SLPI actually emits.
> 
> SC8180X uses the SM8150 SLPI streams but strips the bits, so it keeps
> the plain SMMU-500 data.
> 
> Fixes: 81729330a70a ("arm64: dts: qcom: sm8150: Add fastrpc nodes")
> Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>

Reviewed-by: Abel Vesa <abel.vesa@oss.qualcomm.com>

