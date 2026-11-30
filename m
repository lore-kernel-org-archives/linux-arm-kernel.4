Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E43B2606A6AF
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 30 Nov 2026 08:52:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=geP31fqD;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=HZTCgfHk;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=RRa2/9/q
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=MqiXHIod0YjHOWEQC6Gk7pwbj4m5L43toYWRlgzHyeQ=; b=geP31fqDd5h0wT
	e7Kvgp5DES9b03IM6eWyb8AHsmc+O+5+5nysShO4C93QPBM57q8d3SOwXwSbHsDbdSxH8vCgWHRqk
	d+2rcbokTnB1dAI/luvWBVs2LCc6NBFhnFVehI9F3WvA2Y6CwetC8p1vNPr0cmLTUZLWHIsft9MY+
	4dhhbCqJPdqVc6l3+DKppRC2K9mpzqXzcflkgADqfP7jB6oKs+WqPtDiILkK+X8Tig+Xw6rou/R4X
	1JfWQqexFpig5piu9NSkG1BKuWaIlwShCqKOXOvLVozVVmvf8j9HAMKCwA0cMKlBkWNpAG6Ypdy5B
	IF+rf+lTiHRA63YHmejg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXx7U-00000003qFt-0uAZ;
	Mon, 30 Nov 2026 08:52:20 +0000
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXx6N-00000003q3y-1YIc
	for linux-arm-kernel@lists.infradead.org;
	Mon, 30 Nov 2026 08:51:12 +0000
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AU6nEOA1640802
	for <linux-arm-kernel@lists.infradead.org>; Mon, 30 Nov 2026 08:51:10 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	MqiXHIod0YjHOWEQC6Gk7pwbj4m5L43toYWRlgzHyeQ=; b=HZTCgfHksmZq0eZo
	kvdQ14okioqGwyJE1T1zzE5pW5W5VjQKdS6SAxhNd6nC01Yz5750NEV9qzuOc7Xl
	C2pS1kG7gFMUus5bngFPHRdTQ1azyHB7+XjfXb/vchdB5ZkSeAky3fqZ5MEwzxpi
	z1BQjMKOxfkwaHU7dJt+xLaMZRMOTKR1+ZbKzVFjupDIaSNC6n7GPRQxzswDZeao
	lPxpTHqBZK5IVasAYyeis5Bad6xTIOZj4ZMuIjJwd70+Am1U10M9BXDDyrOjIK42
	UQMtA0XfrUrl8fJtSDM3Q52FmK8ljoRNz7STp5d1fX0+SJFu2TaNupzT2cwyWjqB
	gKnKLg==
Received: from mail-qk1-f200.google.com (mail-qk1-f200.google.com [209.85.222.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j9477gf5d-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-kernel@lists.infradead.org>; Mon, 30 Nov 2026 08:51:10 +0000 (GMT)
Received: by mail-qk1-f200.google.com with SMTP id af79cd13be357-93edac5877bso130467285a.1
        for <linux-arm-kernel@lists.infradead.org>; Mon, 30 Nov 2026 00:51:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796028670; x=1796633470; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=MqiXHIod0YjHOWEQC6Gk7pwbj4m5L43toYWRlgzHyeQ=;
        b=RRa2/9/qcYYUuZTYPnXlT3VwASQ4sMHdyDdSl8lJ4byBKMWkAfm3sN9SobW7c27Q9I
         D7EzNQBIIM31mnsrz8ikJAMX+5SQsv7iW9hlDrhJZAMVujOwU2NDeKy6+3w0r7JY3vjm
         0BN6ViV0sF0DmW6Vo9WPaGhxVPnw3egzg9zDms2oOtaklge7DfpQsYcHFFhXOqLJG+yT
         54lMnk/k4NCr9tarlC2tDdLGHvpolGutE5WHoY46Z7V1Y368NSzgtEmMMc5twYVWu8iH
         jIfBq6bjh/zrAyt0wfV0yN4eVImle2FnXJgl0/OZyHRpIqqTZIpj+F+hIRrqKRB6SOwM
         hvAw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796028670; x=1796633470;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=MqiXHIod0YjHOWEQC6Gk7pwbj4m5L43toYWRlgzHyeQ=;
        b=oReJ1QakHr+NNcrqBgyPCqPU5sfAhf0u9lagF+9Zgg15eKoAckpIdy6q8oMJw7hhsl
         la9Asu0YQtvurR8cBE7BMYb7tHddLZqSn/FhE9s5P4jNvFl1WLOOxi3grxfyfm+KpWv/
         OYAa3kWLLz6D0veSgd70y9pEpPCr7glWDZYbD1sDYT2s5YOUQ0koomwIHbsqcbAn8EsU
         BhzObvs8gL4as8SdLjg5kP5y0YE0H57HQy+I6Bd+ZruTgewjIvBjSzfx2thG4zjFmHx3
         XzI5M2unKPAqE+POQOmLTrgyUxS3wjJcV6yl8srmfskmqVtfQFOdmQ3xymC72VE7AdOb
         DX3g==
X-Forwarded-Encrypted: i=1; AL+hErGfyPn+GyxfGSmrEUE8XYrREmmRJbnVlT1+JMja7ysC+UG3TlW/1M2h7nV3tLqXHRXcVi4tN75eg/di6E/3FGkM@lists.infradead.org
X-Gm-Message-State: APuU4Z/DqKPuiW7aW8ttKOIwfljacQFizuLUI48djQEcS0EiI0+2I++q
	9gSYCGfX3OyuJxDNav4pUflR5wSy2EwQDC0h4XEQdOHU/9D55v7dzAMmSzcPRjvN2TRx3k5ciX6
	5EPxfOX9p2CNuEcKke3qffxooSYDCZ2h05dhWyWRWXRdUOgVO+CLJxOCMcbXn68cv3iZiqsAkma
	3ASQ==
X-Gm-Gg: AZFdTZdlmTxHtT6LE5oYurv/fZVCMVRpGn3w7M8hEHzgmIyO+o3qZbOdD8oxL/JVm6O
	pFqMXezt6Vz6x/tNzCnqDccZQ67RZc7ut0yKUKaaik6YcvkkBmWPJpujc9tn6vF0ZAH+YEWFk12
	Z/2jsI6Hw2EnIQvWjLHRprSQtZgxNYz7gUUkecZyuJA3H010v++se/JmFrcnKxZl8ZMmxQBJylu
	QtbEPcm5GxML/WhNCUWmrnotKOocgzXxhd6mlReAE/3kNZIovUTTHGP6OJT7R85SlJHvw64Y0+m
	G02MFttl9RMbKikeALYAT9z1cX0Dd509GCPWXKMRiAkL4ut+50B5S/MOJ9qMJB+ArATxVvdIfey
	DnganRhdZJHYnb6McFL0pFaVNRDBFMIkXZoJmkqqhznYpAxVLTKuPiAItAYJUI+iQswtjIJo=
X-Received: by 2002:a05:620a:a801:b0:949:a385:d30e with SMTP id af79cd13be357-949baa12795mr5926871285a.4.1796028669757;
        Mon, 30 Nov 2026 00:51:09 -0800 (PST)
X-Received: by 2002:a05:620a:a801:b0:949:a385:d30e with SMTP id af79cd13be357-949baa12795mr5926865785a.4.1796028669040;
        Mon, 30 Nov 2026 00:51:09 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c513aea28f4sm1169902766b.33.2026.11.30.00.51.06
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 30 Nov 2026 00:51:08 -0800 (PST)
Message-ID: <43ec8435-8448-428c-8777-e567efdc76ed@oss.qualcomm.com>
Date: Mon, 30 Nov 2026 09:51:06 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2] iommu/arm-smmu-qcom: Add SM8350 MDSS compatible
To: me@fromdisposition.org, Rob Clark <robin.clark@oss.qualcomm.com>,
        Will Deacon <will@kernel.org>, Robin Murphy <robin.murphy@arm.com>,
        "Joerg Roedel (AMD)" <joro@8bytes.org>
Cc: iommu@lists.linux.dev, linux-arm-msm@vger.kernel.org,
        linux-arm-kernel@lists.infradead.org
References: <20261127-arm-smmu-qcom-sm8350-mdss-v2-1-dad015f87aa2@fromdisposition.org>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261127-arm-smmu-qcom-sm8350-mdss-v2-1-dad015f87aa2@fromdisposition.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-ORIG-GUID: f6chuxpI8luqa_q11H9HBgl6Z7-thbei
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDAzNSBTYWx0ZWRfX/HW56k33+LyX
 cz/nFMLCrL9QlIKC4VVCQbS1atkG3ldsQwCoIlL+psTxjjvLmrkBTfvw3TGFfGYwe3GdUCMPecZ
 ZCpkZ7eJqTVZLgRQYOh/nHmlfx9s3fY=
X-Proofpoint-GUID: f6chuxpI8luqa_q11H9HBgl6Z7-thbei
X-Authority-Analysis: v=2.4 cv=CN6/zhrD c=1 sm=1 tr=0 ts=6b0d38fe cx=c_pps
 a=hnmNkyzTK/kJ09Xio7VxxA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=zJRp6_cAMcgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22
 a=Tt5JBQAfAAAA:8 a=EUspDBNiAAAA:8 a=pJV59muVliDsSGaGYQYA:9 a=QEXdDO2ut3YA:10
 a=PEH46H7Ffwr30OY-TuGO:22 a=kpHMOrJS8sLNr5ru0mYA:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDAzNSBTYWx0ZWRfX0TEhhloPPnLN
 wM0/6O4M/Lwoi8zaAzy/iG2y+ghKmsD9N/BuTmFHs24Hc0/T4/4PGg9eieQt6EpOkUQ1KO89X+S
 d9hzrbwfClcS5OP9F9sJTO153eUFHBShaK/IQ3rqrbj2PqQv9a19tzYrMsleFIhCw5/HVH6/8IR
 I7pfhTtS0vZW7P8VT47GRrP7KOPrgF5LZgs4+qyURS8zPQmloVvRoLgbD+OL/uA3gbwa81WMy/P
 y92kDE/Ap3Xri/4ehv20unfxWHhCX5S2E7AdBvrsSXL2LK5VjRaI4OVmJ3KmWqtAULHCyG9Yrdw
 MCECdhv3/lQD8o5HMckLYKE6MJALFevYtiyMfH2aqxweVyftqvaZV7bhy807XJwwVClYUIgkdYN
 4MF4wiuS12MMFHViqY33TxW0rqyiTIx2s+nbaLeYse23qK+x9woP/+76zNl5eMCh5DYZD+CA3oD
 MEikGW+YE1Q1dDv1INg==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_02,2026-11-27_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 impostorscore=0 priorityscore=1501 spamscore=0 malwarescore=0
 clxscore=1015 suspectscore=0 phishscore=0 adultscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2611300035
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261130_005111_537517_70B0D3C4 
X-CRM114-Status: GOOD (  11.77  )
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

On 11/27/26 4:09 PM, Demeter Barna via B4 Relay wrote:
> From: Demeter Barna <me@fromdisposition.org>
> 
> SM8150, SM8250 and SM8450 MDSS are in the list of identity clients;
> SM8350 looks to have been missed.
> 
> Without it, the framebuffer left by the bootloader takes unhandled
> context faults (SID 0xc20) as soon as arm-smmu probes, and the panel
> shows no picture.
> 
> Signed-off-by: Demeter Barna <me@fromdisposition.org>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad

