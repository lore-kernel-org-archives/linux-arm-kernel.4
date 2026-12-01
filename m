Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 91545606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Tue,  1 Dec 2026 09:34:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=gprKDw0R;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=O0Jj48vt;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Auz9Gk2K
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:References:Cc:To:Subject:From:MIME-Version:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=Sn0Pz8+Wxic8UvLElJ5g7oLLroP87CmRcsw2ltguTdc=; b=gprKDw0RMq9hzk
	gLisN53fXXzrjOcnwnmKyJ/s0MkTVB35nDTzQSEpUgysGi/Hfm6nBDynPgRSlwFbDq8sqAj0Pleji
	G+aW4+WRAEnbEXJIaVJpFlun9Wn37q8fA4gFEduSwtM1EAW6304Rm01UKlrhYvSXvkQJyUUzMOFh1
	1I+gP5OdEITqCZp+g3To79AR8iiC/Na9V+GyDmkJxlAIFbdq6gtWdb0wayhRnpT6JdS5PhNfzrmMF
	XDzDC9A6palrSjqtgJZkupwSgPSG9Gd/CjW3NEeD41jZfHPxkrLqMidxqKGE/C3sUWFHnaH/mStF/
	iaRPggxvJYDsuUrlm6Ng==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYKFy-00000007D8A-2MxL;
	Tue, 01 Dec 2026 09:34:38 +0000
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYKFv-00000007D7R-2gc8
	for linux-arm-kernel@lists.infradead.org;
	Tue, 01 Dec 2026 09:34:36 +0000
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B16mijt469124
	for <linux-arm-kernel@lists.infradead.org>; Tue, 1 Dec 2026 09:34:34 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	Sn0Pz8+Wxic8UvLElJ5g7oLLroP87CmRcsw2ltguTdc=; b=O0Jj48vt/kk/oRzm
	8vNGOvE3U79amAQt0THVVc7LGMAySc40YlOWOcVyzi3dFXQf2eQoZQOLtvHtlyKy
	RiJPA2MaLpryO0GGcLyPolqBapiMOTEZGixW4x3EwY5+d+PWM3SNWtNcHNNYgqCX
	lZxSKwbYfpqSB3KOtRMFizQDo6Zmsc70Hvr01rcIdtGTEopT2FcXuPUSNrsxq/ap
	rFStwfyQ4iUe855c7R5WgC9hSqEEqMMWSwy9D7iy46HXMyRYPaioT5xDmbbVXh8z
	woa5lzkce+tDaj2hQFH0IODzXcjzeKwkeQUe/eLHELFm4T15rVKDj1VYTT8RUa/q
	DJEtAA==
Received: from mail-pl1-f199.google.com (mail-pl1-f199.google.com [209.85.214.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j9sa20pkf-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-kernel@lists.infradead.org>; Tue, 01 Dec 2026 09:34:34 +0000 (GMT)
Received: by mail-pl1-f199.google.com with SMTP id d9443c01a7336-2f0381f07a0so118653745ad.1
        for <linux-arm-kernel@lists.infradead.org>; Tue, 01 Dec 2026 01:34:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796117673; x=1796722473; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :references:cc:to:subject:from:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=Sn0Pz8+Wxic8UvLElJ5g7oLLroP87CmRcsw2ltguTdc=;
        b=Auz9Gk2K6LdKH8c8luchg48MzgXBn8zDjwCTVFaKZVnR3gaHVFA18DXC4/tuc0LkG2
         /WfzEGXz7PhcSiXYZ8FRLc7/NU1YdSQ8WzQqMjJak9+RSsj2R4lVNFwL+Iv6a3JdYgzC
         nWkE7Kp80gHp9MEUxjUBxBH9sr4sDK44NIuxQ9w772rGXBCRBPm+1+iqmH3uV8g8F/+4
         BCcgNps/0DQ0HYNyhJ9JTVD2Mv2iv6pWcKImS0YfIDphvbA2j1uvLspL5ZfSEOTP7raj
         fe8nzGehSe1x6cWi0TlLhnaL3hrUW+DewbF4snepZU6z5HMMzvLwskT727K8WDz4RaxK
         jKCg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796117673; x=1796722473;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :references:cc:to:subject:from:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Sn0Pz8+Wxic8UvLElJ5g7oLLroP87CmRcsw2ltguTdc=;
        b=l6N5u5BNT2deOAzj/P03zoqkpuEhRQ0w94teZQjs85fEXxQMW6a+F7TSLS1pZPeMRJ
         JdMuFan1ZxXhmYszLbh8ZcKqXSn84d4j7JU4uShWBA4oWkLJegrUyYJwpeNgJru11X4p
         Q8MKEF7/iiLLGhs/rxz9/aSIrGUvGwgHOHD9LOu1YIIPG76hE/5JkAYrDYhzQpcPpILW
         a0HS83hGbAsPjLxenibsrDc+6GASQ5REZWqLRa8JXRtMKQ9+ZiEctB0CZuTGb3oGZ6Z3
         t7uLySZrMninTHIuaztyIuq9Mr1IuenZqLdDFLT6fce7nAKjjuz5RUGpmnQMf0wUWsYh
         5wAw==
X-Forwarded-Encrypted: i=1; AL+hErENzV0AehtUIXVu1+CQQskssTZUCBjGIGp2whO096Ny19+Y2WCgfIiCAbWlgs1olnx4n3fkRBzoOSworjEsaQXH@lists.infradead.org
X-Gm-Message-State: APuU4Z8/gAtBYkOhk+Rls7shJhZ4TUfWYFS4jHowMl0iXYI8bcbAOF2y
	aJSE3jvjk7BWaCTcrBpIOUJkgTkAq5E5H6nR+XPgBG6Qc7un5Nur/Pk6cQc+1kCgHfh8VI9NI4S
	S+d4Bp8fAjLpx/xxm7pDfLj0lg/t9kxKMY9wKU97mODewxQbsvciATgceC3g1vKPr0+qLluV8RE
	5ZTv6p4Y86zQ==
X-Gm-Gg: AZFdTZfvTXOJ00XNNsudLAh2xFId7J3k11Pp9wJw6QgBLCfauZcBEnspKSBakvNzjN9
	+NyxXJO9W3or2xEZ3CMq7rYz8mkFM2w+RFE5DJOuXYMz+n5qRcZHBqPWNjCXtMoicwQgLqy95gE
	1bcOPYSbHB8xwj68NfBmKy1GymPAFObcE7NZBi93WLb9o3iVBesS+4OB3UhPLpFOyqFa39s9t/A
	pfZwE32cUKO6uH6Gihy48VVucgfMrU11XG2DMzQuIeuLlLJP7cTK4T6JHTUHLKnmPg8x/aEc4Mj
	XkqyNl6YxkdiLrfyt5IqOvY+5TtpMXEo3386UVINOdR5z8rKoG4PxGrfF90kdPqw6U8LA9i0DUb
	RtisrZGtbjDX71cvob/2QS5WgyJHd/gxbmJyrm2zroG0HBLsIhu1Owrvt24MIgtcDe0UvUih37v
	hGeP+w
X-Received: by 2002:a17:902:ce8f:b0:2f0:ea79:1280 with SMTP id d9443c01a7336-2f0ea791333mr136149485ad.41.1796117673156;
        Tue, 01 Dec 2026 01:34:33 -0800 (PST)
X-Received: by 2002:a17:902:ce8f:b0:2f0:ea79:1280 with SMTP id d9443c01a7336-2f0ea791333mr136149275ad.41.1796117672666;
        Tue, 01 Dec 2026 01:34:32 -0800 (PST)
Received: from [10.218.39.50] ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f0fe7f9d1asm81205545ad.54.2026.12.01.01.34.29
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 01 Dec 2026 01:34:32 -0800 (PST)
Message-ID: <501b7274-601f-454d-829d-82b1d0dc8ae2@oss.qualcomm.com>
Date: Tue, 1 Dec 2026 15:04:12 +0530
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
From: Vijayanand Jitta <vijayanand.jitta@oss.qualcomm.com>
Subject: Re: [PATCH v5] iommu/io-pgtable-arm: Add support for contiguous hint
 bit
To: Jason Gunthorpe <jgg@ziepe.ca>, Robin Murphy <robin.murphy@arm.com>
Cc: Daniel Mentz <danielmentz@google.com>, Will Deacon <will@kernel.org>,
        "Joerg Roedel (AMD)" <joro@8bytes.org>, linux-arm-msm@vger.kernel.org,
        linux-arm-kernel@lists.infradead.org, iommu@lists.linux.dev,
        linux-kernel@vger.kernel.org,
        Prakash Gupta <prakash.gupta@oss.qualcomm.com>
References: <20260921-iommu_contig_hint-v5-1-e7fbd1c3774d@oss.qualcomm.com>
 <20260924001502.GO1540250@ziepe.ca>
 <CAE2F3rCVh0CmW6+a__PcCrBgsMJVompKJX_qYBdQ=exj3bYtCg@mail.gmail.com>
 <20260924225340.GC16465@ziepe.ca>
 <7ab6eab6-ec6e-47dc-b387-eb380e2e365c@oss.qualcomm.com>
 <52ba8a64-2d3d-4c3f-ae8f-54ab4f0f164d@arm.com>
 <20261009163232.GB14213@ziepe.ca>
Content-Language: en-US
In-Reply-To: <20261009163232.GB14213@ziepe.ca>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Authority-Analysis: v=2.4 cv=A8/5rKWG c=1 sm=1 tr=0 ts=6b0e94aa cx=c_pps
 a=JL+w9abYAAE89/QcEU+0QA==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22
 a=sG_tVPOB0uitxx3Vbc4A:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
 a=324X-CrmTo6CU4MGRt3R:22
X-Proofpoint-GUID: A66SwenyFfPA3uc1rbIJas7QnTHp2KWs
X-Proofpoint-ORIG-GUID: A66SwenyFfPA3uc1rbIJas7QnTHp2KWs
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDAzNyBTYWx0ZWRfX/VknZqVWA39L
 TNU3fbPISZvx9DvrJyfMNYNTv3hXdi5gGDdUhmQMQuJEXD61rQP0ZNwaKPGhw6OKxIM95E+lGY/
 MQpgTdhOJISPGUMUA43jjT1iyPZWchU=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDAzNyBTYWx0ZWRfX7AfYNMGF4HfV
 1xv/a44tw5mlRlC5n9FmDdDQUnBMfjvY3O28NLXdUtz6WL/MRP+czqN8jGSeN2Awna1YavXkv7k
 P+QgLfz7QAtDr0qdCQCjWMu5GoS73p4d248RNGj0q992cEKcD4nHkcFx3yu9eWF/8Xxq6smIVzV
 I4ItlYLx/beEEVF+RCCSwWHUGk4ZDIQFCfgbwX200RYi4d6Neb0N7vh/jxBSoPU98aUKxheY+OB
 PzGpOyclrsXl0SZFZX0wcXDfGB7E+nopMM3IfOvwq+9YtmIasVAXa93VCu8/bqXiAhTutXlUnrN
 OfEa5IZ64+ydPqHO2ZJvjjjAShP7YoB3/OmmvwwTRAq3jsdr7vxHUYF/Va4H05f07ky/S4BvEsE
 pEviYrI7dlZocLMtIADkd/nJGGmt9ldMS2XDkrFmijQaZLJfA2JHf+XvVEO6KYEjriAhjC9DIJe
 Di6tJtfSUeFat9TmIhQ==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-01_01,2026-11-30_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 phishscore=0 priorityscore=1501 bulkscore=0 spamscore=0
 malwarescore=0 clxscore=1015 adultscore=0 lowpriorityscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612010037
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261201_013435_794186_214F2BEC 
X-CRM114-Status: GOOD (  27.66  )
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
X-Spam-Status: No, score=-7.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=no autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 10/9/2026 10:02 PM, Jason Gunthorpe wrote:
> On Fri, Oct 09, 2026 at 04:37:08PM +0100, Robin Murphy wrote:
> 
>> range size being unmapped, so even if the total gathered size exceeds a
>> single command, we still wouldn't split it _within_ any single one of those
>> ranges, only at a boundary between two unrelated ones.
> 
> The question revolves on when the iopgtable path flushes gathers.
> 
> If the gather only holds a single page size and always starts aligned
> to that size then the RIL splitting algorithm won't cause an issue.
> 
> It isn't a question of allowing CONTs to be split, it is about when
> consecutive unmaps can merge into a single gather. iommupt is very
> general here so it can create gathers with mixed up page sizes and
> trigger the problem.
> 
> For iopgtable we have several layers of logic splitting and flushing
> things. I keep forgetting about this bit in iommu_iotlb_gather_add_page():
> 
> 	/*
> 	 * If the new page is disjoint from the current range or is mapped at
> 	 * a different granularity, then sync the TLB so that the gather
> 	 * structure can be rewritten.
> 	 */
> 	if ((gather->pgsize && gather->pgsize != size) ||
> 
> I didn't try to do a full analysis that it really is enough for this
> series, but if size here is the PTE size including the CONT effect
> then it seems like it could be OK. The gather has to be aligned and
> has to have a single CONT size within it.
> 
> My original reply was mostly to be taken as 'RIL alone isn't enough',
> meaning write an explanation someplace why it is safe under the
> current system. The commit messages for the SVA and my later fixup for
> iommupt explain the general concept and problem..
> 
> Regards,
> Jason

Thanks, I rechecked the current ARM LPAE path. Partial unmaps of a tagged CONT
group are rejected before PTE changes; a complete unmap submits adjacent tlb_add_page()
callbacks at the underlying PTE granule (16 × 4 KiB for a 64 KiB group). Thus
iommu_iotlb_gather_add_page() cannot sync partway through the group: any granularity-change
or disjoint-range sync occurs before adding its first callback.

So, I see this errata is already handled in case of io-pgtable as Robin mentioned.


Thanks,
Vijay


