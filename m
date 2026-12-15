Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DEA5F606A322
	for <linux-arm-kernel@archiver.kernel.org>; Tue, 15 Dec 2026 02:58:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=09RKTw2W;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Ta8ubXcg;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=IZldY9j1
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=u2hFMmH4EiDJcQN9a1kiHRke7YyE7mpYJlwPsb08Lcs=; b=09RKTw2WdH1+dy
	dxxeiEUxGGTv08WmgT75NTGzV4GtxQ90YuzH9B1XJuKAkIgM28vKYGlqkKydC73aQSivFIcSrpdFW
	oecljUY/xHPfFpR40KEpnH2mbKlB15LYpgFfaG/hjKzL1tpuUDmbyQ4mnSfqzBGZwdoSvf0CEpL8l
	RC5qNizlz9urrvlRqrQo222nDKtmfVRZJjdmYfOzFvlnJdnMZ0YPIZ7w5lfG4cE2xud+536XsWuEC
	T6E+L7ZSIwcMDGFWI5+0rH8PTfW+18QTAIULhep4murIKJjucrVmK1zfSPSmIqSjsipBp3486jK+L
	eOYuGL3Q2c8kUtRbI6UQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdIk4-00000009Un6-08eZ;
	Tue, 15 Dec 2026 02:58:16 +0000
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdIk1-00000009UmJ-2yta
	for linux-arm-kernel@lists.infradead.org;
	Tue, 15 Dec 2026 02:58:15 +0000
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BEN6Q5t2386598
	for <linux-arm-kernel@lists.infradead.org>; Tue, 15 Dec 2026 02:58:12 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	u2hFMmH4EiDJcQN9a1kiHRke7YyE7mpYJlwPsb08Lcs=; b=Ta8ubXcgvvJTdj6Z
	4riaWf/SJW1McCGjNAn8ECsMJW9AzrOTZLrkOuFiLgeecw0BCOYxUqPiboOuhDkj
	ckAN2b3/9BfNV41PepZNImcJg44/QxAbF+awDeOAOiSo5JBjTqLfePtmVcarIyzA
	emSELK3dl9CmGzx9MvTtmuGKxoVFF42GlYNsLmXfIbr7YvznGDwsI2D3YTxSljuF
	0GBpYB/ZmTHj1hlt4+kzcCnHMgW6LLD1sXyN7c/WlITCBp0QO6D2h4hVxRgN286U
	8TGyJtDnkuprUK8qPzOAALVUvlSSEkd6f/npBzhPOy90OBC3/0cu6eSkq48zog0h
	w9rRNA==
Received: from mail-pg1-f198.google.com (mail-pg1-f198.google.com [209.85.215.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjcxpm1b1-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-kernel@lists.infradead.org>; Tue, 15 Dec 2026 02:58:12 +0000 (GMT)
Received: by mail-pg1-f198.google.com with SMTP id 41be03b00d2f7-ce1b58617ecso507337a12.1
        for <linux-arm-kernel@lists.infradead.org>; Mon, 14 Dec 2026 18:58:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797303491; x=1797908291; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=u2hFMmH4EiDJcQN9a1kiHRke7YyE7mpYJlwPsb08Lcs=;
        b=IZldY9j1/zswjpgTlka5j/jNfpZR25QwsTZX8uYY4ZKbF8W9v+PwbDnkHmTNsF23ci
         KoJdDiwHyZjjTui0ISGvKUGK3BKbCwV3jDmcURm75Tn3qAlqD0fmwwm62hTwUd0Tl8vA
         K94On5Dby+zQSTCvlVMss3hQw0DValALwMGos0uNKMpGkNvcV7iPkpyhThSYfuuudWJY
         dNI2gqwZpO+1L3XILB7EYKB6rnRi3Ph1XDJ4W3GqKlnXtHIECk1sFNPuvQQ6kUs9EXmT
         uLPZ/67rDEn3W5g+aMADffIuYCMNY6Dp0kki4spzhshI3qXZOEUUvboemdrzXlUBOJJ5
         beKA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797303491; x=1797908291;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=u2hFMmH4EiDJcQN9a1kiHRke7YyE7mpYJlwPsb08Lcs=;
        b=eT+wooHyet7JHLIxR4T4VNyvMProDVR03JBmh6Mg5xMrT4oaIY5fFG51vk/J31Lmg2
         Mc9FOkI1nPCdQIZ9YXt+oXS4l5AwVzZdJt9vC0w3xUnIwUb8z+OrVBoTe98htb+GD9KO
         /uNYYzaVsZZ5noVsDathOP6KmHZjyQL2edbC2MoR3lQjeUY3mZQ0YHcqa2JzGIQrq3Pv
         olezxFGd/Mypjf7lxXY2ctOnnIEBeYGosMjrKqIjy40+RRlCmp+828E+YzRmJi29tcUE
         OQ+pmqJlb6BdWF3mV5NfllUdSo4HK2ho3QxihoCp5cjSOaelY4Zr3Ds8J9lw6lT1Hndx
         fKHQ==
X-Forwarded-Encrypted: i=1; AL+hErEM/nROYMcj/3Km6zY1y4XDjbs3qZZYPANbwgdBRsG6J/EIN8IChaEF1Fqjc350jLp5inGgZr0ph4B/dCfj3Ltf@lists.infradead.org
X-Gm-Message-State: APuU4Z9gWQbrF7qDfXN5bc8rpt023C+QASyaahHKyz8NoWsTAIb8H+58
	mZ/oLedud/3RR0UPTH3hQtw+xDx/HJJX3DQ9fVVYECKjuqspvIota56WWIR803AkqFs+gILwJzm
	paDfcCZ4SMdpjYkZEFJWz0D1W05EBDtuCkt9YmgT9F5gX3pHyO/8drAEzm6L0YTTocJuEXbhWxS
	UN8Q==
X-Gm-Gg: AZFdTZc+EeuowqCeB0+IkrBNeQGaoOY4NfrADQ/Hb0fFYVCynf9Z1/5y1lAbF5VbcZH
	GbIApGgxJWMKcGkmKt99kZmYEbZLcudY8uBwWNCITQTF1Iy2sPN6a+KplDyneLi642hfcTHzbqu
	qiTEaROlhj3RuxQSZhZUxNigXk/QhikdBBS5TWNua5UKNtRz4hkMWwQZXHiJZdvfGz65Fm9Jy6M
	wdibFXvWH9GJ03AGPg8G7ZIzoLy+4SgZOH5p07e1z9okvns6QuHRFtZcv8KaAGqkUOnWXGRpsAH
	CjHBGyDT7rMzyu6/r3DfCAxl4w+ForFdwRCchv5N61lgdLDNaJY76W3kcnqGcZbFZIcHkCB5c1F
	MjY4IN41CZmd04zRuqHuyRcst6sqmMacXVaSNapnGQBm0sFWSWkECL6rIeRSoI5sLkiwFe68ZP5
	HfLEIWSX2ieydCM5ZoP5sgXyM=
X-Received: by 2002:a05:6a21:1b8a:b0:3fa:5301:d6d with SMTP id adf61e73a8af0-426e5e2e465mr676515637.44.1797303491141;
        Mon, 14 Dec 2026 18:58:11 -0800 (PST)
X-Received: by 2002:a05:6a21:1b8a:b0:3fa:5301:d6d with SMTP id adf61e73a8af0-426e5e2e465mr676499637.44.1797303490610;
        Mon, 14 Dec 2026 18:58:10 -0800 (PST)
Received: from [10.133.33.69] (tpe-colo-wan-fw-bordernet.qualcomm.com. [103.229.16.4])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce3c83c89c7sm117339a12.3.2026.12.14.18.58.02
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 14 Dec 2026 18:58:10 -0800 (PST)
Message-ID: <953e5312-6003-4a55-8e7a-17619e989299@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 10:58:01 +0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v5 3/7] dt-bindings: arm: Add MPAM MSC binding
To: James Morse <james.morse@arm.com>, Rob Herring <robh@kernel.org>,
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
        Konrad Dybcio <konradybcio@kernel.org>, Gavin Shan <gshan@redhat.com>
Cc: Yin Li <yin.li@oss.qualcomm.com>, Andre Przywara
 <andre.przywara@arm.com>,
        Drew Fustini <fustini@kernel.org>,
        =?UTF-8?Q?Ilpo_J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>,
        Shaopeng Tan <tan.shaopeng@jp.fujitsu.com>,
        trilok.soni@oss.qualcomm.com, aiqun.yu@oss.qualcomm.com,
        ganapatrao.kulkarni@oss.qualcomm.com,
        Srivathsa L Rao <srivathsa.rao@oss.qualcomm.com>,
        Huang Yiwei <huang.yiwei@oss.qualcomm.com>,
        linux-arm-kernel@lists.infradead.org, linux-arm-msm@vger.kernel.org,
        linux-kernel@vger.kernel.org, driver-core@lists.linux.dev,
        devicetree@vger.kernel.org, Ping Li <leeonion.muyu@gmail.com>,
        stable@vger.kernel.org, kernel test robot <lkp@intel.com>,
        Jinjie Ruan <ruanjinjie@huawei.com>
References: <20261109-mpam-resctrl-dt-knp-support-v5-0-150335a79381@oss.qualcomm.com>
 <20261109-mpam-resctrl-dt-knp-support-v5-3-150335a79381@oss.qualcomm.com>
 <sashiko-outbox-204830@kernel.org>
Content-Language: en-US
From: Yin Li <yin.li@oss.qualcomm.com>
In-Reply-To: <sashiko-outbox-204830@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDAxMSBTYWx0ZWRfX8GheTqQRexf9
 BwFR3KH+2EN1erSg4leRm3TsrVjIjmugBz1MEkZfNS9YbKndnSlDL1WXhm325H55jRqssbWW4xB
 9DzF/tLRPGk9336AiaMvfitWw8KfZ+wTzFhWK9TPW+323CSke8A7T9emY6XWOYmze5t1DsqRkkb
 pXIchOmbZyOklIC8LCC+3E6Cz4YlzXupJoBpkthTweQGD1CYeWP4A7Og6JnqhpFPRc/7a1qwe/n
 hBhSUi2ft/b0/fLbmxxsOtHvin2KDVKWBsKxED/dqiSv5EHrisSsaOKb7Vq8yKFo8Eh0A7xiYpg
 6C97Ku8hShQsNo8TDqub4s/UdfadpWSGtBekhkOJQd0i7QvRpSvqRd+hzgL4wrpVIOqWVWvVvVw
 ROoFrI8b1e+wrt0bC07oxsnfv6UbVLExNeCLt+edHQRleOTMt2HcWHky73FI9+X38aKe5weRVPl
 77UKUJhNciUvkq51JYQ==
X-Authority-Analysis: v=2.4 cv=Iv2L47/g c=1 sm=1 tr=0 ts=6b20acc4 cx=c_pps
 a=Qgeoaf8Lrialg5Z894R3/Q==:117 a=nuhDOHQX5FNHPW3J6Bj6AA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22
 a=VwQbUJbxAAAA:8 a=WCqZPDOcVxPz0aitJ0wA:9 a=QEXdDO2ut3YA:10
 a=x9snwWr2DeNwDh03kgHS:22
X-Proofpoint-ORIG-GUID: jegenZoHtC6Msqe_D9eaNtkf3KyW1OWN
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDAxMSBTYWx0ZWRfXxIAij1ICzLc8
 WymIUdw16RLYqhPBhU8a1Xx//noyf1sSYoXOS1iAGkEzKF/kdBFKKXyPjt70pgiPUrZ8mMfFIR0
 +wOnQlsRH2X6OXvGW235+aWjj6kw/9I=
X-Proofpoint-GUID: jegenZoHtC6Msqe_D9eaNtkf3KyW1OWN
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_06,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 lowpriorityscore=0 priorityscore=1501 bulkscore=0 phishscore=0
 suspectscore=0 impostorscore=0 adultscore=0 spamscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612150011
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261214_185813_893409_5660052C 
X-CRM114-Status: GOOD (  26.01  )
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
X-Spam-Status: No, score=-14.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1 autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 11/9/2026 6:38 PM, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 3 potential
> issues to consider:
> - [Low] dt-bindings: arm: arm,mpam-msc: 4-cell reg on 1-cell bus in
>    example
> - [Low] dt-bindings: arm: arm,mpam-msc: missing top-level required
>    property list
> - [Low] dt-bindings: arm: arm,mpam-msc: property order and unused labels
>    in example
> --
> 

The v6 addresses all points:

- Add a top-level required list for compatible and reg, since the
   driver needs the MMIO resource at probe time.
- Change the cache controller's reg to <0x30000000 0x2000> to match
   the example bus's one address cell and one size cell.
- Move reg and ranges immediately after compatible and remove the
   unused L3 and ddr_msc labels.

Thanks,
Yin

> commit fcdcd9b567c42204dbc32cc6d1155a3dddba1926
> Author: Rob Herring <robh@kernel.org>
> 
> dt-bindings: arm: Add MPAM MSC binding
> 
> This commit adds the Devicetree binding schema for Arm Memory System
> Resource Partitioning and Monitoring (MPAM) Memory System Component (MSC)
> nodes.
> 
>> diff --git a/Documentation/devicetree/bindings/arm/arm,mpam-msc.yaml b/Documentation/devicetree/bindings/arm/arm,mpam-msc.yaml
>> new file mode 100644
>> index 0000000000000..b52599b47a1cd
>> --- /dev/null
>> +++ b/Documentation/devicetree/bindings/arm/arm,mpam-msc.yaml
>> @@ -0,0 +1,62 @@
> [ ... ]
>> +properties:
>> +  compatible:
>> +    oneOf:
>> +      - const: arm,mpam-msc                   # Further details are discoverable
>> +      - items:
>> +          - const: arm,mpam-memory-controller-msc
>> +          - const: arm,mpam-msc
>> +
>> +  reg:
>> +    maxItems: 1
>> +    description: A memory region containing registers as defined in the MPAM
>> +      specification.
>> +
>> +  arm,not-ready-us:
>> +    description: The maximum time in microseconds for monitoring data to be
>> +      accurate after a settings change. For more information, see the
>> +      Not-Ready (NRDY) bit description in the MPAM specification.
>> +
>> +additionalProperties: false
> 
> [Severity: Low]
> Should this schema include a required section listing compatible and reg?
> do_mpam_msc_drv_probe() unconditionally maps MMIO resource 0 when probing
> DT MSC nodes, so nodes omitting reg will pass dtbs_check and then fail to
> probe at runtime.
> 
>> +
>> +examples:
>> +  - |
>> +    L3: cache-controller@30000000 {
>> +        compatible = "foo,a-l3-cache", "cache";
>> +        cache-level = <3>;
>> +        cache-unified;
>> +        reg = <0x0 0x30000000 0x0 0x2000>;
>> +        ranges = <0x0 0x30000000 0x2000>;
>> +        #address-cells = <1>;
>> +        #size-cells = <1>;
> 
> [Severity: Low]
> Should reg in cache-controller@30000000 be <0x30000000 0x2000>?  The
> default example bus uses #address-cells = <1> and #size-cells = <1> (as
> used by ranges here and by msc@40000000 below), so a 4-cell reg is parsed
> as two regions starting at 0x0 and triggers a dtc simple_bus_reg unit
> address mismatch warning during dt_binding_check.
> 
>> +
>> +        msc@0 {
>> +            compatible = "arm,mpam-msc";
>> +            reg = <0x0 0x2000>;
>> +            arm,not-ready-us = <1>;
>> +            /* CPU affinity implied by parent cache node  */
>> +        };
>> +    };
>> +
>> +    ddr_msc: msc@40000000 {
>> +        compatible = "arm,mpam-memory-controller-msc", "arm,mpam-msc";
>> +        reg = <0x40000000 0x1000>;
>> +        arm,not-ready-us = <10>;
>> +    };
> 
> [Severity: Low]
> This isn't a bug, but scripts/dtc/dt-check-style reports two style issues
> in this example: in cache-controller@30000000, reg and ranges should come
> immediately after compatible before cache-level and cache-unified, and the
> unused labels L3 and ddr_msc should be dropped.
> 

-- 
Thx and BRs,
Yin


