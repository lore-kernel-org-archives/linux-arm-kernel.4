Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 61221606A33C
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 30 Nov 2026 09:50:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=gZmMwBbq;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=dgjFil+0;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=DXlwNITp
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=NBHocJPkpBQQgiWYo/as94HG8cu60HuK0lzDAv5G2OA=; b=gZmMwBbqICmzr9
	/s58Bnk6BL+6718wastZ4pgJj2yZzAE8W3Gf1w89qtXQg1FM5UzCwaPc5g+4cNAhefrjEGV1gGWXF
	lAO0f2gfglKvL6U3gpABVsIf3NZQDxTuFAhtf2ev3D+lGEMIHwnu1Se2IqRrwiI9XOAChGOYrZIEt
	TGCjy33skoeA9zQtmpjzXd6IEJPKiz+1O6VNmJ3n/yMced1/x+J3gVgFuHzHFffTxM1j6B0Yi08rZ
	vt8ut5pflXIMoorrCDz12y/MPyE6PMt3oKKzHbxaJ3LccM9OI16AIAKAd0QJl+X+WkeVUjMMYn/yB
	8zzzAGHuDPk6mifGYd/g==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXy11-00000003yyr-1A6m;
	Mon, 30 Nov 2026 09:49:43 +0000
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXy0t-00000003yvN-0LCM
	for linux-arm-kernel@lists.infradead.org;
	Mon, 30 Nov 2026 09:49:38 +0000
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AU9V48n3220124
	for <linux-arm-kernel@lists.infradead.org>; Mon, 30 Nov 2026 09:49:34 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	NBHocJPkpBQQgiWYo/as94HG8cu60HuK0lzDAv5G2OA=; b=dgjFil+05vMTqy3j
	8PLcGOHhmmYdlNwC6VusTIDdmdAG8qDxuA3Kh9fIs+E1RCA+/1qrrBQIie2MRZ2s
	E+xRC42wiE95NW+9p8UYnXTv4lB/gjOEcS62hFcJ8g7gDWl8AuGq3FQjBIn7pdfk
	hZ/9jvUDImM6Y++KnlpVVtskziEifIh7dpaZNePQG93Ok7p/o6zdmNGU5tEt2pCe
	I95PTuBs2+GJTaT5UyqWuvL3FVbxnbcsrejeXFs2py1JruGNdeWLryrJdyKQceKE
	4BW8U2DFCQ1WnfSUiSZn1MUB2EktzpCcEvgcd3KW3RhQynZ/zHIt4G8ooaK6F18G
	VlH95A==
Received: from mail-qt1-f200.google.com (mail-qt1-f200.google.com [209.85.160.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j7mnep1ry-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-kernel@lists.infradead.org>; Mon, 30 Nov 2026 09:49:34 +0000 (GMT)
Received: by mail-qt1-f200.google.com with SMTP id d75a77b69052e-55c4997063aso28235041cf.2
        for <linux-arm-kernel@lists.infradead.org>; Mon, 30 Nov 2026 01:49:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796032174; x=1796636974; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=NBHocJPkpBQQgiWYo/as94HG8cu60HuK0lzDAv5G2OA=;
        b=DXlwNITpqB3mXrWxU0P5EhMMTOK73KhN/099M6Z9y5IuKPtTEZUfmiF9ufkwjleNkH
         k2xCFw1tfKZHK/owXDcHRR0U3LSH9JLFjYLW+bV4JjihMH+bEtLwjh8FJ/0+R7Z6s68Z
         pazAxj24SPzIqyLR6H2aIEpqYOIB6qvLbHDRjLL/OmKvsDturwbwxc+5dbtCVJkcMlcd
         UqbwdO7tvHKjau0T/+Jm7N384S4tbtG7NzjH9t+G6jcoQOj94RQeyeen0VmlN7F3L+JW
         r0lO8NYgUXo0bSbkqmIuMrzYYIy5DWvgY+HdSuMeMwdLm1emJVU8zTr7/SzFAdpcqwa/
         mpHg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796032174; x=1796636974;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=NBHocJPkpBQQgiWYo/as94HG8cu60HuK0lzDAv5G2OA=;
        b=ywqsitQLtC8yYyqxyP5xSEg922ycyj58loSYYSrE/1LM+Lp5YPJ4aDraKZkcbICxQl
         VuHbwMV8us+ijGVHZbAS8K0WxQhkixq8R3m5JYKBYcdW+4F10mPkSUN5EuwtdIhMJ0M1
         P0+X/BMyEJu9xnpwDQAl41YAHOSCWbWVctuFnxMxpGBSenoMtLFo3I33n0yMI3gYm3+4
         XY29TtH657QRvU0e6zts00/vOybnidElrIfOi3N6Lz16oxg28p6gPtKD9+SZee/u3LIY
         M/GzjRi/SIiePSHxn381omcXzkQAzaWvkhQs5r4glbv3NPcrZmOoeZ9YHhvgZ+HLdMnI
         eAkw==
X-Gm-Message-State: APuU4Z9bPtYLql+BCL6iN1K4LRvl+8yt/CsPouajJRWF4D/HVG42lAp8
	xdWXhFSnZC8FizHwJW4po4E645OP+RcYZ0b7Wg31tCzMcv7A4SesORqEe2S12V7xfTIjE/HeiLe
	cZWQYitWbhdtLz5EjHyWRE1PzvkoodidLUc4AalyCekdw9QVh/S0+fSOe73/gxx49YrKu/Up07h
	VwhQ==
X-Gm-Gg: AZFdTZfDTP0xf/81gB8YR7538aS6p2Edo9dGfKlA5jJyLpA0QV3nES34BuKiQxjnB6S
	Wt6dfwFWhsERpw4iOqCCjykwNIqxgNOsh7uEDlwy9F+stQphoe1EEwMnoAqZCvUUHwbR7q4ldIq
	VGXDH0kY7aTi7/sTRrRiOCS0hEzR62CEU13C+7WzEp6zq/PecsB/F850P7qUYTFpecutuECvzts
	VF004giayddQDyc+ETZhOMOZejMGt7OnHYoneOVG6kQZND+gu9d36uJEvhLi24lOLdQKLHacDPw
	dksFEbdct10xJTukwfWnFuwIVTnFjnFiKrnTCwJzndto9V6HFiiOcLo2wtZDBnh72SENNyPS70K
	IyVp98iVB+7Nknn0SxiEaja+sTPBTj0CcEhC47TWF1n080arokLy819FVv16CRNKTicEXNc8=
X-Received: by 2002:ac8:6ec1:0:b0:55d:3b63:28b6 with SMTP id d75a77b69052e-55d768c9f37mr618782331cf.2.1796032173489;
        Mon, 30 Nov 2026 01:49:33 -0800 (PST)
X-Received: by 2002:ac8:6ec1:0:b0:55d:3b63:28b6 with SMTP id d75a77b69052e-55d768c9f37mr618781971cf.2.1796032172982;
        Mon, 30 Nov 2026 01:49:32 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c51fcffdcf0sm160251366b.26.2026.11.30.01.49.30
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 30 Nov 2026 01:49:32 -0800 (PST)
Message-ID: <45f18994-fa80-4ff0-a54a-0bf8e32e676e@oss.qualcomm.com>
Date: Mon, 30 Nov 2026 10:49:30 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH RESEND v4 07/20] arm64: dts: qcom: sm8150: Add GEM_NOC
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
 <20261120-smmu_interconnect_addition-v4-7-be30526391d9@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261120-smmu_interconnect_addition-v4-7-be30526391d9@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-ORIG-GUID: CvmmYRwbRVteL7jjt7X1oq0iCxjBOhnQ
X-Authority-Analysis: v=2.4 cv=Rf8FmFtv c=1 sm=1 tr=0 ts=6b0d46ae cx=c_pps
 a=JbAStetqSzwMeJznSMzCyw==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=zJRp6_cAMcgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22
 a=EUspDBNiAAAA:8 a=eTvmNgPZDR2eqZchzDIA:9 a=QEXdDO2ut3YA:10 a=zZCYzV9kfG8A:10
 a=uxP6HrT_eTzRwkO_Te1X:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDAzOCBTYWx0ZWRfX1GMQazYhcgK5
 e70oOZaw7Sor+7WeGlB7xFPqH5ImADG87NOP+JD8sRwtxyw4hcZUYiMZydJHC9PZE3ZIBz00bUE
 BsVuTwWS4mXi2d245bGtegLI1x45wbBehDeya0qcOpp4cDD2DqLRwKGqFKkFZwiLfpoOYKaDwOm
 Y49K3ibAElgo+3Un7rZD5cKLrE+sQM2G279jTMMFrZhNXTTlOg0QskHEqE5a8fRSztS3OT8aMmg
 IgCq/b9O14jG2dSdSRerv6g6H3Y136Tsu+QhCHfZ624jpqHRVjekQ0uepmYcMGGcBg0dKMEtJDo
 BNc/e2/ICrT+Syw1zSVQhEqj+0+G+HHorw7RRsKse8pjBTHHbyH74YeDE++EcnNcQ8UwtwB9t8z
 layfhqfIaxNPZno1av9piN+zApuO/E3+DmJf66Hb/uLVoV44uLadf6bP+tIzMTh6OtIfN3CeGC+
 6Kvy+Tur/D3WE1WQrnA==
X-Proofpoint-GUID: CvmmYRwbRVteL7jjt7X1oq0iCxjBOhnQ
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDAzOCBTYWx0ZWRfX0dDkZmFlDmy9
 R6wBPDlE1w6vawuqT/n+Hlhho3nf48+gYKgqvUJQD+4sSHMtVyXeJDexIvDwodg9iyOq6qNhoWU
 VBSonODN1Zi+Msbhp2hkdyZ1y/NmIV0=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_03,2026-11-27_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 clxscore=1015 spamscore=0 lowpriorityscore=0 impostorscore=0
 priorityscore=1501 suspectscore=0 adultscore=0 malwarescore=0 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2611300038
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261130_014935_131406_1CC1FC30 
X-CRM114-Status: GOOD (  11.28  )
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
> On SM8150 the Adreno SMMU GPU TCU is a separate hardware block with a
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

