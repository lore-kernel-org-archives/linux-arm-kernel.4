Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BD7F6606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Fri, 18 Dec 2026 02:32:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=2IkRPY3Q;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=TEZRC6yb;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=gk6w8M8u
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=TBOxid9Mab/dHVgyHcxEJf7M2UNnt15jTQDGakC2phw=; b=2IkRPY3QnNTrc4
	zoNlbU9QlIfHUuiKmKkbFDRNl+pw9NZMwZtojFAYUosnR0O8lyoLCTYwceSqfJTeMV9sz0garQWax
	2gTJW/Vt9q++q4U+l9ek0vC58BFS42BP+AS1+Kw7C5Pw+ufzfoST96akZ8Ooielr1lQyFBdsdyenm
	9ykcewd/vj04KRpQWPnfjt84p3dCfbUtW1vvegjkDGb847SZb7grx2xOWUNrUvDh/XZSPZpwpqN0r
	DMV0dsq5W9hkFH8Obm3UddQDF2qyNisfDSTNiUAIQpX/0FWgsLRBPQ4VnA0FsnwodajCPRlmAJCKk
	xpDyfUIv6jyuly+JUwLw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeNlc-000000011kE-2iUU;
	Fri, 18 Dec 2026 02:32:20 +0000
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeNlW-000000011jL-17X7
	for linux-arm-kernel@lists.infradead.org;
	Fri, 18 Dec 2026 02:32:19 +0000
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BHNtxnw811041
	for <linux-arm-kernel@lists.infradead.org>; Fri, 18 Dec 2026 02:32:13 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	TBOxid9Mab/dHVgyHcxEJf7M2UNnt15jTQDGakC2phw=; b=TEZRC6ybfi0pDlZP
	N62s54/mvtLkjMLCIG/k9B7tUAmVDd8qpo3+EGGuPFjXLoOJeeQXfzUUWC/S+T1O
	gk+BPrkp686ym/p9YH8D5RM/Zq5r+MmWPMYfa1d89JQVBkWJX3WZBkLgZIvtQ1PK
	ZhCA08GnUEU2tut6WFKuSAoLgXL5pXyriBPKLOMOvdkJoIhFRJQ9utC1krD5NvE7
	a9+yeGKBYvpUfHzITrbxgVbQ+ouW2fWq2fIjQx4iG6aXn6znaVC2F/2wRAw4nvRE
	7IjZdEpXtNImYWaK7kfdC9LPgXusodlVYJ6PHsvfQuOao07kl1l8aZf1dxkHs1ib
	soNX3w==
Received: from mail-pl1-f200.google.com (mail-pl1-f200.google.com [209.85.214.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmhq6ar0v-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-kernel@lists.infradead.org>; Fri, 18 Dec 2026 02:32:13 +0000 (GMT)
Received: by mail-pl1-f200.google.com with SMTP id d9443c01a7336-2f540ba08b3so12903765ad.2
        for <linux-arm-kernel@lists.infradead.org>; Thu, 17 Dec 2026 18:32:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797561132; x=1798165932; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=TBOxid9Mab/dHVgyHcxEJf7M2UNnt15jTQDGakC2phw=;
        b=gk6w8M8uvnNEAhEPNplGCI+Ns4ftJjlBFwUbFLSBExQeju9qatUjQ5RPsYE2CJB5l6
         V0fOs5eOgyuN+3kbPy6kViND3wyac4Yb7RfhBZYqrDxBpNn86aRy6O0l4hC8GIhoAa+m
         pALslwbZo8um36zU5dcJlPPv9eMdZENYV7uR678fSwl1iEfvtGU73i07BFEjufOUlia6
         eW3EISpaxcgKk1qPd5qAHdMUhZf/wYmps8RJQ3l3XNUhcqVOY4PQ+ozv9MjIPeWpXKu5
         nFX/ZjOC/Is2tlRS8OFngBMbjV309hzSQPq0+Voh1/16WN0/lBzzIvEpe7EOrEyGS5j9
         abSQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797561132; x=1798165932;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=TBOxid9Mab/dHVgyHcxEJf7M2UNnt15jTQDGakC2phw=;
        b=Z0K2okzyWOaWO8VFnjA1nHn7EVo/c/V2kZ1EkHiP9Rp9R1Me1DEERxzLvg7ZKvdH+c
         087ydWxYNbfRgiJ/ReQJm4xLtO6NMA1FF8sjopjO5yOVQexxj4bpOChujvR5tmnh7OqL
         CDQNX/n7lxftn14jUXKjELfxn6eo+f684qLz29Wlwhdy0UgYsIoPa3TgKj+p8jrvi8lb
         +A90jsmorvXbmU591oiFphKBfpmYj6IkG6D4VKwG9OSklTVQgFBzhM8IYnv7DfVhksD7
         QP8K379Km3FQnSgE4uApsBnpLwHPOm3byAM48YwBOoBbtAk3POzv3KZxJF5Xh8Q3vHxL
         rqSw==
X-Forwarded-Encrypted: i=1; AL+hErEuUGL8oh2PD2tICm1CumasGcGdycMKmPoIUfp9CFdBLwJlNTpXHqoDdcflDlG0Ev1imfY6mYITeSEM3eJJ8EwU@lists.infradead.org
X-Gm-Message-State: AB4q+uGMNt7zp1RXC4C0k0elB0Tv3EsdAJ+NvGzMJe2bEvsYmEie4oPt
	3kMDPfrGiiyLpgnyaiuBHjk6YdOkkLp+QTv2fpCbLPyU3v/MX4K6TF3e40AJKEvjiqwfz9Jz0dG
	HY3uAC6MK7dy1YuI4mU2oLJ1cfAxGkubUpVuXt1klVWITHAJlcm8KS41HoKtwg0k1RJPChNRihR
	tS0Q==
X-Gm-Gg: AZFdTZf0YXDfBJfrd3yh8B6yWkNqnhPBP1cwUhykDm5v1dbuwF2vHeJvxpnuZCHx8wW
	XmM8TldEF6hJeAVo8CUBs0pM0WDW4AcfLRigUgPzuRFMVZm4hPZJKKcTZ4F/WOtnjYzVQGXQC9y
	eu3rFZkqBUV/QhR0MDRddztczV/ibA2Ukr+EW1N4cKUt7C+Cb8HMQLcBgTpHVtW/HIyh5fxU/03
	xJJQ+LUEQsxllJSshF60coDkFk0o9+KIjek0ZTslsa5rof6I2FTpisqVQTg8Z06wD+TiN43MQ20
	UPW8feYygaJO/0brm8v7HS6VuuukrKnoP9QJNE1rCCXWATJInKaRTK73kHDnFnTgnzaT8GrpmpX
	8I2DBs2sXjRYzqQ8mSIG25/uEpKg5n/Sn5uoy9j063VRLX2CuGyVyauzoOp1y1ki+l7GR6cpiOa
	fjqD7JOWRfAmSetLvjoGXIXJhYxse+yiwJQfM=
X-Received: by 2002:a17:903:1a88:b0:2ef:f3ce:1e91 with SMTP id d9443c01a7336-2f548eb7f19mr33415755ad.9.1797561132149;
        Thu, 17 Dec 2026 18:32:12 -0800 (PST)
X-Received: by 2002:a17:903:1a88:b0:2ef:f3ce:1e91 with SMTP id d9443c01a7336-2f548eb7f19mr33415475ad.9.1797561131665;
        Thu, 17 Dec 2026 18:32:11 -0800 (PST)
Received: from [10.133.33.120] (tpe-colo-wan-fw-bordernet.qualcomm.com. [103.229.16.4])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f509a56d02sm84028075ad.32.2026.12.17.18.32.02
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 17 Dec 2026 18:32:11 -0800 (PST)
Message-ID: <9ebb75b2-826c-4fbd-8393-743f35a4c91e@oss.qualcomm.com>
Date: Fri, 18 Dec 2026 10:32:00 +0800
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
Content-Language: en-US
From: Yin Li <yin.li@oss.qualcomm.com>
In-Reply-To: <1d476e43-c8c6-42d6-b128-da8a248a935c@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDAwOSBTYWx0ZWRfX9ZYILeJCu5dy
 Syfde7DMl+PmqkZXF3+ncCZaO04LwsEcynm542HIsXqnXYYdRu/aNMMlEJYXXVzSf7w2enoJ+0o
 xO+GP4191rM+klc57eSraOkJl0vk95+aH3AR8lpCWV5ZSXb3KPqUAuK51P7+EGLWDntCRXgkzGZ
 tMODhsHvN+A06TgMK49DwH0hNcm0Wvmy/xqsFbIwR6tRMqctIlnN6S7pmpyADpAqSuxKZTDuPuD
 h1bOuuKjn6E1P1LiBTExybLnufrGcurRp9rBF75dfZlmQTZQPyLOxrUXJFmybrsLFFjP4/NMdJJ
 4+mnU33pK+s3drjMwg0p7yduSwsbWGzVoH34ZEr4AdEfX3joGI+Vu8k5XSHx4NBpQUmxWzyVddS
 dsBj1SqF3vuJRiM2pLA5zyeMv1HmkgK4bCdz3JyvETeprtqEPua7bhlI2qzEXUGqR3sMfkRatSf
 xHt2W0c2FlY1CQD30Qg==
X-Authority-Analysis: v=2.4 cv=fK+sTpae c=1 sm=1 tr=0 ts=6b249b2d cx=c_pps
 a=IZJwPbhc+fLeJZngyXXI0A==:117 a=nuhDOHQX5FNHPW3J6Bj6AA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22
 a=pGLkceISAAAA:8 a=7CQSdrXTAAAA:8 a=gC485kLsrfH4r9LKp0sA:9 a=QEXdDO2ut3YA:10
 a=s5zKW874KtQA:10 a=uG9DUKGECoFWVXl0Dc02:22 a=a-qgeE7W1pNrGK8U0ZQC:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDAwOSBTYWx0ZWRfX6Vmnn28ihodv
 7SYMoLs0KfwVv/ST9Y00A52YVbp1RrJOJhdVG+Z5qI17wJzLWvOdI13TfmHeIb63oq2du7V68KO
 BBc5MdcxJMWiYF2uaEBO2ypz91Tb1ts=
X-Proofpoint-ORIG-GUID: iEAC72sOZShNsUNxs_Eq4cPenJCFst_b
X-Proofpoint-GUID: iEAC72sOZShNsUNxs_Eq4cPenJCFst_b
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_07,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 impostorscore=0 suspectscore=0 phishscore=0 lowpriorityscore=0
 priorityscore=1501 spamscore=0 clxscore=1015 malwarescore=0 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612180009
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261217_183214_454317_26F2E733 
X-CRM114-Status: GOOD (  19.53  )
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
X-Spam-Status: No, score=-8.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 12/16/2026 3:35 PM, Krzysztof Kozlowski wrote:
> On 15/12/2026 08:03, Yin Li wrote:
>>>> +        msc@0 {
>>>> +            compatible = "arm,mpam-msc";
>>>> +            reg = <0x0 0x2000>;
>>>
>>> So the same address space as parent meaning it is not a separate device.
>>>
>>> No need for child node at all.
>>>
>>
>> Hi Krzysztof,
>>
>> On Nord, the MSC is a hardware sub-block of the L2 cache, and that
>> window contains only MSC registers.
> 
> How exactly can it be sub-block, if parent has no address space, but
> child does?
> 

Hi Krzysztof, Rob

Sorry for the slow reply. We've been discussing how best to describe
the L2 cache and its MSC in DT.

This series supports both cache and memory-controller MSCs. For Nord,
the MSC is integrated into the L2 cache. Describing it as a child of
the cache makes it clear which cache it controls and distinguishes it
from a standalone memory-controller MSC. Combining the two into a
single node would no longer explicitly show that the MSC is a
sub-block of the L2 cache.

In an earlier revision, we moved the MSC onto the MMIO bus and used an
arm,mpam-device phandle to reference the cache. Rob suggested moving the
L2 cache node to the root, giving it a specific compatible, and keeping
the MSC as its child. That's how we arrived at the current layout.

http://shc-kerarch-hyd:8080/kernel_archive/CAL_JsqKqqL5e=6x55y6vvFX6fhEHoDQqCb0XSznzBzMUfuBLVw@mail.gmail.com/

On Nord, each L2 cache has a single MSC and no separate MMIO window
of its own, so the parent and child reg properties in v6 do describe
the same window. Arm's MPAM Hardware Guide [1] gives a useful contrast:
the CMN-700 system-level cache is split into slices, one per HN-F, and
each HN-F has its own independently programmed MPAM registers. This
illustrates the value of the parent-child model: when several MSCs
serve one logical cache, each child can describe its own register
window, while the parent identifies the cache they all serve.

[1] Arm MPAM Hardware Guide, section 3.3.1:
     https://documentation-service.arm.com/static/656fa3bd130be919349bb6bf


Thanks,
Yin

>>
>> I propose keeping the MSC child to reflect that hardware relationship
>> and dropping reg from the cache node. The parent would use ranges only
>> for address translation, and the child would be the only node with a
>> reg property for that window.
> 
>>
> 
> 
> Best regards,
> Krzysztof

-- 
Thx and BRs,
Yin


