Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 389E7606A684
	for <linux-arm-kernel@archiver.kernel.org>; Wed,  9 Dec 2026 22:48:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=z7zMeCkM;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ayDG9us2;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=J08wAemx
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:References:In-Reply-To:Message-ID:Subject:Cc:To:
	From:Date:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=aH1rSuSd1Q9959Cjc+tQ83dQEvDD1GdpVDpBjAt570o=; b=z7zMeCkMrhVTrn
	3fXdjwYRYQaFvWZS5ThSpbl57aI4pRo6jMrFaTcCcsOafNTgsp6Zg1uUkqO/JxXJjNi3fzsjrElLY
	UsJ75srG2JP6lolb2vg9YnrPivAOlL2Jy0LVNLroyXnvuIujgeRfm/ZaQa/bI+vGOWKbnJxKJUeKD
	x+OFyS9nCtuQm90VNNFjBh6OVJPttEZ74S5yTuYW7HGLOOAy/YR2sPb/41kjJlMixATI+Rs77EBCm
	GRpRvVOm/vW+Vc/Dm2Rqy5i6FmTzCmKdkFj6wJ0wgeKdtf5qe547Nqgi5L5wUUQ8s5nSPZQ5eNVQ7
	WL+qOdRmV9NlNbkSw3/A==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbQSB-0000000DPHc-16oK;
	Wed, 09 Dec 2026 22:48:03 +0000
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbQS9-0000000DPHI-1vRR
	for linux-arm-kernel@lists.infradead.org;
	Wed, 09 Dec 2026 22:48:02 +0000
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B9H5qLF2749070
	for <linux-arm-kernel@lists.infradead.org>; Wed, 9 Dec 2026 22:48:00 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	aH1rSuSd1Q9959Cjc+tQ83dQEvDD1GdpVDpBjAt570o=; b=ayDG9us2hBiHzjaq
	21C9a3UrEHrUrpJFMb6NHxF4ozX5seXH2lsleUtbdtUb307Fc++Ll+2Kxd8INJVa
	09lawH6ReyqSe6M5P6PstMdaXqpU5onGxCpEFBKHsbxWEyLy+AVYtJ3xV4sSWJlh
	8vrt8RpoFpQyYGsQ0v4HceByvoOBgU1E8vR+jgnzv6wqgAVs4cMav57OfGwGiTY/
	s6Nq28VgmqoB6X5nWgDi6hiCsoM8Hzw63clc8cCfx4sF2R7Zbmk3d6dt0S38XN/T
	K5mDBmcLtX6fjYc4crZ+8+7rEHzq3RpLEjx8BVundi9OGopSoUk7pNHbVhB5laFp
	Qcq24A==
Received: from mail-dy1-f197.google.com (mail-dy1-f197.google.com [74.125.82.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jfb3b9dr1-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-kernel@lists.infradead.org>; Wed, 09 Dec 2026 22:48:00 +0000 (GMT)
Received: by mail-dy1-f197.google.com with SMTP id 5a478bee46e88-3869accaac2so292389eec.1
        for <linux-arm-kernel@lists.infradead.org>; Wed, 09 Dec 2026 14:48:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796856480; x=1797461280; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:mime-version:organization
         :references:in-reply-to:message-id:subject:cc:to:from:date:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=aH1rSuSd1Q9959Cjc+tQ83dQEvDD1GdpVDpBjAt570o=;
        b=J08wAemxyMamE/5YoTawuA0vPry2uMwaBUBQlOdkxvP3Xs1sqtnkwNhHSIo0KSfjua
         74/uwGLRDIz6Vtds5fBGY/FT2pHZVV/6ZOmiySJCyJgbjN73tITmn/CKDxEXSD61amkC
         qxWQWgISDonX+qxL97LkJcUtiLMJ3afk0WcIRHhkYbJzhd7QE8psxnwYXatWDbEx41P5
         c7JYETOAuu2L2WK2Ugw5U+P92avouFs1Ml3tu1tuJFU4zbR7lnFcy6Dm3TJUzClgfxuB
         jo4eapxGe8C1XScHV2IxYZuDprsEEsfr/R0lV/e8iwxlJqCl5UrhtuT7FP+tQHbgoaRs
         1vPQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796856480; x=1797461280;
        h=content-transfer-encoding:content-type:mime-version:organization
         :references:in-reply-to:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=aH1rSuSd1Q9959Cjc+tQ83dQEvDD1GdpVDpBjAt570o=;
        b=HwyiceX9mY0Y0SeLYbQd0/O2mVjAWVhhcyFn3/ZWGStf7VzrOFE0i98ruLZUbVKH9e
         SDmY1JFV1j8Ryc0q1nk0vLOOxV5Ei812TNtb8p9GBnUwJYEyrS0OyJuAxMIe5iVG+eY4
         riTjkSc95bsBdci+lGEveoFUTn16iyhhiMboe9zM1FX78qJWNy2nQUJ+M8GBGCcNYwDP
         rtWDILpwdxdJ083mkBpPychm8GjUzo1YHkIfU4sMdhpFClfAucLgUsHxs4BcoYpjR994
         Xoi/uhDLxOEAlKgHRdY0ECRs3SOBdXSb26yR5oCUmG2F1JJW9Y7qWEpOfF41wJA3yHmR
         4m2w==
X-Forwarded-Encrypted: i=1; AL+hErHCfWGyH/GD/7vKdMIX3hEQ0RU1ZGkpvzTkAl5jKkEa+x00De3693qHa5VFoKk0ThbUHC8A7mQK8rbjRPpxg4Kv@lists.infradead.org
X-Gm-Message-State: AB4q+uF+zNgPJxNLJF+LIFKNd9hIZLxnZ7BmPKvpD/BqBjFyBJyFDX98
	B6rb+SpgjETKMXvd943A/Hwfzl1p8fCZqYKvKF/0EPuLsJbTug+WUNhWL2kbMLff/53QpyXBgfv
	WIjOg9BrFK7ee0CkG1dsn1n7T/EGfjTDjp6ljLI3I+1TAX75xtauuM9gscGgK/L86j8U808dbI6
	aFyg==
X-Gm-Gg: AZFdTZdyb1zUOgnHYkAXtYf0OM37T1erbj4gXl0qKIvn8g1kB8Oc0ROsTOhFhQs9SHY
	Sc1K4jIWgBNveqznufvrZ+b4DiUbWF6f/crtlS+zjfGZDnwnTqHUo6mBMkpn7Mo7k57YdxeigUD
	Kj42TuG/nwdEpb86za1JnQmG0/5v5WEON5Mg2XFMZABxsBVjcfGaBM7obIJXoK5pRRgslKi08N3
	2jaDTUkEwk5Dy/ZA3jxufCF6fHa5MsfXzX53WYNr3USTM8lpRjK4VOoM2Q/duHyqUWirJIp4lhn
	UrZST153NdBphnPw7N+LeQhIu10fm/OG2WxY9aGRSaMMcZUil/ULuXA4l6Gg8te2sHM9Hd3kRmE
	Zp4kDtfng6jDoYcUq5VtsT7JUfNagiJXoHPqpHfNpLQgBXbqHvjS3y+K5Llorc8bh2mVshgQI
X-Received: by 2002:a05:693c:41ce:20b0:386:ea18:7868 with SMTP id 5a478bee46e88-389ccab4663mr834724eec.2.1796856479659;
        Wed, 09 Dec 2026 14:47:59 -0800 (PST)
X-Received: by 2002:a05:693c:41ce:20b0:386:ea18:7868 with SMTP id 5a478bee46e88-389ccab4663mr834688eec.2.1796856479008;
        Wed, 09 Dec 2026 14:47:59 -0800 (PST)
Received: from localhost ([50.35.35.18])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389bef2620dsm12126918eec.6.2026.12.09.14.47.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 14:47:58 -0800 (PST)
Date: Wed, 9 Dec 2026 14:47:52 -0800
From: Jonathan Cameron <jonathan.cameron@oss.qualcomm.com>
To: Steven Price <steven.price@arm.com>
Cc: kvm@vger.kernel.org, kvmarm@lists.linux.dev,
        Catalin Marinas
 <catalin.marinas@arm.com>,
        Marc Zyngier <maz@kernel.org>, Will Deacon
 <will@kernel.org>,
        James Morse <james.morse@arm.com>,
        Oliver Upton
 <oliver.upton@linux.dev>,
        Suzuki K Poulose <suzuki.poulose@arm.com>,
        Zenghui Yu <yuzenghui@huawei.com>,
        linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org,
        Joey Gouly <joey.gouly@arm.com>,
        Alexandru
 Elisei <alexandru.elisei@arm.com>,
        Christoffer Dall
 <christoffer.dall@arm.com>,
        Fuad Tabba <tabba@google.com>, linux-coco@lists.linux.dev,
        Ganapatrao Kulkarni
 <gankulkarni@os.amperecomputing.com>,
        Gavin Shan <gshan@redhat.com>,
        Shanker Donthineni <sdonthineni@nvidia.com>,
        Alper Gun
 <alpergun@google.com>,
        "Aneesh Kumar K . V" <aneesh.kumar@kernel.org>,
        Emi
 Kisanuki <fj0570is@fujitsu.com>,
        Vishal Annapurve <vannapurve@google.com>, WeiLin.Chang@arm.com,
        Lorenzo Pieralisi <lpieralisi@kernel.org>,
        Kohei Enju
 <enju.kohei@fujitsu.com>
Subject: Re: [PATCH v6 06/11] KVM: arm64: CCA: Destroy RTTs
Message-ID: <20261209144752.00003382@oss.qualcomm.com>
In-Reply-To: <bcec7c73-cd16-460a-96ec-240c3165f3af@arm.com>
References: <20261204115725.45272-1-steven.price@arm.com>
	<20261204115725.45272-7-steven.price@arm.com>
	<20261207110358.00003dbf@oss.qualcomm.com>
	<bcec7c73-cd16-460a-96ec-240c3165f3af@arm.com>
Organization: Qualcomm
X-Mailer: Claws Mail 4.4.0 (GTK 3.24.51; x86_64-w64-mingw32)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDA4NiBTYWx0ZWRfX5H4uXToJJ8Ss
 teYezBRuDfANpWN+5Pqs+t5SkjTzer3jw26+n8Cj5tau6M7nCwOJNLLiosL183GauklYoZYUipK
 whdwtP/LcD7dNKULyD0xQvqUQ/2rQVg=
X-Authority-Analysis: v=2.4 cv=WYSZ+EhX c=1 sm=1 tr=0 ts=6b19daa0 cx=c_pps
 a=Uww141gWH0fZj/3QKPojxA==:117 a=ucCbU8Wrat84Z2cCMeoi0g==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22
 a=N7GfWNzVfFR1leTPmQAA:9 a=CjuIK1q_8ugA:10 a=PxkB5W3o20Ba91AHUih5:22
X-Proofpoint-GUID: bxnqLuqQV61JeBFLNwaxQ03PmOcV0B6_
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDA4NiBTYWx0ZWRfXyvw6UpsatrNm
 CP0tAlfKYO39wNAHaV3eOAcppfIxAvzGTk2lQ0G5luzhWjlAT+ejbxZNDpplMeLx97GqcDttaBI
 q1aYUXGsuWQTykpT3PMiQyYk4q3+Pg4aRIsA6WzpiV7G4dz+ZmqQ3K3k7IGYxoZUlJwO+DT/LQt
 Co6tripqutHDCzXJwnrQ/lEinXbu1NlNOolOUrJ0GwTvoV9fuYR1ce5X1wv+6fBZqatmvh2N2b0
 QZVU5pTQJ4VTwnuc1WT0xtRW7MHig9J+hVCJvtrJ8fap3VbxOSHsLjSn8meKff+5/F9F3QxTE1+
 UHe8hWhnzWrNuVGqNSO8cgkTgNtKHNsPPdqX7LYu1VdM7Ts2XNADxJrqgwWbocxLHGCSbi2N21S
 PJ5sjXeGO3cAUTjLtC888Wqj3Qgr7fgfVhfSFBapp3Q/efPwqEdLL9+Fzs6ir/bmqLHzzdv3bm2
 F+YUrM92EVR+tGSXGGA==
X-Proofpoint-ORIG-GUID: bxnqLuqQV61JeBFLNwaxQ03PmOcV0B6_
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 malwarescore=0 suspectscore=0 lowpriorityscore=0
 impostorscore=0 adultscore=0 phishscore=0 priorityscore=1501 bulkscore=0
 spamscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612090086
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261209_144801_528709_941CCD18 
X-CRM114-Status: GOOD (  30.09  )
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
X-Spam-Status: No, score=-13.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_2 autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


> >> diff --git a/arch/arm64/kvm/rmi.c b/arch/arm64/kvm/rmi.c
> >> index ee16f5364b9a..f176ea9184d7 100644
> >> --- a/arch/arm64/kvm/rmi.c
> >> +++ b/arch/arm64/kvm/rmi.c  
> >   
> >> +
> >>  static int realm_create_rtt_levels(struct realm *realm,
> >>  				   unsigned long ipa,
> >>  				   int level,
> >> @@ -143,6 +167,125 @@ static int realm_create_rtt_levels(struct realm *realm,
> >>  	return ret;
> >>  }
> >>  
> >> +static int realm_destroy_rtt_level(struct realm *realm, int level,
> >> +				   unsigned long start, unsigned long end)
> >> +{
> >> +	ssize_t map_size;
> >> +	unsigned long addr, next_addr;
> >> +
> >> +	if (WARN_ON(level > KVM_PGTABLE_LAST_LEVEL))
> >> +		return -EINVAL;
> >> +
> >> +	map_size = kvm_granule_size(level - 1);
> >> +	if (WARN_ON(!IS_ALIGNED(start, map_size)))
> >> +		return -EINVAL;
> >> +
> >> +	for (addr = start; addr < end; addr = next_addr) {  
> > 
> > As previous up to you but you could do
> > 
> > 	for (unsigned long addr = start;  
> 
> Ack.
> 
> >> +		phys_addr_t rtt_granule;
> >> +		long ret;
> >> +		unsigned long align_addr = ALIGN(addr, map_size);
> >> +
> >> +		next_addr = ALIGN(addr + 1, map_size);
> >> +
> >> +		if (next_addr > end || align_addr != addr) {
> >> +			/*
> >> +			 * The target range is smaller than what this level
> >> +			 * covers, recurse deeper.
> >> +			 */
> >> +			ret = realm_destroy_rtt_level(realm,
> >> +						      level + 1,
> >> +						      addr,
> >> +						      min(next_addr, end));
> >> +			if (ret)
> >> +				return ret;
> >> +			continue;  
> > 
> > I'm a little confused by this path. If next_addr > end is the reason we entered
> > here we destroy the next level, then when we continue here we set
> > addr = next_addr and there for come here again but this time addr is past end
> > as well which seems odd. Maybe if this is that end (rather than the start of
> > the loop where align_addr != addr applies) a break is appropriate?
> > 
> > I assume is functionally fine as is because that extra realm_destroy_rtt_level()
> > call will just be a noop.  
> 
> If next_addr > end then "continue" will process the 'for' iteration
> expression (addr = next_addr) and then test (addr < end) which will be
> false, so 'continue' is effectively the same as 'break'.
> 
> So there's no extra realm_destroy_rtt_level() call. But this is perhaps
> not especially obvious - so I can put in an explicit:
> 
> 	if (next_addr >= end)
> 		break;

Ah. Good point, I'd missed the next_addr = addr in the for loop.
Would prefer a break even so.

Jonathan


