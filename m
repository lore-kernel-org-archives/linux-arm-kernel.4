Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 94955606A31F
	for <linux-arm-kernel@archiver.kernel.org>; Wed, 16 Dec 2026 10:18:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=1Xvkc+ZS;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Oj0it3Uj;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=JQ8PNt0n
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=hxh8V0dyEv71StFIUT0nmcL3ZKeiJvnp5pNC3zrXI6U=; b=1Xvkc+ZS+ulIEk
	3rDMUla9HNUN/RfC2TSc7VSX/TFRXzL5Z20wdtPDKr29vVz772Lu4VdEQ5CBH24FtVWf4zELblxNU
	Hz4XPH8fDbR49Tn08zEhfZVT5vEXLbeDL8/iCf0e6KNGFX+C+hf3hGUlFpndvxoe3TZrFqju82xPG
	FI8/yt24ENdIDeuHELMW4Nm24Fk5QUAndejYNZMouKRVfKzKE8C+nTWSa5kg63LEl+VJ7l4oNbpJM
	y8De9zTaPpbKwFGWGdRFk2a1sZYHze7Z6OJAXESRFAJ6r3k/Ckppc9FEsOW3OqwYKRKjSaxPfqXie
	FRpZRAT/KUJkMnfqEivA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdm5B-0000000DLvB-1JvF;
	Wed, 16 Dec 2026 10:18:01 +0000
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdm58-0000000DLuk-1qSb
	for linux-arm-kernel@lists.infradead.org;
	Wed, 16 Dec 2026 10:17:59 +0000
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BG8B70o1860015
	for <linux-arm-kernel@lists.infradead.org>; Wed, 16 Dec 2026 10:17:58 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	hxh8V0dyEv71StFIUT0nmcL3ZKeiJvnp5pNC3zrXI6U=; b=Oj0it3UjtDseOvb2
	LgISy9JssqjTOtPwOM1tXztm0/rVJ4VHqj56j3G12xUEE1CEhcbEsUUcRf73jD8/
	/UIHWJ98kp8zn3uelUdutxkdCk7zE8+8qlGNoeIU0jzZnjqOrT7VNZ7/6C1LQTHQ
	ULadI6a2QenwsZVVo/hNcymWAwyZjlWDH8B55GB15E9Fo0kX0H6Ys7QCQ5MerLvY
	KkB2c/rHN9y26fOlLMGfd9IWY8lUHOkrXCi7MyJytT9jmz76NjAjzwsReNVB1C/N
	KTxz5qSZ3Z6+sQErX7KsdmVvNym3qr7Y8u5QMPEGxE4/vu5CKr41NjybJb5x80c9
	VkC61w==
Received: from mail-pj1-f72.google.com (mail-pj1-f72.google.com [209.85.216.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkbn535n1-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-kernel@lists.infradead.org>; Wed, 16 Dec 2026 10:17:57 +0000 (GMT)
Received: by mail-pj1-f72.google.com with SMTP id 98e67ed59e1d1-3b57ee0749fso1798449a91.1
        for <linux-arm-kernel@lists.infradead.org>; Wed, 16 Dec 2026 02:17:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797416277; x=1798021077; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=hxh8V0dyEv71StFIUT0nmcL3ZKeiJvnp5pNC3zrXI6U=;
        b=JQ8PNt0nITCP36W9SIZnvo0nXDqT8N7lSHlR5EVROETk1sQrfA9M24gxm1yfKI0bLu
         qzXw/WudDIuOrLaFTzZ7My+HHpHIeqP3YjCtfOOOPx7LUx4ivmY+PMSjZSzo96+DQNzY
         UaHIb6YWTJagvo29aj1SSEAdneEFpHFpAtWeResolzbpEzx6lleW4hnP93sTHUqtTaL4
         ZjijhUmk+gf8IDGtVfOQb2/K/a324Na0D1pkFBqsM8ecW40BL2Y7aBd2UkVabNE/Psqb
         cx1ADOUxwWlzisdBDkc8WkoDdrKqXwcCPkq5fm6hG5hIZDWUEWCkw9gpo7pgZPmQTzG9
         7Q+g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797416277; x=1798021077;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=hxh8V0dyEv71StFIUT0nmcL3ZKeiJvnp5pNC3zrXI6U=;
        b=1JWk64iVlOmUa0vL4QQkHTgVPvF6ua0GVuwlB7cUNwaL3CTzAzaacdgJffWnP+bxP3
         kZ2waYilboVKYDspPn7en8NmUOHzVQCa1NjgXRhsSacJYEj6zZ4I/HsX9Hn8daVgw/mD
         SUittKHnPl/HEzvzEihvd4bzZbMja2XA/FnB9m9q5JaTH+pGEp3bj65nqZN3cgAJqB9p
         S5B94kF4phKituTWOMq2PhIkT7NTtG8cgJ5diQl3MxdKb+NqUgNvXJRhBg/BeeXOJqV+
         tyWWXeQbNPVhz5svuhWkZAfTaH51bW4FAHYED9xhk1HZvxxYKt8UYiDzgj66HLgTw+kF
         ZJgg==
X-Forwarded-Encrypted: i=1; AL+hErFqxO6Us8OFYNlN1gcWgWJ9uSJ+LJBZmPWZ0rDuX1+NJZcsDUB2i6+AncQroA8+bSOUK/Ebabuq7NWuWaKY1tXS@lists.infradead.org
X-Gm-Message-State: AB4q+uFBG5uo7i41Q1mFEHp5LvMHpfMHQ8WueStkoScCtyhzrUaEq+4c
	bKLDe7wIxNcq+r6GG7GCixqiXuNOBIqk80CvQoGEXfbdlBJpIuMWb87Vyzk8XRRE/B2iDsABMGO
	RaoerSIVbx8tO7hMHsPbw+oTXJiB2c7saGD/yyOfJP1WCRdgIIZS5IcRCiT69AvKchgVo62Isyt
	l4dA==
X-Gm-Gg: AZFdTZfJB3M98qiLZkVWdJvkBK/ZM+4TI+oy+W6wrn4Nn3NEkTPWTfyw9+F/IqRoZqS
	Zt4eC9va3NYc/GL56V9pXegYq+dyh4emvUnnXh0Ngp1PUP0S4S6/NPrKYn58mD5J4s6/+YbjnZP
	tMbgTBQwdv1OX/xGu2iKi/933+Twr4bue4ongEoaJzMTOeAY6oC5N9cHqd9QlWRsIpbt1f8zqYp
	o2VXOiU5jonrkvoHrTobd71ra+hm2Hbq1BnvbgNl8888X9eyAHU7CEqDoD0DHPfDFlGsflCmGIp
	EwFobSyCJIa/8svh6JI+XqjiNRZOsVUD+1vteZ+dqKTPgjhlqJGS8TAqz7w4WnYXVDhhmD6QR+i
	bhkacP0CuznsDFg86XPYAa6Ce3uyk/RN9Yet/gwwEhnxyfEDTr8y/w0O6nwCVSfXNxSt+Ha3HzI
	CaBPvXhOGqmz8v0RgrNYzS7ot7Uhe5il8Zqd106SBX3b/Z2Qw=
X-Received: by 2002:a17:90b:41:b0:3b4:eb3:a34e with SMTP id 98e67ed59e1d1-3b94c958b3cmr1289642a91.21.1797416277097;
        Wed, 16 Dec 2026 02:17:57 -0800 (PST)
X-Received: by 2002:a17:90b:41:b0:3b4:eb3:a34e with SMTP id 98e67ed59e1d1-3b94c958b3cmr1289609a91.21.1797416276563;
        Wed, 16 Dec 2026 02:17:56 -0800 (PST)
Received: from [10.133.33.100] (tpe-colo-wan-fw-bordernet.qualcomm.com. [103.229.16.4])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ef7a2b180dsm4705060b3a.43.2026.12.16.02.17.43
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 16 Dec 2026 02:17:56 -0800 (PST)
Message-ID: <bd277f56-2230-4028-960e-5b4ca1c1da0f@oss.qualcomm.com>
Date: Wed, 16 Dec 2026 18:17:41 +0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v6 4/6] arm_mpam: Add support for memory controller MSC on
 DT platforms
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
        Konrad Dybcio <konradybcio@kernel.org>, Gavin Shan <gshan@redhat.com>,
        Johan Hovold <johan@kernel.org>, Conor Dooley <conor@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, "ping.li" <leeonion.muyu@gmail.com>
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
        devicetree@vger.kernel.org, Ping Li <leeonion.muyu@gmail.com>
References: <20261214-mpam-resctrl-dt-knp-support-v6-0-d66399ede171@oss.qualcomm.com>
 <20261214-mpam-resctrl-dt-knp-support-v6-4-d66399ede171@oss.qualcomm.com>
 <9edcc425-0884-49bf-8402-0f435af052d0@arm.com>
 <f0b78559-bb1a-4b4b-bf81-c7c92b4628f7@oss.qualcomm.com>
 <4b579e41-56a4-4561-8186-b82f87cd38a2@arm.com>
Content-Language: en-US
From: Yin Li <yin.li@oss.qualcomm.com>
In-Reply-To: <4b579e41-56a4-4561-8186-b82f87cd38a2@arm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-Proofpoint-GUID: ND2Tnxm3Mqq6WA2Wd3I-sV_vcSjFp7ap
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDA0MCBTYWx0ZWRfX0wKwnJi+NKY3
 anfuzPGZIkOMYihtAB7ASiaeD6aq9CwRK4sMbFKWWHLk9T85N0M/q2udqYC3lsbuWPn6i7UImG3
 vVjFeZnNREilW/v9zBWb+XTYddUWISE=
X-Authority-Analysis: v=2.4 cv=YJsKWhGx c=1 sm=1 tr=0 ts=6b226555 cx=c_pps
 a=RP+M6JBNLl+fLTcSJhASfg==:117 a=nuhDOHQX5FNHPW3J6Bj6AA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22
 a=VwQbUJbxAAAA:8 a=pGLkceISAAAA:8 a=Ikd4Dj_1AAAA:8 a=7CQSdrXTAAAA:8
 a=EUspDBNiAAAA:8 a=401-p9c1-R1HHdFDVHwA:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
 a=iS9zxrgQBfv6-_F4QbHw:22 a=a-qgeE7W1pNrGK8U0ZQC:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDA0MCBTYWx0ZWRfX5INQS0iaWPOB
 bJFgWtx8B9bYsCjYOXZzwbkZcWX9BqgqaSUjRrYicIFdAE65D0/ES1v4jXcuWwH+YNzcYMjk1IB
 JVnH/qdtj/ZmX0x3a9jwIhF/+v32Ab671ZVdq7QTMLcg9XghBQ5PGew9vUWPHEp1yXuGPNNbPZD
 nIwM8A8c+eWbKorAwUjq/Kwy4trJswjlAi4VCmnuptv88cPVn14iYeowCyhuhC7e7buIavJ6DcM
 chk9XX62uHUv/x0NFgPoPI/8maHp6bS21CxqSvSP93oeWZtZ8GaboBiwRQl05OAyFIjCpMnKmjH
 z6qEJg1btDdvADLn7k2WYrq9uYC8PSf6gMvRVB4JvblKs5MfkZ4jIkVzBdmjBaa49pJ2ElPmA6t
 CRElZqn9pn5OoN02ZGyFnklSegU5uUlJcG9bJZUCDjAPPvSHxp3ZuaNQhCoYhQXYvEWDXBDxU7H
 jTCBWTC6D0UZs98hSQw==
X-Proofpoint-ORIG-GUID: ND2Tnxm3Mqq6WA2Wd3I-sV_vcSjFp7ap
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 adultscore=0 spamscore=0 suspectscore=0 malwarescore=0
 phishscore=0 bulkscore=0 clxscore=1015 impostorscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160040
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261216_021758_632202_54EE85D6 
X-CRM114-Status: GOOD (  29.06  )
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
X-Spam-Status: No, score=-19.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 12/16/2026 5:52 PM, Ben Horgan wrote:
> Hi Yin,
> 
> On 16/12/2026 01:45, Yin Li wrote:
>>
>>
>> On 12/15/2026 6:57 PM, Ben Horgan wrote:
>>> Hi Yin,
>>>
>>> On 14/12/2026 14:55, Yin Li wrote:
>>>> From: Shanker Donthineni <sdonthineni@nvidia.com>
>>>>
>>>> The MPAM DT path only handles cache MSCs. Memory-controller MSCs
>>>> cannot be probed yet.
>>>>
>>>> Add support to discover memory-controller MSCs from the device tree:
>>>> derive the component id from the NUMA node and create a 'memory' class
>>>> RIS, and treat a memory parent as accessible from all CPUs.
>>>>
>>>> Signed-off-by: Shanker Donthineni <sdonthineni@nvidia.com>
>>>> [ morse: split out of a bigger patch, added affinity piece ]
>>>> Signed-off-by: James Morse <james.morse@arm.com>
>>>> [ Yin Li: fix context offset conflicts; use u32 instead of unsigned long
>>>>     for component_id and compare against ~0U; drop the arm,mpam-memory
>>>>     handling (a phandle to an external memory node), unsupported by
>>>>     arm,mpam-msc.yaml ]
>>>> Signed-off-by: Yin Li <yin.li@oss.qualcomm.com>
>>>> Tested-by: Ping Li <leeonion.muyu@gmail.com>
>>>> ---
>>>>    drivers/resctrl/mpam_devices.c | 44 ++++++++++++++++++++++++++++--------------
>>>>    1 file changed, 29 insertions(+), 15 deletions(-)
>>>>
>>>> diff --git a/drivers/resctrl/mpam_devices.c b/drivers/resctrl/mpam_devices.c
>>>> index bc8d45a3a392..51cb7e691e1a 100644
>>>> --- a/drivers/resctrl/mpam_devices.c
>>>> +++ b/drivers/resctrl/mpam_devices.c
>>>> @@ -366,33 +366,45 @@ static int mpam_dt_parse_resource(struct mpam_msc *msc, struct device_node *np,
>>>>                      u8 ris_idx)
>>>>    {
>>>>        int err = 0;
>>>> -    u32 level = 0;
>>>> -    u32 cache_id;
>>>> +    u32 class_id = 0;
>>>> +    u32 component_id = 0;
>>>>        struct device *dev = &msc->pdev->dev;
>>>> +    enum mpam_class_types type = MPAM_CLASS_UNKNOWN;
>>>>        struct device_node *cache __free(device_node) = NULL;
>>>>        struct device_node *parent __free(device_node) = of_get_parent(np);
>>>>          if (of_device_is_compatible(parent, "cache")) {
>>>>            cache = of_node_get(parent);
>>>> +        type = MPAM_CLASS_CACHE;
>>>> +    } else if (of_device_is_compatible(np, "arm,mpam-memory-controller-msc")) {
>>>> +        type = MPAM_CLASS_MEMORY;
>>>>        } else {
>>>> -        /* For now, only caches are supported */
>>>> -        cache = NULL;
>>>> -        return err;
>>>> -    }
>>>> -
>>>> -    err = of_property_read_u32(cache, "cache-level", &level);
>>>> -    if (err) {
>>>> -        dev_err_once(dev, "Failed to read cache-level\n");
>>>> +        /*
>>>> +         * For now, only caches and memory controllers are
>>>> +         * supported.
>>>> +         */
>>>>            return err;
>>>>        }
>>>>    -    cache_id = cache_of_calculate_id(cache);
>>>> -    if (cache_id == ~0U) {
>>>> -        dev_err_once(dev, "Failed to calculate cache-id\n");
>>>> -        return -ENOENT;
>>>> +    /* Determine the class and component ids, based on type. */
>>>> +    if (type == MPAM_CLASS_CACHE) {
>>>> +        err = of_property_read_u32(cache, "cache-level", &class_id);
>>>> +        if (err) {
>>>> +            dev_err_once(dev, "Failed to read cache-level\n");
>>>> +            return err;
>>>> +        }
>>>> +        component_id = cache_of_calculate_id(cache);
>>>> +        if (component_id == ~0U) {
>>>> +            dev_err_once(dev, "Failed to calculate cache-id\n");
>>>> +            return -ENOENT;
>>>> +        }
>>>> +    } else if (type == MPAM_CLASS_MEMORY) {
>>>> +        err = of_node_to_nid(np);
>>>> +        component_id = (err == NUMA_NO_NODE) ? 0 : err;
>>>> +        class_id = MPAM_CLASS_ID_DEFAULT;
>>>>        }
>>>>    -    return mpam_ris_create(msc, ris_idx, MPAM_CLASS_CACHE, level, cache_id);
>>>> +    return mpam_ris_create(msc, ris_idx, type, class_id, component_id);
>>>>    }
>>>>      static int mpam_dt_parse_resources(struct mpam_msc *msc, void *ignored)
>>>> @@ -2543,6 +2555,8 @@ static void update_msc_accessibility(struct mpam_msc *msc)
>>>>        } else {
>>>>            if (of_device_is_compatible(parent, "cache"))
>>>>                get_cpumask_from_cache(parent, &msc->accessibility);
>>>> +        else if (of_device_is_compatible(parent, "memory"))
>>>> +            cpumask_copy(&msc->accessibility, cpu_possible_mask);
>>>
>>> How does this work? I thought you were allowing the memory MSC to be at root level.
>>>
>>
>> Hi Ben,
>>
>> Yes, this series supports memory-controller MSCs only as direct children of the DT root, as shown in the binding
>> example. The existing root-level path in update_msc_accessibility() handles them, so they never reach this branch.
> 
> What's the benefit of having a special case for MSC at memory controller under root rather than having them always under
> memory? Do you have a DT system with an MSC at the memory controller. I think we need a dts to justify this addition to
> the binding.
> 

Hi Ben, Ping

Ping posted the DTS excerpt below in the v4 discussion. On his SoC,
the MSC sits on the DDR egress path and has its own MMIO window. It
isn't a sub-block of the memory controller, so the DTS places it
directly under the root rather than under a /memory node:

	ddr_msc: msc@2238000 {
		compatible = "<vendor>,<soc>-ddr-qos",
			     "arm,mpam-memory-controller-msc",
			     "arm,mpam-msc";
		reg = <0x0 0x02238000 0x0 0x1000>;
		arm,not-ready-us = <10>;
	};

https://lore.kernel.org/all/20261105055347.947416-1-leeonion.muyu@gmail.com/

Ping tested on this hardware and confirmed that the MSC probes from
DT and that bandwidth allocation and mbm_total_bytes monitoring work
through resctrl.
https://lore.kernel.org/all/20261111130457.4143667-1-leeonion.muyu@gmail.com/

If you'd like a board DTS patch as well, I'll check with Ping whether
he can post one.

Thanks,
Yin


> Thanks,
> 
> Ben
> 
>>
>> I missed the "memory" parent check. I'll drop it in v7.
>>
>> Thanks,
>> Yin
>>
>>> Thanks,
>>>
>>> Ben
>>>
>>>>            else
>>>>                dev_err_once(dev, "Cannot determine accessibility of MSC.\n");
>>>>        }
>>>>
>>>
>>
> 

-- 
Thx and BRs,
Yin


