Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EC318606A334
	for <linux-arm-kernel@archiver.kernel.org>; Wed,  9 Dec 2026 09:27:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=k7UylAIQ;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Rrj3VuCL;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=UQpuZLAK
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=GzeL02bLhTdF6ulo0Iz53lZV9OQ/FGo87rIRhCKJALk=; b=k7UylAIQngPHbJ
	d4Ha9GU78Q6A/yz8n6uj8xKaJv8VgNXSrXtjPyO2RYGPUUMjXVOq2ODU6KkZXgkZSfKEbE4oBfpxV
	kK1AuVDv5FuGMSMCLbQpm9TdWiaq9pGPkM33hCcxnpbbXddJdJISQUAVdsjG2dnLaGygEw8R6RJd6
	Ti0YP2pg5fwlcqkAEHAOKHNs1DYbk58e3yI4ujw9x3lPU1a6Jyh74qAihqXPlR1uvCsQP2/qpiqux
	yorskA8AvVG+rIbHrvskVXf6I6jAPuo8/IFNkeRWa0hTVRAsW+XHqyLX7TgJT+RBW6frAc2zrJ2c0
	HYYZhZLE1VmNrz2k5KrQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbDws-0000000BNEQ-3BJf;
	Wed, 09 Dec 2026 09:26:54 +0000
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbDwn-0000000BNCH-420g
	for linux-arm-kernel@lists.infradead.org;
	Wed, 09 Dec 2026 09:26:53 +0000
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B97aSk11111147
	for <linux-arm-kernel@lists.infradead.org>; Wed, 9 Dec 2026 09:26:48 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	GzeL02bLhTdF6ulo0Iz53lZV9OQ/FGo87rIRhCKJALk=; b=Rrj3VuCL9ml5rCpj
	pJo1h/yxt7bbsyNW3niUqUIZoNX5oqdnbvGb4R53CRmS4cQW2aHYrJ/fRTRWLBcE
	iJn6EmBQCepm88FBb4UlEldrYSh2gpTVfCj0+zMAgJrPSnglP9FLrYIfBdyVshtk
	w4iEt7CQisfloH5VQfqJ3N1wvqHMVSW85wPP082CEcXyOwsq9/TgQ11PChdmq8cw
	pePa2XDSLwchM3YKvISkBtr7PBltPtFsda41DZSa/BJGT6GhLr+XkWAHn3/VI8KH
	Oj2Kq1gF0ECWa58TVUnie8IQzCa9j5Ojlyjjn66nG/+jJ306DxAzTmwTi2m2g9Jl
	3y338A==
Received: from mail-pl1-f198.google.com (mail-pl1-f198.google.com [209.85.214.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jeqh1aus5-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-kernel@lists.infradead.org>; Wed, 09 Dec 2026 09:26:48 +0000 (GMT)
Received: by mail-pl1-f198.google.com with SMTP id d9443c01a7336-2f400b34631so10807195ad.2
        for <linux-arm-kernel@lists.infradead.org>; Wed, 09 Dec 2026 01:26:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796808408; x=1797413208; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=GzeL02bLhTdF6ulo0Iz53lZV9OQ/FGo87rIRhCKJALk=;
        b=UQpuZLAKDmERNLWwJ/vBh4W3l0AuU7AwkMyKJYIUlwsBwZJzE76hLK/6MxaVAVgSa3
         rgBvkYUuzNEjEC65f1+gGHMz1mhyyWllC/qQ3II2ejUc+nYQ/qXH4jRrUbWYOmew/tnJ
         l9Blf3rW4BWhHqAAAKK449rU6AY5ysMcJlVxPtmVTmrJU6IKoZMOo4RK3m1mnO8SE/vr
         nW8P98S1eXY7N619GAEnal0X53ECbFW3Pke9EucApLS5WfSTgYnOV5uUiRje1s+8BfUK
         xK2cv8EuCos21kWlie37J2D9ee1hBTWmKpvjxFr619tTsxe1cEeqhhXcpyxlq+3NUKKT
         PDCQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796808408; x=1797413208;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=GzeL02bLhTdF6ulo0Iz53lZV9OQ/FGo87rIRhCKJALk=;
        b=Bf3eQDZemg5D5EdPEevoKQ0K8x6Q4N4THLgOAcf0CnftvMk2ObuqUfNw+Pa3sFaI95
         4EgvhI4JaQ3biewR6oiZ+gy6HBsg9ZPf8vDb66VrVau8AKH+SwPpQGtWSz8y5TxQE5TE
         9RoOFyK77nZyBW4Ku0hHzAdCe+SF6AWGu4Br5vQuJSRr2eDGYljBD+H1Grov81sXtDkg
         XxLDyniBzl36g2F0sm20cmLLZXjSa6cyQ5X8zv4/olNnjf736m+oEDy3glW7xl/6RIlE
         IJ1Zv8QdSZtjjYWmEOgntu3ypg2Cy2J1WO11eCmmpwQSXZ5/gG/XlraP0Hhag5OBylyx
         zsMw==
X-Forwarded-Encrypted: i=1; AL+hErH7qBcMBkJzxjOgiwfNNSjYtqt0rRUy3C2iKzw6KV6fi1F62cbhhpco9CxqmgaEO2TrpAwyc0PPdgCh+AxE90Tg@lists.infradead.org
X-Gm-Message-State: AB4q+uGvqTfY4T5/jtN6XK+kqjgOOiwPqcUR0AQZeCRCFJOXAGJeCCno
	uyjViSflrdeeOp3vug0b3rB4eOdFGXe0uzJP4tyW6p45/BxoK5r0CwUUsddftEooX9d9vPQh35H
	usVlhCogiPewq8o2/47xfgBK6OIjprd3AI6dbFfDSxCtFhklGjTLLgMJKCmeY0QMjkGLpzKLapq
	oOTQ==
X-Gm-Gg: AZFdTZfj4d2NfBLeR1inNLYmSjjlSHS7eX61YdfYE2s7W711Ngir/q9/kZBPeRAozAc
	gWi7sjuuw2zaGV5HUQeSduvM4DQQKiwDoAt5q85SSVlC0wyBFiv6zb37HvW2XJSuT/P/C+BBYJL
	vVkzG9MXBcQYl2tyfAU6cFcOrHZpaYkFgn7Y7JyP1i6vGs9g0o98mGRMSHFgAtG4kyGXLz+lPA+
	JzVq2husF3zxpjsT3X24smm7ZRhyjnXFwnSYkPpzN86ZrFJfKbqrzmID2xC5ZzvhuXFSSK0XJAv
	axGHVcLePXiDnX/y5k0tOqF/+1fP1Lw9g/Y7lgy5F05NQ029Uf6L25HvygOtimJWalGYfs1POwb
	P+SvFSPXKtt8G3U2EIp17sfhYDYmSvNTUy8YXnMW0H4M4rod/o4NvyCyWLHFFPVpsOKM=
X-Received: by 2002:a17:903:2f0c:b0:2e9:660a:7944 with SMTP id d9443c01a7336-2f42c5565f4mr22129885ad.58.1796808407414;
        Wed, 09 Dec 2026 01:26:47 -0800 (PST)
X-Received: by 2002:a17:903:2f0c:b0:2e9:660a:7944 with SMTP id d9443c01a7336-2f42c5565f4mr22129695ad.58.1796808406917;
        Wed, 09 Dec 2026 01:26:46 -0800 (PST)
Received: from [10.64.69.165] ([114.94.8.21])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f42c3f3b31sm12062455ad.60.2026.12.09.01.26.37
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 09 Dec 2026 01:26:46 -0800 (PST)
Message-ID: <d5bf1890-1b43-4008-a9d9-b646b01ca8c9@oss.qualcomm.com>
Date: Wed, 9 Dec 2026 17:26:35 +0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v5 1/7] arm_mpam: Fix the RIS index range check in
 mpam_ris_create_locked
To: Ben Horgan <ben.horgan@arm.com>, James Morse <james.morse@arm.com>,
        Rob Herring <robh@kernel.org>,
        Shanker Donthineni <sdonthineni@nvidia.com>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley
 <conor+dt@kernel.org>,
        Catalin Marinas <catalin.marinas@arm.com>,
        Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
        "Rafael J. Wysocki" <rafael@kernel.org>,
        Danilo Krummrich <dakr@kernel.org>,
        Reinette Chatre <reinette.chatre@intel.com>,
        Fenghua Yu
 <fenghuay@nvidia.com>, Jonathan Cameron <jic23@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>, Gavin Shan <gshan@redhat.com>
Cc: Andre Przywara <andre.przywara@arm.com>,
        Drew Fustini
 <fustini@kernel.org>,
        =?UTF-8?Q?Ilpo_J=C3=A4rvinen?=
 <ilpo.jarvinen@linux.intel.com>,
        Shaopeng Tan <tan.shaopeng@jp.fujitsu.com>,
        trilok.soni@oss.qualcomm.com, aiqun.yu@oss.qualcomm.com,
        ganapatrao.kulkarni@oss.qualcomm.com,
        Srivathsa L Rao <srivathsa.rao@oss.qualcomm.com>,
        Huang Yiwei <huang.yiwei@oss.qualcomm.com>,
        linux-arm-kernel@lists.infradead.org, linux-arm-msm@vger.kernel.org,
        linux-kernel@vger.kernel.org, driver-core@lists.linux.dev,
        devicetree@vger.kernel.org, Ping Li <leeonion.muyu@gmail.com>,
        stable@vger.kernel.org
References: <20261109-mpam-resctrl-dt-knp-support-v5-0-150335a79381@oss.qualcomm.com>
 <20261109-mpam-resctrl-dt-knp-support-v5-1-150335a79381@oss.qualcomm.com>
 <1b7cbefe-9b93-465d-a116-ea91649747ca@arm.com>
Content-Language: en-US
From: Yin Li <yin.li@oss.qualcomm.com>
In-Reply-To: <1b7cbefe-9b93-465d-a116-ea91649747ca@arm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Proofpoint-ORIG-GUID: neW3VGMiPMcMIdrBlr4VAEbFvG_iQ5GO
X-Authority-Analysis: v=2.4 cv=Wc2Z+EhX c=1 sm=1 tr=0 ts=6b191ed8 cx=c_pps
 a=MTSHoo12Qbhz2p7MsH1ifg==:117 a=Uz3yg00KUFJ2y2WijEJ4bw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22
 a=VwQbUJbxAAAA:8 a=7CQSdrXTAAAA:8 a=EUspDBNiAAAA:8 a=-jf5B0n1RJ56b120GPgA:9
 a=QEXdDO2ut3YA:10 a=GvdueXVYPmCkWapjIL-Q:22 a=a-qgeE7W1pNrGK8U0ZQC:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDAzNCBTYWx0ZWRfX6MkTfyQDISn0
 uFQ38nFElvRRcS+iGECstOelEd3EO1rLKvl0lj7etL9+b1e7oizDgjbB/PYsINc6aRz6E7NsV93
 PP4oA5Eje6/EJmZRNioKlhIvrKCAyAs8ViiGaGNMvO6T04wVVk0DIYTSv5QWXMTx2TmIGt5Zlo0
 T9q2SqaLHxt7sJVJEKGkznOGWNBMz1dpyvovRscwFkYjL9R+KfcRNqK5BnoLzmxb1vQYWr+jD1R
 Ox/uPSwecaeairdxI0q3ReeVh4zsC6soPt65SbyuUb+vCf864418ACLp2oMr3/2FVHhIK8jCHO4
 AdQ5BN4TnnYKI/Yh3Lw7hOUAL9znx/g+jQZHmEL0riVpj15/pDt1+SdTuK6/KfCLHrrw0A/X4Qt
 9ZY5g23H08WY3m+65+98os+pBnqAx0i5M7AkorqhjA/px8vlbEGX7Ce3hKiM1bJ3ecUcngqBtiW
 o9YFx2mo0ypHOKmTJlw==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDAzNCBTYWx0ZWRfX6P2zotS//wvY
 bTs8PN/5dnKd9u9c/vymiU1ExzzknD05NhLrGAgnQeIoMhj8c0SDygRP+yadM9YAYq+Bs41jVjg
 cXjI4GYNvHX/hdw96PhjYfRSCv2UdLc=
X-Proofpoint-GUID: neW3VGMiPMcMIdrBlr4VAEbFvG_iQ5GO
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-08_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 suspectscore=0 bulkscore=0 impostorscore=0
 lowpriorityscore=0 phishscore=0 adultscore=0 spamscore=0 clxscore=1015
 malwarescore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612090034
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261209_012650_241518_235A72D2 
X-CRM114-Status: GOOD (  15.19  )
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
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1 autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 12/9/2026 12:39 AM, Ben Horgan wrote:
> Hi Yin,
> 
> On 09/11/2026 10:05, Yin Li wrote:
>> The RIS selector field is defined as MPAMCFG_PART_SEL_RIS (bits 27:24),
>> which is 4 bits wide and gives valid indices 0..15. MPAM_MSC_MAX_NUM_RIS
>> is defined as 16, so the check should use >= to reject index 16 and
>> above. The previous > check incorrectly accepted index 16 as valid.
>>
>> Fixes: 01fb4b822472 ("arm_mpam: Add the class and component structures for firmware described ris")
>> Cc: stable@vger.kernel.org
>> Signed-off-by: Yin Li <yin.li@oss.qualcomm.com>
>> Reviewed-by: Andre Przywara <andre.przywara@arm.com>
>> Reviewed-by: Ben Horgan <ben.horgan@arm.com>
>> Reviewed-by: Srivathsa L Rao <srivathsa.rao@oss.qualcomm.com>
> 
> I've passed this patch on to the arm64 maintainers and asked them to pick it up. [1]
> 
> [1] https://lore.kernel.org/linux-arm-kernel/20261208163130.1840164-1-ben.horgan@arm.com/
> 

Hi Ben,

Thank you for picking up the two fixes!
Looking forward to the remaining patches being reviewed.

Thanks,
Yin

> Thanks,
> 
> Ben
> 

-- 
Thx and BRs,
Yin


