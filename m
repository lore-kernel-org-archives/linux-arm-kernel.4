Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D8A6D606A32F
	for <linux-arm-kernel@archiver.kernel.org>; Mon,  7 Dec 2026 17:45:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=IYs5EhEb;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Y3xMT08W;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Rcehiu4y
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=tyl37kVsUZgzOGOREEA6hJKBCkebmKg9wgziVaenGiM=; b=IYs5EhEbVJDiicVXSBfajdfjl3
	IH59DmvU/4ycERmq5aSGIaY9IYqzFs/To8eFOYEexXQTj4hu5V1OyHTMNVRkg+vWkR2TfVOp7PCuS
	ApW2HQ+NBHRZY5yNIMcWI+fXEL+jjytos5kjLFy7Ak4+gpJ08fFthHvxWbhp+u0394BZ3Mz/BIauB
	10aBQrJuMXOepQs9keMPFX9YXXgP+Ymxkvo1psQxw4ec7C0GIjL0c7zDutlmC36HaBQS4b6sh3J0q
	hFBjm3QoOkpJOb0fN+8MFGJWKU4y4q877XhO2BBn4iP7903YZViGNjfoOsSV2KCZeWb+pJPDbCNq8
	k1O8B/xw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xacm1-00000006kNm-48Tp;
	Mon, 07 Dec 2026 17:45:13 +0000
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaclz-00000006kMy-1yzR
	for linux-arm-kernel@lists.infradead.org;
	Mon, 07 Dec 2026 17:45:12 +0000
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B7GVvP6887515
	for <linux-arm-kernel@lists.infradead.org>; Mon, 7 Dec 2026 17:45:11 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=tyl37kVsUZgzOGOREEA6hJKB
	CkebmKg9wgziVaenGiM=; b=Y3xMT08W/tR+5hVGTYD14u28SjFedYucdF+Fcplc
	mu0ue78HIDRku2AK0JjYj/hihr2uCYZVUyB2gpv3oRvt0nuW5XFRyfEWoIw5o7K2
	WnkDEAmb6z9lEPGea4HYYdVkeAzWQs8UN7v27OvATbRMiOdlo2wGWoNatmHmWHuK
	nGBvD/WNwpfsCn2hB4Z3tm/BswDoATrLZLBb1m6DVVbJFnQQjz/BQqmKqIRCEmQ0
	bcyTCpM9opXD3A7VjG21IQ3i6ydzuigfzO9GGepW5LqlsCfALKrFE8UsXPowGXum
	m99K+jUk7ecLcPxnRLuerLZgfeuQczLVSbt3/EbWVVW6Jw==
Received: from mail-ot1-f70.google.com (mail-ot1-f70.google.com [209.85.210.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jdst8j710-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-kernel@lists.infradead.org>; Mon, 07 Dec 2026 17:45:10 +0000 (GMT)
Received: by mail-ot1-f70.google.com with SMTP id 46e09a7af769-862adf80a1eso4867680a34.2
        for <linux-arm-kernel@lists.infradead.org>; Mon, 07 Dec 2026 09:45:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796665510; x=1797270310; darn=lists.infradead.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=tyl37kVsUZgzOGOREEA6hJKBCkebmKg9wgziVaenGiM=;
        b=Rcehiu4yjBG/UHsQ/iu3KZPD6lcT9rgnsugZuw6loMd2pXVS72Is2B0p7b7X82mSL6
         ua+6lHG2BROdoyE6gbFJy7YcoCC5UmLPBYN/0HyYVc/f7NE7kGyxQvTQNxDXQ1v+vjkl
         u21nl2jysyIuhc8PIHXKFbm7M5JItFaPr04TaJIswDzAIc0zQxOLyYmzQzYDErYiZtif
         ijiOfnZyGCL5EpERn5qagGz4LDncOQ3rmHVpVdObS+zfNPkTpvOHF8ZrsfEtYFnwGpuS
         CkLBux3OOlprpFEaNFkR2AbZMz+D37B6OJBSqWveJ/1mdyoT0KXsArNKBBpCH0aMks+t
         yQNw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796665510; x=1797270310;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=tyl37kVsUZgzOGOREEA6hJKBCkebmKg9wgziVaenGiM=;
        b=o0fPqDs6eI8JjCcZNrCQxCZD46Umz/JBLo7vFzhQNTPdR9y4cOARv43JH50/WJyvon
         YXoiiv83TZdgBuduC/q5Esb3CTzfo2ZFMGJ7/vv2IZeHjZiFAQWvHSCDX0eUdYYBQfZK
         3Xc8eCybu7dWnc+2MjBDKDT3Y+OEpn7XYQB189rEYKikpffz01KFZw55v8K/xuyBLguk
         K679ovwRFmQ+JwHzt3PmDPmBmeqYCzf/yOVniV1cbelI9F6SRp5EMGF21wtdprX+VyW4
         rjFXXeQ9Ek2ZE1iP2SF7XjMBA9vBiUEnn2GWpEuiAKsiK2zAzD1yzvenF9N5l+Eo27m6
         J/rA==
X-Gm-Message-State: APuU4Z8R1nsBWLcyaPEarM8jxzgKSv3nGgc3zqa38doIKASI5reK/i99
	wI9rDXY88xvQjxcviH7eFmHLknTCCDttxS2wkKvTBYiF2qLDHhFo9yEjgUJ8hdOijybgadEVbdF
	l4NhWJi+cG3nXhzrjJP4PiBfdojJYXlfPj4a54jz481EfiaHOsacuUXL9WnIMo1LZGs+J7GxVgn
	0CPA==
X-Gm-Gg: AZFdTZfT9abDVP62oXQOodKFf1fwEmAWRuKiiv/cqrUizvb6/RZaq2oxSCqlHSh92UQ
	b6E3MFBagQG2KzuhlPaHKNZ0eV1o0Cudl0zEnssbxqUoZRVDehoBbfUuZ2JdGxX2sh9NZq+fSd0
	DfZInDtuVIK3o8edVELVKjgkq1y12HGetUEK2Udg27ywIlA8R8iomLMJMU0vGKDNNhTBaqtVCb6
	b7HFiVneSZDNwFwIJyY7nJZw/Q4bqrOAkdKj0F+aduIcAc+u/H9ndda2jzgJVWAo+9MZmLg+eGx
	UH/XAerTzB4SE8gGvqnjd6PDDdqOsPo7aLL3ES6wHC3JeqOaRyRDn57XqLKHbpZcyHieG9eW8Lv
	g1lkvgK/aZ/mB5USLYHP2rU3yBlYSezIhGhD1MT/dBi96foJPdPFLP0xDYa9a/LFP1QVxuB2Fa7
	swvFuf+/acq/ODP7BuqA0sWw==
X-Received: by 2002:a05:6820:625:b0:716:b936:7cfb with SMTP id 006d021491bc7-71bf20700abmr8797928eaf.26.1796665510016;
        Mon, 07 Dec 2026 09:45:10 -0800 (PST)
X-Received: by 2002:a05:6820:625:b0:716:b936:7cfb with SMTP id 006d021491bc7-71bf20700abmr8797879eaf.26.1796665509336;
        Mon, 07 Dec 2026 09:45:09 -0800 (PST)
Received: from hu-ashoraj-lv.qualcomm.com (Global_NAT1.qualcomm.com. [129.46.96.20])
        by smtp.gmail.com with ESMTPSA id 006d021491bc7-71bef0ce888sm10374756eaf.4.2026.12.07.09.45.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 09:45:08 -0800 (PST)
Date: Mon, 7 Dec 2026 09:45:06 -0800
From: Ashok Raj <ashok.raj@oss.qualcomm.com>
To: Vladimir Murzin <vladimir.murzin@arm.com>
Cc: linux-arm-kernel@lists.infradead.org, catalin.marinas@arm.com,
        will@kernel.org, mark.rutland@arm.com, lpieralisi@kernel.org,
        ruanjinjie@huawei.com, liaochang1@huawei.com, maz@kernel.org,
        kas@kernel.org, Ashok Raj <ashok.raj@oss.qualcomm.com>
Subject: Re: [PATCH v3 31/44] arm64: nmi: Add handling of superpriority
 interrupts as NMIs
Message-ID: <axbwooM82zzcIGsK@hu-ashoraj-lv.qualcomm.com>
References: <20261130155506.118408-1-vladimir.murzin@arm.com>
 <20261130155506.118408-32-vladimir.murzin@arm.com>
 <axCmD3b9a8hVMeEw@hu-ashoraj-lv.qualcomm.com>
 <c3286cd2-8e4a-4de4-8025-3a410f880df2@arm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <c3286cd2-8e4a-4de4-8025-3a410f880df2@arm.com>
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDA2MCBTYWx0ZWRfX+mlI65i/vGxU
 BElVTT6McXjjvVU5WEd3PYeRhvggfVaeag/evRP94p4hHJu6kCankGtoPja8AAQJ0YkgkEMXURh
 6GD2Pi75fCs9TxudcX091JiD8QpGZ28=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDA2MCBTYWx0ZWRfX/f+leM8DLtyi
 HLPWPcpXHLhiqOB6DN2t2RWhfAZxLIwTrbgODi9cQsY6z8wHSXaO63eGP/gWJ7TNaQJCxWgCGfm
 C1xo2db8hwoUqYGzNo4N9XVkUVo1UO9Z6YNdhP4LRaIeS1Rbd3Xnraaw0M2UR7xIBD0TWHhTL2y
 s2b7QmUZXhJgbezqtUJ+h5lNFVCH0GKMTGyn5R73PxyXlx8/z97PW9WdzFaivwbqU4fHLITuw2a
 EmztQgY/no9CFDn7m07hxCvg7cQcM0wqZ/oYrufILSYbpgOCgb0AtVG3z6d7g4R8ZW0bfMUVcYy
 Ad818/cH1byvQHX4MUTT17mSfxYUXXVfMbiapa8/zPLEPWIA+5+d3Mfw/cxlCLIg+X22D8uDvON
 i7AkG24E2rzakx8Yfe0STGDxQlOfLYIyFUZJtvxRtpUjv+87jpibL3iJrrHmK3Kc7YTuuA7fpOX
 YfgQT+3DfKN+P50zDiQ==
X-Proofpoint-GUID: bDxz3SgflzTfoe1OZtAXjMEBLcFT7rPU
X-Authority-Analysis: v=2.4 cv=Mt/HeGae c=1 sm=1 tr=0 ts=6b16f0a6 cx=c_pps
 a=7uPEO8VhqeOX8vTJ3z8K6Q==:117 a=ouPCqIW2jiPt+lZRy3xVPw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22
 a=H_S2Ha5uqkgs6XabLyMA:9 a=QEXdDO2ut3YA:10 a=EXS-LbY8YePsIyqnH6vw:22
X-Proofpoint-ORIG-GUID: bDxz3SgflzTfoe1OZtAXjMEBLcFT7rPU
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_03,2026-12-07_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 malwarescore=0 impostorscore=0 adultscore=0 suspectscore=0
 bulkscore=0 lowpriorityscore=0 clxscore=1011 priorityscore=1501 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612070060
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261207_094511_517118_B61A4339 
X-CRM114-Status: GOOD (  13.10  )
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
X-Spam-Status: No, score=-6.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, Dec 03, 2026 at 02:21:54PM +0000, Vladimir Murzin wrote:
> On 12/2/26 23:13, Ashok Raj wrote:
> >> +static __always_inline void __el0_irq(struct pt_regs *regs,
> >> +				      void (*handler)(struct pt_regs *))
> >> +{
> >> +	arm64_enter_from_user_mode(regs);
> >> +	/*
> >> +	 * For the same reason as in el1_irq() keep NONMI
> >> +	 * context for pesudo-NMI, and switch to NOIRQ
> > not: typo in comment s/pesudo/pseudo
> > 
> 
> Fixed locally. Thanks!
> 
Thanks!

