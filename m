Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 41228606A31F
	for <linux-arm-kernel@archiver.kernel.org>; Tue, 29 Dec 2026 02:30:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=w+hLa942;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=DDCntLBH;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=V3VMVeO3
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=B4wyqCkmVqP9A01My7fb4WQFWM06i9Tem+0fQuEmrl0=; b=w+hLa942QjklZH
	UCnzaHppeSu7bbYNqUPaaonC1oBWFgD3g7I5c47tNT7Snc28k/ynhE3oYM8ZVX0VTM79Nl0MstVLU
	VEwnqdvcSUqAq5a7Q718RG3vIaEsE5YtVP/eQmZAYDJTOgndmXpFMwy2D8Z6KKDg9F0HDnjmsh2BP
	4jS/eFwFXDYT0DWEU/YrHFR9/nl0KHo7S4PavErDX1WW/9Ip8d6LlQHfunoYckJiklXh5kE0KkTBy
	wwwLenIa3IDHw5WJCCIJyeRj46njTHxiBdv4/Nvqm5gU49yNDIk8g4Utpil/HVQGigAgWZaW8IvM7
	2BZTa+QIQcVtx2NAV2LQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiMz8-00000003JPu-2vz6;
	Tue, 29 Dec 2026 02:30:46 +0000
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiMz6-00000003JPY-0bRu
	for linux-arm-kernel@lists.infradead.org;
	Tue, 29 Dec 2026 02:30:45 +0000
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BT0C3JB038857
	for <linux-arm-kernel@lists.infradead.org>; Tue, 29 Dec 2026 02:30:43 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	B4wyqCkmVqP9A01My7fb4WQFWM06i9Tem+0fQuEmrl0=; b=DDCntLBHm/TJqxXJ
	e//pHhuQjGwx33RlSn3wzOUCTrqmrKUHNkcl638erynitDVYE1AqJ/2y5WJkfeaZ
	BsC5861OYjJDTuVOn7RoRYlOIEzr/lK+9XLy/+w2MKGXrKZY8FYV+FrHEX1Sdv0O
	6qDD74Fyz2DhRpOtAzQ6kZlM/L57wYL+HyosuI7V/ik5dleDvLSy+hZSDWrlQFZy
	CLlTgb2z/h5rrGFqMVCyi0QlpPF4jqbwdG6Iq2RtjGftzNYqvF9NC1I8kZvWUMtC
	17Xl9JQ2G7YoK/qaeW9nMNKMUoxr8qTJRro0okbCXQFOKP1GFN/6M0gSrOEFUZpV
	hE+udg==
Received: from mail-pg1-f198.google.com (mail-pg1-f198.google.com [209.85.215.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4juwstrxs5-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-kernel@lists.infradead.org>; Tue, 29 Dec 2026 02:30:43 +0000 (GMT)
Received: by mail-pg1-f198.google.com with SMTP id 41be03b00d2f7-cdaf2073b0cso3554889a12.0
        for <linux-arm-kernel@lists.infradead.org>; Mon, 28 Dec 2026 18:30:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798511442; x=1799116242; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=B4wyqCkmVqP9A01My7fb4WQFWM06i9Tem+0fQuEmrl0=;
        b=V3VMVeO3Wm7DofmQMSBGrw1P9Usxs1Wi/j1/Lxu1UC4zhANX19Go2s95FrbWhS/JX/
         5yIWY2hqILYFVbZDeGt3s19tWb3q2V06Fpw0x8U2MKYmWRcV9SB0cCEuxJweW4rS+Rj8
         +SKLyUqS9ZdAmvpud9APpU31feYDKhTUN4R0D90PcefLejr2dN921Q1Y9lg882xp9OiJ
         dL5XSCWNz30f+KEAqBQkvnNC0EEE1JPrcy+TYLupULc8WYEhdX0Z5njUS22TVKDoughs
         PooRSnKsqheK5K4m9NE4Ka69b9ZK9+4T2g46f3io2NxQ1P7kMbg19tWEAWXPHcm24JWw
         ZisQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798511442; x=1799116242;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=B4wyqCkmVqP9A01My7fb4WQFWM06i9Tem+0fQuEmrl0=;
        b=WZF4cS73OOQe8F7AYvyeg2U0rG9VZ4TVPj8x1nqGZWmuJoZJNplfYS8aV6syCHuVLC
         HSE/xVwbpnrLzWxerhETgcwg+wJLBE5nteku1KNyD/jrdgWHA7Asd/VH3DKW7Sa/hPov
         JOpX3uXwjxz95y2vZkFLjvg0nrTgEYb3Nn6hjLG0J/yN3dbL7ThUfzkpLqL7168eFEfM
         HkrKRYqPVGhmu/sCFb8bYAlh9CSaHoyq4hToMQmuIpW7RlCZMvCbPf7oFI7QWTJJeWwm
         iePjd/fO6fLrtNkfRIywkupKwlVwq+SmpdD7dqRKPFxvlPeCr3WJc/hn7ciGrkA+RngI
         jQVA==
X-Forwarded-Encrypted: i=1; AL+hErHlx12GNYRZn63N109mudk/xB+n2z/KGAaC8LX545Hrvo27X+FsHs391nacOaOcASFr0SPyye9uhoNh8IgoYlCM@lists.infradead.org
X-Gm-Message-State: AB4q+uH2tRTgNVER8sVCh1XEQ9OcSdf/Xzkd6ybIpq2KSNAYNk80J14Y
	fLvsFCWQBUsky0EBOfKRfoAwBWL9jqrY+BgfhcwfnZ3iU/Gl+vr5zr+Va3xWC8PT24sC64Lvopk
	xM4gIMe8ka1Fx+2/CbPuB5u9Hcj939R9e6p23g7fGgFRgL6gkKMJdmtiRjFEgi0rSiJruP/fbSF
	EFJA==
X-Gm-Gg: AZFdTZdEqVurpniGXvp2Fh3L8y1VKuYxi7dDblYrHHDRY8knefaRCJDVlnl8Xx9bgpF
	oB0z2hAGQwFCW0Cbs7bVE3y3CMhXVo3UeR4dD+SYPlw2QLBPo7vVAg2LSm57FzRz+QZRU/RfSwl
	1pLF1edS1uq0UnCtv4JUFMPMqUblGFaBB6M0fePALnAyW4wmE34dc4II4Tfrg1t93T9OZDv0al8
	KBfd2QmLusBV0taeDafnr+sxsrk6GEHMItuZrjDDhmIBSltUNPjDcyuYIxEx3hA3/aZIO0cQRtI
	vq8M4bUpFi0Ziez6T9hs39TGhuWwxbNeq8gEzsD+jNFc8p0wsEMybIKNIVQy8pzCioe3yN9+IDj
	xWF+8FYNRbajrACw6/c7joG94WHx+KyQvLf++anm9HzX+J3TPPOMji3BoCk2e5qeZC1oO8bQQ9v
	ECUlDwjXU9c5JIMPht9YVsX845WtQscUQ+/KxbtJOl1xiKzrc=
X-Received: by 2002:a05:6a20:e212:b0:42e:dfa2:5a54 with SMTP id adf61e73a8af0-430de6f3ebbmr18716258637.68.1798511442044;
        Mon, 28 Dec 2026 18:30:42 -0800 (PST)
X-Received: by 2002:a05:6a20:e212:b0:42e:dfa2:5a54 with SMTP id adf61e73a8af0-430de6f3ebbmr18716220637.68.1798511441533;
        Mon, 28 Dec 2026 18:30:41 -0800 (PST)
Received: from [10.133.33.50] (tpe-colo-wan-fw-bordernet.qualcomm.com. [103.229.16.4])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce4761c4dbesm5601255a12.5.2026.12.28.18.30.32
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 28 Dec 2026 18:30:41 -0800 (PST)
Message-ID: <edf6f499-da44-4722-94e7-372418261cbb@oss.qualcomm.com>
Date: Tue, 29 Dec 2026 10:30:31 +0800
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
 <071d577b-9470-4e20-a5e6-4ad5779f088e@oss.qualcomm.com>
 <20261228-fragrant-lizard-of-fury-4dad21@quoll>
Content-Language: en-US
From: Yin Li <yin.li@oss.qualcomm.com>
In-Reply-To: <20261228-fragrant-lizard-of-fury-4dad21@quoll>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI5MDAwOSBTYWx0ZWRfXxOfND+jRQhFX
 7OHtJs4LOyi7nG1OCSAP9mA/oSWyRBa88lRm0M7s51lRB+ZifJtoOQqwyIJhL6UDvllfRc59bg3
 a+iiE7CouhqlWIjifhUXyDbrpqGIFPE=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI5MDAwOSBTYWx0ZWRfX4EEqWtwuvIjm
 aYLGmSzvy5uh9tkzojOOBrxykJFKDXREVSbuCkgeZZdQDw6FPyxXuUSoJs8/d+LwxCTFpjkvZcv
 3j1uwN7djOZZGLwoe6/rMMISDep8qQnJEY/jzGf2vh0pKXcgtbOGe74Kn5e+B3xBOBzp1Sf/W3q
 DUmLBjz66xx8lxAGsNmWPDYg16HeODg3ejN7ChU5b485aVfjkWxqNugXuFUcql0BfdnHznmIZNv
 WM0bJqzdMB99yznx1AffCE04yJefdWRUxGX5K0oVlC22lJNoYQTy4wmA5suY6licWGX39aLP3QH
 k/qaFjdjB/jjkfbe+Sp3lKeSVwrXLNFYZXnHYkUPksJRjiK32hayM0YNQHh04ArA1WDQrfpxQoL
 AE8bP8s7KimWLnRUtnnWMgjOwERg/bUB1F1E3/ZYD8fUj+8iq6B3sTrBSUZi6gagiu2piAXglbd
 3Mz6pNTyPui1/UP8jiA==
X-Proofpoint-ORIG-GUID: geD3ThqLJKSI_OVAbUogSC09i_0etZMv
X-Proofpoint-GUID: geD3ThqLJKSI_OVAbUogSC09i_0etZMv
X-Authority-Analysis: v=2.4 cv=P9yvFSAu c=1 sm=1 tr=0 ts=6b331b53 cx=c_pps
 a=Qgeoaf8Lrialg5Z894R3/Q==:117 a=nuhDOHQX5FNHPW3J6Bj6AA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22
 a=4FAHaYSrOYc_Wla5-7AA:9 a=QEXdDO2ut3YA:10 a=x9snwWr2DeNwDh03kgHS:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-28_07,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 adultscore=0 spamscore=0 lowpriorityscore=0 clxscore=1015
 bulkscore=0 malwarescore=0 phishscore=0 impostorscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612290009
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261228_183044_334277_CE4176B0 
X-CRM114-Status: GOOD (  24.58  )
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
X-Spam-Status: No, score=-8.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 12/28/2026 6:30 PM, Krzysztof Kozlowski wrote:
> On Mon, Dec 28, 2026 at 06:19:32PM +0800, Yin Li wrote:
>> Hi Krzysztof, Rob
>>
>> The link I provided previously points to an internal archive that is
>> not publicly accessible. For reference, here is Rob's earlier comment:
>>
>>> You should move the L2 cache node to the top-level, define a specific
>>> compatible for it, and keep the MSC under it.
>>>
>>> The bindings were designed without any actual h/w with MPAM hence why
>>> they are not upstream. We can still adjust them as necessary.
>>>
>>> Rob
>>
>>
>>
>>>>
>>>> On Nord, each L2 cache has a single MSC and no separate MMIO window
>>>> of its own, so the parent and child reg properties in v6 do describe
>>>> the same window. Arm's MPAM Hardware Guide [1] gives a useful contrast:
>>>> the CMN-700 system-level cache is split into slices, one per HN-F, and
>>>> each HN-F has its own independently programmed MPAM registers. This
>>>> illustrates the value of the parent-child model: when several MSCs
>>>> serve one logical cache, each child can describe its own register
>>>> window, while the parent identifies the cache they all serve.
>>>
>>> But you do not have this case. I do not understand how other device with
>>> different hardware and  programming interface is a reason for this binding.
>>
>> yes, the CMN-700 example wasn't a good one.
>>
>> The cache node has no address space of its own because it is a cache
>> topology node, not an MMIO device. It describes the cache hierarchy
>> through properties such as cache-level and cache-size, and is referenced
>> by CPUs through next-level-cache phandles.
>>
>> This node already existed in nord.dtsi before this series, without a
>> reg property:
>>
>>      l2_0: l2-cache {
>>              compatible = "cache";
>>              cache-level = <2>;
>>              cache-unified;
>>      };
>>
>> Therefore, the parent-child relationship here represents an association
>> between the cache and the MSC controlling it.
>>
>>
>> Based on the discussion, I see three possible DT representations:
>>
>> (a) MSC as a child of the cache node (Rob's suggestion). The cache
>>      node has no reg property and uses ranges for address translation,
>>      while the MSC child holds the MMIO reg. However, this introduces
>>      a parent node without its own address space, as you pointed out.
> 
> Sure, let's go with this one, but I do not understand how "This node
> already existed" argument is related. You have no cache@19870000 in
> nord.dtsi, have you?
> 

Hi Krzysztof,

Thanks, let's go with (a).

You're right, my earlier statement about the existing cache node was
not precise. There was no cache@19870000 in nord.dtsi before; the
existing L2 cache nodes were named l2-cache and located under their
respective CPU nodes. Moving them to the top level changes the
existing DTSI structure.

> So anyway you will need to change existing DTSI in incompatible way, but
> I acccept reasoning that MSC has separate function from cache, thus is
> distinctive device.
> 

For v7, I'll also keep the MSC as a distinct child node under the cache,
as in v6, drop reg from the cache node, and leave the MSC as the only
node with an MMIO reg. The cache node will provide address translation
through ranges. I'll update the binding accordingly.

Thanks,
Yin

> Best regards,
> Krzysztof
> 

-- 
Thx and BRs,
Yin


