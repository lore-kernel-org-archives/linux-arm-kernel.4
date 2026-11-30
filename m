Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0EBD6606A325
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 30 Nov 2026 10:37:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=DMVPOvmF;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=BVg/rSQK;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=LtboOryZ
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=EOlp23YEi7mIcXCKJINQ+9lu/DiG2s/cMX9L7C5utVk=; b=DMVPOvmFnRTFw3
	1QMInG8n4N8W9g8nubDdJmJP7GO8W/y4U4JbGDTwjlQt4ZOh5U6DndKeqxDv06Zg7XeZMB2f8CBRg
	K8e7JOWmzbCQ3iQvkGk1eww28utwe3bMYMHdqNYeWEs1ACiYYCcb1cU0GkjVDWG0C+gs8bzxbHk3n
	mLJDGG+jBEsx8oQ4sjv2Wg1iQBiZLkjKm1TSdqiFHaJzF08XVIPHUqHNeyma3KmtSqu8ddosSOLS1
	eCvnMXlk235BxjD4PNQQ+C00Tb9n/xOIyQRJqvQj8noDcgpIO0JAGdBL6IAH8uJERAb2FdRfApetb
	Fdnazrpg4V+N/DZJxC1g==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXy2G-00000003zTs-2vch;
	Mon, 30 Nov 2026 09:51:00 +0000
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXy10-00000003yy4-2Cjn
	for linux-arm-kernel@lists.infradead.org;
	Mon, 30 Nov 2026 09:49:45 +0000
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AU9UxEu2003999
	for <linux-arm-kernel@lists.infradead.org>; Mon, 30 Nov 2026 09:49:41 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	EOlp23YEi7mIcXCKJINQ+9lu/DiG2s/cMX9L7C5utVk=; b=BVg/rSQKqeYiukEA
	CZrUZ5K24/88okoOedykaJzLRRQEd0x/aXUQuef+lEdyHIDlj0T819F8GV8EnhfN
	63aV1zIcmr5mcz8YoBqx+DTBiElnjd1r6e3h7o0SCykp2hGoir5A4+I5ERLbHp4s
	DVZpjjAuo+SydXuIAl2usCDcb6nPOBEAfFJ3TaEdlkDlqkvGNz+sYMz+W4ARR3ha
	a6mLbTJrIIY2wG5iFi/GRuS+sKfyqmmjLt1Kz/IqNQpeFjAYYWlvcszAPaVPAmcy
	ydZzpIpukHyo7f/iEWfjw7ax7c54KGaBt1sBRY07cIvTTzUrjEhwPB9vG3tDHaVA
	e+6TlA==
Received: from mail-qt1-f199.google.com (mail-qt1-f199.google.com [209.85.160.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j9477gq49-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-kernel@lists.infradead.org>; Mon, 30 Nov 2026 09:49:41 +0000 (GMT)
Received: by mail-qt1-f199.google.com with SMTP id d75a77b69052e-55d3ad11f50so14351571cf.0
        for <linux-arm-kernel@lists.infradead.org>; Mon, 30 Nov 2026 01:49:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796032181; x=1796636981; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=EOlp23YEi7mIcXCKJINQ+9lu/DiG2s/cMX9L7C5utVk=;
        b=LtboOryZQxgLuVSVzPodE+mlYL7DUPVpEKhlGvraJ5xwW41SjhkV6QE5xxsxSRy31A
         mezDB3zTUJd93YZurLq8SO8Y6el21dYgrGSsRDBGEG+noIUyZvqjemqhxIg5Xu5S4c5L
         emkCTvcwDugbe8amrbOAY65ZSrXWlsTOePxGXnCNg+KvgcK2wVJCnDIPUh+m6ioAM1YY
         QjnIIEer1qLDHPuiHXBJrLpN9BAfcpbl0LLoddJ9o8PAVISyQdKwJfNnaA38j5wCrAVB
         W1E3ANFSjeuauSzgu96xrCNXEYu6ZrMyUL2OX4xymImkv2cJJgvwN5ToCXf1hXVAmKN6
         qJ+Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796032181; x=1796636981;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=EOlp23YEi7mIcXCKJINQ+9lu/DiG2s/cMX9L7C5utVk=;
        b=YuEW6/KqEKHu0iIgevB9nsXOqhHOm4TFxhr/pu3wkEgWj0PWvyJEIedxpfAOOga2Gx
         S222blH+beLcOeyPplfpc/AS2cix7+8f1uFeJaiu/3N2Da3pu2oHrrQw0K+kHRnOERSZ
         Enhq8WzzTedUaQyJRdXtMaJD1NGaJmB6Mdyvr3QOy9QfBms4kKUv36De8GcBODElttzl
         VZ80YyCs9WfiPoF56TS079UdtDOlkQgF8I0zkooKAELvs3KCxHR6+WAIFPFI+JyH04tW
         0RGd49AfoJDOTVOU2ZErkL+zWDhIM5z/wLz+sUV7eXr8GEvbo47tS52rzA9WtUbx2QsW
         A3aA==
X-Gm-Message-State: APuU4Z/fyKOJZH/0YhetO9pf/6K0EC+o8iBrFI08grJ6HdJVbLZdD6hU
	pyrQS16FrBr49PzjcfkKJnuhJ/b4ghXso2MV7tRxm7RmFyv9+X3wxePNwiVBrKQZctlGPExJMWt
	G54K2jHJZydictiXXtOxv2vEw3KmgaRQ76HEPaW/Dp2f0rOZeuKyILM9sXgkVFgcae/h8XsQniy
	SGVA==
X-Gm-Gg: AZFdTZecUTvt4ICpieCFsABS19LqA9haNlMWXZ4cXB/qzsYdLeOkGCoPYcSF6DpXSD8
	fIVHJYneJdyULyrM18Azk8Nr2Ig4GrOJ80BuTxv1jP/8HHzCUTtxFHTSmTs6orgWzJz/0roO338
	T/f9GoQyuA6c/CxAjVU6ZdXboOUFILfLOxz2xE8HGvBpezth8xnUtDVz53ta51S9gSU94dBXSjl
	O6Tm0J4WzYL3SC72Xcf3i1N9hVhEMf0H2bau2O/D39ADtfbH6hRzXXzsbZc3Cs8/0A0lC04xXAp
	Sa3TV81tHtiz4OCKXHtH2RUktILA0RQcHxI+r9najPignmIJRTO1AqOghRKYomNCQjozzjx/L+L
	AqMujahTSpzP39AXwxokunlg+nrmGscs5RLAMUvxaZZO3OEuLT7hTnQ0Qz5dLMqGF2lUXmzo=
X-Received: by 2002:a05:622a:e409:10b0:55c:3b7a:3cb2 with SMTP id d75a77b69052e-55d768cdf01mr564276521cf.2.1796032180503;
        Mon, 30 Nov 2026 01:49:40 -0800 (PST)
X-Received: by 2002:a05:622a:e409:10b0:55c:3b7a:3cb2 with SMTP id d75a77b69052e-55d768cdf01mr564276221cf.2.1796032180013;
        Mon, 30 Nov 2026 01:49:40 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c51fcffdcf0sm160251366b.26.2026.11.30.01.49.37
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 30 Nov 2026 01:49:39 -0800 (PST)
Message-ID: <5964cde7-54ec-4782-961e-86388b6edefe@oss.qualcomm.com>
Date: Mon, 30 Nov 2026 10:49:37 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH RESEND v4 08/20] arm64: dts: qcom: sm8250: Add GEM_NOC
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
 <20261120-smmu_interconnect_addition-v4-8-be30526391d9@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261120-smmu_interconnect_addition-v4-8-be30526391d9@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-ORIG-GUID: y70TlqL0rb2KDJDCCx3X_g0C3O7Ar_dx
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDAzOCBTYWx0ZWRfX8J0unQhaUykg
 f5bP5UR5ye8ADMO4j9RgHB0SntApGvRUAOqWPR6o8+DN8CyBXBcrZrnTCCREpJGrobX7mZiX4MN
 emMfHowbrjglODcd5MXlD0sFRAAfRBE=
X-Proofpoint-GUID: y70TlqL0rb2KDJDCCx3X_g0C3O7Ar_dx
X-Authority-Analysis: v=2.4 cv=CN6/zhrD c=1 sm=1 tr=0 ts=6b0d46b5 cx=c_pps
 a=WeENfcodrlLV9YRTxbY/uA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=zJRp6_cAMcgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22
 a=EUspDBNiAAAA:8 a=hjoFGZ7mZGlOR1woDgQA:9 a=QEXdDO2ut3YA:10 a=zZCYzV9kfG8A:10
 a=kacYvNCVWA4VmyqE58fU:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDAzOCBTYWx0ZWRfX2t5WH5OOGr16
 MeVzt/4XdIBP4ZqqpYr5iLEZg346WXAaRkYafIM2+l/SnCoAwl9E/pHP0jB6jbVgGyysognf3ur
 THipY3UsiYI7Luh0OiEZuk3NDyiiRsyx1P49kp6LSH5RhvbTv/q+rzyD81nWKCLUwEIdVwUHE8B
 lLZpml/jRLmc7q1HncgY62oUIxW0H0thUWwF5swcRapwLCt5qBNKeMffYoSvguYh4x48YbrOBZx
 N0CkVFbA1LjOlvI9mtPNi4RCfe/bCyja6ls2vwjpe17yFqxrIj0QkkNn78YEQsls88KEXbQk34v
 hj+8P9UpEcVlns06HwOaOpfg32fQqDX9e/dvAIeILJ0HqhRH7iywTZEVuDt8LbflQLbXUjOsf6G
 BUDlGZTOVa+ErQZSJVxxm43baZE/nhNUvJFG1CrKHziURNNPtHHbpjXOOiD2GFypemxo8UCqQVQ
 PPOVTQn9CpgSkyCUpjg==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_03,2026-11-27_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 impostorscore=0 priorityscore=1501 spamscore=0 malwarescore=0
 clxscore=1015 suspectscore=0 phishscore=0 adultscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2611300038
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261130_014942_681955_FA4A8C59 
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
> On SM8250 the Adreno SMMU GPU TCU is a separate hardware block with a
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

