Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 94EE9606A31C
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 30 Nov 2026 09:56:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=YWRuteaS;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=kTlXfqAD;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=VkkZu/zd
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=QrKa6FRAOSjaXlpN6TZaB2sDbWmDLec/kFs6M7rjdbQ=; b=YWRuteaSx4luhV
	YFvQbjc3h+2E8Ng11yvcG4tg42KU4VO2azypab6CnAHdETSwrZpIPpUuqLnIJe+TWZQlYiFz+XoOE
	XZSeD+hw2VnDIPKAeOEsURm9ry5f8ZrwpjcTDUkM6SboU+Sryd/8CbHOMjCLbOaZ34O6ipmts2Mm7
	TeHODwBTnyv25OBwYyrchbr4aU/265f35SrRkKMKL+vUAs84hwi37UXM0z62kmWqPyiffs/7nAb4n
	iNZ7Y3FsNTXxtb9D3REjNw/5r3hlrU5EwIa31/t+0ZV4XQ1ZLUAcRN8zEGbJL3vFDX8UKsbHXhVj4
	phOzD5KW5HdIBLKnMtqw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXy7F-000000041Mm-0qBK;
	Mon, 30 Nov 2026 09:56:09 +0000
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXy2l-00000003zfs-1IWs
	for linux-arm-kernel@lists.infradead.org;
	Mon, 30 Nov 2026 09:51:32 +0000
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AU9UroJ2375762
	for <linux-arm-kernel@lists.infradead.org>; Mon, 30 Nov 2026 09:51:30 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	QrKa6FRAOSjaXlpN6TZaB2sDbWmDLec/kFs6M7rjdbQ=; b=kTlXfqADwrSy422J
	Nj8xDugsIBXkkC6LIAiVqm4hqK61cbiDrF6Vhr0A0LR3d+oqOQOZFTC2JxhpZDzX
	IKFcjCfs46EXUNPjz/OoW0MyLgcVeJ4u8CQpqTWz0jMRsARaSK625pH+5FTROK+F
	JV5cCO3/zLqHdMfvvhh8sdO/xrzlSf+j/ouXP1u8oEBSjBpyF2cgOyOUVf1TgDVV
	d9p2Irt+6PlzMAHhYeL3r5OUCdvd8aLEACkvRY0KcbzL2zzGs3v2XJ5Q75UDK9BS
	JGVa+i2wJ1XZukVRPIJF4LAnmwLMAbIPLm9f3AhXolzdCrmwAYNNPbhJoz4mm43S
	mWN83g==
Received: from mail-qt1-f197.google.com (mail-qt1-f197.google.com [209.85.160.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j96c0r50p-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-kernel@lists.infradead.org>; Mon, 30 Nov 2026 09:51:30 +0000 (GMT)
Received: by mail-qt1-f197.google.com with SMTP id d75a77b69052e-55dc507006bso10155691cf.1
        for <linux-arm-kernel@lists.infradead.org>; Mon, 30 Nov 2026 01:51:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796032290; x=1796637090; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=QrKa6FRAOSjaXlpN6TZaB2sDbWmDLec/kFs6M7rjdbQ=;
        b=VkkZu/zdmkdfoli182ixD1YyFJxPHGoimjRPhA4dtZDzJmg1Lln2z2K8D11ah1GK5T
         6Q8YhFN/MZj1NvBbpAwSwu5iAd/8vIVAoEU0R/mNPPHOFJ34lRWozoTZxSMWhsRTzmmW
         3neBaEwuNv2j86XOBetvxHbhuCiWNJslfjNoeX5LAkohAzdw3tLu3YAIzsAWiUtKFkvg
         1aUIR9m/5RwSIaiXfAKjXHZkweDeTjoCEEcybpktxX2ttbp1S/RluZ1oklKxNzQljySB
         FvPGAmqrebZmkzrZfqJM3NPyUigRynZW8VcwUtynK3r0Poq0ABBB8IkkcJB5RWRPiTwc
         GrBA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796032290; x=1796637090;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=QrKa6FRAOSjaXlpN6TZaB2sDbWmDLec/kFs6M7rjdbQ=;
        b=a0Ds4hmfXA9EwYHEIXW6DQmi/ycSkzX7BvGooNZlSUSjCMSABzQxkCLW74qBsBRxWY
         njmBafDDX3AgVVbo09JJhjXnmtl4xdqgHi/Ac7NySpz9woBgGYsYTHt+dDN6Tbxrk13f
         Ug3rAr93Ge4XTk+F89slyMfo7sXQ+9XowLPnhXepXwUz1WFaj7YYd9hFdb+vhQ4y2cwC
         vQpBNvlpCRKeM+ypL/VxlUphy60VjPJVcqDPzlPFImWB0HiHWLcArY9IVh+1U1gtW2Vj
         X+GM4LI4tsbHYIrLt0b+XueGNXnIYiaRB0KkI4jhVdoTN+X0UmF91BGA+ULV6SDr+ymM
         hBdg==
X-Gm-Message-State: APuU4Z/nwcEmnq5k+T7DZYfO/CAJgtG9C3zuM3AOJ1XZqsoPOZVi94up
	J1WOPODa6X7id/I2J32sNkIqFakSY94YGDSzTS3SwgsERZnNkx8o2BRS24L72Be0rh2itPfmR2h
	vJ1XTJNMggpJX2MAzhVkTzOclrRJ/YzqYP+KXWrJc0clzZn4qnrP270Z9g+QbIuP08Y2GSzveIn
	YZ+Q==
X-Gm-Gg: AZFdTZf+UBKGKLU6Fgm/Jp+SAkZpnHrMxfc3AhKp5PBdHSA6OK4uIN5DAwntGXAO80b
	cP/ip/p2oSsLzUgYVK0KDIgCR47hqkcdcY80xBPSU6r7Zpov99TD3lHLCl8pFbMlu5uTz1Y0blC
	6es3Pz203gQFKp1dk6UFbBAnozCo+bNT0Hbsve9vZ+yyrKvABvw7V9tgEkCnlLdxt0aXecnpD7V
	IJj9Ztq2jdUuu7E8S4eBMcxS2hHJjUwK2E05mlzA/T52hS86bNaPxXkYZ7+gFk1ZVKNZI0u9FYU
	ddLy27MqCpbarXWGT/qpFIs/4O+2/rKvbDpgbfamTvkaa9be+o4YtOgQDe98HcKyDbWjyDu/8UF
	giMqhmYd6CR9byas47/547c2DAcqUCYp7JNSdSCYWIksAc2q4tbrJ8kKVVacNaPpkqqzH7C8=
X-Received: by 2002:a05:622a:e404:20b0:55d:37a8:9d96 with SMTP id d75a77b69052e-55d768e4598mr586479881cf.2.1796032289735;
        Mon, 30 Nov 2026 01:51:29 -0800 (PST)
X-Received: by 2002:a05:622a:e404:20b0:55d:37a8:9d96 with SMTP id d75a77b69052e-55d768e4598mr586479641cf.2.1796032289321;
        Mon, 30 Nov 2026 01:51:29 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c513ae8db37sm1133720266b.35.2026.11.30.01.51.27
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 30 Nov 2026 01:51:28 -0800 (PST)
Message-ID: <33a24c41-d552-444a-a67b-9ee3a2469ac5@oss.qualcomm.com>
Date: Mon, 30 Nov 2026 10:51:27 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH RESEND v4 17/20] arm64: dts: qcom: glymur: Add HSC_NOC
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
 <20261120-smmu_interconnect_addition-v4-17-be30526391d9@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261120-smmu_interconnect_addition-v4-17-be30526391d9@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-GUID: 6M1EWa_nUmTZQAUlc0QmkjIq-jZQ9j1t
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDAzOSBTYWx0ZWRfXzP4fd/4FViC/
 QNJ1vuEIc5JoKcxuCcTL/Up9gu1gCr8Q0rO6Qpg4ej0ZpV1PTIDQemQJlLo+0AMpO+LvkrE+GuS
 W7FhhKKgrI+HfOvU+CIjcWlgXhFLvLE=
X-Authority-Analysis: v=2.4 cv=OvnaWC/t c=1 sm=1 tr=0 ts=6b0d4722 cx=c_pps
 a=EVbN6Ke/fEF3bsl7X48z0g==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=zJRp6_cAMcgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22
 a=EUspDBNiAAAA:8 a=Ql_0gD-Md5tm3pNnaqUA:9 a=QEXdDO2ut3YA:10 a=zZCYzV9kfG8A:10
 a=a_PwQJl-kcHnX1M80qC6:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDAzOSBTYWx0ZWRfX1piXXybQCxjX
 wDayElJB1ozwJAtKj1RGabccQqnEcqsJdMSQ4kZScafTQc6PCMnkpb1cmYzPTdF+loAS6sX156x
 FhMzi7ITweh9jyT0UP9cftg3t/L8wSsjh2kO56+lmJoh73DDFOMzbaMJtV2MeRlo1SV/P8DirXx
 FNLp2fzZ6dBQPlBwsQW37NO8EcXCjLeB6NVc+L8sGC7G1/1oTI9MDtP+s/NMnxDGZf+gjyxjEln
 70NbtIskrUSrUUoKmbxBo98bilxN7/3+Hds9D35bkz8vLHwg+IFlThnw3WNglYbvPbmClL1sq2T
 GtpQqHKM4ES0ZegX0ZgsqjUHlc+jHck6KW7wiXKgnQK1tF+I8vLOpZmfmsHOH02hLYPvfx9uRCo
 ZBn9nNqtBv2lqGtD0lssFj3zZ7AtmIOOKHeAtjMTa6C2goMXXIKUqqHjfrxXRU2pvNhEzx0Y7sc
 6FHuMhYRAoniHbK5XAw==
X-Proofpoint-ORIG-GUID: 6M1EWa_nUmTZQAUlc0QmkjIq-jZQ9j1t
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_03,2026-11-27_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 priorityscore=1501 malwarescore=0 clxscore=1015 suspectscore=0
 lowpriorityscore=0 adultscore=0 impostorscore=0 spamscore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2611300039
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261130_015131_487675_E6B05BDF 
X-CRM114-Status: GOOD (  11.06  )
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
> On Glymur the Adreno SMMU GPU TCU is a separate hardware block with a
> dedicated alm_gpu_tcu master port on HSC_NOC. Without an explicit
> interconnect bandwidth vote, the HSC_NOC path to DDR can be left
> unvoted during sleep/wakeup transitions, causing intermittent SMMU
> register access failures.
> 
> Add the required interconnect to ensure reliable register access.
> 
> Signed-off-by: Bibek Kumar Patro <bibek.patro@oss.qualcomm.com>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad

