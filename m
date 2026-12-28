Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0417E606A684
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 28 Dec 2026 10:19:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=ewE2g3Mc;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=MbJOgBjy;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=YXL4wtOq
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=vPPrJ1c0qUFBeTelmXpguui93/lI/Bhb3VQN0vtaudU=; b=ewE2g3McItQiAA
	YDv/+PemyzOHe2FQrvhtucGsNv5AZ0CLMjbrJikzvwY9Yx9qHLKFpRYkuAuIcXKymhVXGBVMK3Giv
	bw5c0fRi5HMJWjB7o2gsTx2mruoytGZYLkNKoIss+oEyNQkGKjlidn5U2Zyus4v7R79sBMp9gV7Zu
	GS1pHX173r4t+bpWQ+H2ioNDP+bOColc95VnnqffPW1vSv1xHVww9WdxA/qb2ttS7+h0lCNJk1XnK
	wWryCV+nY+MFgWI3Qcf4DYzFjy2dEKRQGlUxZHW/g5tDsQ9lw+/FUtvUtHnj8K2tfRi5i+u9QmO6Y
	2fITLBpUbdiIh+yq1cqA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xi7pW-00000001tkw-1zt4;
	Mon, 28 Dec 2026 10:19:50 +0000
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xi7pT-00000001tkb-3VCl
	for linux-arm-kernel@lists.infradead.org;
	Mon, 28 Dec 2026 10:19:49 +0000
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BS7pSvb633290
	for <linux-arm-kernel@lists.infradead.org>; Mon, 28 Dec 2026 10:19:46 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	vPPrJ1c0qUFBeTelmXpguui93/lI/Bhb3VQN0vtaudU=; b=MbJOgBjyaHYxWK/4
	sbgZcUqmBCJQztVU3iwS2Ji1XKmFCUDCVUEldAnPWEemQRGitS7ToqNIecngzP8Q
	+1GyrWAeM3U/gzl+reiMg01C0j96rzsIwwt6CuLI12x7QF4T38VAggBgzY7tYM1W
	TdnU9O6dbBJLg1zLAU9ULqglc1DlTap7BxuXSkcWw0Rh5C6LQAZyVrwVnMU5f6zm
	Vt2bd0nGe1Q+4bxtYXR7hLGQAzXSWkudLm5KeStDsilCIZlrfeIBFxq6Hwnbi78x
	PHuQ8NtnpifhVFbu17Ij1pn+l8oPvEVauza0yElTsy9Bgu6v/HoDjsylTnOocYpp
	uOHqag==
Received: from mail-pl1-f198.google.com (mail-pl1-f198.google.com [209.85.214.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jt2xp53gb-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-kernel@lists.infradead.org>; Mon, 28 Dec 2026 10:19:46 +0000 (GMT)
Received: by mail-pl1-f198.google.com with SMTP id d9443c01a7336-2f586c53ab6so52520895ad.2
        for <linux-arm-kernel@lists.infradead.org>; Mon, 28 Dec 2026 02:19:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798453185; x=1799057985; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=vPPrJ1c0qUFBeTelmXpguui93/lI/Bhb3VQN0vtaudU=;
        b=YXL4wtOq7/1uYRWiKrEvASLl7rESj+m2+Wl/2he7mUzhc4t5gLuGEM+YFOmMZWikPa
         1KononcbfqDrzR6uYMjJLHa1rHFa2PQwRg2LrnYm4rFeO43JkU8xy/9v63/Q+4220BJb
         I6cs2luUtg3bVKvulYzVZg83pMEjfOHXBLArzW4a+P+l9wya+v8yIaGGQ7HuCQccLpiT
         5WzQYd9kwx3qfcqaOVYoxOVsF4kgN+y5sxt5J4D8aNPmoiDobUhptqEU3JhdfZa/kpKt
         +zkg/h/j8/7Og4VcfegIEST2FL6qngdCbd95FMVcSi32HFEdNR9JQUEqHFtcd+vPXSCa
         wooQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798453185; x=1799057985;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=vPPrJ1c0qUFBeTelmXpguui93/lI/Bhb3VQN0vtaudU=;
        b=eR9c3WU1fCT2DsXD+APjVP2cY7PvrkfpbatgCeBiO4xYf9oXTdo7HXlyX48N82LA+q
         x/qbIZAt3PsGJbO0hTTyvx3HEJazYcuz6nU1gQsbzSPoPoehX+DO4VF2XGoyDus0BNab
         XZT1m5sg8CwtaqneJLZWGRaqyGmHLOuELAyv352b7jv44kVbhtZ7pbcAx1A4kVf0jgQ1
         4jZ6iu22h5XYkFmOkK6tOKe9ngpBLti9oEwaGvhU5ngD8huSSQKTvJQhb/vHdA1PmDol
         63H+KYeeGWZjE11+4JpI9+DEyckvjMgC347ddy+OTE8fN2JfatLaoaIttYkmFWSLe4ba
         cVaQ==
X-Forwarded-Encrypted: i=1; AL+hErHf+DUFmbT3sTYHVbZqxIzNAliXDg9yjIRdL/iKYhKZN/4qmyY8hvdT8IE0tN1C8G190c5re5aZESjy74bAphqt@lists.infradead.org
X-Gm-Message-State: AB4q+uHP/O4cfrmPDb9ZhV73TMU09/LM6cETysFCxI0e0RlcRzcne5Uz
	GFp7oZzAkUO0V0p0qNpXUHAxdfwmXOiZW+3REEzf9tD2bqavix+92tlFUiv8nMK5RSzdSnMqngR
	IbzzDyQ1DHc4pA6CDqKVFUWXLroa//0OMIOwgSuaCDVvvb5IgGmVBs3F2wgtpQDXOTxqb4yjT5e
	sUDw==
X-Gm-Gg: AZFdTZfWl+mK+dPKjXpK5KQOCX4YK/4tRZNn1I1DzlKNnMeFnrD3RbMTPUrzWGme/NT
	H6UUCV311Gi7HgxjlfcKIopwI5xAf5tEu5x6cDkXiaUXGFWKZAfSPYo+TrUBVM8yj04cHzn+0n3
	9YPdqucoEJFkjvF+WIwu//9sglpVNfxE4HTjshJ0+S/SU6XY96ngzFCUkuymloj13a5N/rQ39MD
	/jVmyz8mSO6gTJYwo69EZOtSYhSHECLNsb7/yIGXAqy8VoyxW7hXg9j7KNEBkqLj191KVPP0Y1d
	Ho0b90mtvkTQhdMmzDG4TOYto5QTssXOcg7aG/iHYXg/g0kjsTPYP8H/vulAGHJaZ24BOl2Hm1G
	N/adOIxeEPoGZI4MnMrVru6mOGfmGA6gbiwEhZxVMXmnLfsoSR/879uYDQ3d0mTwNb8HKFffx/w
	ZaHdk35KMJyYX25vHGcZ2DU5YnOqpMIwpY4A==
X-Received: by 2002:a17:902:ef49:b0:2e9:5eee:e085 with SMTP id d9443c01a7336-2f77210f144mr137281285ad.19.1798453185316;
        Mon, 28 Dec 2026 02:19:45 -0800 (PST)
X-Received: by 2002:a17:902:ef49:b0:2e9:5eee:e085 with SMTP id d9443c01a7336-2f77210f144mr137281165ad.19.1798453184854;
        Mon, 28 Dec 2026 02:19:44 -0800 (PST)
Received: from [10.133.33.50] (tpe-colo-wan-fw-bordernet.qualcomm.com. [103.229.16.4])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f71c35eb42sm163158215ad.38.2026.12.28.02.19.34
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 28 Dec 2026 02:19:44 -0800 (PST)
Message-ID: <071d577b-9470-4e20-a5e6-4ad5779f088e@oss.qualcomm.com>
Date: Mon, 28 Dec 2026 18:19:32 +0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v6 5/6] dt-bindings: cache: Add qcom,nord-l2-cache binding
To: Krzysztof Kozlowski <krzk@kernel.org>
Cc: James Morse <james.morse@arm.com>, Rob Herring <robh@kernel.org>,
        Shanker Donthineni <sdonthineni@nvidia.com>,
        Ben Horgan
 <ben.horgan@arm.com>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Catalin Marinas
 <catalin.marinas@arm.com>,
        Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
        "Rafael J. Wysocki" <rafael@kernel.org>,
        Danilo Krummrich <dakr@kernel.org>,
        Reinette Chatre <reinette.chatre@intel.com>,
        Fenghua Yu
 <fenghuay@nvidia.com>, Jonathan Cameron <jic23@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>, Gavin Shan <gshan@redhat.com>,
        Johan Hovold <johan@kernel.org>, Conor Dooley <conor@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>,
        Andre Przywara <andre.przywara@arm.com>,
        Drew Fustini <fustini@kernel.org>,
        =?UTF-8?Q?Ilpo_J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>,
        Shaopeng Tan <tan.shaopeng@jp.fujitsu.com>,
        trilok.soni@oss.qualcomm.com, aiqun.yu@oss.qualcomm.com,
        ganapatrao.kulkarni@oss.qualcomm.com,
        Srivathsa L Rao <srivathsa.rao@oss.qualcomm.com>,
        Huang Yiwei <huang.yiwei@oss.qualcomm.com>,
        linux-arm-kernel@lists.infradead.org, linux-arm-msm@vger.kernel.org,
        linux-kernel@vger.kernel.org, driver-core@lists.linux.dev,
        devicetree@vger.kernel.org, Ping Li <leeonion.muyu@gmail.com>
References: <20261214-mpam-resctrl-dt-knp-support-v6-0-d66399ede171@oss.qualcomm.com>
 <20261214-mpam-resctrl-dt-knp-support-v6-5-d66399ede171@oss.qualcomm.com>
 <20261215-petite-garrulous-capybara-bc37c1@quoll>
 <495dddbc-8dde-4722-bcf8-e635716876e2@oss.qualcomm.com>
 <1d476e43-c8c6-42d6-b128-da8a248a935c@kernel.org>
 <9ebb75b2-826c-4fbd-8393-743f35a4c91e@oss.qualcomm.com>
 <ee1eeb32-e564-4c11-aa3b-bed9cdba0d13@kernel.org>
Content-Language: en-US
From: Yin Li <yin.li@oss.qualcomm.com>
In-Reply-To: <ee1eeb32-e564-4c11-aa3b-bed9cdba0d13@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Proofpoint-ORIG-GUID: 1vjeeIzdO105CeRemSOxyiPOtUadHEth
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI4MDAzOSBTYWx0ZWRfX80xB/zOAAkhM
 dGqrquWaFfGHsEJSnM8l9vE/liKfyiReTSHfLCyhofPnM7iV9HpEMEjk2S461YUIHzc1HZje2Db
 N1Defh225rKyQLzmaSFAVmR9WAHQ0w+WhScZZIsdNU6CtCHRZVZOPdiFlYLUe96DF3XBhWf+fv2
 nAEsM05fNFyX7wi2V5drQr5EjDuNNEBBFdZ8cMY3+sf43H2yK0JCaTP9O7Y9c22khLOm05jeW07
 gBRFstxY6AyBGFmawfYj72LjRSI2zO12WxhNufDILs8c/hAomkjxAqpKUMuTLGTpgYTQdpPMxOq
 cwqESkOLZvt57bD8yQlzxZG45+AF4L9aFWNRCR1Bm4DPysYvtSesp6udMwfcMmJr6Vy7MU3PXTs
 89aZA0FrqMX268EDYLtbgLXiv7YtTgL5Vf/ojHyAO2OYA724Wddz2uRozvf8NbGiLjQTMSfc9zr
 pmI0URBo4c+yNav1wDg==
X-Proofpoint-GUID: 1vjeeIzdO105CeRemSOxyiPOtUadHEth
X-Authority-Analysis: v=2.4 cv=CrEq4X4D c=1 sm=1 tr=0 ts=6b3237c2 cx=c_pps
 a=MTSHoo12Qbhz2p7MsH1ifg==:117 a=nuhDOHQX5FNHPW3J6Bj6AA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22
 a=pGLkceISAAAA:8 a=r70AqEhSRyml7NpAEtoA:9 a=QEXdDO2ut3YA:10 a=s5zKW874KtQA:10
 a=GvdueXVYPmCkWapjIL-Q:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI4MDAzOSBTYWx0ZWRfX7YipSILGS+c9
 R3QtNHAt3AxBodvzMPxquYTCKEH1x6ptguldG2lDxfkOsZudbVtwkIiXBwDx30aB4WTelE/TBOS
 fkB0jOsFu8wYWLuXKpP7MFsJnSwAjuI=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-28_03,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 phishscore=0 adultscore=0 clxscore=1015 malwarescore=0
 spamscore=0 bulkscore=0 lowpriorityscore=0 priorityscore=1501 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612280039
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261228_021948_020420_E027081D 
X-CRM114-Status: GOOD (  28.72  )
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
X-Spam-Status: No, score=-8.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 12/18/2026 12:58 PM, Krzysztof Kozlowski wrote:
> On 18/12/2026 03:32, Yin Li wrote:
>>
>>
>> On 12/16/2026 3:35 PM, Krzysztof Kozlowski wrote:
>>> On 15/12/2026 08:03, Yin Li wrote:
>>>>>> +        msc@0 {
>>>>>> +            compatible = "arm,mpam-msc";
>>>>>> +            reg = <0x0 0x2000>;
>>>>>
>>>>> So the same address space as parent meaning it is not a separate device.
>>>>>
>>>>> No need for child node at all.
>>>>>
>>>>
>>>> Hi Krzysztof,
>>>>
>>>> On Nord, the MSC is a hardware sub-block of the L2 cache, and that
>>>> window contains only MSC registers.
>>>
>>> How exactly can it be sub-block, if parent has no address space, but
>>> child does?
>>>
>>
>> Hi Krzysztof, Rob
>>
>> Sorry for the slow reply. We've been discussing how best to describe
>> the L2 cache and its MSC in DT.
>>
>> This series supports both cache and memory-controller MSCs. For Nord,
>> the MSC is integrated into the L2 cache. Describing it as a child of
>> the cache makes it clear which cache it controls and distinguishes it
>> from a standalone memory-controller MSC. Combining the two into a
>> single node would no longer explicitly show that the MSC is a
>> sub-block of the L2 cache.
>>
>> In an earlier revision, we moved the MSC onto the MMIO bus and used an
>> arm,mpam-device phandle to reference the cache. Rob suggested moving the
>> L2 cache node to the root, giving it a specific compatible, and keeping
>> the MSC as its child. That's how we arrived at the current layout.
>>
>> http://shc-kerarch-hyd:8080/kernel_archive/CAL_JsqKqqL5e=6x55y6vvFX6fhEHoDQqCb0XSznzBzMUfuBLVw@mail.gmail.com/
> 
> That's some odd domain you use.
> 

Hi Krzysztof, Rob

The link I provided previously points to an internal archive that is
not publicly accessible. For reference, here is Rob's earlier comment:

 > You should move the L2 cache node to the top-level, define a specific
 > compatible for it, and keep the MSC under it.
 >
 > The bindings were designed without any actual h/w with MPAM hence why
 > they are not upstream. We can still adjust them as necessary.
 >
 > Rob



>>
>> On Nord, each L2 cache has a single MSC and no separate MMIO window
>> of its own, so the parent and child reg properties in v6 do describe
>> the same window. Arm's MPAM Hardware Guide [1] gives a useful contrast:
>> the CMN-700 system-level cache is split into slices, one per HN-F, and
>> each HN-F has its own independently programmed MPAM registers. This
>> illustrates the value of the parent-child model: when several MSCs
>> serve one logical cache, each child can describe its own register
>> window, while the parent identifies the cache they all serve.
> 
> But you do not have this case. I do not understand how other device with
> different hardware and  programming interface is a reason for this binding.

yes, the CMN-700 example wasn't a good one.

The cache node has no address space of its own because it is a cache
topology node, not an MMIO device. It describes the cache hierarchy
through properties such as cache-level and cache-size, and is referenced
by CPUs through next-level-cache phandles.

This node already existed in nord.dtsi before this series, without a
reg property:

     l2_0: l2-cache {
             compatible = "cache";
             cache-level = <2>;
             cache-unified;
     };

Therefore, the parent-child relationship here represents an association
between the cache and the MSC controlling it.


Based on the discussion, I see three possible DT representations:

(a) MSC as a child of the cache node (Rob's suggestion). The cache
     node has no reg property and uses ranges for address translation,
     while the MSC child holds the MMIO reg. However, this introduces
     a parent node without its own address space, as you pointed out.

(b) MSC as a separate MMIO device with a phandle referencing the cache.
     This keeps the cache topology and MMIO device roles separate, but
     differs from Rob's earlier suggestion.

(c) A single node combining the cache topology and MSC register
     interface, as I understand your preference.

All three approaches are technically possible, but (a) follows Rob's
explicit suggestion, while (c) appears to be the preferred alternative
in the current review.

I would prefer to settle on one representation rather than continue
changing the DT layout between revisions.

Rob, Krzysztof, could you please confirm which representation you would
prefer? I will follow the agreed approach in v7.

Thanks,
Yin


>>
> Best regards,
> Krzysztof

-- 
Thx and BRs,
Yin


