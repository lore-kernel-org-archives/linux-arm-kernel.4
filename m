Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8F5F3606A31C
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 30 Nov 2026 09:53:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=lT/qcQ+L;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=VB4doc3H;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=cXH6/txC
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=ygUp+ARNkBSxivEqbEGHjkDHh9agkuD6zkebp5baY1Y=; b=lT/qcQ+LscaE4Y
	tOUO/RZ6/Vj7vocV4mS7NmtK+UbRnWvsJ/13RuIcA0QVGqKb0whqxsjwodKbS1CzDJQsEU0wA9jKv
	aCo2dO0eZQSS+alJVoroeggtD2SDw2UZ4nFeuQPzu2Xw0+hYhE4CwoEGXp6t1Ir5DMPvbGf+bwmpV
	K5zqy7yx/NeTljOEM3uMzP8+QfBXiRx3jNA+zjbR12wEZi6VuWo2ofsFb67TNWF5sbtcAUjkzGM8n
	/ZfwBlxYTHU/hJGFHLznHVG3eb22xVUOGsxb92wQNO+DeOHUkHwUi2bUVmvAdeS+U0jRg7mc9vz0T
	Ix7GOXfocI1eKgA0W4WQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXy4J-000000040BW-2mmx;
	Mon, 30 Nov 2026 09:53:07 +0000
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXy32-00000003znq-2TBa
	for linux-arm-kernel@lists.infradead.org;
	Mon, 30 Nov 2026 09:51:54 +0000
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AU9Upmb2375728
	for <linux-arm-kernel@lists.infradead.org>; Mon, 30 Nov 2026 09:51:47 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	ygUp+ARNkBSxivEqbEGHjkDHh9agkuD6zkebp5baY1Y=; b=VB4doc3Hb6nXHtQH
	oM9icZ+GWD//q74TQY2fzhi2BSffmiBJwZ5EvZWS9KW8PVd7DWRgcT2XN854CCBF
	Z8vWuCRrt9NRgexmnyhoQRU0ehHT2sNg0TQCDlhHYkefqA7wFNxDtCat+WkOgSYZ
	zhDtGT413ATWkD3EpsfHfVQ4QGz0dV660uYwTRGET3Ehi6T1BNEak6Gd8qTNbzVT
	q42YMwEgl4U+gX/bnrSnQ028vSvv0AR7jWeFy455w+dkOjZXwqRo2RyF5I/eagWL
	1kpBzl/gE2VVPVe9JxUEfVdwI8/yKPOg+ZlZsLUIRnXiwA03scoWxvJmXPMxI3vX
	qFUV+w==
Received: from mail-qk1-f198.google.com (mail-qk1-f198.google.com [209.85.222.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j96c0r522-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-kernel@lists.infradead.org>; Mon, 30 Nov 2026 09:51:47 +0000 (GMT)
Received: by mail-qk1-f198.google.com with SMTP id af79cd13be357-94964828890so94804585a.3
        for <linux-arm-kernel@lists.infradead.org>; Mon, 30 Nov 2026 01:51:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796032307; x=1796637107; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ygUp+ARNkBSxivEqbEGHjkDHh9agkuD6zkebp5baY1Y=;
        b=cXH6/txC5O6nu2dARW6Plx8LzGb0+Zwpa5VtQnORA1gy9a3JO57sHzD0J3o0yxHN0n
         uEmhpPsGZjgi2p+SWkfSdykoSfatJoLDT9GGMSq5Tcb2jhmzX8OH8fWhHI3pesUPNp66
         eohMl+AU+v41zibEEv1B8cdpDowXou4bobm3hY5JgdDz9M/bPC81PPk9XcGBfx3/xRPO
         FDIHCy4S13c33M44Qm80z5ljXtbxnzYRNZfa9C+sd/+qgpr/tJFw6/0nio5Si9nOAFhB
         AhXZm1pxJ7yrcqq/HON6liVXdatWisylPgd3v7LvIK1RjqDPaen3qOxhLXA/10kD40va
         2Iyw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796032307; x=1796637107;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ygUp+ARNkBSxivEqbEGHjkDHh9agkuD6zkebp5baY1Y=;
        b=e1cX76NrcEfTX4I7O2HL0SrzKhbQ+n0rlhR/wiAWxKbgXjOkukArHyNbaHX6btpLpZ
         ZdGYZgGPs9TMlOmR5X/yaMsiokPMCpJsBbjPVPgjil9IBOD4pbEVsgtsgS7oppXroFnQ
         8kvM6mzJZ4uZ+GfgGHQIxnbGKGcKg1g7/390syDVsEyqie2KXtYYK0bAbJ/0dYo3RyG1
         IUGTYVwv/0eVgi06hf+Qs/Ku99fYRlCAxv10lW1KOLp5193FXD7u/Uu8Yk5kXiY6cyyN
         +kzTJ5HvOakfodQ7NZu47qpPOEVzBO5pmR06bySTnAZA+ivY+kREIuO0toSThqEn2GBS
         09Vw==
X-Gm-Message-State: APuU4Z+KdBoKiZtoIbJe2r6thjf85MAR1pU3XG4WiN3pY1CG0lQFOmCM
	5/wRSdwg5fnR2aaP1iStXnjTXhSCKQK9rXqgMG4ezp7Ki+QggkHnRizxwIqxSfIaDlaVMAldpMv
	cAXhRQs8H+tu7hm5FAIHPzns05YykglkV94DpRXc1hq5JPo9RVYR6Kn1Q8QnjTHXBHYUU22fAE9
	WJ1g==
X-Gm-Gg: AZFdTZc1DZqYB2SAnbCLMmIWfytKNQNWh03yvFPT+fPMq5q0jHehOuKpYOwWI/SDoxu
	y5Ii62NfwiOGUkDF0uMZX0YWffOWmLQpSIJs4xFBJUfyOTe3Gh4kLqwcpFj7xfBeXo8Qce3/Owy
	bZE7WldG3ok6uErqpWebk0UgGeOe3Bara3dWuHgLIe4eYSC9yILOpJYq4DtRpCyzkxyh0y3P8SY
	Q5naGY7hx90Cm0QPz9VyxRn6NDL18CEIhjhdeI/SG94dQwSps6JPN1QLlMYrrNl2tUkxqwHTfec
	Z9CJzrLmDmlJV+MxY7NctFyykg17UqokEqAhKEvdPYY8HLWbX3IsQkBkQsmHAz2VbLHPRssYqGS
	EXpJseP1Ab/c0Qvd8UGbnhDGOTbSGK1SCBv1wVD0BMSuV7XLjo5hhTSHFhngdtNbvyBfq33I=
X-Received: by 2002:a05:620a:a40a:10b0:949:95d6:4039 with SMTP id af79cd13be357-94a2e7717b2mr1219710085a.3.1796032306843;
        Mon, 30 Nov 2026 01:51:46 -0800 (PST)
X-Received: by 2002:a05:620a:a40a:10b0:949:95d6:4039 with SMTP id af79cd13be357-94a2e7717b2mr1219707185a.3.1796032306422;
        Mon, 30 Nov 2026 01:51:46 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c513ae8ce16sm1124342566b.37.2026.11.30.01.51.44
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 30 Nov 2026 01:51:45 -0800 (PST)
Message-ID: <d5d06e21-82d1-4388-966f-149e68577c7b@oss.qualcomm.com>
Date: Mon, 30 Nov 2026 10:51:43 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH RESEND v4 19/20] arm64: dts: qcom: hawi: Add GEM_NOC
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
 <20261120-smmu_interconnect_addition-v4-19-be30526391d9@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261120-smmu_interconnect_addition-v4-19-be30526391d9@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-GUID: WUnFabt_o2scfx1F0xj20ib_jqfdV-GL
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDAzOSBTYWx0ZWRfX/2w6o5UmE/OF
 bQK9WaOkdg9D+K+jaJ4SULkD4ceGkTaRoGAJIDCn6S62VM1qIn6N2dP/YgxYTdW4mU0/XacxtuS
 W2/WtyzgG998Ixg4M9gi8sotQ6fE89o=
X-Authority-Analysis: v=2.4 cv=OvnaWC/t c=1 sm=1 tr=0 ts=6b0d4733 cx=c_pps
 a=qKBjSQ1v91RyAK45QCPf5w==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=zJRp6_cAMcgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22
 a=EUspDBNiAAAA:8 a=EdqLEfvIscyUhf1CPi8A:9 a=QEXdDO2ut3YA:10 a=zZCYzV9kfG8A:10
 a=NFOGd7dJGGMPyQGDc5-O:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDAzOSBTYWx0ZWRfX2Nmd1yfhpObs
 nQEsE8jzqfVBdCX8Py+uvR9QHGBTVz0up2j31kDqQM+AyZbLk2XDENJBoqafxJmyDzVdGZwE/mZ
 Blf6pN91daJyzlAiY6TCkYJQXpq2prrAgvJKwieSy1SjhUb1x+HaDX5JNUC2MEEY28jLRbj7vtO
 eS3WprlkQNAHwI9ltlhyvPwntIxagucth2z8wU8EhZFvzoPak/M+DPjvJ0GydgSt50g8uPv2VbJ
 U9Du0+/dWtR/g1DSAFeBgwmIgLUM/0dUKLfxRaEEG6/28YrLITUliNMvr4Xu/T58nTk8NHzkcA5
 PmFOK3Fmen8sVyEPe2CuGbcomSko+M4RLHs0JxW6pm7xykIyiTPf4GYEYKMXKE3r8ZF41+Wycz2
 kAzaIiN1Nnn/WCNRSVgYQKah/VFHz9YxPxBnBY19zFDFDsWg21N+xB7OVHxtxpmrPrHaft3mver
 7sdA5ZKbS/4CLJSlYgA==
X-Proofpoint-ORIG-GUID: WUnFabt_o2scfx1F0xj20ib_jqfdV-GL
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_03,2026-11-27_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 priorityscore=1501 malwarescore=0 clxscore=1015 suspectscore=0
 lowpriorityscore=0 adultscore=0 impostorscore=0 spamscore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2611300039
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261130_015148_745035_12677F97 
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
> On Hawi the Adreno SMMU GPU TCU is a separate hardware block with a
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

