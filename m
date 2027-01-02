Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E7A31606A31F
	for <linux-arm-kernel@archiver.kernel.org>; Sat,  2 Jan 2027 16:16:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=ZhQMhtvE;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=RYYWWy/X;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=fbd2OnOC
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Message-ID:Date:References:
	In-Reply-To:Subject:Cc:To:From:Reply-To:MIME-Version:Content-Type:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=hWqBghDbk2+4QPb6cPZFRKbnxUxg2m9hERnvQBzsSM0=; b=ZhQMhtvE5FowuaGo6TJuZlgJZT
	bcwlmY5KWARa6EmmJJIHdrnOIgiDtjRMnNK9a+nGdwrjGj8X15ZF/SR1lfUMRnr5B5AhFljsr1Qgv
	zlUCi/2KmDRcgkvUw4XzggXinIQx10ocKo/iLDgOMRlCD+G2HrGNLMdhBR0iIfwm7umnmpHKEhlUc
	34hvGKppyyV8APqotCMABjq25eTg+GbIUNo8c7yOD1cTgMXg7bS88llBeAiqjCm8EvswqfSpdNq76
	M1EVz5uqAb3bxRM5F8by7Nk45WqyUfwXpMS+q6YR651/g4ig0HW8zZIK4Byon3K3MQ9hyInIynjVb
	HgTJMPqg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.3 #2 (Red Hat Linux))
	id 1xk1mK-00000002i7M-3Zaf;
	Sat, 02 Jan 2027 16:16:24 +0000
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.3 #2 (Red Hat Linux))
	id 1xk1mI-00000002i70-2hhi
	for linux-arm-kernel@lists.infradead.org;
	Sat, 02 Jan 2027 16:16:24 +0000
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 702FQZML3193563
	for <linux-arm-kernel@lists.infradead.org>; Sat, 2 Jan 2027 16:16:21 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:date:from:in-reply-to:message-id:references:subject:to; s=
	qcppdkim1; bh=hWqBghDbk2+4QPb6cPZFRKbnxUxg2m9hERnvQBzsSM0=; b=RY
	YWWy/Xstkk+oEbSo9vg6ho/MfaLUi8topl5bqR96Qwhu5xA23N/2EguUf/+CjdYX
	MCLi5zdDvnoxAUwRAG6HtVLx/VwIL9kcQ3QsjdOIk0jcuEq4QwABTMmdHNIg/C3/
	hFw+1nuTlvjnRzevQdiZcgSic9T4g+M4fjKjXvhpwB2yp2Qkbugzxky+ugHL0cOg
	KdkExhJL3lkWIcfVmeYVYHibo25im6UTCB8g+upO8nUpdxeYni9Hgm9fPaNaQXGh
	acGcJwkw+RzVeRNCViyaOPQBBQP7M7y9ctR8YfV5ZQt3VI98FLJ2lDk4NS9tdnrj
	D587TS19Epa7EXluWYfA==
Received: from mail-yw1-f198.google.com (mail-yw1-f198.google.com [209.85.128.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jxr8715mh-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-kernel@lists.infradead.org>; Sat, 02 Jan 2027 16:16:20 +0000 (GMT)
Received: by mail-yw1-f198.google.com with SMTP id 00721157ae682-8b8e513e3ffso141476137b3.3
        for <linux-arm-kernel@lists.infradead.org>; Sat, 02 Jan 2027 08:16:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798906580; x=1799511380; darn=lists.infradead.org;
        h=message-id:date:references:in-reply-to:subject:cc:to:from:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=hWqBghDbk2+4QPb6cPZFRKbnxUxg2m9hERnvQBzsSM0=;
        b=fbd2OnOCwsU/C0yr08GSjbfQbPIK3V3QFp1zOqMFOZVzsydO8hE/A4EzXI0HLuNGTz
         5WM5jhKTXb3TJqmKqnOcsTRGCmC9Awgc3sgd+kfjEYcUGbGjo0aGxrUBqxMGw1BvogpX
         3lOsEvFj4EUTyYv3JvfwbPxok6no5oeWau6eXWHqLi7c8niLpJmQU/ycJ9UEcfkkgGCb
         oxIVVWsT50HYWZ6+xBRqd7820N9X9eJgO09nc9vMPdZPjuXlBeU/vjFh9HDwgzZeafQa
         bbmpkbZuFaGTQRfsPZIzbfQkQfIOIf4zIJV50n90yaM2KcuwJjJi/ReniqzBySTR7yyi
         2VzA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798906580; x=1799511380;
        h=message-id:date:references:in-reply-to:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=hWqBghDbk2+4QPb6cPZFRKbnxUxg2m9hERnvQBzsSM0=;
        b=H+IlaRg9QrxrAYEL9G3+VivwvK+BgfHrZF/BMNKGA1RKfBQC9Byll6o3ryLpY/EG2N
         shlCSCzhKpm0Qt0r2cBQ0hNMXll5iupE/bf/lQ7lzgpbmwqT8J0P7uXiRXTI/9h+zRrx
         2YNPxcz3iZqAhvhD3E0LGX5xJWffikBeaL+fyCEDYD7B0MFORKW938KYJMPFzurXvWBh
         U4ub6xovgoMGlAItoXf7pTm3UfTx2cbAGMudU8JHCgQSCQB17mcjgOhH01TdubOhP6rm
         Ohn88VJ3UtyMbmydssIHViPbBirhR/o09gs4Aj/fqY/K5ClogkOqxU/5AGoUtrqfKRFc
         1m0A==
X-Forwarded-Encrypted: i=1; AL+hErF1kRh+3ugedeGolVJxJpamhpu6P0LW43ypSktLD8oN3xnEkFLuH6LltS2xSrU5aotg1p+AW6hK4PpW9lA1fN1v@lists.infradead.org
X-Gm-Message-State: AB4q+uFPj0fIYQqAso0Ioa5Yrvj4HXj/RaxbUYax/CptOFwlMp2w1GEw
	cZ6LyfmoKaq//PjTGNN96JyRCPmLvKAtvQ7iYcKqEPR5MH4q9QCLTjzg5ERuwLMZGz5HJ7+pyrn
	qEPZQiDzvjvKn4JGc43hx0qpAveeS4UU4RbPkDZAaFoPtWGnP3qU1cfaRGVPidecgKPZYQX8IsO
	DhaA==
X-Gm-Gg: AZFdTZeLE7LMAenMHN6NJujJ9BfLW0Ds98sDRkBwuVHzNShx/ZGa6RsBN/0CXbxyCSK
	/wFjpvRUzDN21dLQHlO9nNQYAJrWNMU1fk/v2v4PFh+jLZwCIWYdSOk0K5QNfiElmBIAVVzGWO/
	2wfu9QMzdjOkpbmMTUFdU4Kekt8232LXfpoyNCaDK7XDoUEydmv35V0f1TgDCKbRRQnXLrNIkKL
	1XT7AUcx3YwEmT9SavO/pgr+9MISZVvDtwcMvRTAz9AbNo+dqe5SB81baLXtrxc2uoRP5hph1Lk
	OUoH43HZ7T8jeLsTdUwgUTPMmT7nMl2ZjyJN0MhOx5LFkJuO5XMAf6NZOD7uHHMt5v7DKhE+05I
	GW+gaZx3hQ9M1p8iUoW8TCTL2V1IaxK++HqdpWlbQAMoyhpPF4LCCZL70fp8U+gjHu+00u1jKku
	bbV3Zx46aEOD/meEBzZREJuL8RWhBc5UyK7rX9P19+ZeVbU8p0KHkaKUXZ4w==
X-Received: by 2002:a05:690c:a594:b0:8b1:6740:6e7b with SMTP id 00721157ae682-8b919307c20mr70335487b3.27.1798906580291;
        Sat, 02 Jan 2027 08:16:20 -0800 (PST)
X-Received: by 2002:a05:690c:a594:b0:8b1:6740:6e7b with SMTP id 00721157ae682-8b919307c20mr70335407b3.27.1798906579716;
        Sat, 02 Jan 2027 08:16:19 -0800 (PST)
Received: from [100.117.202.52] (108-208-224-205.lightspeed.gnbonc.sbcglobal.net. [108.208.224.205])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b8e2ed0864sm188209387b3.26.2027.01.02.08.16.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 02 Jan 2027 08:16:18 -0800 (PST)
From: Tyler Baker <tyler.baker@oss.qualcomm.com>
To: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
Cc: Bjorn Andersson <andersson@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
        Rob Clark <robin.clark@oss.qualcomm.com>,
        Will Deacon <will@kernel.org>, Robin Murphy <robin.murphy@arm.com>,
        "Joerg Roedel (AMD)" <joro@8bytes.org>,
        Konrad Dybcio <konradybcio@kernel.org>, linux-arm-msm@vger.kernel.org,
        iommu@lists.linux.dev, linux-arm-kernel@lists.infradead.org
Subject: Re: [PATCH] iommu/arm-smmu-qcom: apply the TLBIVAL workaround on Seca
In-Reply-To: <20261217-seca-tlbival-v1-1-9400c86cda15@oss.qualcomm.com>
References: <20261217-seca-tlbival-v1-1-9400c86cda15@oss.qualcomm.com>
Date: Sat, 02 Jan 2027 11:16:12 -0500
Message-ID: <179890657281.1521463.10309148548301365217@oss.qualcomm.com>
X-Proofpoint-ORIG-GUID: vBhgkwWX7InEebXtE1H9zRdfyjYs2nUt
X-Authority-Analysis: v=2.4 cv=MsLHeGae c=1 sm=1 tr=0 ts=6b3922d4 cx=c_pps
 a=g1v0Z557R90hA0UpD/5Yag==:117 a=PFxtTy0squD/fJwW5Be2sw==:17
 a=YY_-XKmoFe4A:10 a=s4-Qcg_JpJYA:10 a=6gVrcd9FczAA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22
 a=EUspDBNiAAAA:8 a=xgRM2_kAg71RLUzspwIA:9 a=MFSWADHSvvjO3QEy5MdX:22
 a=NWVoK91CQySWRX1oVYDe:22
X-Proofpoint-GUID: vBhgkwWX7InEebXtE1H9zRdfyjYs2nUt
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjcwMTAyMDA2NCBTYWx0ZWRfXw2O+PriDbsbc
 YoGbs9ICs6hDwlWhakXZr6q1SjYkOjIFky1UEE2nEJJb8kXC1ca4HSZdXlKIUH4Us5xUU9Uih+h
 oriadFYCJ4kK6tK8/myYiXEd+ocuesmjx9SKOrJ/j4om4TtVj+XrMNg//HCMPYj2t5x/QKzf72j
 +quqai6cH2v8ViwhH1w5UQt85E0s1Z8oZZeYLBFUnQdleYLUFJb526vBeQO/N7Ky3hlhgrt2zbm
 cAxU9JVM6V2dNANiUhDG6tmFiVvfaNCeP6aVsVsUQ30JQkghJRCwvH7mQeGbt5QWdXg/7O+cACk
 +Jwtg4TqV5T7yD8mn5bu+dU69M4xJYh4Hozv8aVk6BmiUYSjOKj5FSfXwLhQ6M2ZHbGO3UcxAi3
 cxxNWHBw0U9VW/PYoGoaB2nvp+1pHza18nvElrjmkd8vTB6JsHXgNjbfKjUQqXtx//MXDtHn723
 HGup781SMqvN3+bJeDA==
X-Proofpoint-Spam-Info: AW1haW4tMjcwMTAyMDA2NCBTYWx0ZWRfX7qsquwrpGjcZ
 sH3LvSG+GI6GDjCBDY8eKya8MyCx8nl+U8UlZ5daZeAJV8D13M/RSsP/sNzztX3A39MeKXAbT5a
 VKu4QmiKsQ7gLn1pi+Cp7rKdDty3Znw=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2027-01-02_03,2026-12-30_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 malwarescore=0 suspectscore=0 spamscore=0 impostorscore=0
 phishscore=0 clxscore=1015 priorityscore=1501 bulkscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2701020064
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20270102_081622_822117_59C3C96F 
X-CRM114-Status: GOOD (  11.32  )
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
X-Spam-Status: No, score=-12.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Archived-By: <archiver.kernel.org>

On Thu, Dec 17, 2026 at 04:38:35PM +0100, Bartosz Golaszewski wrote:

> The Seca SMMU-500 is the same r2p4 revision as the one on Nord, which
> needs the TLBIVAL granule workaround. Without it, unmapping a large
> buffer leaves stale TLB entries behind.

[...]

Tested on a Seca Ride SX with next-20261229 plus the Seca patches that are
still pending, with page poisoning enabled. Without this patch the ADSP
writes into memory fastrpc has already freed and the kernel crashes. With
it the FastRPC tests pass.

Tested-by: Tyler Baker <tyler.baker@oss.qualcomm.com> # Seca Ride SX

