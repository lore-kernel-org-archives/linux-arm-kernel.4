Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D40FC606A321
	for <linux-arm-kernel@archiver.kernel.org>; Wed, 16 Dec 2026 11:26:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=UNaIupIn;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Mf/2Vyno;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=R0kbo+ua
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=bfxpo4O6AVFJSaNYxz/+Fzy7fe+jCJHyJevHk4P0A0Q=; b=UNaIupInE/scA1
	3XXbyUl9rUajDdjOKR7KMohFTTb6rpbbLl14w7nX2QVPpn+yyIBdhvd/cmPlsGHGtNN/OXnGKK9r+
	buwYkc7MxfEhzudeNZCCeKWyKAacLQH9XAn5vwF4U1fPUvabXLflliT0/Fd+0/7ER8ajhxGAo8Cbc
	1+zlLXtq/L8PDEaOPddNa3DqQv4pJ43o671W/ULpIYHXk9R5Do4jDW0CEIYcl+R40G7ML/CS69/AX
	zGKIZ1k4GXY0E7sRya70vmOQ3OXY1BR/E8YQWCfYHu8gfoBwYmuibcSxz8BS/tlr9TMoEbvvaQdtb
	1ugKjhc1Ioiyv23QIjvA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdn9i-0000000DYyB-2Q7k;
	Wed, 16 Dec 2026 11:26:46 +0000
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdn9O-0000000DYt1-05cS
	for linux-arm-kernel@lists.infradead.org;
	Wed, 16 Dec 2026 11:26:27 +0000
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BGB2tSZ1372689
	for <linux-arm-kernel@lists.infradead.org>; Wed, 16 Dec 2026 11:26:24 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	bfxpo4O6AVFJSaNYxz/+Fzy7fe+jCJHyJevHk4P0A0Q=; b=Mf/2VynolSQDF6gE
	zkMxwLIwOptMQfcfV3UMKAg5QtpeEiBoBze/Zryj5++A4VM0yxnqIxfu+LGGtMEO
	QYTByRynwhRJZ+BuCCNekxka8ZEYoa8t+iaGWXcFeRvOyqLNm4Vs1PzP8zw+jmDX
	RvJPs2RaT8qgPyVezgPTEty1spyscCHdFugN5b3IcbLxZRJjzUhrd8MK9SkVU17A
	DdMY+MEHD9V1YdMJie/D6oiOArudBQjM5WALoHtU6qQXZS/yzDNUkS19PlpGEjQJ
	H2vb4J8xNoEvHPV1tWO2GAwrQfVwcMJvi0gBl9PrDnvZCz2RDLq7+JGhDxIvecjR
	X6yc8g==
Received: from mail-qt1-f200.google.com (mail-qt1-f200.google.com [209.85.160.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkse703aw-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-kernel@lists.infradead.org>; Wed, 16 Dec 2026 11:26:24 +0000 (GMT)
Received: by mail-qt1-f200.google.com with SMTP id d75a77b69052e-55ea8072fc6so1353061cf.2
        for <linux-arm-kernel@lists.infradead.org>; Wed, 16 Dec 2026 03:26:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797420383; x=1798025183; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=bfxpo4O6AVFJSaNYxz/+Fzy7fe+jCJHyJevHk4P0A0Q=;
        b=R0kbo+uaabxvRSrF792X3dQqqxhdIHHRKyjaIfFTKEfhKIMABiVpn3cemWttbc6Ei5
         EknRa+mJtuhzPxidnCQSOkTw2n2ukBQAfSKlTYa0yDMZxCmJNWGK/W6EkN8YQIiU1bGb
         XQ+icn3PqUBg3mqYYcHQzCnNcSj8Gu3kNJy49hWlGnv2XARt95vpMC0y4eLBfxRBVjDY
         Zh5lDJgpbuQu8xdVPpnD3vbGYbPbbUj591P1iLh0HH0zHhCn1YrqReNGWFSq/ob007FL
         zG4E3SkccCjDPPFXEANpCrkHI1eMfqB+e1oF3KiM5YLVyFgOCz+jnUY+B3KU4LXnKCha
         L2OQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797420383; x=1798025183;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=bfxpo4O6AVFJSaNYxz/+Fzy7fe+jCJHyJevHk4P0A0Q=;
        b=Iveh0FsFNHAsH8PpRicNEq2oM8UL7EiQKx16sLjg6FibMTUSjEB95KjDYXZLOWz9tl
         oanywO4VRg85yu+GB9ts0UAv4eiIj+OTaNdy0s06bg8Ww01O5USkomdpkiFYQLDqoj58
         gzFGYXUyPQuQx0it4m/9g51camcJ31nJnsY3IhsAFvFZhUIQDR3DJ5LzJy+683uTpxkw
         CeO+iFDtoIFSNME97w5OnDRgkTHMcUjMwppYG0u8Nz+FofpE+8Ktxpkr4/qDP+sZURSd
         S15XaMUxeC8LPOdBX2mKoRHCCw5gSDmt3tepRYbXa+FFNxIKe7KEwNE03t+77jkIlgll
         madw==
X-Forwarded-Encrypted: i=1; AL+hErH7lbcD5mFElWH4snjdFXA8xwcNIYt2EsVuWBIMP9/31OZI9NxOK6z8ST1mSC7k03TQ9O7uQZg/7q5FTTpAYNgE@lists.infradead.org
X-Gm-Message-State: AB4q+uEU+TQwkcuEanpNFbSwnHRVSt512IPgAZvGGe9WAIJjpjP5+kne
	SeBDGjm+bIDbSI+fPZiV5m7gA0xQwNZ4M13AMpoGBzL/Ndl2bmU3MgLZgYo+O7PsLn67zpd4BGR
	9TAwqvyK+VOBEFQyCHdFXepIjAi1zO4QTIG/OAVFRz99yslHFc2m6uNqgai0H6nPNOpRcFH3xN1
	gySQ==
X-Gm-Gg: AZFdTZeZhYOn7EhJm1N4c8+aU8rcRq64eGt36B6e6huLVncc+3lwWmavxdTneBsbGpG
	Dp3Fk5FkVJoyiJPEglAwIKZC7/rTDW83eYgMM8xHSFgOHjhSoTCNrtnAzlUllrAaJvx4dBeu4Ws
	O/TbvXNzqMXChQ/WQEp2Bxdb1VxButFk5KL03tMZbiEYAm/I2QoYcLG4EJUcdo4f9IsUpXSBJUE
	9cMmp1QTx1lE4c0axXRaG8DwleqVcSq/Pnb8jU9pDfR/brd5lgQuSy4tZWO2tOqmyFM36xIGuCf
	nes/2fUWozlelNgDNd+C664xbGgQgK8NNGQNIo769agQsU3QgTifdAnta25H2VZylaot6nhke51
	ZIcRkc5iw7dzDEyLUx6zbJMewv+Gafj2kd5hF3Mk+bkcE0o9JM5HRLtfu+FJNh9fYqlftZzDnbu
	UAXpjU3Q==
X-Received: by 2002:ac8:140f:0:b0:55e:adc4:9db9 with SMTP id d75a77b69052e-5603dda30dfmr40102091cf.3.1797420383259;
        Wed, 16 Dec 2026 03:26:23 -0800 (PST)
X-Received: by 2002:ac8:140f:0:b0:55e:adc4:9db9 with SMTP id d75a77b69052e-5603dda30dfmr40101741cf.3.1797420382764;
        Wed, 16 Dec 2026 03:26:22 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5670ed40aesm68258966b.65.2026.12.16.03.26.19
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 16 Dec 2026 03:26:20 -0800 (PST)
Message-ID: <38d22867-839e-4f51-969b-9a208d0dcc63@oss.qualcomm.com>
Date: Wed, 16 Dec 2026 12:26:18 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 06/12] iommu: qcom_iommu: support non-TZ-managed instances
To: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Cc: "Joerg Roedel (AMD)" <joro@8bytes.org>, Will Deacon <will@kernel.org>,
        Robin Murphy <robin.murphy@arm.com>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley
 <conor+dt@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Rob Clark <robin.clark@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Luca Weiss
 <luca.weiss@fairphone.com>, linux-arm-msm@vger.kernel.org,
        iommu@lists.linux.dev, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org
References: <20260809-msm8974-iommu-upstream-v1-0-87f5cd492560@oss.qualcomm.com>
 <20260809-msm8974-iommu-upstream-v1-6-87f5cd492560@oss.qualcomm.com>
 <08bc7c0c-4e15-4e76-8ed0-34dbee36a6ce@oss.qualcomm.com>
 <a2fy6smhao73nr4od6wo443622ym5exlj6qp4nb6wdfzgx7nkb@35a3nyftkhur>
 <zxkhd3uytuswubndlqs6racplzss42ri22schi43moeyhi5y74@mlgaoepn54sl>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <zxkhd3uytuswubndlqs6racplzss42ri22schi43moeyhi5y74@mlgaoepn54sl>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDA0NSBTYWx0ZWRfX7QGRfXnwZijP
 AC3ezLy/0qBTSfYzs94sAGQw0Fsg0miqdgdyP7Z623BRS4M+rFXQh2oFm9cZxfYKK8+bKZvdjE2
 0mHPkDK9mNjca6RwUDemBlK0xjuDl38=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDA0NSBTYWx0ZWRfX6V1LFVPuISEY
 yinaevUfD0OCmAUj7tFYRyMEaYGksee1eEGwjok3PUVPGQYAUSKjJKKtmXuAJ9XQYRxwPUP+hwL
 ArWDC/NY61+/ABrnHesawnRxFGW1XXkSrM4yRW6Vml0Hjhx16gTOA9l7MmDeETNIDRBSmN+jZYQ
 SpkRpQ0YsBp4MWe0ZDLvJJv6hMEuFAEHEW6TUACYApyMra2QdY6yo2Q+wVk0S7aLvJ2YNa5fsaE
 UA4H9EPAg86Ot3XfGh8P7fJByKFneAWOSbXJJIQyOiP50/WKMKdu6IlGUgz5cdrZVJbaNr6kv2U
 jjg+wshMwSVV6Bbb1UXolJcoUIms7owmCKMqzrNqnPLIYH++iOsJovnj4IuIVjjxk7hmzWgF81+
 KgG3o1RAQXwxQwqbbili411S7gAN93oxPS4o2Sbr0Fa0XYCFCQP+1rk3lBjB7CGyF1nl8INpQxR
 b1CwF5P7AO/hIob2GTQ==
X-Authority-Analysis: v=2.4 cv=aognmiZV c=1 sm=1 tr=0 ts=6b227560 cx=c_pps
 a=JbAStetqSzwMeJznSMzCyw==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22
 a=SXPox4hB-qmAgDONS-MA:9 a=QEXdDO2ut3YA:10 a=uxP6HrT_eTzRwkO_Te1X:22
X-Proofpoint-ORIG-GUID: nE8ABRHOe7cBnXkqS1uv0B-VCdjbWd5Q
X-Proofpoint-GUID: nE8ABRHOe7cBnXkqS1uv0B-VCdjbWd5Q
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 lowpriorityscore=0 phishscore=0 adultscore=0 priorityscore=1501
 clxscore=1015 impostorscore=0 malwarescore=0 bulkscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160045
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261216_032626_199666_8A27D464 
X-CRM114-Status: GOOD (  19.79  )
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
X-Spam-Status: No, score=-9.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/16/26 12:24 PM, Dmitry Baryshkov wrote:
> On Tue, Sep 08, 2026 at 04:27:52PM +0300, Dmitry Baryshkov wrote:
>> On Mon, Aug 17, 2026 at 01:40:43PM +0200, Konrad Dybcio wrote:
>>> On 8/9/26 10:15 PM, Dmitry Baryshkov wrote:
>>>> The GPU on MSM8974 has never been usable upstream because its IOMMU
>>>> cannot be driven: unlike the MSM8916-style instances this driver
>>>> supports, where the secure world owns the SMMU global register space
>>>> and the OS programs just the context banks after a restore_sec_cfg SCM
>>>> call, the MSM8974 GPU IOMMU is not managed by TZ at all. Nobody sets
>>>> up its stream mapping, so attaching a domain leaves every transaction
>>>> unmatched and the GPU faults on its first memory access. Verified on
>>>> the APQ8074 dragonboard: restore_sec_cfg is only accepted for the
>>>> secured instances, while the GPU instance exposes its ID registers to
>>>> the OS (IDR0 0x78034404 / IDR1 0x10000003).
>>>>
>>>> Add a non-secure programming mode, derived from the downstream
>>>> msm_iommu-v1.c driver. When qcom,iommu-secure-id is absent, reset and
>>>> program the global space at runtime resume instead of calling into TZ:
>>>> clear sACR/sCR2 and the global fault state, invalidate the TLB and all
>>>> SMRs, install the per-instance stream mapping (SMR/S2CR/CBAR, with the
>>>> downstream MEMATTR/NSCFG/VMID/IRPTNDX values) and enable the SMMU with
>>>> fault reporting enabled and stalling disabled (sCR0.STALLD, matching
>>>> the downstream terminate model). The stream ID map is per-instance
>>>> configuration data since it is not discoverable from the hardware; the
>>>> SMR index allocation keeps ASID == context bank index, which this
>>>> hardware requires (downstream msm-3.10 commit 4d92ea10aac3 ("iommu:
>>>> msm: Use CB index as ASID")). Also set CB_ACTLR to redirect cacheable
>>>> requests to the L2 slave port, as the downstream driver does for every
>>>> context on this IP generation - on MSM8916 TZ owns CB_ACTLR, so the
>>>> driver never needed to touch it before.
>>>
>>> At this point, would it make more sense to retrofit this atop
>>> arm-smmu-qcom.c given all of the differences vs 8916?
>>
>> I'll take a look.
> 
> I gave it a try. The GPU SMMU works with the arm-smmu driver. The only
> concern is the VFE IOMMU, which can be either OS-managed or TZ-managed
> depending on the firmware. But, I guess, if we ever get to that point,
> we can let the board select the "hardware" compat string.

Can you share some more details on the "either" point? Does that
depends on the SoC? Or maybe on revision?

Konrad

