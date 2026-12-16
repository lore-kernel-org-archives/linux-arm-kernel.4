Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1CCCB606A31F
	for <linux-arm-kernel@archiver.kernel.org>; Wed, 16 Dec 2026 09:23:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=DIe40OKs;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=JIz6N6uW;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=RzItahQe
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=bn482wI5NBwHitdaM37itVERqRS+qGRSonilUuDLGxI=; b=DIe40OKs6bsL7H
	CWAi8B+tGGVZfDXkQoJsR5JW/YgFGK5hmF6DoCmMuIfYWMwASPJJlCLuRdmsoKsoKLRx9x3DqjEo1
	Evt3Ume/6Kw3+IM9ne9jds5OeUHnNCq/t6zSBEYyaMn+XUy+mqWQSxKHl9czEV6T9QLFAgS/4ehnI
	GD81xwp+KY6ePTksFSywnKuHu2sZRM4IxhuvwT5OLBqFG07W2okI8Vq09sbPfkS/ckkYWYZOyKn+b
	ZIITDJunmyC5U4MdX8EOy3LRHGG6hV/VzPjc82OihrM5ZcxH0EUcl8R4I8cfrkRfb59L8sZMcDsgi
	IRjS2BB268hmesVr1nrQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdlEM-0000000D7Vr-098d;
	Wed, 16 Dec 2026 09:23:26 +0000
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdlEJ-0000000D7UZ-12j0
	for linux-arm-kernel@lists.infradead.org;
	Wed, 16 Dec 2026 09:23:24 +0000
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BG8BCYu1558833
	for <linux-arm-kernel@lists.infradead.org>; Wed, 16 Dec 2026 09:23:22 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	bn482wI5NBwHitdaM37itVERqRS+qGRSonilUuDLGxI=; b=JIz6N6uW4cA7eqVD
	X7fgP9O4iTCzvvbSsKrhoktBXrLqh0sGk8BuDAeWegSg8hYRE96WW09lM1y593nr
	CC/o7cGsimKZffkDiYbA135Di5qVtSYb5X0rp5MscFhhngNAQciBLqJlK4NHGSZl
	67M5jg4Ni/pX7Tp7GiZ+aATkKwc3pbc6VragNp5c0ZXc10V8CRI1atffH9V1QJI6
	qLw8aceTYPkdxzdfdAIFVJhFJ8p3dgr11YZYHWPU1IphrYJICjAqQtjFt4FeWDF+
	yjCnUTP3JP31U756tJ9g85Qu0wP33QNH38a1kWkao3bVDZBNBLq+7BjibubjDFSn
	9zNrqg==
Received: from mail-qk1-f199.google.com (mail-qk1-f199.google.com [209.85.222.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkhhjhma4-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-kernel@lists.infradead.org>; Wed, 16 Dec 2026 09:23:22 +0000 (GMT)
Received: by mail-qk1-f199.google.com with SMTP id af79cd13be357-94b3ed724ecso33036885a.1
        for <linux-arm-kernel@lists.infradead.org>; Wed, 16 Dec 2026 01:23:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797413002; x=1798017802; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=bn482wI5NBwHitdaM37itVERqRS+qGRSonilUuDLGxI=;
        b=RzItahQenPYDigXtESQmZJSSRCOz1AVtOxapaV3ark1ux3XGnFWK2vMdFeKsRTTmVA
         BiMlXWA7zQxB4EC4UMZ6A/nXUvzNGTOfdH3gwL1ZQjasTDgc0bQ5rCB3eAhB7NvJO2fs
         0dSKMTE+fSfaTjsSXVrAJEKqxlP/UHkq86pjcEY7l7NS96bL9vFDlnmB4uReGWU8TPic
         j8hJ0x+lu4bUp75ObtfJ0UqS4TiyvWw5xzNdRpPFH2P4t3BE+LNusnlCZOYJcJXoH4Bq
         CpNennkmRvSGAMykdu+oSMTGBgfA7IEz/JfQfmym1LR2YHMIKJhxEcmEIPFJU7gprE1g
         jYVA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797413002; x=1798017802;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=bn482wI5NBwHitdaM37itVERqRS+qGRSonilUuDLGxI=;
        b=RyWkv6FzOjr16+Nxm39QQ07h8cLyJYC5mwiQtyTZ6OISR2RKdJXA69HyJr5MYMFgfQ
         xYyyOy40zUmiL5PmT2MA8CRIzQYor//aG7Zx0CR8RtT1UdHbZdMH83UfYA++2e3I4gXU
         B82itBgW9B6EzKCAEsfcksj2PF2zPGMtwf/wr4at1XHJw12F2nYvMH+M3jeHmYcLKoB6
         4Lo5hrSYX1tCw9TII7i/QSa6rQqKFiw2cZduZYoSplxqmoSmmvU0t4bFMm0FtR5TnAlb
         AV+pV3LGBF1yFNIwKRFTMLfzT7KKyMZDhbD/SueJ5ZK+NUSQekJoAHTbNBIRpwSjqW2U
         /YlQ==
X-Forwarded-Encrypted: i=1; AL+hErF9mbdatXu+Nsw/brGNIh/I8uK7IhL4u/MckWPZ7JGdzyuXa1p/lGxluNRlqTwoo4oOX4q7H6qjSQMyJRJUrF97@lists.infradead.org
X-Gm-Message-State: AB4q+uHkpdV9B37/VhY1yOF3GhfCrciSJgISfnH3LkPzmZrMivtw/JIK
	Rp/lntUc0CWTUE4m/utxODFZG586kRE4OtoVaZLOMwWzPX2d0rDiWooQTROH8m/YqSbYODye31x
	wXrA5/XADXQbYYKzndjaOaKchoh7hPSixj6xHjK5VPKWnVwDp1dFeqA6oRUxtzxhXWVsiZYs8rx
	w8SA==
X-Gm-Gg: AZFdTZcMn/mokteAA3DuzHgL+yr1n3OanaVFVimUHm9hxvmfH+odvQvvtjagEViDkwb
	80Wc7i4VHTih9AuzYwOjYHpf5noYKVNYdez0/h2f4dLWRjzBhZsZu/eJ/wEl7/C0YjJ/2bxN/zE
	14KVGODjcUyr8r0HAvZTh+PFYJwyqs0guydt/Wzsg/CS14lU51mkKK5D4kPukldgjrNT9mKcBU9
	rB/0BebI+6OO46cNOhaTeuFO6oAZ2H8GXgevIi0OfMeG3Xm1PXCGlS1H+Hzc2pLCtLKyJL2egLx
	5N/S5riiUMWltLJ697/k708VhcxP5eGrQK0ij4Bpc4g35Ti6bP8Xn/xjTwHLoG8DG18nREjZMc7
	dKSex1/4m+1jFHCi/Yw/y1TymtpydL+PkKYQT0gwYzI1TxyZJpWUx8hb3Wjpm8FQzGUWW3QAZtP
	Xl4MfHwA==
X-Received: by 2002:a05:620a:a7de:10b0:94a:e44a:b3f9 with SMTP id af79cd13be357-94d4898e352mr331074985a.3.1797413001665;
        Wed, 16 Dec 2026 01:23:21 -0800 (PST)
X-Received: by 2002:a05:620a:a7de:10b0:94a:e44a:b3f9 with SMTP id af79cd13be357-94d4898e352mr331070585a.3.1797413001053;
        Wed, 16 Dec 2026 01:23:21 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6c803625fc5sm1699501a12.3.2026.12.16.01.23.17
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 16 Dec 2026 01:23:20 -0800 (PST)
Message-ID: <8ca2cf12-82d6-4dd1-a426-f9ec29ae68f6@oss.qualcomm.com>
Date: Wed, 16 Dec 2026 10:23:16 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 00/12] iommu: qcom_iommu: implement support for instances
 on MSM8974
To: Luca Weiss <luca.weiss@fairphone.com>,
        =?UTF-8?Q?Micha=C5=82_Szczepaniak?= <m.szczepaniak.000@gmail.com>,
        Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
        "Joerg Roedel (AMD)" <joro@8bytes.org>, Will Deacon <will@kernel.org>,
        Robin Murphy <robin.murphy@arm.com>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley
 <conor+dt@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Rob Clark <robin.clark@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, iommu@lists.linux.dev,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        linux-arm-kernel@lists.infradead.org
References: <20260809-msm8974-iommu-upstream-v1-0-87f5cd492560@oss.qualcomm.com>
 <1a469aa9-e4c2-4d13-b544-104f4065a14a@gmail.com>
 <DNKL9N72PJ8H.1NHBYD5SQGLCA@fairphone.com>
 <DNKLFLCVV31F.12Q4E2JOYZZ07@fairphone.com>
 <DNM1AVCFG9V0.1LQ7HV18BSDOL@fairphone.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <DNM1AVCFG9V0.1LQ7HV18BSDOL@fairphone.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Proofpoint-GUID: n76lAnHvRFbhvZg6CrZRD9MEtwC7rVRZ
X-Proofpoint-ORIG-GUID: n76lAnHvRFbhvZg6CrZRD9MEtwC7rVRZ
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDAzNyBTYWx0ZWRfX4ioNiFegBW9I
 tgYovaqG/ixxZjNY8q78TcM9mfeEXeBzFL+Gs+4r6Red5r/6wggQv9KgfBmoQS2sGNv/MBwQhSh
 ywr7P6YhGP+GECeJkq2Xrr6Qm1GQJN4=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDAzNyBTYWx0ZWRfXyb16Po6t3oV6
 uOskcO6ejs29FhXunMvBX6+QPhhsXMYOoz8bk52KAg9sGthGGi+h7WnqXE5dK8eGEIuHXvSZY1T
 nxchvd7I8BfCxFh849ogRgcgD1fgTXF7QR0HSykDJkTdwHPtQX+dd6ZY2kIIFC8bNxksir68TGO
 AIJp1sxYu52AdFEaUw6z2kyhZWdxySXpZWQzHECXVQ24QHTKlLC2UUP2CFkZwis40phh/wUIjxs
 bnlrY+fWO3Bss1NEM48HPXunWAIQGveDPpd34O6T+xql48GY851YURzz0tR2yt6dhO1Wcl5XlHp
 R3pAlcu1mKGOsYuli84zTdAUq2OP5ktUattSpGnBJguT9v6IkTJ1a5O4s9jDNZ7BdHn08rNwjH8
 0vDvWUBha0YNBtoOfsvjaNyhKbzwLtfWuJdC3aBBlACLgmliBD0ZByJMQ5UNgDueNP6FZlC03xV
 lxWo+5r9vDk2kw8e3jA==
X-Authority-Analysis: v=2.4 cv=M/bYuCws c=1 sm=1 tr=0 ts=6b22588a cx=c_pps
 a=HLyN3IcIa5EE8TELMZ618Q==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22
 a=EjmIwaLd5PXH7R5RTJIA:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
 a=bTQJ7kPSJx9SKPbeHEYW:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 priorityscore=1501 adultscore=0 malwarescore=0 spamscore=0
 suspectscore=0 impostorscore=0 bulkscore=0 phishscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160037
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261216_012323_295563_B2BE2689 
X-CRM114-Status: GOOD (  15.04  )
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

On 12/16/26 10:03 AM, Luca Weiss wrote:
> On Mon Dec 14, 2026 at 5:24 PM CET, Luca Weiss wrote:
>> On Mon Dec 14, 2026 at 5:16 PM CET, Luca Weiss wrote:
>>> On Thu Oct 15, 2026 at 9:59 PM CEST, Michał Szczepaniak wrote:
>>>> On 09/08/2026 22:15, Dmitry Baryshkov wrote:
>>>>
>>>>> Qualcomm MSM8974 platform has five SMMU instances, used by display, GPU,
>>>>> Venus, VFE (camera) and JPEG encoder. Each of them follows ARM SMMU v1

[...]


>>> @Dmitry: I still need to try your suggestion... didn't have much time
>>> for this platform lately :(
>>
>> Quick self-update: tried with this diff that I made a while ago and it
>> works much much better! When starting up kmscube there's still a hang
>> but after it works.
> 
> So I tried a bit more now, just oxili_gdsc is not enough but ".flags =
> ALWAYS_ON," for oxilicx_gdsc (which also keeps oxili_gdsc on since
> that's the parent) is what's making it work (with that initial hang, but
> still)!
> 
> Dmitry, any clue what a proper fix would be?

oxilicx_gdsc powers the MMU. Downstream also takes the gx(/non-cx)
gdsc vote on that (also on a4xx, but not on a5xx onwards)

Konrad

