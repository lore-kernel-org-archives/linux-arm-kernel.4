Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2C5EE606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Wed, 23 Dec 2026 05:35:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=S3AIr/il;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ft2rtuCf;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=V3jUr3HD
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=DwmewLHidkiMA5dVuVqP5n0kKOPS7BM1Uf4HCSlfpmE=; b=S3AIr/ilNJIwOO
	0qKITu6PWMY33AGdw1Nbec3mLPffqflnzHIFASQ9U/ptwYFMaLwuc+bcNVU90uFpycyryXg/H1VLA
	tlTpwBnfHM3egzCu95gwrliEHYPi7ZuXU5wgS3qr5c5iunVP3lj5yRnb6SHj3L6euzusFE9CA/tff
	N4lVWUlLHds6X/HDPh+fiwILDq486FTF4gQarXExHMNjTd0KQmNYrk/51xuTeFaHMltYu6TqlBq2g
	w1JsT9CC3rzgSDW5bavLa8shsGhOagwAwKGizYGe4Q3K3RZTCBj83Az9QWKXNMzYClgkEHGRzwqO2
	Enr3P/zFgVxyeeJniF0Q==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgF03-0000000CStF-0Thl;
	Wed, 23 Dec 2026 05:34:55 +0000
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgF00-0000000CSse-1KaK
	for linux-arm-kernel@lists.infradead.org;
	Wed, 23 Dec 2026 05:34:53 +0000
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BN41RCB507222
	for <linux-arm-kernel@lists.infradead.org>; Wed, 23 Dec 2026 05:34:51 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	DwmewLHidkiMA5dVuVqP5n0kKOPS7BM1Uf4HCSlfpmE=; b=ft2rtuCfJcAx3AaS
	bHJW9cnVAibSkndIobVVsm/8v76juHr4IWI8v9ZtGPZJaSM8z5MDVfyQA98k7QEQ
	OoBiC2sQgiPdrDR2fAWQfdj8poh5byn5uyFTRGkrzyJBFGfLIj56jRoTnssNSXDy
	IWWPCqIS9gQBFGMvEQXbOOGXSEIFL2P97FQ71TVCc0BMC0jWyy4icTU+lVJ++TCw
	cW04lJJp0HaH71vnGWWlzbGeO/VDA12uS+awCwhxD5nnXCte28IeEfuIkT1E0q4U
	BeWGAagUvyJFUvPdAv8cW8ZoJwdR/3cn1YTpwCIbK6GKB6iWvBmSFjhIFIe4rErn
	c7GRBw==
Received: from mail-pl1-f199.google.com (mail-pl1-f199.google.com [209.85.214.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jqpc43qrq-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-kernel@lists.infradead.org>; Wed, 23 Dec 2026 05:34:50 +0000 (GMT)
Received: by mail-pl1-f199.google.com with SMTP id d9443c01a7336-2f7720c6979so20222825ad.3
        for <linux-arm-kernel@lists.infradead.org>; Tue, 22 Dec 2026 21:34:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798004090; x=1798608890; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=DwmewLHidkiMA5dVuVqP5n0kKOPS7BM1Uf4HCSlfpmE=;
        b=V3jUr3HDgE2pXEWZQ+X9v59VQfQv1TpfXUltPSEIPe7/DwrGvJwO9vHncwKxU/mEc6
         AAEkasc9X+v8lL5xWCNfxcfPgv1T+EXkIyeJXPZQNEbx40w/fcFFaLgp2wDi4w90QWDD
         si2KDcxrHqZf+Ulbq+Ls0mYQyHjco4ySVMYb2hXtVWFRkmTc017Jzj/TbXDysGcq9G7o
         XRSHUmjEIJuuDGuysS9leZ5SZMVylJl6ddq8HR4HP3y8RyGIpDw0YPqm55iRQUkVk6qT
         jT95W9tClJgYBIcLtzkHNkvI6gnJmAWE8SVCFMPSp5IPteISgx6dSHl3FlSgLMp1QWhy
         1FqQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798004090; x=1798608890;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=DwmewLHidkiMA5dVuVqP5n0kKOPS7BM1Uf4HCSlfpmE=;
        b=b88f/+LgLfOFUIVmRiYZSfoDb9A1v4CbgMhInVwVSi4seUfSYKo23tch3RrCFhoBpU
         3uQOqNGlkZXjMQks6E2FYWqGXaAnYXxg8QyQb3VWR8nzdC8YC6KQn2cCirATa7nJJc7k
         ma9vq1R0UMgG+SnRuKvkdwmBtfkEdjaS/7FpDNaCQG9rW1cupV5cfVObFvDVQaNBsuZ+
         DCwbLI60Er/OODJn3KjVQzkIu9WbC3CIq/W7Kza3rbJRv7mx/Vn2+9U9XDISGrgZUNNO
         JUs7eBUvcC1oAcmmdLLk7tcdyPQMhAiZsvDCNcuyaAnZYFX/y3KhAEIprvwguNOw/aJ7
         6iYg==
X-Forwarded-Encrypted: i=1; AL+hErHNWV3tTLsxL95ZMstPqYRSGYD2D2rDzrRwCYbx3iqbHi2dfgpD2AskmbZT0d/cvZ+sGJZlibCs3hnhQ2nZdW+c@lists.infradead.org
X-Gm-Message-State: AB4q+uGfW95puWKCesl0jUCO0laSzKBYIIabLxfwDBIg1hiwHkrEw8JP
	v8i6cJEihQIkTJ8n90YsV630fmhn6/e1EZ0oVUNAh3pVD2uSfb5vc3UkljazYokdJo4hUc877nC
	jZcebptytWD1Sg6C1CCx7nvSPBXWAWdOjbl7i9nSfZEwL1KX3LSpHv2i7wvK5yEOVAzQ7nExv5R
	9kEQ==
X-Gm-Gg: AZFdTZehZqI3lUPeWQ8MW8Va+hHE+bKFKzhS/licfSVxeDeeQQMkfhvWK/fBtLFJxES
	M8clWBcJiVsncSS//9Zz8GEOubhC2TUYPBGKcZOcY+7broomItZn+vPysuuM14AScMncteK5ssI
	CXxzWayaxYb5pSZRaQlYIW8794n/0A2/NTx0SIcb2ApoximDwgleiNOugrtqsABho0molow5Wo2
	PjpkyMAfmzKJjQrTRYBPd8gHMiP2WE6VdKXT+0xcJtcUF/3X+Q0UYFXYQCPSGn/vj1GZGVhK6Qa
	VNP0k2tbUPherdM/N1S6qJ+LMSKYVPse32P8N2XNDNcqhVHTrTzKMaEOkPFirN+vBSH6FO1wfu4
	vHLQ+L69pZidWzoKhtjI1VG+dJXZm1fXG7kEgTF50xLkDApcAVYk7pVfOV0h3MzO6gFvNzafXi/
	Pqkw002l0wpio+noHOndvVLQ==
X-Received: by 2002:a17:902:d4c3:b0:2f1:95c8:a723 with SMTP id d9443c01a7336-2f7721482b2mr42118385ad.38.1798004089706;
        Tue, 22 Dec 2026 21:34:49 -0800 (PST)
X-Received: by 2002:a17:902:d4c3:b0:2f1:95c8:a723 with SMTP id d9443c01a7336-2f7721482b2mr42118165ad.38.1798004089127;
        Tue, 22 Dec 2026 21:34:49 -0800 (PST)
Received: from [192.168.1.102] ([205.254.168.123])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f59b4b341esm80282695ad.1.2026.12.22.21.34.45
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 22 Dec 2026 21:34:48 -0800 (PST)
Message-ID: <25e65d07-d927-45e5-9a10-e52bf5f75993@oss.qualcomm.com>
Date: Wed, 23 Dec 2026 11:04:27 +0530
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v6 1/3] iommu/io-pgtable-arm: Add support for contiguous
 hint bit
To: Yijie Yang <yijie.yang@oss.qualcomm.com>, Will Deacon <will@kernel.org>,
        Robin Murphy <robin.murphy@arm.com>,
        "Joerg Roedel (AMD)" <joro@8bytes.org>
Cc: linux-arm-msm@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
        iommu@lists.linux.dev, linux-kernel@vger.kernel.org,
        Prakash Gupta <prakash.gupta@oss.qualcomm.com>
References: <20261201-iommu_contig_hint-v6-0-674811c372d5@oss.qualcomm.com>
 <20261201-iommu_contig_hint-v6-1-674811c372d5@oss.qualcomm.com>
 <edbc4086-7c66-421d-a5a5-438eba8be77f@oss.qualcomm.com>
Content-Language: en-US
From: Vijayanand Jitta <vijayanand.jitta@oss.qualcomm.com>
In-Reply-To: <edbc4086-7c66-421d-a5a5-438eba8be77f@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Proofpoint-GUID: nAou3wDpPHpe6yiAZlK39XEKBokaOqVN
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIzMDAxOSBTYWx0ZWRfX1uhqd2cQIs98
 MhyJLu5WRv5g2JYKfdq/vu6d7QRHNrAS5++u0M7EkNxhrj/MWjz/AEW+gPCkDZ2fmIkM0B9Bz8Z
 62DJon+633bby267V1ttYRQGMbFNhpMSCFMR+sLNkYWxY/md31F/E5OW+n71MbCLMg+ycEGnLSA
 nGt+pFbWwR8H0yZuCBk5nhid6JmhFfNS4H1ayzD2bxV8SAt4kNi97Pr9PljytfxNsGhUO7fwWyN
 JTyBT2L2cfou9y/79/YaeNK8x8Xlst94Y3JZoWgivvQ7hXozMKbV/Ut9zIi1GfOVjKLlT1dWhrW
 DvwYZAXDCe6OlnBI4jQPT/LZ16JATmREfaop6v0yJnoykPXHUvkMDBql4P3tzZAZUS5YC8mhpm9
 4hnl89MWLR70xHO1P02utvbJAaXLZ+rmWdvnjHztb7FvcIy7Uh1rWXHINMmQRWX5mfhgbuwM+G6
 S/GaSQGqutvXfuRSKjA==
X-Proofpoint-ORIG-GUID: nAou3wDpPHpe6yiAZlK39XEKBokaOqVN
X-Authority-Analysis: v=2.4 cv=Sd5i5fRu c=1 sm=1 tr=0 ts=6b2b5d7a cx=c_pps
 a=JL+w9abYAAE89/QcEU+0QA==:117 a=sh643qFYmuX39vg6EUBpgg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22
 a=EUspDBNiAAAA:8 a=7CQSdrXTAAAA:8 a=eighkfsdSUmKg6X997kA:9 a=3ZKOabzyN94A:10
 a=QEXdDO2ut3YA:10 a=324X-CrmTo6CU4MGRt3R:22 a=a-qgeE7W1pNrGK8U0ZQC:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIzMDAxOSBTYWx0ZWRfXxLFqnUGUjGwl
 /OBrulY5B3D4gz34D79+5spUvj94vWXe5eGSfnJ5sVT6pdSoud9F0q0JwXWoKp8hBU3BCE7d8/j
 91iupkptpPNFK9Y6KKyBo+bhhD8x6Fk=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-23_02,2026-12-22_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 priorityscore=1501 bulkscore=0 adultscore=0 lowpriorityscore=0
 impostorscore=0 spamscore=0 suspectscore=0 phishscore=0 clxscore=1015
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612230019
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261222_213452_484961_CC6A43B6 
X-CRM114-Status: GOOD (  27.69  )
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
X-Spam-Status: No, score=-18.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 12/18/2026 2:15 PM, Yijie Yang wrote:
> 
> 
> On 12/1/2026 5:37 PM, Vijayanand Jitta wrote:
>> From: Prakash Gupta <prakash.gupta@oss.qualcomm.com>
>>
>> Add opt-in support for the contiguous hint (CONT) bit in ARM LPAE page
>> tables. When a naturally aligned, contiguous range is mapped using a
>> supported effective CONT size, set CONT on every constituent descriptor so
>> the hardware can combine translations and improve TLB reach.
>>
>> Advertise effective CONT sizes in pgsize_bitmap only if the caller selects
>> IO_PGTABLE_QUIRK_ARM_CONT_HINT. The normal IOMMU page-size selection path
>> can then select those sizes, while io-pgtable-arm expands each request into
>> its native leaf or block descriptors. This keeps unaudited consumers opted
>> out.
>>
>> Dirty tracking updates individual descriptors, but a CONT group requires
>> identical attributes. Therefore ARM_HD takes precedence and disables the
>> CONT opt-in.
>>
>> Suggested-by: Robin Murphy <robin.murphy@arm.com>
>> Signed-off-by: Vijayanand Jitta <vijayanand.jitta@oss.qualcomm.com>
>> Signed-off-by: Prakash Gupta <prakash.gupta@oss.qualcomm.com>
>> ---
>>   drivers/iommu/io-pgtable-arm.c | 120 ++++++++++++++++++++++++++++++++++++++---
>>   include/linux/io-pgtable.h     |   6 +++
>>   2 files changed, 119 insertions(+), 7 deletions(-)
>>
>> diff --git a/drivers/iommu/io-pgtable-arm.c b/drivers/iommu/io-pgtable-arm.c
>> index 476c0e25631af..333343084d70b 100644
>> --- a/drivers/iommu/io-pgtable-arm.c
>> +++ b/drivers/iommu/io-pgtable-arm.c
>> @@ -86,6 +86,9 @@
>>   /* Software bit for solving coherency races */
>>   #define ARM_LPAE_PTE_SW_SYNC        (((arm_lpae_iopte)1) << 55)
>>   +/* PTE Contiguous Bit */
>> +#define ARM_LPAE_PTE_CONT        (((arm_lpae_iopte)1) << 52)
>> +
>>   /* Stage-1 PTE */
>>   #define ARM_LPAE_PTE_AP_UNPRIV        (((arm_lpae_iopte)1) << 6)
>>   #define ARM_LPAE_PTE_AP_RDONLY_BIT    7
>> @@ -453,6 +456,49 @@ static arm_lpae_iopte arm_lpae_install_table(arm_lpae_iopte *table,
>>       return old;
>>   }
>>   +static int arm_lpae_num_cont(size_t size)
>> +{
>> +    switch (size) {
>> +    case SZ_4K:
>> +    case SZ_2M:
>> +        return 16;
>> +    case SZ_1G:
>> +        return sizeof(size_t) >= sizeof(u64) ? 16 : 1;
>> +    case SZ_64K:
>> +    case SZ_32M:
>> +        return 32;
>> +    case SZ_512M:
>> +        return sizeof(size_t) >= sizeof(u64) ? 32 : 1;
>> +    case SZ_16K:
>> +        return 128;
>> +    default:
>> +        return 1;
>> +    }
>> +}
>> +
>> +static bool arm_lpae_cont_size(size_t block_size, int num_cont,
>> +                   size_t *cont_size)
>> +{
>> +    if (num_cont <= 1)
>> +        return false;
>> +
>> +    *cont_size = block_size * num_cont;
>> +    return true;
>> +}
>> +
>> +static bool arm_lpae_cont_enabled(const struct io_pgtable_cfg *cfg)
>> +{
>> +    return cfg->quirks & IO_PGTABLE_QUIRK_ARM_CONT_HINT;
>> +}
>> +
>> +static bool arm_lpae_cont_size_supported(size_t cont_size,
>> +                     const struct io_pgtable_cfg *cfg)
>> +{
>> +    unsigned int shift = ilog2(cont_size);
>> +
>> +    return shift < BITS_PER_LONG && shift <= cfg->ias && shift <= cfg->oas;
>> +}
>> +
>>   static int __arm_lpae_map(struct arm_lpae_io_pgtable *data, unsigned long iova,
>>                 phys_addr_t paddr, size_t size, size_t pgcount,
>>                 arm_lpae_iopte prot, int lvl, arm_lpae_iopte *ptep,
>> @@ -462,7 +508,15 @@ static int __arm_lpae_map(struct arm_lpae_io_pgtable *data, unsigned long iova,
>>       size_t block_size = ARM_LPAE_BLOCK_SIZE(lvl, data);
>>       size_t tblsz = ARM_LPAE_GRANULE(data);
>>       struct io_pgtable_cfg *cfg = &data->iop.cfg;
>> -    int ret = 0, num_entries, max_entries, map_idx_start;
>> +    int ret = 0, num_cont, num_entries, max_entries, map_idx_start;
>> +
>> +    num_cont = arm_lpae_num_cont(block_size);
>> +    if (arm_lpae_cont_enabled(cfg) && num_cont > 1 &&
>> +        size == block_size * num_cont) {
>> +        size = block_size;
>> +        pgcount *= num_cont;
>> +        prot |= ARM_LPAE_PTE_CONT;
>> +    }
>>         /* Find our entry at the current level */
>>       map_idx_start = ARM_LPAE_LVL_IDX(iova, lvl, data);
>> @@ -660,12 +714,23 @@ static size_t __arm_lpae_unmap(struct arm_lpae_io_pgtable *data,
>>   {
>>       arm_lpae_iopte pte;
>>       struct io_pgtable *iop = &data->iop;
>> +    size_t block_size = ARM_LPAE_BLOCK_SIZE(lvl, data);
>> +    int num_cont;
>>       int i = 0, num_entries, max_entries, unmap_idx_start;
>> +    bool cont;
>>         /* Something went horribly wrong and we ran out of page table */
>>       if (WARN_ON(lvl == ARM_LPAE_MAX_LEVELS))
>>           return 0;
>>   +    num_cont = arm_lpae_num_cont(block_size);
>> +    cont = arm_lpae_cont_enabled(&data->iop.cfg) && num_cont > 1 &&
>> +           size == block_size * num_cont;
>> +    if (cont) {
>> +        pgcount *= num_cont;
>> +        size = block_size;
>> +    }
>> +
>>       unmap_idx_start = ARM_LPAE_LVL_IDX(iova, lvl, data);
>>       ptep += unmap_idx_start;
>>       pte = READ_ONCE(*ptep);
>> @@ -681,12 +746,25 @@ static size_t __arm_lpae_unmap(struct arm_lpae_io_pgtable *data,
>>             /* Find and handle non-leaf entries */
>>           for (i = 0; i < num_entries; i++) {
>> +            int cont_start;
>> +
>>               pte = READ_ONCE(ptep[i]);
>>               if (!pte) {
>>                   WARN_ON(!(data->iop.cfg.quirks & IO_PGTABLE_QUIRK_NO_WARN));
>>                   break;
>>               }
>>   +            cont_start = (unmap_idx_start + i) % num_cont;
>> +            if (!cont && (pte & ARM_LPAE_PTE_CONT) &&
>> +                (cont_start || i + num_cont > num_entries)) {
>> +                WARN_ONCE(true,
>> +                      "Unmap of a partial CONT IOPTE group is not allowed");
>> +                break;
>> +            }
> This loop runs per PTE on every DMA unmap, so it would be nice to keep
> the non-CONT case as cheap as before. Could this be nested under a
> single check, so the alignment math is only done for CONT entries?
> Something like:
> 
>         if (unlikely(!cont && (pte & ARM_LPAE_PTE_CONT))) {
>                 if (!IS_ALIGNED(unmap_idx_start + i, num_cont) ||
>                     i + num_cont > num_entries) {
>                         WARN_ONCE(true,
>                                   "Unmap of a partial CONT IOPTE group is not allowed");
>                         break;
>                 }
>                 i += num_cont - 1;
>         }
> 
> IS_ALIGNED() also avoids the '%' since num_cont is a power of two.

Thanks, good point. I’ll fold the CONT-PTE test around the alignment validation and use IS_ALIGNED() so the normal unmap path stays unchanged.

Thanks,
Vijay

>> +
>> +            if (!cont && (pte & ARM_LPAE_PTE_CONT))
>> +                i += num_cont - 1;
>> +
>>               if (!iopte_leaf(pte, lvl, iop->fmt)) {
>>                   __arm_lpae_clear_pte(&ptep[i], &iop->cfg, 1);
>>   @@ -724,7 +802,8 @@ static size_t arm_lpae_unmap_pages(struct io_pgtable_ops *ops, unsigned long iov
>>       arm_lpae_iopte *ptep = data->pgd;
>>       long iaext = (s64)iova >> cfg->ias;
>>   -    if (WARN_ON(!pgsize || (pgsize & cfg->pgsize_bitmap) != pgsize || !pgcount))
>> +    if (WARN_ON(!pgsize || (pgsize & cfg->pgsize_bitmap) != pgsize ||
>> +            !pgcount || (iova & (pgsize - 1))))
>>           return 0;
>>         if (cfg->quirks & IO_PGTABLE_QUIRK_ARM_TTBR1)
>> @@ -904,7 +983,7 @@ static int arm_lpae_read_and_clear_dirty(struct io_pgtable_ops *ops,
>>       return __arm_lpae_iopte_walk(data, &walk_data, ptep, lvl);
>>   }
>>   -static void arm_lpae_restrict_pgsizes(struct io_pgtable_cfg *cfg)
>> +static void arm_lpae_adjust_pgsizes(struct io_pgtable_cfg *cfg)
>>   {
>>       unsigned long granule, page_sizes;
>>       unsigned int max_addr_bits = 48;
>> @@ -914,7 +993,8 @@ static void arm_lpae_restrict_pgsizes(struct io_pgtable_cfg *cfg)
>>        * translation regime for a particular granule. Aim to match
>>        * the CPU page size if possible, otherwise prefer smaller sizes.
>>        * While we're at it, restrict the block sizes to match the
>> -     * chosen granule.
>> +     * chosen granule. CONT sizes are added below as effective
>> +     * mapping sizes, not as additional translation granules.
>>        */
>>       if (cfg->pgsize_bitmap & PAGE_SIZE)
>>           granule = PAGE_SIZE;
>> @@ -943,8 +1023,25 @@ static void arm_lpae_restrict_pgsizes(struct io_pgtable_cfg *cfg)
>>       }
>>         cfg->pgsize_bitmap &= page_sizes;
>> +
>>       cfg->ias = min(cfg->ias, max_addr_bits);
>>       cfg->oas = min(cfg->oas, max_addr_bits);
>> +
>> +    if (arm_lpae_cont_enabled(cfg)) {
>> +        unsigned long sizes = cfg->pgsize_bitmap;
>> +        unsigned int bit;
>> +
>> +        for_each_set_bit(bit, &sizes, BITS_PER_LONG) {
>> +            size_t size = BIT(bit);
>> +            int num_cont = arm_lpae_num_cont(size);
>> +            size_t cont_size;
>> +
>> +            if (!arm_lpae_cont_size(size, num_cont, &cont_size))
>> +                continue;
>> +            if (arm_lpae_cont_size_supported(cont_size, cfg))
>> +                cfg->pgsize_bitmap |= cont_size;
>> +        }
>> +    }
>>   }
>>     static struct arm_lpae_io_pgtable *
>> @@ -953,7 +1050,7 @@ arm_lpae_alloc_pgtable(struct io_pgtable_cfg *cfg)
>>       struct arm_lpae_io_pgtable *data;
>>       int levels, va_bits, pg_shift;
>>   -    arm_lpae_restrict_pgsizes(cfg);
>> +    arm_lpae_adjust_pgsizes(cfg);
>>         if (!(cfg->pgsize_bitmap & (SZ_4K | SZ_16K | SZ_64K)))
>>           return NULL;
>> @@ -1001,9 +1098,17 @@ arm_64_lpae_alloc_pgtable_s1(struct io_pgtable_cfg *cfg, void *cookie)
>>                   IO_PGTABLE_QUIRK_ARM_TTBR1 |
>>                   IO_PGTABLE_QUIRK_ARM_OUTER_WBWA |
>>                   IO_PGTABLE_QUIRK_ARM_HD |
>> -                IO_PGTABLE_QUIRK_NO_WARN))
>> +                IO_PGTABLE_QUIRK_NO_WARN |
>> +                IO_PGTABLE_QUIRK_ARM_CONT_HINT))
>>           return NULL;
>>   +    /*
>> +     * Dirty tracking updates AP[2] one PTE at a time, which is incompatible
>> +     * with the uniform attributes required by CONT groups.
>> +     */
>> +    if (cfg->quirks & IO_PGTABLE_QUIRK_ARM_HD)
>> +        cfg->quirks &= ~IO_PGTABLE_QUIRK_ARM_CONT_HINT;
>> +
>>       data = arm_lpae_alloc_pgtable(cfg);
>>       if (!data)
>>           return NULL;
>> @@ -1103,7 +1208,8 @@ arm_64_lpae_alloc_pgtable_s2(struct io_pgtable_cfg *cfg, void *cookie)
>>       typeof(&cfg->arm_lpae_s2_cfg.vtcr) vtcr = &cfg->arm_lpae_s2_cfg.vtcr;
>>         if (cfg->quirks & ~(IO_PGTABLE_QUIRK_ARM_S2FWB |
>> -                IO_PGTABLE_QUIRK_NO_WARN))
>> +                IO_PGTABLE_QUIRK_NO_WARN |
>> +                IO_PGTABLE_QUIRK_ARM_CONT_HINT))
>>           return NULL;
>>         data = arm_lpae_alloc_pgtable(cfg);
>> diff --git a/include/linux/io-pgtable.h b/include/linux/io-pgtable.h
>> index e19872e37e067..016fc1cf1de9f 100644
>> --- a/include/linux/io-pgtable.h
>> +++ b/include/linux/io-pgtable.h
>> @@ -85,7 +85,12 @@ struct io_pgtable_cfg {
>>        *    attributes set in the TCR for a non-coherent page-table walker.
>>        *
>>        * IO_PGTABLE_QUIRK_ARM_HD: Enables dirty tracking in stage 1 pagetable.
>> +     *    Contiguous hints are disabled when this quirk is enabled, since dirty
>> +     *    tracking updates individual descriptors while CONT groups require
>> +     *    identical attributes.
>>        * IO_PGTABLE_QUIRK_ARM_S2FWB: Use the FWB format for the MemAttrs bits
>> +     * IO_PGTABLE_QUIRK_ARM_CONT_HINT: Enable use of the contiguous hint for
>> +     *    page-table consumers that have audited support for it.
>>        *
>>        * IO_PGTABLE_QUIRK_NO_WARN: Do not WARN_ON() on conflicting
>>        *    mappings, but silently return -EEXISTS.  Normally an attempt
>> @@ -103,6 +108,7 @@ struct io_pgtable_cfg {
>>       #define IO_PGTABLE_QUIRK_ARM_HD            BIT(7)
>>       #define IO_PGTABLE_QUIRK_ARM_S2FWB        BIT(8)
>>       #define IO_PGTABLE_QUIRK_NO_WARN        BIT(9)
>> +    #define IO_PGTABLE_QUIRK_ARM_CONT_HINT        BIT(10)
>>       unsigned long            quirks;
>>       unsigned long            pgsize_bitmap;
>>       unsigned int            ias;
>>
> 


