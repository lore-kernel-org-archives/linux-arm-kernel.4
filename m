Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 12D67606A334
	for <linux-arm-kernel@archiver.kernel.org>; Mon,  7 Dec 2026 22:00:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=KdLplL9M;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=MjU2QOp+;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Inw0cMGU
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=JrjwOjEE+QG8MLeUEOPlyF5YrnpEOMIOzC3Aw/oMXhs=; b=KdLplL9MhA7Z0g
	RqnkrYPlgG1bXsMjBJ2x4N6LO+Zq5v5UQR833iIO1vRLtMFscUNcCe3T5t1zDZqc4mb1LHgLHGCbz
	nCLsjdS8AxQuJcCOL/kcK13cagOkBMjMuy97J6vZ5VWBFc/YFbe3Jtf8oxfMJ27MlUNwtZOSJu1TK
	/57aUeASONAIepcZXciofAG+21lTmRk+gDsx/AEIZxGHTr2wi0Y46K1UpkTYMRsqUEO//N65WnCTk
	vmuXQG6v1lCpilwKH2cFYbUCuXrbl+DsUTECCbSb5he2+1YRQXkyJpPUDn9ICbUSHxnI821fXoN1c
	umpcLlYouH5GuyRioXCg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xagl3-00000007ZLr-08rn;
	Mon, 07 Dec 2026 22:00:29 +0000
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xagkw-00000007ZJo-3x9u
	for linux-arm-kernel@lists.infradead.org;
	Mon, 07 Dec 2026 22:00:26 +0000
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B7L3UKB280692
	for <linux-arm-kernel@lists.infradead.org>; Mon, 7 Dec 2026 22:00:19 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	JrjwOjEE+QG8MLeUEOPlyF5YrnpEOMIOzC3Aw/oMXhs=; b=MjU2QOp+Z1gO9IQw
	3Gd0DXGLywQyx9fpUQX+9su5Iv/+RqKYkf38vCJPecvd2UsvGOZTeg4QJfLWNwio
	glmcSAPuQ3PwQfOXfZP9dlqTT0YMRDhAsEaje8rdGNsMQCFig3kMMjixLFk7tE4X
	neTrxNREf2tYG5RGdqJbeTloJulDgMI4TI17jUv/4qNxOmYAzxdFaZwghCNKIXtp
	6pzMzWPu78/R8kYgeh/+06Q7RrC/nO8YQHHNwk2M010Ln4MQ6JZEPluGYUs+zUIs
	BMnnhVBp9nMJ/og3ntg3pE3o0jlJp7KA9oJY1fJ7rthkppBbq8G6lELF5iuNmsm5
	nvhX2A==
Received: from mail-ua1-f69.google.com (mail-ua1-f69.google.com [209.85.222.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jduayjufe-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-kernel@lists.infradead.org>; Mon, 07 Dec 2026 22:00:19 +0000 (GMT)
Received: by mail-ua1-f69.google.com with SMTP id a1e0cc1a2514c-990c957f129so243573241.1
        for <linux-arm-kernel@lists.infradead.org>; Mon, 07 Dec 2026 14:00:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796680819; x=1797285619; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=JrjwOjEE+QG8MLeUEOPlyF5YrnpEOMIOzC3Aw/oMXhs=;
        b=Inw0cMGUVbT9GohAXSrlvKF7hcIcE1kX5Z9FcQ3pAIPD/rPhhluU1/owrKj4HkQGe/
         /n3lGY25vpgZfxtljcjGFcpgHmBbAihV+SYC5osVNCFdm1DaDAB58ka9uCzEoucrpAzc
         Z5VX44Lh2X3OASLr/APHUa2cROG2jbbfp485lSwl4kAl0VCH0l50MM1ZKfT38sCGYluS
         DuAckFMCnc3PgNjUfTXl+vRpGSLeCRWgGSHSljNbokJpirPhw4w6nCufyUe9ywBmKTNH
         O5Al+pDMuoAn06qjqQO5pZWEimfizjHe06xGX4yqf/E3GU7TTvJzkqY3jdjZ9gq1Q+gv
         LR3g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796680819; x=1797285619;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=JrjwOjEE+QG8MLeUEOPlyF5YrnpEOMIOzC3Aw/oMXhs=;
        b=dceXx7D8aMwEhENPcg6Qp+awZQ0iAYlpHh5wQ/L2yspfIiFCCLjlJuz3fbNS1vYJ/b
         JjbHeWbMdgYs0HfbkhhF4rFrbobGSJxbpcoVZ4JKqbK6rGp7Qeh25ARmmxLIDwSkMHmD
         /zNtboY/KmybMIo2lh4+yRW7sxDvYpqODkdYFqnNOyR6MksEExfue+Rp93IeQcbQPuvM
         yVmXNcEhcf8tYus6bLF6NtRrnr3K2oGB0UFHt64Ws3h3rkYu6sxVu7o5Nl688nEcORIl
         /ofOTfyXEvixw2F98Bpk1dR/5bDZcejIZ2kIGiMV42Imm0VGNrzugODZp3lOWS4bf/zy
         dZGw==
X-Forwarded-Encrypted: i=1; AL+hErGQTdo0PHTN1/HRL5KhFcD/eSu8PB27IqdDJWz/t+TtkpKqVaCY8n+BAm9awm/Q2xQzO2yhtOD6u1fuZicObi/+@lists.infradead.org
X-Gm-Message-State: AB4q+uGwRvFAp/hlQOU2NcB+NUKYPa5aPNVAjDn2mA9VnMHJT7GSg0bm
	34suFHuIZ6wXkeUjxSx5CRrfW/HtmsfOTduGGtNCvoWA2yOsoWK7J5iiQpTu5CeQ88+Z4rZsfwp
	LKuRXP/O5tCotorIYagyU2x7n8QnYttZ2lLzparbtdzkWXXiN1dy2avJ/LJ8FJdWeXE9K5rIR5j
	Q6Tg==
X-Gm-Gg: AZFdTZeHQwE0IYe9UPKYNytbbym0U2M3tu2whgS5e3SeYJ+kikPjX9rvX0n+DtKO5TD
	0khN55in+H4kGY/NUwM2OROt2DExeZZq+VUoYLBl1tU+2V8bsV0rCGxa4V91aD8fA9oM/xv1/Hf
	G2Zwx9nNjUjb5PLE2T652HUnR0ZrOhQ24IUfnBrxGPUxHWKqYuvXIENhQ5im9gf463Du9sR7Omz
	TxN37ceLJj6KhYOC6N3EcpWc4qvgHoMzOZ4+qw5hbLMmOjov6jtEgeHDqOtLuyIyyMgOmR5besh
	1V7drVMzWjUg7PGvh/lFELB0PJNJttnBAlVxLSo4bJR4XcScMidtb5xMk6e8hB0H/uOjtWZYTFb
	rZI9o9Bm4PIpe20AQgxKokOlK8phHR2lyiH3FcZXUiF6nZJr/eenEDaQJjSH4gosAICuXpzXVZV
	MsfUyNRP+Nxvpgcl19Hf6SqdN1HhkCxWPU2A==
X-Received: by 2002:a05:6102:290b:b0:7d2:7c63:5a12 with SMTP id ada2fe7eead31-7db31914d4amr648337137.41.1796680818958;
        Mon, 07 Dec 2026 14:00:18 -0800 (PST)
X-Received: by 2002:a05:6102:290b:b0:7d2:7c63:5a12 with SMTP id ada2fe7eead31-7db31914d4amr648298137.41.1796680818312;
        Mon, 07 Dec 2026 14:00:18 -0800 (PST)
Received: from ?IPV6:2a05:6e02:1041:c10:959e:9be1:6523:696a? ([2a05:6e02:1041:c10:959e:9be1:6523:696a])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d172e41e06sm26579069f8f.24.2026.12.07.14.00.17
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 07 Dec 2026 14:00:17 -0800 (PST)
Message-ID: <34a60033-cf65-4d7e-a21e-ac3a72129959@oss.qualcomm.com>
Date: Mon, 7 Dec 2026 23:00:16 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 0/4] Add RK3308 TSADC support
To: Christopher Hoover <ch@murgatroid.com>, Heiko Stuebner <heiko@sntech.de>,
        Daniel Lezcano <daniel.lezcano@kernel.org>,
        "Rafael J . Wysocki" <rafael@kernel.org>
Cc: Zhang Rui <rui.zhang@intel.com>, Lukasz Luba <lukasz.luba@arm.com>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, linux-pm@vger.kernel.org,
        devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
        linux-rockchip@lists.infradead.org
References: <20261130060147.4048953-1-ch@murgatroid.com>
Content-Language: en-US
From: Daniel Lezcano <daniel.lezcano@oss.qualcomm.com>
In-Reply-To: <20261130060147.4048953-1-ch@murgatroid.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDA3NyBTYWx0ZWRfX+9g/TicuSHo3
 Z5n/3LNSr5n+QaCwACerMsj861JH56J12+WB1fc20AtV9ScPKE0N1xoGxn++I5eBI8Oi4Zi3X8K
 d2EAPUXKfMi2t8Dajp+O6ULVVn+8mVrpSqSm6w6w20zF9XKZUipUTGAZGY0TYr3W61QK/n+kU5+
 Y1F6u2qa8iTD3pghSItiFYsDBAal7Pm7SeOu/iRYojmVJflvLMeLhtM0UBkE8fg15YLCY9j3RnG
 DHdKNfJp/USZvSNuw57OJr+yiz+mZUJLAn1x7OnHITWqeN+Znhvu94vj+8620oMYqdjJyf17poQ
 ozofmBDGjUt7BqGVRHdQkQsoTmQKSj2nc2b/hebhQ73IJIpicL6VAK3TbF4d9aVbqQtemQ0K49x
 v2R5LqEpYRujH7LhdfRCsjuEz//aLTO98+DSqLiuL9ZfRdC6D2HKsU8BmPL4X/NDN6SYSYkgzTG
 TIToZDiDZ89T04OwA7Q==
X-Proofpoint-GUID: WwMCTS7Q2SWPWuRcqf910D7ewBe6xViA
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDA3NyBTYWx0ZWRfX7YTVXLyOx9R+
 AhO1tNvavLrLSpQ+F6sUTjpLwPJN2JAEhHGyaguScQE1GTrWuI/7i5WoJBvfT4MgC4girvVcZYk
 7LZWRlG7LFhfENZBBB2/Z0Ao0yFIpsU=
X-Proofpoint-ORIG-GUID: WwMCTS7Q2SWPWuRcqf910D7ewBe6xViA
X-Authority-Analysis: v=2.4 cv=HtbjiETS c=1 sm=1 tr=0 ts=6b172c73 cx=c_pps
 a=UbhLPJ621ZpgOD2l3yZY1w==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22 a=eIi_Q0kqzExiAt-39d0A:9
 a=QEXdDO2ut3YA:10 a=TOPH6uDL9cOC6tEoww4z:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_04,2026-12-07_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 bulkscore=0 lowpriorityscore=0 adultscore=0 clxscore=1015
 phishscore=0 malwarescore=0 suspectscore=0 priorityscore=1501 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612070077
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261207_140024_422422_0C3749C5 
X-CRM114-Status: GOOD (  21.60  )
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
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1 autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 11/30/26 07:01, Christopher Hoover wrote:
> The RK3308 TSADC is not supported upstream: there is no compatible, no
> driver data and no node in rk3308.dtsi.  It is an RK3328-style TSADC
> with two channels (channel 0 logic, channel 1 CPU), as in the Rockchip
> vendor kernel.
> 
> Patch 1 adds the compatible to the binding, patch 2 the driver data,
> patch 3 the TSADC node (disabled) and thermal zones to rk3308.dtsi,
> patch 4 enables the TSADC on the Radxa ROCK Pi S.  Patches 1 and 2 are
> for the thermal tree, patches 3 and 4 for the Rockchip tree.
> 
> Tested on a Radxa ROCK Pi S V1.3 (RK3308) running 6.18 with patch 2 and
> an equivalent TSADC node and critical trips in a board DTS: both
> channels read, in daily use.  The passive trips and the cpu0 cooling
> map were not exercised.  The RK3308B variant is not covered.
> 
> dt_binding_check (rockchip-thermal.yaml) and dtbs_check (rk3308-evb,
> rk3308-rock-pi-s) report nothing for these changes; checkpatch --strict
> is clean.
> 
> Christopher Hoover (4):
>    dt-bindings: rockchip-thermal: Add RK3308 compatible
>    thermal/drivers/rockchip: Support RK3308 SoC in the thermal driver
>    arm64: dts: rockchip: Add TSADC and thermal zones to rk3308
>    arm64: dts: rockchip: Enable the TSADC on rk3308-rock-pi-s
> 
>   .../bindings/thermal/rockchip-thermal.yaml    |  1 +
>   .../boot/dts/rockchip/rk3308-rock-pi-s.dts    |  4 ++
>   arch/arm64/boot/dts/rockchip/rk3308.dtsi      | 70 +++++++++++++++++++
>   drivers/thermal/rockchip_thermal.c            | 26 +++++++
>   4 files changed, 101 insertions(+)
> 
Applied patch 1 & 2

Thanks !

