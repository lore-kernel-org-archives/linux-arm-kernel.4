Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A33AE606A69A
	for <linux-arm-kernel@archiver.kernel.org>; Tue,  1 Dec 2026 16:20:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=ozsuVQ2x;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=hnqKvYWY;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=XuP6w26c
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=gtNWFxrkSpaJF/yN9sblYnBlyb3mMvwnYh/dA5se0yw=; b=ozsuVQ2xZRVNyX
	dSrncjGIjDxruK05rKQCTrOoGTEhjel2xtn9MAHYaVvBATRysL16t4LvKbMQoQ6zYL3A00OntJMXx
	JUi/mhoHyPriOhfd7SMZIkkqp/me3lfcNkv5zguUF6RIBQQc2/e9tuhVP6b0DqjPyYj7SmVIAAZw3
	aCBJIampMpO67SYqBq/zw73QkRMWwmqvOpQQyTzQPe44CahnjtiT5sDH/QDLpVadnkXRyzqQzQ7zV
	1Nl3zndSExh7lQ6HRs2khDht9IMX4x3goC8dploGp/q91jGkIYw7MbQtgCSWQD2hDdirrV1ubYmHX
	SyYLSbA9YuIPp+NqWCzw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYQ4A-00000008cGG-30ng;
	Tue, 01 Dec 2026 15:46:50 +0000
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYQ46-00000008cFp-09un
	for linux-arm-kernel@lists.infradead.org;
	Tue, 01 Dec 2026 15:46:49 +0000
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B1F7CUC1719455
	for <linux-arm-kernel@lists.infradead.org>; Tue, 1 Dec 2026 15:46:45 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	gtNWFxrkSpaJF/yN9sblYnBlyb3mMvwnYh/dA5se0yw=; b=hnqKvYWYrCG+TYS9
	wzhaTAP6Z5tvlBFw3v95vUyHo3p0HE/JewtPGBW5t949+35qDCdKmenCJJQiI+M4
	bOxnzGMev/5XEPsk47MGBruiZGkLOP9DjDTZEaYs/bmxFfgHVubwkJr7Nvd5CVCC
	oxmubjsKg0+lVhpbHk2s/eXy/PKx57V84kIcWGsJ+vZsrU8s5jSrN0scFOG4ZS8v
	97yZqKUTa0cVbVvO/eg/V04KoXKDavdwhiDeUSTcy2iYFonJ4eO57U7C5RlHfCyu
	PbV+zAlZVmzryBssC8YXdhoZ4ehwNRedjcfFWKr7/q22QRi1mA8PNjEZVK75/gE1
	Sv3Xuw==
Received: from mail-qk1-f200.google.com (mail-qk1-f200.google.com [209.85.222.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j9tvg9qpu-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-kernel@lists.infradead.org>; Tue, 01 Dec 2026 15:46:44 +0000 (GMT)
Received: by mail-qk1-f200.google.com with SMTP id af79cd13be357-945e8a244bfso125734785a.3
        for <linux-arm-kernel@lists.infradead.org>; Tue, 01 Dec 2026 07:46:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796140004; x=1796744804; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=gtNWFxrkSpaJF/yN9sblYnBlyb3mMvwnYh/dA5se0yw=;
        b=XuP6w26cutQxbJpUgg9nVGpUh4khSmS6rp70+k3PV50ZgkGxzmlweA2yBfpxJluQSh
         AMv3tVkyt/O7WxRmuD2qXSthA3TswLci6BluPCNM4zEM4OWVwGHbThajq7BIAJd/CPth
         BVSGe3iSKoxrhA+8s0oFflq3KgaY7flbwV/SfLt1jdi0GR81x8hPflZdxsM6Moggutba
         JfK9Qjt8ky0fDImN2ahyu7Pjb04wSwwBwWgWh+FYlf2ymqIyMDQgcCx+xMhsZX2s2/Ct
         RAmZgJYzvUYbjme/dI271cHSrz2qvzzCGP/UT2bNp5BTAeC7Y09s75YBKtcVYjcv+yDM
         PSVg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796140004; x=1796744804;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=gtNWFxrkSpaJF/yN9sblYnBlyb3mMvwnYh/dA5se0yw=;
        b=OTkasBAoRYrE3VHaEJF5zX/6Y7HCqs5CfabpPs84Z3dsrWEXLmorIfehezNFyVp9Iw
         aErS+cz52doKAjo1+NONBvdMPvYYZfJEaXYCEXvW4KNhXzM9dhJw2IP4vPLfmTD7KDSJ
         MbH/dVXVDtaaw9Wz44PORuyL5ToaY5QXpaOlTidePayZZ+DEwuXdMw/WKoLo7zNBhY5k
         eY0L0efr6xBMZbdANU5GxKEVp7Stw/GhSjJ7krxdmlxstp4Dnpkgc9t+qC7FwBDe2FVQ
         ONL5tqlaKHICuR7fV/HGqncXQJlR/iRcn+d+VjzAl4TMBBLBJk6Ex6djDc3ogk4MA3bG
         Z9nw==
X-Gm-Message-State: APuU4Z+IqB2mtB2hzAj/jiwX+ge3Q5wLTKoR9TnaFN19b1eVtIwKXEJ+
	D4Ez66Bmfcf4dyjJ+KxtT8qL9UaMrSMiUQmSHednFxCneR218Zow1Eblk32JHeVvVrLKxP+JVg+
	84TkOntP5P7bUtEwSyZY3qfo7HJK2UUL2MlF5mqNZ3jjPqDRYw/dyoXn9ECbjbzY0tjVCC89KcG
	1sdA==
X-Gm-Gg: AZFdTZc2/VEC0kp2Tyl08ZNG4YTg+xsOBM+mkdtTS6t+77PDqRPqPvwHCWMkmPorltY
	fzWbw5eNbp1gvFzX497fIG7aiFPwKJU9BAFh9whMgUWqy7U0Tdic57SeIHGz2TqnMPesZfg/OZb
	xpNmSi0ktgD6CFS5/L5Ycy/u9SAlWzK57fTHDe8fveYSnmA282jPlgbmuZ3UnbKHwjGqZ25g3dc
	1MWfUQbpqUmICrCHrDZ1+xSyzuwJDUCcB47D2DQyNmQ218jzuJJ3a6PsS8GJhANk2NEJO3zFoMV
	tPv4tEfkACa1XjD8HvWQtzPqBynXpnzld6PROk7Pz30gabTn4P5vAPWXFnnp6x64Y13Ex3+RONQ
	9ghvuty2KCrvW322sQFfYAyajOEpmhAcmGkuYhexxqNWItvpXwiGa2ktstT5rmltHIsoSGw==
X-Received: by 2002:a05:620a:5632:b0:949:a1be:c22a with SMTP id af79cd13be357-949ba9dfabamr6238164885a.3.1796140004099;
        Tue, 01 Dec 2026 07:46:44 -0800 (PST)
X-Received: by 2002:a05:620a:5632:b0:949:a1be:c22a with SMTP id af79cd13be357-949ba9dfabamr6238160085a.3.1796140003467;
        Tue, 01 Dec 2026 07:46:43 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6bb34386705sm7735535a12.35.2026.12.01.07.46.39
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 01 Dec 2026 07:46:42 -0800 (PST)
Message-ID: <68645a6b-c394-4f0a-abb1-b130ba858fe3@oss.qualcomm.com>
Date: Tue, 1 Dec 2026 16:46:38 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v5 21/21] arm64: dts: qcom: eliza: Add GEM_NOC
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
References: <20261201-smmu_interconnect_addition-v5-0-4d22c4b85e30@oss.qualcomm.com>
 <20261201-smmu_interconnect_addition-v5-21-4d22c4b85e30@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261201-smmu_interconnect_addition-v5-21-4d22c4b85e30@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-ORIG-GUID: Cn663smGeT446wSB6wl0i8kMvk4e4b_p
X-Authority-Analysis: v=2.4 cv=I8nw19gg c=1 sm=1 tr=0 ts=6b0eebe4 cx=c_pps
 a=hnmNkyzTK/kJ09Xio7VxxA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22
 a=EUspDBNiAAAA:8 a=jAy75CqWmSRsgNc4pWAA:9 a=QEXdDO2ut3YA:10 a=zZCYzV9kfG8A:10
 a=PEH46H7Ffwr30OY-TuGO:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDA2MiBTYWx0ZWRfXxJmc2lJtnVj0
 uITOBBKatFCsXBgOgw3eeYHF2LU9UPXZ49dfXJzQ/q47DSAv5LIKRVZUUksAoBtXJP2qYsCP3kP
 /shXhPPsd+caOX2OQQzLKN/Ka0DekwoqxrMW3zDffNTK0qAbz+Bp8r6dWEQg+pdBxy+6ON7ssmh
 NuQIFyCsstG0ZFDmdLoL4qHZZPebYFtFvCc/x6Vg9lHH3rA1JPu2TS0J78895xvDCXBocyllGJD
 NH1rtvor8SXTBbcGt6DceUBEIsaBei9pjv7LHWXXvJDa0qOjCavvupd6OykCgeSb03GINOzMx7m
 El56Ag3PwxtysqFex+JO7WbJ7sz1qR2m+n9/gCW0Q9ywW1lRIlrOY8IoM/SM6LpcxDwJmuKNR+V
 G+JW34CKRVuom0FogrDfgEN1Mv0wmJ6+Dnq4arOdFTnjN9buvUweu7TgsBTaU+cZb6vW2JQyKhJ
 u6N2/UUBov1D684AcDw==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDA2MiBTYWx0ZWRfX7eRbokt4B2A+
 XvZ2zRTd0s3WAcsh/LT7cFm0ZaNWCE/pUanQXjNdlb1afLdX6LTZZXjhZUo9Nh2Hj3Kj6NuNWij
 FDrLO5sQhNqr23tVVnJRl4EiawsQgQU=
X-Proofpoint-GUID: Cn663smGeT446wSB6wl0i8kMvk4e4b_p
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-01_03,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 bulkscore=0 priorityscore=1501 clxscore=1015 phishscore=0
 spamscore=0 impostorscore=0 lowpriorityscore=0 malwarescore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612010062
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261201_074647_819079_0AB81B16 
X-CRM114-Status: GOOD (  11.42  )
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

On 12/1/26 4:31 PM, Bibek Kumar Patro wrote:
> On Eliza the Adreno SMMU GPU TCU is a separate hardware block with a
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

