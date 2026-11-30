Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D31D6606A320
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 30 Nov 2026 09:53:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=c0wdY0oa;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=aQE4kYiz;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=GCctQ5Ky
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=GHx49C6cTOP4ZuSjVl3uhZ+k0IKSNAOnggTG6vB3Hms=; b=c0wdY0oa1YI3mH
	id/2fvYEX9Vml2sRM1RZg7xpV5TKFaOwZ98R5qSJzWp9YzlKWYFpZg+eQ0ZeRHbj14NVUvAOQMJPr
	7d6JQ7nYIqgQi+cf6azjzXgNQtpazEKP2S3xz5nv7UKB9akQPisJQzk+8M/NPd1Q02rRwSBJymFTY
	F+Zs58pX76bRkb4F+ll6HtAu/W73eOm+SyMo8VyqKpcmxc1nWnwuf+vyZ+MeiMxb2JyE9GmKceL5x
	HbGHBlRQwkQJgdYCfFcdm++1FAo4OPmSmc4JHR7BMEYbhInefs5nrIXPutue9xbJ6e1pmdD4sHOig
	Wha5N6teE4yo9ovLX00Q==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXy4J-000000040B8-1Su4;
	Mon, 30 Nov 2026 09:53:07 +0000
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXy2e-00000003zbz-2mnC
	for linux-arm-kernel@lists.infradead.org;
	Mon, 30 Nov 2026 09:51:28 +0000
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AU9V1ci2004107
	for <linux-arm-kernel@lists.infradead.org>; Mon, 30 Nov 2026 09:51:23 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	GHx49C6cTOP4ZuSjVl3uhZ+k0IKSNAOnggTG6vB3Hms=; b=aQE4kYizhQ/qPdf8
	vDBUYQHdKJu8D/ciuAACBQkyA/L5vf1DxX15RgKb3yyGC7fp694pvxabuZMXAO9J
	DuBUZiReeVl0zuDYLhy0UbjxI29qkRYMd3sq91dKGdll9wEvvnJwxQz+/kTSbKPy
	n1WzNnF8ZF15ePiLp4CrDacGr+hKq5NrKKiEIq5kgGrA6QtdefeK8ZtDKF/MhAdx
	+SO73VhMFpdm+/pmBzz6rIloTipm3edCUEbhtuT6RsAr9AW8UM8F/ZjSS/w0/5tX
	qQbMuBJ/PZPf9mIMB1gd6DNh//EZ7riLs2eCGEelp4/xgbg9OpqKbnnqcwk5012X
	Ycok5g==
Received: from mail-qt1-f199.google.com (mail-qt1-f199.google.com [209.85.160.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j9477gqeh-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-kernel@lists.infradead.org>; Mon, 30 Nov 2026 09:51:23 +0000 (GMT)
Received: by mail-qt1-f199.google.com with SMTP id d75a77b69052e-5360b8cf8f5so22398791cf.3
        for <linux-arm-kernel@lists.infradead.org>; Mon, 30 Nov 2026 01:51:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796032283; x=1796637083; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=GHx49C6cTOP4ZuSjVl3uhZ+k0IKSNAOnggTG6vB3Hms=;
        b=GCctQ5KytbNlfbx94YKRMJ9PbpnmQ32C3HF1DwrLfUnvuUeJTbHJRkWGbxbytxjrWw
         I+IDeb6H+UoLx3DKhCBAbS2wefXf7asi72hvYdkuZ+OHaFe86thZ398qTh04oL53camV
         5dUm01j6mX91fHF1N4DHoqhIx4U0l/FA1+tcKc/AfonvFfMDMsNRbfGLrKmK6LzxQcdh
         8+atTnp5isV+zXZsn7kxgmh5xa2nq6BH0HMW1q6XMDKE/a5QH+5BHPvBUX55dyZevHYi
         LA+suBSBT296mgn2s6RZk53SwsuCAlZ5IOldJicGaveEmnkJpQLc0U5H3/pnyZbkof8V
         iD+A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796032283; x=1796637083;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=GHx49C6cTOP4ZuSjVl3uhZ+k0IKSNAOnggTG6vB3Hms=;
        b=xvjPCixxLnz2yfYu0NFLTVZNIEWpUFG4ETzydHncNLTx5HIVTQyco98EnepZQHs/yQ
         kveV3YwldEznrLCBrv7dA6I6Zlw5/7SmigSiflHCksUU2HxEPkmtPlkynnHbdVfRBHUq
         8/Nm9RSq75AiWjFOeF/iXs/Bf/Xf0dTj1neFnZZSAxmJNwov2YthUmI3QjEcvxs1hM4V
         k2/VDnrYparaWFYzK5okwzHts8EMKaS6RoDRkUWVEvvGVx4yREh4QnSprc3RPrkCSWMC
         QqPSwaH0QG/t/ZNUewaIJzu7ShXA9SOMWMQtacBXMe5hM7pdMPeodoMlPuEMs1Ze9WqM
         jTTQ==
X-Gm-Message-State: APuU4Z/Y7cIi/nzV7XwWXnQmyqkeAAIzv1TfaOzEhkywO0V9oQJKu57k
	VH9FP+JvtzQTcok9nxO5BQ/lLHk8mxgdfU8+7oZAm8LLR6+5ACQNE4esFAbfMAO5bTQ4AAVudLW
	9Xzm/Vv/PdHLe6U6VvBl+/yjUNSJpqMJnJrriQ/osO5WLL50h5e4ULMDA0Vl5ZYdsQbj5U4NInG
	3nyQ==
X-Gm-Gg: AZFdTZev5nuUv82rDTy41avVDdUzAcX2icnmmggyHO4xZyC/KHAvQ6qq/JDQoC0cEqW
	NOeDYcnV66uHQkEgihX261sPoeAB+GxcxXGQC95FjH2dGmrMuCE164WwWdtbIBnpTaOEJIYb33i
	HCL3ilLqhV+l7bIpy9Axk2KXJZuf2YhGCjNV2mGZRDHRGZ86gkhIcNxJwO8fcLU5LuDwxoxQhMy
	wVDQZ1kF55jguayHnappojb2+Vauvg+/E4vU8pFlw6aCDt0+VVkiJAO21gHyLfmRVVxhdiCG7oN
	dHpOqg0QmtNAP/rappvljCMEIGjRT1m4+wy9hJb5yQYzhKOcUswrOD8VkRPF+4KTPaTQ4U+Wvnv
	bSVvPxU+VaZgVk1YN6beqyPhMSipWvwTD7yC1uL9uBIXpqb0Gn2/YqXb4E0CRsEE9JEiEZI0=
X-Received: by 2002:a05:622a:ab01:10b0:55c:ce7f:400d with SMTP id d75a77b69052e-55d769e9f70mr554658441cf.3.1796032283052;
        Mon, 30 Nov 2026 01:51:23 -0800 (PST)
X-Received: by 2002:a05:622a:ab01:10b0:55c:ce7f:400d with SMTP id d75a77b69052e-55d769e9f70mr554658261cf.3.1796032282655;
        Mon, 30 Nov 2026 01:51:22 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c513ae8db37sm1133720266b.35.2026.11.30.01.51.20
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 30 Nov 2026 01:51:21 -0800 (PST)
Message-ID: <5f304030-1904-4618-92e3-72bcd00167d1@oss.qualcomm.com>
Date: Mon, 30 Nov 2026 10:51:19 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH RESEND v4 16/20] arm64: dts: qcom: kaanapali: Add GEM_NOC
 interconnect for adreno SMMU
To: Bibek Kumar Patro <bibek.patro@oss.qualcomm.com>,
        Will Deacon <will@kernel.org>, Robin Murphy <robin.murphy@arm.com>,
        "Joerg Roedel (AMD)" <joro@8bytes.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley
 <conor+dt@kernel.org>,
        Rob Clark <robin.clark@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>
Cc: linux-arm-kernel@lists.infradead.org, iommu@lists.linux.dev,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        linux-arm-msm@vger.kernel.org
References: <20261120-smmu_interconnect_addition-v4-0-be30526391d9@oss.qualcomm.com>
 <20261120-smmu_interconnect_addition-v4-16-be30526391d9@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261120-smmu_interconnect_addition-v4-16-be30526391d9@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-ORIG-GUID: bK-8yFsZW5dl0ZZX9EE7xzgmC9edL10y
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDAzOSBTYWx0ZWRfX8lWvaiRLWQwF
 e4XMOK7Xe7iNms/zzQz+if257ratq5HUosEBJ1Agq373TZnPoLJnVfo+AfJbwGpi/SHj2vusD2P
 JOx0+o+Y/dXgulqIDwVtg9/SgYl3wAo=
X-Proofpoint-GUID: bK-8yFsZW5dl0ZZX9EE7xzgmC9edL10y
X-Authority-Analysis: v=2.4 cv=CN6/zhrD c=1 sm=1 tr=0 ts=6b0d471b cx=c_pps
 a=WeENfcodrlLV9YRTxbY/uA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=zJRp6_cAMcgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22
 a=EUspDBNiAAAA:8 a=Ft5VuHfyEHqlg6qq-A0A:9 a=QEXdDO2ut3YA:10 a=zZCYzV9kfG8A:10
 a=kacYvNCVWA4VmyqE58fU:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDAzOSBTYWx0ZWRfX+KPOUTUMDNo3
 4Qi5QbUj9B0W4GmNBCua7iaxCnWjznq0DV2GDTBIRzCIc8AZJGDCAunrUj7zdv/FC8auCEbsutD
 S0ImxEbL0v2FBafwdBXyy5evCWJEfqJ3T0N/vDWJiWq67ygbCxxAoAKko7Ol3SEI5dw3180brm6
 ZZcIWwT7Pppbym3NJOpuErHyt0n6O1UrsqqU7cygwHmu7YvOYVZv1njfCVWOJU7XngDmRGdPapJ
 YNdR3a5GdtkkI3alJCb46xXm+CX719u4RwgBcn374tJkiyDErrDYvaisnwibLYoPf9X1CAO0aIB
 qifhMVTaOwkRr01ohu/MdC2jkiTt6wYg7tqcxkXrFgGY/lids1uiwC3/oLn7DaOcejTmBxhSSrr
 bNT1OwpVjq/Xx0W7+UyBju9EzLyQDihyG9mIUYe8LQ+zhxfiLVl/YCFTrZ/Ha6RbiaiXJl7w7+O
 ArNnuyZ2ukCGjs344sg==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_03,2026-11-27_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 impostorscore=0 priorityscore=1501 spamscore=0 malwarescore=0
 clxscore=1015 suspectscore=0 phishscore=0 adultscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2611300039
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261130_015127_463333_36E9D655 
X-CRM114-Status: GOOD (  11.08  )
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
X-Spam-Status: No, score=-12.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1 autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 11/20/26 2:41 PM, Bibek Kumar Patro wrote:
> On Kaanapali the Adreno SMMU GPU TCU is a separate hardware block with a
> dedicated alm_gpu_tcu master port on GEM_NOC. Without an explicit
> interconnect bandwidth vote, the GEM_NOC path to DDR can be left
> unvoted during sleep/wakeup transitions, causing intermittent SMMU
> register access failures.
> 
> Add the required interconnect to ensure reliable register access.
> 
> Signed-off-by: Bibek Kumar Patro <bibek.patro@oss.qualcomm.com>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad

